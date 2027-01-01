Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA6BA606A31F
	for <amd-gfx@archiver.kernel.org>; Fri,  1 Jan 2027 00:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FLq88C5d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 48D5B10E935;
	Fri,  1 Jan 2027 00:33:49 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C95310E923;
 Fri,  1 Jan 2027 00:33:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4C03460E86;
 Fri,  1 Jan 2027 00:33:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D09C81F000C4;
 Fri,  1 Jan 2027 00:33:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798763622;
 bh=lxNJA52EFUDq/lsd+Qpdiwfx4HSRiT2qEwsrSQOK294=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FLq88C5d3kcPVDXdWM+nMC5RbS5r8jiOxMHXJrDnKkSZUwxzMiieMCeuWeQ654/ln
 vRFatuBElmqGZu6+cT8NmkP/gN6nVg3QH5Ilospc6wSY4eZWXuRHO7Pe+IOyWq14R8
 EgujjDHDjJhULK2ZMRzijFDF1/xBpaqFDzZbvpIAmSO+NbGp5pYN+4zlG6s1mHwEfl
 G3vYwmSBNrOCCnjR1hSYP0xOrza7R/QOhmhpuCaRRm8PJv3XM1hZrnxl2pp8/SqD6z
 Qlc46n+PAODIh4QZRBbnjoykuD1A765WbcZd68px6fdQedF1oIysqKrtouu3Er9L1R
 5KukL7TEKnsog==
Message-ID: <sashiko-outbox-294392@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 3/5] drm/amdgpu: keep user work off a device
 whose GPU recovery failed
To: "Aaron Dyck" <aaron.p.dyck@gmail.com>, amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20270101000016.2000279-4-aaron.p.dyck@gmail.com>
References: <20270101000016.2000279-1-aaron.p.dyck@gmail.com>
 <20270101000016.2000279-4-aaron.p.dyck@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 00:33:41 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 19 potential
issues to consider:
- [High] drm/amdgpu: amdgpu_device_complete_failed_work() skips userq
  fences
- [High] drm/amdgpu: amdgpu_device_wedged_event() drm_dev_put()
  self-deadlock/UAF
- [High] drm/amdgpu: AB-BA deadlock in
  amdgpu_device_complete_failed_work() on XGMI
- [High] drm/amdgpu: uncleared VRAM exposed when clear jobs are
  cancelled
- [High] drm/amdgpu: uninitialized host RAM leaked on skipped
  VRAM-to-GTT moves
- [Medium] drm/amdgpu: amdgpu_userq_mgr_reset_work() ignores
  reset_domain->reset_res
- [Medium] drm/amdgpu: KFD queue creation and hang recovery ignore
  reset_res
- [Medium] drm/amdgpu: pci_channel_io_perm_failure omits reset_res when
  unprepared
- [Medium] drm/amdgpu: reset_prepared unlock-before-clear race in PCI
  recovery
- [Medium] drm/amdgpu: unlocked force-completion of polling rings in
  teardown
- [Medium] drm/amdgpu: unlocked reset_list walk races with PCIe error
  recovery
- [Medium] drm/amdgpu: health check failure wedges devices without
  halting KFD/userq
- [Medium] drm/amdgpu: TOCTOU double-read of cancel_kernel_jobs in
  amdgpu_job_run()
- [Medium] drm/amdgpu: health check failure after ring reset leaves
  ring->sched stopped
- [Medium] drm/amdgpu: amdgpu_userq_mgr_reset_work() ignores reset_res
  on failed device
- [Medium] drm/amdkfd: kfd_ioctl_create_queue() ignores reset_res after
  failed recovery
- [Medium] drm/amdgpu: userq map and restore helpers ignore reset_res on
  failed device
- [Medium] drm/amdgpu: amdgpu_device_complete_failed_work() starts
  unready SDMA rings
- [Low] drm/amdgpu: cacheline false sharing in
  amdgpu_vram_mgr_wipe_begin()
--

commit 4a948f710d55900ec817a3b3bbe69dcb548a7e11
Author: Aaron Dyck <aaron.p.dyck@gmail.com>

drm/amdgpu: keep user work off a device whose GPU recovery failed

This commit uses reset_domain->reset_res to reject new user submissions,
stop automatic recovery retries after a failed GPU recovery, emit a wedged
uevent, cancel pending kernel jobs during teardown or suspend, and avoid
marking cancelled VRAM wipes as cleared.

Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6292

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index 9d7f2709323bb..bc5167ba3fcf0 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c

[ ... ]

> @@ -4351,6 +4352,82 @@ static void amdgpu_device_unmap_mmio(struct amdgpu=
_device *adev)
>  	}
>  }
> =20
> +void amdgpu_device_complete_failed_work(struct amdgpu_device *adev)
> +{
> +	DECLARE_BITMAP(stopped, AMDGPU_MAX_RINGS) =3D { 0 };
> +	int i;
> +
> +	if (!atomic_read(&adev->reset_domain->reset_res))
> +		return;
> +
> +	if (READ_ONCE(adev->pcie_reset_ctx.reset_prepared))
> +		return;
> +
> +	down_write(&adev->reset_domain->sem);

[Severity: High]
Can this cause an ABBA deadlock on an XGMI hive when a peer device enters
unbind, shutdown, or system sleep during PCI error recovery?

All members of an XGMI hive share hive->reset_domain->sem, but
amdgpu_pci_error_detected() sets pcie_reset_ctx.reset_prepared only on the
device that received the callback.  A peer member B therefore sees
reset_prepared as false and blocks on down_write(&adev->reset_domain->sem)
while holding device_lock(&pdev_B->dev), while pcie_do_recovery() holds
hive->reset_domain->sem and walks the bridge to lock device_lock(&pdev_B->d=
ev):

CPU0                                   CPU1
----                                   ----
lock(&hive->reset_domain->sem)
                                       lock(&pdev_B->dev.mutex)
lock(&pdev_B->dev.mutex)
                                       lock(&hive->reset_domain->sem)

 *** DEADLOCK ***

CPU0: pcie_do_recovery() -> amdgpu_pci_error_detected(pdev_A) ->
      report_error_detected(pdev_B)
CPU1: amdgpu_pci_remove(pdev_B) -> amdgpu_device_complete_failed_work(adev_=
B)

[ ... ]

> +	for (i =3D 0; i < AMDGPU_MAX_RINGS; ++i) {
> +		struct amdgpu_ring *ring =3D adev->rings[i];
> +
> +		if (ring && ring->fence_drv.initialized)
> +			amdgpu_fence_driver_force_completion(ring, NULL);
> +	}

[Severity: High]
Does amdgpu_device_complete_failed_work() miss pending usermode queue fences
in adev->userq_doorbell_xa?

When a recovery fails at amdgpu_device_health_check(), amdgpu_userq_pre_res=
et()
never runs, leaving unsignaled userq fences on queue->last_fence and BO
dma_resv objects while amdgpu_userq_hang_detect_work() returns early on
reset_res.  Suspend then hangs in amdgpu_device_evict_resources(), driver
teardown hangs in drain_workqueue(adev->mman.bdev.wq), and queue destruction
hangs forever in dma_fence_wait() inside amdgpu_userq_wait_for_last_fence().

[Severity: Medium]
Is it safe to call amdgpu_fence_driver_force_completion() on no_scheduler
polling rings such as KIQ and MES without their ring locks?

The loop above skips ring->no_scheduler rings, but this loop force-completes
every initialized ring in adev->rings[] without holding kiq->ring_lock,
mes->ring_lock[0], or mes->mutex_hidden, and without setting in_gpu_reset.
Concurrent callers such as amdgpu_kiq_rreg() (from amdgpu_debugfs_pm_info_s=
how())
or mes_v11_0_submit_pkt_and_poll_completion() (from amdgpu_userq_destroy())
do not take reset_domain->sem, so writing sync_seq to *fence_drv.cpu_addr
can spuriously complete their poll and return stale writeback memory or
allow unconsumed ring commands to be overwritten.

> +	for_each_set_bit(i, stopped, AMDGPU_MAX_RINGS)
> +		drm_sched_wqueue_start(&adev->rings[i]->sched);
> +
> +	up_write(&adev->reset_domain->sem);
> +}

[Severity: Medium]
Can starting every ring with sched_rq !=3D NULL leave an unready SDMA ring
running after cancel_kernel_jobs is cleared?

Even with later commit "drm/amdgpu: restart the schedulers of a failed GPU
recovery" adding ring->sched_stopped_for_reset and
amdgpu_device_settle_kept_rings(), two paths still leave an unready SDMA
ring started: a failed per-queue SDMA reset (sdma_v6_0_reset_queue() and
newer) marks ring->sched.ready =3D false while stopped without setting
sched_stopped_for_reset, and amdgpu_device_resume() clears cancel_kernel_jo=
bs
during runtime resume without re-stopping kept unready rings.  Subsequent
VM page-table updates and buffer moves submitted to that ring then fail with
-EINVAL in amdgpu_ib_schedule(), which TTM and VM code treat as completed
and which stays latched on entity->last_scheduled.

[ ... ]

> @@ -5889,6 +6039,128 @@ static void amdgpu_device_gpu_resume(struct amdgp=
u_device *adev,

[ ... ]

> +static void amdgpu_device_wedged_event(struct amdgpu_device *adev,
> +				       struct list_head *wedged)
> +{
> +	/* A PCI error recovery that succeeded meanwhile has cleared it */
> +	bool failed =3D atomic_read(&adev->reset_domain->reset_res);
> +	struct amdgpu_device *tmp_adev, *next;
> +	int idx;
> +
> +	list_for_each_entry_safe(tmp_adev, next, wedged, wedged_node) {
> +		struct drm_device *ddev =3D adev_to_drm(tmp_adev);
> +
> +		list_del_init(&tmp_adev->wedged_node);
> +		if (failed && drm_dev_enter(ddev, &idx)) {
> +			unsigned long method =3D 0;
> +
> +			if (!(tmp_adev->flags & AMD_IS_APU))
> +				method =3D DRM_WEDGE_RECOVERY_REBIND |
> +					 DRM_WEDGE_RECOVERY_BUS_RESET;
> +			drm_dev_wedged_event(ddev, method, NULL);
> +			drm_dev_exit(idx);
> +		}
> +		drm_dev_put(ddev);
> +	}
> +}

[Severity: High]
Can drm_dev_put(ddev) here self-deadlock on reset_domain->wq or cause a
use-after-free of adev in amdgpu_device_gpu_recover()?

Callers such as amdgpu_amdkfd_reset_work() and amdgpu_ras_do_recovery() run
on reset_domain->wq without holding drm_dev_enter() (and amdgpu_job_timedou=
t()
pins only adev, not peer XGMI devices).  Once drm_dev_exit() runs after
emitting WEDGED=3Drebind, a concurrent PCI unbind can drop the driver's
reference so drm_dev_put(ddev) drops the final reference:

CPU0 (reset_domain->wq)                CPU1
amdgpu_device_wedged_event()
  drm_dev_wedged_event(..., REBIND)
  drm_dev_exit(idx)
                                       amdgpu_pci_remove()
                                         drm_dev_unplug(ddev)
                                         devres_release_all() -> drm_dev_pu=
t()
  drm_dev_put(ddev)                    // final ref hits 0
    amdgpu_device_fini_sw()
      destroy_workqueue(reset_domain->wq)  <-- self-deadlock

If another XGMI hive member keeps reset_domain alive so destroy_workqueue()
does not run, drm_managed_release() still frees adev while
amdgpu_device_gpu_recover() immediately dereferences adev->dev and
adev->reset_domain after amdgpu_device_wedged_event() returns.

> +static void amdgpu_device_health_check_failed(struct amdgpu_device *adev,
> +					      struct list_head *device_list,
> +					      int r, struct list_head *wedged)
> +{
> +	struct amdgpu_device *tmp_adev;
> +
> +	if (!down_write_trylock(&adev->reset_domain->sem))
> +		return;
> +
> +	list_for_each_entry(tmp_adev, device_list, reset_list) {
> +		if (pci_channel_offline(tmp_adev->pdev) ||
> +		    READ_ONCE(tmp_adev->pcie_reset_ctx.reset_prepared))
> +			goto unlock;
> +	}
> +
> +	if (!amdgpu_device_health_check(device_list))
> +		goto unlock;
> +
> +	atomic_set(&adev->reset_domain->reset_res, r);
> +	amdgpu_device_wedged_collect(device_list, wedged);
> +unlock:
> +	up_write(&adev->reset_domain->sem);
> +}

[Severity: Medium]
Does walking adev->reset_list here race with PCIe error recovery on a
single-GPU system where hive_lock is not held?

When hive is NULL, amdgpu_pci_error_detected() (before taking
reset_domain->sem) and amdgpu_pci_resume() both link adev->reset_list onto
their own stack-local device_list:

CPU0                                   CPU1
amdgpu_device_gpu_recover()
  list_add_tail(&adev->reset_list, &dev_list)
  amdgpu_device_health_check() fails
                                       amdgpu_pci_resume()
                                         list_add_tail(&adev->reset_list,
                                                       &pci_list)
                                         up_write(&reset_domain->sem)
                                         return  // pci_list pops off stack
amdgpu_device_health_check_failed()
  down_write_trylock(&reset_domain->sem)
  list_for_each_entry(..., reset_list)   <-- follows dead &pci_list pointer

Following adev->reset_list.next into the unwound stack frame causes an
out-of-bounds read when dereferencing tmp_adev->pdev or tmp_adev->wedged_no=
de.

[ ... ]

> @@ -5960,8 +6233,11 @@ int amdgpu_device_gpu_recover(struct amdgpu_device=
 *adev,
> =20
>  	if (!amdgpu_sriov_vf(adev)) {
>  		r =3D amdgpu_device_health_check(&device_list);
> -		if (r)
> +		if (r) {
> +			amdgpu_device_health_check_failed(adev, &device_list, r,
> +							  &wedged);
>  			goto end_reset;
> +		}
>  	}

[Severity: Medium]
Should the health-check failure path advertise WEDGED=3Drebind,bus-reset wh=
ile
KFD, user queues, and user mmaps are still active?

Jumping straight to end_reset skips unmap_mapping_range(),
amdgpu_amdkfd_clear_kfd_mapping(), and amdgpu_device_halt_activities()
(which runs amdgpu_amdkfd_pre_reset() and amdgpu_userq_pre_reset()).  On an
XGMI hive where one GPU loses bus connectivity, all live sibling GPUs in the
reset domain get WEDGED=3Drebind,bus-reset while KFD queue creation, existi=
ng
user queues, and live user mmaps keep running DMA.

[Severity: Medium]
Does KFD queue creation and hang recovery still run against a failed device
when reset_res is nonzero?

When amdgpu_device_health_check() fails here (leaving KFD unlocked),
kfd_ioctl_create_queue() does not check reset_domain->reset_res and keeps
creating new compute/SDMA queues on the failed GPU.  When preemption fails
in unmap_queues_cpsch(), reset_queues_on_hws_hang() still runs MES/SDMA
queue resets (and reset_queues_mes() can emit DRM_WEDGE_RECOVERY_NONE while
reset_res is nonzero), and kfd_hws_hang() -> amdgpu_amdkfd_gpu_reset() ->
amdgpu_amdkfd_reset_work() repeatedly invokes amdgpu_device_gpu_recover().

[ ... ]

> @@ -6000,11 +6276,30 @@ int amdgpu_device_gpu_recover(struct amdgpu_devic=
e *adev,
>  post_resume:
>  	amdgpu_device_gpu_resume(adev, &device_list, need_emergency_restart);
>  	r =3D amdgpu_device_sched_resume(&device_list, reset_context, job_signa=
led);

[Severity: Medium]
Can KFD queue creation also remain open when GPU recovery fails in
amdgpu_device_sched_resume()?

amdgpu_device_gpu_resume() calls amdgpu_amdkfd_post_reset() ->
kgd2kfd_post_reset(), which restarts DQM and decrements kfd_locked back to
0 before amdgpu_device_sched_resume() records -ENODEV in reset_res.
Because kfd_ioctl_create_queue() never checks reset_domain->reset_res,
userspace can continue creating and mapping KFD queues onto the failed GPU.

[ ... ]

> @@ -6366,6 +6662,31 @@ int amdgpu_device_baco_exit(struct amdgpu_device *=
adev)
>  	return 0;
>  }
> =20
> +static void amdgpu_pci_recovery_failed(struct amdgpu_device *adev,
> +				       struct list_head *device_list,
> +				       struct amdgpu_hive_info *hive, int r)
> +{
> +	struct amdgpu_device *tmp_adev;
> +
> +	if (!amdgpu_sriov_vf(adev))
> +		atomic_set(&adev->reset_domain->reset_res, r);
> +	amdgpu_device_clear_asic_reset_res(device_list, NULL);
> +	if (hive) {
> +		list_for_each_entry(tmp_adev, device_list, reset_list)
> +			amdgpu_device_unset_mp1_state(tmp_adev);
> +	}
> +	amdgpu_device_display_reset_failed(device_list);
> +	amdgpu_device_recovery_put_reset_lock(adev, device_list);
> +	adev->pcie_reset_ctx.reset_prepared =3D false;
> +}

[Severity: Medium]
Should reset_prepared be cleared with WRITE_ONCE() before releasing
reset_domain->sem (both here and in amdgpu_pci_resume())?

Because amdgpu_pci_recovery_failed() sets reset_res and unlocks
reset_domain->sem before clearing reset_prepared, a concurrent runtime
suspend or vga_switcheroo call (which does not hold device_lock, and
pcie_do_recovery() calls pci_pm_runtime_put() before
report_perm_failure_detected()) can see reset_prepared =3D=3D true in
amdgpu_device_complete_failed_work() and return early:

CPU0                                   CPU1
amdgpu_pci_recovery_failed()
  atomic_set(&reset_res, r)
  amdgpu_device_recovery_put_reset_lock()
                                       amdgpu_pmops_runtime_suspend()
                                         amdgpu_device_complete_failed_work=
()
                                           READ_ONCE(reset_prepared) =3D=3D=
 true
                                           return  // cancel_kernel_jobs st=
ays false
  reset_prepared =3D false
                                         amdgpu_device_evict_resources()  <=
-- hangs

Similarly, in amdgpu_pci_resume(), unlocking reset_domain->sem before
clearing reset_prepared lets amdgpu_device_health_check_failed() acquire
the lock, see stale reset_prepared =3D=3D true, and drop a new bus failure.
The plain writes to reset_prepared also race with READ_ONCE() readers.

[ ... ]

> @@ -6429,6 +6751,28 @@ pci_ers_result_t amdgpu_pci_error_detected(struct =
pci_dev *pdev, pci_channel_sta
>  	case pci_channel_io_perm_failure:
>  		/* Permanent error, prepare for device removal */
>  		dev_info(adev->dev, "pci_channel_io_perm_failure: state(%d)!!\n", stat=
e);
> +		if (adev->pcie_reset_ctx.reset_prepared) {
> +			INIT_LIST_HEAD(&device_list);
> +			if (hive) {
> +				mutex_lock(&hive->hive_lock);
> +				list_for_each_entry(tmp_adev, &hive->device_list,
> +						    gmc.xgmi.head)
> +					list_add_tail(&tmp_adev->reset_list,
> +						      &device_list);
> +			} else {
> +				list_add_tail(&adev->reset_list, &device_list);
> +			}
> +			amdgpu_pci_recovery_failed(adev, &device_list, hive,
> +						   -ENODEV);
> +			if (hive)
> +				mutex_unlock(&hive->hive_lock);
> +		}
>  		return PCI_ERS_RESULT_DISCONNECT;
>  	}

[Severity: Medium]
Should pci_channel_io_perm_failure still record -ENODEV in
reset_domain->reset_res when reset_prepared is false?

When an XGMI hive without link-reset support returns PCI_ERS_RESULT_DISCONN=
ECT
on pci_channel_io_frozen, pcie_do_recovery() jumps to failed: and calls
amdgpu_pci_error_detected(pdev, pci_channel_io_perm_failure) with
reset_prepared =3D=3D false while pdev->error_state remains permanently fro=
zen.
reset_res then stays 0, amdgpu_device_health_check_failed() permanently
bails out on pci_channel_offline(), and amdgpu_device_complete_failed_work()
returns early on teardown.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_job.c
> index 8689a3c933b27..3c2c09e8629de 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
> @@ -102,6 +102,24 @@ static enum drm_gpu_sched_stat amdgpu_job_timedout(s=
truct drm_sched_job *s_job)
>  		return DRM_GPU_SCHED_STAT_ENODEV;
>  	}
> =20
> +	if (atomic_read(&adev->reset_domain->reset_res)) {
> +		dev_err_ratelimited(adev->dev,
> +				    "ring %s timeout after a failed GPU recovery, not resetting\n",
> +				    s_job->sched->name);
> +		goto exit;
> +	}

[Severity: Medium]
Can a failed per-queue ring reset followed by a health-check failure leave
ring->sched permanently stopped?

amdgpu_job_timedout() stops ring->sched before calling amdgpu_ring_reset()
and leaves it stopped on failure for amdgpu_device_gpu_recover() to restart.
If amdgpu_device_health_check() fails, amdgpu_device_gpu_recover() sets
reset_res and jumps straight to end_reset without restarting ring->sched,
and this new reset_res guard then prevents later timeouts from retrying,
stranding queued user jobs on that ring instead of completing them with
-ECANCELED.  This also contradicts the comment above
amdgpu_device_health_check_failed() stating that no scheduler is stopped.

[ ... ]

> @@ -428,18 +456,41 @@ static struct dma_fence *amdgpu_job_run(struct drm_=
sched_job *sched_job)
>  	struct dma_fence *fence =3D NULL, *finished;
>  	struct amdgpu_job *job;
>  	int r =3D 0;
> +	bool cancel;
> =20
>  	job =3D to_amdgpu_job(sched_job);
>  	finished =3D &job->base.s_fence->finished;
> =20
>  	trace_amdgpu_sched_run_job(job);
> =20
> +	cancel =3D !job->user_submission && READ_ONCE(adev->cancel_kernel_jobs);
> +
>  	/* Skip job if VRAM is lost and never resubmit gangs */
> -	if (job->generation !=3D amdgpu_vm_generation(adev, job->vm) ||
> +	if ((!cancel && job->generation !=3D amdgpu_vm_generation(adev, job->vm=
)) ||
>  	    (job->job_run_counter && job->gang_submit))
>  		dma_fence_set_error(finished, -ECANCELED);
> =20
> +	if (job->user_submission && atomic_read(&adev->reset_domain->reset_res))
> +		dma_fence_set_error(finished, -ECANCELED);
> +
> +	if (finished->error < 0 || READ_ONCE(adev->cancel_kernel_jobs)) {
>  		dev_dbg(adev->dev, "Skip scheduling IBs in ring(%s)",
>  			ring->name);
>  	} else {

[Severity: Medium]
Can reading adev->cancel_kernel_jobs twice here schedule a stale VRAM-lost
kernel job or silently drop a user submission?

Because amdgpu_device_prepare(), amdgpu_device_complete(),
amdgpu_device_suspend(), and amdgpu_device_resume() clear
cancel_kernel_jobs without stopping schedulers:

CPU0                                   CPU1
amdgpu_job_run()
  cancel =3D READ_ONCE(cancel_kernel_jobs)  // true
  // skips generation !=3D vram_lost check
                                       amdgpu_device_prepare() fail
                                         WRITE_ONCE(cancel_kernel_jobs, fal=
se)
  READ_ONCE(cancel_kernel_jobs)           // false
  amdgpu_ib_schedule()                    <-- runs stale VRAM-lost job

Separately, checking READ_ONCE(adev->cancel_kernel_jobs) instead of cancel
means that if a recovery clears reset_res while cancel_kernel_jobs is still
true, a user submission can skip amdgpu_ib_schedule() and signal finished
with error 0.

[Severity: High]
Does skipping SDMA clear jobs here expose old VRAM contents from other users
to unprivileged userspace?

amdgpu_bo_create() relies on the AMDGPU_KERNEL_JOB_ID_TTM_CLEAR_BUFFER
fence in bo->tbo.base.resv to guarantee VRAM is zeroed before userspace
faults it, and GEM creation and page faults remain open while reset_res is
nonzero.  When amdgpu_device_complete_failed_work() force-completes rings
or sets cancel_kernel_jobs during runtime suspend, prepare/suspend, or
amdgpu_pci_remove() before drm_dev_unplug(), clear fences signal without
zeroing VRAM.  Later commit "drm/amdgpu: clear VRAM with the CPU when a
clear does not run" only zeroes CPU-visible VRAM, so non-visible VRAM on
non-ReBAR dGPUs can still be read via /proc/self/mem or after migration.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_ttm.c
> index 642150d60c4b6..59d53328eb6e5 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c

[ ... ]

> @@ -1222,6 +1228,15 @@ static struct ttm_tt *amdgpu_ttm_tt_create(struct =
ttm_buffer_object *bo,
>  	else
>  		caching =3D ttm_cached;
> =20
> +	if (READ_ONCE(adev->cancel_kernel_jobs) ||
> +	    atomic_read(&adev->reset_domain->reset_res))
> +		page_flags |=3D TTM_TT_FLAG_ZERO_ALLOC;
> +
>  	/* allocate space for the uninitialized page entries */
>  	if (ttm_sg_tt_init(&gtt->ttm, bo, page_flags, caching)) {

[Severity: High]
Can uninitialized host RAM still be exposed to userspace on VRAM-to-GTT
moves despite this TTM_TT_FLAG_ZERO_ALLOC check?

Two cases bypass this check: first, a VRAM-to-GTT move queued while the GPU
is hung before reset_res is set allocates unzeroed host pages, and
amdgpu_device_complete_failed_work() then force-completes its copy fence
without overwriting those pages.  Second, force-completing move_entities[e]
latches -ECANCELED onto entity->last_scheduled, so even after a later
recovery clears reset_res and cancel_kernel_jobs, subsequent VRAM-to-GTT
moves allocate unzeroed pages, hit drm_sched_entity_error() in
amdgpu_job_prepare_job(), skip the SDMA copy, and map uninitialized host
RAM into userspace.  Later commit "drm/amdgpu: clear VRAM with the CPU when
a clear does not run" bypasses entity errors only for VRAM clears, not
buffer moves.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_userq.c
> index 783459f1c8414..cdc1600b64e94 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> @@ -140,6 +140,10 @@ static void amdgpu_userq_hang_detect_work(struct wor=
k_struct *work)
>  	if (!amdgpu_gpu_recovery)
>  		return;
> =20
> +	/* The last GPU recovery failed: do not start another one from here */
> +	if (atomic_read(&adev->reset_domain->reset_res))
> +		return;
> +

[Severity: Medium]
Should amdgpu_userq_mgr_reset_work() also check reset_domain->reset_res?

After a health-check failure (which skips amdgpu_userq_pre_reset()),
existing user queues remain in AMDGPU_USERQ_STATE_MAPPED.  When userspace
later closes or frees the queue in amdgpu_userq_destroy() or eviction runs
amdgpu_userq_evict_all(), amdgpu_userq_unmap_helper() fails against the
failed device and schedules uq_mgr->reset_work directly, bypassing
amdgpu_userq_hang_detect_work() and running amdgpu_device_gpu_recover()
despite reset_res being nonzero.

[Severity: Medium]
Does a normal failed recovery also reach amdgpu_userq_mgr_reset_work() for
queues that were preempted?

Even when amdgpu_userq_pre_reset() runs, it only transitions
AMDGPU_USERQ_STATE_MAPPED queues to HUNG and leaves
AMDGPU_USERQ_STATE_PREEMPTED queues untouched, while
amdgpu_userq_unmap_helper() attempts to unmap both states.  Destroying or
evicting a preempted queue on a failed device therefore still fails unmap
and queues (and in amdgpu_userq_evict_all(), flushes) uq_mgr->reset_work,
triggering another full GPU recovery against unrecovered hardware.

> @@ -678,6 +682,10 @@ amdgpu_userq_create(struct drm_file *filp, union drm=
_amdgpu_userq *args)
>  	u32 qid;
>  	int r;
> =20
> +	/* The last GPU recovery of the device failed */
> +	if (atomic_read(&adev->reset_domain->reset_res))
> +		return -ENODEV;
> +

[Severity: Medium]
Should amdgpu_userq_map_helper() and amdgpu_userq_restore_helper() also
check reset_domain->reset_res under reset_domain->sem?

This check at entry is unlocked, so a recovery can fail before
amdgpu_userq_create() calls amdgpu_userq_map_helper().  In addition,
amdgpu_userq_restore_all(), amdgpu_userq_start_sched_for_enforce_isolation(=
),
and amdgpu_userq_resume() call map or restore directly on UNMAPPED or
PREEMPTED queues without checking reset_res, allowing user queues to be
mapped back onto a failed device.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c b/drivers/gpu/d=
rm/amd/amdgpu/amdgpu_vram_mgr.c
> index 249f07f309515..c0709ad942092 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c

[ ... ]

> @@ -802,6 +835,72 @@ void amdgpu_vram_mgr_clear_reset_blocks(struct amdgp=
u_device *adev)

[ ... ]

> +bool amdgpu_vram_mgr_wipe_begin(struct amdgpu_device *adev, u32 *reset_s=
eq)
> +{
> +	*reset_seq =3D atomic_read_acquire(&adev->mman.vram_mgr.reset_seq);
> +
> +	return !READ_ONCE(adev->cancel_kernel_jobs) &&
> +	       !atomic_read(&adev->reset_domain->reset_res) &&
> +	       !amdgpu_in_reset(adev);
> +}

[Severity: Low]
Does amdgpu_vram_mgr_wipe_begin() introduce cacheline false sharing on
every user VRAM BO release and eviction?

Even though struct amdgpu_reset_domain moves reset_res onto its own
cacheline, amdgpu_in_reset() reads in_gpu_reset which still sits on the
cacheline of reset_domain->sem, and vram_mgr.reset_seq sits on the same
cacheline as vis_usage and allocated_vres_list which are dirtied on every
VRAM allocation and free.  Moving in_gpu_reset onto reset_res's cacheline
would avoid pulling sem's cacheline at no extra memory cost.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101000016.2000=
279-1-aaron.p.dyck@gmail.com?part=3D3
