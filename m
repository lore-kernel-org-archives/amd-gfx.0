Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD992606A32D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 21:49:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aMNHkeCY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7FA8C10F6CC;
	Mon,  7 Dec 2026 21:49:43 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA59210F6CC
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 21:49:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DA36660CA9;
 Mon,  7 Dec 2026 21:49:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 778611F00936;
 Mon,  7 Dec 2026 21:49:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796680176;
 bh=j3uAX9CNCKBMr/XCxWKT5EHtz8KsOQOCxW/Mkla5sBc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=aMNHkeCYPVOFQcYq4AB6gPJArE0jCkuRBn1sUczPbGiILStjxFC1rHwtd5mEtODfS
 DbCWXUcRHLjrexQAKpVPwaTq5uIQaFClz3z0psWWuYQB/IZzqPMiKe8a+kWi6Jux67
 Xexm+oTyCT1zFDfKFxOEoxQ1jU94wHVo4emFIanhJbt4VlGa2ukBWyDK+pTWE35GsA
 CuvFrwLVEUywDegJxWzxE7n6K9enrnp08l1+yIjCNemQI+HWnt965uPDaaTVgZZ46F
 01ab8+j3fvi8kU9lZz06nU+M6Unmnm2zBJ+G50yKUY6dUS//kJ/M/Nr7NIai+DkEUM
 oOD8RfjsK6I9Q==
Message-ID: <sashiko-outbox-255206@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: drain AMDGPU_CS when KFD drops a userptr
 mapping
To: "Yongqiang Sun" <Yongqiang.Sun@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261207211955.1214731-1-Yongqiang.Sun@amd.com>
References: <20261207211955.1214731-1-Yongqiang.Sun@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:49:36 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 19 potential
issues to consider:
- [Critical] drm/amdgpu: use-after-free of process_info in
  amdgpu_amdkfd_cs_drain_workfn()
- [Critical] drm/amdgpu: unlocked dma_resv_for_each_fence() in
  amdgpu_vm_wait_cs_fences()
- [Critical] drm/amdgpu: AB-BA deadlocks between amdgpu_vm_block_cs()
  and amdgpu_cs_ioctl()
- [Critical] drm/amdgpu: UAF of struct amdgpu_vm in
  amdgpu_amdkfd_cs_drain()
- [High] drm/amdgpu: unlocked bo_va->valids/invalids splice in userptr
  CS drain
- [High] drm/amdgpu: direct reclaim allowed in amdgpu_amdkfd_cs_drain()
  MMU notifier
- [High] drm/amdgpu: conflicting types build error for
  amdgpu_amdkfd_cs_drain()
- [High] drm/amdgpu: AMDGPU_KFD_CS_INVAL_MAX=3D16 skips VMs beyond 16th
  GPU instance
- [High] drm/amdgpu: amdgpu_amdkfd_cs_drain() passes physical xcc_mask
  to TLB flush
- [High] drm/amdkfd: svm_range_invalidate_cs() breaks GPU_ALWAYS_MAPPED
  restore
- [High] drm/amdgpu: amdgpu_amdkfd_invalidate_cs_userptr() defers drain
  asynchronously
- [Medium] drm/amdgpu: userptr fallback clears PTEs on unrelated VMs
- [Medium] drm/amdgpu: unconditional SDMA PTE clears and TLB flushes in
  KFD notifiers
- [Medium] drm/amdgpu: userptr fallback drains PTEs and TLBs on
  suspended GPUs
- [Medium] drm/amdgpu: cs_ticket->invalidated checked before gang
  GFP_KERNEL allocs
- [Medium] drm/amdgpu: unconditional cs_lock and wake_up_all() on every
  AMDGPU_CS ioctl
- [Medium] drm/amdgpu: unconditional all_hub flush regresses KFD TLB
  flush latency
- [Low] drm/amdkfd: detached svm_range_evict() kernel-doc comment in
  kfd_svm.c
- [Low] drm/amdgpu: missing parameter docs in new amdgpu_vm.c kernel-doc
  blocks
--

commit 13f77d54356692bd956b152bd211269a22f72d19
Author: Yongqiang Sun <Yongqiang.Sun@amd.com>

drm/amdgpu: drain AMDGPU_CS when KFD drops a userptr mapping

This commit adds per-VM command-submission gating so KFD userptr and SVM
MMU notifiers block new AMDGPU_CS ioctls, wait for in-flight CS fences on
the root page directory, clear the invalidated PTEs, and flush all hubs
before returning.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> index b5e9647911827..f28b9a019dae3 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> @@ -67,6 +67,9 @@ static const char * const domain_bit_to_string[] =3D {
>  #define domain_string(domain) domain_bit_to_string[ffs(domain)-1]
> =20
>  static void amdgpu_amdkfd_restore_userptr_worker(struct work_struct *wor=
k);
> +static void amdgpu_amdkfd_cs_drain_workfn(struct work_struct *work);
> +static void amdgpu_amdkfd_cs_drain(struct amdgpu_kfd_cs_inval *invals,
> +				   unsigned int n);

[Severity: High]
Does this forward declaration cause a conflicting-types build error?

struct amdgpu_kfd_cs_inval is not declared anywhere before this prototype,
so C gives it function-prototype scope, making it a distinct type from the
file-scope struct amdgpu_kfd_cs_inval defined later.  Forward-declaring
struct amdgpu_kfd_cs_inval; at file scope avoids the build failure.

[ ... ]

> @@ -2538,20 +2543,237 @@ int amdgpu_amdkfd_gpuvm_export_dmabuf(struct kgd=
_mem *mem,
>  	return ret;
>  }
> =20
> +/*
> + * One slot per VM. A process does not have more VMs than GPUs it has
> + * opened; 16 covers that. Ranges on the same VM are merged.
> + */
> +#define AMDGPU_KFD_CS_INVAL_MAX 16

[ ... ]

> +	if (*n =3D=3D AMDGPU_KFD_CS_INVAL_MAX) {
> +		pr_warn_once("KFD: CS invalidation ran out of VM slots\n");
> +		return false;
> +	}

[Severity: High]
Can AMDGPU_KFD_CS_INVAL_MAX being 16 skip VMs on systems with more than 16
GPU instances or partitions?

KFD supports up to MAX_GPU_INSTANCE (64) GPUs per process (for example,
eight MI300X GPUs in CPX mode exposing 64 partitions), and kfd_svm.c uses
MAX_GPU_INSTANCE for its bitmap.  When a process attaches more than 16 VMs,
amdgpu_kfd_cs_inval_add() drops the remaining VMs, leaving their stale PTEs
valid for AMDGPU_CS jobs after host pages are freed.

[ ... ]

> +	if (mutex_trylock(&mem->lock)) {
> +		list_for_each_entry(entry, &mem->attachments, list) {
> +			if (!entry->is_mapped || !entry->bo_va)
> +				continue;
> +			/*
> +			 * The mapping stays on the bo_va, but not on valids.
> +			 * Restore's amdgpu_vm_bo_update rewrites it. A later
> +			 * AMDGPU_CS does not, because the BO is not moved.
> +			 */
> +			list_splice_init(&entry->bo_va->valids,
> +					 &entry->bo_va->invalids);

[Severity: High]
Is it safe to splice bo_va->valids into bo_va->invalids without holding the
VM root page-directory reservation lock?

Here (and in amdgpu_amdkfd_cs_drain_workfn()), list_splice_init() runs
without reserving vm->root.bo and before amdgpu_vm_block_cs().
validate_invalid_user_pages() holds pi->lock and the PD reservation without
mem->lock, and concurrent AMDGPU_CS (amdgpu_vm_handle_moved() ->
amdgpu_vm_bo_update()) holds only the PD reservation; both traverse and
splice the same lists, which can corrupt the list pointers or let restore
write stale PTEs.

> +	} else if (mutex_trylock(&pi->lock)) {
> +		struct amdgpu_vm *vm;
> +
> +		/* Attachments are busy. Record the same span on every VM. */
> +		list_for_each_entry(vm, &pi->vm_list_head, vm_list_node) {
> +			if (!amdgpu_kfd_cs_inval_add(invals, &n, vm,
> +						    start, last))
> +				break;
> +		}
> +		mutex_unlock(&pi->lock);

[Severity: Critical]
Can the raw vm pointers collected from pi->vm_list_head be freed before
amdgpu_amdkfd_cs_drain() finishes using them?

pi->lock is dropped right after populating invals[], with no reference
keeping the VMs or their drm_file alive.  If a concurrent
kfd_ioctl_acquire_vm() fails after publishing avm1 on pi->vm_list_head,
closing the DRM fd frees struct amdgpu_fpriv while the drain is still
running:

CPU0                                CPU1
----                                ----
kfd_ioctl_acquire_vm()
  kfd_process_device_init_vm()
    amdgpu_amdkfd_gpuvm_acquire_process_vm()
      list_add(&avm1->vm_list_node, &pi->vm_list_head)
                                    amdgpu_amdkfd_invalidate_cs_userptr()
                                      mutex_trylock(&pi->lock)
                                      invals[1].vm =3D avm1
                                      mutex_unlock(&pi->lock)
    kfd_process_device_reserve_ib_mem() -> -ENOMEM
    amdgpu_amdkfd_gpuvm_destroy_cb(avm1)
      list_del(&avm1->vm_list_node)
  fput(drm_file1)
close(drm_fd1)
  amdgpu_driver_postclose_kms()
    amdgpu_vm_fini(avm1)
    kfree(fpriv1)
                                    amdgpu_amdkfd_cs_drain(invals, n)
                                      amdgpu_vm_block_cs(avm1)
                                        <-- use-after-free

[Severity: Medium]
Can this fallback wipe PTEs belonging to unrelated mappings on other GPUs'
VMs?

Callers such as amdgpu_amdkfd_gpuvm_unmap_memory_from_gpu() hold mem->lock
without pi->lock, so a concurrent MMU notifier enters this branch and
clears [start, last] on every VM in pi->vm_list_head.  Because GPU virtual
address spaces are per-VM, another GPU can have an unrelated BO mapped at
that address, and validate_invalid_user_pages() will never restore its
cleared PTEs.

[Severity: Medium]
Can this fallback also submit PTE updates and TLB flushes to a
runtime-suspended GPU?

kfd_process_device_init_vm() inserts the VM into pi->vm_list_head without
calling kfd_process_device_runtime_get(), so an acquired but unbound GPU
can autosuspend.  When this branch collects every VM on pi->vm_list_head,
amdgpu_amdkfd_cs_drain() invokes amdgpu_vm_update_range() and
amdgpu_vm_flush_compute_tlb() on that device without a runtime PM
reference.

> +	} else {
> +		/*
> +		 * map_memory_to_gpu() holds both locks, so this notifier cannot
> +		 * drain here. Keep the BO alive and drain from a worker that can
> +		 * sleep. schedule_work() returns false when it is already queued.
> +		 */
> +		drm_gem_object_get(&mem->bo->tbo.base);
> +		if (!schedule_work(&mem->cs_drain_work))
> +			drm_gem_object_put(&mem->bo->tbo.base);
> +		return;
> +	}

[Severity: High]
Does deferring the drain to a workqueue violate the
mmu_interval_notifier_ops.invalidate contract?

Returning here lets the MM subsystem unmap and reuse the physical pages
while GPU PTEs are still valid and AMDGPU_CS jobs are still running.  This
path is reachable whenever a user calls AMDKFD_IOC_MAP_MEMORY_TO_GPU on an
already-mapped BO (holding both pi->lock and mem->lock), or whenever a
worker holding pi->lock (such as amdgpu_amdkfd_restore_userptr_worker())
overlaps with an ioctl holding mem->lock (such as
amdgpu_amdkfd_gpuvm_unmap_memory_from_gpu()).  Protecting pi->vm_list_head
with a reclaim-safe lock would allow draining synchronously instead.

[ ... ]

> +	/*
> +	 * amdgpu_vm_update_range() allocates with GFP_KERNEL, and this runs
> +	 * in MMU notifier context. Keep reclaim from recursing into FS code.
> +	 */
> +	nofs_flags =3D memalloc_nofs_save();
> +	for (i =3D 0; i < n; i++) {
> +		struct amdgpu_vm *vm =3D invals[i].vm;
> +		struct amdgpu_device *adev =3D
> +			amdgpu_ttm_adev(vm->root.bo->tbo.bdev);
> +		struct dma_fence *fence =3D NULL;
> +		u32 xcc_mask =3D adev->gfx.xcc_mask ? adev->gfx.xcc_mask : 1;
> +		int r;
> +
> +		r =3D amdgpu_vm_update_range(adev, vm, false, true, true, false,
> +					   NULL, invals[i].start, invals[i].last,
> +					   adev->gmc.init_pte_flags, 0, 0, NULL,
> +					   NULL, &fence);
> +		if (r) {
> +			/* The old translation may still be valid on this VM. */
> +			pr_err("KFD: CS drain could not clear PTEs, pasid %u range 0x%llx-0x%=
llx: %d\n",
> +			       vm->pasid, invals[i].start, invals[i].last, r);
> +			continue;
> +		}
> +		if (fence) {
> +			dma_fence_wait(fence, false);
> +			dma_fence_put(fence);
> +		}
> +		amdgpu_vm_flush_compute_tlb(adev, vm, TLB_FLUSH_HEAVYWEIGHT,
> +					    xcc_mask);
> +	}
> +	memalloc_nofs_restore(nofs_flags);

[Severity: High]
Does memalloc_nofs_save() still allow direct reclaim inside this MMU
notifier?

memalloc_nofs_save() only clears __GFP_FS, leaving __GFP_DIRECT_RECLAIM
enabled, while amdgpu_vm_update_range() allocates tlb_cb with GFP_KERNEL
before amdgpu_vm_begin_critical() enables memalloc_noreclaim_save().  Under
memory pressure that allocation can recurse into MMU notifiers (and trips
lockdep on __mmu_notifier_invalidate_range_start_map in
fs_reclaim_acquire()); memalloc_noreclaim_save() is needed here instead.

[Severity: High]
Should xcc_mask be a contiguous logical XCC bitmask rather than the raw
physical adev->gfx.xcc_mask?

amdgpu_discovery_read_harvest_bit_per_ip() clears harvested physical GC
instances from adev->gfx.xcc_mask, leaving holes, whereas
amdgpu_gmc_flush_gpu_tlb_pasid_xccs() treats bit positions as logical
indices into adev->gfx.kiq[xcc] and amdgpu_gmc_flush_pasid_regs().  On
harvested multi-XCC GPUs, active logical XCCs are skipped while
out-of-range bits index uninitialized kiq slots and hit GET_INST(GC, xcc)
returning -1.  Using GENMASK(NUM_XCC(adev->gfx.xcc_mask) - 1, 0) matches
kfd_device.c.

[Severity: Medium]
Does running synchronous SDMA PTE clears and heavyweight all-hub TLB
flushes on every KFD userptr and non-XNACK/always-mapped SVM notification
regress pure-KFD workloads that never use AMDGPU_CS?

Previously, after the first eviction stopped KFD queues, subsequent
notifications were O(1) counter increments.  Now bulk munmap() or memory
reclaim over N ranges and G GPUs scales as O(N * G) synchronous GPU
round-trips even when AMDGPU_CS was never submitted on the VM, amplified by
the pi->vm_list_head fallback and the union gpus bitmap in
svm_range_invalidate_cs().

[ ... ]

> +static void amdgpu_amdkfd_cs_drain_workfn(struct work_struct *work)
> +{
> +	struct kgd_mem *mem =3D container_of(work, struct kgd_mem, cs_drain_wor=
k);
> +	struct amdkfd_process_info *pi =3D mem->process_info;
> +	struct amdgpu_bo *bo =3D mem->bo;
> +	struct amdgpu_kfd_cs_inval invals[AMDGPU_KFD_CS_INVAL_MAX];
> +	struct kfd_mem_attachment *entry;
> +	unsigned int n =3D 0;
> +	u64 start, last;
> +	bool invalid;
> +
> +	/*
> +	 * pi->lock excludes map and restore. Restore clears mem->invalid before
> +	 * it rewrites the PTEs, so the clear here cannot land after that rewri=
te.
> +	 */
> +	mutex_lock(&pi->lock);

[Severity: Critical]
Can mem->process_info already be freed when amdgpu_amdkfd_cs_drain_workfn()
runs?

Queuing cs_drain_work holds a GEM reference on mem->bo, which keeps struct
kgd_mem alive, but holds no reference on mem->process_info.
amdgpu_amdkfd_gpuvm_free_memory_of_gpu() drops its BO reference without
cancelling cs_drain_work, and when the last VM closes,
amdgpu_amdkfd_gpuvm_destroy_cb() frees process_info:

CPU0                                kworker
----                                -------
amdgpu_amdkfd_invalidate_cs_userptr()
  drm_gem_object_get(&mem->bo->tbo.base)
  schedule_work(&mem->cs_drain_work)
amdgpu_amdkfd_gpuvm_free_memory_of_gpu()
  drm_gem_object_put(&mem->bo->tbo.base)
amdgpu_amdkfd_gpuvm_destroy_cb()
  mutex_destroy(&process_info->lock)
  kfree(process_info)
                                    amdgpu_amdkfd_cs_drain_workfn()
                                      mutex_lock(&pi->lock)
                                        <-- use-after-free

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd=
/amdgpu/amdgpu_cs.c
> index 71e2b83faa12b..153f3c110df4d 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> @@ -1319,6 +1319,21 @@ static int amdgpu_cs_submit(struct amdgpu_cs_parse=
r *p,
>  	uint64_t seq;
>  	int r;
> =20
> +	/*
> +	 * A KFD notifier already started for this VM. Do not push the job:
> +	 * the page tables are being cleared and this thread is the one the
> +	 * notifier cannot wait for.
> +	 */
> +	if (p->cs_ticket) {
> +		bool abort;
> +
> +		spin_lock(&vm->cs_lock);
> +		abort =3D p->cs_ticket->invalidated;
> +		spin_unlock(&vm->cs_lock);
> +		if (abort)
> +			return -EAGAIN;
> +	}
> +
>  	for (i =3D 0; i < p->gang_size; ++i)
>  		drm_sched_job_arm(&p->jobs[i]->base);

[Severity: Medium]
Can a same-thread KFD MMU notifier still invalidate p->cs_ticket after this
check during gang submission?

Right below this check, the gang loop calls drm_sched_job_add_dependency(),
which allocates xarray entries with GFP_KERNEL.  If direct reclaim runs a
KFD notifier on current, amdgpu_vm_block_cs() sets ticket->invalidated and
does not wait for current, so amdgpu_cs_submit() pushes the invalidated
gang jobs.  Re-checking p->cs_ticket->invalidated under
p->adev->notifier_lock alongside amdgpu_hmm_range_valid() would close this.

[ ... ]

> @@ -1487,6 +1505,17 @@ int amdgpu_cs_ioctl(struct drm_device *dev, void *=
data, struct drm_file *filp)
>  	if (r)
>  		goto error_fini;
> =20
> +	/*
> +	 * Taken before the page directory is reserved and dropped only after
> +	 * that reservation is released. A KFD notifier waits for it so the
> +	 * fences are on the page directory before the page tables change.
> +	 */
> +	r =3D amdgpu_vm_cs_begin(&fpriv->vm, &ticket);
> +	if (r)
> +		goto error_fini;
> +	cs_entered =3D true;
> +	parser.cs_ticket =3D &ticket;
> +
>  	r =3D amdgpu_cs_parser_bos(&parser, data);

[Severity: Critical]
Does taking the CS ticket before amdgpu_cs_parser_bos() create ABBA
deadlocks with amdgpu_vm_block_cs()?

amdgpu_cs_parser_bos() acquires mmap_read_lock(mm) in
amdgpu_ttm_tt_get_user_pages(), waits in mmu_interval_read_begin(), and
locks vm->root.bo in amdgpu_vm_lock_pd(), while MMU notifiers sleep
uninterruptibly in amdgpu_vm_block_cs() waiting for other threads' tickets:

CPU0                                CPU1
----                                ----
amdgpu_vm_cs_begin(&fpriv->vm, ...)
                                    mmap_write_lock(mm)
mmap_read_lock(mm)
                                    amdgpu_vm_block_cs(vm)
                                      wait_event(vm->cs_idle_wq, ...)

 *** DEADLOCK ***

CPU0: amdgpu_cs_ioctl() -> amdgpu_cs_parser_bos() ->
      amdgpu_ttm_tt_get_user_pages()
CPU1: munmap() -> amdgpu_amdkfd_evict_userptr() ->
      amdgpu_amdkfd_cs_drain()

The same cycle also forms without mmap_write_lock via
mmu_interval_read_begin(), and via vm->root.bo reservation with
svm_range_validate_and_map() or amdgpu_amdkfd_gpuvm_free_memory_of_gpu().

[Severity: Medium]
Does every AMDGPU_CS ioctl, including pure graphics and media VMs that
never use KFD, need to take vm->cs_lock three times and call
wake_up_all(&vm->cs_idle_wq) unconditionally?

In amdgpu_vm_cs_end(), wake_up_all() disables local IRQs and acquires the
waitqueue spinlock even when vm->cs_blocked is zero.  Gating the ticket on
compute/KFD VMs and checking vm->cs_blocked before calling wake_up_all()
would avoid that overhead on the graphics fast path.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd=
/amdgpu/amdgpu_vm.c
> index 1a90f1b057ce8..fcff5cb2119a1 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c

[ ... ]

> +/**
> + * amdgpu_vm_cs_end - drop the ticket taken by amdgpu_vm_cs_begin()
> + *
> + * Call this only after the page-directory reservation has been dropped,=
 so a
> + * waiter can lock that reservation itself.
> + */
> +void amdgpu_vm_cs_end(struct amdgpu_vm *vm, struct amdgpu_vm_cs_ticket *=
ticket)

[Severity: Low]
The new kernel-doc blocks for amdgpu_vm_cs_end(), amdgpu_vm_block_cs(), and
amdgpu_vm_wait_cs_fences() omit parameter descriptions (@vm, and @ticket for
amdgpu_vm_cs_end()), which will produce W=3D1 scripts/kernel-doc warnings.

[ ... ]

> +void amdgpu_vm_wait_cs_fences(struct amdgpu_vm *vm)
> +{
> +	struct dma_resv *resv;
> +
> +	if (!vm->root.bo)
> +		return;
> +
> +	resv =3D vm->root.bo->tbo.base.resv;
> +	for (;;) {
> +		struct dma_resv_iter cursor;
> +		struct dma_fence *f, *found =3D NULL;
> +
> +		rcu_read_lock();
> +		dma_resv_for_each_fence(&cursor, resv, DMA_RESV_USAGE_READ, f) {
> +			dma_fence_chain_for_each(f, f) {
> +				struct dma_fence *tmp =3D dma_fence_chain_contained(f);
> +
> +				if (amdgpu_fence_is_kfd(tmp) ||
> +				    dma_fence_is_signaled(tmp))
> +					continue;
> +
> +				found =3D dma_fence_get(tmp);
> +				dma_fence_put(f);
> +				goto unlock;
> +			}
> +		}

[Severity: Critical]
Is dma_resv_for_each_fence() valid here without holding dma_resv_lock(resv)?

dma_resv_iter_first() calls dma_resv_assert_held(cursor->obj) and returns
unreferenced fence pointers without handling concurrent list replacement.
Other paths such as amdgpu_vm_update_pdes() and TTM eviction still modify
vm->root.bo->tbo.base.resv while CS is blocked, so passing the unreferenced
pointer f into dma_fence_chain_for_each() and dma_fence_get() can increment
a zero refcount and cause a use-after-free.  Using
dma_resv_for_each_fence_unlocked() (with dma_resv_iter_begin()/end())
handles unlocked RCU traversal safely.

[ ... ]

> @@ -1777,12 +1931,13 @@ int amdgpu_vm_flush_compute_tlb(struct amdgpu_dev=
ice *adev,
>  	if (atomic64_xchg(&vm->kfd_last_flushed_seq, tlb_seq) =3D=3D tlb_seq)
>  		return 0;
> =20
> -	if (adev->family =3D=3D AMDGPU_FAMILY_AI ||
> -	    adev->family =3D=3D AMDGPU_FAMILY_RV)
> -		all_hub =3D true;
> -
> +	/*
> +	 * SDMA and VCN/JPEG do not share a TLB. A command submitted with
> +	 * AMDGPU_CS can run on either, so every hub has to drop the old
> +	 * translation. Flushing a hub that was already clean is harmless.
> +	 */
>  	return amdgpu_gmc_flush_gpu_tlb_pasid_xccs(adev, vm->pasid, flush_type,
> -						   all_hub, xcc_mask);
> +						   true, xcc_mask);
>  }

[Severity: Medium]
Does unconditionally passing all_hub =3D true regress TLB flush latency on
GFX12 and GFX12.1 for all KFD callers?

Every KFD map/unmap, SVM fault/unmap, and DQM TLB flush routes through
kfd_flush_tlb() -> amdgpu_vm_flush_compute_tlb().  In
gmc_v12_0_flush_gpu_tlb_pasid() and gmc_v12_1_flush_gpu_tlb_pasid(),
setting all_hub =3D true adds one or two extra sequential synchronous MES
firmware round-trips for MMHUB even on VMs that never execute AMDGPU_CS.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/a=
mdkfd/kfd_svm.c
> index 3356894ded960..fdf3286e12523 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> @@ -2108,6 +2108,93 @@ static void svm_range_restore_work(struct work_str=
uct *work)
>   * restart to ensure to get the latest CPU pages mapping to GPU, then st=
art
>   * the queues.
>   */
> +static void svm_range_block_cs(struct kfd_process *p, unsigned long *bit=
map)

[Severity: Low]
Inserting svm_range_block_cs() and its sibling helpers here detaches the
existing svm_range_evict() kernel-doc comment from svm_range_evict(), which
will cause W=3D1 scripts/kernel-doc mismatch warnings.

[ ... ]

> +static void svm_range_invalidate_cs(struct svm_range *prange,
> +				    struct kfd_process *p,
> +				    unsigned long start, unsigned long last,
> +				    uint32_t trigger)
> +{
> +	DECLARE_BITMAP(gpus, MAX_GPU_INSTANCE);
> +	struct svm_range *pchild;
> +	unsigned long s, l;
> +
> +	bitmap_copy(gpus, prange->bitmap_mapped, MAX_GPU_INSTANCE);
> +	list_for_each_entry(pchild, &prange->child_list, child_list)
> +		bitmap_or(gpus, gpus, pchild->bitmap_mapped, MAX_GPU_INSTANCE);
> +	if (bitmap_empty(gpus, MAX_GPU_INSTANCE))
> +		return;
> +
> +	svm_range_block_cs(p, gpus);
> +	svm_range_wait_cs(p, gpus);
> +
> +	list_for_each_entry(pchild, &prange->child_list, child_list) {
> +		mutex_lock_nested(&pchild->lock, 1);
> +		s =3D max(start, pchild->start);
> +		l =3D min(last, pchild->last);
> +		if (l >=3D s)
> +			svm_range_unmap_from_gpus(pchild, s, l, gpus, trigger);
> +		mutex_unlock(&pchild->lock);
> +	}
> +
> +	s =3D max(start, prange->start);
> +	l =3D min(last, prange->last);
> +	if (l >=3D s)
> +		svm_range_unmap_from_gpus(prange, s, l, gpus, trigger);
> +
> +	svm_range_unblock_cs(p, gpus);
> +}

[Severity: High]
Does calling svm_range_unmap_from_gpus() here break restoration of
KFD_IOCTL_SVM_FLAG_GPU_ALWAYS_MAPPED ranges when XNACK is enabled?

On a full-range invalidation, svm_range_unmap_from_gpus() clears
prange->bitmap_mapped.  When svm_range_restore_work() later runs
svm_range_validate_and_map() with xnack_enabled, ctx->bitmap is built from
bitmap_mapped | bitmap_aip (plus actual_loc), so any non-AIP GPUs that were
mapped before eviction are omitted on restore (or, if both bitmap_aip and
actual_loc are empty, all of bitmap_access gets mapped instead).

Also, pchild->bitmap_mapped is read without pchild->lock, and passing the
union bitmap gpus instead of each range's own bitmap_mapped runs redundant
unmaps, TLB flushes, and spurious kfd_smi_event_unmap_from_gpu() events on
GPUs where that range was never mapped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207211955.1214=
731-1-Yongqiang.Sun@amd.com?part=3D1
