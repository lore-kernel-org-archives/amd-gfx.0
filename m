Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC606606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 17:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Me0bJyjL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5880910EA1A;
	Sun, 27 Dec 2026 17:53:24 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EE65910EA1A;
 Sun, 27 Dec 2026 17:53:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D91CB415DA;
 Sun, 27 Dec 2026 17:53:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8626F1F000D9;
 Sun, 27 Dec 2026 17:53:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798393997;
 bh=nNFr1f0J4iSuAb4GzHHB+rBRokKUzwgfCA+uCZo4nI0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Me0bJyjL5w4nRZQJfCebnFEfb7FF8h+p4X0bQYsyex244UAf4bfpw70HTzK5WIIrp
 eLzFbM5KK2PBtuxOMEgrRlCNGFT/Lz+ERkpf3oI5hEbSP5A3VyAsxzsCMZNxceKwC9
 7j4NawSo50gEDcbw96x0Ei2LggeSW5aSKfcHfy6dA+xC7/vX1uk1gLObRddEdb6ds3
 UXu02QySwir+vlALusDixur3AvMVbahg0Wz/67ug7Ui4q92jObdcQ+3NYvsXWjYFsR
 87zYSyDHodp0nRbM1it8ErNqC9gQh2ag1MRCx/HOxk5Vfo9IXx4Rl71gR2ZKvnt+7T
 ffw/lITsuPg/g==
Message-ID: <sashiko-outbox-289716@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/2] gpu/buddy: track the dirty ranges of partially
 clear blocks
To: "Arunpravin Paneer Selvam" <Arunpravin.PaneerSelvam@amd.com>,
 dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261227173716.2897676-1-Arunpravin.PaneerSelvam@amd.com>
References: <20261227173716.2897676-1-Arunpravin.PaneerSelvam@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 17:53:17 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] gpu/buddy: dirty blocks can be marked clear or skipped after
  extent_alloc() OOM
- [Medium] gpu/buddy: unbounded dirty_extents list causes O(K log E)
  restore and free stalls
- [Medium] gpu/buddy: __alloc_contig_try_harder() thrashes dirty extents
  on speculative probes
--

commit 44747ca19aad1a37e08233f0173d7fcad9ceca67
Author: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>

gpu/buddy: track the dirty ranges of partially clear blocks

When a partially clear block is allocated with GPU_BUDDY_CLEAR_ALLOCATION,
this commit detaches its overlapping dirty extents from mm->dirty onto the
block so drivers can iterate and clear only the dirty sub-ranges instead of
the whole block.

> diff --git a/drivers/gpu/buddy.c b/drivers/gpu/buddy.c
> index a1e9f5ebe05af..e2c784ddccf08 100644
> --- a/drivers/gpu/buddy.c
> +++ b/drivers/gpu/buddy.c

[ ... ]

> @@ -343,11 +394,14 @@ static void gpu_dirty_tracker_remove_range(struct g=
pu_dirty_tracker *dirty_track
> =20
>  			dirty_tracker->total_dirty -=3D size;
>  		} else if (extent_start >=3D start && extent_end <=3D end) {
> -			/* Extent fully covered: drop it. */
> +			/* Extent fully covered: detach onto @out or drop it. */
>  			remove_extent(dirty_tracker, dirty_extent);
> -			extent_free(dirty_tracker, dirty_extent);
> -
>  			dirty_tracker->total_dirty -=3D (extent_end - extent_start);
> +
> +			if (out)
> +				list_add_tail(&dirty_extent->link, out);
> +			else
> +				extent_free(dirty_tracker, dirty_extent);
>  		} else if (extent_start < start) {

[Severity: Medium]
Can block->dirty_extents grow unbounded on fragmented mixed blocks?

Because clear and dirty buddies coalesce unconditionally, a mixed block of
size S can hold up to S / (2 * chunk_size) dirty extents (262,144 for a
2 GiB block at 4 KiB chunks), contradicting the v5 note that the list is
short.

Under the driver allocator lock, gpu_buddy_restore_dirty() re-inserts all
extents in an O(K log E) loop without cond_resched() on rollback or
gpu_buddy_block_trim().  gpu_dirty_extents_free() also frees the whole list
without cond_resched() under the lock, causing scheduling-latency stalls.

Capping the number of detached extents in gpu_dirty_tracker_remove_range()
and falling back to a whole-block clear when exceeded would bound both
lock-hold latency and slab retention.

[ ... ]

> @@ -1634,18 +1799,12 @@ static int __alloc_range(struct gpu_buddy *mm,
> =20
>  		if (contains(start, end, block_start, block_end)) {
>  			if (gpu_buddy_block_is_free(block)) {
> -				u64 block_offset;
>  				u64 block_size;
> =20
>  				block_size =3D gpu_buddy_block_size(mm, block);
> -				block_offset =3D gpu_buddy_block_offset(block);
> -
> -				if (!gpu_buddy_block_is_clear(block))
> -					gpu_dirty_tracker_remove_range(&mm->dirty,
> -								       block_offset,
> -								       block_size);
> -
> +				gpu_buddy_remove_dirty(mm, block, flags);
>  				mark_allocated(mm, block);
> +
>  				total_allocated +=3D block_size;
>  				mm->avail -=3D block_size;

[Severity: Medium]
Can eager dirty-extent detachment here cause repeated detach/restore
thrashing during __alloc_contig_try_harder()?

__alloc_range() calls gpu_buddy_remove_dirty() on every visited free block
before knowing whether the candidate range is free or aligned, detaching all
dirty extents and allocating boundary clips via extent_alloc().

When __gpu_buddy_alloc_range() fails with -ENOSPC or returns an unaligned
range, __alloc_contig_try_harder() rolls back via
gpu_buddy_free_list_internal() -> gpu_buddy_restore_dirty(), re-inserting
every extent into mm->dirty in O(K log E) time.

__alloc_contig_aligned_retry() then immediately re-probes the overlapping
aligned window over the same mixed blocks, repeating the detach, clip
allocation, and restore across free-tree candidates under the driver lock.

Deferring gpu_buddy_remove_dirty() in __alloc_range() until total_allocated
reaches size, as gpu_buddy_alloc_blocks() does before trimming, would avoid
this churn on speculative probes.

[ ... ]

> @@ -1873,12 +2015,21 @@ int gpu_buddy_block_trim(struct gpu_buddy *mm,
> =20
>  	list_del(&block->link);
> =20
> -	was_clear =3D gpu_buddy_block_is_clear(block);
> -
> -	if (!was_clear)
> +	if (gpu_buddy_block_is_clear(block)) {
> +		orig_state =3D GPU_BLOCK_CLEAR;
> +	} else if (tracked) {
> +		/* The block's dirty ranges are still in mm->dirty */
> +		orig_state =3D gpu_dirty_range_state(&mm->dirty, block_start,
> +						   block_end - block_start);
> +	} else if (!list_empty(&block->dirty_extents)) {
> +		orig_state =3D GPU_BLOCK_MIXED;
> +		gpu_buddy_restore_dirty(mm, block);
> +	} else {
> +		orig_state =3D GPU_BLOCK_DIRTY;
>  		gpu_dirty_tracker_mark_dirty(&mm->dirty,
>  					     gpu_buddy_block_offset(block),
>  					     gpu_buddy_block_size(mm, block));
> +	}

[Severity: Medium]
Can this mark a dirty block as clear after an extent_alloc() failure,
exposing stale VRAM without zeroing it?

When gpu_buddy_alloc_blocks() defers dirty removal for trimming,
mark_allocated() wipes block->has_clear before __gpu_buddy_block_trim() runs
with tracked set.  If an earlier extent_alloc() failure dropped that block's
extent from mm->dirty, gpu_dirty_range_state() returns GPU_BLOCK_CLEAR.

__mark_free() then sets GPU_BUDDY_HEADER_CLEAR, propagating the clear state
to the trimmed allocation, the trimmed-off remainder, and the trim error
rollback path, leaking prior VRAM contents to GPU_BUDDY_CLEAR_ALLOCATION.

Separately, in gpu_buddy_remove_dirty(), if a mixed block has both a tracked
dirty sub-range and one omitted after an extent_alloc() failure,
block->dirty_extents is still non-empty so gpu_buddy_for_each_dirty_range()
skips clearing the omitted sub-range.

Preserving the pre-mark_allocated() block state into __gpu_buddy_block_trim=
()
and recording a degraded flag on gpu_dirty_tracker to force whole-block
clears would close both paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227173716.2897=
676-1-Arunpravin.PaneerSelvam@amd.com?part=3D1
