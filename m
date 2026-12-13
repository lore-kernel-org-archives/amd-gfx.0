Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 120B1606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 13:29:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k66+h5OH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB5C910E141;
	Sun, 13 Dec 2026 13:29:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F29B910E141
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 13:29:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DA88F41F47;
 Sun, 13 Dec 2026 13:29:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABF841F00936;
 Sun, 13 Dec 2026 13:29:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797168562;
 bh=E/fFuSWiRDmGYd+c1tdcyhONZjDw3n0oV/msqIDfVhM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=k66+h5OHjAjfu/ZxIzYB7GXlYpyHVlSA5WVnEsvOGHDM1snXIQ/16IyePN2jXDwbI
 heMtsysdOEKNKYV+8HsO6pOBgU5jtcGlbfKnDjxEdY0EXWwPl0Nh/x6g6oRHLFuGkM
 xsCt8Djyu0JfRvIN2KGciD6OIOAe4LDXuCXebTRWe4ZOWhYKduDkV9onIDLIprhNpU
 oMe7BWjfWArZuFEyC2BWNg7WctKQ6RZYYi0U06O+rHCBc+mThkphTyVHU8dMRInWa3
 urBTBHs89/iFj0RR/QRAQea1irCZbgiJbU+JpKp4C8Fg+Ec4mkLHyn6q5fx2EsoRNP
 OZQRkgiQfbbqw==
Message-ID: <sashiko-outbox-266816@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdkfd: clear freed mappings before restarting KFD
 queues
To: "Amir Shetaia" <amir.shetaia@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261211214811.3219956-1-amir.shetaia@amd.com>
References: <20261211214811.3219956-1-amir.shetaia@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 13:29:22 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/amdkfd: missing amdgpu_vm_ready() check before
  amdgpu_vm_clear_freed()
- [High] drm/amdkfd: missing TLB invalidation wait after
  process_clear_freed()
- [Medium] drm/amdkfd: unsynced clear_freed fence in map_memory_to_gpu()
  when mapped
- [Medium] drm/amdkfd: TOCTOU race between drm_exec_fini() and KFD queue
  restart
- [Medium] drm/amdkfd: per-mapping KIQ TLB flush storm in
  amdgpu_vm_clear_freed()
--

commit a246b9448ea87ee0298d8b7c4843e8dd3c8ddd41
Author: Amir Shetaia <amir.shetaia@amd.com>

drm/amdkfd: clear freed mappings before restarting KFD queues

This commit adds calls to amdgpu_vm_clear_freed() in the KFD userptr
validation, eviction restore, and GPU mapping paths so delayed unmaps are
flushed before KFD queues resume or new mappings are written.  It also keeps
a mapping on vm->freed if amdgpu_vm_update_range() fails during
amdgpu_vm_clear_freed().

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> index b5e9647911827..26135f5432204 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> @@ -1377,6 +1377,25 @@ static int process_validate_vms(struct amdkfd_proc=
ess_info *process_info,
>  	return 0;
>  }
> =20
> +/* Mappings removed with AMDGPU_VM_DELAY_UPDATE keep valid PTEs until cl=
eared.
> + * CS clears them, KFD queues have no CS, so do it before they restart.
> + */
> +static int process_clear_freed(struct amdkfd_process_info *process_info)
> +{
> +	struct amdgpu_vm *peer_vm;
> +	int ret;
> +
> +	list_for_each_entry(peer_vm, &process_info->vm_list_head,
> +			    vm_list_node) {
> +		ret =3D amdgpu_vm_clear_freed(amdgpu_ttm_adev(peer_vm->root.bo->tbo.bd=
ev),
> +					    peer_vm, &peer_vm->last_update);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}
> +
>  static int process_sync_pds_resv(struct amdkfd_process_info *process_inf=
o,
>  				 struct amdgpu_sync *sync)
>  {

[Severity: High]
Can process_clear_freed() deadlock process teardown if a peer VM's scheduler
entity has already been killed?

When a process exits on SIGKILL while vm->delayed is empty,
drm_sched_entity_kill() sets vm->delayed.stopped =3D true without changing
amdgpu_vm_generation(), so process_validate_vms() still succeeds.  Calling
amdgpu_vm_clear_freed() without checking amdgpu_vm_ready() then submits a
job to the stopped entity, where drm_sched_rq_add_entity() returns NULL and
leaves peer_vm->last_update unsignaled forever:

CPU0 (SIGKILL exit)                 CPU1 (KFD restore worker)
amdgpu_flush()
  amdgpu_vm_wait_idle()
    drm_sched_entity_kill()
      vm->delayed.stopped =3D true
                                    mutex_lock(&process_info->lock)
                                    process_clear_freed()
                                      amdgpu_vm_clear_freed()
                                        drm_sched_rq_add_entity()
                                          (stopped -> returns NULL)
                                    process_update_pds()
                                    amdgpu_sync_wait(..., false)
                                      <-- blocks forever on last_update
amdgpu_vm_fini()
  amdgpu_amdkfd_gpuvm_destroy_cb()
    mutex_lock(&process_info->lock)
      <-- deadlocked before amdgpu_vm_fini_entities()

amdgpu_amdkfd_gpuvm_map_memory_to_gpu() below has the same missing
amdgpu_vm_ready() guard, unlike unmap_bo_from_gpuvm() in this file.

> @@ -2119,6 +2138,11 @@ int amdgpu_amdkfd_gpuvm_map_memory_to_gpu(
>  	if (unlikely(ret))
>  		goto out_unreserve;
> =20
> +	/* Clear freed mappings first, or a later clear wipes new PTEs at the s=
ame VA */
> +	ret =3D amdgpu_vm_clear_freed(adev, avm, &avm->last_update);
> +	if (unlikely(ret))
> +		goto out_unreserve;
> +
>  	list_for_each_entry(entry, &mem->attachments, list) {
>  		if (entry->bo_va->base.vm !=3D avm || entry->is_mapped)
>  			continue;

[Severity: Medium]
If all attachments for avm are already mapped, does
amdgpu_amdkfd_gpuvm_map_memory_to_gpu() leave the avm->last_update fence
from amdgpu_vm_clear_freed() out of ctx.sync?

On an SDMA-updated VM, amdgpu_vm_clear_freed() submits async PTE clears,
stores the fence in avm->last_update, and bumps avm->tlb_seq immediately in
amdgpu_vm_sdma_commit().  When every attachment for avm already has
entry->is_mapped set, the loop skips vm_update_pds(avm, ctx.sync), so
avm->last_update is never added to mem->sync.

kfd_ioctl_map_memory_to_gpu() then returns immediately from
amdgpu_amdkfd_gpuvm_sync_memory() and calls kfd_flush_tlb(), which consumes
vm->kfd_last_flushed_seq and flushes the TLB before SDMA has zeroed the
freed PTEs in VRAM.

> @@ -2752,6 +2776,10 @@ static int validate_invalid_user_pages(struct amdk=
fd_process_info *process_info)
>  	if (ret)
>  		goto unreserve_out;
> =20
> +	ret =3D process_clear_freed(process_info);
> +	if (ret)
> +		goto unreserve_out;
> +
>  	/* Validate BOs and update GPUVM page tables */
>  	list_for_each_entry_safe(mem, tmp_mem,
>  				 &process_info->userptr_inval_list,

[Severity: High]
Should validate_invalid_user_pages() and
amdgpu_amdkfd_gpuvm_restore_process_bos() also wait on peer_vm->last_tlb_inv
before KFD queues restart?

Because KFD compute VMs set vm->need_tlb_fence =3D true,
amdgpu_vm_clear_freed() schedules an asynchronous TLB invalidation work item
tracked by peer_vm->last_tlb_inv, whereas peer_vm->last_update only tracks
the SDMA PTE write (and is left unchanged in CPU update mode).
validate_invalid_user_pages() only waits on peer_vm->last_update via
process_update_pds(), and amdgpu_amdkfd_gpuvm_restore_process_bos() uses
process_sync_pds_resv() -> amdgpu_sync_resv(), which stops at
DMA_RESV_USAGE_READ and skips peer_vm->last_tlb_inv attached with
DMA_RESV_USAGE_BOOKKEEP.

On MES-enabled GPUs, restore_process_queues_cpsch() does not call
kfd_flush_tlb(), so queues can resume and access freed physical pages
through stale TLB entries before invalidation completes.  In addition,
amdgpu_tlb_fence_work() passes 0 as the XCC mask to
amdgpu_gmc_flush_gpu_tlb_pasid(), so non-zero XCCs on multi-XCC compute
partitions are never invalidated.

> @@ -3065,6 +3093,12 @@ int amdgpu_amdkfd_gpuvm_restore_process_bos(void *=
info, struct dma_fence __rcu *
>  		goto validate_map_fail;
>  	}
> =20
> +	ret =3D process_clear_freed(process_info);
> +	if (ret) {
> +		pr_debug("Memory eviction: clear freed failed. Try again\n");
> +		goto validate_map_fail;
> +	}
> +
>  	/* Update mappings managed by KFD. */
>  	list_for_each_entry(mem, &process_info->kfd_bo_list,
>  			    validate_list) {

[Severity: Medium]
Can a concurrent AMDGPU_VM_DELAY_UPDATE unmap repopulate vm->freed after
process_clear_freed() finishes and before KFD queues restart?

amdgpu_gem_va_ioctl() only locks fpriv->vm.root.bo and does not serialize
against process_info->lock or queue restoration:

CPU0 (KFD restore)                  CPU1 (userspace thread)
drm_exec_until_all_locked()
process_clear_freed()
...
drm_exec_fini(&exec)
mutex_unlock(&process_info->lock)
                                    amdgpu_gem_va_ioctl(DELAY_UPDATE)
                                      amdgpu_vm_lock_pd()
                                      adds mapping to vm->freed
                                        (PTEs still valid)
kfd_process_restore_queues()
  <-- queues resume with valid PTEs for unmapped range

The same unlocked window exists in validate_invalid_user_pages(), which
releases the VM locks in drm_exec_fini(&exec) before
amdgpu_amdkfd_restore_userptr_worker() calls kgd2kfd_resume_mm().

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd=
/amdgpu/amdgpu_vm.c
> index 1a90f1b057ce8..94eeb5506fe37 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -1648,11 +1648,13 @@ int amdgpu_vm_clear_freed(struct amdgpu_device *a=
dev,
>  		r =3D amdgpu_vm_update_range(adev, vm, false, false, true, false,
>  					   &sync, mapping->start, mapping->last,
>  					   0, 0, 0, NULL, NULL, &f);
> -		amdgpu_vm_free_mapping(adev, vm, mapping, f);
>  		if (r) {
> +			/* PTEs may still be valid, keep the mapping for a retry */
> +			list_add(&mapping->list, &vm->freed);
>  			dma_fence_put(f);
>  			goto error_free;
>  		}
> +		amdgpu_vm_free_mapping(adev, vm, mapping, f);
>  	}
> =20
>  	if (fence && f) {

[Severity: Medium]
With KFD compute VMs now calling amdgpu_vm_clear_freed(), can hardcoding
flush_tlb to true inside the vm->freed loop trigger a per-mapping KIQ TLB
flush storm?

Because amdgpu_vm_make_compute() sets vm->need_tlb_fence =3D true, every
iteration calls amdgpu_vm_tlb_fence_create() and queues a separate
amdgpu_tlb_fence_work() item that runs an all-hub
amdgpu_gmc_flush_gpu_tlb_pasid() over KIQ without coalescing by tlb_seq.
Under memory pressure during eviction restore, an allocation failure in
amdgpu_vm_tlb_fence_create() also falls back to synchronous dma_fence_wait()
and inline KIQ flushes per mapping while holding the VM PD lock and
process_info->lock.

Passing list_empty(&vm->freed) for flush_tlb (or coalescing the flush after
the loop) would collapse N KIQ flushes into one for a batch of delayed
unmaps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211214811.3219=
956-1-amir.shetaia@amd.com?part=3D1
