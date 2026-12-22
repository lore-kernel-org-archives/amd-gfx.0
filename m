Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FBA4606A333
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kc/46Bnc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05E2710FC91;
	Tue, 22 Dec 2026 20:35:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 228A010FC8E;
 Tue, 22 Dec 2026 20:35:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C83AE43F30;
 Tue, 22 Dec 2026 20:35:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 904141F000D9;
 Tue, 22 Dec 2026 20:35:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797971719;
 bh=ZIVxgVCRbn8Y/XGPOqHL7FP8UZqIxIWmmp2+A4vFPTg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Kc/46BncqlqRNnE0WFJ2UySvd6+rcI7b/SkL+4cIbeh4JlMqzZB82yOzftvTT93Ib
 c3dnQ7m8yJCN3xIxP8rkgJaut0UohmP+66Kr6oOh64w3oaIZzmUVcfMvg3wGO9BhnP
 JEG+9borvo7/4/sJYCkc3XRpHjejg1Ao6ngeBjssHK/9cA4y6c6v+xerysdw7JLAL2
 QHb2wdPStRM51oxjqCf+O1n5JnLXrI6+QY2Cmr0RoRnMu07OuFVIMX6yDks6nRI70M
 WfBXyNsX8RE9cBkg6kcFWaUjSXARhnlKRkUAaMx7xsWv5jyYRH1NTUcipX2lUsqiOz
 HjcbIhoHmRCrw==
Message-ID: <sashiko-outbox-284940@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 2/5] drm/radeon: make ring and IB writes visible to
 the GPU on parisc
To: "Matt Turner" <mattst88@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222-b4-parisc-radeon-coherency-v1-2-116577b78bd9@gmail.com>
References: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
 <20261222-b4-parisc-radeon-coherency-v1-2-116577b78bd9@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 20:35:19 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/radeon: NULL/stale page deref on userptr BOs in
  radeon_bo_kmap_linear()
- [Medium] drm/radeon: radeon_bo_kmap_linear() skips PA-RISC AGP GTT BOs
- [Medium] drm/radeon: incoherent vmap() fallback for non-contiguous GTT
  BOs on parisc
- [Low] drm/radeon: bypassing TTM kmap misses ttm_bo_vmap() and other
  TTM drivers
- [Low] drm/radeon: CONFIG_PARISC snooping assumption fails on
  non-coherent PA1.1
--

commit c31409a054f980630d9deca610663e29e2b31127
Author: Matt Turner <mattst88@gmail.com>

drm/radeon: make ring and IB writes visible to the GPU on parisc

On PA-RISC, this commit adds radeon_bo_kmap_linear() so radeon_bo_kmap()
returns the kernel linear-map address for physically contiguous cached GTT
buffer objects instead of vmap()ing them.

> diff --git a/drivers/gpu/drm/radeon/radeon_object.c b/drivers/gpu/drm/rad=
eon/radeon_object.c
> index bf94fa86f29c6..b8975895e6bd4 100644
> --- a/drivers/gpu/drm/radeon/radeon_object.c
> +++ b/drivers/gpu/drm/radeon/radeon_object.c

[ ... ]

> @@ -215,6 +216,38 @@ int radeon_bo_create(struct radeon_device *rdev,
>  	return 0;
>  }
> =20
> +/*
> + * ttm_bo_kmap() vmap()s a buffer of more than one page. PA-RISC DMA sno=
ops
> + * the cache at the kernel linear-map address, so writes through the vmap
> + * alias must be flushed, and flush_kernel_vmap_range() on PA8800/PA8900
> + * flushes the whole data cache on every CPU. If the pages of a cached G=
TT
> + * BO are physically contiguous, return their linear-map address instead,
> + * which needs no flush. TTM allocates the largest blocks it can, so only
> + * fragmented memory should break up a BO as small as the ring.
> + */

[Severity: Low]
Does the claim that PA-RISC DMA snoops the linear-map address hold across
all CONFIG_PARISC platforms?

Non-coherent PA1.1 systems (PA7100LC/PA7300LC under CONFIG_PA11) select
ARCH_HAS_SYNC_DMA_FOR_DEVICE and flush even linear-map addresses in
arch_sync_dma_for_device(), so returning a cached linear-map address
without flushing still leaves ring and IB writes non-coherent on those
machines.

> +static void *radeon_bo_kmap_linear(struct radeon_bo *bo)
> +{
> +	struct ttm_buffer_object *tbo =3D &bo->tbo;
> +	struct ttm_tt *ttm =3D tbo->ttm;
> +	unsigned long i, pfn;
> +
> +	if (!IS_ENABLED(CONFIG_PARISC) || !tbo->resource ||
> +	    tbo->resource->mem_type !=3D TTM_PL_TT || !ttm || !ttm->pages ||
> +	    !ttm_tt_is_populated(ttm) || ttm->caching !=3D ttm_cached)
> +		return NULL;

[Severity: Medium]
Does checking ttm->caching !=3D ttm_cached skip all PA-RISC AGP GTT BOs?

When radeon.agpmode !=3D -1 under CONFIG_AGP_PARISC, ttm_agp_tt_create()
hardcodes ttm->caching to ttm_write_combined.  Because parisc-agp sets
cant_use_aperture =3D true and ttm_prot_from_caching() has no __hppa__
branch, ttm_bo_kmap() still creates a cached vmap() alias.

parisc_agp_mask_memory() programs Pluto's coherence index from
phys_to_virt(pa), so AGP DMA does not snoop that vmap() alias and the
ring and IB tests still time out in AGP mode.

> +
> +	pfn =3D page_to_pfn(ttm->pages[0]);

[Severity: High]
Can page_to_pfn(ttm->pages[0]) cause a NULL pointer dereference on a
userptr BO?

radeon_ttm_tt_populate() marks userptr BOs with TTM_TT_FLAG_EXTERNAL
without filling ttm->pages, yet ttm_tt_is_populated(ttm) becomes true.
radeon_ttm_backend_bind() ignores radeon_ttm_tt_pin_userptr() errors, so
a failed pin leaves ttm->pages[] NULL (or holding released pages).

Via DRM_IOCTL_RADEON_CS on the UVD ring, radeon_uvd_cs_msg() calls
radeon_bo_kmap() and hits page_to_pfn(NULL), crashing under
CONFIG_SPARSEMEM.  Multi-page BOs previously returned -ENOMEM safely
from vmap_pages_pte_range().

Rejecting TTM_TT_FLAG_EXTERNAL and checking ttm->pages[i] for NULL would
avoid this regression.

> +	for (i =3D 1; i < ttm->num_pages; i++) {
> +		if (page_to_pfn(ttm->pages[i]) !=3D pfn + i) {
> +			dev_warn_once(bo->rdev->dev,
> +				      "GTT BO is not contiguous, its kernel mapping is not coherent\=
n");
> +			return NULL;
> +		}
> +	}

[Severity: Medium]
Is falling back to an unflushed vmap() safe when a GTT BO is not
physically contiguous?

The 1 MiB CP ring and IB pool require order-8 blocks, but
ttm_pool_alloc_page() uses __GFP_NORETRY for multi-page orders and falls
back to smaller orders under fragmentation (such as during resume in
radeon_sa_bo_manager_start()).  Non-power-of-two BOs are always split.

When that happens, ring or IB tests fail and other kernel-mapped GTT BOs
such as the IH ring silently read or write stale data, while
dev_warn_once() suppresses warnings after the first non-contiguous BO.

[ ... ]

> @@ -231,11 +264,14 @@ int radeon_bo_kmap(struct radeon_bo *bo, void **ptr)
>  		}
>  		return 0;
>  	}
> -	r =3D ttm_bo_kmap(&bo->tbo, 0, PFN_UP(bo->tbo.base.size), &bo->kmap);
> -	if (r) {
> -		return r;
> +	bo->kptr =3D radeon_bo_kmap_linear(bo);
> +	if (!bo->kptr) {
> +		r =3D ttm_bo_kmap(&bo->tbo, 0, PFN_UP(bo->tbo.base.size),
> +				&bo->kmap);
> +		if (r)
> +			return r;
> +		bo->kptr =3D ttm_kmap_obj_virtual(&bo->kmap, &is_iomem);
>  	}
> -	bo->kptr =3D ttm_kmap_obj_virtual(&bo->kmap, &is_iomem);

[Severity: Low]
Should this contiguous linear-map fast path live in TTM
(ttm_bo_kmap_ttm() and ttm_bo_vmap()) rather than bypassing
ttm_bo_kmap() in radeon?

Handling it in radeon_bo_kmap() duplicates TTM's mapping checks, skips
ttm_mem_io_reserve(), ttm_bo_populate(), and bo->kmap tracking, and
reaches into TTM_TT_FLAG_PRIV_POPULATED via ttm_tt_is_populated().

It also leaves radeon's GEM vmap path (drm_gem_ttm_vmap() ->
ttm_bo_vmap()) and other TTM drivers such as amdgpu (which commit
"drm: disable write-combined GTT memory on parisc" keeps cached on
PA-RISC) with the same vmap() cache-aliasing issue.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-parisc-=
radeon-coherency-v1-0-116577b78bd9@gmail.com?part=3D2
