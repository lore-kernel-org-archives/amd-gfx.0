Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62212606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 11:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RyABDHjr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02F7810E7CA;
	Sun, 20 Dec 2026 11:25:44 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2400310E223;
 Sun, 20 Dec 2026 11:25:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 213ED600F4;
 Sun, 20 Dec 2026 11:25:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA2821F000D9;
 Sun, 20 Dec 2026 11:25:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797765935;
 bh=V6pp6pFeg5muFEtR0LVaStr/ETEDCZnsEg2GLmQ277c=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=RyABDHjrvlh4jIXqNL2r4+DcQB9CxHB8Pq9GMhgODfaPsnDGSOqsORRm1Sy/wUvLc
 5ti+cNJupS4cSa7/QFbfkvAAJdSVEcT6KaLfTrOSpSx5MhmZwLZJ8roh08owCC65qQ
 6CPqGIbZ20yZ4oUBg8p5JPMh4hV0gIyLARwMjETQKGwF4RR5AO0hXOlxMStUjxAipz
 Exz4ceRKl85Dy1KqFALrBpI5mL2GjMbRT+PbHg6KvjmVp38dlYhKmTai7SwVQWSJRn
 THVGyu5DIdms8073vGl7N2zPZuideuxCLVz0IqE3e0aInms8Ao+IS5ndrZN/C4ueMx
 1+reS8fj8e4IA==
Message-ID: <sashiko-outbox-280310@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 4/5] drm/amdgpu: keep user work off a device
 whose GPU recovery failed
To: "Aaron Dyck" <aaron.p.dyck@gmail.com>, amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218202232.1584120-5-aaron.p.dyck@gmail.com>
References: <20261218202232.1584120-1-aaron.p.dyck@gmail.com>
 <20261218202232.1584120-5-aaron.p.dyck@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 11:25:35 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] drm/amdgpu: pending kernel jobs deadlock unbind and shutdown
  after wedge
- [Medium] drm/amdgpu: userq and KFD paths bypass reset_res gating after
  failed reset
- [Medium] drm/amdgpu: PCIe reset failure paths omit reset_res and
  wedged handling
- [Medium] drm/amdgpu: amdgpu_device_wedged_event() advertises bus-reset
  for SR-IOV VFs
- [Medium] drm/amdgpu: unlocked reset_res store on health check races
  with PCIe recovery
- [Medium] drm/amdgpu: unlocked reset_list walk in
  amdgpu_device_wedged_event() races
- [Medium] drm/amdgpu: health check failure emits wedged event without
  halting device
- [Medium] drm/amdgpu: amdgpu_job_prepare_job() stalls user jobs after
  failed recovery
- [Medium] drm/amdgpu: SR-IOV FLR and amdgpu_job_timedout() mutually
  defer recovery
- [Medium] drm/amdgpu: health check failure after ring reset leaves
  ring->sched stopped
- [Medium] drm/amdgpu: false sharing on reset_domain->reset_res in CS
  and job run
- [Medium] drm/amdgpu: userq and KFD hang workers ignore
  reset_domain->reset_res
- [Low] drm/amdgpu: amdgpu_device_wedged_event() detaches kernel-doc
  block
--

commit a8958da0b728255e8c3a9bf95eb02d62e07b8759
Author: Aaron Dyck <aaron.p.dyck@gmail.com>

drm/amdgpu: keep user work off a device whose GPU recovery failed

This commit uses a nonzero reset_domain->reset_res to reject new user
command submissions in amdgpu_cs_ioctl(), complete already-queued user jobs
with -ENODEV in amdgpu_job_run(), skip timeout resets in
amdgpu_job_timedout(), and emit a wedged uevent for each device in the
reset domain when GPU recovery fails.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd=
/amdgpu/amdgpu_cs.c
> index 71e2b83faa12b..0bf6e328b62da 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c

[ ... ]

> @@ -1467,6 +1468,10 @@ int amdgpu_cs_ioctl(struct drm_device *dev, void *=
data, struct drm_file *filp)
>  	if (!adev->accel_working)
>  		return -EBUSY;
> =20
> +	/* The last GPU recovery of the device failed */
> +	if (atomic_read(&adev->reset_domain->reset_res))
> +		return -ENODEV;
> +
>  	PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND(dev->dev, lock);

[Severity: Medium]
Should usermode queue and KFD submission paths also check
adev->reset_domain->reset_res?

AMDGPU_USERQ (amdgpu_userq_create()) and AMDGPU_USERQ_SIGNAL
(amdgpu_userq_fence_init()) never consult reset_res, so unprivileged
clients on userq-enabled ASICs can still create and map hardware queues onto
a failed device and submit doorbell work.  Queue teardown in
amdgpu_userq_destroy() also unmaps against the failed hardware and queues
full GPU recovery on error.  Similarly, kfd_ioctl_create_queue() does not
check reset_res, allowing new KFD queues after recovery failures where
kfd_locked is zero (such as health-check or sched_resume failures).

[Severity: Medium]
Will reading reset_domain->reset_res on every amdgpu_cs_ioctl() and
amdgpu_job_run() introduce false sharing with reset_domain->sem?

In struct amdgpu_reset_domain, reset_res shares a single 64-byte cacheline
with struct rw_semaphore sem.  During normal operation, down_read_trylock()
and up_read() in paths such as amdgpu_vm_cpu_commit() and
amdgpu_gmc_flush_gpu_tlb() repeatedly dirty sem.count and sem.owner, and
XGMI hives share one reset_domain across all GPUs, amplifying cacheline
bouncing.  Placing reset_res on its own cacheline (for example with
____cacheline_aligned_in_smp) would keep it read-mostly shared while the
device is healthy.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index 0a157998618fd..0453a5e801829 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> @@ -5789,8 +5789,34 @@ static int amdgpu_device_sched_resume(struct list_=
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
> +	 * amdgpu_job_run() and amdgpu_cs_ioctl() reject user submissions while
> +	 * reset_res is set. Store the result of this reset before the
> +	 * schedulers restart: a successful reset clears the error of an earlier
> +	 * failed one, a failed reset keeps user jobs off the device. Without a
> +	 * hardware reset (job_signaled), keep the stored result.
> +	 */
> +	if (!job_signaled) {
> +		list_for_each_entry(tmp_adev, device_list, reset_list)
> +			atomic_set(&tmp_adev->reset_domain->reset_res,
> +				   reset_failed ? -ENODEV : 0);

[Severity: Medium]
Do the PCIe error recovery failure paths in amdgpu_pci_slot_reset() and
amdgpu_pci_resume() also need to update reset_res, clear asic_reset_res,
and emit the wedged event?

When amdgpu_pci_slot_reset() fails and returns PCI_ERS_RESULT_DISCONNECT,
pcie_do_recovery() does not unbind the driver or unplug the DRM device, so
reset_res stays 0 and no wedged uevent is sent while schedulers remain
stopped.  It also leaves a nonzero tmp_adev->asic_reset_res uncleared,
which causes a later successful recovery in amdgpu_device_sched_resume() to
write -ENODEV to reset_res and falsely wedge a healthy GPU.  In addition,
amdgpu_pci_resume() ignores the return value of
amdgpu_device_sched_resume(), so an XGMI hive where one GPU failed reinit
sets reset_res to -ENODEV without calling amdgpu_device_wedged_event().

[ ... ]

> @@ -5902,6 +5928,23 @@ static void amdgpu_device_gpu_resume(struct amdgpu=
_device *adev,
>   * Returns 0 for success or an error on failure.
>   */
> =20
> +/*
> + * User work is rejected until a recovery succeeds: tell userspace that =
each
> + * device of the reset domain needs a rebind. No bus reset for an APU: i=
ts bus
> + * is shared with other functions of the SoC (audio, PSP/CCP, USB).
> + */
> +static void amdgpu_device_wedged_event(struct list_head *device_list)
> +{
> +	struct amdgpu_device *tmp_adev;
> +
> +	list_for_each_entry(tmp_adev, device_list, reset_list)
> +		drm_dev_wedged_event(adev_to_drm(tmp_adev),
> +				     (tmp_adev->flags & AMD_IS_APU) ?
> +				     DRM_WEDGE_RECOVERY_REBIND :
> +				     DRM_WEDGE_RECOVERY_REBIND |
> +				     DRM_WEDGE_RECOVERY_BUS_RESET, NULL);
> +}
> +
>  int amdgpu_device_gpu_recover(struct amdgpu_device *adev,

[Severity: Low]
Inserting amdgpu_device_wedged_event() here detaches the /** kernel-doc
comment above it from amdgpu_device_gpu_recover(), which will trigger W=3D1
kernel-doc mismatch warnings.  Moving amdgpu_device_wedged_event() above
that comment avoids the mismatch.

[Severity: Medium]
Should amdgpu_device_wedged_event() also omit DRM_WEDGE_RECOVERY_BUS_RESET
for SR-IOV virtual functions?

Discrete GPU VFs do not set AMD_IS_APU, so on SR-IOV reset failure they
advertise bus-reset even though a VF cannot safely perform an independent
secondary bus reset without affecting the PF and sibling VFs.

[Severity: High]
Can emitting WEDGED=3Drebind while leaving timed-out kernel jobs pending
deadlock PCI unbind and system shutdown?

Because amdgpu_job_run() keeps submitting kernel jobs while reset_res is
nonzero and amdgpu_job_timedout() returns DRM_GPU_SCHED_STAT_NO_HANG
without completing them, any BO carrying an unsignaled kernel fence (for
example, a VRAM BO cleared on release in amdgpu_bo_release_notify()) queues
ttm_bo_delayed_delete() onto adev->mman.bdev.wq, where it sleeps
uninterruptibly in dma_resv_wait_timeout().  When userspace acts on
WEDGED=3Drebind and unbinds the driver, amdgpu_device_fini_hw() calls
drain_workqueue(adev->mman.bdev.wq) before amdgpu_fence_driver_hw_fini()
can force-complete the ring fences, deadlocking unbind permanently.

The same hang occurs on reboot or suspend: amdgpu_pci_shutdown() ->
amdgpu_device_suspend() -> amdgpu_vm_flush_entities() waits uninterruptibly
on vm->root.bo->tbo.base.resv before amdgpu_fence_driver_hw_fini() runs.

[ ... ]

> @@ -5961,8 +6004,10 @@ int amdgpu_device_gpu_recover(struct amdgpu_device=
 *adev,
> =20
>  	if (!amdgpu_sriov_vf(adev)) {
>  		r =3D amdgpu_device_health_check(&device_list);
> -		if (r)
> +		if (r) {
> +			atomic_set(&adev->reset_domain->reset_res, r);
>  			goto end_reset;
> +		}
>  	}

[Severity: Medium]
Can this unlocked atomic_set() of reset_domain->reset_res race with a
concurrent PCIe error recovery and wedge a recovered GPU?

During pci_channel_io_frozen, amdgpu_pci_error_detected() holds
reset_domain->sem without hive_lock while the link is down, whereas
amdgpu_device_gpu_recover() runs amdgpu_device_health_check() before
acquiring reset_domain->sem.  On a single-GPU system (hive =3D=3D NULL):

CPU0 (reset_domain->wq)           CPU1 (PCI error recovery)
amdgpu_device_gpu_recover()       amdgpu_pci_error_detected()
  amdgpu_device_health_check()      get_reset_lock()
    -> -ENODEV (link down)        amdgpu_pci_slot_reset()
                                  amdgpu_pci_resume()
                                    amdgpu_device_sched_resume()
                                      atomic_set(&reset_res, 0)
                                    put_reset_lock()
  atomic_set(&reset_res, -ENODEV) <-- clobbers 0 on recovered GPU
  amdgpu_device_wedged_event()

This prematurely emits a wedged event while PCIe recovery is running and
can overwrite reset_res back to -ENODEV after PCIe recovery succeeds,
breaking all subsequent user submissions.

[Severity: Medium]
Does jumping straight to end_reset on health-check failure emit
WEDGED=3Drebind,bus-reset without halting the device?

This path skips unmap_mapping_range(), amdgpu_amdkfd_clear_kfd_mapping(),
and amdgpu_device_halt_activities(), leaving VRAM/doorbell mmaps mapped,
KFD unlocked, user queues mapped, and scheduler workqueues active.  In an
XGMI hive where one GPU loses bus connectivity, live sibling GPUs are
advertised for rebind/bus-reset while userspace can still perform DMA on
them.

[Severity: Medium]
If a per-queue reset fails in amdgpu_job_timedout() and the fallback
amdgpu_device_gpu_recover() hits this health-check failure, is ring->sched
left permanently stopped?

amdgpu_job_timedout() stops ring->sched before amdgpu_ring_reset() and
relies on amdgpu_device_gpu_recover() to restart it, but jumping to
end_reset skips scheduler resume.  Queued user jobs on that ring never
reach amdgpu_job_run() to complete with -ENODEV, and future timeouts on
that ring hit the new reset_res guard in amdgpu_job_timedout() without
retrying.

[ ... ]

> @@ -6004,12 +6049,22 @@ int amdgpu_device_gpu_recover(struct amdgpu_devic=
e *adev,
>  	if (r)
>  		goto reset_unlock;
>  reset_unlock:
> +	/*
> +	 * Store the result before another recovery can run. The emergency path
> +	 * and a guilty job that has signaled did not reset the hardware: keep
> +	 * the result of the last reset.
> +	 */
> +	if (r || !(job_signaled || need_emergency_restart))
> +		atomic_set(&adev->reset_domain->reset_res, r);
>  	if (r)
>  		amdgpu_device_clear_asic_reset_res(&device_list, reset_context);
>  	amdgpu_device_display_reset_failed(&device_list);
>  	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
>  	amdgpu_ras_post_reset(adev, &device_list);
>  end_reset:
> +	/* Under hive_lock, which protects the device list of a hive */
> +	if (r)
> +		amdgpu_device_wedged_event(&device_list);

[Severity: Medium]
Is walking device_list via adev->reset_list safe at end_reset when hive is
NULL?

On single-GPU systems there is no hive_lock, and reset_domain->sem has
either already been released or was never acquired on the health-check
path.  A concurrent PCIe recovery callback (amdgpu_pci_error_detected(),
amdgpu_pci_slot_reset(), or amdgpu_pci_resume()) can re-link
adev->reset_list onto its own stack-local list while
amdgpu_device_wedged_event() is sleeping in drm_dev_wedged_event():

CPU0 (reset_domain->wq)           CPU1 (PCI error recovery)
amdgpu_device_wedged_event()
  drm_dev_wedged_event(adev, ...)
                                  amdgpu_pci_slot_reset()
                                    list_add_tail(&adev->reset_list,
                                                  &pci_device_list)
  list_next_entry(adev, reset_list) <-- container_of(&pci_device_list)
  drm_dev_wedged_event(bad_ptr)     <-- out-of-bounds dereference

When list_for_each_entry() advances past adev, it computes container_of()
on CPU1's stack-local list head instead of terminating at &device_list,
causing an out-of-bounds memory access or oops.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_job.c
> index 8689a3c933b27..bcf0e0428f68d 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
> @@ -102,6 +102,20 @@ static enum drm_gpu_sched_stat amdgpu_job_timedout(s=
truct drm_sched_job *s_job)
>  		return DRM_GPU_SCHED_STAT_ENODEV;
>  	}
> =20
> +	/*
> +	 * The last GPU recovery of this reset domain failed. Do not try another
> +	 * reset from a job timeout: it would run against the failed device, and
> +	 * the reset would force-complete the job, whose fence TTM and the VM
> +	 * code then treat as done. Leave the job pending, as with
> +	 * amdgpu.gpu_recovery=3D0. A recovery started through debugfs still ru=
ns.
> +	 */
> +	if (atomic_read(&adev->reset_domain->reset_res)) {
> +		dev_err_ratelimited(adev->dev,
> +				    "ring %s timeout after a failed GPU recovery, not resetting\n",
> +				    s_job->sched->name);
> +		goto exit;
> +	}

[Severity: Medium]
On SR-IOV VFs, can skipping recovery here deadlock with host-initiated FLR?

When a kernel job is pending on a ready ring after a failed VF recovery,
xgpu_nv_mailbox_flr_work() and xgpu_ai_mailbox_flr_work() see
amdgpu_device_has_job_running() return true and defer recovery to TDR.
With amdgpu_job_timedout() now returning early on nonzero reset_res, the
two paths mutually defer to each other, and amdgpu_debugfs_fence_init()
does not create the debugfs amdgpu_gpu_recover file on SR-IOV VFs.

[Severity: Medium]
Do the userqueue and KFD hang-recovery workers also need to check
reset_domain->reset_res?

amdgpu_userq_hang_detect_work() (still scheduled by
amdgpu_userq_fence_init() and privilege-fault workers after a failed
recovery) and KFD's unmap_queues_cpsch() (still reachable after a
health-check failure skips amdgpu_amdkfd_pre_reset()) do not check
reset_res.  Both can still run per-queue/MES resets against the failed
hardware, trigger repeated full amdgpu_device_gpu_recover() attempts, or
emit DRM_WEDGE_RECOVERY_NONE while reset_res is nonzero.

[ ... ]

> @@ -439,6 +453,15 @@ static struct dma_fence *amdgpu_job_run(struct drm_s=
ched_job *sched_job)
>  	    (job->job_run_counter && job->gang_submit))
>  		dma_fence_set_error(finished, -ECANCELED);
> =20
> +	/*
> +	 * The last GPU recovery of this reset domain failed: do not run user
> +	 * command submissions on the device. Kernel jobs (buffer moves, clears,
> +	 * page table updates) still run, because TTM and the VM code do not
> +	 * check the error of their fences.
> +	 */
> +	if (job->user_submission && atomic_read(&adev->reset_domain->reset_res))
> +		dma_fence_set_error(finished, -ENODEV);

[Severity: Medium]
Should amdgpu_job_prepare_job() also check job->user_submission and
reset_domain->reset_res?

drm_sched_entity_pop_job() runs amdgpu_job_prepare_job() before
amdgpu_job_run(), so queued user jobs still execute
amdgpu_device_switch_gang(), amdgpu_device_enforce_isolation(), and
amdgpu_vmid_grab().  If any of those returns an unsignaled dependency fence
from a pending kernel job or un-reset ring, the user job stalls
indefinitely instead of reaching amdgpu_job_run() to complete with -ENODEV,
and under enforce_isolation it can install itself as isolation->spearhead
and block later jobs.  Checking reset_res alongside
drm_sched_entity_error() in amdgpu_job_prepare_job() avoids both the stall
and the shared-state mutations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218202232.1584=
120-1-aaron.p.dyck@gmail.com?part=3D4
