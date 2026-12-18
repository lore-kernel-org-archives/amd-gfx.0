Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC8D606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 10:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzYBoKvO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 67A9F1135AF;
	Fri, 18 Dec 2026 10:55:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7325A11359D;
 Fri, 18 Dec 2026 10:55:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7049361CE4;
 Fri, 18 Dec 2026 10:55:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7A5A1F000D9;
 Fri, 18 Dec 2026 10:55:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797591351;
 bh=PKheWSsJ78X4hl5FvcbQhNUl3t2p4ULBF16Dg2OeBwQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=dzYBoKvOurMkp82OpdI2uifQu75wQL6ck3R9uIO27HkXvkBnvbTUSYo5nDHKalEdZ
 LLt45yRmAbO3vwZg/DoX2FZPVyvYzKLtgB6V/YgH5NZ8iKx4UNbiZ5brpoLfiRzPIS
 rGuY8mjdQWHcl9DOjmMTKX3YY43vS4ZG5kqbtPqvZk4ys9sA9QT1uVCsrot9sMicrH
 RUN4neTcmQR+XvK3GIVjliiwwhcNOfPvqd5DkH5+oFhIl9QKQZ3l4nU9SxN276oBvt
 tJcwrgQ17AalSaODfRVS/xAV+w5+ctKuuUlzOaF3KXqyxeDctuv1krKT0HYMmNYJeC
 BLroyYLSG5zbw==
Message-ID: <sashiko-outbox-277374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] gpu/buddy: track the dirty ranges of partially
 clear blocks
To: "Arunpravin Paneer Selvam" <Arunpravin.PaneerSelvam@amd.com>,
 dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218104101.2322000-1-Arunpravin.PaneerSelvam@amd.com>
References: <20261218104101.2322000-1-Arunpravin.PaneerSelvam@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 10:55:50 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpu/buddy: missing cond_resched() in restore and trim tree
  churn
--

commit d333e442f9fa3660ccb75ba01613cdc9112e149b
Author: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>

gpu/buddy: track the dirty ranges of partially clear blocks

This commit detaches the dirty extents of partially clear (mixed) blocks
from the dirty tracker onto the allocated block during clear allocations,
and adds gpu_buddy_for_each_dirty_range() and
gpu_buddy_block_free_dirty_ranges() so drivers can clear only the dirty
sub-ranges.

> diff --git a/drivers/gpu/buddy.c b/drivers/gpu/buddy.c
> index a1e9f5ebe05af..4b3099a0465da 100644
> --- a/drivers/gpu/buddy.c
> +++ b/drivers/gpu/buddy.c

[ ... ]

> +static void gpu_buddy_restore_dirty(struct gpu_buddy *mm,
> +				    struct gpu_buddy_block *block)
> +{
> +	u64 block_start =3D gpu_buddy_block_offset(block);
> +	u64 block_end =3D block_start + gpu_buddy_block_size(mm, block);
> +	struct gpu_dirty_extent *ext, *tmp;
> +
> +	/*
> +	 * The block's range is absent from mm->dirty and detached extents are
> +	 * non-adjacent, so only extents touching the block boundary can merge
> +	 * with existing neighbours.
> +	 */
> +	list_for_each_entry_safe(ext, tmp, &block->dirty_extents, link) {
> +		list_del(&ext->link);
> +		if (ext->start =3D=3D block_start || ext->end =3D=3D block_end) {
> +			__gpu_dirty_tracker_mark_dirty(&mm->dirty, ext->start,
> +						       ext->end - ext->start,
> +						       ext);
> +		} else {
> +			insert_extent(&mm->dirty, ext);
> +			mm->dirty.total_dirty +=3D ext->end - ext->start;
> +		}
> +	}
> +}

[Severity: Medium]
Should gpu_buddy_restore_dirty() call cond_resched() in this loop?

It walks the same unbounded dirty_extents list as gpu_dirty_extents_free()
while doing augmented rbtree insertions, and both callers run in sleepable
context under the driver mutex.  Restoring a heavily fragmented mixed block
without yielding risks soft lockups on non-preemptible kernels.

Separately, when gpu_buddy_alloc_blocks() auto-trims an oversized mixed
block via gpu_buddy_block_trim(), it detaches all extents, re-inserts them
in gpu_buddy_restore_dirty(), and detaches the kept extents again in
__alloc_range().  Trimming before detaching would avoid this tree churn.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218104101.2322=
000-1-Arunpravin.PaneerSelvam@amd.com?part=3D1
