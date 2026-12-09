Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E44606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 16:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONc6PFmB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1935A10E66C;
	Wed,  9 Dec 2026 16:54:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F03910E66C
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 16:54:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 28C7245357;
 Wed,  9 Dec 2026 16:54:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF0F41F00A22;
 Wed,  9 Dec 2026 16:54:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796835291;
 bh=kmyKXIVi+fEk9Xq2NdBP20I600UB2EnQSTm4dPV9hGE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ONc6PFmBT8BEN3KxalXQGIXjKj0ym/mpzi+7akntOzfKFEfMA+/gLUoVeiHdBz0DF
 Dojy1eZxLCEHylZaSp6rjwvLarFP8naIa7tjme7u20kdSExbH1dE/CDwgsvyutwCrQ
 qbPZCE6hfbuL/285WmrAtEvvPCiYGMqAFMzZxjSqhTUO+lmP38VdnG6EAZIefFk/AK
 TZporPZRWZkPIlhtV1z1GJUJIBkqHBxd1Rggr+CFEaNrde2leatBxa99xzbx4xKkYp
 34xEV9TXcgVI/kbsdF5T7UH6m8C4OZE1emxK8g4NFvDBUmTve6bFwF0IdJD0UlLgJw
 H+iUY3Cz53/XQ==
Message-ID: <sashiko-outbox-259201@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdkfd: Add eviction fence on TTM move to prevent
 cross-process VRAM aliasing
To: "Gang Ba" <gang.ba@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209163220.12819-1-gang.ba@amd.com>
References: <20261209163220.12819-1-gang.ba@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 16:54:50 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Critical] drm/amdkfd: dma_resv slot exhaustion panics in
  ttm_bo_move_accel_cleanup()
- [Critical] drm/amdkfd: silent trylock/ENOMEM skip bypasses eviction
  fencing
- [Critical] drm/amdkfd: move_notify() evict hook misses multihop, GTT,
  and non-evict moves
- [Critical] drm/amdkfd: amdgpu_amdkfd_bo_fence_on_evict() only fences
  first KFD VM
- [Critical] drm/amdkfd: UAF of process_info in
  amdgpu_amdkfd_bo_fence_on_evict()
- [High] drm/amdkfd: amdgpu_amdkfd_bo_fence_on_evict() steals TTM move
  fence slot
- [Medium] drm/amdkfd: lazy eviction fence causes repeated self-eviction
  stalls
--

commit a845f9e3d2fe0553ad730c1fb14aa62877f9a2d2
Author: Gang Ba <gang.ba@amd.com>

drm/amdkfd: Add eviction fence on TTM move to prevent cross-process VRAM al=
iasing

This commit adds amdgpu_amdkfd_bo_fence_on_evict() and calls it from
amdgpu_bo_move_notify() when evict is true, attaching a KFD process's
eviction fence to the evicted buffer's reservation object so TTM waits
for KFD queues to be evicted before reusing the physical frames.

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
Does breaking out of this loop on the first KFD VM leave other KFD
processes mapping the same buffer unfenced?

When a GEM/VMM buffer is shared between two KFD processes on the same GPU
via PRIME export and import, amdgpu_gem_prime_import() returns the same
amdgpu_bo without setting import_attach, so amdgpu_gem_object_open()
prepends both VMs to bo->vm_bo without attaching either eviction fence.

Breaking after the first entry attaches only one process's eviction fence,
allowing the other process's KFD queues to keep accessing the VRAM frames
after TTM reallocates them.  Iterating over every distinct KFD VM on
bo->vm_bo and checking amdgpu_vm_is_bo_always_valid(base->vm, bo) per VM
would cover all sharing processes.

[Severity: Critical]
Can process_info be freed while amdgpu_amdkfd_bo_fence_on_evict() is using
it?

TTM eviction holds only bo->tbo.base.resv, with no reference or lock
pinning struct amdkfd_process_info.  If a DRM fd already has a
non-always-valid GEM BO on bo->vm_bo and AMDKFD_IOC_ACQUIRE_VM fails in
kfd_process_device_init_vm() (for example on -ERESTARTSYS in
kfd_process_device_reserve_ib_mem()), amdgpu_amdkfd_gpuvm_destroy_cb()
tears down process_info while the BO remains open and evictable:

CPU0                              CPU1
kfd_process_device_init_vm()
  amdgpu_amdkfd_gpuvm_destroy_cb()
    mutex_lock(&process_info->lock)
    process_info->n_vms--
    mutex_unlock(&process_info->lock)
                                  amdgpu_bo_move_notify()
                                    amdgpu_amdkfd_bo_fence_on_evict()
                                      process_info =3D base->vm->process_in=
fo
                                      mutex_trylock(&process_info->lock)
    vm->process_info =3D NULL
    dma_fence_put(...)
    mutex_destroy(&process_info->lock)
    kfree(process_info)
                                      ef =3D process_info->eviction_fence
                                        <-- use-after-free
                                      mutex_unlock(&process_info->lock)

init_kfd_vm() has a similar window if vm_validate_pt_pd_bos() or
dma_resv_reserve_fences() fails after cmpxchg(&vm->process_info, ...),
freeing process_info while concurrent evictions can still read it.

> +	if (!mutex_trylock(&process_info->lock))
> +		return;

[Severity: Critical]
What happens when mutex_trylock(&process_info->lock) fails or
dma_resv_reserve_fences() returns -ENOMEM?

Because amdgpu_amdkfd_bo_fence_on_evict() returns void from
amdgpu_bo_move_notify(), TTM proceeds with the eviction unfenced.  Since
VMM BOs do not carry the eviction fence beforehand,
amdgpu_ttm_bo_eviction_valuable() does not skip them when the owning
process triggers eviction while holding process_info->lock (such as in
amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu()), guaranteeing a trylock failure.

The same silent skip occurs if another process evicts a VMM BO while
amdgpu_amdkfd_gpuvm_restore_process_bos() holds process_info->lock across
amdgpu_vm_handle_moved() and amdgpu_sync_wait(), letting KFD queues resume
with stale PTEs pointing to reassigned VRAM.

> +	ef =3D process_info->eviction_fence;
> +	if (ef && !dma_fence_is_signaled(&ef->base) &&
> +	    !dma_resv_reserve_fences(bo->tbo.base.resv, 1))
> +		dma_resv_add_fence(bo->tbo.base.resv, &ef->base,
> +				   DMA_RESV_USAGE_BOOKKEEP);
> +
> +	mutex_unlock(&process_info->lock);
> +}

[Severity: Critical]
Does reserving only 1 fence slot here consume the slot TTM pre-reserved for
its move fence?

ttm_bo_handle_move_mem() calls dma_resv_reserve_fences(bo->base.resv, 1)
before bdev->funcs->move() so ttm_bo_move_accel_cleanup() can add the SDMA
move fence without reserving again.  Because dma_resv_reserve_fences() is
not additive, if bo->base.resv already holds max_fences - 1 unsignaled
fences from distinct contexts, calling it with 1 does not grow the table.

Adding ef fills that last slot, and ttm_bo_move_accel_cleanup() then hits
BUG_ON(fobj->num_fences >=3D fobj->max_fences) in dma_resv_add_fence().
Reserving at least 2 slots (or N + 1 when fencing N processes) would leave
TTM's move fence slot intact.

[Severity: High]
Can pipelined eviction fences hit this same BUG_ON() during
visible-to-invisible VRAM eviction on 8-SDMA GPUs?

ttm_bo_alloc_resource() reserves TTM_NUM_MOVE_FENCES (8) slots, and
ttm_bo_add_pipelined_eviction_fences() adds up to 7 unsignaled fences from
vram_man->eviction_fences[0..6], leaving exactly 1 free slot upon entering
ttm_bo_handle_move_mem().  Consuming that slot with ef causes
amdgpu_move_blit() (round-robining to move_entities[7]) to panic in
dma_resv_add_fence() via ttm_bo_move_accel_cleanup() unless 2 slots are
reserved.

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
Does gating this call on if (evict) inside amdgpu_bo_move_notify() miss
multihop evictions and other moves that release the old backing store?

When GTT is full and TTM evicts a VRAM BO to system memory,
amdgpu_bo_move() returns -EMULTIHOP before calling amdgpu_bo_move_notify().
ttm_bo_evict() then invokes ttm_bo_bounce_temp_buffer() ->
ttm_bo_handle_move_mem() for the VRAM-to-GTT hop with evict set to false,
skipping amdgpu_amdkfd_bo_fence_on_evict() and freeing the VRAM frames
while KFD queues still access them.

For GTT-to-SYSTEM and TT-to-TT moves in amdgpu_bo_move(), ttm_bo_wait_ctx()
and amdgpu_ttm_backend_unbind() run before amdgpu_bo_move_notify(), and
ttm_resource_free() then releases the resource without waiting on the newly
attached fence.

Non-evict VRAM moves such as CPU page faults in
amdgpu_bo_fault_reserve_notify() pass evict as false and release the old
VRAM frames unfenced.

Discardable BOs (AMDGPU_GEM_CREATE_DISCARDABLE) take
ttm_bo_pipeline_gutting() in ttm_bo_evict() and bypass
amdgpu_bo_move_notify() altogether.

On the CPU memcpy fallback path, ttm_bo_move_memcpy() copies VRAM before
ttm_bo_move_sync_cleanup() waits on bo->base.resv fences, racing with
active KFD GPU writes.

[Severity: Medium]
Will attaching the eviction fence lazily here cause repeated self-eviction
stalls under VRAM pressure?

amdgpu_ttm_bo_eviction_valuable() avoids evicting a process's own BOs by
checking bo->base.resv for an amdgpu_amdkfd_fence matching current->mm.
Because VMM BOs do not carry the fence beforehand, TTM selects the
allocating process's own VMM BO, amdgpu_amdkfd_bo_fence_on_evict() attaches
that process's fence, and the SDMA move job triggers evict_process_worker(),
halting all of its compute queues for PROCESS_RESTORE_TIME_MS (100 ms).

Because amdgpu_amdkfd_gpuvm_restore_process_bos() only attaches the
replacement fence to process_info->kfd_bo_list and peer_vm->root.bo,
subsequent allocations under VRAM pressure repeatedly re-trigger this stall.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209163220.1281=
9-1-gang.ba@amd.com?part=3D1
