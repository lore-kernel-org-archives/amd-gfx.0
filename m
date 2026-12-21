Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E79606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 13:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBKAecPy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B711C10F62B;
	Mon, 21 Dec 2026 13:34:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2BE9810ED8B;
 Mon, 21 Dec 2026 13:34:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DB9CC43C50;
 Mon, 21 Dec 2026 13:34:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F6AE1F000DA;
 Mon, 21 Dec 2026 13:34:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797860064;
 bh=hGqlcUSBd6nUGh4Zp9yXxeKOD+1injL9dVlB1xWrGCs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=XBKAecPyQgEOH0mxkajPyQ66A3ILiU39kdFBzhXWWadll71/qVaBpRljDjWFTG8eW
 Y7dzGA0TDtxUFmZLEYlFeYTrUGS6we+GNyz6cYK2tyJ+eE5jGVUo26Iuhy5gTKPVZ4
 Her4M6UsZzcUHSqihXUQp0WknfpWBOkUVddDOGClbkxyux47UOqpiU6RDeeP+Qms3L
 Ka1fvdpeTwcBpTgawVMsZttLCynfyN/0iE+Pjf0E+xzRaUjdpBFgVIpSsIzAUJj4qr
 1Sk9cJO9AyfX8sVZ+vaxEeRgH9rTMUbiRYXrEcaxojFYyhdKn7BNUvXWzV+ZZw8Y6k
 lcjO3WN5jUcOw==
Message-ID: <sashiko-outbox-281709@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] gpu/buddy: track the dirty ranges of partially
 clear blocks
To: "Arunpravin Paneer Selvam" <Arunpravin.PaneerSelvam@amd.com>,
 dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261221131720.2519036-1-Arunpravin.PaneerSelvam@amd.com>
References: <20261221131720.2519036-1-Arunpravin.PaneerSelvam@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 13:34:24 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] gpu/buddy: partial-clear omits OOM-dropped dirty ranges in
  mixed blocks
- [Medium] gpu/buddy: unbounded dirty_extents list and non-preemptible
  freeing
- [Medium] gpu/buddy: repeated O(E log N) dirty-tracker churn in trim
  and try-harder
- [Low] gpu/buddy: GFP_KERNEL reclaim stalls on optional clip extents
  under lock
--

commit 30b676e61d7bdfa7b288fc0d5a5e558ed0eb20f8
Author: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>

gpu/buddy: track the dirty ranges of partially clear blocks

This commit detaches the dirty extents of a partially clear (mixed) block
from the dirty tracker onto the allocated block during clear allocations,
allowing drivers to iterate and clear only the dirty sub-ranges via
gpu_buddy_for_each_dirty_range().

> diff --git a/drivers/gpu/buddy.c b/drivers/gpu/buddy.c
> index a1e9f5ebe05af..4e95f109cdff5 100644
> --- a/drivers/gpu/buddy.c
> +++ b/drivers/gpu/buddy.c

[ ... ]

> +static void gpu_dirty_extents_free(struct list_head *extents)
> +{
> +	struct gpu_dirty_extent *ext, *tmp;
> +
> +	list_for_each_entry_safe(ext, tmp, extents, link) {
> +		list_del(&ext->link);
> +		kmem_cache_free(slab_extents, ext);
> +	}
> +}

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

[Severity: Medium]
Can block->dirty_extents grow without bound on fragmented mixed blocks?

Because buddy coalescing merges alternating clear and dirty chunks
unconditionally, a single large mixed block of size B can accumulate up to
B / (2 * chunk_size) detached dirty extents (for example, 524,288 extents
in a 4 GiB checkerboard pool).

Retaining all of them pins tens of MiB in slab_extents, and
gpu_dirty_extents_free() frees the entire list in a tight loop without
cond_resched() (including under the buddy lock in __mark_free() and OOM
fallback), risking scheduling stalls on PREEMPT_NONE/PREEMPT_VOLUNTARY
kernels.  Capping the detached extent count in
gpu_dirty_tracker_remove_range() and falling back to whole-block clearing
once exceeded would keep the list genuinely short.

[ ... ]

> @@ -355,6 +409,19 @@ static void gpu_dirty_tracker_remove_range(struct gp=
u_dirty_tracker *dirty_track
>  			insert_extent(dirty_tracker, dirty_extent);
> =20
>  			dirty_tracker->total_dirty -=3D (extent_end - start);
> +
> +			if (out) {
> +				struct gpu_dirty_extent *clip =3D extent_alloc(dirty_tracker);
> +
> +				if (clip) {
> +					clip->start =3D start;
> +					clip->end =3D extent_end;
> +					list_add_tail(&clip->link, out);
> +				} else {
> +					gpu_dirty_extents_free(out);
> +					out =3D NULL;
> +				}
> +			}

[Severity: Low]
Should these boundary clip allocations (here and in the right-overlap
branch below) avoid GFP_KERNEL while the buddy lock is held?

extent_alloc() uses GFP_KERNEL, which can enter direct memory reclaim under
the driver's global buddy mutex just to allocate an optional hint that
already falls back to whole-block clearing on failure.  Using
GFP_NOWAIT | __GFP_NOWARN for clip extents would avoid reclaim stalls under
the lock.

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
Can gpu_buddy_remove_dirty() omit dirty sub-ranges that were previously
dropped from mm->dirty on OOM?

If extent_alloc() fails in __gpu_dirty_tracker_mark_dirty() while freeing a
standalone dirty block, that range is silently dropped.  If it coalesces
with a clear buddy and a tracked dirty extent into a mixed block,
gpu_buddy_remove_dirty() detaches only the tracked extent.

Because block->dirty_extents is non-empty, gpu_buddy_for_each_dirty_range()
yields only the tracked sub-ranges instead of falling back to a full-block
clear as before.  A GPU_BUDDY_CLEAR_ALLOCATION caller can then receive
unzeroed VRAM containing another process's data.

Marking mm->dirty degraded whenever __gpu_dirty_tracker_mark_dirty() drops
an extent, and forcing whole-block fallback while degraded, would cover all
OOM drop paths rather than only the gpu_buddy_block_trim() error path.

[ ... ]

> @@ -1873,12 +2032,17 @@ int gpu_buddy_block_trim(struct gpu_buddy *mm,
> =20
>  	list_del(&block->link);
> =20
> -	was_clear =3D gpu_buddy_block_is_clear(block);
> -
> -	if (!was_clear)
> +	if (gpu_buddy_block_is_clear(block)) {
> +		orig_state =3D GPU_BLOCK_CLEAR;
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
Does restoring and re-detaching block->dirty_extents here cause repeated
O(E log N) RB-tree churn under the buddy lock?

On a non-power-of-two contiguous clear allocation, gpu_buddy_alloc_blocks()
detaches all E dirty extents from mm->dirty and immediately calls
gpu_buddy_block_trim().  gpu_buddy_restore_dirty() then re-inserts all E
extents one by one before __alloc_range() detaches the kept subset again.

The same restore-and-detach cycle repeats on every failed candidate in
__alloc_contig_try_harder(), scaling a K-candidate scan over overlapping
mixed ranges to O(K * E log N).  On fragmented mixed blocks, this amplifies
allocator latency and stalls concurrent allocations under the buddy lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221131720.2519=
036-1-Arunpravin.PaneerSelvam@amd.com?part=3D1
