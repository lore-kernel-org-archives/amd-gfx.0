Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF7E606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 17:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcKlgEzJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 315F5113906;
	Fri, 18 Dec 2026 17:06:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1EE66113906
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 17:06:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 024B7452E1;
 Fri, 18 Dec 2026 17:06:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBFD01F000DB;
 Fri, 18 Dec 2026 17:06:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797613592;
 bh=Bizo6+K8xBhHZHeZqEOJdQXTbCyaDceftKs3kCV98rQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=IcKlgEzJV+XjDQ4ysO3Sx36sXpvcPx/pPM+Py1+JgB8cEbu3n19hxq4pDnDNdP9aF
 6Kc9HxG1DNMvrsepGYFgS6oSZ0v54heQ+RzQWEtJaRBZAfx4p9lTy5xv37NmHrwJ3k
 8OFavbL/nRut8k5S37WmAiu2HIrU2GREtx1tz/eK6t5wp11TWT8plGroNRsYsNbb6u
 6oyyvK7GQpoiLFP8mpungUe/gvlY9Jk3OSr6HyWR4gH/1vNLiFl721kBl4XXzCyTym
 ZyYJMVKbw64HkvGrNbTxQ7d9zcLlAax5xc/3FeFuLeMUo9+1ACnvzn+Mjb7re+m7r5
 7USXxHZA4eBPA==
Message-ID: <sashiko-outbox-278263@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/3] drm/amdkfd: Enable HMM device-private THP
 migration in wqKFD SVM driver
To: Xiaogang.Chen <xiaogang.chen@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218164255.234115-4-xiaogang.chen@amd.com>
References: <20261218164255.234115-1-xiaogang.chen@amd.com>
 <20261218164255.234115-4-xiaogang.chen@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 17:06:32 +0000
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

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] drm/amdkfd: svm_migrate_vram_busy() follows stale THP tail
  pointers
- [High] drm/amdkfd: svm_migrate_vram_busy() races with
  folio_ref_freeze()
- [High] drm/amdkfd: svm_migrate_vram_busy() races with
  free_zone_device_folio()
- [High] drm/amdkfd: PMD-sized dma_map_page() fails under SWIOTLB
  without fallback
- [Medium] drm/amdkfd: RAM-to-VRAM THP migration ignores
  vma_thp_disabled()
- [Medium] drm/amdkfd: SELECT_COMPOUND lacks vma_is_anonymous() guard
- [Medium] drm/amdkfd: CPU THP fault 4K fallback always fails
  folio_split_unmapped()
- [Medium] drm/amdkfd: SVM_PMD_NR batching halves SDMA/GART transfer
  chunks
- [Medium] drm/amdkfd: unaligned prange->start defeats VRAM THP
  alignment
- [Low] drm/amdkfd: DEBUG_FORCE_MIXED_DOMAINS breaks compound hole dst
  slots
--

commit a39d0e4cdade1ca8f9d88082cdf6f6e8802e0708
Author: Xiaogang Chen <xiaogang.chen@amd.com>

drm/amdkfd: Enable HMM device-private THP migration in wqKFD SVM driver

This patch enables MIGRATE_VMA_SELECT_COMPOUND for device-private SVM
migrations of at least SVM_PMD_NR pages and updates the RAM-to-VRAM and
VRAM-to-RAM copy paths to handle compound folios and THP DMA mappings.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c b/drivers/gpu/drm/a=
md/amdkfd/kfd_migrate.c
> index 84beb06f329e6..1df8e0672a103 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c

[ ... ]

> @@ -321,6 +310,117 @@ static unsigned long svm_migrate_successful_pages(s=
truct migrate_vma *migrate)

[ ... ]

> +static int
> +svm_migrate_dma_map(struct device *dev, struct page *page, dma_addr_t *a=
ddr,
> +		    u64 nr)
> +{
> +	u64 l;
> +	int r;
> +
> +	addr[0] =3D dma_map_page(dev, page, 0, nr << PAGE_SHIFT, DMA_BIDIRECTIO=
NAL);
> +	r =3D dma_mapping_error(dev, addr[0]);
> +	if (r) {
> +		dev_err(dev, "%s: fail %d dma_map_page\n", __func__, r);
> +		addr[0] =3D 0;
> +		return r;
> +	}

[Severity: High]
Can this PMD-sized dma_map_page() call fail unconditionally when swiotlb
bounce buffering is active for the GPU?

Under SEV/TDX, dma_addressing_limited(), or untrusted external PCIe GPUs,
swiotlb_max_mapping_size() caps a single DMA mapping at 256 KiB, which is
smaller than PMD_SIZE.  In svm_migrate_copy_to_vram(), dma_map_page() with
nr =3D SVM_PMD_NR then returns DMA_MAPPING_ERROR and aborts the migration
with -ENOMEM without falling back to per-page mappings.  On the VRAM-to-RAM
path, svm_migrate_copy_to_ram() also wastes a PMD-order folio allocation
and logs dev_err() on every compound folio before falling back to 4K.
Gating MIGRATE_VMA_SELECT_COMPOUND on dma_max_mapping_size(adev->dev) >=3D
PMD_SIZE would avoid this regression.

[ ... ]

> +static bool
> +svm_migrate_vram_busy(struct amdgpu_device *adev, const u64 *vram, u64 n=
r)
> +{
> +	u64 l;
> +
> +	for (l =3D 0; l < nr; l++) {
> +		struct page *page;
> +
> +		page =3D pfn_to_page(svm_migrate_addr_to_pfn(adev, vram[l]));
> +		if (folio_ref_count(page_folio(page)))
> +			return true;
> +	}
> +
> +	return false;
> +}

[Severity: High]
As reported by Philip Yang on v5 [1], can page_folio(page) follow stale
tail pointers left behind by a previously freed device-private THP?

free_zone_device_folio() does not clear compound_info on tail pages
H+1..H+511.  When that VRAM block is later reused for 4K pages,
zone_device_page_init(H, pgmap, 0) clears PG_head and sets refcount to 1 on
page H alone.  Because _compound_head() checks only bit 0 of compound_info,
svm_migrate_vram_busy() on H+1..H+511 follows the stale tail pointer back
to H, sees refcount 1, and skips migrating all 511 remaining 4K pages in
the block.

[Severity: High]
Can this unlocked folio_ref_count() check race with a concurrent folio
split freezing the refcount to zero?

When a live device-private THP on a reused svm_bo is split (for example,
via svm_range_evict_svm_bo() evicting a sibling split prange without
holding the other prange's migrate_mutex), __folio_freeze_split_anon()
temporarily zeroes folio->_refcount across __split_frozen_folio() and
folio_ref_unfreeze():

CPU0 (split)                       CPU1 (RAM-to-VRAM migration)
__folio_freeze_split_anon()
  folio_ref_freeze(folio, ...)
    /* folio->_refcount =3D=3D 0 */
                                   svm_migrate_copy_to_vram()
                                     svm_migrate_vram_busy()
                                       folio_ref_count() =3D=3D 0
                                     svm_migrate_get_vram_page()
                                       zone_device_folio_init()
                                         /* clobbers folio, refcount =3D 1 =
*/
  folio_ref_unfreeze()
    page_ref_unfreeze()            <-- VM_BUG_ON_PAGE(page_count !=3D 0)

Reinitializing the frozen folio clobbers its metadata and triggers
VM_BUG_ON_PAGE(page_count(page) !=3D 0, page) in page_ref_unfreeze(), or
silently corrupts refcounts and pgmap->ref when CONFIG_DEBUG_VM is off.

[Severity: High]
Can svm_migrate_vram_busy() see refcount zero and reinitialize the folio
while another CPU is still running free_zone_device_folio()?

In do_huge_pmd_device_private() and do_swap_page(), folio_put(folio) runs
after svm_migrate_to_ram() has dropped prange->migrate_mutex and
svms->lock.  folio_put_testzero() drops _refcount to 0 before
free_zone_device_folio() reads folio_nr_pages() and releases pgmap->ref:

CPU0 (CPU fault teardown)          CPU1 (RAM-to-VRAM migration)
do_huge_pmd_device_private()
  folio_put(folio)
    folio_put_testzero() =3D=3D true
    /* _refcount =3D=3D 0 */
                                   svm_migrate_copy_to_vram()
                                     svm_migrate_vram_busy() =3D=3D false
                                     svm_migrate_get_vram_page(..., order)
                                       zone_device_folio_init()
                                         /* overwrites order, _nr_pages */
    free_zone_device_folio()
      nr =3D folio_nr_pages(folio)   <-- reads new order's page count
      percpu_ref_put_many(..., nr) <-- pgmap->ref underflow or leak

With mixed order-0 and PMD_ORDER folios, reinitializing an order-0 folio as
PMD_ORDER lets CPU0 read nr =3D 512 and underflow pgmap->ref by 511, while
the reverse leaks 511 references and hangs memunmap_pages() on teardown,
in addition to clearing folio->mapping on the newly live folio.

[ ... ]

> @@ -329,117 +429,137 @@ svm_migrate_copy_to_vram(struct kfd_node *node, s=
truct svm_range *prange,

[ ... ]

> +		thp_dst =3D nr > 1 &&
> +			  cursor.size >=3D PMD_SIZE &&
> +			  IS_ALIGNED(pfn, SVM_PMD_NR);

[Severity: Medium]
Should thp_dst (or MIGRATE_VMA_SELECT_COMPOUND in svm_migrate_vma_to_vram())
check vma_thp_disabled()?

While svm_migrate_get_sys_page() honours MADV_NOHUGEPAGE and
prctl(PR_SET_THP_DISABLE), migrate_vma_collect_hole() collects any
PMD-aligned anonymous hole as MIGRATE_PFN_COMPOUND, and
migrate_vma_insert_huge_pmd_page() checks only VMA bounds and alignment via
thp_vma_suitable_order().  First GPU touch then populates 2 MiB
device-private huge PMDs in THP-disabled VMAs, violating userspace policy
and forcing subsequent CPU faults to expand and split back to 4K pages.

[Severity: Medium]
Does IS_ALIGNED(pfn, SVM_PMD_NR) fail for every interior 2 MiB THP whenever
prange->start is not PMD-aligned?

svm_range_vram_node_new() aligns BO offset 0 to PMD_SIZE with
prange->offset =3D 0 regardless of prange->start % SVM_PMD_NR, and
svm_migrate_ram_to_vram() computes ttm_res_offset relative to
prange->start.  For common 4K-aligned allocations such as malloc() buffers,
every PMD-aligned virtual address inside the range lands at a misaligned
VRAM offset, forcing all interior THPs onto the 4K fallback and splitting
every source THP.

[ ... ]

> +		/* Copy 4K pages in batches, and a THP right away */
> +		if (i + nr - copied >=3D SVM_PMD_NR) {
> +			r =3D svm_migrate_copy_pages(adev, src, dst, copied, i + nr,
> +						   FROM_RAM_TO_VRAM, mfence);

[Severity: Medium]
Does flushing whenever i + nr - copied >=3D SVM_PMD_NR halve the SDMA/GART
transfer chunk size on large contiguous migrations?

Previously, svm_migrate_copy_to_vram() and svm_migrate_copy_to_ram()
accumulated entire contiguous blocks or runs and let
svm_migrate_copy_memory_gart() transfer in GTT_MAX_PAGES (4 MiB) chunks
under a single entity->lock.  Flushing every SVM_PMD_NR (2 MiB on 4K
systems) in both copy functions doubles move_entities[0].lock acquisitions,
GART-map and copy IBs, vm_needs_flush TLB flushes, and fence churn on all
large migrations, including non-THP coherent migrations.  Because copied is
not advanced on continue paths, a skipped gap of SVM_PMD_NR or more slots
also flushes the next valid 4K page as a single-page transfer.

[ ... ]

>  #ifdef DEBUG_FORCE_MIXED_DOMAINS
> -	for (i =3D 0, j =3D 0; i < npages; i +=3D 4, j++) {
> -		if (j & 1)
> -			continue;
> -		svm_migrate_put_vram_page(adev, dst[i]);
> -		migrate->dst[i] =3D 0;
> -		svm_migrate_put_vram_page(adev, dst[i + 1]);
> -		migrate->dst[i + 1] =3D 0;
> -		svm_migrate_put_vram_page(adev, dst[i + 2]);
> -		migrate->dst[i + 2] =3D 0;
> -		svm_migrate_put_vram_page(adev, dst[i + 3]);
> -		migrate->dst[i + 3] =3D 0;
> -	}
> +	for (i =3D 0; i < npages; i +=3D 8)
> +		svm_migrate_put_dst_pages(migrate, i, min(i + 4, npages));
>  #endif

[Severity: Low]
Can this debug loop trigger a NULL pointer dereference in
migrate_vma_insert_page() on a 4K-fallback compound hole?

If a PMD-aligned anonymous hole begins at an unaligned slot index such as
i =3D 4 and falls back to 4K destination pages, this loop leaves
migrate->dst[4..7] populated while zeroing migrate->dst[8..11].
__migrate_device_pages() then iterates over all HPAGE_PMD_NR slots without
checking for zero tail entries, passing *dst =3D=3D 0 to
migrate_vma_insert_page(), which dereferences NULL in page_folio(page).

[ ... ]

> @@ -508,11 +629,18 @@ svm_migrate_vma_to_vram(struct kfd_node *node, stru=
ct svm_range *prange,

[ ... ]

> +	if (thp_migration_supported() && is_private_device &&
> +	    ((end - start) >> PAGE_SHIFT) >=3D SVM_PMD_NR)
> +		migrate.flags =3D migrate.flags | MIGRATE_VMA_SELECT_COMPOUND;

[Severity: Medium]
Should MIGRATE_VMA_SELECT_COMPOUND be gated on vma_is_anonymous(vma)?

svm_range_is_valid() and migrate_vma_setup() accept shmem/tmpfs and
file-backed VMAs, and migrate_vma_collect_huge_pmd() collects non-anonymous
PMD folios with MIGRATE_PFN_COMPOUND.  When svm_migrate_copy_to_vram()
falls back to 4K destination pages, __migrate_device_pages() calls
migrate_vma_split_unmapped_folio() -> folio_split_unmapped() before its
!folio_test_anon(folio) check, hitting
VM_WARN_ON_ONCE_FOLIO(!folio_test_anon(folio), folio) in
folio_split_unmapped().

[ ... ]

> @@ -852,6 +1004,10 @@ svm_migrate_vma_to_ram(struct kfd_node *node, struc=
t svm_range *prange,
>  	else
>  		migrate.flags =3D MIGRATE_VMA_SELECT_DEVICE_PRIVATE;
> =20
> +	if (thp_migration_supported() && is_private_device &&
> +	    ((end - start) >> PAGE_SHIFT) >=3D SVM_PMD_NR)
> +		migrate.flags =3D migrate.flags | MIGRATE_VMA_SELECT_COMPOUND;

[Severity: Medium]
When a CPU huge-PMD fault falls back to 4K system pages, can
migrate_vma_pages() ever succeed in splitting the device-private folio?

do_huge_pmd_device_private() holds an extra folio_get(folio) across
migrate_to_ram(), keeping folio_ref_count at 2 during migrate_vma_pages().
When svm_migrate_copy_to_ram() falls back to 4K pages (because
vma_thp_disabled() is true or order-9 allocation fails), it allocates,
DMA-maps, and SDMA-copies 512 4K pages, only for
migrate_vma_split_unmapped_folio() -> __folio_freeze_split_anon() to return
-EAGAIN because folio_ref_freeze() requires refcount 1.  The completed
2 MiB copy is discarded and a second fault is needed at PTE granularity.
Skipping MIGRATE_VMA_SELECT_COMPOUND when fault_page is set and
vma_thp_disabled() is true would avoid the guaranteed wasted copy for
THP-disabled VMAs.

[1] https://lore.kernel.org/r/86c43618-773e-4715-9afb-8e6603867294@amd.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218164255.2341=
15-1-xiaogang.chen@amd.com?part=3D3
