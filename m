Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D3CA606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 15:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BhVubkUb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 10EB71137A3;
	Fri, 18 Dec 2026 15:05:55 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D54BF1137A3
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 15:05:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BE93B43A2E;
 Fri, 18 Dec 2026 15:05:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FE071F000DE;
 Fri, 18 Dec 2026 15:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797606349;
 bh=xtqvUaSSqn7jhl/jNPkZImP3xexJcpeIpinz5GhYb28=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=BhVubkUbMQpsQmRx1w2n4UI1I1vm0TMcV21Xz1xSgOXifquqhKZyi6hU881u+sCdS
 lKUsVIdy3aHoV8rBad/mGZruamacu6DLb7bd4f06ivVvvE7RY0liyZmEv6JqjwYl7p
 4FbYnL/7rR5xlkeR1Z605sYGoRqRUyhjpnzU/thwzxq6+rqDG1V5mpiaXCEpfugECE
 lRreNviR6Y2H47zNAULh75495u43N1z+siKlIxKq90qn8nuowReOvdRZBPzMtJXNp5
 FBHHI2L6slWuqX6u5NBrAioBugO6crUYkb8JTzmeAZC9InwJYC3GD/bIxZbgJk2UrV
 URFakdgYxdJPQ==
Message-ID: <sashiko-outbox-277986@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: clear userptr PTEs when KFD and gfx BOs are
 invalidated
To: "Yongqiang Sun" <Yongqiang.Sun@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218144841.1514721-1-Yongqiang.Sun@amd.com>
References: <20261218144841.1514721-1-Yongqiang.Sun@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 15:05:49 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Critical] drm/amdgpu: amdgpu_hmm_invalidate() misses multi-GPU KFD
  userptr mappings
- [Critical] drm/amdgpu: skipping KFD eviction fences leaves KFD queues
  running on gfx BO
- [High] drm/amdgpu: notifier_lock mismatch in peer amdgpu_vm_bo_del()
  causes UAF
- [High] drm/amdgpu: amdgpu_hmm_wait_resv() inverts userq_mutex and
  notifier_lock
- [Medium] drm/amdgpu: commit message contradicts
  amdgpu_hmm_invalidate() behavior
- [Medium] drm/amdgpu: KFD invalidation holds device notifier_lock
  across fence waits
--

commit f0c4e2fbe7dbe7d5345440a1b9c93aeded5e2445
Author: Yongqiang Sun <Yongqiang.Sun@amd.com>

drm/amdgpu: clear userptr PTEs when KFD and gfx BOs are invalidated

This commit merges the gfx and KFD userptr MMU notifier callbacks into
amdgpu_hmm_invalidate(), sets bo->parent on KFD userptr BOs, invalidates
VM mappings for both BO types, and waits on non-KFD fences in the VM root
reservation object.

> For a gfx BO, wait for the BOOKKEEP fences on the VM root reservation,
> skipping KFD eviction fences, so that jobs already in flight finish
> before the notifier returns. Waiting on a KFD eviction fence would evict
> the process's queues again.

[Severity: Medium]
Does this paragraph accurately describe what the patch does?

amdgpu_hmm_invalidate() calls amdgpu_hmm_wait_resv(bo->parent->tbo.base.res=
v)
unconditionally for both KFD and gfx userptr BOs, not only for gfx BOs.
That is also why amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu() now takes a
reference to avm->root.bo in bo->parent for KFD userptr BOs, which is not
mentioned in the commit message.

In addition, the rationale about avoiding evicting the process's queues
again only applies to KFD BOs, where amdgpu_amdkfd_evict_userptr() just
ran.  For a gfx BO, skipping KFD eviction fences avoids evicting KFD queues
at all rather than evicting them a second time.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> index b5e9647911827..9d2e6061208d4 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> @@ -1867,8 +1867,10 @@ int amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu(
>  	}
>  	bo->kfd_bo =3D *mem;
>  	(*mem)->bo =3D bo;
> -	if (user_addr)
> +	if (user_addr) {
>  		bo->flags |=3D AMDGPU_AMDKFD_CREATE_USERPTR_BO;
> +		bo->parent =3D amdgpu_bo_ref(avm->root.bo);
> +	}

[Severity: Critical]
Does storing only the allocating VM's root BO in bo->parent miss KFD
userptr BOs that are mapped into peer GPU VMs?

When a KFD userptr BO is mapped onto a peer GPU via kfd_mem_attach(),
in-flight GFX or SDMA jobs on peer_vm are tracked on
peer_vm->root.bo->tbo.base.resv, which amdgpu_hmm_wait_resv() never waits
on.  After munmap() or madvise(MADV_DONTNEED), those peer jobs can keep
DMA reading and writing freed or reallocated host physical pages.

For KFD_MEM_ATT_USERPTR attachments (when reuse_dmamap() is false),
kfd_mem_attach() creates a separate ttm_bo_type_sg BO via
create_dmamap_sg_bo() with no MMU notifier of its own and attaches that
SG BO to peer_vm.  amdgpu_hmm_invalidate() only calls
amdgpu_vm_bo_invalidate() on mem->bo, so the peer SG BO's mappings are
never marked moved and its stale PTEs are never cleared; even if they were,
amdgpu_vm_handle_moved() checks amdgpu_ttm_tt_get_usermm() to force clearin=
g,
which is NULL on the peer SG BO.

For KFD_MEM_ATT_SHARED attachments (when reuse_dmamap() is true),
amdgpu_hmm_invalidate() locks only the allocating device's notifier_lock
rather than peer_adev->notifier_lock, leaving concurrent amdgpu_cs_submit()
calls on the peer GPU unsynchronized.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_hmm.c
> index 7badbdf2252c4..93155d715a855 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
> @@ -52,70 +52,72 @@

[ ... ]

> +static void amdgpu_hmm_wait_resv(struct dma_resv *resv)
>  {
> -	struct amdgpu_bo *bo =3D container_of(mni, struct amdgpu_bo, notifier);
> -	struct amdgpu_device *adev =3D amdgpu_ttm_adev(bo->tbo.bdev);
> -	long r;
> +	struct dma_resv_iter cursor;
> +	struct dma_fence *fence;
> =20
> -	if (!mmu_notifier_range_blockable(range))
> -		return false;
> +	dma_resv_iter_begin(&cursor, resv, DMA_RESV_USAGE_BOOKKEEP);
> =20
> -	mutex_lock(&adev->notifier_lock);
> -
> -	mmu_interval_set_seq(mni, cur_seq);
> +	dma_resv_for_each_fence_unlocked(&cursor, fence) {
> +		/* Skip KFD eviction fences: waiting on one triggers an eviction
> +		 * of the process's KFD queues, which must not happen here.
> +		 */
> +		if (to_amdgpu_amdkfd_fence(fence))
> +			continue;

[Severity: Critical]
Can skipping KFD eviction fences here leave KFD queues running with stale
PTEs when a gfx userptr BO is invalidated?

When a DRM VM is acquired by KFD via init_kfd_vm(), KFD attaches its
eviction fence to vm->root.bo->tbo.base.resv with DMA_RESV_USAGE_BOOKKEEP.
If a gfx userptr BO (bo->kfd_bo =3D=3D NULL) is created via
DRM_IOCTL_AMDGPU_GEM_USERPTR and mapped into that VM,
amdgpu_hmm_invalidate() does not call amdgpu_amdkfd_evict_userptr(), and
skipping to_amdgpu_amdkfd_fence() here prevents the eviction fence from
triggering.

Before this patch, amdgpu_hmm_invalidate_gfx() waited on all BOOKKEEP
fences via dma_resv_wait_timeout(), which evicted the KFD queues and
ensured amdgpu_amdkfd_gpuvm_restore_process_bos() cleared the moved PTEs
in amdgpu_vm_handle_moved() before resuming them.  With this regression,
running KFD queues can continue DMA reading and writing host pages after
munmap() or madvise(MADV_DONTNEED) frees them.

Skipping KFD eviction fences should only be done when bo->kfd_bo is
non-NULL and amdgpu_amdkfd_evict_userptr() has already quiesced the queues.

> =20
> -	amdgpu_vm_bo_invalidate(bo, false);
> -	r =3D dma_resv_wait_timeout(bo->parent->tbo.base.resv,
> -				  DMA_RESV_USAGE_BOOKKEEP, false,
> -				  MAX_SCHEDULE_TIMEOUT);
> -	mutex_unlock(&adev->notifier_lock);
> -	if (r <=3D 0)
> -		DRM_ERROR("(%ld) failed to wait for user bo\n", r);
> -	return true;
> +		dma_fence_wait(fence, false);
> +	}
> +	dma_resv_iter_end(&cursor);
>  }

[Severity: High]
Can waiting on a userqueue eviction fence here invert uq_mgr->userq_mutex
and adev->notifier_lock?

When userqueues are active on the VM, amdgpu_evf_mgr_attach_fence()
attaches an unsignaled amdgpu_eviction_fence to
vm->root.bo->tbo.base.resv with DMA_RESV_USAGE_BOOKKEEP.  Because
to_amdgpu_amdkfd_fence() returns NULL for that fence, dma_fence_wait()
triggers amdgpu_eviction_fence_suspend_worker(), which must take
uq_mgr->userq_mutex before signaling the fence:

CPU0                                  CPU1
----                                  ----
lock(&adev->notifier_lock)
                                      lock(&uq_mgr->userq_mutex)
dma_fence_wait(ev_fence)
  (waits for suspend_worker to
   lock &uq_mgr->userq_mutex)
                                      fs_reclaim / MMU notifier
                                        lock(&adev->notifier_lock)

 *** DEADLOCK ***

CPU0: amdgpu_hmm_invalidate() -> amdgpu_hmm_wait_resv()
CPU1: userq path -> alloc -> MMU notifier -> amdgpu_hmm_invalidate()

This directly inverts the userq_mutex -> notifier_lock ordering enforced
in amdgpu_lockdep_init() and can hang MMU invalidation and userqueue
signaling indefinitely.

[ ... ]

> +static bool amdgpu_hmm_invalidate(struct mmu_interval_notifier *mni,
> +				  const struct mmu_notifier_range *range,
> +				  unsigned long cur_seq)
>  {
>  	struct amdgpu_bo *bo =3D container_of(mni, struct amdgpu_bo, notifier);
> +	struct amdgpu_device *adev =3D amdgpu_ttm_adev(bo->tbo.bdev);
> =20
>  	if (!mmu_notifier_range_blockable(range))
>  		return false;
> =20
> -	amdgpu_amdkfd_evict_userptr(mni, cur_seq, bo->kfd_bo);
> +	if (bo->kfd_bo)
> +		amdgpu_amdkfd_evict_userptr(mni, cur_seq, bo->kfd_bo);
> +
> +	mutex_lock(&adev->notifier_lock);
> +
> +	mmu_interval_set_seq(mni, cur_seq);
> +
> +	amdgpu_vm_bo_invalidate(bo, false);

[Severity: High]
Can calling amdgpu_vm_bo_invalidate() for KFD userptr BOs race with
amdgpu_vm_bo_del() on a peer GPU and cause a use-after-free of bo_va?

When reuse_dmamap(peer_adev, bo_adev) is true, kfd_mem_attach() shares
mem->bo directly onto peer_vm and links peer_vm's amdgpu_bo_va onto
mem->bo->vm_bo while the MMU notifier is already active.  If an AQL
userptr attach fails on its second iteration, the unwind path calls
amdgpu_vm_bo_del(peer_adev, attachment[0]->bo_va), which locks
peer_adev->notifier_lock instead of bo_adev->notifier_lock before
unlinking and freeing bo_va:

CPU0                                  CPU1
kfd_mem_attach(peer_adev, ...)
  amdgpu_vm_bo_del(peer_adev, bo_va)
    lock(&peer_adev->notifier_lock)
    unlink bo_va from bo->vm_bo
    unlock(&peer_adev->notifier_lock)
                                      amdgpu_hmm_invalidate()
                                        lock(&bo_adev->notifier_lock)
                                        amdgpu_vm_bo_invalidate(bo, false)
  kfree(bo_va)
                                          bo_base->moved =3D true  <-- UAF

Because the two paths hold different notifier_lock mutexes,
amdgpu_vm_bo_invalidate() can dereference and relink a freed
struct amdgpu_bo_va onto peer_vm->individual.needs_update.

> +
> +	amdgpu_hmm_wait_resv(bo->parent->tbo.base.resv);
> +
> +	mutex_unlock(&adev->notifier_lock);

[Severity: Medium]
Will holding the device-wide adev->notifier_lock across
amdgpu_hmm_wait_resv() on every KFD userptr invalidation stall unrelated
command submissions on the GPU?

Previously, amdgpu_hmm_invalidate_hsa() only called
amdgpu_amdkfd_evict_userptr(), which returned immediately when
block_mmu_notifications was set and otherwise only took the per-process
process_info->notifier_lock without waiting on fences.

Now every KFD userptr invalidation acquires adev->notifier_lock and blocks
uninterruptibly on all non-KFD fences in avm->root.bo->tbo.base.resv
(including SDMA page-table updates, GFX jobs, and userqueue eviction
fences).  Because amdgpu_cs_submit() takes adev->notifier_lock on every
command submission across all processes sharing the GPU, unmapping or
reclaiming N KFD userptr BOs stalls unrelated processes and serializes KFD
MMU invalidations device-wide, and can also trigger repeated userqueue
evict/resume cycles if userqueues share the VM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218144841.1514=
721-1-Yongqiang.Sun@amd.com?part=3D1
