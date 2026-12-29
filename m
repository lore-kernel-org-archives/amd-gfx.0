Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD3D606A335
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 20:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=miUqvvjR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1990310F893;
	Tue, 29 Dec 2026 20:38:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4585610F8F8
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 20:37:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2EF5A43203;
 Tue, 29 Dec 2026 20:37:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F118E1F000D9;
 Tue, 29 Dec 2026 20:36:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798576620;
 bh=R2/1RLuzvHMaOoCkqDktMnjf48dC5wpg4r91b6GZ63I=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=miUqvvjRO6qVCuCed204ygAZ5hjFlYHdeSdjsgJ5qTXG3iWH8lRpotQxzz0aQcvlP
 JaJUNpSgx2Jsjo10eXmw37nOqW5EcVIVSQTWQtCg3L307Q2uoLEoX0FJHCc4aKCFBW
 2SQWoi8MqjIbgIWWfBgmbFFycddadURrPFZ7K6H25D1HvZnJ7EKagECYYMJ0RetUaY
 m1IR4i1Yr0SWVZCS3eiRLjCVg2mIn1ATm9k/sj7voxm7ytH2GUlsYcciPAZYSFdHuU
 Fiu6iFIBmLXCNjLcrn6twU5qNOujw7Qx51/u32ZVOlSLW17MTIJFIaXYmETFARJVTE
 rNtuSzuO35g8Q==
Message-ID: <sashiko-outbox-292069@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: clear freed PTEs before updating mappings
 in restore paths
To: "Gang Ba" <gang.ba@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261229202253.79181-1-gang.ba@amd.com>
References: <20261229202253.79181-1-gang.ba@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 20:36:59 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/amdgpu: amdgpu_vm_clear_freed() clobbers individual BO PTEs
  in userq
- [High] drm/amdgpu: KFD restore drops amdgpu_vm_clear_freed() and TLB
  flush fences
- [High] drm/amdgpu: userq restore drops amdgpu_vm_clear_freed() and TLB
  flush fences
- [High] drm/amdgpu: dropped clear_freed and TLB fences in userq restore
- [High] drm/amdgpu: missing amdgpu_vm_ready() check before clear_freed
--

commit 2ab03d8cade5ebcbd78278e1d125f25741966607
Author: Gang Ba <gang.ba@amd.com>

drm/amdgpu: clear freed PTEs before updating mappings in restore paths

This commit calls amdgpu_vm_clear_freed() before PTE updates in
amdgpu_amdkfd_gpuvm_restore_process_bos() and
amdgpu_userq_vm_validate_and_restore_queue() so deferred unmaps in
vm->freed are cleared before new mappings are written.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> index ab9ecc092b230..11216e3b1c720 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> @@ -3087,6 +3087,25 @@ int amdgpu_amdkfd_gpuvm_restore_process_bos(void *=
info, struct dma_fence __rcu *
>  		goto validate_map_fail;
>  	}
> =20
> +	/*
> +	 * Clear any pending freed mappings BEFORE updating PTEs.
> +	 * This prevents clobbering newly written PTEs if a VA is reused,
> +	 * and ensures stale entries are cleared before queues resume.
> +	 */
> +	list_for_each_entry(peer_vm, &process_info->vm_list_head,
> +			vm_list_node) {
> +		struct amdgpu_device *adev =3D amdgpu_ttm_adev(
> +			peer_vm->root.bo->tbo.bdev);
> +
> +		ret =3D amdgpu_vm_clear_freed(adev, peer_vm, NULL);
> +		if (ret) {
> +			dev_dbg(adev->dev,
> +				"Memory eviction: clear freed failed, pid %8d. Try again.\n",
> +				pid_nr(process_info->pid));
> +			goto validate_map_fail;
> +		}
> +	}

[Severity: High]
Can KFD queues resume here before the SDMA PTE clear and PASID TLB
invalidation finish?

Passing NULL drops the SDMA clear fence instead of updating
peer_vm->last_update, while amdgpu_vm_tlb_flush() queues PASID TLB
invalidation asynchronously behind peer_vm->last_tlb_inv.

Neither fence is waited on before amdgpu_sync_wait(): vm_update_pds() only
syncs peer_vm->last_update, and process_sync_pds_resv() ->
amdgpu_sync_resv() skips DMA_RESV_USAGE_BOOKKEEP fences on the root PD BO.

When a BO was closed while !amdgpu_vm_ready(peer_vm) and no later KFD BO
or PDE update touches that VM, kfd_process_restore_queues() can resume
queues with stale PTEs or TLB entries pointing to freed pages, causing a
GPU use-after-free.

Capturing the clear fence into &peer_vm->last_update and syncing
peer_vm->last_tlb_inv into sync_obj before amdgpu_sync_wait() would wait
for both.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_userq.c
> index 783459f1c8414..42c93681d681a 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> @@ -1193,6 +1193,14 @@ amdgpu_userq_vm_validate_and_restore_queue(struct =
amdgpu_userq_mgr *uq_mgr)
>  		invalidated =3D false;
>  	}
> =20
> +	/*
> +	 * Clear any pending freed mappings BEFORE updating PTEs.
> +	 * This prevents clobbering newly written PTEs if a VA is reused.
> +	 */
> +	ret =3D amdgpu_vm_clear_freed(adev, vm, NULL);
> +	if (ret)
> +		goto unlock_all;
> +
>  	ret =3D amdgpu_vm_handle_moved(adev, vm, NULL);
>  	if (ret)
>  		goto unlock_all;

[Severity: High]
Does calling amdgpu_vm_clear_freed() here clobber the PTEs that
amdgpu_userq_bo_validate() already wrote for individual BOs?

Inside the drm_exec_until_all_locked loop above,
amdgpu_userq_bo_validate() validates each BO on vm->individual.needs_update
and writes its PTEs immediately via amdgpu_vm_bo_update(), moving bo_va to
vm->individual.idle.

If BO1 was unmapped while !amdgpu_vm_ready(vm) and an individual BO2 was
mapped at the same VA, amdgpu_userq_bo_validate() writes BO2's valid PTEs
first and amdgpu_vm_clear_freed() then zeroes them.  Because BO2 is
already on vm->individual.idle, amdgpu_vm_handle_moved() will not rewrite
them, leaving BO2 unmapped when queues resume.

Running amdgpu_vm_clear_freed() right after amdgpu_vm_validate() and
before amdgpu_userq_bo_validate() would clear stale entries before any
PTEs are written.

[Severity: High]
Will amdgpu_userq_restore_all() resume userqueues before this
amdgpu_vm_clear_freed() and its PASID TLB flush complete?

Passing NULL discards the SDMA PTE-clear fence instead of updating
vm->last_update, and because userq VMs set vm->need_tlb_fence,
amdgpu_vm_tlb_flush() schedules PASID TLB invalidation asynchronously on
system_wq behind vm->last_tlb_inv.

Before amdgpu_userq_restore_all(), this function waits on
bo_va->last_pt_update, fpriv->prt_va->last_pt_update, and vm->last_update,
but never on vm->last_tlb_inv.  If no subsequent always-valid BO or dirty
PDE updates vm->last_update, neither the SDMA clear nor the TLB flush is
waited on, allowing resumed queues to hit freed pages (GPU use-after-free).

Passing &vm->last_update to amdgpu_vm_clear_freed() and waiting on
vm->last_tlb_inv before restoring queues would prevent this.

[Severity: High]
Can resumed userqueues access freed physical pages through stale PTEs or
cached TLB entries after amdgpu_gem_object_close()?

When a BO is closed while !amdgpu_vm_ready(vm), amdgpu_gem_object_close()
defers the unmap to vm->freed and lets the BO's pages be freed and
reallocated before restore runs.  Here, amdgpu_vm_clear_freed(..., NULL)
drops the SDMA clear fence (attached only as DMA_RESV_USAGE_BOOKKEEP on
the root PD BO) and queues async TLB work into vm->last_tlb_inv.

Because amdgpu_userq_restore_all() -> mes_userq_map() maps queues directly
via MES without flushing the GPU TLB and this function never waits on
vm->last_tlb_inv or the dropped clear fence, shaders can read or write
pages already reallocated to another process.

[Severity: High]
Can calling amdgpu_vm_clear_freed() without checking amdgpu_vm_ready(vm)
deadlock process teardown on SIGKILL?

Unlike callers such as unmap_bo_from_gpuvm() and
amdgpu_gem_object_close(), neither this call nor the new call in
amdgpu_amdkfd_gpuvm_restore_process_bos() checks amdgpu_vm_ready().  On
SIGKILL, amdgpu_flush() kills vm->delayed before amdgpu_drm_release():

CPU0 (SIGKILL exit)               CPU1 (resume_work)
filp_close() -> amdgpu_flush()
  drm_sched_entity_kill(delayed)
    vm->delayed.stopped =3D true
                                  amdgpu_userq_restore_worker()
                                    ...
                                    amdgpu_vm_clear_freed()
                                      drm_sched_rq_add_entity()
                                        <-- stopped, fence stranded
                                    amdgpu_vm_update_pdes()
                                      <-- strands vm->last_update
                                    dma_fence_wait(vm->last_update)
                                      <-- blocks forever
amdgpu_drm_release()
  cancel_delayed_work_sync(...)   <-- blocks forever on CPU1

Pushing to the stopped vm->delayed entity strands the fence, wedging
amdgpu_tlb_fence_work() on system_wq and deadlocking amdgpu_drm_release()
in D state before amdgpu_vm_fini() can run.  Checking amdgpu_vm_ready()
before both amdgpu_vm_clear_freed() calls would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229202253.7918=
1-1-gang.ba@amd.com?part=3D1
