Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4701F606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 14:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kuQZAXNA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A690F10E183;
	Sun, 27 Dec 2026 14:21:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB33810E80E;
 Sun, 27 Dec 2026 14:21:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1B0BA60232;
 Sun, 27 Dec 2026 14:21:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC6DB1F000D9;
 Sun, 27 Dec 2026 14:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798381267;
 bh=/idL/zbqpmpjP2MTvUxHZ62XeTRkhumCNE8E48VrvmQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kuQZAXNA7BbryBPyImuuA/eL1uQXnlvIrkkJSMQyMJ/d0MCeKnaLjxmcE7spqjaJT
 qhn82J3kcUaGqUXLLDz7AplN1mavJmh2CvDimyCc62XWz473bXFYkZxch6RDLG8F8J
 bDBrPOx1DP7Sl8Tv35dPzaAKvDpIjvlg4SR5HS9/9Ys0uJKdd5cds8kQ0q01/rZLW2
 IQCMpGhQIV5ABPL/PaaLEQSOEuuNDCW5QqpE++Oo25ZQA84oXXVmtj9Vaiash8LkK+
 dynRFCQeMXm3P9F2nguB9ir8Oyk+xIFWnk6JroJP/zW/hEc0Yv8pgPPmww1Yq6q0wO
 KpFbJ3AO89ZbA==
Message-ID: <sashiko-outbox-289602@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdkfd: keep an SVM range whole if splitting it
 fails on unmap
To: "Sasha Levin" <sashal@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261227140052.3384797-1-sashal@kernel.org>
References: <20261227140052.3384797-1-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 14:21:07 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] drm/amdkfd: TTM eviction discards live VRAM and UAFs ttm_res on
  split OOM
- [High] drm/amdkfd: unsplit hole leaks DMA mappings and corrupts
  SWIOTLB memory
- [High] drm/amdkfd: split failure leaves hole on svm_bo->range_list
  causing VRAM UAF
- [Medium] drm/amdkfd: unsplit hole causes SIGBUS and GPU VM faults on
  valid pages
- [Medium] drm/amdkfd: GPU retry faults on unsplit hole return 0 and
  hang waves
- [Medium] drm/amdkfd: svm_range_set_attr() fails with EFAULT on valid
  subranges
- [Medium] drm/amdkfd: inflated vram_pages pins svm_bo after split OOM
- [Medium] drm/amdkfd: 1 ms restore_work livelock after
  svm_range_unmap_split() OOM
--

commit c63c21bc84ca74d958a51f5b7a4acd8b3f491fec
Author: Sasha Levin <sashal@kernel.org>

drm/amdkfd: keep an SVM range whole if splitting it fails on unmap

This commit checks the return value of svm_range_split() in
svm_range_unmap_split() so an allocation failure returns early and keeps
the range whole (adding the split-off tail if only the second split fails)
instead of dereferencing a NULL pointer.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/a=
mdkfd/kfd_svm.c
> index acc7689ecbd11..c2b6c0faf0024 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> @@ -2676,11 +2676,21 @@ svm_range_unmap_split(struct svm_range *parent, s=
truct svm_range *prange, unsign
>  	if (start > prange->last || last < prange->start)
>  		return;
> =20
> +	/*
> +	 * A split allocates, and a failure cannot be reported from here. The
> +	 * range that was to be split is unchanged then and stays as it is,
> +	 * with the pages that the caller has just unmapped from the GPUs.
> +	 */
>  	head =3D tail =3D prange;
> -	if (start > prange->start)
> -		svm_range_split(prange, prange->start, start - 1, &tail);
> -	if (last < tail->last)
> -		svm_range_split(tail, last + 1, tail->last, &head);
> +	if (start > prange->start &&
> +	    svm_range_split(prange, prange->start, start - 1, &tail))
> +		return;
> +	if (last < tail->last &&
> +	    svm_range_split(tail, last + 1, tail->last, &head)) {
> +		if (tail !=3D prange)
> +			svm_range_add_child(parent, tail, SVM_OP_ADD_RANGE);
> +		return;
> +	}

[Severity: High]
Can keeping prange whole with an inflated vram_pages count cause a
use-after-free on prange->ttm_res during TTM eviction?

During munmap(), unmap_vmas() frees the unmapped ZONE_DEVICE folios via
svm_migrate_folio_free(), which drops per-page svm_bo references without
decrementing prange->vram_pages.  If userspace remaps that address range,
svm_migrate_vram_to_ram() migrates the remaining live pages and returns 0,
but prange->vram_pages stays non-zero so actual_loc is never cleared and
svm_range_vram_node_free() is skipped.

After three retries, svm_range_evict_svm_bo() returns 0 and lets
ttm_bo_evict() call ttm_bo_pipeline_gutting() -> ttm_resource_free() on
the discardable svm_bo.  A later svm_migrate_ram_to_vram() ->
svm_range_validate_svm_bo() then sees prange->ttm_res !=3D NULL without
checking bo->resource and dereferences the freed ttm_resource in
amdgpu_res_first().

[Severity: High]
Even if the unmapped hole is never remapped, can leaving prange or tail on
svm_bo->range_list cause TTM eviction to free live VRAM backing store?

On the first eviction pass over svm_bo, svm_range_evict_svm_bo() unlinks
the range via list_del_init(&prange->svm_bo_list) before calling
svm_migrate_vram_to_ram().  Migration hits vma_lookup() =3D=3D NULL at the
unmapped hole and aborts with -EFAULT, leaving surviving VRAM pages
unmigrated without re-linking the range onto svm_bo->range_list.

On the next TTM eviction pass, svm_range_evict_svm_bo() sees an empty
svm_bo->range_list, triggers WARN_ONCE, and returns 0.  Because svm_bo->bo
carries AMDGPU_GEM_CREATE_DISCARDABLE, ttm_bo_evict() calls
ttm_bo_pipeline_gutting() -> ttm_resource_free(), returning physical VRAM
blocks to the allocator while live CPU PTEs still map them and
prange->ttm_res dangles.

[Severity: High]
Does returning early leak active DMA mappings in prange->dma_addr[] and
risk SWIOTLB memory corruption after unmap_vmas() frees the pages?

svm_range_unmap_from_gpus() clears GPU PTEs but does not call
dma_unmap_page(); DMA unmapping and non-XNACK USERPTR memory-limit
unreservation only run in svm_range_free(..., true).  Leaving
DMA_BIDIRECTIONAL mappings behind after unmap_vmas() frees the backing
pages leaks IOMMU IOVAs and SWIOTLB bounce slots.

When svm_range_dma_unmap_dev() or svm_range_dma_map_dev() later calls
dma_unmap_page(..., DMA_BIDIRECTIONAL) on those stale entries,
__swiotlb_tbl_unmap_single() runs swiotlb_bounce(..., DMA_FROM_DEVICE) and
can overwrite physical pages that were already reallocated.  For non-XNACK
processes the USERPTR quota is also leaked, and a later clean munmap() of
the remaining live pages leaves an all-unmapped zombie range registered
until process exit.

[Severity: Medium]
Will keeping an unmapped hole inside prange cause SIGBUS and fatal GPU VM
faults on valid still-mapped pages in the same granularity block?

With the default 2 MiB granularity (amdgpu_svm_default_granularity =3D 9), a
partial munmap() routinely shares a granularity block with still-mapped
pages.  A CPU fault on a valid VRAM page in that block calls
svm_migrate_to_ram() -> svm_migrate_vram_to_ram() across the whole
granularity window, hits vma_lookup() =3D=3D NULL at the hole, skips
subtracting mpages from prange->vram_pages, and returns VM_FAULT_SIGBUS.

On XNACK-enabled GPUs, svm_range_restore_pages() expands to the same
granularity window and fails with -EFAULT in svm_range_validate_and_map(),
causing amdgpu_vm_handle_fault() to program AMDGPU_VM_NORETRY_FLAGS on the
GPU PTE and raise a fatal memory violation on valid mapped memory.

[Severity: Medium]
What happens when an XNACK GPU wave faults directly on an address inside
the unmapped hole?

Because the unsplit range remains in svms->objects,
svm_range_restore_pages() finds prange, sees vma_lookup() return NULL, and
returns 0 under the assumption that this is a transient stale fault from
an in-flight munmap().

amdgpu_vm_handle_fault() treats 0 as a handled fault and skips installing
AMDGPU_VM_NORETRY_FLAGS, so retry-CAM GPUs loop indefinitely on the retry
fault and non-CAM GPUs filter further faults while the wave hangs
permanently.

[Severity: Medium]
Can svm_range_set_attr() now fail with -EFAULT on a completely valid,
still-mapped subrange?

If the retained range spans a 2 MiB-aligned region and userspace calls
svm_range_set_attr() on a valid mapped subrange with a non-2 MiB-aligned
split boundary, svm_range_split_tail() (or svm_range_split_head()) places
the remainder containing the unmapped hole onto remap_list.

svm_range_set_attr() then runs svm_range_validate_and_map() over
remap_list, hits the unmapped hole, and returns -EFAULT to userspace even
though the requested subrange has valid VMAs.

[Severity: Medium]
Does leaving prange->vram_pages unadjusted after split failure permanently
pin svm_bo even when all live pages migrate back to RAM?

Because svm_migrate_folio_free() unrefs svm_bo for the unmapped
ZONE_DEVICE folios without decrementing prange->vram_pages,
prange->vram_pages stays inflated and can never reach 0 in
svm_migrate_vram_to_ram().

As a result, actual_loc is never cleared and
svm_range_vram_node_free(prange) is never called, pinning the entire
svm_bo allocation and pdd->vram_usage with zero resident pages, and
causing svm_migrate_vram_to_vram() to fail with -EDEADLK after exhausting
its retries.

[Severity: Medium]
Can retaining a mapped range with an unmapped hole trigger an unbounded
1 ms livelock in svm_range_restore_work()?

On a partial unmap, svm_range_unmap_from_gpus() leaves
prange->bitmap_mapped set (and tail inherits it via
svm_range_split_adjust()).  On a later CPU invalidation of the remaining
pages (without XNACK or with KFD_IOCTL_SVM_FLAG_GPU_ALWAYS_MAPPED),
svm_range_evict() queues svms->restore_work.

Each run of svm_range_restore_work() takes exclusive mmap_write_lock(mm),
re-maps any valid prefix VMAs, and hits permanent -EFAULT at the hole.
Because it only stops retrying on -ENODEV, it reschedules itself every
1 ms (AMDGPU_SVM_RANGE_RESTORE_DELAY_MS) indefinitely while contending on
mmap_write_lock(mm) and flooding KFD SMI restore-rescheduled events.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227140052.3384=
797-1-sashal@kernel.org?part=3D1
