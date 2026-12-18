Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D44606A331
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 10:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VP/iT5+c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D5C91135B6;
	Fri, 18 Dec 2026 10:56:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A25F41135B2;
 Fri, 18 Dec 2026 10:56:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 278896023C;
 Fri, 18 Dec 2026 10:56:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2C491F000DA;
 Fri, 18 Dec 2026 10:56:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797591366;
 bh=ysPo7gZEbSM2scjZc13x4yGLs19LdQpAwuE2KyI8i5w=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=VP/iT5+cOp6YisZl6CjdD13CHTwU2Y9Y8FeNiAbEQWwUzikwjtJkqvtd1Iclvmt6N
 HwpB27TMhbn+tenQCFdy231yNT27S2B+T3/dyylSugAxirXrpZ18ZJx8VIO4lUeJyi
 RZEisuBaMMze6fPDGCM1Eegcc8mIVrXc6lZ1vWKEFfaaNehyNeuxN+0vGMwn6PtaEs
 G1vWRi4fG7JVy7cTlfQjnb+D/trhim0yzgO7EPSr+928oBIDgXWFXHl1FeX4udXwQp
 sdIqgq8x1eK9RqdE8tfmDU1/48lH/N9ODGtISp71PJkM/S2kdIezbTAASGLyOFIKrT
 IwOtOB+Eik7EA==
Message-ID: <sashiko-outbox-277375@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] drm/amdgpu: clear only the dirty ranges of
 partially clear blocks
To: "Arunpravin Paneer Selvam" <Arunpravin.PaneerSelvam@amd.com>,
 dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218104101.2322000-2-Arunpravin.PaneerSelvam@amd.com>
References: <20261218104101.2322000-1-Arunpravin.PaneerSelvam@amd.com>
 <20261218104101.2322000-2-Arunpravin.PaneerSelvam@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 10:56:06 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: amdgpu_bo_move() skips freeing dirty ranges on
  early return
- [Medium] drm/amdgpu: freeing dirty extents with cond_resched() under
  entity->lock
--

commit 8c1d6c73cb8d193fd7d9f5696d44792412ec9c31
Author: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>

drm/amdgpu: clear only the dirty ranges of partially clear blocks

This patch walks the dirty ranges of partially clear VRAM blocks in
amdgpu_ttm_clear_buffer() to zero only the dirty portions, falling back to
clearing a full 256MiB window when selective clearing needs too many fill
packets. It also drops a resource's dirty ranges after a move into VRAM.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_ttm.c
> index 30ec5cb9ddf5c..cc99ce257c77d 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> @@ -641,6 +641,10 @@ static int amdgpu_bo_move(struct ttm_buffer_object *=
bo, bool evict,
>  			return r;
>  	}
> =20
> +	/* Moves overwrite new_mem without clearing, so drop any dirty ranges */
> +	if (new_mem->mem_type =3D=3D TTM_PL_VRAM)
> +		amdgpu_vram_mgr_free_dirty_ranges(new_mem);
> +
>  	/* update statistics after the move */
>  	if (evict)
>  		atomic64_inc(&adev->num_evictions);

[Severity: Medium]
Does amdgpu_bo_move() miss freeing dirty ranges on its early null-move
return path?

When a discardable userspace BO is evicted, ttm_bo_pipeline_gutting() frees
bo->resource while leaving bo->ttm non-NULL. Re-validating it into VRAM
still sets GPU_BUDDY_CLEAR_ALLOCATION in amdgpu_vram_mgr_new(), and
amdgpu_bo_move() returns early on !old_mem without freeing dirty_extents.

Because amdgpu_ttm_clear_buffer() does not run on re-validation, those
gpu_dirty_extent entries stay pinned on the BO until it is evicted again or
destroyed. Freeing dirty ranges on that early return when
new_mem->mem_type =3D=3D TTM_PL_VRAM && (old_mem || bo->ttm) would avoid th=
is.

[ ... ]

> @@ -2695,19 +2804,45 @@ int amdgpu_ttm_clear_buffer(struct amdgpu_ttm_buf=
fer_entity *entity,
>  		/* Never fill more than 256MiB at once to avoid timeouts */
>  		cur_size =3D min(dst.size, 256ULL << 20);
> =20
> -		r =3D amdgpu_ttm_map_buffer(entity, &bo->tbo, bo->tbo.resource, &dst,
> -					  0, false, &cur_size, &to, &vm_needs_flush, false);
> -		if (r)
> -			goto error;
> +		/* Only clear the dirty parts of a partially clear block */
> +		if (consider_clear_status && dst.mem_type =3D=3D TTM_PL_VRAM) {
> +			/* Carry one dirty-range cursor across a block's windows */
> +			if (dst.node !=3D dirty_block) {
> +				dirty_block =3D dst.node;
> +				gpu_buddy_dirty_range_first(mm, dirty_block,
> +							    &dirty);
> +			}
> =20
> -		r =3D amdgpu_ttm_fill_mem(adev, entity,
> -					0, to, cur_size, resv,
> -					&next, vm_needs_flush, k_job_id);
> -		if (r)
> -			goto error;
> +			r =3D amdgpu_ttm_fill_dirty(adev, entity, &dirty,
> +						  dst.start, cur_size, resv,
> +						  &next, k_job_id);
> +			if (r)
> +				goto error;
> =20
> -		dma_fence_put(fence);
> -		fence =3D next;
> +			/* Dirty ranges are not needed once the block is cleared */
> +			if (cur_size =3D=3D dst.size) {
> +				gpu_buddy_block_free_dirty_ranges(dst.node);
> +				dirty_block =3D NULL;
> +			}

[Severity: Medium]
Can calling gpu_buddy_block_free_dirty_ranges() here stall concurrent
clearers on entity->lock?

gpu_buddy_block_free_dirty_ranges() -> gpu_dirty_extents_free() calls
kmem_cache_free() and cond_resched() per detached extent. On a fragmented
block, preempting under entity->lock stalls concurrent VRAM BO allocations
sharing the small clear_entities pool (sized by num_buffer_funcs_scheds).

Since block->dirty_extents is owned by the BO and does not require
entity->lock, freeing them after mutex_unlock(&entity->lock) (for example
via amdgpu_vram_mgr_free_dirty_ranges(bo->tbo.resource)) would avoid
holding the shared lock across slab teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218104101.2322=
000-1-Arunpravin.PaneerSelvam@amd.com?part=3D2
