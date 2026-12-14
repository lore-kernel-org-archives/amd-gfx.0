Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1294760A261D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 08:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aVfriOC3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A5E9A10E43C;
	Mon, 14 Dec 2026 08:22:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E422E10E43C
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 08:22:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E1F79612A7;
 Mon, 14 Dec 2026 08:22:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83CC91F01563;
 Mon, 14 Dec 2026 08:22:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797236549;
 bh=/ioemLcf/AAFwxIHLaCPD/WvaGDo2xVflAy/3vsyiqk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=aVfriOC35E2OvINWrEzL9NtPrxG29RkaKlThdsc5BbykEcji1tsvl6ZFdKE6vFbVh
 qQ34UJwXXwRQjvCgVllLX/YF8CRD7ZouEfw414rtZT0OvCppl3zRZakhth58iMEhh4
 i2LJYqYDtFa0bmUQ9jCX+iIEC2Hw7KI413rWAAeG9K/W5QyVYGw0Zj1qTVrqDYyhVw
 KKW+JWtkYwnBg+vTMgHOUru4nULyBzsY5tyD02UyrmD62GS2m7xEyeK+9hX1ZiGYKx
 MjUV/TSQGh0Pt4zs2bzYCjF/ibM109Au0+pgvIICRzQT28JIqkfCoFrkrdNBdnrPzb
 meWX20ZIXJ7sw==
Message-ID: <sashiko-outbox-268085@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/amdgpu: force complete HW fences only after the
 engines are stopped
To: "Dusica Milinkovic" <Dusica.Milinkovic@amd.com>
Cc: amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214080158.260301-1-Dusica.Milinkovic@amd.com>
References: <20261211141241.23975-1-Dusica.Milinkovic@amd.com>
 <20261214080158.260301-1-Dusica.Milinkovic@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 08:22:29 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/amdgpu: UVD VRAM fence accessed before VBIOS POST and GMC
  resume
- [High] drm/amdgpu: late fence completion deadlocks
  amdgpu_device_ip_suspend()
- [Medium] drm/amdgpu: force-completing fences races with unflushed XGMI
  reset work
--

commit fb71b4a41becfb08e23449b9a7a9c2202df322e4
Author: Dusica Milinkovic <Dusica.Milinkovic@amd.com>

drm/amdgpu: force complete HW fences only after the engines are stopped

This commit moves hardware fence force-completion out of
amdgpu_device_pre_asic_reset() into amdgpu_device_force_complete_fences(),
calling it after the ASIC reset or SR-IOV FLR has stopped the engines and
on reset error paths.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index b12da3d50be9d..68f1d868b6eb1 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c

[ ... ]

> @@ -5145,62 +5186,14 @@ int amdgpu_device_link_reset(struct amdgpu_device=
 *adev)
>  int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
>  				 struct amdgpu_reset_context *reset_context)
>  {
> -	struct amdgpu_job *job =3D NULL;
> -	struct dma_fence *fence =3D NULL;
>  	struct amdgpu_device *tmp_adev =3D reset_context->reset_req_dev;
>  	bool need_full_reset =3D
>  		test_bit(AMDGPU_NEED_FULL_RESET, &reset_context->flags);
>  	int i, r;
> =20
> -	if (reset_context->reset_req_dev =3D=3D adev)
> -		job =3D reset_context->job;
> -
>  	if (amdgpu_sriov_vf(adev))
>  		amdgpu_virt_pre_reset(adev);
> =20
> -	amdgpu_fence_driver_isr_toggle(adev, true);
> -
> -	if (job)
> -		fence =3D &job->hw_fence->base;
> -
> -	/* block all schedulers and reset given job's ring */
> -	for (i =3D 0; i < AMDGPU_MAX_RINGS; ++i) {
> -		struct amdgpu_ring *ring =3D adev->rings[i];
> -
> -		if (!amdgpu_ring_sched_ready(ring))
> -			continue;
> -
> -		/* after all hw jobs are reset, hw fence is meaningless, so force_comp=
letion */
> -		amdgpu_fence_driver_force_completion(ring, fence);
> -	}

[ ... ]

>  	r =3D amdgpu_reset_prepare_hwcontext(adev, reset_context);
>  	/* If reset handler not implemented, continue; otherwise return */
>  	if (r =3D=3D -EOPNOTSUPP)

[Severity: High]
Can deferring fence force-completion past amdgpu_device_ip_suspend()
deadlock GPU reset in amdgpu_dpm_compute_clocks()?

When amdgpu_device_pre_asic_reset() runs amdgpu_device_ip_suspend() before
force-completing fences, a hung ring still has ring->sched.ready set and
unsignaled HW fences pending.  On DCE 6 through 12 GPUs using DC with
PowerPlay or legacy DPM, phase 1 display suspend calls dm_suspend() ->
amdgpu_dm_commit_zero_streams() -> ... ->
dm_pp_apply_display_requirements() -> amdgpu_dpm_compute_clocks():

drivers/gpu/drm/amd/pm/amdgpu_dpm.c:amdgpu_dpm_compute_clocks() {
    ...
	for (i =3D 0; i < AMDGPU_MAX_RINGS; i++) {
		struct amdgpu_ring *ring =3D adev->rings[i];
		if (ring && ring->sched.ready)
			amdgpu_fence_wait_empty(ring);
	}
    ...
}

amdgpu_fence_wait_empty() does an uninterruptible dma_fence_wait(fence,
false) with no timeout on the hung ring's latest fence.  Because that
fence can only signal once this same reset thread reaches
amdgpu_do_asic_reset(), the reset deadlocks permanently while holding
adev->reset_domain->sem and dm->dc_lock.  On SI GPUs, vce_v1_0_suspend()
and uvd_v3_1_suspend() hit the same amdgpu_dpm_compute_clocks() wait in
phase 2 even without DC or active displays.

[ ... ]

> @@ -5432,6 +5425,9 @@ int amdgpu_do_asic_reset(struct list_head *device_l=
ist_handle,
>  		}
>  	}
> =20
> +	list_for_each_entry(tmp_adev, device_list_handle, reset_list)
> +		amdgpu_device_force_complete_fences(tmp_adev, reset_context);
> +
>  	if (!r && amdgpu_ras_intr_triggered()) {
>  		list_for_each_entry(tmp_adev, device_list_handle, reset_list) {
>  			amdgpu_ras_reset_error_count(tmp_adev,

[Severity: High]
Is it safe to force-complete UVD ring fences here before VBIOS POST and
GMC resume?

Unlike other rings whose fence writeback lives in GTT memory,
amdgpu_fence_driver_start_ring() places AMDGPU_RING_TYPE_UVD fences in
vcpu_bo, which amdgpu_uvd_sw_init() allocates in VRAM:

drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c:amdgpu_fence_driver_start_ring() {
    ...
	} else {
		/* put fence directly behind firmware */
		index =3D ALIGN(adev->uvd.fw->size, 8);
		ring->fence_drv.cpu_addr =3D adev->uvd.inst[ring->me].cpu_addr + index;
		ring->fence_drv.gpu_addr =3D adev->uvd.inst[ring->me].gpu_addr + index;
	}
    ...
}

Here, and in amdgpu_device_reset_sriov() before
amdgpu_device_ip_reinit_early_sriov(), amdgpu_fence_driver_force_completion=
()
writes sync_seq to BAR0 VRAM and reads it back in amdgpu_fence_process()
while the memory controller and VRAM aperture are uninitialized.  If the
write is dropped or readback returns 0xffffffff, pending UVD fences stay
unsignaled (or last_seq is corrupted to 0xffffffff), leaving waiters hung
and leaking dma_fence and runtime PM references.

[Severity: Medium]
Does this force-completion loop race with unflushed peer XGMI reset
workers when one hive node fails reset?

In amdgpu_do_asic_reset(), the flush_work(&tmp_adev->xgmi_reset_work) loop
just above breaks on the first node with a non-zero asic_reset_res without
flushing the remaining hive nodes.  Because amdgpu_device_xgmi_reset_func()
synchronizes hive->tb before amdgpu_asic_reset(), a peer worker can still
be executing ASIC reset while this loop runs:

Reset thread                       kworker (peer XGMI node)
amdgpu_do_asic_reset()
  queue_work(xgmi_reset_work)
                                   amdgpu_device_xgmi_reset_func()
                                     task_barrier_full(&hive->tb)
                                     amdgpu_asic_reset(peer)
  flush_work(node0->xgmi_reset_work)
  if (r) break;
  amdgpu_device_force_complete_fences(peer)  <-- peer still resetting

Signaling fences and calling amdgpu_fence_driver_isr_toggle() on the peer
device while its reset worker is still active breaks the stopped-engines
invariant.  The error fallback in amdgpu_device_asic_reset() hits the same
race if queue_work() fails with -EALREADY or aldebaran_mode2_perform_reset()
breaks out of its flush loop early.  Flushing every queued reset worker
before force-completing fences would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214080158.2603=
01-1-Dusica.Milinkovic@amd.com?part=3D1
