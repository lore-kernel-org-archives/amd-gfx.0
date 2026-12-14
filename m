Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3B2606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Me8Qks8H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 509BC10FC0A;
	Tue, 15 Dec 2026 08:05:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E29710FA38;
 Mon, 14 Dec 2026 20:33:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797280407; x=1828816407;
 h=from:date:to:cc:subject:in-reply-to:message-id:
 references:mime-version;
 bh=T4hINDiazKGIF+3cOLbi/Hokq+LHEmRh8Anpaeravow=;
 b=Me8Qks8HSXNFakZG/0HYgluv2vNUTWt9/2rHdYS63M9fUQRQal5xy4g3
 8Fgm3bY25ZgIbFKjjkB1zIVE2OlJwq6Jpr9nD2sLDsy5bVbhOjqQVWcsK
 Efr3cgFyrERhCO67geJUSm5XtSP+5FkwGUeNV72SZiERgvMNXNwYXPmIA
 sHJ7jwDyOrd6Z9fkS0T7Dxko62OlyUOGK8lgEItHMdQWzMl6b03vl9yuU
 2/TOE+QQj4rlz9ZoEPwmJ39WBr1zIiKEl/bLfY38RbVlF0Unv9LuDhKDM
 WiwbR8rcaaEIoYFMd1ikBS0huTerNapnYhwTdKPh1CM7Qic0e2tFl8bPz w==;
X-CSE-ConnectionGUID: AgUpHwINSLGCWJZFEKzTMA==
X-CSE-MsgGUID: +c3HdO3mSra2wBEGW5RNpA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6333923"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6333923"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:33:26 -0800
X-CSE-ConnectionGUID: TSki/uR4QMKpR99yUa66og==
X-CSE-MsgGUID: KmcMTv82QYudVnwMO5TEDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16690538"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.177])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:33:23 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 14 Dec 2026 22:33:20 +0200 (EET)
To: sashiko-reviews@lists.linux.dev
cc: linux-pci@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 amd-gfx@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, 
 intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v3 14/16] PCI: Add iterators for devices and resources
 in bus windows
In-Reply-To: <sashiko-outbox-269383@kernel.org>
Message-ID: <a664a0a2-ee3f-231d-bedc-b1b42a091852@linux.intel.com>
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com>
 <20261214193310.1954-15-ilpo.jarvinen@linux.intel.com>
 <sashiko-outbox-269383@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-1006813236-1797280400=:44090"
X-Mailman-Approved-At: Tue, 15 Dec 2026 08:05:18 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-1006813236-1797280400=:44090
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Mon, 14 Dec 2026, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] PCI: unsynchronized dev->subordinate access in
>   pci_bus_next_window_dev()

Out of scope.

> --
>=20
> commit 676c737c5347a806836a3daa91f2ce98721be565
> Author: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
>=20
> PCI: Add iterators for devices and resources in bus windows
>=20
> This commit adds pci_bus_for_each_window_dev() and
> pci_bus_for_each_window_resource() to iterate over devices on a bus and
> behind its transparent bridges, along with their resources in a given bus
> window.
>=20
> > diff --git a/drivers/pci/bus.c b/drivers/pci/bus.c
> > index 655ed53436d3e..c44a949ce06b2 100644
> > --- a/drivers/pci/bus.c
> > +++ b/drivers/pci/bus.c
>=20
> [ ... ]
>=20
> > @@ -490,6 +491,41 @@ void pci_walk_bus_locked(struct pci_bus *top, int =
(*cb)(struct pci_dev *, void *
> >  =09__pci_walk_bus(top, cb, userdata);
> >  }
> > =20
> > +/* Return the device after @dev for pci_bus_for_each_window_dev() */
> > +struct pci_dev *pci_bus_next_window_dev(struct pci_bus *bus,
> > +=09=09=09=09=09struct pci_dev *dev)
> > +{
> > +=09struct pci_dev *child;
> > +=09struct pci_bus *b;
> > +
> > +=09lockdep_assert_held(&pci_bus_sem);
> > +
> > +=09if (!dev)
> > +=09=09return list_first_entry_or_null(&bus->devices, struct pci_dev,
> > +=09=09=09=09=09=09bus_list);
> > +
> > +=09if (dev->transparent && dev->subordinate) {
> > +=09=09child =3D list_first_entry_or_null(&dev->subordinate->devices,
> > +=09=09=09=09=09=09 struct pci_dev, bus_list);
> > +=09=09if (child)
> > +=09=09=09return child;
> > +=09}
>=20
> [Severity: Medium]
> Can dereferencing dev->subordinate here use-after-free the subordinate
> struct pci_bus when callers hold only pci_bus_sem?
>=20
> pci_bus_for_each_window_dev() documents pci_bus_sem alone as sufficient,
> without pci_rescan_remove_lock.  During concurrent removal of a transpare=
nt
> bridge, pci_remove_bus() drops pci_bus_sem before freeing the subordinate
> bus while dev is still on bus->devices with dev->subordinate set:
>=20
> CPU0                                CPU1
> pci_remove_bus_device(dev)
>   pci_remove_bus(sub)
>     down_write(&pci_bus_sem)
>     list_del(&sub->node)
>     up_write(&pci_bus_sem)
>     device_unregister(&sub->dev)
>       release_pcibus_dev()
>         kfree(sub)
>                                     down_read(&pci_bus_sem)
>                                     pci_bus_next_window_dev(bus, dev)
>                                       if (dev->transparent &&
>                                           dev->subordinate)
>                                         list_first_entry_or_null(
>                                           &dev->subordinate->devices, ...=
)
>                                           <-- use-after-free
>   dev->subordinate =3D NULL
>   pci_destroy_dev(dev)
>=20
> Separately, dev->subordinate is read twice without caching or READ_ONCE()=
,
> so the unlocked dev->subordinate =3D NULL store in pci_remove_bus_device(=
)
> between the check and dereference can cause a NULL pointer dereference.
>=20
> During bus rescan, pci_alloc_child_bus() also stores bridge->subordinate
> without pci_bus_sem or release ordering after bridge is already on
> parent->devices, so on weakly-ordered architectures a reader can observe
> dev->subordinate before child->devices is initialized.
>=20
> Either dev->subordinate publication and teardown need to be synchronized
> under down_write(&pci_bus_sem), or the iterator needs to require
> pci_rescan_remove_lock.
>=20
>=20

--=20
 i.

--8323328-1006813236-1797280400=:44090--
