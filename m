Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3647606A32D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 15:30:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b/fxfskb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7538310FB86;
	Tue,  8 Dec 2026 15:30:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE32910FB86
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 15:30:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 76EBD4005D;
 Tue,  8 Dec 2026 15:30:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EF711F0092B;
 Tue,  8 Dec 2026 15:30:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796743821;
 bh=zRnT3FteNl4poU3CqnbmdWExtRfCzDTFsxA9idlcqqs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=b/fxfskbn3alJ2tW6nvWjhWa9Y3fsaZ4RNswu2I9fejDraQtm9QyqBwQ96pBf+6fQ
 CoPQ4Cx+/In4FiQP9/rh1o+WYX0+5CbM6HhUi85ss9mMuOFABam7x09OaXmP438A37
 Ycdylaw9RynwYD/Wcajs+CsG0c7LIrxnXzC2zH5cGv2+3cUc9oY3W/ZmJse3SoMKw8
 +TTR2VxF1H8s8OdVNMQ7H+toGRC/6bhSpiZn11Ix3F+ssN+skl+LrbrFL/f4KlNTTw
 ykfEOvTqPdq6I0lAjFVDE7PBzphvQoSFNhKkI6A7a5F1GZ+8JS5X/a8S9kviWaiWiJ
 A0P69Qzhv1cvQ==
Message-ID: <sashiko-outbox-256903@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 7/7] drm/amdgpu: Add driver managed buffer copy
To: "Tvrtko Ursulin" <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261208150920.40443-8-tvrtko.ursulin@igalia.com>
References: <20261208150920.40443-1-tvrtko.ursulin@igalia.com>
 <20261208150920.40443-8-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 15:30:20 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [Critical] drm/amdgpu: missing BO validation in
  amdgpu_gem_copy_buffer_ioctl()
- [Critical] drm/amdgpu: unvalidated userptr DMA UAF in
  amdgpu_gem_copy_buffer_ioctl()
- [Critical] drm/amdgpu: divide-by-zero and unplug race in
  amdgpu_gem_copy_buffer_ioctl()
- [Critical] drm/amdgpu: missing src_bo resv sync in
  amdgpu_gem_copy_buffer_ioctl()
- [Critical] drm/amdgpu: OOB dma_address read in amdgpu_ttm_map_buffer()
  on TMZ GART BO
- [Critical] drm/amdgpu: OOB VRAM access in amdgpu_ttm_map_buffer() on
  large-page kernels
- [High] drm/amdgpu: BOOKKEEP fence usage breaks sync in
  amdgpu_gem_copy_buffer_ioctl()
- [High] drm/amdgpu: fence leak and UAF on error in
  amdgpu_gem_copy_buffer_ioctl()
- [High] drm/amdgpu: omit DRM_EXEC_IGNORE_DUPLICATES in
  amdgpu_gem_copy_buffer_ioctl()
- [High] drm/amdgpu: slab OOB read in amdgpu_res_first() on zero
  copy_size
- [Medium] drm/amdgpu: unprivileged kernel move_entities abuse in
  copy_buffer ioctl
- [Medium] drm/amdgpu: missing dst_bo TMZ check in
  amdgpu_gem_copy_buffer_ioctl()
--

commit 1db077a5aeb6ff0ce31b9b805dc170fe8821fb59
Author: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

drm/amdgpu: Add driver managed buffer copy

This commit adds the DRM_IOCTL_AMDGPU_GEM_COPY_BUFFER ioctl to copy content
between two GEM buffer objects using the kernel's TTM SDMA copy path,
exporting amdgpu_ttm_copy_mem_to_mem() for use by
amdgpu_gem_copy_buffer_ioctl().

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_drv.c
> index 467e3a005c75b..6ad61ce2dc6c1 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> @@ -3207,6 +3207,7 @@ const struct drm_ioctl_desc amdgpu_ioctls_kms[] =3D=
 {
>  	DRM_IOCTL_DEF_DRV(AMDGPU_PROC_OPTIONS, amdgpu_proc_options_ioctl, DRM_A=
UTH|DRM_RENDER_ALLOW),
>  	DRM_IOCTL_DEF_DRV(AMDGPU_UALINK_HANDLE, amdgpu_gem_ualink_handle_ioctl,=
 DRM_AUTH|DRM_RENDER_ALLOW),
>  	DRM_IOCTL_DEF_DRV(AMDGPU_GEM_LIST_CONTEXTS, amdgpu_gem_list_contexts_io=
ctl, DRM_AUTH|DRM_RENDER_ALLOW),
> +	DRM_IOCTL_DEF_DRV(AMDGPU_GEM_COPY_BUFFER, amdgpu_gem_copy_buffer_ioctl,=
 DRM_AUTH|DRM_RENDER_ALLOW),
>  };

[Severity: Medium]
Can an unprivileged render-node client starve kernel TTM migrations and
other clients' SDMA work by flooding this ioctl?

amdgpu_gem_copy_buffer_ioctl() dispatches arbitrary user-sized copies
directly onto adev->mman.move_entities[], which are initialized at
DRM_SCHED_PRIORITY_KERNEL and limited to a single entity on SDMA 7.0.x.
Because amdgpu_ttm_copy_mem_to_mem() holds entity->lock across the entire
chunk loop (splitting GART-windowed transfers into 4 MiB chunks), large
unthrottled copies contend on entity->lock and preempt kernel evictions
and normal-priority SDMA queues.  Should this use separate normal-priority
entities or restrict access?

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_gem.c
> index deaffdf66e5a9..9ae3f2050c6e0 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c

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

[Severity: High]
What happens if userspace passes args->copy_size =3D=3D 0 with src_offset or
dst_offset equal to amdgpu_bo_size()?

That passes the bounds check and calls amdgpu_res_first(res, res->size, 0,
&cur).  For a TTM_PL_TT resource, amdgpu_gtt_mgr_new() allocates only a
single mm_nodes[0] element, so the loop in amdgpu_res_first() advances
node past the end of mm_nodes[]:

drivers/gpu/drm/amd/amdgpu/amdgpu_res_cursor.h:amdgpu_res_first() {
    ...
		node =3D to_ttm_range_mgr_node(res)->mm_nodes;
		while (start >=3D node->size << PAGE_SHIFT)
			start -=3D node++->size << PAGE_SHIFT;

		cur->start =3D (node->start << PAGE_SHIFT) + start;
		cur->size =3D min((node->size << PAGE_SHIFT) - start, size);
    ...
}

This causes a slab out-of-bounds read and can loop across adjacent zeroed
slab memory or trigger a KASAN crash.  Even when offset is less than the
BO size, copy_size =3D=3D 0 skips the copy loop and fails with -ENXIO becau=
se
fence remains NULL.  Rejecting args->copy_size =3D=3D 0 up front avoids bot=
h.

> +	drm_exec_init(&exec, DRM_EXEC_INTERRUPTIBLE_WAIT, 0);
> +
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
Will the second drm_exec_prepare_obj() fail with -EALREADY when src_bo and
dst_bo share a dma_resv?

Every AMDGPU_GEM_CREATE_VM_ALWAYS_VALID BO in a VM shares
vm->root.bo->tbo.base.resv, and the same happens when src_handle equals
dst_handle.  Without DRM_EXEC_IGNORE_DUPLICATES, drm_exec_lock_obj()
propagates -EALREADY and breaks copying between per-VM always-valid BOs.
Note that if intra-BO copies are allowed after adding
DRM_EXEC_IGNORE_DUPLICATES, overlapping byte ranges should also be
rejected since SDMA performs forward linear copies without memmove
semantics.

> +	src_mem.bo =3D &src_bo->tbo;
> +	src_mem.mem =3D src_bo->tbo.resource;
> +	src_mem.offset =3D args->src_offset;
> +	dst_mem.bo =3D &dst_bo->tbo;
> +	dst_mem.mem =3D dst_bo->tbo.resource;
> +	dst_mem.offset =3D args->dst_offset;

[Severity: Critical]
Is tbo.resource guaranteed to be non-NULL and resident in TTM_PL_VRAM or
TTM_PL_TT here?

Evicted AMDGPU_GEM_CREATE_DISCARDABLE BOs and invalidated dma-buf imports
pass through ttm_bo_pipeline_gutting(), which leaves bo->tbo.resource as
NULL; amdgpu_ttm_copy_mem_to_mem() still enters its loop and
amdgpu_ttm_map_buffer() immediately dereferences mem->mem_type, causing a
NULL pointer dereference.

For a BO in TTM_PL_SYSTEM (such as an AMDGPU_GEM_DOMAIN_CPU allocation) or
special domains like GDS, GWS, OA, or doorbell, amdgpu_ttm_domain_start()
returns 0, so SDMA in VMID 0 reads or writes raw GPU MC address 0 + offset
(or physical VRAM from offset 0 via amdgpu_gart_map_vram_range() when
src_bo is TMZ-encrypted).  Preemptible imported dma-buf BOs in
AMDGPU_PL_PREEMPT also hit WARN_ON(mem->mem_type =3D=3D AMDGPU_PL_PREEMPT) =
in
amdgpu_ttm_map_buffer().  Both BOs should be restricted to supported
domains and validated into VRAM or GTT before copying.

[Severity: Critical]
Can this perform GPU DMA use-after-free or overwrite read-only file
mappings when src_bo or dst_bo is a userptr BO?

Unlike amdgpu_gem_mmap_ioctl() and amdgpu_gem_prime_export(), this ioctl
does not reject userptr BOs, nor does it validate HMM pages under
adev->notifier_lock or attach the copy fence to bo->parent->tbo.base.resv.
When userspace unmaps the backing VMA, amdgpu_hmm_invalidate_gfx() waits
only on bo->parent->tbo.base.resv and leaves the BO in TTM_PL_TT with
stale bo->tbo.ttm->dma_address[] entries, so amdgpu_ttm_map_buffer() maps
freed or reallocated host pages into GART for SDMA DMA.

In addition, dst_bo is never checked with amdgpu_ttm_tt_is_readonly(), so
SDMA maps it writable and can overwrite PROT_READ|MAP_SHARED file pages
wrapped with AMDGPU_GEM_USERPTR_READONLY.

> +	e =3D atomic_inc_return(&adev->mman.next_move_entity) %
> +			      adev->mman.num_move_entities;

[Severity: Critical]
Can this divide by zero or race with PCI hot-unplug teardown of
adev->mman.move_entities[]?

On APP APUs (adev->gmc.is_app_apu) or whenever buffer functions are
disabled, amdgpu_ttm_enable_buffer_funcs() leaves
adev->mman.num_move_entities at 0, so the modulo hits a divide-by-zero
oops before amdgpu_ttm_copy_mem_to_mem() checks buffer_funcs_enabled.

Because drm_ioctl() only checks drm_dev_is_unplugged() without holding the
SRCU read lock, a concurrent hot-unplug can also tear down move_entities[]
while this ioctl is running:

CPU0                              CPU1
amdgpu_gem_copy_buffer_ioctl()
  ...
                                  amdgpu_pci_remove()
                                    drm_dev_unplug()
                                    ...
                                    amdgpu_ttm_disable_buffer_funcs()
                                      amdgpu_ttm_buffer_entity_fini(...)
  amdgpu_ttm_copy_mem_to_mem(...)
    <-- use-after-free
                                      adev->mman.num_move_entities =3D 0;

Guarding the hardware access with drm_dev_enter()/drm_dev_exit() and
checking adev->mman.buffer_funcs_enabled and num_move_entities > 0 before
the modulo would prevent both.

> +	r =3D amdgpu_ttm_copy_mem_to_mem(adev, &adev->mman.move_entities[e],
> +				       &src_mem, &dst_mem,
> +				       args->copy_size,
> +				       amdgpu_bo_encrypted(src_bo),
> +				       dst_bo->tbo.base.resv, &fence);

[Severity: Critical]
Why is only dst_bo->tbo.base.resv passed to amdgpu_ttm_copy_mem_to_mem(),
ignoring fences on src_bo->tbo.base.resv?

amdgpu_ttm_prepare_job() adds scheduler dependencies only from that single
resv.  Newly created VRAM BOs are cleared asynchronously on
adev->mman.clear_entities with a DMA_RESV_USAGE_KERNEL fence on
src_bo->tbo.base.resv, so copying from a fresh VRAM BO on move_entities[]
without syncing to src_bo's reservation can read uncleared VRAM from
previous processes (as well as race with pending writes or TTM moves on
src_bo).

[Severity: Medium]
Should this verify that src_bo and dst_bo have matching
AMDGPU_GEM_CREATE_ENCRYPTED flags?

amdgpu_ttm_copy_mem_to_mem() applies the single tmz boolean to both GART
window mappings and AMDGPU_COPY_FLAGS_TMZ.  Passing only
amdgpu_bo_encrypted(src_bo) lets an unencrypted src_bo write unencrypted
data into an encrypted dst_bo without AMDGPU_PTE_TMZ (or vice versa),
corrupting the buffer or violating TMZ isolation.

[Severity: Critical]
Does passing tmz =3D true for a GART-bound TTM_PL_TT BO cause an
out-of-bounds read past bo->ttm->dma_address[] in amdgpu_ttm_map_buffer()?

When a cached GTT BO is bound into GART (for example via a CS user-fence
or userq wptr BO), amdgpu_res_first() sets cur->start to
(node->start << PAGE_SHIFT) + offset, which includes the GART aperture
page offset node->start.  With tmz =3D true, amdgpu_ttm_map_buffer() skips
the direct-access path and indexes bo->ttm->dma_address[] with
mm_cur->start >> PAGE_SHIFT:

drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c:amdgpu_ttm_map_buffer() {
    ...
	if (mem->mem_type =3D=3D TTM_PL_TT) {
		dma_addr_t *dma_addr;

		dma_addr =3D &bo->ttm->dma_address[mm_cur->start >> PAGE_SHIFT];
		amdgpu_gart_map(adev, 0, num_pages, dma_addr, flags, cpu_addr);
    ...
}

Because node->start is not subtracted, amdgpu_gart_map() reads past the
end of bo->ttm->dma_address[] and programs arbitrary kernel heap values as
physical DMA addresses into the VMID 0 GART window PTEs.

[Severity: Critical]
Can an unaligned src_offset or dst_offset with tmz =3D true read or write
out of bounds in physical VRAM on kernels where PAGE_SIZE > 4 KiB?

On 16 KiB or 64 KiB page kernels, amdgpu_ttm_map_buffer() adds
offset =3D mm_cur->start & ~PAGE_MASK to the GART window GPU address *addr,
but the VRAM branch passes unmasked mm_cur->start to
amdgpu_gart_map_vram_range():

drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c:amdgpu_ttm_map_buffer() {
    ...
	} else {
		u64 pa =3D mm_cur->start + adev->vm_manager.vram_base_offset;

		amdgpu_gart_map_vram_range(adev, pa, 0, num_pages, flags, cpu_addr);
	}
    ...
}

Since amdgpu_gmc_set_pte_pde() only masks the low 12 bits, bits
[PAGE_SHIFT-1:12] of offset are applied twice, shifting the SDMA access up
to PAGE_SIZE - 4096 bytes past the end of the VRAM BO into adjacent
physical VRAM.

> +	if (r) {
> +		goto err_unlock;
> +	} else if (!fence) {
> +		r =3D -ENXIO;
> +		goto err_unlock;
> +	}

[Severity: High]
Does jumping directly to err_unlock on r !=3D 0 leak fence and unlock both
BOs while partial SDMA jobs are still running?

If amdgpu_ttm_copy_mem_to_mem() fails on a later chunk of a multi-chunk
copy, it still returns the live fence from already-submitted chunks in *f.
Skipping dma_fence_wait() (or attaching fence to both dma_resv objects)
and dma_fence_put(fence) leaks the fence and lets either BO be evicted or
freed while SDMA is still accessing it, causing a GPU DMA use-after-free.
See amdgpu_move_blit(), which waits on and puts fence on error.

> +	dma_resv_add_fence(src_bo->tbo.base.resv, fence, DMA_RESV_USAGE_BOOKKEE=
P);
> +	dma_resv_add_fence(dst_bo->tbo.base.resv, fence, DMA_RESV_USAGE_BOOKKEE=
P);

[Severity: High]
Should the copy fence use DMA_RESV_USAGE_READ on src_bo and
DMA_RESV_USAGE_WRITE on dst_bo instead of DMA_RESV_USAGE_BOOKKEEP?

Both amdgpu_gem_wait_idle_ioctl() and amdgpu_sync_resv() only wait on
fences up to DMA_RESV_USAGE_READ, so BOOKKEEP fences are ignored.  As a
result, DRM_IOCTL_AMDGPU_GEM_WAIT_IDLE can report the buffers idle and
implicit-sync GPU work or display scanout can race with an in-flight SDMA
copy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208150920.4044=
3-1-tvrtko.ursulin@igalia.com?part=3D7
