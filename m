Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C0E606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 13:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XhATDV8Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E878A112B03;
	Thu, 10 Dec 2026 13:59:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3CB1B10FC66;
 Thu, 10 Dec 2026 13:33:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796909627; x=1828445627;
 h=message-id:subject:from:to:cc:date:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=DXs4+rXWdF+4PhrWGmtMgWgqR7bycvz41pn2qKt/O40=;
 b=XhATDV8QLg/LsBE2lPK5JVfsCacx4uOost8ibwBXbUlvrS64W33qzW8c
 o0eD2TSZn2VmJ+tFIP0mrZ9AIy/LMh4Y0Rjv4bBcjrLkN2ecGHRMBQhT0
 GujkzvhpefpWFWdes69iHITnvpHyR4PPcXTR0ylE8Na21hUvOG90SDx/c
 4zMWFIXL3YnvS1roB6F7XsZ5HZCKkYNC8asiqcIzuvFuePH/VmlzKhja8
 IgN1XdClcF63PYXoEom8y9NjQzC4ObZIWJVQgPi+oA/mPOE3EE+kPyLRG
 D+2f65Yp/JNPtpe7RxXjVjn/8o5XEfcm0ZeHRslP++V41BFS0PI8LybRo Q==;
X-CSE-ConnectionGUID: I00FI0HySZmZ/otu0yxgUA==
X-CSE-MsgGUID: lUz4QHUSR0WPEVSh4mXJrw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6015949"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="6015949"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 05:33:46 -0800
X-CSE-ConnectionGUID: U6Z8ROuoQ8y4MJntzxEsjw==
X-CSE-MsgGUID: YnjtzD3vQ6iaVi5EekOjXg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15476733"
Received: from ncintean-mobl1.ger.corp.intel.com (HELO [10.245.245.225])
 ([10.245.245.225])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 05:33:44 -0800
Message-ID: <89140524884c07c439fc9bbe030c3984f3a3bb2f.camel@linux.intel.com>
Subject: Re: [RFC v2 00/11] drm/ttm, drm/xe: Per-BO host NUMA memory policy
From: Thomas =?ISO-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>
To: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>, Natalie Vock	
 <natalie.vock@gmx.de>, Arunpravin Paneer Selvam	
 <Arunpravin.PaneerSelvam@amd.com>, Huang Rui <ray.huang@amd.com>, Rodrigo
 Vivi	 <rodrigo.vivi@intel.com>
Cc: Christian =?ISO-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>, Matthew
 Auld <matthew.auld@intel.com>, Matthew Brost <matthew.brost@intel.com>, 
 dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 amd-gfx@lists.freedesktop.org
Date: Thu, 10 Dec 2026 14:33:42 +0100
In-Reply-To: <20261124062123.2431244-13-himal.prasad.ghimiray@intel.com>
References: <20261124062123.2431244-13-himal.prasad.ghimiray@intel.com>
Organization: Intel Sweden AB, Registration Number: 556189-6027
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Thu, 10 Dec 2026 13:59:41 +0000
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

On Tue, 2026-11-24 at 11:51 +0530, Himal Prasad Ghimiray wrote:
> The backing pages of an Xe system memory BO are allocated on the
> device
> local node (dev_to_node()), or on the allocating CPU's node when the
> device has none. That is fine when CPU and GPU access a buffer from
> the
> same place, but not in general:
>=20
> - On multi-socket systems, and where the GPU's PCIe/CXL link attaches
> =C2=A0 to a different node than the threads using a buffer, the cost of
> =C2=A0 accessing a BO depends on which node backs its pages. The device
> =C2=A0 local node is not always the best choice.
> - A runtime often knows where a BO should live: the node of the CPU
> =C2=A0 threads producing or consuming it, the node closest to the link th=
e
> =C2=A0 GPU uses, or a set of nodes chosen to balance memory bandwidth.
> Today
> =C2=A0 it has no way to express that for driver allocated system memory.
> - mbind()/set_mempolicy() do not help: BO pages are allocated by the
> =C2=A0 driver, not through the task's fault path, and BO CPU mappings are
> =C2=A0 VM_PFNMAP.
>=20
> This series lets userspace select a host NUMA memory policy per BO at
> creation time, using the same vocabulary as mbind(): a mode and a
> nodemask.
>=20
> UAPI:
> - New DRM_XE_GEM_CREATE_EXTENSION_SET_MEMPOLICY GEM_CREATE extension
> =C2=A0 with struct drm_xe_gem_create_mempolicy { mode, flags, nodemask,
> =C2=A0 maxnode }. The nodemask is a user pointer to an unsigned long arra=
y
> =C2=A0 of maxnode bits, as for mbind().
> - Modes:
> =C2=A0 - PREFERRED: one node, best effort, falls back under memory
> pressure
> =C2=A0=C2=A0=C2=A0 (like MPOL_PREFERRED).
> =C2=A0 - BIND: only the nodes in the mask, never falls back outside it, s=
o
> =C2=A0=C2=A0=C2=A0 the allocation fails with -ENOMEM when they are exhaus=
ted (like
> =C2=A0=C2=A0=C2=A0 MPOL_BIND).
> =C2=A0 - INTERLEAVE: pages spread round-robin across the nodes in the mas=
k
> =C2=A0=C2=A0=C2=A0 (like MPOL_INTERLEAVE).
> - Not attaching the extension keeps the current default placement.
> - Unknown modes, non-zero flags or pad, empty masks, bits at or above
> =C2=A0 maxnode, nodes without memory, PREFERRED with more than one node,
> and
> =C2=A0 BOs that can't be placed in system memory are rejected with -
> EINVAL.

I think BOs that can't be placed in system memory is harmless. Better
that the contract holds for system placement, "if any."



> - The policy is captured at creation and applied whenever the backing
> =C2=A0 pages are allocated, including late populate and shrinker restore.
> - New DRM_XE_DEVICE_QUERY_MEMPOLICY reports a bitmask of supported
> =C2=A0 modes, so userspace can probe support before creating BOs.=C2=A0



> A mode the
> =C2=A0 device cannot apply is rejected with -EOPNOTSUPP. Further modes,
> such
> =C2=A0 as weighted interleave, can be added as new mode values and
> reported
> =C2=A0 through the same query.

This is intended to be free-standing from the last bullet, right?

>=20
> TTM:
> - struct ttm_operation_ctx gains numa_info { policy, nodes }. The
> =C2=A0 default TTM_NUMA_POLICY_NONE is zero, so existing zero-initialized
> =C2=A0 users are unaffected.
> - __ttm_pool_alloc() honors the policy per allocation:
> =C2=A0 - PREFERRED allocates from the single node and may fall back.
> =C2=A0 - BIND tries the mask nodes nearest first from the local node, wit=
h
> =C2=A0=C2=A0=C2=A0 __GFP_THISNODE so it never leaves the mask.
> =C2=A0 - INTERLEAVE picks the node for each chunk from its page offset,
> =C2=A0=C2=A0=C2=A0 scaled by the allocation order as core mm does for lar=
ge folios.
> =C2=A0=C2=A0=C2=A0 If that node is short, the other mask nodes are tried =
nearest
> first
> =C2=A0=C2=A0=C2=A0 before the order is lowered.
> - Pool caches, accounting and the shrinker are already per node. Free
> =C2=A0 now trims every over-limit node instead of only the pool's default
> =C2=A0 node.
> - dma_alloc pools cannot honor a policy and return -EOPNOTSUPP.

User-space can't really whether KMD backs with dma_alloc pools, and the
UAPI is best effort (unless the BIND policy is used). We need to be
careful how we translate this to a UAPI error. I think it might be
reasonable to assume that dma_alloc pools allocate from the node the
device is attached to. But if BIND is selected and it's the wrong node,
we should return an allocation error?


Thanks,
Thomas



>=20
> Why a policy in ttm_operation_ctx rather than one ttm_pool per node
> in
> the driver:
>=20
> The NUMA placement is a property of each allocation, not of the pool.
> TTM already tracks pages per node (per-node LRUs in the pool caches,
> per-node shrinker, per-node cache limits). Carrying the policy in the
> operation context reaches populate, restore and backup through the
> existing TTM helpers, without a second NUMA aware entry point.
>=20
> One pool per node in the driver does not cover this:
> - INTERLEAVE spreads a single BO across nodes, which a pool bound to
> =C2=A0 one node cannot do.
> - TTM core helpers (ttm_tt_restore(), ttm_tt_backup(), pool debugfs)
> =C2=A0 all use the device pool. The driver would have to bypass them for
> =C2=A0 populate, restore, backup and free.
> - For dma_alloc pools, N pools mean N separate page caches that can't
> =C2=A0 share pages.
> - Every TTM driver that wants per-BO placement would have to
> duplicate
> =C2=A0 the same per-node pool handling.
>=20
> amdgpu already creates one pool per memory partition only to select
> the
> partition's node. It is converted to the operation context with
> PREFERRED, after which no caller needs a per-pool node, so the nid
> argument of ttm_pool_init() is dropped.
>=20
> Changes since v1:
> - v1 added ttm_pool_alloc_node(), ttm_tt_restore_node() and
> =C2=A0 ttm_pool_restore_and_alloc_node(). Christian asked for no secondar=
y
> =C2=A0 NUMA aware path, so the placement is now carried in struct
> =C2=A0 ttm_operation_ctx and reaches the existing TTM helpers.
> - Thomas asked for the interface to extend beyond a single node to
> the
> =C2=A0 other mempolicy modes, so the single node became a policy and a
> =C2=A0 nodemask, grouped in a numa_info sub-struct, adding BIND and
> =C2=A0 INTERLEAVE.
> - The Xe UAPI moved from the DRM_XE_GEM_CREATE_SET_PROPERTY_NUMA_NODE
> =C2=A0 property to a dedicated mempolicy extension, plus a device query
> for
> =C2=A0 the supported modes.
> - amdgpu converted from per-partition pools to the operation context,
> =C2=A0 and the nid argument of ttm_pool_init() removed.
> - Per-node cache limits enforced on free.
> - GEM_CREATE extensions are parsed once before BO creation through
> the
> =C2=A0 existing extension tables (Matt Auld).
> - NUMA_NO_NODE is kept unresolved for alloc_pages_node() so
> memoryless
> =C2=A0 nodes still fall back to numa_mem_id() (sashiko).
>=20
> v1: https://patchwork.freedesktop.org/series/177437/
>=20
>=20
> Himal Prasad Ghimiray (11):
> =C2=A0 drm/ttm: Add NUMA placement policy to ttm_operation_ctx
> =C2=A0 drm/ttm: Add TTM_NUMA_POLICY_BIND
> =C2=A0 drm/ttm: Add TTM_NUMA_POLICY_INTERLEAVE
> =C2=A0 drm/ttm/pool: enforce per-node cache limits on free
> =C2=A0 drm/amdgpu: Use ttm_operation_ctx numa_info instead of per-
> partition
> =C2=A0=C2=A0=C2=A0 pools
> =C2=A0 drm/ttm/pool: Drop the nid argument from ttm_pool_init()
> =C2=A0 drm/xe/uapi: Add GEM_CREATE host NUMA mempolicy extension
> =C2=A0 drm/xe/bo: Carry a per-BO host NUMA mempolicy
> =C2=A0 drm/xe/uapi: Wire up GEM_CREATE mempolicy extension handler
> =C2=A0 drm/xe/uapi: Add device query for supported host NUMA mempolicy
> modes
> =C2=A0 drm/xe: Implement the host NUMA mempolicy device query
>=20
> =C2=A0drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c=C2=A0=C2=A0 |=C2=A0 78 ++--=
----
> =C2=A0drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h=C2=A0=C2=A0 |=C2=A0=C2=A0 1=
 -
> =C2=A0drivers/gpu/drm/ttm/tests/ttm_pool_test.c |=C2=A0 10 +-
> =C2=A0drivers/gpu/drm/ttm/ttm_device.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 9 +-
> =C2=A0drivers/gpu/drm/ttm/ttm_pool.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 221 +++++++++++++++++++-
> -
> =C2=A0drivers/gpu/drm/xe/tests/xe_bo.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 12 +-
> =C2=A0drivers/gpu/drm/xe/tests/xe_dma_buf.c=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=
=A0=C2=A0 4 +-
> =C2=A0drivers/gpu/drm/xe/tests/xe_migrate.c=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=
=A0=C2=A0 8 +-
> =C2=A0drivers/gpu/drm/xe/xe_bo.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 229 +++++++++++++++++=
+--
> --
> =C2=A0drivers/gpu/drm/xe/xe_bo.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 6 +-
> =C2=A0drivers/gpu/drm/xe/xe_bo_types.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 24 +++
> =C2=A0drivers/gpu/drm/xe/xe_dma_buf.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 3 +-
> =C2=A0drivers/gpu/drm/xe/xe_query.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 23 +++
> =C2=A0include/drm/ttm/ttm_bo.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 37 +++=
+
> =C2=A0include/drm/ttm/ttm_pool.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 4 +-
> =C2=A0include/uapi/drm/xe_drm.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 79 ++++++++
> =C2=A016 files changed, 610 insertions(+), 138 deletions(-)
