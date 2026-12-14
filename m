Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C66C606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 20:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GszSrQGx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A494B10EC7D;
	Mon, 14 Dec 2026 20:02:42 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B689A10EC4A;
 Mon, 14 Dec 2026 20:02:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 15F2260237;
 Mon, 14 Dec 2026 20:02:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81ACA1F00936;
 Mon, 14 Dec 2026 20:02:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797278554;
 bh=EMFsvaP+uLqSLlBzKuq+8AiCi7JFwlOxphDtEUZI5MA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=GszSrQGx3+HS8D9RqrXg4+v3PfDbCa02bgFpYK6Pi1JUfwIkTFK//OKDoLQoSYRCS
 uhSL3ZTVgW64IaBB1P5wxFBarzJLUkOc09++6Vt3sBd8KrV3KwEr9Z2I2VKUvusZP+
 f1ggvGAcZK16IwgAc5ux6TlZIkeyh0d0trrrUcXa+px1yLc+gWxNt8pUqy78Oq96M3
 Tj4IFtXaWd6I7b/IzW+uCQeK7IMToJyNumIqjwdh86WGOHFpz3Hp9V2TecUoRj/VfY
 XNLnIQ7PQqDqLSBoetOEOazCZoV6lNbEUz6jST0cduZUaDUGGozujihiNEap2dqqrI
 owzBs3IkuZrNg==
Message-ID: <sashiko-outbox-269396@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 16/16] PCI: Release only PCI resources when releasing
 a resource tree
To: =?utf-8?b?SWxwbyBKw6RydmluZW4=?= <ilpo.jarvinen@linux.intel.com>,
 linux-pci@vger.kernel.org, dri-devel@lists.freedesktop.org,
 amd-gfx@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261214193310.1954-17-ilpo.jarvinen@linux.intel.com>
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com>
 <20261214193310.1954-17-ilpo.jarvinen@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 20:02:34 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] PCI: BAR resize rollback fails to restore windows with deep
  fixed resources
- [Medium] PCI: forward-order release loop in BAR rollback leaves
  ancestor window pinned
- [Medium] PCI: BAR resize rollback leaves retained bridge hardware
  window desynchronized
- [Medium] PCI: pci_release_resource_tree() logs and scans under
  resource_lock
--

commit d180cd40591a5ab1cbc7449b243738838b393120
Author: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>

PCI: Release only PCI resources when releasing a resource tree

This commit adds pci_release_resource_tree() to release only PCI resources
underneath a bridge window while failing if any in-use or fixed resource
is present, and uses it in pci_bridge_release_resources() and the BAR
resize rollback.

Link: https://lore.kernel.org/linux-pci/20260727193714.598562-1-anthony.pig=
hin@nokia.com/

> diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
> index c8f5c06d38b23..7a832d52b7105 100644
> --- a/drivers/pci/setup-bus.c
> +++ b/drivers/pci/setup-bus.c

[ ... ]

> @@ -2522,8 +2524,8 @@ static int __pci_do_resource_release_and_resize(str=
uct pci_dev *pdev,
>  		if (!resource_assigned(res))
>  			continue;
> =20
> -		release_child_resources(res);
> -		pci_release_resource(dev, i);
> +		/* Fixed resources too, so their windows can be restored */
> +		pci_release_resource_tree(dev, i, true);
>  	}

[Severity: Medium]
Can pci_release_resource_tree() fail to release a moved ancestor window
when a fixed resource behind a non-transparent sibling bridge was claimed
directly inside it?

During the failed resize attempt, pdev_assign_fixed_resources() walks up
b =3D b->parent across non-transparent bridges and can claim an unassigned
IORESOURCE_PCI_FIXED resource directly in the ancestor window's new range.
On rollback, pci_can_release_resource_tree() only descends into transparent
bridges via pci_bus_for_each_window_resource(), so it misses that fixed
resource even with release_fixed set and returns -EBUSY.

The restore loop then skips the still-assigned ancestor window, leaving it
at its failed-attempt range.  Child bridge windows and pdev's BARs fail
pci_claim_resource() when restored to their original ranges, disabling the
child windows in hardware and leaving pdev's BARs unassigned.

[Severity: Medium]
Does iterating saved in forward order here leave an ancestor window pinned
by a fixed BAR that is released later in the same loop?

pci_dev_res_add_to_list() prepends with list_add(), so saved is ordered
parents before children.  When pdev is behind two non-transparent bridges
and pdev_assign_fixed_resources() places an unexcluded fixed BAR of pdev
directly in an ancestor window, this loop tries to release that window firs=
t.

pci_can_release_resource_tree() stops at the intermediate non-transparent
bridge and returns -EBUSY, and a later iteration releases the fixed BAR
anyway.  The ancestor window stays assigned despite having no children, so
the restore loop skips it and child windows fail pci_claim_resource().

Iterating the release loop with list_for_each_entry_reverse() would release
the fixed BAR before its ancestor window.

[ ... ]

> @@ -2533,6 +2535,14 @@ static int __pci_do_resource_release_and_resize(st=
ruct pci_dev *pdev,
> =20
>  		i =3D pci_resource_num(dev, res);
> =20
> +		/*
> +		 * pdev_assign_fixed_resources() may have requested a fixed
> +		 * resource from further below directly in this window, so the
> +		 * window stays in place.
> +		 */
> +		if (resource_assigned(res))
> +			continue;
> +
>  		pci_dev_res_restore(dev_res);

[Severity: Medium]
If an already-enabled intermediate bridge window stays assigned on
rollback, will this continue leave its hardware window desynchronized from
struct resource?

During __pci_bridge_assign_resources(), pci_assign_resource() does not
program bridge windows and __pci_bus_assign_resources_one() skips
pci_setup_bridge() for already-enabled bridges.  On error,
pbus_reassign_bridge_resources() returns before its pci_setup_bridge() loop.

Skipping straight to continue here also skips
pci_setup_bridge(dev->subordinate).  The hardware registers remain at the
pre-resize range while struct resource holds the reassigned range, so
accesses to the new range are not forwarded and the old range stays decoded.

> diff --git a/drivers/pci/setup-res.c b/drivers/pci/setup-res.c
> index effddf7ca252b..b9677a3cdbf9d 100644
> --- a/drivers/pci/setup-res.c
> +++ b/drivers/pci/setup-res.c

[ ... ]

> +	if (!release_fixed && (res->flags & IORESOURCE_PCI_FIXED)) {
> +		pci_info(dev, "%s %pR: can't release; fixed resource\n",
> +			 res_name, res);
> +		return false;
> +	}

[ ... ]

> +static void __pci_release_resource_tree(struct pci_dev *dev,
> +					struct resource *res)
> +{
> +	int resno =3D pci_resource_num(dev, res);
> +	struct pci_bus *bus =3D dev->subordinate;
> +	struct pci_dev *child;
> +	struct resource *r;
> +
> +	lockdep_assert_held_write(&resource_lock);
> +
> +	if (bus) {
> +		pci_bus_for_each_window_resource(bus, res, child, r)
> +			__pci_release_resource_tree(child, r);
> +	}
> +
> +	if (release_resource_locked(res)) {
> +		const char *res_name =3D pci_resource_name(dev, resno);
> +
> +		pci_dbg(dev, "%s %pR: can't release\n", res_name, res);
> +		return;
> +	}
> +
> +	pci_resource_post_release(dev, resno);
> +}

[ ... ]

> +int pci_release_resource_tree(struct pci_dev *dev, int resno,
> +			      bool release_fixed)
> +{
> +	struct resource *res =3D pci_resource_n(dev, resno);
> +
> +	lockdep_assert_held(pci_res_setup_lock(dev->bus));
> +
> +	guard(write_lock)(&resource_lock);
> +
> +	if (!resource_assigned(res))
> +		return 0;
> +
> +	if (!pci_can_release_resource_tree(dev, res, release_fixed))
> +		return -EBUSY;
> +
> +	__pci_release_resource_tree(dev, res);
> +
> +	return 0;
> +}

[Severity: Medium]
Can holding write_lock(&resource_lock) across these pci_info() calls stall
resource_lock for milliseconds during console output?

Both pci_can_release_resource_tree() and pci_resource_post_release() log
at KERN_INFO under resource_lock.  At the default console_loglevel,
vprintk_emit() synchronously flushes legacy serial or framebuffer consoles
with preemption disabled, making other CPUs spin on resource_lock.

Previously release_child_resources() only logged at KERN_DEBUG and
pci_release_resource() logged after dropping resource_lock.  Separately,
__pci_release_resource_tree() walks pci_bus_for_each_window_resource()
without checking res->child, scanning subordinate devices even if empty.

Deferring the logging until after dropping resource_lock and gating the
subordinate walk on res->child would avoid both stalls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214193310.1954=
-1-ilpo.jarvinen@linux.intel.com?part=3D16
