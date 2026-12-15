Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41408606A339
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 03:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FNDz0Snj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D9E510E4F4;
	Tue, 15 Dec 2026 03:51:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 128E410E249;
 Tue, 15 Dec 2026 03:51:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E5D36449DB;
 Tue, 15 Dec 2026 03:51:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACF6E1F01565;
 Tue, 15 Dec 2026 03:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797306709;
 bh=hzbLw2Qhc+82ATE1TIrcSg+CfuQwqVoLekvQ6h3cQAM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FNDz0Snjl6ntYOOCxuettYTMgR/5DAQxMScBGB7c+y3uBXynsSFWYUFaHBsSYjcG/
 m0Jv3jz0tFU+BXiihIFVWCXyJVmJho7XdPq7MD7BwwQ2Jtioo0Y7QZIg/cX0IUPvIy
 VjhyU4xSrfAEP83Q9rkGkdfIcXi1B5q4cKXXkusoMSltNSEKwsgEtfWGxd/scxiXEM
 9MjMoUSOvs5mEScTdWdczaRh1wSRyLMw9c90hA76eIK8DkitSy5+9MhDAV1nXBzNBn
 DjiVNKeOmxQpWLH5wSgLDCjuxNqsa4hgMZyHMjW4L1iK2KNDLJMP8EMGDVjC6G0hSn
 30T/rwcFyim5g==
Message-ID: <sashiko-outbox-269959@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm: Ignore device private memory in drm_need_swiotlb()
To: "Bedis Nbiba" <bedisnbiba@gmail.com>, dri-devel@lists.freedesktop.org
Cc: amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215033825.27519-1-bedisnbiba@gmail.com>
References: <20261215033825.27519-1-bedisnbiba@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 03:51:49 +0000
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm: unlocked tmp->desc read in drm_need_swiotlb() races with
  insertion
- [Low] drm: Fixes trailer cites amdkfd commit instead of DRM commit
  82626363a217
--

commit c9f5fbd33f1c9e820348fe5ecf9276559b789f35
Author: Bedis Nbiba <bedisnbiba@gmail.com>

> drm: Ignore device private memory in drm_need_swiotlb()
>
> drm_need_swiotlb() returns true when any top level iomem resource ends
> above the DMA mask. Device private memory registered with
> devm_request_free_mem_region() is placed near the top of the physical
> address space. So once amdkfd registers the HMM region of a dGPU (just
> below 2^46 here), subsequent callers of drm_need_swiotlb(44) are told
> they need swiotlb.
>
> On a desktop with a Navi 33 dGPU and a Phoenix APU, the dGPU probes
> first and the APU's TTM pool then gets TTM_ALLOCATION_POOL_USE_DMA_ALLOC,
> so all its pages come from dma_alloc_attrs(). All real memory and MMIO
> on that machine is below 1 TiB. As a side effect GPUActive reads 0 and
> GPUReclaim grows past the size of RAM, because the DMA pool path doesn't
> keep NR_GPU_ACTIVE and NR_GPU_RECLAIM balanced. That accounting bug has
> its own fix. This patch only stops the APU from taking the DMA path.
>
> Device private ranges only reserve PFNs for ZONE_DEVICE pages and
> impose no DMA addressing requirement. Skip them when looking for the
> highest iomem address.
>
> Fixes: 814ab9930cfd ("drm/amdkfd: register HMM device private zone")
> Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6208
> Signed-off-by: Bedis Nbiba <bedisnbiba@gmail.com>

[Severity: Low]
Should the Fixes tag point to the DRM commit that introduced the
iomem_resource scan instead of the amdkfd caller?

Commit 814ab9930cfd ("drm/amdkfd: register HMM device private zone") is
only one of several callers of devm_request_free_mem_region().  The
unconditional iomem_resource.child loop was introduced after
IORES_DESC_DEVICE_PRIVATE_MEMORY existed, so this looks like:

  Fixes: 82626363a217 ("drm: add func to get max iomem address v2")

> diff --git a/drivers/gpu/drm/drm_cache.c b/drivers/gpu/drm/drm_cache.c
> index 2eed55b46e298..98526b02ae9ef 100644
> --- a/drivers/gpu/drm/drm_cache.c
> +++ b/drivers/gpu/drm/drm_cache.c
> @@ -201,8 +201,15 @@ bool drm_need_swiotlb(int dma_bits)
>  	if (cc_platform_has(CC_ATTR_MEM_ENCRYPT))
>  		return true;
> =20
> -	for (tmp =3D iomem_resource.child; tmp; tmp =3D tmp->sibling)
> +	for (tmp =3D iomem_resource.child; tmp; tmp =3D tmp->sibling) {
> +		/*
> +		 * Device private ranges reserve synthetic PFNs for ZONE_DEVICE
> +		 * pages and impose no DMA addressing requirements.
> +		 */
> +		if (tmp->desc =3D=3D IORES_DESC_DEVICE_PRIVATE_MEMORY)
> +			continue;
>  		max_iomem =3D max(max_iomem,  tmp->end);
> +	}
> =20
>  	return max_iomem > ((u64)1 << dma_bits);
>  }

[Severity: Medium]
Can this unlocked read of tmp->desc race with get_free_mem_region()
inserting a device private resource during concurrent multi-GPU probe?

In kernel/resource.c, get_free_mem_region() holds write_lock(&resource_lock)
while linking the new resource into iomem_resource with IORES_DESC_NONE via
__request_region_locked(), calling devres_add(), and only then assigning
res->desc =3D IORES_DESC_DEVICE_PRIVATE_MEMORY:

CPU0                                CPU1
devm_request_free_mem_region()
  get_free_mem_region()
    write_lock(&resource_lock)
    __request_region_locked()
      res->desc =3D IORES_DESC_NONE
      __request_resource(...)
    devres_add(...)
                                    drm_need_swiotlb()
                                      tmp->desc  <-- sees IORES_DESC_NONE
                                      max_iomem =3D max(max_iomem, tmp->end)
    res->desc =3D desc
    write_unlock(&resource_lock)

Because drm_need_swiotlb() walks iomem_resource without resource_lock, a
concurrent reader can observe the intermediate IORES_DESC_NONE value, fold
the synthetic high address into max_iomem, and spuriously force the probing
GPU onto the TTM_ALLOCATION_POOL_USE_DMA_ALLOC path.

Walking iomem_resource through a resource_lock-protected helper in
kernel/resource.c would avoid this data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215033825.2751=
9-1-bedisnbiba@gmail.com?part=3D1
