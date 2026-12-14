Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5BC606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 19:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hu3QCdwp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 96FD410FA0C;
	Mon, 14 Dec 2026 19:55:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2950510FA17;
 Mon, 14 Dec 2026 19:55:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E724044434;
 Mon, 14 Dec 2026 19:55:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FAF51F00936;
 Mon, 14 Dec 2026 19:55:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797278137;
 bh=8tL2G4D0ywQI/Lm5+ZzSdFEguatP1Xh2rVgnRuTRXyg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=hu3QCdwpOmI2p+t77s/UDMcUNUjhPo/Z3njnBJ5Juy75vrHDLKQeQDgFy0Y/0lqho
 eUT2jagF0UNKxqVbHAYhQewSFLcKnV/qJfxn2OfhPTbblKn9fhR9CKwgd5+d5TJO8Z
 bmJUpJcjRZJhC5JVfI2rX5wcKz3AgnqHcgmT6G/6i+76OPT4JPdfO7yNhImWPIKwfE
 VfB7zIumZuRaQuyuatbi9MUJjV8o//ltNrUepbCfbXGpeB0jSheMOCHrlAnv938ea2
 q1Jc7dWMFK+mpSeb2EgxhKX2ws4YqAUs1BsFb69quzatTIUCav9aQCFdv/5xS+jHrJ
 2lLYiDQUJikiw==
Message-ID: <sashiko-outbox-269389@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 15/16] PCI: Keep the range of fixed resources when
 releasing them
To: =?utf-8?b?SWxwbyBKw6RydmluZW4=?= <ilpo.jarvinen@linux.intel.com>,
 linux-pci@vger.kernel.org, dri-devel@lists.freedesktop.org,
 amd-gfx@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261214193310.1954-16-ilpo.jarvinen@linux.intel.com>
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com>
 <20261214193310.1954-16-ilpo.jarvinen@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 19:55:37 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI: released fixed BARs omit IORESOURCE_UNSET, bypassing
  mapping guards
- [Low] PCI: preserved start on fixed BAR release can wrap in
  pci_resize_resource()
--

commit 45b5b55b9ed7f1aaa22e4f07420455740a24b3c0
Author: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>

PCI: Keep the range of fixed resources when releasing them

This commit changes pci_resource_post_release() to return early for
IORESOURCE_PCI_FIXED resources, preserving their start/end range and
flags instead of zeroing the range and setting IORESOURCE_UNSET.

> diff --git a/drivers/pci/setup-res.c b/drivers/pci/setup-res.c
> index 17b0ecf44826f..effddf7ca252b 100644
> --- a/drivers/pci/setup-res.c
> +++ b/drivers/pci/setup-res.c
> @@ -492,6 +492,10 @@ static void pci_resource_post_release(struct pci_dev=
 *dev, int resno)
> =20
>  	pci_info(dev, "%s %pR: released\n", res_name, res);
> =20
> +	/* Keep the range so that the fixed resource can be claimed again */
> +	if (res->flags & IORESOURCE_PCI_FIXED)
> +		return;
> +
>  	res->end =3D resource_size(res) - 1;
>  	res->start =3D 0;
>  	res->flags |=3D IORESOURCE_UNSET;

[Severity: Medium]
Can omitting IORESOURCE_UNSET and keeping res->start non-zero here let
callers map a detached fixed resource?

__pci_do_resource_release_and_resize() releases sibling fixed BARs or ROMs
sharing the bridge window with a resized BAR.  When reclaiming a fixed
resource fails in pdev_assign_fixed_resources(), pci_resize_resource()
still returns 0 with res->parent left NULL.

Mapping helpers such as __pci_ioremap_resource() and pci_iomap_range()
check IORESOURCE_UNSET or !start instead of res->parent, so callers can
map a physical range that now belongs to another BAR or device.  For a
detached fixed ROM, pci_map_rom() similarly maps the unclaimed range.

[Severity: Low]
Does preserving a non-zero res->start break pci_resize_resource() when the
target BAR itself has IORESOURCE_PCI_FIXED set?

Neither pci_resize_resource() nor __pci_do_resource_release_and_resize()
rejects a fixed BAR.  After releasing resno, pci_resize_resource_set_size()
calls resource_set_size(res, res_size), which computes res->start +
res_size - 1 assuming res->start was zeroed.

With res->start kept non-zero, this mutates the fixed BAR's end address and
can wrap resource_size_t so res->end < res->start, leaving a detached,
corrupted resource after pci_resize_resource() returns 0.  Should
pci_resize_resource() reject IORESOURCE_PCI_FIXED resources up front?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214193310.1954=
-1-ilpo.jarvinen@linux.intel.com?part=3D15
