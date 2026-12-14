Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB1B606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJE+I5IM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEA7C10E69A;
	Mon, 14 Dec 2026 13:58:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20F4210E69A
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 13:58:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4CFF961133;
 Mon, 14 Dec 2026 13:58:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E06A31F00936;
 Mon, 14 Dec 2026 13:58:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797256685;
 bh=sEEPKF/0MEZUDGrpv0/h8iq3gCn3jpbqHv/LYBL+on4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZJE+I5IMrmrLzmzD6vO31xuqHWOStddIJur1JF1CK29YxfVtF1X3FrHr+TgEnc02n
 wlBEHNMFTqSCC3br9vHdFqEFn9Scis8Grd5VB5grqW5KF+SeXY6FaWyBUG+z2WLn0t
 kb6N4bOjeYk4kL/KuiTvwVEc9/2eoRopVr61WUGPZURQCMgAyLEX3p7f5bKwbrq3LR
 NoFyZsgFes5gyeCVI9vZcNfEj+RQdOOdWqus/LEJ+rdKLQjt8H08UkCuNt3qLkcyBQ
 2DVVW7LBjnuTghNjty5V5rWzUxHTcp/E/Yxdb8kckmqEX7lKkoJaMYltAZn1T/Euf7
 BX25/b6kFqM5Q==
Message-ID: <sashiko-outbox-268656@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/amdgpu: force complete HW fences only after the
 engines are stopped
To: "Dusica Milinkovic" <Dusica.Milinkovic@amd.com>
Cc: amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214133415.34718-1-Dusica.Milinkovic@amd.com>
References: <20261211141241.23975-1-Dusica.Milinkovic@amd.com>
 <20261214133415.34718-1-Dusica.Milinkovic@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 13:58:04 +0000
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
- [High] drm/amdgpu: armed UVD fallback_timer reads unposted or zeroed
  VRAM during reset
- [High] drm/amdgpu: deadlock between amdgpu_dpm_compute_clocks() and
  reset IP suspend
- [Medium] drm/amdgpu: amdgpu_uvd_resume() overwrites timed-out UVD
  fence error to -ECANCELED
- [Medium] drm/amdgpu: amdgpu_uvd_resume() skips UVD fence completion
  when saved_bo is set
- [Medium] drm/amdgpu: reset failure fallback touches unposted UVD VRAM
  fence
- [Medium] drm/amdgpu: failed ip_suspend skips amdgpu_uvd_resume() and
  orphans UVD fences
--

commit 6a6ae744718eee316f6261b718beaa011f3dcfd6
Author: Dusica Milinkovic <Dusica.Milinkovic@amd.com>

drm/amdgpu: force complete HW fences only after the engines are stopped

This patch moves HW fence force completion out of
amdgpu_device_pre_asic_reset() into amdgpu_device_force_complete_fences()
called after the engines have stopped, skips VRAM-backed UVD fences on
bare-metal full resets, and avoids waiting on ring fences in
amdgpu_dpm_compute_clocks() during a reset.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index b12da3d50be9d..24ea8a3c0cc33 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> @@ -4894,6 +4894,53 @@ int amdgpu_device_resume(struct drm_device *dev, b=
ool notify_clients)
>  	return 0;
>  }
> =20
> +void amdgpu_device_force_complete_fences(struct amdgpu_device *adev,
> +					 struct amdgpu_reset_context *reset_context,
> +					 bool skip_vram_fences)
> +{
> +	struct dma_fence *fence =3D NULL;
> +	int i;
> +
> +	if (reset_context->reset_req_dev =3D=3D adev && reset_context->job)
> +		fence =3D &reset_context->job->hw_fence->base;
> +
> +	amdgpu_fence_driver_isr_toggle(adev, true);
> +
> +	for (i =3D 0; i < AMDGPU_MAX_RINGS; ++i) {
> +		struct amdgpu_ring *ring =3D adev->rings[i];
> +
> +		if (!ring || !ring->fence_drv.initialized)
> +			continue;
> +
> +		if (skip_vram_fences && ring->funcs->type =3D=3D AMDGPU_RING_TYPE_UVD)
> +			continue;
> +
> +		amdgpu_fence_driver_force_completion(ring, fence);
> +	}
> +
> +	amdgpu_fence_driver_isr_toggle(adev, false);
> +}

[Severity: High]
Can skipping the UVD ring here leave ring->fence_drv.fallback_timer armed
while UVD VRAM is unposted or zeroed?

When a UVD fence is pending, amdgpu_fence_enable_signaling() arms
fallback_timer (500 ms).  amdgpu_fence_driver_isr_toggle() only disables
the IRQ and does not stop the timer, while full ASIC reset, VBIOS POST, and
firmware reload routinely exceed 500 ms:

CPU0                                  <softirq>
amdgpu_asic_reset()
amdgpu_device_force_complete_fences(..., true)
  /* skips UVD, timer stays armed */
amdgpu_device_asic_init()             amdgpu_fence_fallback()
                                        amdgpu_fence_process()
                                          amdgpu_fence_read()
                                            *drv->cpu_addr <-- unposted VRAM

Reading unposted BAR0 VRAM (or zeroed VRAM after memset_io() in
amdgpu_uvd_resume()) risks PCIe errors or returns 0xffffffff (or 0),
causing amdgpu_fence_process() to corrupt drv->last_seq and prematurely
signal pending UVD fences with error 0 instead of -ETIME/-ECANCELED.
Stopping fallback_timer with timer_delete_sync() before skipping UVD would
prevent this.

[Severity: Medium]
Does deferring UVD fence completion to amdgpu_uvd_resume() break
AMDGPU_CTX_QUERY2_FLAGS_GUILTY reporting when a UVD job times out?

amdgpu_job_timedout() sets s_fence->finished.error to -ETIME, but
amdgpu_uvd_resume() calls amdgpu_fence_driver_force_completion() with
timedout_fence =3D=3D NULL.  That marks the timed-out UVD hw_fence with
-ECANCELED, and drm_sched_job_done_cb() -> drm_sched_fence_finished()
overwrites s_fence->finished.error from -ETIME to -ECANCELED.  Because
amdgpu_ctx_guilty() checks strictly for -ETIME, AMDGPU_CTX_OP_QUERY_STATE2
no longer reports AMDGPU_CTX_QUERY2_FLAGS_GUILTY for the guilty UVD
context.

[ ... ]

> @@ -5432,6 +5434,10 @@ int amdgpu_do_asic_reset(struct list_head *device_=
list_handle,
>  		}
>  	}
> =20
> +	list_for_each_entry(tmp_adev, device_list_handle, reset_list)
> +		amdgpu_device_force_complete_fences(tmp_adev, reset_context,
> +						    need_full_reset);
> +
>  	if (!r && amdgpu_ras_intr_triggered()) {

[Severity: Medium]
What happens if a bare-metal full reset runs while
adev->uvd.inst[i].saved_bo is non-NULL?

During system suspend, amdgpu_device_prepare() ->
amdgpu_uvd_prepare_suspend() saves the pre-reset UVD VCPU BO (including the
VRAM fence) into saved_bo.  If a GPU hang triggers recovery before
amdgpu_device_suspend() finishes, amdgpu_do_asic_reset() skips UVD fences
and amdgpu_uvd_resume() takes the saved_bo !=3D NULL branch:

drivers/gpu/drm/amd/amdgpu/amdgpu_uvd.c:amdgpu_uvd_resume() {
    ...
	if (adev->uvd.inst[i].saved_bo !=3D NULL) {
		if (drm_dev_enter(adev_to_drm(adev), &idx)) {
			memcpy_toio(ptr, adev->uvd.inst[i].saved_bo, size);
			drm_dev_exit(idx);
		}
		kvfree(adev->uvd.inst[i].saved_bo);
		adev->uvd.inst[i].saved_bo =3D NULL;
	} else {
		...
		if (adev->uvd.inst[i].ring.fence_drv.initialized)
			amdgpu_fence_driver_force_completion(&adev->uvd.inst[i].ring, NULL);
	}
}

That restores the stale fence sequence and skips
amdgpu_fence_driver_force_completion().  On UVD 6.0,
uvd_v6_0_ring_emit_pipeline_sync() then waits forever for sync_seq during
amdgpu_ib_ring_tests(), timing out and disabling the UVD ring
(ring->sched.ready =3D false); on other UVD versions, a passing IB test
signals hung or canceled fences with status 0, or leaves them unsignaled if
the ring was already not ready.

[Severity: Medium]
Can a failed amdgpu_device_ip_suspend() in amdgpu_device_pre_asic_reset()
leave UVD fences permanently unsignaled?

amdgpu_device_asic_reset() continues into amdgpu_do_asic_reset() even when
amdgpu_device_ip_suspend() fails.  If suspend fails in phase 1 (or unwinds
in phase 2), UVD's ip_block.status.hw remains true, so
amdgpu_device_ip_resume_phase2() skips uvd_v*_resume() and
amdgpu_uvd_resume() never runs.

On the first pass, amdgpu_ib_ring_tests() times out on the unresumed UVD
ring, sets ring->sched.ready =3D false, and returns -EAGAIN.  If suspend
fails again on retry, amdgpu_ib_ring_tests() skips the now non-ready UVD
ring and returns 0, leaving pending UVD fences permanently orphaned and
leaking their dma_fence and runtime PM references.

[ ... ]

> @@ -5717,12 +5725,22 @@ static int amdgpu_device_asic_reset(struct amdgpu=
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
Does passing skip_vram_fences =3D false here access unposted UVD VRAM when
the reset fails before VBIOS POST?

If amdgpu_asic_reset() fails, or amdgpu_device_reinit_after_reset() fails
in amdgpu_device_asic_init() or amdgpu_device_ip_resume_phase1(),
amdgpu_do_asic_reset() returns an error while BAR0 VRAM is still unposted.
Calling amdgpu_device_force_complete_fences() with skip_vram_fences =3D fal=
se
then runs amdgpu_fence_write() and amdgpu_fence_read() directly against
UVD's VRAM-backed drv->cpu_addr.

Besides risking PCIe errors on unposted VRAM, if the readback returns
0xffffffff, amdgpu_fence_process() sets drv->last_seq to 0xffffffff and
stops at num_fences_mask, leaving wrapped UVD fence slots unsignaled and
leaking their dma_fence and runtime PM references.

> diff --git a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c b/drivers/gpu/drm/amd/pm=
/amdgpu_dpm.c
> index 081335f626994..4cfe951871a1b 100644
> --- a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
> +++ b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
> @@ -576,10 +576,17 @@ void amdgpu_dpm_compute_clocks(struct amdgpu_device=
 *adev)
>  	if (adev->mode_info.num_crtc)
>  		amdgpu_display_bandwidth_update(adev);
> =20
> -	for (i =3D 0; i < AMDGPU_MAX_RINGS; i++) {
> -		struct amdgpu_ring *ring =3D adev->rings[i];
> -		if (ring && ring->sched.ready)
> -			amdgpu_fence_wait_empty(ring);
> +	/*
> +	 * During a reset the fences of a hung ring are only force completed
> +	 * after the ASIC reset, waiting for them here would never return.
> +	 */
> +	if (!amdgpu_in_reset(adev)) {
> +		for (i =3D 0; i < AMDGPU_MAX_RINGS; i++) {
> +			struct amdgpu_ring *ring =3D adev->rings[i];
> +
> +			if (ring && ring->sched.ready)
> +				amdgpu_fence_wait_empty(ring);
> +		}
>  	}

[Severity: High]
Can checking amdgpu_in_reset() once before amdgpu_fence_wait_empty() still
ABBA deadlock the reset thread with display commits or SI UVD/VCE idle
work?

Between a ring hang and TDR setting in_gpu_reset, a concurrent caller
passes the amdgpu_in_reset() check and enters an uninterruptible, unbounded
dma_fence_wait() on the hung ring while holding a lock that IP suspend
needs.  On DCE 6-12 with DC and PowerPlay or legacy DPM,
amdgpu_dm_commit_streams() holds dm->dc_lock across
amdgpu_dpm_compute_clocks():

CPU0                              CPU1
----                              ----
lock(&dm->dc_lock)
  amdgpu_fence_wait_empty()
                                  lock(&reset_domain->sem)
                                  amdgpu_device_pre_asic_reset()
                                    dm_suspend()
                                      lock(&dm->dc_lock)
(waits for hung fence)

 *** DEADLOCK ***

CPU0: amdgpu_dm_commit_streams() -> dc_commit_streams() ->
      dm_pp_apply_display_requirements() -> amdgpu_dpm_compute_clocks()
CPU1: amdgpu_device_gpu_recover() -> amdgpu_device_pre_asic_reset() ->
      amdgpu_device_ip_suspend() -> dm_suspend()

Previously, amdgpu_device_pre_asic_reset() force-completed fences before
amdgpu_device_ip_suspend(), waking CPU0.  Now CPU1 cannot reach
amdgpu_device_force_complete_fences() until dm_suspend() finishes,
permanently wedging GPU recovery.

The same deadlock hits SI GPUs when amdgpu_uvd_idle_work_handler() or
amdgpu_vce_idle_work_handler() blocks in amdgpu_dpm_compute_clocks() while
uvd_v3_1_suspend() or vce_v1_0_suspend() waits in
cancel_delayed_work_sync().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214133415.3471=
8-1-Dusica.Milinkovic@amd.com?part=3D1
