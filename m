Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53400606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 16:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FgAbJHMv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D50141138E3;
	Fri, 18 Dec 2026 16:59:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1ED771138E3
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 16:59:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5CA3862A17;
 Fri, 18 Dec 2026 16:59:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 041B51F000DB;
 Fri, 18 Dec 2026 16:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797613169;
 bh=mMCna/bifD6YNxbDRD28respwQxwhmMCp3B/5oGYvrg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=FgAbJHMvSxZKdwGSB5iulIPYOI5C+R7QiRwSkMEJmfmcGGwGaLOKOqyX9Ec7yuLLE
 qTJe9TRv5MXY4U584ClcJ5/UUETZY2wWenNb4fAnK/DCv+0NORT6dknUwNpPjleFnU
 j8082blgcF9WheI3+vyrgXWNn7F5JAHQsoB1F1JHD71Q3bkEqu2Db/VsZG6PGXNtkR
 1ydwCdQMUcMeEkoOHM15T/e0JE6EPHJND1s8UexRLhmy6R0wMPFU+yzkAyVUZCYV6A
 E3y1qQ/gi0ufrFUX9Wjesde14jaNvoo4N25Mv/Tr5E1ujsOkgh1jI/nrh8P2IhyVUJ
 l7z/kDDD/hPdw==
Message-ID: <sashiko-outbox-278240@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/3] drm/amdkfd: Do not migrate partial THP memory at
 CPU/GPU page fault handler
To: Xiaogang.Chen <xiaogang.chen@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218164255.234115-3-xiaogang.chen@amd.com>
References: <20261218164255.234115-1-xiaogang.chen@amd.com>
 <20261218164255.234115-3-xiaogang.chen@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 16:59:28 +0000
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
- [High] drm/amdkfd: CPU fault livelock on split prange in
  svm_migrate_to_ram()
- [High] drm/amdkfd: unsafe page-table walk in
  svm_range_cpu_huge_folio_order()
- [High] drm/amdkfd: hugetlb PMD page-table UAF in
  svm_range_cpu_huge_folio_order()
- [Medium] drm/amdkfd: THP fault sizing overrides granularity and
  inflates huge zero PMDs
- [Medium] drm/amdkfd: PMD walk inflates mapping on no-migration GPU
  faults
- [Medium] drm/amdkfd: svm_range_restore_pages() checks zone type on
  faulting GPU
- [Low] drm/amdkfd: miss migration PMD in
  svm_range_cpu_huge_folio_order()
--

commit eeac919cffd322d456ac98184da8d8f7e13d5681
Author: Xiaogang Chen <xiaogang.chen@amd.com>

drm/amdkfd: Do not migrate partial THP memory at CPU/GPU page fault handler

This commit expands the migration range to the compound folio order during
CPU and GPU page faults when a PMD-mapped THP is fully covered by the
faulting svm_range, falling back to prange->granularity when the range is
split or PTE-mapped.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c b/drivers/gpu/drm/a=
md/amdkfd/kfd_migrate.c
> index 3fe8669b0e63e..84beb06f329e6 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c

[ ... ]

> @@ -1129,8 +1132,40 @@ static vm_fault_t svm_migrate_to_ram(struct vm_fau=
lt *vmf)
>  	if (!prange->actual_loc)
>  		goto out_unlock_prange;
> =20
> -	/* Align migration range start and size to granularity size */
> -	size =3D 1UL << prange->granularity;
> +	order =3D folio_order(folio);
> +
> +	/*
> +	 * A PMD device-private fault always passes the folio head in
> +	 * vmf->page. If this prange still covers the whole folio, migrate
> +	 * at folio order so HMM can collect MIGRATE_PFN_COMPOUND.
> +	 *
> +	 * Do not want migrate partial THP device memory. If do HMM will split
> +	 * THP folio. If the compound folio has extra ref/pin the split will fa=
il,
> +	 * then skip migration, leave without page restore, then cpu keep retry.
> +	 *
> +	 * If the prange was split and no longer covers the PMD, do not call
> +	 * split_folio() here: it is not exported to modules. Walk only this
> +	 * prange and let migrate_vma_setup() split the PMD inside mm.
> +	 *
> +	 * If the fault address has PTE mapping device-private memory use
> +	 * prange->granularity to decide migration size.
> +	 */
> +	if (order && !vmf->pte) {
> +		unsigned long folio_start =3D ALIGN_DOWN(addr, 1UL << order);
> +		unsigned long folio_last =3D folio_start + (1UL << order) - 1;
> +
> +		if (prange->start > folio_start || prange->last < folio_last) {
> +			pr_debug("partial prange on device THP svms 0x%p prange [0x%lx 0x%lx]=
 folio [0x%lx 0x%lx]\n",
> +				 prange->svms, prange->start, prange->last,
> +				 folio_start, folio_last);
> +			size =3D 1UL << prange->granularity;
> +		} else {
> +			size =3D 1UL << max(prange->granularity, order);
> +		}
> +	} else {
> +		size =3D 1UL << prange->granularity;
> +	}

[Severity: High]
Will letting migrate_vma_setup() split the PMD here livelock the faulting
CPU task?

When a CPU faults on a device-private PMD, do_huge_pmd_device_private()
takes an extra reference with folio_get(folio) before calling
svm_migrate_to_ram().  Inside migrate_vma_collect_huge_pmd(),
folio_get(folio) unconditionally takes a second extra reference even when
folio =3D=3D fault_folio, then falls through to split_folio(folio) for the
unaligned sub-PMD range before dropping it.

unmap_folio() checks folio_expected_ref_count(folio) !=3D folio_ref_count(f=
olio) - 1,
sees two extra references, and returns -EAGAIN immediately.
migrate_vma_collect_huge_pmd() then skips the PMD so migrate.cpages stays
0, svm_migrate_to_ram() returns 0 without migrating or splitting, and the
CPU retries the same device-private PMD fault forever.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/a=
mdkfd/kfd_svm.c
> index fc1ac33d6c4e4..9f29df19299bc 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c

[ ... ]

> +static unsigned int
> +svm_range_cpu_huge_folio_order(struct vm_area_struct *vma, unsigned long=
 va)
> +{
> +	struct mm_struct *mm =3D vma->vm_mm;
> +	pgd_t *pgd;
> +	p4d_t *p4d;
> +	pud_t *pud;
> +	pmd_t *pmdp;
> +	pmd_t pmd;
> +
> +	pgd =3D pgd_offset(mm, va);
> +	if (pgd_none(*pgd) || unlikely(pgd_bad(*pgd)))
> +		return 0;
> +
> +	p4d =3D p4d_offset(pgd, va);
> +	if (p4d_none(*p4d) || unlikely(p4d_bad(*p4d)))
> +		return 0;
> +
> +	pud =3D pud_offset(p4d, va);
> +	if (pud_none(*pud) || unlikely(pud_bad(*pud)))
> +		return 0;
> +
> +	pmdp =3D pmd_offset(pud, va);
> +	pmd =3D pmdp_get_lockless(pmdp);

[Severity: High]
Can these repeated plain page-table reads dereference an invalid kernel
pointer under mmap_read_lock?

Because *pud is read multiple times without a single-load snapshot and
pud_bad(__pud(0)) returns 0 on x86_64, a concurrent huge PUD zap under
mmap_read_lock (for example via MADV_DONTNEED) can clear *pud between
pud_none() and pud_bad():

CPU0                              CPU1
svm_range_cpu_huge_folio_order()
  pud_none(*pud) -> false
                                  zap_huge_pud()
                                    *pud =3D __pud(0)
  pud_bad(*pud) -> false (x86_64)
  pmdp =3D pmd_offset(pud, va)
  pmdp_get_lockless(pmdp)  <-- dereferences __va(0) + pmd_index(va)

In addition, on PPC64 Hash MMU, hash__p4d_bad() and hash__pud_bad() do not
test _PAGE_PTE, so a 1GB or 16GB leaf mapping passes *_bad() and is treated
as a PMD table pointer in pmd_offset().  Loading each level once with
pgdp_get()/p4dp_get()/pudp_get(), checking *_present() and *_leaf(), and
using lockless offset helpers (as in folio_walk_start()) avoids both issues.

[Severity: High]
Can walking past the PUD here cause a use-after-free on a shared hugetlb
PMD page table?

svm_range_restore_pages() calls svm_range_cpu_huge_folio_order() under only
mmap_read_lock(mm), before migrate_vma_setup() rejects hugetlb VMAs.  With
CONFIG_HUGETLB_PMD_PAGE_TABLE_SHARING, a shared hugetlb PMD page table can
be unshared and freed without holding mmap_write_lock(mm):

CPU0                              CPU1
svm_range_cpu_huge_folio_order()
  pmdp =3D pmd_offset(pud, va)
                                  try_to_unmap_one()
                                    huge_pmd_unshare()
                                  munmap() (other process)
                                    frees PMD table page
  pmdp_get_lockless(pmdp)  <-- use-after-free

Calling pmd_trans_huge() on a hugetlb VMA also violates the PPC64 arch
contract forbidding it without checking vma->vm_flags.  Returning 0 early
for vma_is_hugetlb(vma) and vma_is_dax(vma) (or requiring
vma_is_anonymous(vma)) prevents both.

> +
> +	if (pmd_trans_huge(pmd) || pmd_is_device_private_entry(pmd))
> +		return PMD_ORDER;

[Severity: Low]
Should this also check pmd_is_migration_entry(pmd)?

During a concurrent core-mm THP migration (such as compaction or NUMA
balancing), both pmd_trans_huge(pmd) and pmd_is_device_private_entry(pmd)
are false while the PMD migration entry is installed, so this returns 0 and
falls back to sub-PMD prange->granularity, causing an unnecessary THP split
once the migration completes.

[ ... ]

>  	size =3D 1UL << prange->granularity;
> +	if (thp_migration_supported() && svm_is_private_zone(adev)) {

[Severity: Medium]
Does gating this on svm_is_private_zone(adev) miss heterogeneous multi-GPU
migrations?

When an APU (with apu_prefer_gtt) or a MEMORY_DEVICE_COHERENT GPU faults on
a prange currently residing in a discrete MEMORY_DEVICE_PRIVATE GPU,
svm_is_private_zone(adev) is false on the faulting device, so
svm_migrate_vram_to_ram() runs on prange->actual_loc with an unexpanded
sub-PMD range and hits the partial-THP split and retry issue this patch is
trying to avoid.  Checking the migration source (prange->actual_loc) or
destination (best_loc) device instead of the faulting adev would cover
these cases.

> +		unsigned int order;
> +
> +		order =3D svm_range_cpu_huge_folio_order(vma, addr << PAGE_SHIFT);
> +		if (order) {
> +			unsigned long folio_start =3D ALIGN_DOWN(addr, 1UL << order);
> +			unsigned long folio_last =3D folio_start + (1UL << order) - 1;
> +
> +			if (prange->start > folio_start ||
> +			    prange->last < folio_last) {
> +				pr_debug("partial prange on CPU THP svms 0x%p prange [0x%lx 0x%lx] f=
olio [0x%lx 0x%lx]\n",
> +					 svms, prange->start, prange->last,
> +					 folio_start, folio_last);
> +			} else {
> +				size =3D 1UL << max_t(unsigned int,
> +						    prange->granularity, order);
> +			}
> +		}
> +	}

[Severity: Medium]
Can overriding prange->granularity up to PMD_ORDER cause 2MB VRAM
allocation amplification on huge zero PMDs and CPU-GPU ping-pong thrashing?

svm_range_cpu_huge_folio_order() matches pmd_trans_huge(pmd) without
excluding is_huge_zero_pmd(pmd); because migrate_vma_collect_huge_pmd()
never splits huge_zero_folio and sends it straight to
migrate_vma_collect_hole(), expanding size to 2MB allocates 512 pages of
VRAM on sparse GPU faults over zero pages with no split-avoidance benefit.

In addition, both svm_range_restore_pages() and svm_migrate_to_ram() now
silently override a smaller user-configured KFD_IOCTL_SVM_ATTR_GRANULARITY
on anonymous THPs, which turns disjoint CPU and GPU accesses within the
same 2MB folio into a persistent 2MB ping-pong migration loop.

>  	start =3D max_t(unsigned long, ALIGN_DOWN(addr, size), prange->start);
>  	last =3D min_t(unsigned long, ALIGN(addr + 1, size) - 1, prange->last);
>  	if (prange->actual_loc !=3D 0 || best_loc !=3D 0) {

[Severity: Medium]
Does running the PMD walk and size expansion before this migration check
amplify mapping work on no-migration GPU faults?

When prange->actual_loc =3D=3D 0 and best_loc =3D=3D 0 (such as sysmem or
access-in-place ranges), migrate_vma_setup() is never called, yet
svm_range_validate_and_map() still receives the inflated 2MB [start, last]
window and executes up to 512 per-4KB dma_unmap_page()/dma_map_page() calls
in svm_range_dma_map_dev().  The page-table walk is also redundant whenever
prange->granularity >=3D PMD_ORDER; gating the block on
(prange->actual_loc !=3D 0 || best_loc !=3D 0) && prange->granularity < PMD=
_ORDER
avoids both overheads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218164255.2341=
15-1-xiaogang.chen@amd.com?part=3D2
