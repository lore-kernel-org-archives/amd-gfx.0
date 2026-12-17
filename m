Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC64C606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 19:36:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9z6mgoR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4DF2710E606;
	Thu, 17 Dec 2026 19:36:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B45010E606
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 19:36:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CA03B407B5;
 Thu, 17 Dec 2026 19:36:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98F091F000D9;
 Thu, 17 Dec 2026 19:36:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797536176;
 bh=sswB9yT95hjEf7O/FEKf46IZ+QEPNRwZaefkcI+9JIQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=k9z6mgoR1Md7QwtH2LYeiLgFu2fEfSPA69pkfqZYtZx84Hl/kqqdHXWpR7fWCufbz
 apyZg9p1qjAorayNV3Jky233R0/iwK4rNSUQkiDgJMpcXZbM2Y6zycfaLS1/Zl9f13
 1tGHaJtVzj5DCt5dgIbFDdNbb02W4mqHsKbCA/BBh/4jkoVw2yICQGZibXGafeToYm
 kkU4oZFjyDW/7pS7IScumTyMwtVwO4GXTuMeS5vFxBzl9KspNiiVv2SWy6eY9Hwuvl
 uOXEgKnJSCj23r6wT9V95IdEq4L8tBacWs3xTrz+RBjpF9EEvkF9A5ORfQVNz9VDm1
 xvTrMOMVWNcSQ==
Message-ID: <sashiko-outbox-276057@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: clear freed PTEs in restore path before
 queues resume
To: "Gang Ba" <gang.ba@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217191431.102360-1-gang.ba@amd.com>
References: <20261217191431.102360-1-gang.ba@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 19:36:16 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Critical] drm/amdgpu: skipping clear_freed on unready VMs deadlocks
  or leaks stale PTEs
- [High] drm/amdgpu: restore clear_freed clobbers reused KFD VA PTEs
- [Medium] drm/amdgpu: KFD restore syncs last_tlb_inv before PTE updates
- [Medium] drm/amdgpu: clear_fence leak on goto free_ranges in userq
  restore
- [Medium] drm/amdgpu: amdgpu_gem_object_close() orphans eviction fence
  on !vm_ready
- [Medium] drm/amdgpu: clear_fence reset before amdgpu_vm_clear_freed()
  on retry
--

commit b4b886620b1714cf26f5ef40acf9d5e49f11eda2
Author: Gang Ba <gang.ba@amd.com>

drm/amdgpu: clear freed PTEs in restore path before queues resume

This patch adds amdgpu_vm_clear_freed() calls and TLB fence waits to the
KFD and userqueue restore paths, and moves amdgpu_evf_mgr_detach_fence()
after the amdgpu_vm_ready() check in amdgpu_gem_object_close().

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
Can continuing when amdgpu_vm_ready() is false deadlock on stopped
scheduler entities or resume queues with stale PTEs still on vm->freed?

process_validate_vms() has already called amdgpu_vm_validate(), clearing
vm->evicting and draining vm->kernel.evicted.  The only remaining cause
for !amdgpu_vm_ready() is a permanently stopped entity (for example when
a peer process sharing the DRM fd exits via SIGKILL and amdgpu_flush() ->
amdgpu_vm_wait_idle() -> drm_sched_entity_kill() sets entity->stopped).

Because the function does not abort restore, two failure modes follow:

On CPU-updated VMs, or SDMA VMs with no dirty BO or PD updates pending,
restore returns 0 and kfd_process_restore_queues() resumes queues while
vm->freed still holds stale PTEs pointing to freed pages, allowing
cross-user GPU memory use-after-free.

On SDMA-updated VMs with any subsequent PTE or PD update (such as
update_gpuvm_pte(), amdgpu_vm_handle_moved(), or process_update_pds()),
jobs are pushed to the stopped vm->delayed entity.
drm_sched_rq_add_entity() drops them without scheduling, so
amdgpu_sync_wait(&sync_obj, false) deadlocks permanently while holding
all BO reservation locks.

amdgpu_userq_vm_validate_and_restore_queue() has the same problem when
it skips amdgpu_vm_clear_freed() under if (amdgpu_vm_ready(vm)) after
amdgpu_vm_validate() and falls through to BO/PD updates and
amdgpu_userq_restore_all().

> +
> +		ret =3D amdgpu_vm_clear_freed(adev, peer_vm, &clear_fence);

[Severity: High]
Can this amdgpu_vm_clear_freed() call zero out valid PTEs for an active
KFD BO that reused a virtual address?

Suppose BO1 at VA X is unmapped while !amdgpu_vm_ready(avm), leaving its
mapping on avm->freed.  BO2 is then mapped at VA X via
amdgpu_amdkfd_gpuvm_map_memory_to_gpu(), which writes BO2's PTEs without
draining avm->freed first, leaving BO2 with moved =3D=3D false,
cleared =3D=3D false, and an empty invalids list.

When a later eviction runs amdgpu_amdkfd_gpuvm_restore_process_bos()
while BO2 stays resident, amdgpu_vm_clear_freed() zeroes the hardware
PTEs at VA X.  The subsequent update_gpuvm_pte() -> amdgpu_vm_bo_update()
then skips BO2 because nothing marks it dirty, leaving VA X permanently
unmapped and causing GPU VM page faults.

[ ... ]

> +		/* Also sync the TLB invalidation fence */
> +		ret =3D amdgpu_sync_fence(&sync_obj, peer_vm->last_tlb_inv, GFP_KERNEL=
);
> +		if (ret)
> +			goto validate_map_fail;
> +	}

[Severity: Medium]
Does syncing peer_vm->last_tlb_inv here miss TLB invalidation fences
created by the PTE updates that follow?

update_gpuvm_pte(), amdgpu_vm_bo_update(), and amdgpu_vm_handle_moved()
all run after this loop.  Whenever any of them triggers
amdgpu_vm_tlb_flush() (such as for a moved BO), peer_vm->last_tlb_inv is
replaced with a new fence attached with DMA_RESV_USAGE_BOOKKEEP.

Because process_sync_pds_resv() -> amdgpu_sync_resv() only iterates
DMA_RESV_USAGE_READ fences, that newer last_tlb_inv is never waited on
before queues resume.  Syncing peer_vm->last_tlb_inv after the PTE
update loops avoids this.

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

[Severity: Medium]
Does moving amdgpu_evf_mgr_detach_fence() below the amdgpu_vm_ready()
check leave an unsignaled eviction fence orphaned on bo->tbo.base.resv?

When a sibling process sharing the DRM fd exits via SIGKILL,
amdgpu_flush() -> amdgpu_vm_wait_idle() -> drm_sched_entity_kill() marks
the VM entities stopped while the surviving process keeps fpriv and its
userqueues alive.  Closing a non-always-valid GEM handle then runs
amdgpu_vm_bo_del() and jumps to out_unlock without detaching the fence.

On a shared or PRIME BO still open in another process, any later move or
wait triggers amdgpu_eviction_fence_suspend_worker() and spuriously
evicts all userqueues in the surviving VM for a BO it already closed.

Leaving the fence attached also does not keep queues stopped until PTEs
are cleared: during normal VM eviction ev_fence is already signaled, and
with stopped entities ttm_bo_release() signals ev_fence and schedules
resume_work, which skips amdgpu_vm_clear_freed() because
amdgpu_vm_ready() is still false and resumes the queues anyway.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_userq.c
> index 902be400d2b7e..841ff78943646 100644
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

[Severity: Medium]
Does resetting clear_fence to NULL before amdgpu_vm_clear_freed() discard
the pass-1 SDMA clear fence on retry?

On pass 1, amdgpu_vm_clear_freed() drains vm->freed and attaches the
SDMA clear fence to vm->root.bo only with DMA_RESV_USAGE_BOOKKEEP (not
vm->last_update).  On a drm_exec contention retry or userptr retry_lock,
vm->freed is empty, so nulling clear_fence before amdgpu_vm_clear_freed()
drops the pass-1 fence because amdgpu_vm_clear_freed() returns 0 without
modifying *fence.

userq resume_work                      AMDKFD_IOC_ACQUIRE_VM
pass 1:
  amdgpu_vm_clear_freed(&clear_fence)
  drm_exec_fini(&exec)  /* retry */
                                       amdgpu_vm_make_compute()
                                         wait(vm->last_update)
                                         update_funcs =3D cpu_funcs
pass 2:
  dma_fence_put(clear_fence)
  clear_fence =3D NULL
  amdgpu_vm_clear_freed()  /* empty */
  amdgpu_vm_handle_moved() /* CPU */
    last_tlb_inv =3D stub-based fence
  /* skips clear_fence wait */
  amdgpu_userq_restore_all()  <-- resumes before SDMA clear finishes

On a large-BAR GPU where amdgpu_vm_make_compute() switches to CPU
updates, a pass-2 CPU update overwrites vm->last_tlb_inv with a
stub-dependent fence, allowing userqueues to resume before the pass-1
SDMA clear completes.  Removing the explicit dma_fence_put(clear_fence)
and clear_fence =3D NULL preserves clear_fence across retries, since
amdgpu_vm_clear_freed() already puts the old *fence when replacing it.

[ ... ]

> @@ -1260,6 +1283,7 @@ amdgpu_userq_vm_validate_and_restore_queue(struct a=
mdgpu_userq_mgr *uq_mgr)
>  	ret =3D amdgpu_userq_restore_all(uq_mgr);
> =20
>  unlock_all:
> +	dma_fence_put(clear_fence);
>  	drm_exec_fini(&exec);
>  free_ranges:

[Severity: Medium]
Does this leak clear_fence when amdgpu_ttm_tt_get_user_pages() fails?

When new_addition is true, the userptr path calls drm_exec_fini(&exec)
and jumps directly to free_ranges on error, bypassing
dma_fence_put(clear_fence) under unlock_all.  Moving
dma_fence_put(clear_fence) under free_ranges avoids the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217191431.1023=
60-1-gang.ba@amd.com?part=3D1
