Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A5D5606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 17:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jtqJLBzo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF3E310E098;
	Fri, 18 Dec 2026 17:02:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E695010E011
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 17:02:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 23C3E60CB6;
 Fri, 18 Dec 2026 17:02:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B735D1F000E4;
 Fri, 18 Dec 2026 17:02:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797613369;
 bh=+Ks+9g/WURUwULAtkoanZdCRxmqPUsM5fcrtAmk+NU4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=jtqJLBzoIbOvoZ0ljyGzYD7orIVFEcR7+lmeB1KKz5S8ig7lTc+Unuz04yd10fict
 Pm9xMlnGYCvcAkV4UbAp83ntVneFO5w7eqmpoGO7qwRdxmxZzj/WPx3m3o1WWhJtC0
 rq41SpsW1LtDy3svm/UP7PrY4x5BGW5E4xUgTLaZYDGDBNBHlXKsn5ohAZ+cM9mDZ2
 qmKvnIUtglCFiw3EX2oA9Ws0upzKaicggJxoFm7b9AgpUuG3ddUGjlOEnjY7B2F35C
 e6nhAT9Nl3jOa9/TG3R9wI6O4V9HWbr0jWmIQoWwJAvuxAQJQkZFgD4c7fYilzf2Bl
 7vp/GYY18DYEQ==
Message-ID: <sashiko-outbox-278247@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/3] drm/amdkfd: Add awareness of THP of device and
 system RAM in kfd svm driver
To: Xiaogang.Chen <xiaogang.chen@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218164255.234115-2-xiaogang.chen@amd.com>
References: <20261218164255.234115-1-xiaogang.chen@amd.com>
 <20261218164255.234115-2-xiaogang.chen@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 17:02:49 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/amdkfd: stale compound tails in svm_migrate_folio_free()
  break 4K reuse
- [High] drm/amdkfd: svm_range_dma_map_dev() races with folio_split()
  NULL pgmap
- [Medium] drm/amdkfd: svm_migrate_get_sys_page() bypasses global sysfs
  THP policies
- [Medium] drm/amdkfd: CPU huge-PMD 4K fallback always fails
  folio_split_unmapped()
- [Medium] drm/amdkfd: eviction thrashing and dead fallback in
  svm_range_vram_node_new()
- [Medium] drm/amdkfd: retry swallows -ERESTARTSYS in
  svm_range_vram_node_new()
- [Low] drm/amdkfd: commit message contradicts diff on folio reset and
  functional change
--

commit 7fbf581803ff1ce163b4d8fbd6659ebafc33b415
Author: Xiaogang Chen <xiaogang.chen@amd.com>

drm/amdkfd: Add awareness of THP of device and system RAM in kfd svm driver

This commit adds preparatory THP support to the KFD SVM driver, including
PMD-aligned VRAM BO allocation, system THP folio allocation, a
dev_pagemap_ops->folio_split callback, and THP-aware DMA unmapping and page
counting.

> Reset compound folio of device memory after it got released from core HMM.
> So, TTM can reuse this VRAM as 4K pages on next range.
>
> These are preparations for following support for (THP) migration of zone
> device-private memory, no function change.

[Severity: Low]
Do these two paragraphs match the diff?

svm_migrate_folio_free() only adds a comment and does not reset compound
device folios on release; reinitialization was moved to reuse time in
svm_migrate_get_vram_page().  In addition, svm_range_vram_node_new()
immediately changes runtime VRAM BO alignment to PMD_SIZE (with a PAGE_SIZE
fallback) for ranges of at least SVM_PMD_NR pages when
thp_migration_supported() is true.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c b/drivers/gpu/drm/a=
md/amdkfd/kfd_migrate.c
> index 3c994f2b380b9..3fe8669b0e63e 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c

[ ... ]

> @@ -250,11 +257,45 @@ svm_migrate_addr(struct amdgpu_device *adev, struct=
 page *page)
>  }
> =20
>  static struct page *
> -svm_migrate_get_sys_page(struct vm_area_struct *vma, unsigned long addr)
> +svm_migrate_get_sys_page(struct vm_area_struct *vma, unsigned long addr,
> +			  unsigned long order)
>  {
>  	struct page *page;
> =20
> -	page =3D alloc_page_vma(GFP_HIGHUSER, vma, addr);
> +	if (order) {
> +#ifdef CONFIG_TRANSPARENT_HUGEPAGE
> +		struct folio *folio;
> +		gfp_t gfp;
> +
> +		/*
> +		 * Honour MADV_NOHUGEPAGE and prctl(PR_SET_THP_DISABLE). The
> +		 * sysfs THP policy (thp_vma_allowable_orders()) and
> +		 * vma_thp_gfp_mask() are not exported to modules.
> +		 */
> +		if (vma_thp_disabled(vma, vma->vm_flags, false))
> +			return NULL;
> +
> +		/*
> +		 * Used by every VRAM to RAM migration (CPU/GPU fault,
> +		 * prefetch, TTM eviction), and the caller falls back to 4K
> +		 * pages on failure. Fail fast like the default "madvise"
> +		 * defrag policy: no direct reclaim or compaction unless the
> +		 * VMA asked for huge pages. Eviction in particular runs under
> +		 * memory pressure, where compaction stalls are most costly.
> +		 */
> +		gfp =3D GFP_TRANSHUGE_LIGHT;
> +		if (vma->vm_flags & VM_HUGEPAGE)
> +			gfp |=3D __GFP_DIRECT_RECLAIM;

[Severity: Medium]
Does this bypass global sysfs THP policies?

vma_thp_disabled() only checks per-VMA VM_NOHUGEPAGE and per-process
prctl(PR_SET_THP_DISABLE) flags, not transparent_hugepage_flags.  Once
commit "drm/amdkfd: Enable HMM device-private THP migration in wqKFD SVM
driver" passes order =3D PMD_ORDER here, VRAM-to-RAM migration will allocate
and map 2MB system THPs even when /sys/kernel/mm/transparent_hugepage/enabl=
ed
is set to never (or madvise on non-VM_HUGEPAGE VMAs).

Unconditionally setting __GFP_DIRECT_RECLAIM on VM_HUGEPAGE VMAs also
ignores /sys/kernel/mm/transparent_hugepage/defrag =3D never, unlike
vma_thp_gfp_mask(), allowing direct reclaim and compaction stalls during TTM
eviction.  Core MM should export an appropriate policy helper instead of
open-coding a partial check here.

> +
> +		folio =3D vma_alloc_folio(gfp, order, vma, addr);
> +		page =3D folio ? folio_page(folio, 0) : NULL;

[Severity: Medium]
Can the 4K fallback succeed when svm_migrate_get_sys_page() returns NULL on
a CPU huge-PMD fault?

On a device-private huge-PMD fault, do_huge_pmd_device_private() takes an
extra folio reference via folio_get(folio) across migrate_to_ram().  Once
commit "drm/amdkfd: Enable HMM device-private THP migration in wqKFD SVM
driver" sets MIGRATE_VMA_SELECT_COMPOUND, migrate_vma_collect_huge_pmd()
holds a second reference, so the folio enters migrate_vma_pages() with
folio_ref_count =3D=3D 2.

When svm_migrate_get_sys_page() returns NULL (for example under
MADV_NOHUGEPAGE or when GFP_TRANSHUGE_LIGHT fails) and the caller falls back
to 512 4K pages, migrate_vma_pages() -> migrate_vma_split_unmapped_folio()
splits the PMD and calls folio_split_unmapped(folio, 0), which freezes at
refcount 1 and always fails with -EAGAIN.  All 512 newly allocated and
SDMA-copied 4K pages are discarded, wasting 2MB of DMA mapping and SDMA
transfer work and forcing a second CPU page fault.

[ ... ]

> @@ -626,6 +674,7 @@ svm_migrate_ram_to_vram(struct svm_range *prange, uin=
t32_t best_loc,
>  	return r < 0 ? r : 0;
>  }
> =20
> +/* folio can be compound folio or single page */
>  static void svm_migrate_folio_free(struct folio *folio)
>  {
>  	struct page *page =3D &folio->page;

[Severity: High]
Does leaving compound tail pages uncleared in svm_migrate_folio_free() break
4K VRAM reuse?

Neither free_zone_device_folio() nor svm_migrate_folio_free() clears
compound_head on tail pages P+1..P+511 when a 2MB device-private folio is
freed.  When that VRAM block is reused for 4K migrations,
svm_migrate_get_vram_page() reinitializes only P (setting P._refcount =3D 1)
without touching P+1..P+511.

In commit "drm/amdkfd: Enable HMM device-private THP migration in wqKFD SVM
driver", svm_migrate_copy_to_vram() checks folio_ref_count(page_folio(page))
via svm_migrate_vram_busy().  On iterations P+1..P+511, page_folio() follows
the stale compound_head back to P, sees refcount 1, and skips migrating all
511 remaining pages, leaving them in system RAM.

Conversely, checking raw page_ref_count() as in svm_migrate_copy_to_vram()
here reads 0 on tail pages of a live compound folio held by a CPU fault,
which would overwrite live compound folio metadata.  Clearing compound tail
metadata in svm_migrate_folio_free() when freeing a large folio avoids both
problems.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/a=
mdkfd/kfd_svm.c
> index fe4e33e06a6ac..fc1ac33d6c4e4 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> @@ -165,6 +165,7 @@ svm_range_dma_map_dev(struct amdgpu_device *adev, str=
uct svm_range *prange,
>  	dma_addr_t *addr =3D prange->dma_addr[gpuidx];
>  	struct device *dev =3D adev->dev;
>  	void *zone_device_data;
> +	struct folio *folio;
>  	struct page *page;
>  	int i, r;
> =20
> @@ -190,8 +191,9 @@ svm_range_dma_map_dev(struct amdgpu_device *adev, str=
uct svm_range *prange,
>  			dma_unmap_page(dev, addr[i], PAGE_SIZE, dir);
> =20
>  		page =3D hmm_pfn_to_page(hmm_pfns[i]);
> +		folio =3D page_folio(page);
>  		if (zone_device_data && is_zone_device_page(page) &&
> -		    page->zone_device_data =3D=3D zone_device_data) {
> +		    folio->page.zone_device_data =3D=3D zone_device_data) {
>  			struct amdgpu_device *bo_adev =3D prange->svm_bo->node->adev;

[Severity: High]
Can svm_range_dma_map_dev() dereference a NULL folio->pgmap when racing with
a concurrent folio split?

svm_range_validate_and_map() calls svm_range_dma_map_dev() without holding
svm_range_lock(prange), and amdgpu_hmm_range_get_pages() does not pin or
lock the collected folios.  During a concurrent split of a 2MB device-priva=
te
folio, __split_folio_to_order() clears compound_info (which aliases
folio->pgmap) across all 511 tail pages before __folio_freeze_split_anon()
calls svm_migrate_folio_split():

CPU0                                  CPU1
svm_range_validate_and_map()
  amdgpu_hmm_range_get_pages()
  svm_range_dma_map_dev()
                                      __folio_freeze_split_anon()
                                        __split_folio_to_order()
                                          clear_compound_head(tail)
                                            /* tail->pgmap =3D NULL */
    folio =3D page_folio(page)
    folio->page.zone_device_data !=3D ...
    is_device_private_page(page)
      folio->pgmap->type  <-- NULL pointer dereference
                                        svm_migrate_folio_split()
                                          tail->pgmap =3D head->pgmap

In addition, svm_migrate_folio_split() writes tail->pgmap before
tail->page.zone_device_data with no ordering barrier.  If CPU0 observes
non-NULL tail->pgmap before zone_device_data, is_device_private_page()
returns true and svm_range_dma_map_dev() returns -EINVAL, which causes
svm_range_validate_and_map() to skip the amdgpu_hmm_range_valid() retry and
fail permanently.

[ ... ]

> @@ -609,10 +620,20 @@ svm_range_vram_node_new(struct kfd_node *node, stru=
ct svm_range *prange,
>  	}
> =20
>  	memset(&bp, 0, sizeof(bp));
> +	/*
> +	 * Keep bp.size equal to the prange size so it matches the
> +	 * amdgpu_amdkfd_reserve_mem_limit() reservation made by the caller.
> +	 * A 2MB byte_align makes the VRAM manager allocate 2MB-aligned 2MB
> +	 * buddy blocks and trim only the last one to the requested size, so
> +	 * every full 2MB chunk can still back a device THP.
> +	 */
>  	bp.size =3D prange->npages * PAGE_SIZE;
> +	if (thp_migration_supported() && prange->npages >=3D SVM_PMD_NR)
> +		bp.byte_align =3D PMD_SIZE;
> +	else
> +		bp.byte_align =3D PAGE_SIZE;
>  	bp.bo_ptr_size =3D sizeof(struct svm_range_bo);
>  	bp.destroy =3D svm_range_bo_destroy;
> -	bp.byte_align =3D PAGE_SIZE;
>  	bp.domain =3D AMDGPU_GEM_DOMAIN_VRAM;
>  	bp.flags =3D AMDGPU_GEM_CREATE_NO_CPU_ACCESS;
>  	bp.flags |=3D clear ? AMDGPU_GEM_CREATE_VRAM_CLEARED : 0;
> @@ -624,9 +645,16 @@ svm_range_vram_node_new(struct kfd_node *node, struc=
t svm_range *prange,
> =20
>  	r =3D amdgpu_bo_create(node->adev, &bp, &bo);
>  	if (r) {
> -		pr_debug("failed %d to create bo\n", r);
> -		mmput(mm);
> -		goto create_bo_failed;
> +		if (thp_migration_supported() && bp.byte_align =3D=3D PMD_SIZE) {
> +			/* fall back PAGE_SIZE granularity */
> +			bp.byte_align =3D PAGE_SIZE;
> +			r =3D amdgpu_bo_create(node->adev, &bp, &bo);
> +		}
> +		if (r) {
> +			pr_debug("failed %d to create bo\n", r);
> +			mmput(mm);
> +			goto create_bo_failed;
> +		}
>  	}

[Severity: Medium]
Does this PMD_SIZE allocation trigger full TTM eviction before falling back,
and does the PAGE_SIZE fallback actually work for 2MB-multiple ranges?

Because bp.type is ttm_bo_type_device, amdgpu_bo_create() runs with
allow_res_evict =3D true.  When VRAM is fragmented and gpu_buddy_alloc_bloc=
ks()
returns -ENOSPC for 2MB blocks, ttm_bo_validate() converts that to -EBUSY
and calls ttm_bo_evict_alloc(), walking the VRAM LRU to evict active BOs to
system RAM before amdgpu_bo_create() returns to the fallback.

For any range whose size is an exact multiple of 2MB, the PAGE_SIZE fallback
is also overridden in amdgpu_vram_mgr_new():

drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c:amdgpu_vram_mgr_new() {
	...
		else if ((size >=3D (u64)pages_per_block << PAGE_SHIFT) &&
			 !(size & (((u64)pages_per_block << PAGE_SHIFT) - 1)))
			min_block_size =3D (u64)pages_per_block << PAGE_SHIFT;
	...
}

Because pages_per_block is HPAGE_PMD_NR, the retry repeats the exact same
2MB allocation and runs a second full TTM eviction walk.

[Severity: Medium]
Can the fallback retry swallow -ERESTARTSYS when a signal interrupts the
first amdgpu_bo_create()?

amdgpu_bo_create() sets ctx.interruptible =3D true for ttm_bo_type_device, =
so
a pending signal (such as SIGKILL) during TTM eviction or reservation waits
returns -ERESTARTSYS.  Retrying unconditionally on any non-zero r can
succeed immediately if 4KB blocks are free, masking -ERESTARTSYS and
proceeding into the uninterruptible amdgpu_bo_sync_wait() and SDMA migration
for an interrupted or dying task.  Only falling back on -ENOSPC or -ENOMEM
(or checking r !=3D -ERESTARTSYS) would preserve signal interruption.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218164255.2341=
15-1-xiaogang.chen@amd.com?part=3D1
