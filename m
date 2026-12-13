Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC23606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 22:57:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3wWZkWV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E5AF710E6C5;
	Sun, 13 Dec 2026 22:57:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA45F10E6AB
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 22:57:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4789844294;
 Sun, 13 Dec 2026 22:57:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1745B1F01562;
 Sun, 13 Dec 2026 22:57:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797202660;
 bh=BdW6BQ821Sw4K5m/TJb/8CIOxqkADFRGwQt85rZHvfI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=k3wWZkWVEw7LPwG71XKXXZfKwviR1bKnup28PuSuHcVpJhGXyjHMMZwgcXuxYuGdi
 TLKUAt5tOpiqGer375O2Uo2nebzKWZJmQv4efWdwRFrZO/H/KK0JNqc6D+cui3xdyM
 jrzeVt01i57d5XTtZvuSf9M3cwG4k21jiECoS7QSTReCKnEKp++Mo4omNg5EHjbXsV
 l/oWa3JyvDenJHzQOwscuirZNPcsRVOfxXblZuUpmVsu0X3XCvch1WNQWxnd8cex2b
 dooFc+J2rPr0xvq16a8U9V2/IhbYEajWKkgC9ngKACHUck74VI1zqWDBM5YNhEn6GK
 sMUe62Bwj29Vw==
Message-ID: <sashiko-outbox-267389@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/amdkfd: clear freed mappings before restarting
 KFD queues
To: "Amir Shetaia" <amir.shetaia@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261213223446.684391-1-amir.shetaia@amd.com>
References: <20261211214811.3219956-1-amir.shetaia@amd.com>
 <20261213223446.684391-1-amir.shetaia@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:57:39 +0000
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
- [Critical] drm/amdkfd: vm_clear_freed() returns 0 when
  amdgpu_vm_ready() is false
- [High] drm/amdkfd: waiting on last_tlb_inv only invalidates XCC 0 on
  restore
- [Medium] drm/amdkfd: empty userptr_inval_list skips vm->freed clear
  and TLB wait
- [Medium] drm/amdkfd: unconditional last_tlb_inv wait stalls restores
  under locks
- [Medium] drm/amdkfd: per-mapping KIQ TLB flush storm in
  amdgpu_vm_clear_freed()
--

commit ee1a3ab9e58e3cac6688c390f06e92863f2b3bc6
Author: Amir Shetaia <amir.shetaia@amd.com>

drm/amdkfd: clear freed mappings before restarting KFD queues

This commit clears pending vm->freed mappings during KFD map, userptr
restore, and eviction restore paths, and syncs peer_vm->last_tlb_inv in
process_update_pds() before KFD queues restart.  It also retains a mapping
on vm->freed when amdgpu_vm_clear_freed() fails to update its PTEs.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> index b5e9647911827..87da328254745 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> @@ -1377,6 +1377,33 @@ static int process_validate_vms(struct amdkfd_proc=
ess_info *process_info,
>  	return 0;
>  }
> =20
> +/* DELAY_UPDATE unmaps leave valid PTEs on vm->freed and KFD has no CS t=
o clear
> + * them. Skip VMs stopped by a process kill, as unmap_bo_from_gpuvm() do=
es.
> + */
> +static int vm_clear_freed(struct amdgpu_vm *vm)
> +{
> +	if (!amdgpu_vm_ready(vm))
> +		return 0;
> +
> +	return amdgpu_vm_clear_freed(amdgpu_ttm_adev(vm->root.bo->tbo.bdev),
> +				     vm, &vm->last_update);
> +}

[Severity: Critical]
Can returning 0 when amdgpu_vm_ready(vm) is false let live KFD queues
restart with valid stale PTEs pointing to freed memory?

amdgpu_vm_ready() returns false whenever vm->delayed.stopped is set, which
does not require the KFD process itself to be dying.  A child process
sharing the DRM render fd can submit a dummy DRM_IOCTL_AMDGPU_GEM_VA map
(setting vm->delayed.last_user) and then exit on SIGKILL, causing
amdgpu_flush() -> drm_sched_entity_flush() to call drm_sched_entity_kill()
and set vm->delayed.stopped permanently while the parent KFD process and
its queues remain alive.

If the parent then unmaps a userptr or VRAM BO with
AMDGPU_VM_DELAY_UPDATE and triggers munmap() or VRAM eviction,
vm_clear_freed() silently returns 0 and leaves the mapping on vm->freed,
so validate_invalid_user_pages() and
amdgpu_amdkfd_gpuvm_restore_process_bos() resume KFD queues with valid
PTEs still referencing freed host RAM or reallocated VRAM.  This gives an
unprivileged local user a GPU DMA use-after-free on arbitrary physical
memory.

When vm->freed is non-empty, should vm_clear_freed() return an error if
the VM cannot be cleared (and note that CPU-update compute VMs do not
depend on vm->delayed)?

[ ... ]

> @@ -1408,6 +1435,13 @@ static int process_update_pds(struct amdkfd_proces=
s_info *process_info,
>  		ret =3D vm_update_pds(peer_vm, sync);
>  		if (ret)
>  			return ret;
> +
> +		/* Compute VMs invalidate the TLB asynchronously, and restoring
> +		 * queues doesn't flush it, so wait before they restart.
> +		 */
> +		ret =3D amdgpu_sync_fence(sync, peer_vm->last_tlb_inv, GFP_KERNEL);
> +		if (ret)
> +			return ret;
>  	}

[Severity: High]
Does waiting on peer_vm->last_tlb_inv flush the TLB on non-zero XCCs?

peer_vm->last_tlb_inv is driven by amdgpu_tlb_fence_work() (and the OOM
fallback in amdgpu_vm_tlb_fence_create()), both of which hardcode instance
0:

drivers/gpu/drm/amd/amdgpu/amdgpu_vm_tlb_fence.c:amdgpu_tlb_fence_work() {
	...
	r =3D amdgpu_gmc_flush_gpu_tlb_pasid(f->adev, f->pasid, 2, true, 0);
	...
}

amdgpu_gmc_flush_gpu_tlb_pasid() turns that into xcc_mask BIT(0), skipping
all other XCCs on multi-XCC GPUs such as GFX 9.4.3/9.4.4/9.5.0 and
partitioned MES-enabled GFX 12.1.  Because AMDGPU_VM_DELAY_UPDATE does not
bump vm->tlb_seq, eviction-time kfd_flush_tlb() can skip the flush, and
restore_process_queues_cpsch() does not call kfd_flush_tlb(), leaving
restarted queues on non-zero XCCs with stale TLB entries pointing to
freed or reallocated memory.

[Severity: Medium]
Will unconditionally syncing peer_vm->last_tlb_inv stall every KFD
eviction and userptr restore even when vm->freed is empty?

During normal eviction or userptr restore, every moved BO hits
amdgpu_vm_bo_update() with bo_va->base.moved set, which schedules an
amdgpu_tlb_fence_work() item on system_wq and updates last_tlb_inv.
Previously process_sync_pds_resv() skipped DMA_RESV_USAGE_BOOKKEEP fences,
so amdgpu_amdkfd_gpuvm_restore_process_bos() did not wait on those work
items; now amdgpu_sync_wait() blocks behind system_wq scheduling and KIQ
TLB flush polling while holding process_info->lock and all BO and PD
dma_resv locks.

In addition, because amdgpu_tlb_fence_work() does not advance
vm->kfd_last_flushed_seq, restore_process_queues_nocpsch() still runs a
second heavyweight TLB flush via kfd_flush_tlb().

[ ... ]

> @@ -2752,6 +2793,10 @@ static int validate_invalid_user_pages(struct amdk=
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

[Severity: Medium]
Is calling process_clear_freed() inside validate_invalid_user_pages()
skipped when all invalidated userptr BOs are freed before the worker runs?

amdgpu_amdkfd_restore_userptr_worker() only calls
validate_invalid_user_pages() when userptr_inval_list is non-empty.  If
all invalidated userptr BOs are freed during the 1 ms restore delay,
amdgpu_amdkfd_gpuvm_free_memory_of_gpu() removes them from validate_list
while leaving process_info->evicted_bos non-zero, so the worker bypasses
validate_invalid_user_pages() and calls kgd2kfd_resume_mm().

That restarts KFD queues without clearing pending vm->freed entries on
peer VMs or waiting on peer_vm->last_tlb_inv (and on GFX < 9.4.0 GPUs
where kfd_flush_tlb_after_unmap() is false, without waiting on the
in-flight PTE clear from unmap_bo_from_gpuvm()).

[ ... ]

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

[Severity: Medium]
Does calling amdgpu_vm_clear_freed() on KFD compute VMs trigger an O(N)
KIQ TLB flush storm when many delayed unmaps accumulate?

Unlike default non-userq GFX VMs (where vm->need_tlb_fence is false and
flushes coalesce via tlb_seq at the next CS), amdgpu_vm_make_compute()
sets vm->need_tlb_fence =3D true.  Passing flush_tlb =3D true on every
iteration here queues a separate amdgpu_tlb_fence_work() item on system_wq
per mapping, each executing an all-hub KIQ or MMIO PASID TLB invalidation
with no coalescing.

Under memory pressure during eviction restore, kmalloc failure in
amdgpu_vm_tlb_fence_create() falls back to synchronous dma_fence_wait()
and inline amdgpu_gmc_flush_gpu_tlb_pasid() per mapping while holding
process_info->lock and all BO and PD dma_resv locks.  Coalescing the TLB
invalidation across the vm->freed loop (while still flushing on mid-loop
error) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213223446.6843=
91-1-amir.shetaia@amd.com?part=3D1
