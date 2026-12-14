Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 865C6606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QuJpkRqH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C12C10FC1B;
	Tue, 15 Dec 2026 08:05:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BCEFE10E830;
 Mon, 14 Dec 2026 20:05:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797278734; x=1828814734;
 h=from:date:to:cc:subject:in-reply-to:message-id:
 references:mime-version;
 bh=75sLLlsZFL3cCqqjssQgzP+uReW7NJTL3vquTNmde7A=;
 b=QuJpkRqHn4+FM5wbB2OPa8vl8RFvC+khuTy+l1u1AiRR4StgaV+jccrp
 aQPvJDhOBjrF5G1A64GATHHXhxcYeIWLBNOHbZNwD+fG8SB1Z8nL7UPgn
 bBSZqOzA9s+3WlThwswjRBXv9t03qEBgC16+AUS3JC1y1c4z2lU+RKCTr
 DJNe6UMzp8WzSSZXNKTUTU1QElQG+zKg8ZkLlvQNkYTsrU+d2813FzwaT
 qDgj0febWZ/RJteEUlHR0DwwQINZRzj45inQ/MAFJOb+lpttTswvcvCT2
 7zq/BziGGqslBJdrDfvBerEqf3ZZ6ciFwSfOKoS+vfoWsBqxefn1BqY1G Q==;
X-CSE-ConnectionGUID: xULQkg62QmiR3Y46mlMXGg==
X-CSE-MsgGUID: qv7EHbzyS9We4KZqchxlEw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6237883"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6237883"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:05:33 -0800
X-CSE-ConnectionGUID: tc6nCGokR/OkaNHekdpO5w==
X-CSE-MsgGUID: B2TvC3TiS8uip8gRXg/Ntw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16675426"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.177])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:05:29 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 14 Dec 2026 22:05:26 +0200 (EET)
To: sashiko-reviews@lists.linux.dev
cc: linux-pci@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 amd-gfx@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, 
 intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v3 15/16] PCI: Keep the range of fixed resources when
 releasing them
In-Reply-To: <sashiko-outbox-269389@kernel.org>
Message-ID: <a7aa9c61-e81c-6a9b-5966-2993d29e752b@linux.intel.com>
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com>
 <20261214193310.1954-16-ilpo.jarvinen@linux.intel.com>
 <sashiko-outbox-269389@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-665571494-1797278726=:44090"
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

--8323328-665571494-1797278726=:44090
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Mon, 14 Dec 2026, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] PCI: released fixed BARs omit IORESOURCE_UNSET, bypassing
>   mapping guards
> - [Low] PCI: preserved start on fixed BAR release can wrap in
>   pci_resize_resource()
> --
>=20
> commit 45b5b55b9ed7f1aaa22e4f07420455740a24b3c0
> Author: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
>=20
> PCI: Keep the range of fixed resources when releasing them
>=20
> This commit changes pci_resource_post_release() to return early for
> IORESOURCE_PCI_FIXED resources, preserving their start/end range and
> flags instead of zeroing the range and setting IORESOURCE_UNSET.
>=20
> > diff --git a/drivers/pci/setup-res.c b/drivers/pci/setup-res.c
> > index 17b0ecf44826f..effddf7ca252b 100644
> > --- a/drivers/pci/setup-res.c
> > +++ b/drivers/pci/setup-res.c
> > @@ -492,6 +492,10 @@ static void pci_resource_post_release(struct pci_d=
ev *dev, int resno)
> > =20
> >  =09pci_info(dev, "%s %pR: released\n", res_name, res);
> > =20
> > +=09/* Keep the range so that the fixed resource can be claimed again *=
/
> > +=09if (res->flags & IORESOURCE_PCI_FIXED)
> > +=09=09return;
> > +
> >  =09res->end =3D resource_size(res) - 1;
> >  =09res->start =3D 0;
> >  =09res->flags |=3D IORESOURCE_UNSET;
>=20
> [Severity: Medium]
> Can omitting IORESOURCE_UNSET and keeping res->start non-zero here let
> callers map a detached fixed resource?

This is plain wrong.

UNSET would invalidate res->start (make it a pseudo address), and nothing=
=20
would clear that flag either (which would make sashiko complain about that=
=20
problem).

> __pci_do_resource_release_and_resize() releases sibling fixed BARs or ROM=
s
> sharing the bridge window with a resized BAR.

This is not a realistic case.

> When reclaiming a fixed
> resource fails in pdev_assign_fixed_resources(), pci_resize_resource()
> still returns 0 with res->parent left NULL.
>=20
> Mapping helpers such as __pci_ioremap_resource() and pci_iomap_range()
> check IORESOURCE_UNSET or !start instead of res->parent, so callers can
> map a physical range that now belongs to another BAR or device.  For a
> detached fixed ROM, pci_map_rom() similarly maps the unclaimed range.

It must be pre-existing problem, PCI_FIXED resources never should have=20
UNSET but in practice this is just among bogus corner cases sashiko comes=
=20
up.

> [Severity: Low]
> Does preserving a non-zero res->start break pci_resize_resource() when th=
e
> target BAR itself has IORESOURCE_PCI_FIXED set?

Yeah, right. ...I actually knew it's gonna suggest this one. :-D

> Neither pci_resize_resource() nor __pci_do_resource_release_and_resize()
> rejects a fixed BAR.  After releasing resno, pci_resize_resource_set_size=
()
> calls resource_set_size(res, res_size), which computes res->start +
> res_size - 1 assuming res->start was zeroed.
>=20
> With res->start kept non-zero, this mutates the fixed BAR's end address a=
nd
> can wrap resource_size_t so res->end < res->start, leaving a detached,
> corrupted resource after pci_resize_resource() returns 0.  Should
> pci_resize_resource() reject IORESOURCE_PCI_FIXED resources up front?
>=20
>=20

--=20
 i.

--8323328-665571494-1797278726=:44090--
