Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD97606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 17:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ix1D1jK/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9923510EAC4;
	Sun, 27 Dec 2026 17:53:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44C6F10E992;
 Sun, 27 Dec 2026 17:53:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BD809609DB;
 Sun, 27 Dec 2026 17:53:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 423AB1F000D9;
 Sun, 27 Dec 2026 17:53:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798394003;
 bh=04N8DuhvxPb3fevBmf6pHKCDEuT2+koig9hV/GmWDc4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Ix1D1jK/UKPKxybyEQX47jKeB4Orm1QI624ddNuc5ZQwVd4Rv4nvNRZdIhz57V6LA
 F4cdqdkvLbpzSRmMGbFNhOddxolNq2MmU91K9UPAnoJ3eQhCDxbivhc2L8GY4SsnzK
 qE9JoR1NQQbc1Usm8epSPqYzc5q2nwch/LEDGkDqT7BOyMsk8Jyg5NS1yWBWh8BvoF
 n0/OhqBgMuNGItUoHsWT9Fy8Am2fqWWDdeUUiviazChVGH6ikz4w5Yi+CjAxijyavY
 LdCnT3aqQv/f67TCV+Of8JU+9T0cy2oFPTLVqQ1WPXtiwKPabZ7Oa1EgnnIpfsIoMn
 DYIXcrfO6gifA==
Message-ID: <sashiko-outbox-289717@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/2] drm/amdgpu: clear only the dirty ranges of
 partially clear blocks
To: "Arunpravin Paneer Selvam" <Arunpravin.PaneerSelvam@amd.com>,
 dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261227173716.2897676-2-Arunpravin.PaneerSelvam@amd.com>
References: <20261227173716.2897676-1-Arunpravin.PaneerSelvam@amd.com>
 <20261227173716.2897676-2-Arunpravin.PaneerSelvam@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 17:53:22 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: unbounded dirty_extents walk under entity->lock
- [Medium] drm/amdgpu: wasteful dirty-extent alloc/free churn on VRAM
  moves
--

commit 85de86e996cc7dbba3bf2c2819e2236f57a0b751
Author: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>

drm/amdgpu: clear only the dirty ranges of partially clear blocks

This commit walks per-block dirty ranges in amdgpu_ttm_clear_buffer() so
partially clear VRAM blocks only clear their dirty portions, falling back
to clearing the full 256MiB window when selective clearing needs too many
fill packets.  It also frees dirty ranges on VRAM moves that overwrite the
destination without clearing it.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_ttm.c
> index 30ec5cb9ddf5c..9d14faf99d356 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> @@ -549,6 +549,9 @@ static int amdgpu_bo_move(struct ttm_buffer_object *b=
o, bool evict,
> =20
>  	if (!old_mem || (old_mem->mem_type =3D=3D TTM_PL_SYSTEM &&
>  			 bo->ttm =3D=3D NULL)) {
> +		/* Only BO creation (no old_mem, no ttm) clears new_mem */
> +		if (new_mem->mem_type =3D=3D TTM_PL_VRAM && (old_mem || bo->ttm))
> +			amdgpu_vram_mgr_free_dirty_ranges(new_mem);
>  		amdgpu_bo_move_notify(bo, evict, new_mem);
>  		ttm_bo_move_null(bo, new_mem);
>  		return 0;
> @@ -641,6 +644,10 @@ static int amdgpu_bo_move(struct ttm_buffer_object *=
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
Does every TTM move of a userspace BO into VRAM still request
GPU_BUDDY_CLEAR_ALLOCATION, only for amdgpu_bo_move() to discard the
dirty ranges?

amdgpu_gem_create_ioctl() keeps AMDGPU_GEM_CREATE_VRAM_CLEARED set for
the BO's lifetime, so amdgpu_vram_mgr_new() still passes
GPU_BUDDY_CLEAR_ALLOCATION on eviction restores.

Under mgr->lock, gpu_buddy_remove_dirty() then detaches dirty extents
and allocates clipped boundary nodes that amdgpu_bo_move() immediately
frees, while consuming clear or mixed blocks needed by new BOs.

Skipping GPU_BUDDY_CLEAR_ALLOCATION in amdgpu_vram_mgr_new() when the
BO already has a resource would avoid this lock and slab churn on moves.

[ ... ]

> +static int amdgpu_ttm_fill_dirty(struct amdgpu_device *adev,
> +				 struct amdgpu_ttm_buffer_entity *entity,
> +				 struct gpu_dirty_range *cursor,
> +				 u64 start, u64 size,
> +				 struct dma_resv *resv,
> +				 struct dma_fence **fence,
> +				 u64 k_job_id)
> +{

[ ... ]

> +	/* Skip the dirty ranges that end before this window */
> +	while (cursor->start < cursor->end && cursor->end <=3D start)
> +		gpu_buddy_dirty_range_next(cursor);
> +
> +	/* Count the fill packets, stop once they exceed max_packets */
> +	num_packets =3D 0;
> +	for (range =3D *cursor; range.start < range.end && range.start < end;
> +	     gpu_buddy_dirty_range_next(&range)) {
> +		range_start =3D max(range.start, start);
> +		range_end =3D min(range.end, end);
> +		num_packets +=3D DIV_ROUND_UP_ULL(range_end - range_start,
> +						max_bytes);
> +		if (num_packets > max_packets)
> +			break;
> +	}

[ ... ]

>  	mutex_lock(&entity->lock);
>  	while (dst.remaining) {
>  		struct dma_fence *next;
> -		uint64_t cur_size, to;
> +		u64 cur_size, to;
> =20
>  		if (consider_clear_status && amdgpu_res_cleared(&dst)) {
>  			amdgpu_res_next(&dst, dst.size);
> @@ -2695,24 +2807,50 @@ int amdgpu_ttm_clear_buffer(struct amdgpu_ttm_buf=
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

[Severity: Medium]
Can amdgpu_ttm_fill_dirty() hold entity->lock across an unbounded walk
of block->dirty_extents on large mixed blocks?

gpu_dirty_tracker_remove_range() detaches every interior dirty extent of
a mixed block onto block->dirty_extents with no cap on node count.  On a
block larger than 256MiB with fragmented dirty ranges, window 0 stops
counting once num_packets exceeds max_packets and leaves *cursor at the
start of window 0.

On the next 256MiB window, the skip loop chases every remaining extent
node from the prior window while entity->lock is held.  That stalls
concurrent GEM BO creations and VRAM clears sharing the entity, which is
a single global lock when num_clear_entities is 1.

Since amdgpu_ttm_fill_dirty() does not use GART windows, walking
dirty_extents and counting packets could happen outside entity->lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227173716.2897=
676-1-Arunpravin.PaneerSelvam@amd.com?part=3D2
