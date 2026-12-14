Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69DA5606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rw/vtZIn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E6F110FC0F;
	Tue, 15 Dec 2026 08:05:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A28B110E648;
 Mon, 14 Dec 2026 20:24:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797279872; x=1828815872;
 h=from:date:to:cc:subject:in-reply-to:message-id:
 references:mime-version;
 bh=ZayA3hEqOPpudyBJCJefVkiSwGfc8xJE2yTuI4df/o8=;
 b=Rw/vtZInTNdg8mJV8xCti3cxCxomELoP05t1c4NbsmMtLmSZWwHd4ZUE
 +pSFXu8zCHhvEbCSuMk4cr05tnswkqcgRC1bcv+kRM8NwaXA8pNXmeesn
 Tbg4YnLk8Cx5S+6vd1TR6PoDsyWusbi7NvR7p65u/tRQhTQr50+hpUByQ
 fJplYDYbesrHwk4f8DzIzcRuNGX4CxsPR2oQIwS6CM9gwZuGLj2tQdY+s
 9V9Yd0AXlKbgkBKM5kILL6WW+4aKzIL9V3E28tMQhx9o+IdPpdQaGAWIA
 hJA90l1ciT0PKQK7ftkYv1NZydN2p/g+/0t/+tXpA0zQUe97FjNo1IEKG Q==;
X-CSE-ConnectionGUID: dCfaDNoGQi6FzEohHyNORw==
X-CSE-MsgGUID: NPUHrWgATYeOUxTcN//g0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6268683"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6268683"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:24:31 -0800
X-CSE-ConnectionGUID: riFADcA0RKGwN5RzMYVmcg==
X-CSE-MsgGUID: yGI38MdeQUSDkjNXKqqwkA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16688862"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.177])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:24:28 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 14 Dec 2026 22:24:25 +0200 (EET)
To: sashiko-reviews@lists.linux.dev
cc: linux-pci@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 amd-gfx@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, 
 intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v3 16/16] PCI: Release only PCI resources when releasing
 a resource tree
In-Reply-To: <sashiko-outbox-269396@kernel.org>
Message-ID: <c36eda3d-cfba-1097-c377-326a52f88f55@linux.intel.com>
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com>
 <20261214193310.1954-17-ilpo.jarvinen@linux.intel.com>
 <sashiko-outbox-269396@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-307408097-1797279865=:44090"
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

--8323328-307408097-1797279865=:44090
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Mon, 14 Dec 2026, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] PCI: BAR resize rollback fails to restore windows with deep
>   fixed resources
> - [Medium] PCI: forward-order release loop in BAR rollback leaves
>   ancestor window pinned
> - [Medium] PCI: BAR resize rollback leaves retained bridge hardware
>   window desynchronized

These are PCI_FIXED resource deep inside PCI resource hierarchy corner=20
cases, none of them feel real.

> - [Medium] PCI: pci_release_resource_tree() logs and scans under
>   resource_lock

This ignores that some printing a resource  was recently moved=20
intentional moved inside the critical section.

> --
>=20
> commit d180cd40591a5ab1cbc7449b243738838b393120
> Author: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
>=20
> PCI: Release only PCI resources when releasing a resource tree
>=20
> This commit adds pci_release_resource_tree() to release only PCI resource=
s
> underneath a bridge window while failing if any in-use or fixed resource
> is present, and uses it in pci_bridge_release_resources() and the BAR
> resize rollback.
>=20
> Link: https://lore.kernel.org/linux-pci/20260727193714.598562-1-anthony.p=
ighin@nokia.com/
>=20
> > diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
> > index c8f5c06d38b23..7a832d52b7105 100644
> > --- a/drivers/pci/setup-bus.c
> > +++ b/drivers/pci/setup-bus.c
>=20
> [ ... ]
>=20
> > @@ -2522,8 +2524,8 @@ static int __pci_do_resource_release_and_resize(s=
truct pci_dev *pdev,
> >  =09=09if (!resource_assigned(res))
> >  =09=09=09continue;
> > =20
> > -=09=09release_child_resources(res);
> > -=09=09pci_release_resource(dev, i);
> > +=09=09/* Fixed resources too, so their windows can be restored */
> > +=09=09pci_release_resource_tree(dev, i, true);
> >  =09}
>=20
> [Severity: Medium]
> Can pci_release_resource_tree() fail to release a moved ancestor window
> when a fixed resource behind a non-transparent sibling bridge was claimed
> directly inside it?
>=20
> During the failed resize attempt, pdev_assign_fixed_resources() walks up
> b =3D b->parent across non-transparent bridges and can claim an unassigne=
d
> IORESOURCE_PCI_FIXED resource directly in the ancestor window's new range=
=2E
> On rollback, pci_can_release_resource_tree() only descends into transpare=
nt
> bridges via pci_bus_for_each_window_resource(), so it misses that fixed
> resource even with release_fixed set and returns -EBUSY.
>=20
> The restore loop then skips the still-assigned ancestor window, leaving i=
t
> at its failed-attempt range.  Child bridge windows and pdev's BARs fail
> pci_claim_resource() when restored to their original ranges, disabling th=
e
> child windows in hardware and leaving pdev's BARs unassigned.
>=20
> [Severity: Medium]
> Does iterating saved in forward order here leave an ancestor window pinne=
d
> by a fixed BAR that is released later in the same loop?
>=20
> pci_dev_res_add_to_list() prepends with list_add(), so saved is ordered
> parents before children.  When pdev is behind two non-transparent bridges
> and pdev_assign_fixed_resources() places an unexcluded fixed BAR of pdev
> directly in an ancestor window, this loop tries to release that window fi=
rst.
>=20
> pci_can_release_resource_tree() stops at the intermediate non-transparent
> bridge and returns -EBUSY, and a later iteration releases the fixed BAR
> anyway.  The ancestor window stays assigned despite having no children, s=
o
> the restore loop skips it and child windows fail pci_claim_resource().
>=20
> Iterating the release loop with list_for_each_entry_reverse() would relea=
se
> the fixed BAR before its ancestor window.
>=20
> [ ... ]
>=20
> > @@ -2533,6 +2535,14 @@ static int __pci_do_resource_release_and_resize(=
struct pci_dev *pdev,
> > =20
> >  =09=09i =3D pci_resource_num(dev, res);
> > =20
> > +=09=09/*
> > +=09=09 * pdev_assign_fixed_resources() may have requested a fixed
> > +=09=09 * resource from further below directly in this window, so the
> > +=09=09 * window stays in place.
> > +=09=09 */
> > +=09=09if (resource_assigned(res))
> > +=09=09=09continue;
> > +
> >  =09=09pci_dev_res_restore(dev_res);
>=20
> [Severity: Medium]
> If an already-enabled intermediate bridge window stays assigned on
> rollback, will this continue leave its hardware window desynchronized fro=
m
> struct resource?

This check was added only because sashiko came up this supposed case with=
=20
PCI_FIXED resources, something which has not been problem so far=20
(PCI_FIXED resource lurking somewhere deep down in the PCI hierarchy). So=
=20
this case is not really realistic to begin with...

> During __pci_bridge_assign_resources(), pci_assign_resource() does not
> program bridge windows and __pci_bus_assign_resources_one() skips
> pci_setup_bridge() for already-enabled bridges.  On error,
> pbus_reassign_bridge_resources() returns before its pci_setup_bridge() lo=
op.

=2E..but I've long since wanted to get rid of that !pci_is_enabled() check=
=20
in __pci_bus_assign_resources_one() because it doesn't really make sense.
It can only result in resource tree and HW disagreeing and requires=20
BAR resize path to write bridges on its own. But I'll send that=20
separately.

--
 i.

> Skipping straight to continue here also skips
> pci_setup_bridge(dev->subordinate).  The hardware registers remain at the
> pre-resize range while struct resource holds the reassigned range, so
> accesses to the new range are not forwarded and the old range stays decod=
ed.
>=20
> > diff --git a/drivers/pci/setup-res.c b/drivers/pci/setup-res.c
> > index effddf7ca252b..b9677a3cdbf9d 100644
> > --- a/drivers/pci/setup-res.c
> > +++ b/drivers/pci/setup-res.c
>=20
> [ ... ]
>=20
> > +=09if (!release_fixed && (res->flags & IORESOURCE_PCI_FIXED)) {
> > +=09=09pci_info(dev, "%s %pR: can't release; fixed resource\n",
> > +=09=09=09 res_name, res);
> > +=09=09return false;
> > +=09}
>=20
> [ ... ]
>=20
> > +static void __pci_release_resource_tree(struct pci_dev *dev,
> > +=09=09=09=09=09struct resource *res)
> > +{
> > +=09int resno =3D pci_resource_num(dev, res);
> > +=09struct pci_bus *bus =3D dev->subordinate;
> > +=09struct pci_dev *child;
> > +=09struct resource *r;
> > +
> > +=09lockdep_assert_held_write(&resource_lock);
> > +
> > +=09if (bus) {
> > +=09=09pci_bus_for_each_window_resource(bus, res, child, r)
> > +=09=09=09__pci_release_resource_tree(child, r);
> > +=09}
> > +
> > +=09if (release_resource_locked(res)) {
> > +=09=09const char *res_name =3D pci_resource_name(dev, resno);
> > +
> > +=09=09pci_dbg(dev, "%s %pR: can't release\n", res_name, res);
> > +=09=09return;
> > +=09}
> > +
> > +=09pci_resource_post_release(dev, resno);
> > +}
>=20
> [ ... ]
>=20
> > +int pci_release_resource_tree(struct pci_dev *dev, int resno,
> > +=09=09=09      bool release_fixed)
> > +{
> > +=09struct resource *res =3D pci_resource_n(dev, resno);
> > +
> > +=09lockdep_assert_held(pci_res_setup_lock(dev->bus));
> > +
> > +=09guard(write_lock)(&resource_lock);
> > +
> > +=09if (!resource_assigned(res))
> > +=09=09return 0;
> > +
> > +=09if (!pci_can_release_resource_tree(dev, res, release_fixed))
> > +=09=09return -EBUSY;
> > +
> > +=09__pci_release_resource_tree(dev, res);
> > +
> > +=09return 0;
> > +}
>=20
> [Severity: Medium]
> Can holding write_lock(&resource_lock) across these pci_info() calls stal=
l
> resource_lock for milliseconds during console output?
>=20
> Both pci_can_release_resource_tree() and pci_resource_post_release() log
> at KERN_INFO under resource_lock.  At the default console_loglevel,
> vprintk_emit() synchronously flushes legacy serial or framebuffer console=
s
> with preemption disabled, making other CPUs spin on resource_lock.
>=20
> Previously release_child_resources() only logged at KERN_DEBUG and
> pci_release_resource() logged after dropping resource_lock.  Separately,
> __pci_release_resource_tree() walks pci_bus_for_each_window_resource()
> without checking res->child, scanning subordinate devices even if empty.
>=20
> Deferring the logging until after dropping resource_lock and gating the
> subordinate walk on res->child would avoid both stalls.
>=20
>=20
--8323328-307408097-1797279865=:44090--
