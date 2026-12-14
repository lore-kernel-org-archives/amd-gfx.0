Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F8B1606A321
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 19:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fpGxB4Gt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1585610F9F9;
	Mon, 14 Dec 2026 19:50:29 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 40A4010FA2E;
 Mon, 14 Dec 2026 19:50:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 16D7861DEF;
 Mon, 14 Dec 2026 19:50:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 808371F01565;
 Mon, 14 Dec 2026 19:50:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797277821;
 bh=EjguFUvjj7NkWrpDEuecCXM2lealqgCa2OOJPVpiRTU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=fpGxB4GtaVWSjmdTL2PUSMDCy2y+t7m+zHYFSsNS/x8q5OMZMQYA0Qz11Kd4O8ziw
 C5/aXsXyRx+rcan/WnZo+yZ8/tzxq5XTs7nLQAV4HReBLbNQH6GV+iKf3xTlTwMgjU
 8mrsVhPJHTH0vkTFUF4pM4uzA5nmIc/hKJNBVf+PYEMgxPGsNjvbdaMBmGI1f0JYTs
 1rxdvz0NIJiL5ZF9RCkExhHoe6CpXf8uk4pdX71R7Rchc+Z93g+2dwOmqyI6NgTmTZ
 9q/VCxCE6D6lwFwS4tg3S/B88ECkykFaWlsLNeVMTC0hjzCma0I/A4lEuf31pghRLr
 H7Dzki45CoL8A==
Message-ID: <sashiko-outbox-269383@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 14/16] PCI: Add iterators for devices and resources
 in bus windows
To: =?utf-8?b?SWxwbyBKw6RydmluZW4=?= <ilpo.jarvinen@linux.intel.com>,
 linux-pci@vger.kernel.org, dri-devel@lists.freedesktop.org,
 amd-gfx@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261214193310.1954-15-ilpo.jarvinen@linux.intel.com>
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com>
 <20261214193310.1954-15-ilpo.jarvinen@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 19:50:21 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: unsynchronized dev->subordinate access in
  pci_bus_next_window_dev()
--

commit 676c737c5347a806836a3daa91f2ce98721be565
Author: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>

PCI: Add iterators for devices and resources in bus windows

This commit adds pci_bus_for_each_window_dev() and
pci_bus_for_each_window_resource() to iterate over devices on a bus and
behind its transparent bridges, along with their resources in a given bus
window.

> diff --git a/drivers/pci/bus.c b/drivers/pci/bus.c
> index 655ed53436d3e..c44a949ce06b2 100644
> --- a/drivers/pci/bus.c
> +++ b/drivers/pci/bus.c

[ ... ]

> @@ -490,6 +491,41 @@ void pci_walk_bus_locked(struct pci_bus *top, int (*=
cb)(struct pci_dev *, void *
>  	__pci_walk_bus(top, cb, userdata);
>  }
> =20
> +/* Return the device after @dev for pci_bus_for_each_window_dev() */
> +struct pci_dev *pci_bus_next_window_dev(struct pci_bus *bus,
> +					struct pci_dev *dev)
> +{
> +	struct pci_dev *child;
> +	struct pci_bus *b;
> +
> +	lockdep_assert_held(&pci_bus_sem);
> +
> +	if (!dev)
> +		return list_first_entry_or_null(&bus->devices, struct pci_dev,
> +						bus_list);
> +
> +	if (dev->transparent && dev->subordinate) {
> +		child =3D list_first_entry_or_null(&dev->subordinate->devices,
> +						 struct pci_dev, bus_list);
> +		if (child)
> +			return child;
> +	}

[Severity: Medium]
Can dereferencing dev->subordinate here use-after-free the subordinate
struct pci_bus when callers hold only pci_bus_sem?

pci_bus_for_each_window_dev() documents pci_bus_sem alone as sufficient,
without pci_rescan_remove_lock.  During concurrent removal of a transparent
bridge, pci_remove_bus() drops pci_bus_sem before freeing the subordinate
bus while dev is still on bus->devices with dev->subordinate set:

CPU0                                CPU1
pci_remove_bus_device(dev)
  pci_remove_bus(sub)
    down_write(&pci_bus_sem)
    list_del(&sub->node)
    up_write(&pci_bus_sem)
    device_unregister(&sub->dev)
      release_pcibus_dev()
        kfree(sub)
                                    down_read(&pci_bus_sem)
                                    pci_bus_next_window_dev(bus, dev)
                                      if (dev->transparent &&
                                          dev->subordinate)
                                        list_first_entry_or_null(
                                          &dev->subordinate->devices, ...)
                                          <-- use-after-free
  dev->subordinate =3D NULL
  pci_destroy_dev(dev)

Separately, dev->subordinate is read twice without caching or READ_ONCE(),
so the unlocked dev->subordinate =3D NULL store in pci_remove_bus_device()
between the check and dereference can cause a NULL pointer dereference.

During bus rescan, pci_alloc_child_bus() also stores bridge->subordinate
without pci_bus_sem or release ordering after bridge is already on
parent->devices, so on weakly-ordered architectures a reader can observe
dev->subordinate before child->devices is initialized.

Either dev->subordinate publication and teardown need to be synchronized
under down_write(&pci_bus_sem), or the iterator needs to require
pci_rescan_remove_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214193310.1954=
-1-ilpo.jarvinen@linux.intel.com?part=3D14
