Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65882606A32D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 11:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5MvIeKI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4FED711221E;
	Wed,  9 Dec 2026 11:34:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3ABA111221B;
 Wed,  9 Dec 2026 11:34:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D446D41FD4;
 Wed,  9 Dec 2026 11:34:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 880D71F0092B;
 Wed,  9 Dec 2026 11:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796816089;
 bh=p0f9IShBLEgSeyZOSMce7SlPdABs3EplDoC86Gtr1tU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=O5MvIeKI7LD/ITz673H+QdMCt49rkUZwT5PBWpZs+Yuh0oKkxoiLTN53sf2tACRuJ
 fqS7Gv0fNuNaDtSziUYcyeLA7wm3aNTrYxmD5xDjTZ1+Jt5KA4+R0uy16jzQ0D2y7F
 hpP6gkQmSnU8l6DFNk20zDsAaTo1lD4p6FoJHglec8QwZ/5sMHR4u5WjptEFwDyxfR
 PuPnOjuirFJePO3kahgtnsONuQZNonRynTlDRqNAu/QuSr+LK3SgSqYjP8kRHAEy3f
 Jf4mTBjAs8OVz2QFlHcI7U+Go0xNAdcEPq8ep0P+VIDTp1LqM/xzoWoN08QcuVQBZl
 KjK3T4zHKEGzw==
Message-ID: <sashiko-outbox-258593@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gpu/buddy: clear only the dirty parts of mixed blocks
To: "Arunpravin Paneer Selvam" <Arunpravin.PaneerSelvam@amd.com>,
 dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209111536.253063-1-Arunpravin.PaneerSelvam@amd.com>
References: <20261209111536.253063-1-Arunpravin.PaneerSelvam@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 11:34:49 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] gpu/buddy: unbounded GFP_KERNEL kmalloc_array() in
  gpu_buddy_remove_dirty()
- [High] drm/amdgpu: O(N^2) dirty-range scan in amdgpu_res_next_dirty()
- [High] drm/amdgpu: unbounded per-range SDMA clear jobs in
  amdgpu_ttm_clear_buffer()
- [Medium] gpu/buddy: gpu_buddy_block_trim() discards dirty_ranges on
  mixed blocks
- [Medium] gpu/buddy: gpu_buddy_remove_dirty() over-allocates and
  retains dirty_ranges
- [Low] drm/amdgpu: kernel-doc for len contradicts
  amdgpu_res_next_dirty() behavior
--

commit e88b556d53c43313e80789fb2cc61ea687c1eeb1
Author: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>

gpu/buddy: clear only the dirty parts of mixed blocks

When allocating a partially clear (mixed) buddy block, this commit records
its overlapping dirty extents on the block and updates amdgpu's VRAM clear
path to clear only those dirty sub-ranges instead of the whole block.

> diff --git a/drivers/gpu/buddy.c b/drivers/gpu/buddy.c
> index a1e9f5ebe05af..e8b857447fa76 100644
> --- a/drivers/gpu/buddy.c
> +++ b/drivers/gpu/buddy.c

[ ... ]

> @@ -613,9 +644,38 @@ static struct gpu_buddy_block *gpu_block_alloc(struc=
t gpu_buddy *mm,
>  static void gpu_block_free(struct gpu_buddy *mm,
>  			   struct gpu_buddy_block *block)
>  {
> +	kfree(block->dirty_ranges);
>  	kmem_cache_free(slab_blocks, block);
>  }
> =20
> +static void gpu_buddy_remove_dirty(struct gpu_buddy *mm,
> +				   struct gpu_buddy_block *block)
> +{
> +	u64 start =3D gpu_buddy_block_offset(block);
> +	u64 size =3D gpu_buddy_block_size(mm, block);
> +	struct gpu_dirty_range *ranges =3D NULL;
> +	unsigned int num_ranges =3D 0;
> +
> +	if (gpu_buddy_block_is_clear(block))
> +		return;
> +
> +	if (block->has_clear) {
> +		num_ranges =3D gpu_dirty_tracker_count(&mm->dirty, start, size);
> +		if (num_ranges)
> +			ranges =3D kmalloc_array(num_ranges, sizeof(*ranges),
> +					       GFP_KERNEL);
> +	}

[Severity: High]
Can kmalloc_array() here exceed KMALLOC_MAX_SIZE and trigger a
WARN_ON_ONCE_GFP() splat in ___kmalloc_large_node()?

amdgpu_vram_mgr_init() uses 4 KiB chunks over multi-GiB VRAM, so an
unprivileged user calling DRM_IOCTL_AMDGPU_GEM_CREATE with 8 KiB alignment
can create a 4 GiB mixed block with 524,288 dirty extents (8 MiB, exceeding
the 4 MiB KMALLOC_MAX_SIZE on x86_64).

Even below KMALLOC_MAX_SIZE, bare GFP_KERNEL without __GFP_NOWARN |
__GFP_NORETRY triggers direct reclaim and compaction while holding
mgr->lock in amdgpu_vram_mgr_new(), stalling concurrent VRAM allocations
for an optimization that already falls back to a full-block clear.

Capping num_ranges or using kvmalloc_array() with __GFP_NOWARN |
__GFP_NORETRY and kvfree() would avoid both the warning and lock stalls.

> +
> +	gpu_dirty_tracker_remove_range(&mm->dirty, start, size, ranges,
> +				       num_ranges);
> +
> +	if (!ranges)
> +		return;
> +
> +	block->dirty_ranges =3D ranges;
> +	block->num_dirty_ranges =3D num_ranges;
> +}

[Severity: Medium]
Should gpu_buddy_remove_dirty() skip saving dirty_ranges when
GPU_BUDDY_CLEAR_ALLOCATION is not set, and should drivers be able to free
the array once initial clearing finishes?

Both callers (__alloc_range() and gpu_buddy_alloc_blocks()) have flags,
and block_incompatible() allows non-clear allocations such as
amdgpu_vm_pt_create() and amdgpu_vram_mgr_do_reserve() to receive mixed
blocks.  Those allocations now pay an extra RB-tree walk and slab
allocation under mgr->lock for dirty_ranges that are never read.

For cleared BOs, dirty_ranges is only read once during amdgpu_bo_create()
-> amdgpu_ttm_clear_buffer(), yet there is no helper to release it
afterwards, pinning the arrays in slab memory for the entire BO lifetime
(and again unused if the BO is evicted to GTT and migrated back to VRAM).

[ ... ]

> @@ -1901,7 +1959,8 @@ int gpu_buddy_block_trim(struct gpu_buddy *mm,
>  		if (!was_clear) {
>  			gpu_dirty_tracker_remove_range(&mm->dirty,
>  						       gpu_buddy_block_offset(block),
> -						       gpu_buddy_block_size(mm, block));
> +						       gpu_buddy_block_size(mm, block),
> +						       NULL, 0);
>  		}
>  		if (was_clear)
>  			block->header |=3D GPU_BUDDY_HEADER_CLEAR;

[Severity: Medium]
Does gpu_buddy_block_trim() discard block->dirty_ranges on mixed blocks
and mark the whole block dirty?

When gpu_buddy_alloc_blocks() trims a rounded-up or contiguous allocation,
was_clear is false for a mixed block, so gpu_buddy_block_trim() marks the
entire original range dirty in mm->dirty and calls __mark_free(), which
frees block->dirty_ranges.

The kept sub-blocks then lose their saved dirty ranges and get cleared in
full, the trimmed-off free remainder is poisoned as fully dirty, and an
__alloc_range() error leaves the restored block without dirty_ranges too.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_res_cursor.h b/drivers/gpu=
/drm/amd/amdgpu/amdgpu_res_cursor.h
> index 6650b1194c0f2..e9a1f27ae3c34 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_res_cursor.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_res_cursor.h
> @@ -192,4 +192,48 @@ static inline bool amdgpu_res_cleared(struct amdgpu_=
res_cursor *cur)
>  	return true;
>  }
> =20
> +/**
> + * amdgpu_res_next_dirty - find the next dirty range
> + *
> + * @cur: the cursor to check
> + * @skip: returns the number of clean bytes to skip from @cur
> + * @len: returns the number of dirty bytes after @skip, 0 if none

[Severity: Low]
Does the kernel-doc for @len contradict what amdgpu_res_next_dirty()
actually returns?

When ranges[i].start > cur->start, the function sets *skip to the clean
prefix and sets *len =3D 0 even though a dirty range follows.  *skip and
*len are mutually exclusive, so a caller written against the doc could
treat *len =3D=3D 0 as meaning no dirty bytes remain in the node.

[ ... ]

> +	for (i =3D 0; i < num_ranges; i++) {
> +		if (ranges[i].end <=3D cur->start)
> +			continue;
> +		if (ranges[i].start >=3D cur->start + cur->size)
> +			break;
> +		if (ranges[i].start > cur->start) {
> +			*skip =3D ranges[i].start - cur->start;
> +			*len =3D 0;
> +		} else {
> +			*len =3D min_t(u64, ranges[i].end - cur->start, cur->size);
> +		}
> +		return;
> +	}

[Severity: High]
Will restarting this loop from i =3D 0 on every call cause O(N^2) CPU
spinning in amdgpu_ttm_clear_buffer()?

amdgpu_ttm_clear_buffer() calls amdgpu_res_next_dirty() twice per range
while holding entity->lock and bo->tbo.base.resv.  On a fragmented 512 MiB
mixed block with 65,536 4 KiB dirty ranges, that is ~4.3 billion iterations
in one uninterruptible ioctl, stalling concurrent VRAM clears.

Binary searching the sorted ranges[] array or tracking the current range
index in struct amdgpu_res_cursor would avoid the quadratic scan.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_ttm.c
> index aafc120cf4f00..5fa4ffc6260f4 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> @@ -2693,16 +2693,26 @@ int amdgpu_ttm_clear_buffer(struct amdgpu_ttm_buf=
fer_entity *entity,
> =20
>  	mutex_lock(&entity->lock);
>  	while (dst.remaining) {
> +		u64 cur_size, to, skip, len;
>  		struct dma_fence *next;
> -		uint64_t cur_size, to;
> =20
>  		if (consider_clear_status && amdgpu_res_cleared(&dst)) {
>  			amdgpu_res_next(&dst, dst.size);
>  			continue;
>  		}
> =20
> +		/* Only clear the dirty parts of a partially clear block */
> +		skip =3D 0;
> +		len =3D dst.size;
> +		if (consider_clear_status)
> +			amdgpu_res_next_dirty(&dst, &skip, &len);
> +		if (!len) {
> +			amdgpu_res_next(&dst, skip);
> +			continue;
> +		}
> +
>  		/* Never fill more than 256MiB at once to avoid timeouts */
> -		cur_size =3D min(dst.size, 256ULL << 20);
> +		cur_size =3D min(len, 256ULL << 20);
> =20
>  		r =3D amdgpu_ttm_map_buffer(entity, &bo->tbo, bo->tbo.resource, &dst,
>  					  0, false, &cur_size, &to, &vm_needs_flush, false);

[Severity: High]
Can submitting one SDMA clear job per dirty range exhaust
AMDGPU_IB_POOL_DELAYED on fragmented mixed blocks?

AMDGPU_IB_POOL_DELAYED is 1 MiB with 256-byte alignment (4,096 slots
GPU-wide).  A fragmented 64 MiB mixed block with 8,192 4 KiB dirty ranges
submits 8,192 separate fill jobs, exhausting the pool and blocking
uninterruptibly in drm_suballoc_new() under entity->lock and resv.

This stalls concurrent VM updates and TTM moves across the GPU; batching
fill packets into one IB or falling back to a whole-block clear above a
fragmentation threshold would avoid it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209111536.2530=
63-1-Arunpravin.PaneerSelvam@amd.com?part=3D1
