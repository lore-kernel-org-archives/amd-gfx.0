Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 698B0606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=adCNyHmG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3446B10EAB9;
	Mon,  7 Dec 2026 04:11:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C34B10E567;
 Sat,  5 Dec 2026 01:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796433166; x=1827969166;
 h=from:date:to:cc:subject:in-reply-to:message-id:
 references:mime-version;
 bh=bwGw+7WhOA9gpUXjdxp4M0hkWnm3Zgac2AnmAn1qGtA=;
 b=adCNyHmGaBKTCWio1NTermV24tlTvAKi2AqQtpxMPRZwnzz2eV0AvDQC
 jq1RgPXfoXRXeVGk12/dyZbFjzEpv2u5ZC44kaghSBKjSxEdIUl3sNKEn
 9fPCgQXmr4hx781eyqDyoq/ZO5QSJolAVYXhhHKxOvY9frxx5ZaYwIYtI
 8TH5LTMlD9alvibo+oBT03xZbz9W/2YOQcKFG12KPas4tMA1fHvZheZ3x
 l86EfzH2Vj4nXACR8KfP4lZdh6cvmc5Lw0o9iMXArVrmycP6B11ypO5Wz
 7nB/FIYn3MUgZ4f3W1u9mFqaXACFUt3KFR6LYRjNgraKbiLvdtOz2YOIR A==;
X-CSE-ConnectionGUID: yApu3a6YRs2xw2LimPj75w==
X-CSE-MsgGUID: BpI0yrNLRb6l1+U4h5tyrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5363492"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5363492"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 17:12:46 -0800
X-CSE-ConnectionGUID: qKh2fYN1TmOXofU4d5SBWg==
X-CSE-MsgGUID: 7rWZaEWXQrGtHQtwwtVOMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14106925"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.47])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 17:12:44 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Sat, 5 Dec 2026 03:12:41 +0200 (EET)
To: sashiko-reviews@lists.linux.dev
cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 linux-pci@vger.kernel.org
Subject: Re: [PATCH v2 14/16] PCI: Add iterators for devices and resources
 in bus windows
In-Reply-To: <sashiko-outbox-250875@kernel.org>
Message-ID: <bf375588-f087-a7e8-8fec-c56a39412701@linux.intel.com>
References: <20261205003957.3304-1-ilpo.jarvinen@linux.intel.com>
 <20261205003957.3304-15-ilpo.jarvinen@linux.intel.com>
 <sashiko-outbox-250875@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-755488157-1796433161=:1171"
X-Mailman-Approved-At: Mon, 07 Dec 2026 04:11:42 +0000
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-755488157-1796433161=:1171
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Sat, 5 Dec 2026, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] PCI: break inside pci_bus_for_each_window_resource() only exits
>   inner loop
> --
>=20
> commit 73da7b0150edfd796b5aa15f8d77912a014f57a3
> Author: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
>=20
> PCI: Add iterators for devices and resources in bus windows
>=20
> This commit adds pci_bus_for_each_window_dev() and
> pci_bus_for_each_window_resource() to iterate over devices on a bus (and
> below its transparent bridges) and their resources that reside directly i=
n
> a given bus window.
>=20
> > diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
> > index 77efa4c5c960e..9d0cbe6c89917 100644
> > --- a/drivers/pci/pci.h
> > +++ b/drivers/pci/pci.h
>=20
> [ ... ]
>=20
> > @@ -546,6 +547,27 @@ bool pci_bus_clip_resource(struct pci_dev *dev, in=
t idx);
> >  void pci_walk_bus_locked(struct pci_bus *top,
> >  =09=09=09 int (*cb)(struct pci_dev *, void *),
> >  =09=09=09 void *userdata);
> > +struct pci_dev *pci_bus_next_window_dev(struct pci_bus *bus,
> > +=09=09=09=09=09struct pci_dev *dev);
> > +
> > +/*
> > + * Iterate over the devices whose resources may reside directly in the
> > + * windows of @bus: the devices on @bus and, recursively, the devices
> > + * below its transparent bridges. A transparent bridge also forwards
> > + * accesses outside of its own windows.
> > + */
> > +#define pci_bus_for_each_window_dev(bus, dev)=09=09=09=09\
> > +=09for (dev =3D pci_bus_next_window_dev(bus, NULL); dev;=09=09\
> > +=09     dev =3D pci_bus_next_window_dev(bus, dev))
> > +
> > +/*
> > + * Iterate over the resources of the devices of
> > + * pci_bus_for_each_window_dev() that reside directly in window @win.
> > + */
> > +#define pci_bus_for_each_window_resource(bus, win, dev, res)=09=09\
> > +=09pci_bus_for_each_window_dev(bus, dev)=09=09=09=09\
> > +=09=09pci_dev_for_each_resource(dev, res)=09=09=09\
> > +=09=09=09for_each_if((res)->parent =3D=3D (win))
>=20
> [Severity: Low]
> Will a break statement inside pci_bus_for_each_window_resource() only exi=
t
> the inner pci_dev_for_each_resource() loop?
>=20
> Because this macro nests two separate for loops, break only stops scannin=
g
> the current device's resources while the outer
> pci_bus_for_each_window_dev() loop silently continues to the remaining
> devices, executing the loop body again and overwriting dev and res.
>=20
> Backing the iterator with a single-loop helper that finds the next matchi=
ng
> resource, or documenting that break is unsupported, would avoid this trap=
=2E

I'm aware of this but these loops generally don't want to use break.=20
There is not really an use case for looking up a single child resource=20
for a bridge window. This is not a problem with the current loops and I=20
don't foresee it becoming a realistic problem.

Converting these tidy loops into next based iteration is nowhere near
as elegant as this.

C's syntax is lacking here so the macro cannot mark the inner loops=20
transparent to a break statement (e.g. using a compiler attribute), which=
=20
would fulfill the natural expectation by the looks of the macro.

If somebody wants, I can add a comment.

--=20
 i.

--8323328-755488157-1796433161=:1171--
