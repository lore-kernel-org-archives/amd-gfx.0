Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D285606A33B
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 17:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PGVTGY0s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DAE1610F1A4;
	Mon,  7 Dec 2026 17:34:55 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA51410F1A4
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 17:34:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 99873403C2;
 Mon,  7 Dec 2026 17:34:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62FA51F0093B;
 Mon,  7 Dec 2026 17:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796664889;
 bh=YOgpko/W0Ey8xQXuVE8bk8Kdm+OS/jQ5aW0Cnl5W+oA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=PGVTGY0sk7DwuPEhyKkY7nBXqakQOG/QVztaT9exnHbhy0R0fY8VTkw0ALxSvt8I1
 ipgXKEZ+3WpipTKm0p9ONYdqj7lmQhSF/4Qugkxocf9uTrrOPfBMqEiP5wjNqNfC7r
 kavGeHM0iw/KUW74C09KhaI2WmIkNUwB8N5FRs6+uVf8OiYKXHA03USU3A7gE27CmV
 G+mGoKGgf6/907G2qNM/OEUNY6/JlbT2DNwBzGL6HeoSsTg2VY9LfRvkoHECckB7Kv
 7iKGrN06Q88tjrb97hxQEX9ElrISX5dFozDGy3WHx1psYVpScczMGl5xIdnqlYiXzG
 eooqcr1kHZhuQ==
Message-ID: <sashiko-outbox-254618@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: Fix stale page-table entries when VM is not
 ready
To: "Gang Ba" <gang.ba@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261207160813.26170-1-gang.ba@amd.com>
References: <20261207160813.26170-1-gang.ba@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:34:48 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Critical] drm/amdkfd: -EBUSY in unmap_bo_from_gpuvm() breaks SIGKILL
  teardown
- [Critical] drm/amdgpu: deadlock calling amdgpu_vm_clear_freed() on
  stopped VM entities
- [High] drm/amdkfd: unmap_bo_from_gpuvm() unmaps VM before
  amdgpu_vm_ready() check
- [High] drm/amdkfd: restore_process_bos() discards
  amdgpu_vm_clear_freed() fence
- [High] drm/amdgpu: userq restore skips waiting on vm->last_tlb_inv
  after clear_freed
- [High] drm/amdkfd: amdgpu_vm_clear_freed() runs after PTE writes in
  KFD restore
- [High] drm/amdgpu: amdgpu_vm_clear_freed() runs after BO updates in
  userq restore
- [High] drm/amdgpu: missing vm->last_tlb_inv wait before userq restore
- [High] drm/amdgpu: deadlock when userq restore clears freed PTEs on
  stopped VM
- [Low] drm/amdkfd: missing Fixes trailer for unmap_bo_from_gpuvm() fix
--

commit e907d858b40d22d359d189017b087fe24e4bbec0
Author: Gang Ba <gang.ba@amd.com>

> drm/amdgpu: Fix stale page-table entries when VM is not ready
>
> When amdgpu_vm_ready() returns false, unmap and free operations skip
> clearing page-table entries. This allows queues to access freed memory
> through stale PTEs if a process is killed while another process shares
> the VM and keeps compute queues running.
>
> Fix by:
> - Returning -EBUSY in unmap_bo_from_gpuvm() when VM not ready instead
>   of silently succeeding without clearing PTEs
> - Adding amdgpu_vm_clear_freed() before amdgpu_vm_handle_moved() in
>   restore paths to clear stale mappings before queues resume
> - Moving eviction fence detach after amdgpu_vm_ready() check to keep
>   queues stopped until PTEs are cleared
>
> Assisted-by: Claude:Sonnet-4-5
> Signed-off-by: Gang Ba <gang.ba@amd.com>

[Severity: Low]
This modifies the !amdgpu_vm_ready(vm) early return in
unmap_bo_from_gpuvm() to fix a bug.  Should it include:

  Fixes: 10c382ec6c6d ("drm/amdkfd: Don't clear PT after process killed")

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> index b5e9647911827..c2496140efa77 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> @@ -1294,9 +1294,12 @@ static int unmap_bo_from_gpuvm(struct kgd_mem *mem,
> =20
>  	(void)amdgpu_vm_bo_unmap(adev, bo_va, entry->va);
> =20
> -	/* VM entity stopped if process killed, don't clear freed pt bo */
> +	/*
> +	 * Fail if VM is not ready - queues may still be running and could
> +	 * access the freed memory through stale page-table entries.
> +	 */
>  	if (!amdgpu_vm_ready(vm))
> -		return 0;
> +		return -EBUSY;
> =20
>  	(void)amdgpu_vm_clear_freed(adev, vm, &bo_va->last_pt_update);

[Severity: Critical]
Can returning -EBUSY here leak all mapped KFD BOs and cause a
use-after-free when a KFD process is killed with SIGKILL?

On SIGKILL, exit_files() -> amdgpu_flush() stops the VM scheduler
entities so amdgpu_vm_ready(vm) returns false.  During asynchronous
teardown, kfd_process_device_free_bos() calls
amdgpu_amdkfd_gpuvm_unmap_memory_from_gpu(), ignores its -EBUSY return
(which skipped clearing entry->is_mapped and decrementing
mem->mapped_to_gpu_memory), and then calls
amdgpu_amdkfd_gpuvm_free_memory_of_gpu().

Because mapped_to_gpu_memory is still non-zero,
amdgpu_amdkfd_gpuvm_free_memory_of_gpu() returns -EBUSY without
detaching bo_va or unlinking mem from process_info, and
kfd_process_device_free_bos() removes the IDR handle anyway.  When
kfd_process_destroy_pdds() later drops pdd->drm_file,
amdgpu_amdkfd_gpuvm_destroy_cb() hits WARN_ON on the non-empty lists and
frees process_info, and amdgpu_driver_postclose_kms() frees fpriv
(including struct amdgpu_vm).  Any later TTM move or eviction of a leaked
BO then dereferences the freed bo_base->vm in amdgpu_vm_bo_move(),
causing a use-after-free write.

[Severity: High]
Doesn't calling amdgpu_vm_bo_unmap() before checking amdgpu_vm_ready(vm)
leave KFD attachment tracking out of sync with the VM when -EBUSY is
returned?

amdgpu_vm_bo_unmap() removes the mapping from vm->va and bo_va->valids
and queues it on vm->freed.  Returning -EBUSY afterward causes
amdgpu_amdkfd_gpuvm_unmap_memory_from_gpu() to abort before clearing
entry->is_mapped or decrementing mem->mapped_to_gpu_memory, leaving KFD
tracking the attachment as mapped while the VA is already gone from
vm->va and open for reuse.  Checking amdgpu_vm_ready(vm) before
amdgpu_vm_bo_unmap() avoids mutating VM state on error.

> @@ -3100,6 +3103,15 @@ int amdgpu_amdkfd_gpuvm_restore_process_bos(void *=
info, struct dma_fence __rcu *
>  			goto validate_map_fail;
>  		}
> =20
> +		/* Clear any pending freed mappings before restoring */
> +		ret =3D amdgpu_vm_clear_freed(adev, peer_vm, NULL);
> +		if (ret) {
> +			dev_dbg(adev->dev,
> +				"Memory eviction: clear freed failed, pid %8d. Try again.\n",
> +				pid_nr(process_info->pid));
> +			goto validate_map_fail;
> +		}
> +
>  		ret =3D amdgpu_vm_handle_moved(adev, peer_vm, drm_exec_ticket(&exec));

[Severity: High]
Passing NULL for the fence argument drops the SDMA PTE-clearing fence;
can KFD resume queues before the clear and TLB invalidation finish?

amdgpu_vm_sdma_commit() and amdgpu_vm_tlb_flush() attach the SDMA clear
fence and peer_vm->last_tlb_inv to peer_vm->root.bo->tbo.base.resv with
DMA_RESV_USAGE_BOOKKEEP.  process_sync_pds_resv() calls
amdgpu_sync_resv(), which only iterates up to DMA_RESV_USAGE_READ and
skips bookkeeping fences, while process_update_pds() returns early when
peer_vm->kernel.needs_update is empty.

As a result, amdgpu_sync_wait(&sync_obj, false) can return before the
PTE clear or TLB flush completes, allowing resumed queues to access
freed pages through stale PTEs or TLBs.  Capturing the fence from
amdgpu_vm_clear_freed() and syncing both it and peer_vm->last_tlb_inv
into sync_obj would prevent queues from resuming early.

[Severity: High]
Can calling amdgpu_vm_clear_freed() here overwrite freshly programmed
PTEs for KFD BOs and PRT mappings at reused virtual addresses?

Earlier in amdgpu_amdkfd_gpuvm_restore_process_bos(), update_gpuvm_pte()
writes valid PTEs for all mapped KFD BOs and
amdgpu_vm_bo_update(adev, fpriv->prt_va, false) updates PRT PTEs.
Because mappings on peer_vm->freed were already removed from vm->va, a
new KFD BO or PRT mapping can legally reuse the same VA range, and
running amdgpu_vm_clear_freed() afterward zeroes those new PTEs, causing
GPU page faults when queues resume.  Calling amdgpu_vm_clear_freed()
before update_gpuvm_pte() and amdgpu_vm_bo_update() avoids clobbering
reused VAs.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_gem.c
> index 65b88e6008e46..6d6cee7e89404 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> @@ -356,8 +356,6 @@ static void amdgpu_gem_object_close(struct drm_gem_ob=
ject *obj,
>  	if (bo_va && --bo_va->ref_count)
>  		goto out_unlock;
> =20
> -	if (!amdgpu_vm_is_bo_always_valid(vm, bo))
> -		amdgpu_evf_mgr_detach_fence(&fpriv->evf_mgr, bo);
>  	if (!bo_va)
>  		goto out_unlock;
> =20
> @@ -366,6 +364,14 @@ static void amdgpu_gem_object_close(struct drm_gem_o=
bject *obj,
>  	if (!amdgpu_vm_ready(vm))
>  		goto out_unlock;
> =20
> +	/*
> +	 * Only detach the eviction fence after we know the VM is ready
> +	 * and we can clear the page-table entries. Otherwise queues may
> +	 * still access the freed memory through stale entries.
> +	 */
> +	if (!amdgpu_vm_is_bo_always_valid(vm, bo))
> +		amdgpu_evf_mgr_detach_fence(&fpriv->evf_mgr, bo);
> +
>  	r =3D amdgpu_vm_clear_freed(adev, vm, &fence);

[Severity: High]
Can skipping amdgpu_evf_mgr_detach_fence() when !amdgpu_vm_ready(vm)
drive resume_work into a permanent ABBA deadlock on a shared DRM fd?

When two processes share a DRM file and one receives SIGKILL,
amdgpu_flush() sets vm->delayed.stopped =3D true without setting an entity
error, while the surviving process keeps the fd open.  When the
surviving process closes a non-always-valid BO, amdgpu_gem_object_close()
moves its mappings to vm->freed and now leaves the unsignaled eviction
fence attached; ttm_bo_release() then flushes that fence and schedules
uq_mgr->resume_work:

resume_work                       Process B (exit)
-----------                       ----------------
amdgpu_userq_vm_validate_and_restore_queue()
  amdgpu_vm_clear_freed()
    drm_sched_rq_add_entity()
      (stopped -> unscheduled)
  dma_fence_wait(vm->last_update)
    <-- blocks forever            amdgpu_drm_release()
                                    amdgpu_userq_mgr_cancel_resume()
                                      cancel_delayed_work_sync(...)
                                        <-- blocks before amdgpu_vm_fini()

 *** DEADLOCK ***

Because amdgpu_vm_fini_entities() in amdgpu_vm_fini() is the only path
that would kill the stranded job and signal vm->last_update, resume_work
holds all drm_exec BO locks indefinitely while amdgpu_drm_release()
blocks waiting for resume_work.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_userq.c
> index ed6f3b67e8720..d5ad531d1d0b1 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> @@ -1130,6 +1130,11 @@ amdgpu_userq_vm_validate_and_restore_queue(struct =
amdgpu_userq_mgr *uq_mgr)
>  		invalidated =3D false;
>  	}
> =20
> +	/* Clear any pending freed mappings before restoring queues */
> +	ret =3D amdgpu_vm_clear_freed(adev, vm, &vm->last_update);
> +	if (ret)
> +		goto unlock_all;
> +
>  	ret =3D amdgpu_vm_handle_moved(adev, vm, NULL);
>  	if (ret)
>  		goto unlock_all;

[Severity: Critical]
Can calling amdgpu_vm_clear_freed() without checking amdgpu_vm_ready()
deadlock both userq and KFD restore paths when a VM entity is stopped?

If a process sharing a VM is killed with SIGKILL while vm->delayed has
no pending jobs, drm_sched_entity_kill() sets vm->delayed.stopped =3D true
while drm_sched_entity_error(&vm->delayed) remains 0, so
amdgpu_vm_validate() does not recreate the entity.  Calling
amdgpu_vm_clear_freed() on an SDMA-updated VM then pushes a job onto the
stopped entity; drm_sched_rq_add_entity() refuses to schedule it, so its
fence never signals until amdgpu_vm_fini_entities(), yet
amdgpu_vm_clear_freed() deletes the mapping from vm->freed and returns 0
without clearing hardware PTEs.

In amdgpu_userq_vm_validate_and_restore_queue(),
dma_fence_wait(vm->last_update, false) blocks forever while
amdgpu_drm_release() waits on resume_work before amdgpu_vm_fini().  In
amdgpu_amdkfd_gpuvm_restore_process_bos(), amdgpu_sync_wait(&sync_obj,
false) blocks forever holding process_info->lock and drm_exec locks:

KFD restore_work                  Process teardown
----------------                  ----------------
lock(&process_info->lock)
amdgpu_vm_clear_freed()
  (stopped -> unscheduled)
amdgpu_sync_wait(&sync_obj)
  <-- blocks forever              amdgpu_vm_fini()
                                    amdgpu_amdkfd_gpuvm_destroy_cb()
                                      lock(&process_info->lock)
                                        <-- blocks before
                                            amdgpu_vm_fini_entities()

 *** DEADLOCK ***

Even without process_info->lock contention, amdgpu_vm_fini() waits
uninterruptibly on vm->last_seq_flush before calling
amdgpu_vm_fini_entities().

[Severity: High]
Does calling amdgpu_vm_clear_freed() after amdgpu_userq_bo_validate()
clobber newly written PTEs for individual BOs that reused a freed VA?

Inside the drm_exec_until_all_locked loop above,
amdgpu_userq_bo_validate() calls amdgpu_vm_bo_update(adev, bo_va, false)
for entries on vm->individual.needs_update and moves them onto
vm->individual.idle.  Because mappings on vm->freed were already removed
from vm->va, an individual BO can reuse that VA range; calling
amdgpu_vm_clear_freed() afterward zeroes its new PTEs, and
amdgpu_vm_handle_moved() will not rewrite them because the bo_va is
already on the idle list.

[Severity: High]
After amdgpu_vm_clear_freed() schedules a PASID TLB invalidation,
shouldn't amdgpu_userq_vm_validate_and_restore_queue() wait on
vm->last_tlb_inv before resuming userqueues?

When userqueues are enabled, vm->need_tlb_fence is true, so
amdgpu_vm_clear_freed() -> amdgpu_vm_tlb_flush() schedules asynchronous
amdgpu_tlb_fence_work() tracked by vm->last_tlb_inv.  Later in
amdgpu_userq_vm_validate_and_restore_queue(), the function waits only on
fpriv->prt_va->last_pt_update and vm->last_update (which tracks only the
PTE write), then calls amdgpu_userq_restore_all() -> mes_userq_map()
without flushing TLBs, allowing resumed userqueues to hit stale TLB
entries.

[Severity: High]
Does omitting dma_fence_wait(vm->last_tlb_inv, false) before
amdgpu_evf_mgr_rearm() and amdgpu_userq_restore_all() leave a race
against system_wq?

amdgpu_vm_tlb_fence_create() runs amdgpu_gmc_flush_gpu_tlb_pasid()
asynchronously on system_wq after the SDMA PTE-write fence signals.
Unlike amdgpu_gem_va_update_vm() and amdgpu_gem_object_close(),
amdgpu_userq_vm_validate_and_restore_queue() never waits on
vm->last_tlb_inv, so physical VRAM or GTT pages freed when the eviction
fence signaled can still be reached via cached TLB entries if
amdgpu_userq_restore_all() remaps the queue before
amdgpu_tlb_fence_work() finishes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207160813.2617=
0-1-gang.ba@amd.com?part=3D1
