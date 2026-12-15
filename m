Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86200606A324
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfmbHbfa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 197C610EDDC;
	Tue, 15 Dec 2026 21:58:49 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 70E5C10EDDC
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:58:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 89A9060E01;
 Tue, 15 Dec 2026 21:58:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25F061F00936;
 Tue, 15 Dec 2026 21:58:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797371921;
 bh=28m10iV7yAzye73kcHlIT2kYweBKVtV0GUExKXs7bqU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JfmbHbfa4MaEbT3hu9aZnTzJBbxrAWI+Eqe4eIPzEx4mv15lYew17sNqodl+4qljF
 ueeTpbc54Qm9pTC1QDfE3Nx80bKiApfL4BOYiPYjbF0ArZeMFe/fnFbfmwL+/MOE3o
 V33UR4mBaWM/AE4C3Ds2Br+qzdMyc109cEfHjFAx0AilnD6USCc4h4EEM+4whnjDAa
 XFN+zwUz+foRbWGISbXjPDeztM//SCz7ly8ncUEccMeeg6YEeUS0eENS7cgCqGJyz1
 hBBm78yR/chC+jL2cz1NxmaBAAMzg0WJN7GSXNczSpGCm9jsnmbL4MGsjU97t1Lv8O
 AHkdpPwIWh+hA==
Message-ID: <sashiko-outbox-271499@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] drm/amdgpu: force complete HW fences only after the
 engines are stopped
To: "Dusica Milinkovic" <Dusica.Milinkovic@amd.com>
Cc: amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215213404.26293-1-Dusica.Milinkovic@amd.com>
References: <20261214133415.34718-1-Dusica.Milinkovic@amd.com>
 <20261215213404.26293-1-Dusica.Milinkovic@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 21:58:40 +0000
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] drm/amdgpu: armed UVD fallback_timer reads unposted VRAM during
  reset
- [High] drm/amdgpu: amdgpu_reset_perform_reset() signals running
  VCN/JPEG fences
- [High] drm/amdgpu: moving-target livelock in
  amdgpu_dpm_compute_clocks()
- [Medium] drm/amdgpu: XGMI flush_work() break races with
  force_complete_fences()
- [Medium] drm/amdgpu: fallback_timer re-arm race in
  force_completion_sw()
- [Medium] drm/amdgpu: UAF and pm_runtime underflow in
  amdgpu_fence_process_seq()
- [Medium] drm/amdgpu: amdgpu_dpm_compute_clocks() runs clock update
  after reset abort
- [Low] drm/amdgpu: missing Fixes trailer referencing commit
  2200edac745a
--

commit 0901313e543bb1689d0a55ba618ac77a927b57fb
Author: Dusica Milinkovic <Dusica.Milinkovic@amd.com>

> drm/amdgpu: force complete HW fences only after the engines are stopped
>
> [why]
> amdgpu_device_pre_asic_reset() force completes all HW fences while the
> engines which were not hung are still running. The memory of those jobs
> can then be freed or reused while the GPU still uses it, and the running
> engines can write an older seq over the force completed one. The first
> submission after the reset then waits for a seq which never arrives and
> the IB test times out. Seen on SR-IOV when a compute ring hangs while
> gfx is busy.
>
> [how]
> Move the force completion into amdgpu_device_force_complete_fences() and
> call it once the engines are stopped:
> - reset handler: between perform_reset and restore_hwcontext
> - default bare metal reset: after the ASIC reset
> - SR-IOV: right after the FLR
> - failed reset: still, so that the waiters are released
>
> Select the rings by fence_drv.initialized, which also covers KIQ and MES.
>
> The UVD fence is in VRAM, which isn't accessible after a full reset
> until the ASIC is posted again, so signal those fences in software only
> with the new amdgpu_fence_driver_force_completion_sw().
>
> amdgpu_dpm_compute_clocks() must not block the reset by waiting for the
> fences of a hung ring, so stop waiting there once a reset starts.
>
> v2: force complete after the ASIC reset, not after the suspend
> v3: handle the UVD fence in VRAM and the amdgpu_dpm_compute_clocks() wait
> v4: signal the UVD fences in software, stop the DPM wait once a reset
>     starts (Christian)
>
> Signed-off-by: Dusica Milinkovic <Dusica.Milinkovic@amd.com>

[Severity: Low]
This fixes the premature force completion introduced by commit 2200edac745a
("drm/amdgpu: force completion for gpu reset").  Should this include:

  Fixes: 2200edac745a ("drm/amdgpu: force completion for gpu reset")

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index b12da3d50be9d..3d213e24e9968 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c

[ ... ]

> @@ -5432,6 +5431,10 @@ int amdgpu_do_asic_reset(struct list_head *device_=
list_handle,
>  		}
>  	}
> =20
> +	list_for_each_entry(tmp_adev, device_list_handle, reset_list)
> +		amdgpu_device_force_complete_fences(tmp_adev, reset_context,
> +						    !need_full_reset);
> +
>  	if (!r && amdgpu_ras_intr_triggered()) {
>  		list_for_each_entry(tmp_adev, device_list_handle, reset_list) {
>  			amdgpu_ras_reset_error_count(tmp_adev,

[Severity: High]
Can an armed UVD fallback_timer fire during amdgpu_asic_reset() and read
unposted VRAM before timer_delete_sync() runs here?

Previously, amdgpu_device_pre_asic_reset() deleted fallback_timer before
the ASIC reset.  Now fallback_timer stays armed throughout full reset (and
SR-IOV FLR), where paths like psp_v3_1_mode1_reset() sleep 500 ms (matching
AMDGPU_FENCE_JIFFIES_TIMEOUT) while BAR0 VRAM is unposted:

CPU0 (reset)                      softirq
amdgpu_asic_reset()
  psp_v3_1_mode1_reset()
    msleep(500)  /* VRAM unposted */
                                  amdgpu_fence_fallback()
                                    amdgpu_fence_process()
                                      amdgpu_fence_read()
                                        *drv->cpu_addr  <-- unposted VRAM
amdgpu_device_force_complete_fences()
  timer_delete_sync()

Reading unposted BAR0 VRAM risks PCIe bus errors or returns 0xffffffff,
which corrupts drv->last_seq, prematurely signals pending UVD fences with
error 0 instead of -ETIME/-ECANCELED, and re-arms fallback_timer.

[ ... ]

> @@ -5717,12 +5722,22 @@ static int amdgpu_device_asic_reset(struct amdgpu=
_device *adev,
>  			amdgpu_virt_release_full_gpu(adev, true);
>  			goto retry;
>  		}
> -		if (r)
> +		if (r) {
> +			/* the FLR may have never happened, still release the waiters */
> +			amdgpu_device_force_complete_fences(adev, reset_context, false);
>  			adev->asic_reset_res =3D r;
> +		}
>  	} else {
>  		r =3D amdgpu_do_asic_reset(device_list, reset_context);
>  		if (r && r =3D=3D -EAGAIN)
>  			goto retry;
> +		if (r) {
> +			/* the ASIC may have never been reset, still release the waiters */
> +			list_for_each_entry(tmp_adev, device_list, reset_list)
> +				amdgpu_device_force_complete_fences(tmp_adev,
> +								    reset_context,
> +								    false);
> +		}
>  	}

[Severity: Medium]
Does amdgpu_device_force_complete_fences() race with still-running XGMI
peer reset works when a non-last hive node fails reset?

Both amdgpu_do_asic_reset() and aldebaran_mode2_perform_reset() break out
of their flush_work() loop on the first failed node (and
amdgpu_do_asic_reset() also jumps to out if queue_work() fails), leaving
the remaining peers' reset works executing concurrently while
amdgpu_device_force_complete_fences() toggles IRQs and signals their
fences.  While flushing all works on BACO failure can hang in
task_barrier_exit(), aldebaran_mode2_perform_reset() and non-BACO XGMI
resets do not have that barrier hazard.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_fence.c
> index 66ff53ad52f83..df234b48c5bc8 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c

[ ... ]

> @@ -212,7 +205,7 @@ bool amdgpu_fence_process(struct amdgpu_ring *ring)
> =20
>  	do {
>  		last_seq =3D atomic_read(&ring->fence_drv.last_seq);
> -		seq =3D amdgpu_fence_read(ring);
> +		seq =3D read_mem ? amdgpu_fence_read(ring) : drv->sync_seq;
> =20
>  	} while (atomic_cmpxchg(&drv->last_seq, last_seq, seq) !=3D last_seq);

[Severity: Medium]
Can mixing read_mem=3Dfalse with concurrent read_mem=3Dtrue callers move
drv->last_seq backwards and cause a use-after-free and runtime PM refcount
underflow?

amdgpu_fence_driver_force_completion_sw() advances drv->last_seq to
drv->sync_seq without updating *drv->cpu_addr, while
amdgpu_debugfs_fence_info_show() calls amdgpu_fence_process() without
holding reset_domain->sem or being blocked by
amdgpu_fence_driver_isr_toggle():

CPU0 (reset)                    CPU1 (debugfs)
amdgpu_fence_process_seq(..., false)
  cmpxchg(last_seq, 2, 5)
  /* walks slots 3..5 */        amdgpu_debugfs_fence_info_show()
                                  amdgpu_fence_process()
                                    amdgpu_fence_read() -> 4 (stale)
                                    cmpxchg(last_seq, 5, 4)
                                    /* walks slots 6..mask, 0..4 */
  fence =3D *ptr (slot 3)         fence =3D *ptr (slot 3)
  dma_fence_put(fence)          dma_fence_put(fence)  <-- double put / UAF

Because amdgpu_fence_process_seq() loads and clears *ptr non-atomically,
both threads can fetch the same fence pointer and both call
dma_fence_put() and pm_runtime_put_autosuspend().

[ ... ]

> +void amdgpu_fence_driver_force_completion_sw(struct amdgpu_ring *ring,
> +					     struct dma_fence *timedout_fence)
> +{
> +	/* the fallback timer reads the fence memory */
> +	timer_delete_sync(&ring->fence_drv.fallback_timer);
> +
> +	amdgpu_fence_driver_set_reset_errors(ring, timedout_fence);
> +	amdgpu_fence_process_seq(ring, false);
> +}

[Severity: Medium]
Can a concurrent waiter re-arm fallback_timer between timer_delete_sync()
and dma_fence_signal() inside amdgpu_fence_process_seq()?

CPU0 (reset)                      CPU1 (waiter)
force_completion_sw()
  timer_delete_sync()
  amdgpu_fence_process_seq()
    timer_delete()
                                  dma_fence_enable_signaling()
                                    amdgpu_fence_schedule_fallback()
    dma_fence_signal(fence)
/* returns with timer armed */    /* 500 ms later: reads unposted VRAM */

If a waiter enables signaling on a UVD fence before
DMA_FENCE_FLAG_SIGNALED_BIT is set, fallback_timer stays armed and later
reads inaccessible or uninitialized UVD VRAM, corrupting drv->last_seq.
Deleting the timer again after amdgpu_fence_process_seq(ring, false)
closes this window once all fences are signaled.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_reset.c
> index c8016fa55a92f..ae8423a41f85b 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c

[ ... ]

> @@ -263,6 +264,15 @@ int amdgpu_reset_perform_reset(struct amdgpu_device =
*adev,
>  	if (ret)
>  		return ret;
> =20
> +	/* prepare_hwcontext doesn't stop all engines, only the reset does */
> +	if (reset_context->method !=3D AMD_RESET_METHOD_ON_INIT &&
> +	    reset_context->reset_device_list) {
> +		list_for_each_entry(tmp_adev, reset_context->reset_device_list,
> +				    reset_list)
> +			amdgpu_device_force_complete_fences(tmp_adev, reset_context,
> +							    true);
> +	}
> +
>  	return reset_handler->restore_hwcontext(adev->reset_cntl,
>  						reset_context);
>  }

[Severity: High]
Does Mode-2 reset actually stop VCN and JPEG before
amdgpu_device_force_complete_fences() signals all initialized rings?

All four Mode-2 handlers (aldebaran, sienna_cichlid, smu_v13_0_10, and
soc_v1_0) only suspend and restore GFX, SDMA, and optionally IH or MES,
leaving VCN and JPEG running (smu_v13_0_10 and soc_v1_0 never clear PCI
bus mastering, and aldebaran/sienna_cichlid re-enable it before
perform_reset() returns).  Signaling VCN and JPEG fences while those
engines are still active allows GTT buffers to be unmapped and freed
mid-DMA (use-after-free or IOMMU faults), and lets the running engines
overwrite the force-completed sequence number in adev->wb.wb so
amdgpu_ib_ring_tests() in restore_hwcontext() times out.

> diff --git a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c b/drivers/gpu/drm/amd/pm=
/amdgpu_dpm.c
> index 081335f626994..d411e9113ebcd 100644
> --- a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
> +++ b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
> @@ -578,8 +578,17 @@ void amdgpu_dpm_compute_clocks(struct amdgpu_device =
*adev)
> =20
>  	for (i =3D 0; i < AMDGPU_MAX_RINGS; i++) {
>  		struct amdgpu_ring *ring =3D adev->rings[i];
> -		if (ring && ring->sched.ready)
> -			amdgpu_fence_wait_empty(ring);
> +
> +		if (!ring || !ring->sched.ready)
> +			continue;
> +
> +		/*
> +		 * Don't block a reset, the fences of a hung ring are only force
> +		 * completed after the ASIC reset.
> +		 */
> +		while (!amdgpu_in_reset(adev) &&
> +		       !amdgpu_fence_wait_empty_timeout(ring, msecs_to_jiffies(10)))
> +			;

[Severity: High]
Can this loop livelock under sustained GPU load?

amdgpu_fence_wait_empty_timeout() re-reads ring->fence_drv.sync_seq on
every call, so whenever ring completion latency exceeds 10 ms (such as 60
FPS rendering or pipelined compute), each timeout discards the previous
fence and starts waiting on newly submitted fences instead.  This can
indefinitely stall callers such as dm_pp_apply_display_requirements()
(holding dm->dc_lock) or SI UVD/VCE submission until GPU work stops or a
reset occurs.  Capturing the target dma_fence once per ring outside the
loop and calling dma_fence_wait_timeout() on that fixed fence avoids
chasing newer submissions.

>  	}
> =20
>  	mutex_lock(&adev->pm.mutex);

[Severity: Medium]
When the wait loop breaks out because amdgpu_in_reset(adev) became true,
should amdgpu_dpm_compute_clocks() return instead of falling through to
pp_funcs->pm_compute_clocks()?

Non-reset callers such as dm_pp_apply_display_requirements() and DPM sysfs
handlers do not hold adev->reset_domain->sem, so falling through issues
SMU/MMIO register accesses concurrently with GPU reset while engines may
still be running, and triggers lockdep_assert_held(&adev->reset_domain->sem)
in amdgpu_device_skip_hw_access().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215213404.2629=
3-1-Dusica.Milinkovic@amd.com?part=3D1
