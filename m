Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58837606A336
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 14:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRj5zvcY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF39010EBF9;
	Mon, 14 Dec 2026 14:31:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED1B410EBF9
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 14:31:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A490840E24;
 Mon, 14 Dec 2026 14:31:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5A1C1F00936;
 Mon, 14 Dec 2026 14:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797258682;
 bh=bZGBENRPga/z8tG4QZt5iOY7SXddEoKmBXrfqTR11zg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=IRj5zvcYsfHuzEjyNo8wHuruUCo83IZ3cWJKrs1reaJ+L2V8iC91kQ2PR6YGmzbnz
 jOyHy1KTuHOkelHDQz4z7xc+AlMoSxBer153uH5Sty/oJuq6tF/tUY3QNJ1iXDGD40
 YhYzeg3/WQxYXPIsMtqqee4pUzrYn7YbFmw0uE/OPtviYeLC/ZgjJltLbOhstTeyHS
 DvDfXYShQb8r/JIXvYtRzpa5XzvGZAQCBfVCacRFyd6hmW7zgGm0ayS9T1bLgBjkGu
 IfexdgVBJzmSir/okXnCDZgYjZ6bqMdj7sqv7VGXk1WqsKg2WDbJsExsQaxpp0bWQQ
 21oF/kN0xjVAg==
Message-ID: <sashiko-outbox-268696@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/amdkfd: Add eviction fence on TTM move to
 prevent cross-process VRAM aliasing
To: "Gang Ba" <gang.ba@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214141339.43426-1-gang.ba@amd.com>
References: <20261214141339.43426-1-gang.ba@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 14:31:20 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [Critical] drm/amdkfd: UAF of process_info in
  amdgpu_amdkfd_bo_fence_on_evict()
- [Critical] drm/amdkfd: silent trylock/ENOMEM bailout bypasses eviction
  fencing
- [Critical] drm/amdkfd: amdgpu_amdkfd_bo_fence_on_evict() only fences
  first KFD VM
- [Critical] drm/amdkfd: evict-only move_notify() hook misses multihop
  and non-evict moves
- [High] drm/amdkfd: amdgpu_amdkfd_bo_fence_on_evict() steals TTM move
  fence slot
- [High] drm/amdkfd: ttm_bo_pipeline_gutting() bypasses eviction fence
  attachment
- [High] drm/amdkfd: TT-to-SYSTEM eviction unbinds and frees before
  waiting on fence
- [Medium] drm/amdkfd: eviction fence attached to unmapped GEM BOs
  causes queue stalls
- [Medium] drm/amdkfd: lazy eviction fence causes repeated 100 ms
  self-eviction stalls
- [Low] drm/amdkfd: redundant lock and fence churn on already-fenced KFD
  BO evictions
- [Low] drm/amdkfd: commit message misstates eviction fence page-table
  wait
--

commit 42a2de933076bb9e56e9a30bc4602e1983643790
Author: Shiyuan Li <acitewhite@gmail.com>

drm/amdkfd: Add eviction fence on TTM move to prevent cross-process VRAM al=
iasing

This commit adds amdgpu_amdkfd_bo_fence_on_evict() and calls it from
amdgpu_bo_move_notify() when a buffer is evicted, attaching the KFD
process's eviction fence to the buffer's reservation object.

> This ensures TTM waits for the process's queues to be evicted and page
> tables repainted before reusing the frames.

[Severity: Low]
Is this description of what the eviction fence synchronizes accurate?

Attaching process_info->eviction_fence only makes TTM wait for
evict_process_worker() to preempt the KFD queues via
kfd_process_evict_queues() and call signal_eviction_fence().  Once the
fence signals, TTM proceeds to reuse the physical frames, while GPU page
table updates happen asynchronously later in restore_process_worker()
before queues resume.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> index b5e9647911827..5c547c894d7b1 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> @@ -477,6 +477,46 @@ int amdgpu_amdkfd_bo_validate_and_fence(struct amdgp=
u_bo *bo,

[ ... ]

> +void amdgpu_amdkfd_bo_fence_on_evict(struct amdgpu_bo *bo)
> +{
> +	struct amdkfd_process_info *process_info =3D NULL;
> +	struct amdgpu_vm_bo_base *base;
> +	struct amdgpu_amdkfd_fence *ef;
> +
> +	for (base =3D bo->vm_bo; base; base =3D base->next) {
> +		if (base->vm && base->vm->process_info) {
> +			process_info =3D base->vm->process_info;
> +			break;
> +		}
> +	}
> +	if (!process_info)
> +		return;
> +
> +	if (amdgpu_vm_is_bo_always_valid(bo->vm_bo->vm, bo))
> +		return;

[Severity: Critical]
Does breaking out of this loop after the first KFD VM leave other KFD
processes sharing the buffer unfenced?

When a VMM/GEM buffer is shared across two KFD processes on the same GPU
via PRIME import, amdgpu_gem_prime_import() returns the same amdgpu_bo
with import_attach still NULL, so amdgpu_gem_object_open() skips open-time
fencing and links each VM onto bo->vm_bo.  Breaking on the first match
fences only one process, allowing the other process's active queues to
access physical VRAM frames after TTM reallocates them.

Separately, amdgpu_vm_is_bo_always_valid(bo->vm_bo->vm, bo) checks the
list head rather than the matched base->vm, and should be checked per
base->vm while iterating over all KFD VMs on bo->vm_bo.

[Severity: Medium]
Can this attach the eviction fence to GEM BOs that are not mapped into GPU
page tables?

amdgpu_gem_object_open() links every opened GEM BO onto bo->vm_bo before
any AMDGPU_VA_OP_MAP call, and amdgpu_vm_bo_unmap() leaves bo_va->base
linked until the handle is closed.  When a VMM caching allocator holds
unmapped hipMemCreate handles and TTM evicts one, attaching the eviction
fence preempts all KFD compute queues for the process and enforces a
100 ms PROCESS_RESTORE_TIME_MS stall even though no page tables reference
the buffer.

> +
> +	if (!mutex_trylock(&process_info->lock))
> +		return;

[Severity: Critical]
What pins process_info's lifetime while amdgpu_amdkfd_bo_fence_on_evict()
dereferences it and locks process_info->lock?

TTM eviction only holds bo->tbo.base.resv, while struct amdkfd_process_info
is neither refcounted nor RCU-freed.  If an unprivileged user attaches a
GEM BO to a DRM fd and then hits an error during AMDKFD_IOC_ACQUIRE_VM
(such as -ERESTARTSYS in init_kfd_vm() or an unwind in
kfd_process_device_init_vm()), teardown frees process_info and its
eviction_fence while the BO remains on bo->vm_bo:

CPU0                                CPU1
----                                ----
kfd_process_device_init_vm()
  ...
  amdgpu_amdkfd_gpuvm_destroy_cb()
    mutex_lock(&process_info->lock)
    process_info->n_vms--
    mutex_unlock(&process_info->lock)
                                    amdgpu_bo_move_notify()
                                      amdgpu_amdkfd_bo_fence_on_evict()
                                        process_info =3D base->vm->process_=
info
                                        mutex_trylock(&process_info->lock)
    vm->process_info =3D NULL
    dma_fence_put(&eviction_fence->base)
    mutex_destroy(&process_info->lock)
    kfree(process_info)
                                        ef =3D process_info->eviction_fence
                                          <-- use-after-free
                                        mutex_unlock(&process_info->lock)

This causes a use-after-free on process_info->lock and
process_info->eviction_fence, as well as an unlocked data race on
vm->process_info.

[Severity: Critical]
If mutex_trylock(&process_info->lock) fails or dma_resv_reserve_fences()
returns -ENOMEM, doesn't TTM eviction still proceed unfenced?

Because VMM BOs do not carry the eviction fence before eviction starts,
amdgpu_ttm_bo_eviction_valuable() cannot detect self-eviction via
amdkfd_fence_check_mm().  When a KFD process holds process_info->lock
across TTM validation (for example in
amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu()), self-evicting one of its own
VMM BOs deterministically fails mutex_trylock(), and concurrent eviction
during amdgpu_amdkfd_gpuvm_restore_process_bos() hits the same bailout.
TTM then hands the physical VRAM frames to another process while active
KFD queues still access them.

> +
> +	ef =3D process_info->eviction_fence;
> +	if (ef && !dma_fence_is_signaled(&ef->base) &&
> +	    !dma_resv_reserve_fences(bo->tbo.base.resv, 1))
> +		dma_resv_add_fence(bo->tbo.base.resv, &ef->base,
> +				   DMA_RESV_USAGE_BOOKKEEP);
> +
> +	mutex_unlock(&process_info->lock);

[Severity: High]
Does reserving only 1 fence slot here steal the slot that
ttm_bo_handle_move_mem() pre-reserved for ttm_bo_move_accel_cleanup()?

ttm_bo_handle_move_mem() calls dma_resv_reserve_fences(bo->base.resv, 1)
before bdev->funcs->move() because ttm_bo_move_accel_cleanup() adds the
SDMA move fence with dma_resv_add_fence() directly without reserving
again.  Since dma_resv_reserve_fences() is not cumulative, if bo->base.resv
enters with 1 free slot left (such as on an 8-SDMA GPU after
ttm_bo_add_pipelined_eviction_fences() adds 7 fences), adding ef consumes
that last slot and ttm_bo_move_accel_cleanup() panics on
BUG_ON(fobj->num_fences >=3D fobj->max_fences) in dma_resv_add_fence().
Reserving at least 2 slots (num_added + 1) would preserve TTM's move slot.

[Severity: Low]
Is it necessary to acquire process_info->lock and re-add the eviction
fence for standard KFD BOs (bo->kfd_bo !=3D NULL) that already carry it?

During bulk pipelined VRAM evictions, process_info->eviction_fence stays
unsignaled while evict_process_worker() is deferred, so every evicted KFD
BO takes the process-global mutex and scans/refcounts the shared fence
list in dma_resv_add_fence() redundantly.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_object.c
> index c1b5a40190775..e777ecaef84f3 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
> @@ -1357,6 +1357,14 @@ void amdgpu_bo_move_notify(struct ttm_buffer_objec=
t *bo,
>  	abo =3D ttm_to_amdgpu_bo(bo);
>  	amdgpu_vm_bo_move(abo, new_mem, evict);
> =20
> +	/*
> +	 * An eviction hands this buffer's frames to whoever comes next; a KFD
> +	 * process's queues read and write it through its own page tables, so
> +	 * make TTM wait for them.
> +	 */
> +	if (evict)
> +		amdgpu_amdkfd_bo_fence_on_evict(abo);

[Severity: Critical]
Does gating this on if (evict) inside amdgpu_bo_move_notify() miss
multihop VRAM-to-SYSTEM evictions and non-evict VRAM moves?

When VRAM is evicted to TTM_PL_SYSTEM, amdgpu_bo_move() returns -EMULTIHOP
before calling amdgpu_bo_move_notify(), and ttm_bo_bounce_temp_buffer()
then runs the VRAM-to-TT hop via ttm_bo_handle_move_mem() with evict
hardcoded to false.  Because the eviction fence is skipped on that hop,
the old VRAM frames are freed while KFD queues are still active.

Non-evict VRAM moves (such as CPU page-fault relocations in
amdgpu_bo_fault_reserve_notify()) and CPU memcpy fallbacks in
ttm_bo_move_memcpy() similarly release or copy VRAM without waiting for
KFD queues, and amdgpu_amdkfd_gpuvm_restore_process_bos() does not
revalidate or re-fence non-kfd_bo_list VMM BOs afterward.

[Severity: High]
Can unprivileged userspace bypass this hook completely using
AMDGPU_GEM_CREATE_DISCARDABLE?

AMDGPU_GEM_CREATE_DISCARDABLE is in AMDGPU_GEM_CREATE_SETTABLE_MASK, and
for discardable BOs amdgpu_evict_flags() sets placement->num_placement to
0.  ttm_bo_evict() then calls ttm_bo_wait_ctx() and
ttm_bo_pipeline_gutting() directly without ever invoking amdgpu_bo_move()
or amdgpu_bo_move_notify(), freeing the VRAM frames while KFD compute
queues still access them through live page tables.

[Severity: High]
On the TT-to-SYSTEM eviction path, doesn't amdgpu_bo_move_notify() attach
the eviction fence too late?

In amdgpu_bo_move(), the TTM_PL_TT/AMDGPU_PL_PREEMPT to TTM_PL_SYSTEM
branch runs ttm_bo_wait_ctx() and amdgpu_ttm_backend_unbind() before
calling amdgpu_bo_move_notify(), and then immediately calls
ttm_resource_free() without waiting on bo->base.resv.  When reached from
ttm_bo_evict(), signaling on the newly attached eviction fence is never
enabled, leaving active KFD queues executing against unbound GART
mappings and freed GTT resources.

[Severity: Medium]
Won't attaching the eviction fence lazily here cause repeated 100 ms
self-eviction stalls under VRAM pressure?

Because VMM/GEM BOs do not carry process_info->eviction_fence before
eviction begins, amdgpu_ttm_bo_eviction_valuable() cannot skip them via
amdkfd_fence_check_mm(f, current->mm) when the owning KFD process
allocates memory.  Attaching the process's own eviction fence in
amdgpu_bo_move_notify() then halts its compute queues for
PROCESS_RESTORE_TIME_MS (100 ms), and
amdgpu_amdkfd_gpuvm_restore_process_bos() only re-fences kfd_bo_list and
peer_vm->root.bo, leaving VMM BOs unfenced to repeat the cycle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214141339.4342=
6-1-gang.ba@amd.com?part=3D1
