Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E5E606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 20:41:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ByYvifKv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7CF9110E569;
	Fri, 18 Dec 2026 20:41:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F3EB10E569
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 20:41:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3AACD61171;
 Fri, 18 Dec 2026 20:41:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C96B51F000DA;
 Fri, 18 Dec 2026 20:41:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797626482;
 bh=PmbbVqr5nbHJU+AFce3esp7WgK1hxMlh7qEzt2YWpEI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ByYvifKvds6t6Xrzx/qKCPrZ/9CpIyIUs3CqNazPw8keZlq5cySGBbK3xd4O1iuUc
 ebigEAce0DsV2q9l3V+g5WoztIKI441FHw0I12/PkI+2J20Zby7M3lhyBcdhSlFau4
 gp3viOKn+vdgBHYKP0prXoUs8RmbZY+cEz1THykIK2HtZIow33mkqx9IzbHQSdLxqO
 2ZAvUEQgOh2iMJxhYh/0lOQ4PowCfZ4fffcdTTEmznbOSarOF7QgWt+/Mof6l+kwvi
 vavfLPnKKT3clVQEUcyUy6cFFZ3eNxlRbLFlmfOahM5WGw0U8/tkqlZwRdDL5yQSOX
 fSJsttKn4bPlg==
Message-ID: <sashiko-outbox-278647@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: clear freed PTEs in restore path before
 queues resume
To: "Gang Ba" <gang.ba@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218202545.339059-1-gang.ba@amd.com>
References: <20261218202545.339059-1-gang.ba@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 20:41:22 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Critical] drm/amdgpu: skipping clear_freed on unready VMs deadlocks
  or leaks stale PTEs
- [High] drm/amdgpu: restore clear_freed clobbers reused KFD VA PTEs
- [High] drm/amdgpu: TOCTOU race between amdgpu_vm_ready() and
  amdgpu_flush()
- [High] drm/amdgpu: last_tlb_inv only flushes XCC 0 in multi-XCC
  restore paths
- [Medium] drm/amdgpu: KFD restore syncs last_tlb_inv before PTE updates
- [Medium] drm/amdgpu: bulk clear_freed in restore triggers per-mapping
  TLB flushes
- [Medium] drm/amdgpu: amdgpu_gem_object_close() orphans eviction fence
  on !vm_ready
- [Medium] drm/amdgpu: clear_fence dropped on retry in userq restore
--

commit 0bc455f149b9341f2cad7ce85e7e8b8e8731c221
Author: Gang Ba <gang.ba@amd.com>

drm/amdgpu: clear freed PTEs in restore path before queues resume

This commit calls amdgpu_vm_clear_freed() and syncs or waits on the
resulting clear and TLB invalidation fences in the KFD and userqueue
restore paths, and moves amdgpu_evf_mgr_detach_fence() after the
amdgpu_vm_ready() check in amdgpu_gem_object_close().

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> index b5e9647911827..d3f330a2292e0 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> @@ -3065,6 +3065,40 @@ int amdgpu_amdkfd_gpuvm_restore_process_bos(void *=
info, struct dma_fence __rcu *
>  		goto validate_map_fail;
>  	}
> =20
> +	/*
> +	 * Clear any pending freed mappings BEFORE updating PTEs.
> +	 * This prevents clobbering newly written PTEs if a VA is reused,
> +	 * and ensures stale entries are cleared before queues resume.
> +	 * Only clear if VM is ready to avoid deadlock on stopped entities.
> +	 */
> +	list_for_each_entry(peer_vm, &process_info->vm_list_head,
> +			vm_list_node) {
> +		struct amdgpu_device *adev =3D amdgpu_ttm_adev(
> +			peer_vm->root.bo->tbo.bdev);
> +		struct dma_fence *clear_fence =3D NULL;
> +
> +		if (!amdgpu_vm_ready(peer_vm))
> +			continue;

[Severity: Critical]
Does continuing here when amdgpu_vm_ready() is false either resume queues
with stale PTEs or deadlock the restore worker?

process_validate_vms() has already called amdgpu_vm_validate(), which clears
vm->evicting and drains vm->kernel.evicted.  The only reason
amdgpu_vm_ready() can still be false here (and at the matching check in
amdgpu_userq_vm_validate_and_restore_queue()) is that vm->immediate or
vm->delayed was permanently stopped by drm_sched_entity_kill() when a peer
process sharing the DRM fd exited with SIGKILL.

On CPU-updated compute VMs, or on SDMA VMs with no other dirty updates, both
restore paths skip amdgpu_vm_clear_freed() and return 0, allowing
kfd_process_restore_queues() and amdgpu_userq_restore_all() to resume queues
while stale PTEs on vm->freed still point to freed physical pages.  On
SDMA-updated VMs where a subsequent update_gpuvm_pte(),
amdgpu_vm_handle_moved(), or process_update_pds() submits a job to the
stopped vm->delayed entity, drm_sched_rq_add_entity() drops the job without
signaling it, deadlocking the uninterruptible amdgpu_sync_wait() while
holding process_info->lock and all drm_exec locks.

Should both restore paths abort with an error when the VM entities are
stopped rather than falling through to queue resumption?

> +
> +		ret =3D amdgpu_vm_clear_freed(adev, peer_vm, &clear_fence);

[Severity: High]
Can this amdgpu_vm_clear_freed() call zero out valid PTEs for a resident KFD
BO that reused a virtual address?

If BO1 is unmapped while !amdgpu_vm_ready() so its mapping stays on
peer_vm->freed, and BO2 is then mapped at the same VA via
amdgpu_amdkfd_gpuvm_map_memory_to_gpu(), that path validates the VM and
writes BO2's PTEs without draining peer_vm->freed first (unlike
amdgpu_gem_va_update_vm()).

When amdgpu_amdkfd_gpuvm_restore_process_bos() later runs while BO2 stays
resident (bo_va->base.moved and bo_va->cleared are false and bo_va->invalids
is empty), amdgpu_vm_clear_freed() zeroes the hardware PTEs at that VA and
the following update_gpuvm_pte() -> amdgpu_vm_bo_update() skips rewriting
them, leaving BO2 permanently unmapped and triggering GPU page faults.

[Severity: Medium]
Can bulk-draining vm->freed here and in
amdgpu_userq_vm_validate_and_restore_queue() cause a TLB invalidation storm?

amdgpu_vm_clear_freed() passes flush_tlb =3D true to amdgpu_vm_update_range=
()
on every iteration.  Because KFD and userq VMs set vm->need_tlb_fence, each
accumulated mapping schedules a separate system_wq work item calling
amdgpu_gmc_flush_gpu_tlb_pasid() across the entire PASID, contending on
kiq->ring_lock and reset_domain->sem while restore holds all drm_exec locks.
Coalescing the PASID-wide TLB flush to the final mapping in
amdgpu_vm_clear_freed() would avoid the redundant flushes.

> +		if (ret) {
> +			dev_dbg(adev->dev,
> +				"Memory eviction: clear freed failed, pid %8d. Try again.\n",
> +				pid_nr(process_info->pid));
> +			goto validate_map_fail;
> +		}
> +		if (clear_fence) {
> +			ret =3D amdgpu_sync_fence(&sync_obj, clear_fence, GFP_KERNEL);
> +			dma_fence_put(clear_fence);
> +			if (ret)
> +				goto validate_map_fail;
> +		}
> +		/* Also sync the TLB invalidation fence */
> +		ret =3D amdgpu_sync_fence(&sync_obj, peer_vm->last_tlb_inv, GFP_KERNEL=
);
> +		if (ret)
> +			goto validate_map_fail;
> +	}

[Severity: Medium]
Should peer_vm->last_tlb_inv be synced after the PTE and PD update loops
rather than here?

update_gpuvm_pte(), amdgpu_vm_bo_update(), and amdgpu_vm_handle_moved() run
after this loop and replace peer_vm->last_tlb_inv via
amdgpu_vm_tlb_fence_create() whenever moved BOs or PT replacements trigger
amdgpu_vm_tlb_flush().  Because process_sync_pds_resv() calls
amdgpu_sync_resv(), which only collects fences up to DMA_RESV_USAGE_READ,
the newer DMA_RESV_USAGE_BOOKKEEP TLB fence is never added to sync_obj,
letting kfd_process_restore_queues() resume queues before TLB invalidation
completes.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_gem.c
> index 65e7dd4aa14f6..76a1c684680bc 100644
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

[Severity: Medium]
Does returning early on !amdgpu_vm_ready(vm) after amdgpu_vm_bo_del() orphan
an unsignaled eviction fence on bo->tbo.base.resv?

During normal VM eviction, amdgpu_vm_evictable() requires the BOOKKEEP
eviction fence on vm->root.bo to already be signaled, so skipping detach
does not keep queues stopped.  When !amdgpu_vm_ready(vm) is instead caused
by a sibling process sharing the DRM fd exiting with SIGKILL, the surviving
process's unsignaled eviction fence stays attached to bo->tbo.base.resv
after bo_va is deleted.

On unshared BOs, ttm_bo_release() is forced off the fast path into
delayed_delete and triggers amdgpu_eviction_fence_suspend_worker(), which
evicts all userqueues, signals the fence so TTM frees the BO, and schedules
resume_work (which skips amdgpu_vm_clear_freed() and resumes queues with
stale PTEs anyway).  On shared or PRIME BOs, the stranded fence causes
spurious userqueue evictions whenever another process moves or evicts the
BO.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_userq.c
> index 902be400d2b7e..cfeab3ceec76e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c

[ ... ]

> @@ -1105,6 +1106,20 @@ amdgpu_userq_vm_validate_and_restore_queue(struct =
amdgpu_userq_mgr *uq_mgr)
>  		 */
>  		amdgpu_vm_spm_update(adev, vm);
> =20
> +		/*
> +		 * Clear any pending freed mappings BEFORE updating PTEs.
> +		 * This prevents clobbering newly written PTEs if a VA is reused.
> +		 * Skip if VM is not ready to avoid deadlock on stopped entities.
> +		 * Store the fence to wait on later before resuming queues.
> +		 */
> +		if (amdgpu_vm_ready(vm)) {
> +			dma_fence_put(clear_fence);
> +			clear_fence =3D NULL;
> +			ret =3D amdgpu_vm_clear_freed(adev, vm, &clear_fence);
> +			if (ret)
> +				goto unlock_all;
> +		}
> +

[Severity: High]
Is there a TOCTOU race between amdgpu_vm_ready() and amdgpu_flush() here and
in amdgpu_amdkfd_gpuvm_restore_process_bos()?

CPU0 (restore worker)             CPU1 (sibling process on SIGKILL)
amdgpu_vm_ready(vm)
  lock(&vm->delayed.lock)
  !vm->delayed.stopped =3D=3D true
  unlock(&vm->delayed.lock)
                                  amdgpu_flush()
                                    amdgpu_vm_wait_idle()
                                      drm_sched_entity_flush()
                                        drm_sched_entity_kill(&vm->delayed)
                                          entity->stopped =3D true
amdgpu_vm_clear_freed()
  ... -> drm_sched_entity_push_job()
    drm_sched_rq_add_entity()     <-- drops job; fence never signals
dma_fence_wait(clear_fence, false) <-- deadlocks holding drm_exec locks

amdgpu_flush() calls amdgpu_vm_wait_idle() without holding
vm->root.bo->tbo.base.resv, userq_mutex, or process_info->lock.  If a peer
sharing the DRM fd exits with SIGKILL in this window, the pushed clear job
is never scheduled or signaled, permanently wedging the restore worker in an
uninterruptible wait while holding all drm_exec locks (and
process_info->lock in KFD) as well as the amdgpu_tlb_fence_work() worker
waiting on clear_fence.

[Severity: Medium]
Does resetting clear_fence inside the drm_exec_until_all_locked() and
retry_lock loops drop the pass-1 clear fence on retry?

Once pass 1 drains vm->freed, any ww_mutex contention retry or userptr
goto retry_lock re-enters this block, puts and nulls clear_fence, and calls
amdgpu_vm_clear_freed(), which returns 0 immediately without writing *fence
because vm->freed is now empty.  The later dma_fence_wait(clear_fence,
false) is then skipped before amdgpu_userq_restore_all().

If a concurrent AMDKFD_IOC_ACQUIRE_VM calls amdgpu_vm_make_compute() during
the retry unlock window on a large-BAR GPU, it switches vm->update_funcs to
CPU mode after waiting only on vm->last_update (which does not track the
BOOKKEEP clear fence), and a pass-2 CPU update overwrites vm->last_tlb_inv,
letting userqueues resume before pass-1 SDMA PTE clearing finishes.
amdgpu_vm_clear_freed() already preserves *fence when vm->freed is empty and
replaces it safely when new work is submitted, so dropping the unconditional
dma_fence_put(clear_fence) and clear_fence =3D NULL avoids losing the fence.

[ ... ]

> @@ -1233,6 +1248,15 @@ amdgpu_userq_vm_validate_and_restore_queue(struct =
amdgpu_userq_mgr *uq_mgr)
>  	dma_fence_wait(fpriv->prt_va->last_pt_update, false);
>  	dma_fence_wait(vm->last_update, false);
> =20
> +	/* Wait for PTE clear and TLB invalidation before resuming queues */
> +	if (clear_fence) {
> +		dma_fence_wait(clear_fence, false);
> +		dma_fence_put(clear_fence);
> +		clear_fence =3D NULL;
> +	}
> +	if (vm->last_tlb_inv)
> +		dma_fence_wait(vm->last_tlb_inv, false);
> +

[Severity: High]
Does waiting only on vm->last_tlb_inv here (and syncing it in
amdgpu_amdkfd_gpuvm_restore_process_bos()) leave non-zero XCCs and compute
partitions with stale TLB entries?

amdgpu_tlb_fence_work() calls amdgpu_gmc_flush_gpu_tlb_pasid() with inst
hardcoded to 0, which passes BIT(0) as the XCC mask.  On multi-XCC KIQ GPUs
(such as GFX 9.4.3/9.4.4/9.5.0) this only flushes kiq[0], and on GFX 12.1
MES GPUs (such as MI48 in DPX/QPX/CPX modes) gmc_v12_1_flush_gpu_tlb_pasid()
only invalidates GFXHUBs for partition 0.

Because deferred unmaps while !amdgpu_vm_ready() did not advance
vm->tlb_seq, eviction-time amdgpu_vm_flush_compute_tlb() also skips
flushing, so queues resumed on non-zero XCCs or partitions can still access
freed physical pages through stale TLB entries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218202545.3390=
59-1-gang.ba@amd.com?part=3D1
