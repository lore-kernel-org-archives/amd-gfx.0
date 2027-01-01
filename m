Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B10AA606A31F
	for <amd-gfx@archiver.kernel.org>; Fri,  1 Jan 2027 00:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N469Vpjo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2412510E917;
	Fri,  1 Jan 2027 00:31:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1AF0B10E914;
 Fri,  1 Jan 2027 00:31:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B4CF941E4B;
 Fri,  1 Jan 2027 00:31:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 721771F000C4;
 Fri,  1 Jan 2027 00:31:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798763463;
 bh=IlI/qZ9S4bosix6j+X0+1eLYRhLd14U41kgBZESMg7E=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=N469VpjorWxL7lKihaj+ojViSxpuOElq0ZwUJ6Db8FHh+NoaUkNmJ+BL/1ErpZbRA
 tnwKid2UtBOGoRjE3HOjeCITqalEWO6btKEUR+FyhSa1CDkt2+iYAckprtKqjfHKyL
 g0Wv6aGs5hFH1HK7V8S6oTUN+hlXclMWe+XZiuBwfxval6kMosINcQ6MgNMIEvtjKI
 OT7+8UkyF/qB32DP0EMtIv5eUeuWD6wVO9+Sf/4heQoE2A7rU/svg5SeF6MUIeTlU1
 HfF/MK7ipUkmbOZ/ubz+st7DeRVGiS9Yp+8iILEFHBhFOqkQepduysO6Y+c65h3KR1
 8rc4V3wMNs4pg==
Message-ID: <sashiko-outbox-294387@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 4/5] drm/amdgpu: restart the schedulers of a
 failed GPU recovery
To: "Aaron Dyck" <aaron.p.dyck@gmail.com>, amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20270101000016.2000279-5-aaron.p.dyck@gmail.com>
References: <20270101000016.2000279-1-aaron.p.dyck@gmail.com>
 <20270101000016.2000279-5-aaron.p.dyck@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 00:31:02 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] drm/amdgpu: amdgpu_device_resume() deadlocks on stopped kept
  SDMA rings
- [High] drm/amdgpu: AB-BA deadlock between RPM_SUSPENDING and
  reset_domain->sem
- [High] drm/amdgpu: kept unready SDMA rings stay active across runtime
  resume
- [High] drm/amdgpu: failed reset restarts schedulers on dead rings with
  stale ready
- [Medium] drm/amdgpu: amdgpu_device_sched_reset_failed() skips newly
  ready rings
- [Medium] drm/amdgpu: complete_failed_work() starts unready rings
  without reset flag
- [Medium] drm/amdgpu: amdgpu_device_settle_kept_rings() races with
  unbind and runpm
- [Medium] drm/amdgpu: pcie_reset_ctx.reset_prepared cleared unlocked
  with plain stores
- [Medium] drm/amdgpu: restarted non-ready rings silently fail cleaner
  and UALink jobs
- [Medium] drm/amdgpu: scheduler workqueues started while holding
  reset_domain->sem
- [Low] drm/amdgpu: sched_stopped_for_reset set on
  need_emergency_restart path
--

commit b871af542338e3ad43f98dee379efeb1c9abbf0e
Author: Aaron Dyck <aaron.p.dyck@gmail.com>

drm/amdgpu: restart the schedulers of a failed GPU recovery

This commit restarts ring schedulers on the failed GPU recovery path,
keeping unready TTM buffer-move and VM page-table rings stopped until a
recovery makes them ready again.  It tracks recovery-stopped rings with a
new sched_stopped_for_reset flag and adds amdgpu_device_settle_kept_rings()
to re-stop kept rings after suspend failures, system resumes, and
vga_switcheroo switch-ons.

Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6292

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index bc5167ba3fcf0..1737b72f13300 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c

[ ... ]

> @@ -1696,6 +1697,8 @@ static void amdgpu_switcheroo_set_state(struct pci_=
dev *pdev,
>  		amdgpu_device_resume(dev, true);
> =20
>  		dev->switch_power_state =3D DRM_SWITCH_POWER_ON;
> +		/* As at the end of a system resume, see amdgpu_device_complete() */
> +		amdgpu_device_settle_kept_rings(drm_to_adev(dev));
>  	} else {
>  		dev_info(&pdev->dev, "switched off\n");
>  		dev->switch_power_state =3D DRM_SWITCH_POWER_CHANGING;

[Severity: High]
Can amdgpu_device_resume() deadlock here when a kept SDMA ring is still
stopped?

On VGA_SWITCHEROO_OFF, amdgpu_switcheroo_set_state() ignores the return
values of amdgpu_device_prepare() and amdgpu_device_suspend().  If either
fails after a failed GPU recovery, its error path calls
amdgpu_device_settle_kept_rings() and stops the kept SDMA scheduler before
switch-off still powers the GPU down.

On the next VGA_SWITCHEROO_ON, amdgpu_device_resume() runs before
amdgpu_device_settle_kept_rings().  amdgpu_device_ip_resume() re-enables
TTM buffer functions while pause_submit is still true on the SDMA
scheduler, and display resume then calls dm_plane_helper_prepare_fb() ->
amdgpu_bo_pin() -> amdgpu_move_blit() and waits uninterruptibly for a move
fence that never gets pulled from the entity queue.

Hibernation rollback hits the same deadlock: dpm_complete(PMSG_THAW) stops
the kept SDMA ring via amdgpu_device_complete() after amdgpu_pmops_thaw()
skipped resuming the GPU, and a rollback in hibernation_platform_enter()
then enters amdgpu_device_resume() via amdgpu_pmops_restore() before
dpm_complete(PMSG_RESTORE) can restart it.

[ ... ]

> @@ -4422,8 +4425,20 @@ void amdgpu_device_complete_failed_work(struct amd=
gpu_device *adev)
>  			amdgpu_fence_driver_force_completion(ring, NULL);
>  	}
> =20
> -	for_each_set_bit(i, stopped, AMDGPU_MAX_RINGS)
> +	/*
> +	 * The schedulers that the failed recovery kept stopped start with the
> +	 * others: their jobs would never be freed (see
> +	 * amdgpu_ring.sched_stopped_for_reset).
> +	 */
> +	for_each_set_bit(i, stopped, AMDGPU_MAX_RINGS) {
>  		drm_sched_wqueue_start(&adev->rings[i]->sched);
> +		/*
> +		 * A ring that is not ready is stopped again by the next
> +		 * recovery.
> +		 */
> +		if (amdgpu_ring_sched_ready(adev->rings[i]))
> +			adev->rings[i]->sched_stopped_for_reset =3D false;
> +	}
> =20
>  	up_write(&adev->reset_domain->sem);
>  }

[Severity: Medium]
Does this start unready rings whose sched_stopped_for_reset is false
without setting the flag?

A ring can have sched.ready =3D=3D false and sched_stopped_for_reset =3D=3D=
 false
while reset_res is non-zero, for example after a failed per-ring reset or
amdgpu_debugfs_sdma_sched_mask_set() cleared sched.ready before a failed
recovery.  Because this loop starts every ring in the stopped bitmap
without setting sched_stopped_for_reset on unready rings, a later
amdgpu_device_settle_kept_rings() skips a kept unready SDMA ring and leaves
it running to fail TTM moves and VM PTE updates with -EINVAL.

On the next recovery, amdgpu_device_ring_sched_for_reset() also returns
false for any unready ring started here, so amdgpu_device_halt_activities()
leaves that scheduler running during ASIC reset and IP reinitialization.

[ ... ]

> @@ -5767,6 +5786,94 @@ static void amdgpu_device_recovery_put_reset_lock(=
struct amdgpu_device *adev,

[ ... ]

> +static bool amdgpu_device_ring_keep_stopped(struct amdgpu_ring *ring)
> +{
> +	struct amdgpu_device *adev =3D ring->adev;
> +	unsigned int i;
> +
> +	if (amdgpu_ring_sched_ready(ring))
> +		return false;

[Severity: High]
Does treating amdgpu_ring_sched_ready(ring) as true assume a failed GPU
recovery cleared ring->sched.ready on broken rings?

IP suspend callbacks such as sdma_v6_0_hw_fini(), failed MODE1 and MODE2
resets (which call pci_clear_master() and return early), and early reinit
failures all leave ring->sched.ready set to true.  When recovery jumps to
reset_unlock, amdgpu_device_sched_reset_failed() sees
amdgpu_device_ring_keep_stopped() return false, restarts the SDMA and other
kernel schedulers, and clears sched_stopped_for_reset on suspended or
bus-master-disabled hardware.

Because amdgpu_job_run() only cancels user_submission jobs when reset_res
is non-zero, kernel TTM clears, buffer moves, and VM PTE unmaps proceed
into amdgpu_ib_schedule(), write doorbells to dead hardware, and hang.  On
a subsequent recovery, amdgpu_device_pre_asic_reset() then force-completes
those unexecuted hw_fences, letting TTM and VM code treat skipped VRAM
clears and PTE unmaps as done.

> +	for (i =3D 0; i < adev->mman.num_buffer_funcs_scheds; i++)
> +		if (adev->mman.buffer_funcs_scheds[i] =3D=3D &ring->sched)
> +			return true;
> +
> +	for (i =3D 0; i < adev->vm_manager.vm_pte_num_scheds; i++)
> +		if (adev->vm_manager.vm_pte_scheds[i] =3D=3D &ring->sched)
> +			return true;
> +
> +	return false;
> +}

[Severity: Medium]
Can restarting other non-ready rings cause cleaner-shader and UALink kernel
jobs to fail silently?

amdgpu_gfx_run_cleaner_shader() checks ring->sched.ready without holding
reset_domain->sem, so a cleaner-shader submission can race with a failed
recovery that marks a compute ring not ready.  When the restarted scheduler
runs the job, amdgpu_ib_schedule() rejects it with -EINVAL, but
amdgpu_gfx_run_cleaner_shader_job() ignores f->error after dma_fence_wait()
and reports success even though the cleaner shader never ran.

Similarly, when adev->sdma.has_page_queue is set, buffer_funcs_scheds and
vm_pte_scheds track only page.sched and omit sdma.instance[].ring.sched
used by UALink.  amdgpu_ualink_remote_mem_rw_sdma() also ignores
fence->error after dma_fence_wait_timeout(), so a rejected -EINVAL job
returns 0 and copies stale staging buffer data on reads.

[ ... ]

> +static void amdgpu_device_settle_kept_rings(struct amdgpu_device *adev)
> +{
> +	int i;
> +
> +	/*
> +	 * A runtime suspended device is not settled. The runtime suspend
> +	 * started its kept schedulers, and the runtime resume does not
> +	 * stop them again. A device that vga_switcheroo has switched off
> +	 * is not settled either: its prepare and suspend started them, and
> +	 * the switch-on settles them, unless the device is runtime
> +	 * suspended then. While a PCI error recovery holds the reset lock,
> +	 * the schedulers are its own, and waiting for the lock with
> +	 * device_lock held would block it for ever, see
> +	 * amdgpu_device_complete_failed_work().
> +	 */
> +	if (!atomic_read(&adev->reset_domain->reset_res) ||
> +	    adev_to_drm(adev)->switch_power_state =3D=3D DRM_SWITCH_POWER_OFF ||
> +	    pm_runtime_suspended(adev->dev) ||

[Severity: High]
Does skipping the settle on runtime PM leave kept unready SDMA rings
running across runtime resume?

Runtime suspend starts kept unready SDMA schedulers via
amdgpu_device_complete_failed_work().  On runtime resume,
amdgpu_device_resume() clears cancel_kernel_jobs and re-enables TTM buffer
functions, and if the SDMA ring stays not ready (for example when
amdgpu_ib_ring_tests() fails its IB test and clears ring->sched.ready
without failing resume), amdgpu_pmops_runtime_resume() returns without
calling amdgpu_device_settle_kept_rings().

With the SDMA scheduler running and sched.ready =3D=3D false,
amdgpu_ib_schedule() rejects TTM moves, VRAM clears, and VM PTE unmaps with
-EINVAL.  TTM and VM callers ignore fence errors (freeing pages still
mapped by GPU PTEs and skipping VRAM clears), and the -EINVAL stays on the
entity so drm_sched_entity_error() in amdgpu_job_prepare_job() permanently
poisons TTM move and VM PTE entities even after a later recovery succeeds.

> +	    READ_ONCE(adev->pcie_reset_ctx.reset_prepared))
> +		return;

[Severity: Medium]
Can this READ_ONCE() observe a stale reset_prepared =3D=3D true after PCI e=
rror
recovery has already released reset_domain->sem?

Both amdgpu_pci_recovery_failed() and amdgpu_pci_resume() release
reset_domain->sem before clearing pcie_reset_ctx.reset_prepared, and
callers such as amdgpu_switcheroo_set_state() and runtime PM do not hold
device_lock:

CPU0                              CPU1
amdgpu_pci_resume()               amdgpu_switcheroo_set_state()
  amdgpu_device_recovery_put_reset_lock()
                                  amdgpu_device_settle_kept_rings()
                                    READ_ONCE(...reset_prepared)  <-- true
                                    return;  <-- skips settle
  ...reset_prepared =3D false;

All three writes to pcie_reset_ctx.reset_prepared in
amdgpu_pci_error_detected(), amdgpu_pci_recovery_failed(), and
amdgpu_pci_resume() are also plain stores racing with READ_ONCE() here and
in amdgpu_device_complete_failed_work().  Clearing reset_prepared with
WRITE_ONCE() before releasing reset_domain->sem (and setting it with
WRITE_ONCE()) would close both the race window and the data race.

> +
> +	down_write(&adev->reset_domain->sem);

[Severity: High]
Can taking reset_domain->sem here cause an ABBA deadlock with runtime PM?

pm_runtime_suspended() is false while adev->dev is in RPM_SUSPENDING.  If
amdgpu_device_prepare() or amdgpu_device_suspend() fails during
amdgpu_pmops_runtime_suspend(), it calls amdgpu_device_settle_kept_rings()
and blocks on reset_domain->sem while holding adev->dev in RPM_SUSPENDING.

Meanwhile, a GPU recovery holding reset_domain->sem suspends the integrated
HDA audio function in amdgpu_device_suspend_display_audio() (dropping its
runtime PM supplier reference on adev->dev) and later calls
amdgpu_device_resume_display_audio() -> pm_runtime_resume() on the audio
function.  Because pci_create_device_link() links the audio function to
adev->dev with DL_FLAG_PM_RUNTIME, rpm_get_suppliers() calls
rpm_resume(adev->dev) and sleeps uninterruptibly waiting for RPM_SUSPENDING
to finish:

CPU0                              CPU1
----                              ----
RPM_SUSPENDING(adev->dev)
                                  down_write(&reset_domain->sem)
down_write(&reset_domain->sem)
                                  wait RPM_SUSPENDING(adev->dev)

 *** DEADLOCK ***

CPU0: amdgpu_pmops_runtime_suspend() -> amdgpu_device_prepare() ->
      amdgpu_device_settle_kept_rings()
CPU1: amdgpu_device_gpu_recover() -> amdgpu_device_gpu_resume() ->
      amdgpu_device_resume_display_audio() -> pm_runtime_resume() ->
      rpm_get_suppliers() -> rpm_resume()

> +	for (i =3D 0; i < AMDGPU_MAX_RINGS; ++i) {
> +		struct amdgpu_ring *ring =3D adev->rings[i];
> +
> +		if (!ring || ring->no_scheduler ||
> +		    !ring->sched_stopped_for_reset)
> +			continue;
> +
> +		if (amdgpu_ring_sched_ready(ring)) {
> +			drm_sched_wqueue_start(&ring->sched);
> +			ring->sched_stopped_for_reset =3D false;
> +		} else if (amdgpu_device_ring_keep_stopped(ring)) {
> +			drm_sched_wqueue_stop(&ring->sched);
> +		}
> +	}
> +	up_write(&adev->reset_domain->sem);
> +}

[Severity: Medium]
Can this race with driver unbind and runtime suspend because none of the
pre-checks, drm_dev_enter(), or ring->sched.sched_rq are checked under
reset_domain->sem?

amdgpu_pci_remove() calls amdgpu_device_complete_failed_work() to start
kept SDMA rings before drm_dev_unplug(), before pm_runtime_get_sync(), and
before vga_switcheroo_unregister_client() in amdgpu_device_fini_sw().  A
concurrent vga_switcheroo switch-on or failing runtime suspend can enter
amdgpu_device_settle_kept_rings() right afterward:

CPU0                              CPU1
amdgpu_pci_remove()               amdgpu_switcheroo_set_state()
  complete_failed_work()            settle_kept_rings()
    starts kept SDMA ring             down_write(&reset_domain->sem)
  drm_dev_unplug()                    drm_sched_wqueue_stop()  <-- re-stops
  ... waits on SDMA work  <-- hangs

Because amdgpu_device_fini_sw() also calls amdgpu_fence_driver_sw_fini() ->
drm_sched_fini() before vga_switcheroo_unregister_client(), omitting
drm_dev_enter() and a !ring->sched.sched_rq check also lets a concurrent
switch-on call drm_sched_wqueue_stop() on a torn-down scheduler.

On non-PX switcheroo clients with BACO runtime PM, switch-on can likewise
check pm_runtime_suspended() =3D=3D false before a concurrent runtime suspe=
nd
starts kept rings and enters amdgpu_device_evict_resources(), then re-stop
the kept SDMA ring and deadlock eviction.

[ ... ]

> @@ -5782,10 +5889,11 @@ static void amdgpu_device_halt_activities(struct =
amdgpu_device *adev,
>  		for (i =3D 0; i < AMDGPU_MAX_RINGS; ++i) {
>  			struct amdgpu_ring *ring =3D tmp_adev->rings[i];
> =20
> -			if (!amdgpu_ring_sched_ready(ring))
> +			if (!amdgpu_device_ring_sched_for_reset(ring))
>  				continue;
> =20
>  			drm_sched_wqueue_stop(&ring->sched);
> +			ring->sched_stopped_for_reset =3D !amdgpu_sriov_vf(tmp_adev);
> =20
>  			if (need_emergency_restart)
>  				amdgpu_job_stop_all_jobs_on_sched(&ring->sched);

[Severity: Low]
Should setting sched_stopped_for_reset be skipped when
need_emergency_restart is true?

When need_emergency_restart is set, amdgpu_device_gpu_recover() jumps to
reset_unlock with r =3D=3D 0 so the schedulers stay permanently stopped, wh=
ile
preserving any earlier non-zero reset_res.  Leaving sched_stopped_for_reset
set on ready rings lets a later amdgpu_device_settle_kept_rings() call
drm_sched_wqueue_start() and undo the emergency halt.

[ ... ]

> @@ -6011,6 +6122,43 @@ static void amdgpu_device_display_reset_failed(str=
uct list_head *device_list)

[ ... ]

> +static void amdgpu_device_sched_reset_failed(struct list_head *device_li=
st)
> +{
> +	struct amdgpu_device *tmp_adev =3D NULL;
> +	int i;
> +
> +	/* Order the reset_res store, see amdgpu_device_sched_resume() */
> +	smp_wmb();
> +
> +	list_for_each_entry(tmp_adev, device_list, reset_list) {
> +		for (i =3D 0; i < AMDGPU_MAX_RINGS; ++i) {
> +			struct amdgpu_ring *ring =3D tmp_adev->rings[i];
> +
> +			if (!ring || ring->no_scheduler ||
> +			    !ring->sched_stopped_for_reset ||
> +			    amdgpu_device_ring_keep_stopped(ring))
> +				continue;
> +
> +			drm_sched_wqueue_start(&ring->sched);
> +			/* A ring that is not ready is stopped again by the next recovery */
> +			if (amdgpu_ring_sched_ready(ring))
> +				ring->sched_stopped_for_reset =3D false;
> +		}
> +	}
> +}

[Severity: Medium]
Should this check !amdgpu_device_ring_sched_for_reset(ring) instead of
!ring->sched_stopped_for_reset, matching amdgpu_device_sched_resume()?

If a per-ring reset in amdgpu_job_timedout() fails after clearing
ring->sched.ready (for example in vpe_v_6_1_ring_stop()) and escalates to a
full recovery, amdgpu_device_halt_activities() skips that ring and leaves
sched_stopped_for_reset false.  If amdgpu_device_ip_resume_phase2() then
restores that ring to sched.ready =3D=3D true before another IP block fails,
this loop still skips it, leaving a ready ring permanently stopped and
hanging any jobs queued on it until unbind or suspend.

[ ... ]

> @@ -6295,8 +6443,11 @@ int amdgpu_device_gpu_recover(struct amdgpu_device=
 *adev,
>  	if (!amdgpu_sriov_vf(adev) &&
>  	    (r || !(job_signaled || need_emergency_restart)))
>  		atomic_set(&adev->reset_domain->reset_res, r);
> -	if (r)
> +	if (r) {
>  		amdgpu_device_clear_asic_reset_res(&device_list, reset_context);
> +		if (!amdgpu_sriov_vf(adev))
> +			amdgpu_device_sched_reset_failed(&device_list);
> +	}
>  	/* The device list is protected by the reset lock, released below */
>  	if (r && !amdgpu_sriov_vf(adev))
>  		amdgpu_device_wedged_collect(&device_list, &wedged);

[Severity: Medium]
Can starting the scheduler workqueues while reset_domain->sem is still
write-locked trigger a lockdep warning in amdgpu_device_skip_hw_access()?

amdgpu_device_sched_reset_failed() calls drm_sched_wqueue_start() before
amdgpu_device_wedged_collect(), amdgpu_device_display_reset_failed(), and
amdgpu_device_recovery_put_reset_lock() release reset_domain->sem:

CPU0                              kworker (submit_wq)
amdgpu_device_gpu_recover()
  /* holds write reset_domain->sem */
  amdgpu_device_sched_reset_failed()
    drm_sched_wqueue_start()
                                  amdgpu_job_run() (kernel job)
                                    amdgpu_ib_schedule() -> WREG32()
                                      amdgpu_device_skip_hw_access()
                                        down_read_trylock() fails
                                        lockdep_assert_held()  <-- WARN
  amdgpu_device_recovery_put_reset_lock()

amdgpu_device_settle_kept_rings() has the same window when it calls
drm_sched_wqueue_start() on ready rings before subsequent
drm_sched_wqueue_stop() calls and up_write(&adev->reset_domain->sem).  In
both paths, kernel jobs can also issue doorbell or MMIO writes concurrently
while reset_domain->sem is write-locked.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101000016.2000=
279-1-aaron.p.dyck@gmail.com?part=3D4
