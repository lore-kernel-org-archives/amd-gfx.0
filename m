Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62DDB606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 10:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksURZvWk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03F0A10EE47;
	Thu, 17 Dec 2026 10:35:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1240E10EDEB;
 Thu, 17 Dec 2026 10:35:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 43EC061CF6;
 Thu, 17 Dec 2026 10:35:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1CE01F01564;
 Thu, 17 Dec 2026 10:35:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797503723;
 bh=d9acCyZIkpDKB0qxLeXCBZPkxdRLylwAkgzVxKpil7w=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ksURZvWk652fPq0b913rlY4gDqsbNJydAPOjeaoNMjD+Imb/3ZX6Yy5dObJSsz/AE
 ue8bKMqwOmfiq7T9x2zdHIs8Vu6dEbenbYikl1xbnQNXaNi1IDgl5OCQZTDvnSgzBu
 c5rWPYgPcE3TAc0ftkgw8cSGVgFdpGyP5AgclvFSaJvM5KcSaOb8uepwwZbopSQ0pn
 XIhfim38y/Z5zxw5sUZBCQ3CjmLgALe1HppxhYwYK4uNTFM5GfMo7sikA6FV3WetTo
 RcsB/d+UTeZfE0eplMBJENQUCugPrWyQ5E4wkfxesgHsYANLxb4YGLxtMwOBDz8dco
 t5SCLugIEvOVw==
Message-ID: <sashiko-outbox-275060@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] gpu/buddy: track the dirty ranges of partially
 clear blocks
To: "Arunpravin Paneer Selvam" <Arunpravin.PaneerSelvam@amd.com>,
 dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217101736.2110845-1-Arunpravin.PaneerSelvam@amd.com>
References: <20261217101736.2110845-1-Arunpravin.PaneerSelvam@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:35:22 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] gpu/buddy: redundant O(E log N) dirty-extent restore/detach
  churn on trim
- [Medium] gpu/buddy: stale dirty_extents on OOM rollback in
  gpu_buddy_block_trim()
- [Medium] gpu/buddy: unbounded dirty-extent detachment in
  gpu_buddy_remove_dirty()
--

commit e800aba2ff97e974cdfccc75bfe87b9452d00e7a
Author: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>

gpu/buddy: track the dirty ranges of partially clear blocks

This patch detaches dirty extents from the dirty tracker onto allocated
mixed blocks during clear allocations so drivers can iterate and clear
only the dirty sub-ranges via gpu_buddy_for_each_dirty_range().

> diff --git a/drivers/gpu/buddy.c b/drivers/gpu/buddy.c
> index a1e9f5ebe05af..fc0318d5cdc75 100644
> --- a/drivers/gpu/buddy.c
> +++ b/drivers/gpu/buddy.c

[ ... ]

> +static void gpu_buddy_remove_dirty(struct gpu_buddy *mm,
> +				   struct gpu_buddy_block *block,
> +				   unsigned long flags)
> +{
> +	u64 start =3D gpu_buddy_block_offset(block);
> +	u64 size =3D gpu_buddy_block_size(mm, block);
> +	struct list_head *out =3D NULL;
> +
> +	INIT_LIST_HEAD(&block->dirty_extents);
> +
> +	if (gpu_buddy_block_is_clear(block))
> +		return;
> +
> +	if (block->has_clear && (flags & GPU_BUDDY_CLEAR_ALLOCATION))
> +		out =3D &block->dirty_extents;
> +
> +	gpu_dirty_tracker_remove_range(&mm->dirty, start, size, out);
> +}

[Severity: Medium]
Can detaching an unbounded number of dirty extents on every
GPU_BUDDY_CLEAR_ALLOCATION pin slab_extents across live BO lifetimes and
cause allocator-lock latency spikes under fragmentation?

In amdgpu, userspace GEM and KFD VRAM BOs keep
AMDGPU_GEM_CREATE_VRAM_CLEARED in bo->flags, so amdgpu_vram_mgr_new()
still sets GPU_BUDDY_CLEAR_ALLOCATION when amdgpu_bo_move() migrates a BO
into VRAM.  Because the move path blits or copies data without calling
amdgpu_ttm_clear_buffer() or gpu_buddy_block_free_dirty_ranges(), the
detached extents stay pinned until amdgpu_vram_mgr_del() frees them.

gpu_dirty_tracker_remove_range() also has no cap on detached extents (up
to block_size / (2 * chunk_size)), even when a driver falls back to
whole-block clearing, and gpu_dirty_extents_free() walks that list
without cond_resched() while holding the allocator lock in __mark_free()
and gpu_block_free().  Capping the detached extent count, gating
detachment behind an opt-in or dropping ranges on moves, and yielding on
large frees would avoid both the slab retention and the lock-hold spikes.

> +
> +static void gpu_buddy_restore_dirty(struct gpu_buddy *mm,
> +				    struct gpu_buddy_block *block)
> +{
> +	struct gpu_dirty_extent *ext, *tmp;
> +
> +	list_for_each_entry_safe(ext, tmp, &block->dirty_extents, link) {
> +		list_del(&ext->link);
> +		__gpu_dirty_tracker_mark_dirty(&mm->dirty, ext->start,
> +					       ext->end - ext->start, ext);
> +	}
> +}

[Severity: Medium]
Does trimming or retrying a fragmented mixed clear allocation cause
redundant O(E log N) dirty-tracker churn under the allocator lock?

In gpu_buddy_alloc_blocks(), when original_size !=3D size and trimming is
enabled, gpu_buddy_remove_dirty() detaches all E dirty extents from the
last mixed block, only for gpu_buddy_block_trim() to immediately call
gpu_buddy_restore_dirty() and re-insert all E extents before
__alloc_range() detaches the kept sub-ranges a second time.  The same
detach-and-restore cycle repeats across failed candidate blocks in
__alloc_contig_try_harder().

In addition, gpu_buddy_restore_dirty() calls
__gpu_dirty_tracker_mark_dirty() for each extent, doing three O(log N)
RB-tree descents per extent even though detached interior extents are
already sorted and non-adjacent, so only the first and last can merge
with neighbours in mm->dirty.

[ ... ]

> @@ -1888,22 +2039,21 @@ int gpu_buddy_block_trim(struct gpu_buddy *mm,
>  	parent =3D block->parent;
>  	block->parent =3D NULL;
> =20
> -	__mark_free(mm, block, was_clear ? GPU_BLOCK_CLEAR : GPU_BLOCK_DIRTY);
> +	__mark_free(mm, block, orig_state);
>  	mm->avail +=3D gpu_buddy_block_size(mm, block);
> =20
>  	list_add(&block->tmp_link, &dfs);
>  	err =3D  __alloc_range(mm, &dfs, new_start, new_size,
> -			     was_clear ? GPU_BUDDY_CLEAR_ALLOCATION : 0,
> +			     orig_state !=3D GPU_BLOCK_DIRTY ?
> +			     GPU_BUDDY_CLEAR_ALLOCATION : 0,
>  			     blocks, NULL);
>  	if (err) {
> +		gpu_buddy_remove_dirty(mm, block,
> +				       orig_state =3D=3D GPU_BLOCK_MIXED ?
> +				       GPU_BUDDY_CLEAR_ALLOCATION : 0);
>  		mark_allocated(mm, block);
>  		mm->avail -=3D gpu_buddy_block_size(mm, block);
> -		if (!was_clear) {
> -			gpu_dirty_tracker_remove_range(&mm->dirty,
> -						       gpu_buddy_block_offset(block),
> -						       gpu_buddy_block_size(mm, block));
> -		}
> -		if (was_clear)
> +		if (orig_state =3D=3D GPU_BLOCK_CLEAR)
>  			block->header |=3D GPU_BUDDY_HEADER_CLEAR;
>  		list_add(&block->link, blocks);
>  	}

[Severity: Medium]
Can this OOM rollback leave block->dirty_extents non-empty yet missing a
dirty sub-range, causing stale VRAM to go uncleared?

Consider trimming a mixed block [0, 4M) with non-adjacent dirty ranges
[0, 2M) and [2.5M, 3M) to [0, 3M).  __alloc_range() splits [0, 4M) and
allocates the fully-dirty left child [0, 2M), removing and freeing its
dirty extent from mm->dirty because left->has_clear is false.  If
splitting the right child [2M, 4M) then fails with -ENOMEM, rollback via
__gpu_buddy_free_list() calls gpu_dirty_tracker_mark_dirty() to re-insert
[0, 2M); if that slab_extents allocation also fails under OOM, [0, 2M) is
silently dropped from mm->dirty.  gpu_buddy_remove_dirty() here then
detaches only [2.5M, 3M) onto block->dirty_extents.

Both gpu_buddy_alloc_blocks() and amdgpu_vram_mgr_new() ignore the error
from gpu_buddy_block_trim().  With commit "drm/amdgpu: clear only the
dirty ranges of partially clear blocks", amdgpu_ttm_clear_buffer() sees a
non-empty dirty_extents list and clears only [2.5M, 3M), leaving dirty
VRAM [0, 2M) exposed to userspace.  Passing 0 instead of
GPU_BUDDY_CLEAR_ALLOCATION on this rollback path leaves dirty_extents
empty and safely falls back to a whole-block clear.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217101736.2110=
845-1-Arunpravin.PaneerSelvam@amd.com?part=3D1
