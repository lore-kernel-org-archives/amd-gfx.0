Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A363606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BX69hCXQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E5C6C10FC34;
	Tue, 15 Dec 2026 08:05:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B29710EC89;
 Mon, 14 Dec 2026 20:39:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797280746; x=1828816746;
 h=from:date:to:cc:subject:in-reply-to:message-id:
 references:mime-version;
 bh=41kV/bqJ1TTKUqjNlTcBAQA3DG+GfUaT80WOVqELO/A=;
 b=BX69hCXQK/xGcJjsZ4XG+T+sWmpXSMp2v1fezQ7daP/QIRbxf1y43P+H
 hKT1YfvLRmk6qJSVVUxVHPrycu/3GO6rAHyCvahyUS6i3yauJpu5ke9RC
 Jp+DDCiHXd3e6ufDPJjiwLFPpO4lY/Qu6vclmaLfNSCgib/Eitsu5uvpy
 eWwb8DeCinkGX+xL0Hua3rSpZ0dmqrFyVny4i/aXcMFSs5B7vtiqdoXT7
 eWfF7SXFHA24ImPuOVlzKtul59Nv64mtHj1rHhf5JPErHooHU6aQKlN6W
 C5zkPYhs+DidHPTQ0tFMYugbcIQKNrVckjCS1zDsqsPPtQNmiEYsL/XHS Q==;
X-CSE-ConnectionGUID: GLt+FJLbT8WcdDWZk4/PHQ==
X-CSE-MsgGUID: NJ1Vom4hRpC/+7u02uQhRQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6334584"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6334584"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:39:05 -0800
X-CSE-ConnectionGUID: 00qqEevvTNGCjHwYHeNj9Q==
X-CSE-MsgGUID: CJkt3YAtSjWgyv0mevnmvQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16951552"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.177])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:39:03 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 14 Dec 2026 22:38:59 +0200 (EET)
To: sashiko-reviews@lists.linux.dev
cc: linux-pci@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 amd-gfx@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, 
 intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v3 09/16] PCI: Do not release resources with children in
 pci_release_resource()
In-Reply-To: <sashiko-outbox-269384@kernel.org>
Message-ID: <e3592c2f-8d71-4666-d35a-4ea463d43bc5@linux.intel.com>
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com>
 <20261214193310.1954-10-ilpo.jarvinen@linux.intel.com>
 <sashiko-outbox-269384@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-1128544652-1797280739=:44090"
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
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-1128544652-1797280739=:44090
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Mon, 14 Dec 2026, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] PCI: missing Fixes trailer for pci_release_resource() bug fix
> --
>=20
> commit eb92f8dc53560eb23b7c0b72bd6243a40db8b374
> Author: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
>=20
> > PCI: Do not release resources with children in pci_release_resource()
> >
> > pci_release_resource() releases the resource using release_resource()
> > which detaches the resource from the resource tree together with its
> > descendants. The descendants remain attached to the released resource
> > and keep their addresses. Once the resource is assigned elsewhere, the
> > descendants may end up outside of their parent, corrupting the resource
> > tree.
> >
> > None of the callers wants that. pbus_reassign_bridge_resources() only
> > releases bridge windows that have no children. The BAR resize rollback
> > releases the children before releasing the resource itself. The BARs
> > released before BAR resize, however, are released even if they contain
> > regions requested by a driver, and the resize may then move such a BAR
> > from underneath those regions.
> >
> > Use release_leaf_resource() in pci_release_resource() to return -EBUSY
> > if the resource has children. Remove a BAR that cannot be released from
> > the saved resources so that the BAR resize rollback leaves it alone, an=
d
> > fail BAR resize if it is the resized BAR.
> >
> > pbus_reassign_bridge_resources() checks for children without holding
> > resource_lock, so a child may still appear before the release. Remove
> > such a bridge window from the saved resources too so that the rollback
> > does not release the resources underneath it.
> >
> > __assign_resources_sorted() releases the resources it assigned when
> > rolling back an assignment. Nothing can be assigned underneath them yet=
,
> > so the release is not expected to fail. Should it fail anyway, keep the
> > resource assigned like the resources that do not need to be released.
> >
> > As the release can now fail, log both outcomes.
> >
> > Signed-off-by: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
>=20
> [Severity: Low]
> This fixes pci_release_resource() detaching resources with children and
> the unlocked res->child check in pbus_reassign_bridge_resources(), both
> introduced in commit 8bb705e3e79d ("PCI: Add pci_resize_resource() for
> resizing BARs").  Should this include:
>=20
>   Fixes: 8bb705e3e79d ("PCI: Add pci_resize_resource() for resizing BARs"=
)

I don't know a case with the current code that would trigger this, thus=20
the tag was not included.

This is more preparation for future when lots of things can happen that do=
=20
not today (so this acts as an added sanity check).

--=20
 i.

--8323328-1128544652-1797280739=:44090--
