Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 982EE606A320
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 14:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXaiE5pz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 311A61129C1;
	Wed, 16 Dec 2026 14:43:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C8FB112933;
 Wed, 16 Dec 2026 14:43:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C263C40F4B;
 Wed, 16 Dec 2026 14:43:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D4501F00936;
 Wed, 16 Dec 2026 14:43:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797432198;
 bh=sIYPfYtgYP9pPVE1J+WamrXMbSTYHjiKG3xGm2fZlqs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gXaiE5pzuyVgz5TkhA5Jniu7SlnKyb2nhBTQQg94ibfsd3czxazHrjuFJAQv446hR
 UDgbyNkrji0TEn1wbYQRF4nxqpKS2l2xYztHdSjwZuf2sw4Yhfq64/eG2vPmbv4rb0
 40euo+FQR4N3W6yHvnGXqIT3BS64N/SUB9a7alx1Q2/9f/NdUG9jDYWpqyLZJV2Bvz
 q8tjbmSQ21OfwyHQaeZLBNfRKNcagJX3VtmvXneKockajijRU+oSbcy0zesQmlmvgv
 DInEZMoav2LAVF/LdXFc0yvrpEo6VlqwQ0N9kGA9tROHIsCC6Wb7iyS0NMco7J1Can
 IB+GZnWkSaWSQ==
Message-ID: <sashiko-outbox-273242@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 3/3] drm/amdgpu: signal the jobs of a failed GPU
 recovery
To: "Aaron Dyck" <aaron.p.dyck@gmail.com>, amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261216135941.1116114-4-aaron.p.dyck@gmail.com>
References: <20261216135941.1116114-1-aaron.p.dyck@gmail.com>
 <20261216135941.1116114-4-aaron.p.dyck@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 14:43:18 +0000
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] drm/amdgpu: restarting unready rings breaks subsequent recovery
  stop/start
- [High] drm/amdgpu: skipping SDMA move jobs commits uncopied BO memory
  in TTM
- [High] drm/amdgpu: skipping SDMA VRAM clear/wipe leaks VRAM and
  poisons buddy state
- [High] drm/amdgpu: skipping SDMA VM unmap jobs leaves stale GPU PTEs
  on freed pages
- [High] drm/amdgpu: amdgpu_device_resume() leaves reset_res set,
  blocking all jobs
- [Medium] drm/amdgpu: amdgpu_device_sched_resume() restarts rings when
  reset_failed
- [Medium] drm/amdgpu: drm_sched_start() called on rings stopped only by
  wqueue_stop
- [Medium] drm/amdgpu: unlocked reset_res write races with PCI error
  recovery
- [Low] drm/amdgpu: missing Fixes trailer for commit 11bb33766f66
- [Low] drm/amdgpu: missing barrier between reset_res store and
  drm_sched_start()
--

commit 3069a8a3101ddcfb0a93a80e46c6c8218ff0a1a3
Author: Aaron Dyck <aaron.p.dyck@gmail.com>

> drm/amdgpu: signal the jobs of a failed GPU recovery
>
> When a GPU recovery fails after drm_sched_stop() and before the matching
> drm_sched_start(), the jobs that drm_sched_stop() detached from their
> hardware fences stay on pending_list with unsignaled finished fences.
> Nothing signals them, so processes waiting on those fences do not return.
> For example, amdgpu_vm_fini() waits without a timeout on vm->last_unlocked
> and vm->last_tlb_flush, which can be such fences.
>
> On the failure path, set reset_res to -ENODEV for every device of the
> reset domain, then restart each scheduler that is still stopped with
> -ENODEV. drm_sched_start() then completes the detached jobs with that
> error through the normal path. The restart runs only on the failure path
> (the "if (r)" at reset_unlock), and only for schedulers that
> drm_sched_stop() left stopped. A scheduler that drm_sched_start() has
> already restarted is not started again.
>
> drm_sched_start() also resumes submission on those schedulers.
> amdgpu_job_run() checks reset_res and completes a job submitted after the
> failed recovery with -ENODEV, so the job is not run on the failed
> hardware. Jobs skipped after a failed reset, including kernel jobs such as
> buffer moves and page table updates, complete with -ENODEV without runnin=
g.
> The buffer contents and page tables those jobs would have written are not
> updated.
>
> Syncobj waits do not report fence errors, so userspace that waits through
> syncobjs sees these jobs as completed. Only DRM_AMDGPU_WAIT_CS returns the
> error.
>
> Before the schedulers restart on a successful recovery,
> amdgpu_device_sched_resume() clears reset_res. Without this, a job that
> runs between the restart and the end of that recovery fails with -ENODEV.
> The PCI error recovery path calls amdgpu_device_sched_resume() but does
> not write reset_res at its end, so without the clearing, every job would
> fail after a failed recovery followed by a successful PCI error recovery.
>
> Testing: RHEL 9 backport of this series (5.14.0-741.29.1.el9_9), not
> mainline, on a Ryzen 5 7600X (Raphael iGPU, VCN 3.1.2) with an RX 5700
> XT dGPU. A test-only patch skipped the per-ring reset, so a full MODE2
> reset ran and failed on the hardware (vcn_dec_0 ring test, -110).
> With patches 2 and 3 (8 runs, 4 of them with patch 1), 67 jobs were
> completed with -ENODEV, no second ring reset ran, and a manual
> recovery through debugfs returned -110 at once. Without this patch
> (patch 1, patch 2, or both; 12 runs), the timeout re-armed and a second
> ring reset ran against the dead VCN. 8 of the 12 runs panicked after a
> soft lockup in the reset worker; the other 4 left kworkers in D state,
> with no job skipped. With all three patches, after a suspend to RAM and
> a later successful recovery (see patch 1), a VA-API encode completed
> normally (3 of 3).
>
> The reset_res clearing in amdgpu_device_sched_resume() was tested only
> with an injected failure status on healthy hardware: in a test window,
> widened to 3000 ms, after the schedulers restarted in a successful
> recovery that followed a failed one, 50 fences were emitted on sdma0
> and no job was skipped. Without the clearing, reset_res was still -110
> and 47 jobs were skipped. In an earlier run with the skip in
> amdgpu_job_run() switched off, a job reached the dead encode ring after
> a real failed reset, vcn_enc_0.0 timed out, and a second recovery also
> failed (-110).
>
> On v7.0 the change compiles with DRM_AMD_DC on and off; it was not run
> there.
>
> Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6292
> Signed-off-by: Aaron Dyck <aaron.p.dyck@gmail.com>

[Severity: Low]
This fixes failed GPU recoveries skipping the scheduler restart after
commit 11bb33766f66 ("drm/amdgpu: refactor amdgpu_device_gpu_recover")
added an early exit when ASIC reset fails.  Should this include:

  Fixes: 11bb33766f66 ("drm/amdgpu: refactor amdgpu_device_gpu_recover")

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index 6ee158d9c94c1..f76dcf1eaf53f 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> @@ -6403,8 +6403,22 @@ static int amdgpu_device_sched_resume(struct list_=
head *device_list,
>  			      bool   job_signaled)
>  {
>  	struct amdgpu_device *tmp_adev =3D NULL;
> +	bool reset_failed =3D false;
>  	int i, r =3D 0;
> =20
> +	list_for_each_entry(tmp_adev, device_list, reset_list)
> +		if (tmp_adev->asic_reset_res)
> +			reset_failed =3D true;
> +
> +	/*
> +	 * Clear reset_res before the schedulers restart. amdgpu_job_run() fails
> +	 * new jobs while reset_res is set, so a successful recovery must clear
> +	 * the error of an earlier failed one first.
> +	 */
> +	if (!reset_failed)
> +		list_for_each_entry(tmp_adev, device_list, reset_list)
> +			atomic_set(&tmp_adev->reset_domain->reset_res, 0);
> +
>  	/* Post ASIC reset for all devs .*/
>  	list_for_each_entry(tmp_adev, device_list, reset_list) {

[Severity: Medium]
When reset_failed is true here, shouldn't amdgpu_device_sched_resume()
avoid calling drm_sched_start(&ring->sched, 0) on the failed devices?

In an XGMI hive, amdgpu_device_reinit_after_reset() records a failure in
tmp_adev->asic_reset_res and continues the loop, overwriting r with 0 if a
later device succeeds.  amdgpu_device_sched_resume() is then entered with
reset_failed true while reset_domain->reset_res is still 0 on a first
failure.

Falling through to drm_sched_start(&ring->sched, 0) restarts submission
with reset_res =3D=3D 0, dispatching IBs to failed hardware and completing
detached jobs with -ECANCELED instead of -ENODEV.  Because pause_submit is
now cleared, amdgpu_device_sched_reset_failed() later skips those rings.

[ ... ]

> +static void amdgpu_device_sched_reset_failed(struct list_head *device_li=
st)
> +{
> +	struct amdgpu_device *tmp_adev =3D NULL;
> +	int i;
> +
> +	/*
> +	 * Mark the reset domain as failed before any scheduler is restarted:
> +	 * amdgpu_job_run() then fails the jobs submitted from now on with
> +	 * -ENODEV instead of running them on the failed device. The final
> +	 * atomic_set() in amdgpu_device_gpu_recover() stores the real error.
> +	 */
> +	list_for_each_entry(tmp_adev, device_list, reset_list)
> +		atomic_set(&tmp_adev->reset_domain->reset_res, -ENODEV);

[Severity: Low]
Is a write barrier needed between atomic_set(&...->reset_res, ...) and
drm_sched_start() here and in amdgpu_device_sched_resume()?

When pending_list is empty, drm_sched_start() only takes and releases
sched->job_list_lock before WRITE_ONCE(sched->pause_submit, false).  On
weakly ordered architectures (ARM64, PowerPC, RISC-V), a store before
spin_lock() and a store after spin_unlock() are not ordered:

CPU0 (recovery)                CPU1 (submit)           CPU2 (worker)
atomic_set(&...->reset_res, -ENODEV)
drm_sched_start()
  WRITE_ONCE(pause_submit, false)
                               !drm_sched_is_stopped()
                               queue_work(work_run_job)
                                                       amdgpu_job_run()
                                                         atomic_read(...)
                                                         -> 0 <-- runs IB

In amdgpu_device_sched_resume(), the same reordering can spuriously fail a
valid job with -ENODEV.  Adding smp_wmb() before the drm_sched_start()
loop orders reset_res before pause_submit becomes false.

> +	list_for_each_entry(tmp_adev, device_list, reset_list) {
> +		for (i =3D 0; i < AMDGPU_MAX_RINGS; ++i) {
> +			struct amdgpu_ring *ring =3D tmp_adev->rings[i];
> +
> +			if (!ring || !drm_sched_is_stopped(&ring->sched))
> +				continue;
> +
> +			drm_sched_start(&ring->sched, -ENODEV);
> +		}
> +	}
> +}

[Severity: High]
Can calling drm_sched_start() on a ring with sched.ready =3D=3D false corru=
pt
sched->pending_list on the next GPU recovery?

If a ring test fails during the first recovery, amdgpu_ring_test_helper()
sets ring->sched.ready =3D false.  amdgpu_device_sched_reset_failed() then
calls drm_sched_start(&ring->sched, -ENODEV) anyway, clearing pause_submit
and restarting work_run_job and work_free_job while sched.ready stays
false.

On the next recovery, amdgpu_device_halt_activities() checks
amdgpu_ring_sched_ready(ring) and skips drm_sched_stop(), leaving those
workers active.  When that recovery succeeds, amdgpu_ring_test_helper()
sets sched.ready =3D true, amdgpu_device_sched_resume() clears reset_res so
work_run_job begins submitting jobs, and then calls drm_sched_start() on
the already-running scheduler.

drm_sched_start() walks sched->pending_list without sched->job_list_lock,
which racing with active work_run_job and work_free_job causes list
corruption, use-after-free of freed jobs, double-counted credits, and
duplicate dma_fence_add_callback() calls.

[Severity: Medium]
Can drm_sched_is_stopped() also match rings that were only paused via
drm_sched_wqueue_stop() rather than drm_sched_stop()?

On VCN 4.0.3 (vcn_v4_0_3_reset_jpeg_pre_helper()) and VCN 5.0.1, per-ring
reset pauses JPEG rings with drm_sched_wqueue_stop(), force-completes
their fences, and on ring-test failure leaves sched.ready =3D false and
pause_submit =3D true.  The already-completed jobs stay on pending_list with
non-NULL parent fences.

Fallback full recovery skips drm_sched_stop() on that ring because
sched.ready is false, and if full recovery fails,
amdgpu_device_sched_reset_failed() calls drm_sched_start() on it.
drm_sched_start() then invokes drm_sched_job_done() a second time on each
already-completed job, underflowing sched->score and hitting WARN_ON in
dma_fence_set_error() on the already-signaled finished fence.

[ ... ]

> @@ -6620,6 +6675,7 @@ int amdgpu_device_gpu_recover(struct amdgpu_device =
*adev,
>  	if (r) {
>  		amdgpu_device_clear_asic_reset_res(&device_list);
>  		amdgpu_device_display_reset_failed(&device_list);
> +		amdgpu_device_sched_reset_failed(&device_list);
>  	}
>  	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
>  	amdgpu_ras_post_reset(adev, &device_list);

[Severity: Medium]
Now that amdgpu_job_run() gates every job on reset_domain->reset_res, can
the unlocked atomic_set(&adev->reset_domain->reset_res, r) at the end of
amdgpu_device_gpu_recover() clobber a concurrent PCI error recovery?

CPU0 (gpu_recover)                       CPU1 (PCI recovery)
amdgpu_device_sched_reset_failed()
  atomic_set(&...->reset_res, -ENODEV)
amdgpu_device_recovery_put_reset_lock()
mutex_unlock(&hive->hive_lock)
                                         amdgpu_pci_resume()
                                           amdgpu_device_sched_resume()
                                             atomic_set(&...->reset_res, 0)
atomic_set(&...->reset_res, r)           <-- clobbers 0 with stale error

The same unlocked write also happens if amdgpu_device_health_check() fails
during a PCIe link freeze and jumps to end_reset without taking
reset_domain->sem.  Once overwritten, amdgpu_job_run() permanently rejects
all jobs on the recovered GPU with -ENODEV until another recovery runs.

Storing the final error r directly while holding reset_domain->sem avoids
both races.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_job.c
> index d7c1ffbf7626c..9c099f63bc63e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
> @@ -442,6 +442,14 @@ static struct dma_fence *amdgpu_job_run(struct drm_s=
ched_job *sched_job)
>  	    (job->job_run_counter && job->gang_submit))
>  		dma_fence_set_error(finished, -ECANCELED);
> =20
> +	/*
> +	 * The last GPU recovery of this reset domain failed: do not run the
> +	 * job on the failed device. The error makes the skip below complete
> +	 * the job at once.
> +	 */
> +	if (atomic_read(&adev->reset_domain->reset_res))
> +		dma_fence_set_error(finished, -ENODEV);
> +
>  	if (finished->error < 0) {
>  		dev_dbg(adev->dev, "Skip scheduling IBs in ring(%s)",
>  			ring->name);

[Severity: High]
Does skipping SDMA buffer moves here cause TTM to commit uncopied memory
and free the source VRAM?

amdgpu_ttm_set_buffer_funcs_status() returns early while
amdgpu_in_reset(adev) is true, so adev->mman.buffer_funcs_enabled stays
true after a failed recovery.  Subsequent TTM moves or evictions (such as
suspend eviction) take amdgpu_bo_move() -> amdgpu_move_blit(), which
returns 0 synchronously and hands the fence to
ttm_bo_move_accel_cleanup().

When amdgpu_job_run() skips the copy and signals the fence with -ENODEV,
TTM ignores fence->error, commits new_mem, and frees old_mem instead of
falling back to ttm_bo_move_memcpy() or failing the move, silently losing
buffer data.

[Severity: High]
Does skipping SDMA VRAM clear and wipe jobs leak prior users' VRAM to
unprivileged userspace and poison the drm_buddy cleared pool?

amdgpu_bo_create() queues an SDMA clear job for
AMDGPU_GEM_CREATE_VRAM_CLEARED allocations (set on every userspace VRAM
BO).  When amdgpu_job_run() skips it and signals the fence with -ENODEV,
ttm_bo_vm_fault_idle() only checks whether the fence is signaled, ignores
fence->error, and maps uncleared VRAM into userspace on page fault.

Likewise, amdgpu_bo_release_notify() marks
AMDGPU_GEM_CREATE_VRAM_WIPE_ON_RELEASE blocks DRM_BUDDY_CLEARED on
submission.  When the wipe job is skipped, unwiped blocks return to
drm_buddy as cleared and stay poisoned even after a later successful GPU
recovery, because amdgpu_vram_mgr_clear_reset_blocks() only runs in
amdgpu_device_resume().

[Severity: High]
Does skipping SDMA page-table unmap jobs leave valid GPU PTEs pointing at
freed VRAM or system RAM pages?

When a BO is unmapped or closed after a failed recovery,
amdgpu_vm_clear_freed() submits an SDMA PTE-clear job and immediately
frees the software mapping.  amdgpu_job_run() skips the job and signals
its fence with -ENODEV, and ttm_bo_delayed_delete() frees the backing
pages without checking fence->error, leaving the hardware PTEs intact.

After a later recovery that preserves VRAM (keeping vm->generation valid
while amdgpu_device_sched_resume() clears reset_res), or via userqueues
resumed by amdgpu_userq_post_reset() before a later reset failure,
unprivileged userspace can DMA read or write those freed pages.

[Severity: High]
Does amdgpu_device_resume() leave adev->reset_domain->reset_res set after
suspend/resume reinitializes the GPU?

During S3, S4, runtime PM, or vga_switcheroo resume, amdgpu_device_resume()
re-POSTs the ASIC, resumes all IPs, and flushes IB tests, restoring
working hardware without clearing reset_res.  Unlike before this patch,
amdgpu_job_run() then keeps failing every job with -ENODEV after a clean
suspend/resume until another GPU recovery is manually triggered.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216135941.1116=
114-1-aaron.p.dyck@gmail.com?part=3D3
