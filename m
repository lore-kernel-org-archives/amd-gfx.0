Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C824E606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 17:46:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iAaSOQmw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 67CC010E898;
	Wed,  9 Dec 2026 17:46:23 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5072510E898
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 17:46:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 915E960107;
 Wed,  9 Dec 2026 17:46:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 391831F0092B;
 Wed,  9 Dec 2026 17:46:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796838376;
 bh=sfLYHtqNa1rU5Lo1vuXwKc+iTV7bRwHn5jOpbCbePN8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=iAaSOQmwdengOUx4BVRvP9LgM5Fgbxl8xnqyAmVbIAGPiox8o4A1gONd5DZWMTQJj
 nNF3tl+4QYb9TqLRWJVpw7wveuMNeLF8pAh7964GvR0osp8zC+2krFAhTWCDpCb8G+
 Fp+/1LgujhThhMVA86azh1ClzkMAm5pz/GEMNlPXOrLmtXlVG9XbPNJ9fXxzkmZJeF
 GW961Yl5DlB0FPftf5f4zcHUY81Ym3ju/NkS++GTzFmVEH65cidcnlbr5/6qzSTJTD
 xGIiGj7QBxal4rPh/BUdAJkVO8ZO/okyVmBDIxL/bxVrOBr/MgFOYabHzrkudshi//
 JQPMK4PCah2vA==
Message-ID: <sashiko-outbox-259313@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 7/7] drm/amdgpu: Add driver managed buffer copy
To: "Tvrtko Ursulin" <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209171337.57970-8-tvrtko.ursulin@igalia.com>
References: <20261209171337.57970-1-tvrtko.ursulin@igalia.com>
 <20261209171337.57970-8-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 17:46:15 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] drm/amdgpu: missing dst_bo dma_resv sync in
  amdgpu_gem_copy_buffer_ioctl()
- [High] drm/amdgpu: too few dma_resv fence slots in
  amdgpu_gem_copy_buffer_ioctl()
- [High] drm/amdgpu: missing domain validation in
  amdgpu_gem_copy_buffer_ioctl()
- [High] drm/amdgpu: unvalidated userptr DMA UAF in
  amdgpu_gem_copy_buffer_ioctl()
- [High] drm/amdgpu: OOB dma_address read in amdgpu_ttm_map_buffer() on
  TMZ GART BO
- [High] drm/amdgpu: OOB VRAM access in amdgpu_ttm_map_buffer() on
  large-page kernels
- [Medium] drm/amdgpu: missing dst_bo TMZ check in
  amdgpu_gem_copy_buffer_ioctl()
- [Medium] drm/amdgpu: overlapping range copy bug in
  amdgpu_gem_copy_buffer_ioctl()
- [Medium] drm/amdgpu: race on num_move_entities in
  amdgpu_gem_copy_buffer_ioctl()
--

commit 48051ecdad1ab08d4663055a174c8a7aa13b863c
Author: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

drm/amdgpu: Add driver managed buffer copy

This commit exposes the kernel's TTM buffer copy path to userspace via a new
DRM_IOCTL_AMDGPU_GEM_COPY_BUFFER ioctl so buffer contents can be copied
without GPU virtual memory mappings or dma-buf exports.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_gem.c
> index 8ef04463cf12d..9ee062dc1839a 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c

[ ... ]

> @@ -1332,6 +1333,170 @@ int amdgpu_gem_list_handles_ioctl(struct drm_devi=
ce *dev, void *data,

[ ... ]

> +	if (check_add_overflow(args->src_offset, args->copy_size, &end) ||
> +	    end > amdgpu_bo_size(src_bo)) {
> +		r =3D -E2BIG;
> +		goto err_sizes;
> +	}
> +
> +	if (check_add_overflow(args->dst_offset, args->copy_size, &end) ||
> +	    end > amdgpu_bo_size(dst_bo)) {
> +		r =3D -E2BIG;
> +		goto err_sizes;
> +	}
> +
> +	drm_exec_init(&exec, DRM_EXEC_INTERRUPTIBLE_WAIT |
> +			     DRM_EXEC_IGNORE_DUPLICATES, 0);

[Severity: Medium]
Can an overlapping same-BO copy silently corrupt data here?

DRM_EXEC_IGNORE_DUPLICATES permits src_bo =3D=3D dst_bo, and the offset che=
cks
do not reject overlapping byte ranges.  amdgpu_ttm_copy_mem_to_mem() copies
strictly forward in chunks, so when src_offset < dst_offset < src_offset +
copy_size, earlier writes overwrite unread source bytes.

> +	drm_exec_until_all_locked(&exec) {
> +		r =3D drm_exec_prepare_obj(&exec, &src_bo->tbo.base, 1);
> +		drm_exec_retry_on_contention(&exec);
> +		if (r)
> +			goto err_unlock;
> +
> +		r =3D drm_exec_prepare_obj(&exec, &dst_bo->tbo.base, 1);
> +		drm_exec_retry_on_contention(&exec);
> +		if (r)
> +			goto err_unlock;
> +	}

[Severity: High]
Is reserving one fence slot per BO before ttm_bo_validate() enough to avoid
a BUG_ON in dma_resv_add_fence()?

When ttm_bo_validate() performs an accelerated move, ttm_bo_handle_move_mem=
()
calls dma_resv_reserve_fences(bo->base.resv, 1), which is a no-op when one
slot is already free, and ttm_bo_move_accel_cleanup() consumes that slot
with a DMA_RESV_USAGE_KERNEL fence.

Because DMA_RESV_USAGE_KERNEL has lower numeric value than
DMA_RESV_USAGE_WRITE and DMA_RESV_USAGE_READ, dma_resv_add_fence() cannot
reuse that slot later and hits BUG_ON(fobj->num_fences >=3D fobj->max_fence=
s).
Reserving the copy fence slot after validation would avoid this.

> +	r =3D ttm_bo_validate(&src_bo->tbo, &src_bo->placement, &ctx);
> +	if (r)
> +		goto err_unlock;
> +
> +	r =3D ttm_bo_validate(&dst_bo->tbo, &dst_bo->placement, &ctx);
> +	if (r)
> +		goto err_unlock;

[Severity: High]
Will ttm_bo_validate() leave an evicted or special-domain BO outside VRAM
and GTT, causing SDMA to access GPU MC address 0?

amdgpu_evict_flags() overwrites bo->placement with AMDGPU_GEM_DOMAIN_CPU on
eviction, so validating against the stale bo->placement without calling
amdgpu_bo_placement_from_domain() leaves evicted BOs in TTM_PL_SYSTEM.  For
TTM_PL_SYSTEM and special domains such as GDS or DOORBELL,
amdgpu_ttm_domain_start() returns 0, directing SDMA to MC address 0 plus
offset.

In addition, AMDGPU_PL_PREEMPT resources trigger a WARN_ON in
amdgpu_ttm_map_buffer(), and pinned BOs fail ttm_bo_validate() with -EINVAL
when their cached placement does not match their current resource.

> +	src_mem.bo =3D &src_bo->tbo;
> +	src_mem.mem =3D src_bo->tbo.resource;
> +	src_mem.offset =3D args->src_offset;
> +	dst_mem.bo =3D &dst_bo->tbo;
> +	dst_mem.mem =3D dst_bo->tbo.resource;
> +	dst_mem.offset =3D args->dst_offset;

[Severity: High]
Could a non-PAGE_SIZE-aligned offset on an encrypted VRAM BO cause
out-of-bounds VRAM DMA on kernels with PAGE_SIZE > 4 KiB?

When tmz is true, amdgpu_ttm_map_buffer() maps the buffer through a GART
window and adds offset =3D mm_cur->start & ~PAGE_MASK to *addr.  In the VRAM
branch, however, it does not mask mm_cur->start with PAGE_MASK:

drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c:amdgpu_ttm_map_buffer() {
	...
	} else {
		u64 pa =3D mm_cur->start + adev->vm_manager.vram_base_offset;

		amdgpu_gart_map_vram_range(adev, pa, 0, num_pages, flags, cpu_addr);
	}
}

Because amdgpu_gmc_set_pte_pde() only masks the low 12 bits, bits
[PAGE_SHIFT-1:12] of the offset are applied twice, shifting SDMA access up
to PAGE_SIZE - 4096 bytes past the end of the BO.

> +	if (amdgpu_ttm_tt_is_readonly(dst_bo->tbo.ttm)) {
> +		r =3D -EACCES;
> +		goto err_unlock;
> +	}

[Severity: High]
Does allowing userptr BOs here open an SDMA DMA use-after-free on host
pages?

This check lets userptr BOs proceed without validating user pages via HMM,
taking adev->notifier_lock, or attaching the copy fence to
bo->parent->tbo.base.resv.  When a user VMA is unmapped,
amdgpu_hmm_invalidate_gfx() waits only on bo->parent->tbo.base.resv and
leaves stale dma_address entries in TTM_PL_TT:

CPU0                              CPU1
amdgpu_gem_copy_buffer_ioctl()
  amdgpu_ttm_copy_mem_to_mem()
  dma_resv_add_fence(bo->resv)
                                  amdgpu_hmm_invalidate_gfx()
                                    lock(&adev->notifier_lock)
                                    dma_resv_wait_timeout(parent->resv)
                                    unlock(&adev->notifier_lock)
                                  /* host pages freed while SDMA runs */
SDMA accesses freed pages         <-- use-after-free

Unpopulated userptr BOs can also pass NULL page pointers to
sg_alloc_table_from_pages() in amdgpu_ttm_tt_pin_userptr().

> +	if (!drm_dev_enter(dev, &idx)) {
> +		r =3D -ENODEV;
> +		goto err_unlock;
> +	}
> +
> +	e =3D atomic_inc_return(&adev->mman.next_move_entity) %
> +			      adev->mman.num_move_entities;

[Severity: Medium]
Can a concurrent PCI shutdown zero adev->mman.num_move_entities before this
modulo and trigger a divide-by-zero oops?

num_move_entities is checked only at function entry before sleeping in
drm_exec_prepare_obj() and ttm_bo_validate().  During reboot or kexec,
amdgpu_pci_shutdown() runs without freezing userspace or calling
drm_dev_unplug(), so drm_dev_enter() still succeeds:

CPU0                              CPU1
amdgpu_gem_copy_buffer_ioctl()
  check num_move_entities !=3D 0
  ttm_bo_validate() /* sleeps */
                                  amdgpu_pci_shutdown()
                                    amdgpu_device_suspend()
                                      amdgpu_ttm_disable_buffer_funcs()
                                        amdgpu_ttm_buffer_entity_fini()
                                        num_move_entities =3D 0
  drm_dev_enter() /* succeeds */
  % adev->mman.num_move_entities  <-- divide-by-zero

If CPU0 runs slightly earlier while buffer_funcs_enabled is still true,
amdgpu_ttm_copy_mem_to_mem() can also submit to a finalized move entity
with a destroyed mutex and freed GART node.

> +	r =3D amdgpu_ttm_copy_mem_to_mem(adev, &adev->mman.move_entities[e],
> +				       &src_mem, &dst_mem,
> +				       args->copy_size,
> +				       amdgpu_bo_encrypted(src_bo),
> +				       src_bo->tbo.base.resv, &fence);

[Severity: High]
Does omitting dst_bo->tbo.base.resv here allow the SDMA copy to race with
in-flight operations on dst_bo?

amdgpu_ttm_copy_mem_to_mem() forwards its single resv argument to
amdgpu_ttm_prepare_job(), which adds scheduler dependencies only from
src_bo->tbo.base.resv.  A newly allocated VRAM destination BO carries an
asynchronous clear fence from amdgpu_bo_create() on a separate clear
entity, so the clear job can run concurrently and zero out newly copied
data.

[Severity: Medium]
Should this check that src_bo and dst_bo have matching
AMDGPU_GEM_CREATE_ENCRYPTED flags?

amdgpu_ttm_copy_mem_to_mem() applies the single tmz flag to both the source
and destination GART mappings and the SDMA copy packet.  Copying between an
encrypted BO and an unencrypted BO either writes plaintext into a TMZ
buffer or maps a non-TMZ destination with AMDGPU_PTE_TMZ, corrupting the
destination contents.

[Severity: High]
Would a TMZ copy involving a GART-bound TTM_PL_TT BO read out of bounds
past bo->ttm->dma_address[]?

When a GTT BO is bound via amdgpu_ttm_alloc_gart(), amdgpu_res_first()
includes the GART aperture page offset node->start in cur->start.  With
tmz set, amdgpu_ttm_map_buffer() skips the direct-access path and indexes
bo->ttm->dma_address[] with mm_cur->start >> PAGE_SHIFT instead of a
BO-relative page index:

drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c:amdgpu_ttm_map_buffer() {
	...
	if (mem->mem_type =3D=3D TTM_PL_TT) {
		dma_addr_t *dma_addr;

		dma_addr =3D &bo->ttm->dma_address[mm_cur->start >> PAGE_SHIFT];
		amdgpu_gart_map(adev, 0, num_pages, dma_addr, flags, cpu_addr);
	...
}

amdgpu_gart_map() then reads out-of-bounds kernel heap memory and programs
it as physical DMA addresses into the GART window PTEs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209171337.5797=
0-1-tvrtko.ursulin@igalia.com?part=3D7
