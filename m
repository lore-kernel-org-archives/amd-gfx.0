Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5FB9606A330
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 20:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dK1627y2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 64F4D10EEA1;
	Mon, 21 Dec 2026 20:21:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4FE6E10EEA1
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 20:21:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 99552605DC;
 Mon, 21 Dec 2026 20:21:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D5171F000DA;
 Mon, 21 Dec 2026 20:21:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797884498;
 bh=bS0Ne4TxAY49fdz4/IoisTGedhFsE+qwRPXOSb/kJ9Y=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=dK1627y22htmk8twTCA544Z3Yi7WlJ+OLCGt+akGYknfn7xZmqq44JI1DE+Dp5Sei
 L6LdUZDZXNaEfPeAA6ebZp7BLGQoluAFRpulWnCZCWvj2vl1J1UDkIMkCVJNY6O00M
 w1H1So0X010Ohzl6wLCVYwwVqODHA3IhEhtl8VK/1L/ojHire6UCMzafF59/QmptEE
 ruMgykFrcr878RAGF/iap3u7BTEYd14uoYlf3sTXYY6e8M65pLN21uwoYWzhCqi1n3
 8ZYM3lC5RDvAlr7E3E7ovN55IrNEGQui5RckngCPIYF6gX4hNmgFIxmCAYkOB0OCYN
 TTvEh+dVpGzhg==
Message-ID: <sashiko-outbox-283232@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdkfd: Zero hole pages migrated into a reused svm_bo
To: "Apurv Mishra" <Apurv.Mishra@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261221185745.942404-1-Apurv.Mishra@amd.com>
References: <20261221185745.942404-1-Apurv.Mishra@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 20:21:37 +0000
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Critical] drm/amdkfd: DMA_BIDIRECTIONAL mapping of ZERO_PAGE(0)
  crashes under SWIOTLB
- [High] drm/amdkfd: migrate_vma_pages() races with in-flight SDMA
  zeroing of holes
- [High] drm/amdkfd: svm_migrate_copy_to_vram() double-zeros fresh
  svm_bo over PCIe
- [Medium] drm/amdkfd: per-hole DMA mappings of ZERO_PAGE(0) exhaust
  SWIOTLB and IOVA
- [Low] drm/amdkfd: missing Fixes trailer for svm_migrate_copy_to_vram()
  bug fix
--

commit f6480456de74aa35b88d0abfdad9ce712ff746b8
Author: Apurv Mishra <Apurv.Mishra@amd.com>

> drm/amdkfd: Zero hole pages migrated into a reused svm_bo
>
> svm_migrate_copy_to_vram() does not copy hole pages (MIGRATE set, no
> source page: pte_none or the zero page) and relies on the svm_bo having
> been cleared at allocation. When the range still holds its svm_bo
> (svm_range_validate_svm_bo() reuses it while ttm_res is set), the VRAM
> page of a hole keeps whatever it held before.
>
> This happens after MADV_DONTNEED on a range that was in VRAM: the zap
> frees the device pages but the range keeps its svm_bo, actual_loc and
> vram_pages, so the next GPU fault migrates the now empty pages back into
> the old VRAM. GPU and CPU then read the data from before MADV_DONTNEED
> instead of zeros. With XNACK and device ASan, the shadow memory takes
> this path and stale shadow bytes are reported as unknown-crash or
> missed overflows.
>
> Copy hole pages from the zero page so they read as zero like untouched
> anonymous memory.
>
> Signed-off-by: Apurv Mishra <Apurv.Mishra@amd.com>

[Severity: Low]
This fixes a data-corruption bug in hole migration introduced when
svm_migrate_copy_to_vram() was added.  Should this include:

  Fixes: 0b0e518d61af ("drm/amdkfd: HMM migrate ram to vram")

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c b/drivers/gpu/drm/a=
md/amdkfd/kfd_migrate.c
> index 18652ecc0eb9f..de3ffeb14bbaf 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
> @@ -315,6 +315,13 @@ svm_migrate_copy_to_vram(struct kfd_node *node, stru=
ct svm_range *prange,
>  				svm_migrate_get_vram_page(prange, migrate->dst[i]);
>  				migrate->dst[i] =3D migrate_pfn(migrate->dst[i]);
>  				mpages++;
> +				/*
> +				 * A hole has no source page, but the VRAM page of a
> +				 * reused svm_bo still holds old data. Copy from the zero
> +				 * page so it reads as zero like untouched memory.
> +				 */
> +				if (!spage)
> +					spage =3D ZERO_PAGE(0);
>  			}
>  		}
>  		if (spage && !is_zone_device_page(spage)) {

[Severity: Critical]
Can mapping ZERO_PAGE(0) with DMA_BIDIRECTIONAL here crash the kernel under
SWIOTLB?

svm_migrate_copy_to_vram() passes spage to dma_map_page() with
DMA_BIDIRECTIONAL, and svm_range_dma_unmap_dev() unmaps it without
DMA_ATTR_SKIP_CPU_SYNC.  When SWIOTLB is active,
__swiotlb_tbl_unmap_single() calls swiotlb_bounce() to copy the bounce
buffer back into empty_zero_page[], which sits in write-protected .rodata
and immediately faults.

On IOMMU-enabled systems, DMA_BIDIRECTIONAL also installs an IOMMU_WRITE
mapping for the global empty_zero_page[].  Under CONFIG_DMA_API_DEBUG,
mapping ZERO_PAGE(0) for two or more hole pages triggers
overlapping-cacheline EEXIST errors and flags .rodata as an illegal DMA
area; on non-coherent platforms it also runs unsynchronized CPU cache
invalidations on empty_zero_page[].

Zeroing VRAM hole pages locally with the GPU SDMA fill engine (such as
amdgpu_ttm_fill_mem()) would avoid DMA-mapping ZERO_PAGE(0) altogether.

[Severity: High]
Can migrate_vma_pages() expose hole pages to CPU threads before the SDMA
zero-copy finishes?

For hole entries (page =3D=3D NULL), __migrate_device_pages() calls
migrate_vma_insert_page(), which on MEMORY_DEVICE_COHERENT GPUs (XGMI
CPU-connected devices) immediately installs a present, writable CPU PTE.
svm_migrate_vma_to_vram() calls migrate_vma_pages() before
svm_migrate_copy_done() waits for the SDMA fence:

CPU0                              CPU1
svm_migrate_vma_to_vram()
  svm_migrate_copy_to_vram()
    amdgpu_copy_buffer() (async)
  migrate_vma_pages()
    migrate_vma_insert_page()
      set_pte_at() (present)
                                  reads stale VRAM / writes new data
  svm_migrate_copy_done()
    <SDMA zero-copy completes>    <-- overwrites CPU1 write with zeros

Because the PTE is present, CPU1 accesses the page directly over XGMI
without faulting or taking migration locks, seeing stale pre-MADV_DONTNEED
data or having its writes silently clobbered with zeros.  Waiting for
hole-zeroing completion before migrate_vma_pages() would close this
window.

[Severity: Medium]
Can allocating a separate DMA mapping per hole page exhaust SWIOTLB or
IOMMU IOVA space?

svm_migrate_copy_to_vram() calls dma_map_page() for every hole page and
keeps all scratch[] mappings live until svm_range_dma_unmap_dev() runs
after the entire VMA copy completes.  Migrating a sparse range with more
than 64 MiB of holes (the default SWIOTLB pool size) pins more bounce
slots than available, causing dma_map_page() to fail and abort migration
even if the DMA direction were changed to DMA_TO_DEVICE.  Zeroing holes
via a VRAM-local SDMA fill or reusing a single read-only mapping would
avoid per-hole DMA mappings.

[Severity: High]
Does this unconditionally re-zero freshly allocated svm_bo memory over
PCIe?

When svm_range_vram_node_new() allocates a new svm_bo with
AMDGPU_GEM_CREATE_VRAM_CLEARED, the VRAM is already cleared locally via
amdgpu_ttm_clear_buffer() and waited on before svm_migrate_vma_to_vram()
runs.  Because svm_migrate_copy_to_vram() does not distinguish a reused
svm_bo from a fresh one, every first-touch GPU fault or untouched
anonymous prefetch now does per-page dma_map_page() and 4 MiB GART-mapped
PCIe SDMA copies serialized under adev->mman.move_entities[0].lock.
Tracking whether the svm_bo was reused and clearing reused hole runs
locally with amdgpu_ttm_fill_mem() would avoid the double-zeroing and
PCIe overhead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221185745.9424=
04-1-Apurv.Mishra@amd.com?part=3D1
