Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D25B606A332
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 05:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TU95x/Bv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D9B110E7EB;
	Thu, 17 Dec 2026 05:53:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1BAAD10E7EB;
 Thu, 17 Dec 2026 05:53:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BE70740D3C;
 Thu, 17 Dec 2026 05:53:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84B701F01565;
 Thu, 17 Dec 2026 05:53:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797486791;
 bh=iP8YwIDXvkY/tG4y4Q0+gresq8OnPquCiP3ZLtHQQWM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=TU95x/BvlE5T5K12zzZ5Z3pVsvC32Uj8KBXAXR+TX1qvuK9DcF4QxtPJiaegxQ9Q9
 OawjMnwfCvXgNOZI2eUYbs5CvzqfjCnWGKFWqDii3H61AY0LSGofwjU+uCeajzG8zi
 5MqOoT3zMBsOBeEBdqXnRhvFhPNlXL/dv+g+4ISZW6xnOpiUPxgbj4AkGhZUfFqrs/
 UGZx3JH6Kn45who+7HWyk7RjV3m7waS3ZjT6OS87+RVtD4F5+fCp6POf8pM7mV3ZRV
 JwkYdP0MWNQwLTD9r5vHFtaCabtg+3tpw8Fh6P9s/koaIKDF4VlCF2jAMz0ARkzQHX
 MrLD9bCXRB5cQ==
Message-ID: <sashiko-outbox-274566@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu/userq: revalidate userptr BOs from
 individual VM list on restore
To: "Li Sheng" <wirsbf@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <179748558063.92748.11984445384620247673@gmail.com>
References: <179748558063.92748.11984445384620247673@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:53:11 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Critical] drm/amdgpu/userq: missing notifier_lock and HMM check
  allows GPU DMA UAF
- [High] drm/amdgpu/userq: get_user_pages error stalls queues and
  livelocks ev_fence
- [High] drm/amdgpu/userq: infinite retry_lock loop for closed userptr
  wptr_obj
- [High] drm/amdgpu/userq: unlocked amdgpu_vm_bo_find() walk of
  bo->vm_bo on restore
- [High] drm/amdgpu: userq restore races KFD amdgpu_hmm_unregister() on
  userptr BOs
- [Medium] drm/amdgpu/userq: positional xa keys cause extra retry pass
  and duplicates
- [Medium] drm/amdgpu/userq: unchecked xa_store() leaks amdgpu_hmm_range
  and BO ref
- [Medium] drm/amdgpu/userq: unconditional re-fault and remap of all
  userptr BOs
--

commit c8cc6cb697a22e461f5451d348ca33a7eb42795a
Author: Li Sheng <wirsbf@gmail.com>

drm/amdgpu/userq: revalidate userptr BOs from individual VM list on restore

This commit clears stale PTEs on userptr BOs in amdgpu_userq_bo_validate(),
updates userptr PTEs after re-binding pages, and walks locked objects in
exec for userptr revalidation and page-table fence waits in
amdgpu_userq_vm_validate_and_restore_queue().

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_userq.c
> index 902be400d2b7e..721e66d9f03eb 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c

[ ... ]

> @@ -1139,6 +1149,13 @@ amdgpu_userq_vm_validate_and_restore_queue(struct =
amdgpu_userq_mgr *uq_mgr)
>  	if (invalidated) {
>  		xa_for_each(&xa, tmp_key, range) {
>  			bo =3D range->bo;
> +			bo_va =3D amdgpu_vm_bo_find(vm, bo);
> +			if (!bo_va) {
> +				xa_erase(&xa, tmp_key);
> +				amdgpu_hmm_range_free(range);
> +				continue;
> +			}
> +
>  			amdgpu_bo_placement_from_domain(bo, AMDGPU_GEM_DOMAIN_CPU);
>  			ret =3D ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
>  			if (ret)

[Severity: High]
Is it safe to call amdgpu_vm_bo_find() here without holding
bo->tbo.base.resv?

Between drm_exec_fini() and retry_lock, another thread can close the BO in
this VM, so pass 2 no longer locks bo->tbo.base.resv in exec.  Because
amdgpu_gem_object_open() allows the same process to open a userptr BO in a
second VM, that VM can concurrently unlink and free entries on bo->vm_bo:

CPU0 (resume_work)                  CPU1 (same process)
drm_exec_fini(&exec)
                                    amdgpu_gem_object_close() [vm1]
                                      amdgpu_vm_bo_del()
                                    amdgpu_gem_object_close() [vm2]
retry_lock:
  drm_exec_until_all_locked(&exec)
  /* bo not in vm1 -> unlocked */
                                      amdgpu_vm_bo_del()
                                        unlink & kfree(bo_va2)
  amdgpu_vm_bo_find(vm1, bo)
    walk bo->vm_bo                  <-- data race / use-after-free

If bo is still in vm yet missed by amdgpu_vm_lock_individual(), the
following ttm_bo_validate() and amdgpu_vm_bo_update() also run without
bo->tbo.base.resv held.  Preparing each range->bo in xa via
drm_exec_prepare_obj() inside drm_exec_until_all_locked() when invalidated
is true would avoid both issues.

> @@ -1150,6 +1167,10 @@ amdgpu_userq_vm_validate_and_restore_queue(struct =
amdgpu_userq_mgr *uq_mgr)
>  			ret =3D ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
>  			if (ret)
>  				goto unlock_all;
> +
> +			ret =3D amdgpu_vm_bo_update(adev, bo_va, false);
> +			if (ret)
> +				goto unlock_all;
>  		}
>  		invalidated =3D false;
>  	}

[Severity: Critical]
Can userqueues resume with live GPU PTEs pointing to freed host pages?

This path installs HMM PFNs, DMA-maps them, updates GPU PTEs, rearms the
eviction fence, and resumes userqueues without ever taking
adev->notifier_lock or checking amdgpu_hmm_range_valid(range).  Because no
unsignaled eviction fence is attached until amdgpu_evf_mgr_rearm(), a
concurrent munmap() or madvise(MADV_DONTNEED) can free and reuse the pages
while locks are dropped:

CPU0 (resume_work)                  CPU1 (munmap / madvise)
drm_exec_fini(&exec)
amdgpu_ttm_tt_get_user_pages()
                                    amdgpu_hmm_invalidate_gfx()
                                      lock(&adev->notifier_lock)
                                      mmu_interval_set_seq()
                                      amdgpu_vm_bo_invalidate()
                                      dma_resv_wait_timeout() /* done */
                                      unlock(&adev->notifier_lock)
                                    free / reuse physical pages
retry_lock:
  amdgpu_userq_bo_validate()
    amdgpu_vm_bo_update(..., true)  /* moves bo_va back to idle */
  amdgpu_ttm_tt_set_user_pages()    /* stale PFNs */
  ttm_bo_validate(GTT)              <-- DMA-maps freed pages
  amdgpu_vm_bo_update(..., false)   <-- writes live GPU PTEs
  amdgpu_evf_mgr_rearm()
  amdgpu_userq_restore_all()

An unprivileged local user can use this to trigger GPU DMA to freed or
reallocated host memory.  Similarly, an invalidation between
amdgpu_vm_bo_update(adev, bo_va, false) and amdgpu_vm_handle_moved(adev,
vm, NULL) takes the clear =3D true branch (since ticket is NULL and usermm =
is
non-NULL), silently clearing PTEs before queues restart.

Pre-allocating the eviction fence before acquiring adev->notifier_lock, then
verifying amdgpu_hmm_range_valid() and attaching the fence under
adev->notifier_lock (as amdgpu_cs_submit() does), would close this window.

> @@ -1170,11 +1191,8 @@ amdgpu_userq_vm_validate_and_restore_queue(struct =
amdgpu_userq_mgr *uq_mgr)
> =20
>  	key =3D 0;
>  	/* Validate User Ptr BOs */
> -	list_for_each_entry(bo_va, &vm->always_valid.idle, base.vm_status) {
> -		bo =3D bo_va->base.bo;
> -		if (!bo)
> -			continue;
> -
> +	drm_exec_for_each_locked_object(&exec, obj) {
> +		bo =3D gem_to_amdgpu_bo(obj);
>  		if (!amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
>  			continue;

[Severity: High]
Can walking every locked object in exec without checking
amdgpu_vm_bo_find() trigger an infinite retry_lock loop?

mes_userq_create_wptr_mapping() does not reject userptr BOs as
queue->wptr_obj.obj and holds a BO reference on it.  If userspace closes
that BO's GEM handle via DRM_IOCTL_GEM_CLOSE, amdgpu_gem_object_close()
removes its bo_va from the VM while queue->wptr_obj.obj keeps the BO alive
and locked into exec on every pass.

On pass 2, the new !bo_va check in if (invalidated) erases the BO from xa,
and this loop immediately re-adds it with new_addition =3D true and jumps b=
ack
to retry_lock forever.  That wedges uq_mgr->resume_work and deadlocks any
waiter on it, including process teardown and suspend.  Skipping objects
where amdgpu_vm_bo_find(vm, bo) is NULL (or rejecting userptr BOs as WPTR
BOs) would prevent the loop.

[Severity: Medium]
Does keying xa by sequential loop position cause a redundant third restore
pass and duplicate xa entries?

When a VM has two or more userptr BOs and at least one was invalidated,
pass 1 locks idle BOs before needs_update BOs.  Inside
amdgpu_userq_bo_validate(), amdgpu_vm_bo_update(adev, bo_va, true) calls
amdgpu_vm_bo_idle() (list_move()), moving the invalidated BO to the head of
vm->individual.idle and changing pass 2's exec lock order so the
range->bo !=3D bo check mismatches and forces a third full restore pass.

Also, when the !bo_va check erases a lower key from xa, surviving later
userptr BOs shift down to lower keys without erasing their old trailing
keys, leaving duplicate entries in xa that are faulted and updated twice.
Keying xa by the BO pointer address avoids both issues.

[Severity: Medium]
Does this loop change expose an unchecked xa_store() that leaks range and
its BO reference on -ENOMEM?

amdgpu_hmm_range_alloc(bo) allocates range and takes an amdgpu_bo_ref(bo).
If xa_store(&xa, key, range, GFP_KERNEL) returns XA_ERROR(-ENOMEM), range
is never inserted into xa so free_ranges never frees it or drops the BO
reference, and new_addition =3D true still loops back to retry_lock and
repeats the leak.

[Severity: Medium]
Will this unconditionally re-fault, DMA-remap, and rewrite PTEs for every
userptr BO on every restore?

amdgpu_eviction_fence_suspend_worker() schedules a restore on any VM
eviction, including unrelated VRAM evictions of non-userptr BOs.  Because
this loop queues every userptr BO without checking whether it was
invalidated or whether its backing pages changed (unlike
amdgpu_cs_parser_bos()), every restore drops locks, faults all userptr
pages, bounces each BO through CPU and GTT, and rewrites all GPU PTEs.

> @@ -1204,6 +1222,8 @@ amdgpu_userq_vm_validate_and_restore_queue(struct a=
mdgpu_userq_mgr *uq_mgr)
>  			if (!range)
>  				continue;
>  			bo =3D range->bo;
> +			kvfree(range->hmm_range.hmm_pfns);
> +			range->hmm_range.hmm_pfns =3D NULL;
>  			ret =3D amdgpu_ttm_tt_get_user_pages(bo, range);
>  			if (ret)
>  				goto free_ranges;

[Severity: High]
Can an -EFAULT or -EAGAIN from amdgpu_ttm_tt_get_user_pages() permanently
stall userqueues and livelock amdgpu_userq_ensure_ev_fence()?

Walking all locked objects now visits every open userptr BO in the VM,
including one whose CPU VMA was munmap()ed (-EFAULT) or hit by a concurrent
MMU invalidation (-EAGAIN).  Jumping to free_ranges aborts restore without
rearming ev_fence, and amdgpu_userq_restore_worker() exits without
rescheduling resume_work.

Because amdgpu_userq_ensure_ev_fence() retries
schedule_delayed_work(&uq_mgr->resume_work, 0) in an unbounded loop without
checking signal_pending() while ev_fence stays signaled, a subsequent
AMDGPU_USERQ_OP_CREATE ioctl enters an unkillable livelock and floods the
kernel log.  Treating -EFAULT as non-fatal (leaving that BO's PTEs cleared,
as KFD's update_invalid_user_pages() does) and retrying -EAGAIN would avoid
stalling the VM.

[Severity: High]
Can amdgpu_ttm_tt_get_user_pages() race with amdgpu_hmm_unregister() on a
KFD userptr BO after drm_exec_fini()?

A process can share one VM between KFD (AMDKFD_IOC_ACQUIRE_VM) and DRM
userqueues.  KFD userptr BOs live on vm->individual.idle and are now
collected because the loop does not skip bo->kfd_bo; unlike GEM userptr
BOs, KFD unregisters the HMM notifier during
amdgpu_amdkfd_gpuvm_free_memory_of_gpu() under reservation locks while
range->bo still holds a BO reference:

CPU0 (resume_work)                  CPU1 (AMDKFD_IOC_FREE_MEMORY_OF_GPU)
drm_exec_fini(&exec)
                                    amdgpu_amdkfd_gpuvm_free_memory_of_gpu()
                                      reserve_bo_and_cond_vms()
amdgpu_ttm_tt_get_user_pages()
  mm =3D bo->notifier.mm
                                      amdgpu_hmm_unregister(mem->bo)
                                        mmu_interval_notifier_remove()
                                        bo->notifier.mm =3D NULL
  amdgpu_hmm_range_get_pages()
    mmu_interval_read_begin()       <-- NULL pointer dereference on ->mm

This can cause a NULL pointer dereference in mmu_interval_read_begin() or
an mm_struct use-after-free before mmget_not_zero().  Skipping BOs with
bo->kfd_bo !=3D NULL in the userptr loop would prevent userq restore from
touching KFD-managed userptr BOs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179748558063.92748.=
11984445384620247673@gmail.com?part=3D1
