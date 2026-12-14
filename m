Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F15D606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 22:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uNz2urA8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27DAC10E810;
	Mon, 14 Dec 2026 22:47:50 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 66D5F10E810
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 22:47:44 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-490d59c3f0aso50585f8f.1
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 14:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797288463; x=1797893263; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=yCmViAknMCwAeMiERi/Gtitfrqq8/tw6WEv9cELwPNU=;
 b=uNz2urA8oZsoeBo6nBIjUjFK4Wk4kz8CO8lME3SRNQIWuPZSSClU7bQipK1HjyCbNm
 wgL5O0IRCrRHuEaCAFb4DoXMKiWFmStYkwL8+KB45xEUQci4n0QmDvGjrPf6VKJZMHZX
 uSfvns3SZD6bJmGazNHX+s5uDTp8Vqurrc17WV2LODQ9d1KIcrUUsaZ2XO/CAG5F4H5G
 oMu8DEWMlPapD/duvkM+l36lwuEJfBujGWUiEFlVafndBwj5JtPzCtAtTzhQV3/oU7wq
 d6/9z+6inCwadAzUUz6dN8/f/9qV1KJEWJEyAK/EYpMWFq2t1WXTv8lb9HcWFvpFuwrD
 d3Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797288463; x=1797893263;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yCmViAknMCwAeMiERi/Gtitfrqq8/tw6WEv9cELwPNU=;
 b=fSaFE7YEG2ho9/P7YAZLNhGve8uUGtFnn+RHEI3XvgpQy5p80ODZ5ZQXgtzoFRhMLQ
 Ga5hkQ25X1InUBAvFlwvXKx0wWPS5jEtUJtKF3ulwskb2+I+4QxguIYI3xpT2EpCG2yn
 kV1uxZ7lB6/pEO3F1SlJb1e4qujKWXcywgJBjYbGE2iOX0A0B7uqB0eweHWPc49sDn3x
 03YMgDAvkXIUtKQMZLElMmhpcYkZFqxDB7Oa5XqkB4WrwHIL7QGIclYrPAHiA2wmS3aR
 WAjwKd/kskckChLmvu7sqU97LO0lYBzwLoqwJTU0MSrhs+imkUNDFZfYNaiLQQOxROkV
 mm3A==
X-Gm-Message-State: AB4q+uGBw0IIwj5/dXOJBFsjUM6wNZSDhl+tvVPbkS8ny84eBpPmVH6Q
 LN+T2a2TBtQd/xHNkDOsrysWThtaTqW2E1qRRXMJWsTMFhMSPActjpS+
X-Gm-Gg: AZFdTZcJhTwhtuSGFzrRD4AC0a58r1+kw14ljEOyZmmLGbzcObM1DQtb7GqPtDoZGw3
 CzJzLOitnlGdN9KFGFJlFiCpoREvRU7T6rg8qHcxRmm9mu5NEe3D6LDgw/UuTQNqjY9wBOhnShT
 YeQXn551KAgYiKVgESg9O2u3ZcRLaPjWz8QzoOhCJa3pz3virwBVnVwmMNg0O+2wRMxiC6wYogj
 q6p67hoj7+nE++3vQPRKjpT+U1mYm9nJvX9/MJ5PTyJKg2yfE8PnLrebHOJuMngoHMHMDltA2nj
 RvP/J8EZPKIrq4wcOy2yhHfCm548sI9nrSL2D/hEwDRGvhBdfDjHg7Fg+lkVzrXcWAUG+TivwXL
 iXj1oykAGVKxMCH6VY2PGFjUAwfbaJHReF/33x8QLUbzVRux95umU3FQ6zq0lx8XwCV2vZ1V+Gp
 F37S+QQw2CnQrk/T+VVzXrMjDqA2vxmQT6EySuMsLyF9h8jQIwD8gGwTj+CHridV/gg2Az8G0Rb
 rxU2XQabNgF6YxTmTAAJR3G7CGZvHUZVElQRzf82EMSso1/zC6lyNAPzerJi1Hg3vo2wf30lt2D
 Tpx9GD16RnLHFAeLYv5XkLVrT1uXZ6RuZDe5f30=
X-Received: by 2002:a05:6000:2911:b0:49d:7e8c:e89c with SMTP id
 ffacd0b85a97d-4e9242b2bb7mr217062f8f.42.1797288462535; 
 Mon, 14 Dec 2026 14:47:42 -0800 (PST)
Received: from [10.131.91.174] ([79.117.174.17])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e90186efdasm952276f8f.5.2026.12.14.14.47.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 14:47:41 -0800 (PST)
Message-ID: <5ba2c91aa7c61593c2ba00934bb066118d6287fc.camel@gmail.com>
Subject: Re: [PATCH v3] drm/amdgpu: force complete HW fences only after the
 engines are stopped
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: Dusica Milinkovic <Dusica.Milinkovic@amd.com>, Christian
 =?ISO-8859-1?Q?K=F6nig?=	 <christian.koenig@amd.com>, Alex Deucher
 <alexander.deucher@amd.com>, Jesse Zhang <jesse.zhang@amd.com>
Cc: amd-gfx@lists.freedesktop.org
Date: Mon, 14 Dec 2026 23:47:40 +0100
In-Reply-To: <20261214133415.34718-1-Dusica.Milinkovic@amd.com>
References: <20261211141241.23975-1-Dusica.Milinkovic@amd.com>
 <20261214133415.34718-1-Dusica.Milinkovic@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-14 at 14:34 +0100, Dusica Milinkovic wrote:
> [why]
> amdgpu_device_pre_asic_reset() force completes all HW fences before
> the
> engines are stopped. Engines which were not hung keep executing until
> the ASIC reset (bare metal) or until the FLR done by the host (SR-
> IOV).
> This has two consequences:
>=20
> - the fences are signaled while the engines can still access the
> memory of
> =C2=A0 those jobs, so it can be freed or reused while the GPU still uses
> it.

Are you sure about this?
AFAIK the GPU reset is done in the DRM scheduler's timed out callback,
and it is not allowed to allocate or free memory in that situation.

> - the still running engines write an older seq over the force
> completed
> =C2=A0 one. After the reset the first submission emits a pipeline sync
> waiting
> =C2=A0 for sync_seq, which never arrives, the IB test times out and the
> reset
> =C2=A0 fails.

This sounds more concerning, is there a way to reproduce this on bare
metal or is it an SR-IOV only issue?

>=20
> The second one is seen on an SR-IOV VF where a compute ring hangs
> while
> a gfx workload is running: the IB test after the VF FLR fails with
> -ETIMEDOUT, accel_working stays false and the reset only succeeds on
> the
> retry.
>=20
> [how]
> Move the force completion into amdgpu_device_force_complete_fences()
> and
> call it only once the engines are stopped and before anything is
> reinitialized:
>=20
> - bare metal, reset handler: in amdgpu_reset_perform_reset() between
> =C2=A0 perform_reset and restore_hwcontext, since prepare_hwcontext
> doesn't
> =C2=A0 stop all engines.
> - bare metal, default method: in amdgpu_do_asic_reset() after the
> ASIC
> =C2=A0 reset and before amdgpu_device_reinit_after_reset().
> - SR-IOV: in amdgpu_device_reset_sriov(), right after the FLR.
>=20
> Stopping the engines clears sched.ready of some rings (KIQ, MES,
> VPE), so
> the rings are selected by fence_drv.initialized like
> amdgpu_fence_driver_hw_fini() does. That single loop over adev->rings
> also
> covers the MES and KIQ rings, so their separate loops are dropped.
>=20
> The UVD fence is in VRAM, which can't be accessed after a full ASIC
> reset
> until the ASIC is posted again. Skip it after a full reset in
> amdgpu_do_asic_reset(), amdgpu_uvd_resume() force completes it during
> the
> resume.
>=20
> amdgpu_dpm_compute_clocks() waits for the fences of all rings. It's
> called
> from the display and SI UVD/VCE suspend, which now runs before the
> fences
> are force completed, so skip that wait during a reset. It never
> waited for
> anything during a reset before, since all fences were already
> signaled.
>=20
> If the reset gives up (SR-IOV RMA, no FLR after the retries, or a
> failed
> bare metal reset) the fences are still force completed so that the
> waiters are released.
>=20
> v2: on bare metal force complete after the actual ASIC reset instead
> of
> =C2=A0=C2=A0=C2=A0 at the end of amdgpu_device_pre_asic_reset(). The mode=
2
> =C2=A0=C2=A0=C2=A0 prepare_hwcontext handlers don't stop all engines and =
a failed
> =C2=A0=C2=A0=C2=A0 amdgpu_device_ip_suspend() leaves them running.
> v3: don't touch the UVD fence in VRAM before the ASIC is posted
> again,
> =C2=A0=C2=A0=C2=A0 don't wait for the fences in amdgpu_dpm_compute_clocks=
() during a
> =C2=A0=C2=A0=C2=A0 reset.
>=20
> Signed-off-by: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
> ---
> Testing:
> - SR-IOV VF: compute queue hang while gfx workload is running.
> Without the
> =C2=A0 patch the IB test after the VF FLR fails with -ETIMEDOUT and the
> reset
> =C2=A0 only succeeds on the retry. With the patch the first reset succeed=
s
> =C2=A0 and FurMark can be started again.
> - Bare metal: mode2 reset (amdgpu.reset_method=3D3) triggered through
> =C2=A0 amdgpu_gpu_recover in debugfs while FurMark is running. Without th=
e
> =C2=A0 patch the IB test after the reset fails, with the patch the reset
> =C2=A0 succeeds.
> - The v3 changes only affect ASICs with UVD or with legacy
> DPM/powerplay,
> =C2=A0 they are not tested.
>=20
> XGMI (Sashiko): when a hive node fails the ASIC reset, the flush loop
> in
> amdgpu_do_asic_reset() stops at that node and the fences of the other
> nodes are force completed while their reset work may still run.
> That's
> the "reset gave up" case, before this patch the fences were signaled
> even
> earlier, before anything was stopped. Flushing all reset works there
> isn't safe either: with BACO a node failing
> amdgpu_device_baco_enter()
> never reaches task_barrier_exit(), so the other workers never finish.
>=20
> UVD on SR-IOV (Sashiko): the UVD fence is still force completed right
> after the FLR in amdgpu_device_reset_sriov(). The VF reinit calls
> hw_init
> and not resume for UVD, so amdgpu_uvd_resume() doesn't run and
> skipping
> it there would leave the UVD fences unsignaled. The memory controller
> of
> a VF is owned by the host, which has already reinitialized it when
> the
> FLR completes, so VRAM should be accessible at that point. I haven't
> verified that, UVD with SR-IOV only exists on Vega10 VFs.
>=20
> =C2=A0drivers/gpu/drm/amd/amdgpu/amdgpu.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 |=C2=A0=C2=A0 4 +
> =C2=A0drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 118 ++++++++++++------=
-
> --
> =C2=A0drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c=C2=A0 |=C2=A0 10 ++
> =C2=A0drivers/gpu/drm/amd/pm/amdgpu_dpm.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 |=C2=A0 15 ++-
> =C2=A04 files changed, 93 insertions(+), 54 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> index 455505cf7762..3bc5df440b64 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> @@ -1044,6 +1044,10 @@ void
> amdgpu_device_set_sriov_virtual_display(struct amdgpu_device *adev);
> =C2=A0int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
> =C2=A0				 struct amdgpu_reset_context
> *reset_context);
> =C2=A0
> +void amdgpu_device_force_complete_fences(struct amdgpu_device *adev,
> +					 struct amdgpu_reset_context
> *reset_context,
> +					 bool skip_vram_fences);
> +
> =C2=A0int amdgpu_do_asic_reset(struct list_head *device_list_handle,
> =C2=A0			 struct amdgpu_reset_context
> *reset_context);
> =C2=A0
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> index 20245502ccfa..413f00add950 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> @@ -4971,6 +4971,53 @@ int amdgpu_device_resume(struct drm_device
> *dev, bool notify_clients)
> =C2=A0	return 0;
> =C2=A0}
> =C2=A0
> +/**
> + * amdgpu_device_force_complete_fences - force complete all HW
> fences for a reset
> + *
> + * @adev: amdgpu_device pointer
> + * @reset_context: amdgpu reset context pointer
> + * @skip_vram_fences: skip the rings with the fence in VRAM (UVD)
> + *
> + * Must only be called once the engines are stopped. Signaling a
> fence while
> + * the engine is still executing lets the memory it uses be freed or
> reused,
> + * and the engine can still write an older seq over the force
> completed one.
> + *
> + * Stopping the engines clears sched.ready of some rings (KIQ, MES,
> VPE...), so
> + * select them by fence driver like amdgpu_fence_driver_hw_fini()
> does. This
> + * also covers the MES and KIQ rings, which have no drm scheduler
> but use the
> + * fence for polling.
> + *
> + * After a full ASIC reset VRAM can't be accessed before the ASIC is
> posted
> + * again, so @skip_vram_fences must be set there.
> amdgpu_uvd_resume() then
> + * force completes the UVD fence once VRAM is accessible.
> + */
> +void amdgpu_device_force_complete_fences(struct amdgpu_device *adev,
> +					 struct amdgpu_reset_context
> *reset_context,
> +					 bool skip_vram_fences)
> +{
> +	struct dma_fence *fence =3D NULL;
> +	int i;
> +
> +	if (reset_context->reset_req_dev =3D=3D adev && reset_context-
> >job)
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
> +		if (skip_vram_fences && ring->funcs->type =3D=3D
> AMDGPU_RING_TYPE_UVD)
> +			continue;
> +
> +		amdgpu_fence_driver_force_completion(ring, fence);
> +	}
> +
> +	amdgpu_fence_driver_isr_toggle(adev, false);
> +}
> +
> =C2=A0/**
> =C2=A0 * amdgpu_device_reset_sriov - reset ASIC for SR-IOV vf
> =C2=A0 *
> @@ -4998,6 +5045,9 @@ static int amdgpu_device_reset_sriov(struct
> amdgpu_device *adev,
> =C2=A0	if (r)
> =C2=A0		return r;
> =C2=A0
> +	/* the VF engines only stop with the FLR done by the host */
> +	amdgpu_device_force_complete_fences(adev, reset_context,
> false);
> +
> =C2=A0	amdgpu_ras_clear_err_state(adev);
> =C2=A0	amdgpu_irq_gpu_reset_resume_helper(adev);
> =C2=A0
> @@ -5254,62 +5304,14 @@ int amdgpu_device_link_reset(struct
> amdgpu_device *adev)
> =C2=A0int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
> =C2=A0				 struct amdgpu_reset_context
> *reset_context)
> =C2=A0{
> -	struct amdgpu_job *job =3D NULL;
> -	struct dma_fence *fence =3D NULL;
> =C2=A0	struct amdgpu_device *tmp_adev =3D reset_context-
> >reset_req_dev;
> =C2=A0	bool need_full_reset =3D
> =C2=A0		test_bit(AMDGPU_NEED_FULL_RESET, &reset_context-
> >flags);
> =C2=A0	int i, r;
> =C2=A0
> -	if (reset_context->reset_req_dev =3D=3D adev)
> -		job =3D reset_context->job;
> -
> =C2=A0	if (amdgpu_sriov_vf(adev))
> =C2=A0		amdgpu_virt_pre_reset(adev);
> =C2=A0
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
> -		/* after all hw jobs are reset, hw fence is
> meaningless, so force_completion */
> -		amdgpu_fence_driver_force_completion(ring, fence);
> -	}
> -
> -	/*
> -	 * MES scheduler rings have no drm scheduler, so they are
> missed by the
> -	 * loop above. Realign their polling fence too (one per
> XCC), otherwise the
> -	 * first post-reset submission polls forever on a stale seq.
> sched.ready is
> -	 * only set while the driver owns the ring.
> -	 */
> -	for (i =3D 0; i < AMDGPU_MAX_MES_INST_PIPES; i++) {
> -		struct amdgpu_ring *mes_ring =3D &adev->mes.ring[i];
> -
> -		if (mes_ring->fence_drv.initialized && mes_ring-
> >sched.ready)
> -
> 			amdgpu_fence_driver_force_completion(mes_ring, fence);
> -	}
> -
> -	/*
> -	 * KIQ rings are polling-fence/no_scheduler like MES, so
> realign their
> -	 * fence too (one ring per XCC), otherwise the first post-
> reset KIQ
> -	 * submission polls forever on a stale seq.
> -	 */
> -	for (i =3D 0; i < AMDGPU_MAX_GC_INSTANCES; i++) {
> -		struct amdgpu_ring *kiq_ring =3D &adev-
> >gfx.kiq[i].ring;
> -
> -		if (kiq_ring->fence_drv.initialized && kiq_ring-
> >sched.ready)
> -
> 			amdgpu_fence_driver_force_completion(kiq_ring, fence);
> -	}
> -
> -	amdgpu_fence_driver_isr_toggle(adev, false);
> -
> =C2=A0	r =3D amdgpu_reset_prepare_hwcontext(adev, reset_context);
> =C2=A0	/* If reset handler not implemented, continue; otherwise
> return */
> =C2=A0	if (r =3D=3D -EOPNOTSUPP)
> @@ -5547,6 +5549,10 @@ int amdgpu_do_asic_reset(struct list_head
> *device_list_handle,
> =C2=A0		}
> =C2=A0	}
> =C2=A0
> +	list_for_each_entry(tmp_adev, device_list_handle,
> reset_list)
> +		amdgpu_device_force_complete_fences(tmp_adev,
> reset_context,
> +						=C2=A0=C2=A0=C2=A0
> need_full_reset);
> +
> =C2=A0	if (!r && amdgpu_ras_intr_triggered()) {
> =C2=A0		list_for_each_entry(tmp_adev, device_list_handle,
> reset_list) {
> =C2=A0			amdgpu_ras_reset_error_count(tmp_adev,
> @@ -5820,8 +5826,10 @@ static int amdgpu_device_asic_reset(struct
> amdgpu_device *adev,
> =C2=A0	if (amdgpu_sriov_vf(adev)) {
> =C2=A0
> =C2=A0		/* Bail out of reset early */
> -		if (amdgpu_ras_is_rma(adev))
> +		if (amdgpu_ras_is_rma(adev)) {
> +			amdgpu_device_force_complete_fences(adev,
> reset_context, false);
> =C2=A0			return -ENODEV;
> +		}
> =C2=A0
> =C2=A0		if (amdgpu_ras_get_fed_status(adev) ||
> amdgpu_virt_rcvd_ras_interrupt(adev)) {
> =C2=A0			dev_dbg(adev->dev, "Detected RAS error, wait
> for FLR completion\n");
> @@ -5834,12 +5842,22 @@ static int amdgpu_device_asic_reset(struct
> amdgpu_device *adev,
> =C2=A0			amdgpu_virt_release_full_gpu(adev, true);
> =C2=A0			goto retry;
> =C2=A0		}
> -		if (r)
> +		if (r) {
> +			/* the FLR may have never happened, still
> release the waiters */
> +			amdgpu_device_force_complete_fences(adev,
> reset_context, false);
> =C2=A0			adev->asic_reset_res =3D r;
> +		}
> =C2=A0	} else {
> =C2=A0		r =3D amdgpu_do_asic_reset(device_list,
> reset_context);
> =C2=A0		if (r && r =3D=3D -EAGAIN)
> =C2=A0			goto retry;
> +		if (r) {
> +			/* the ASIC may have never been reset, still
> release the waiters */
> +			list_for_each_entry(tmp_adev, device_list,
> reset_list)
> +				amdgpu_device_force_complete_fences(
> tmp_adev,
> +								=C2=A0=C2=A0=C2=A0
> reset_context,
> +								=C2=A0=C2=A0=C2=A0
> false);
> +		}
> =C2=A0	}
> =C2=A0
> =C2=A0	list_for_each_entry(tmp_adev, device_list, reset_list) {
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
> index 8b8cd8f905e1..85960b49abc1 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
> @@ -259,6 +259,7 @@ int amdgpu_reset_perform_reset(struct
> amdgpu_device *adev,
> =C2=A0{
> =C2=A0	int ret;
> =C2=A0	struct amdgpu_reset_handler *reset_handler =3D NULL;
> +	struct amdgpu_device *tmp_adev;
> =C2=A0
> =C2=A0	if (adev->reset_cntl)
> =C2=A0		reset_handler =3D adev->reset_cntl->get_reset_handler(
> @@ -270,6 +271,15 @@ int amdgpu_reset_perform_reset(struct
> amdgpu_device *adev,
> =C2=A0	if (ret)
> =C2=A0		return ret;
> =C2=A0
> +	/* prepare_hwcontext doesn't stop all engines, only the
> reset does */
> +	if (reset_context->method !=3D AMD_RESET_METHOD_ON_INIT &&
> +	=C2=A0=C2=A0=C2=A0 reset_context->reset_device_list) {
> +		list_for_each_entry(tmp_adev, reset_context-
> >reset_device_list,
> +				=C2=A0=C2=A0=C2=A0 reset_list)
> +			amdgpu_device_force_complete_fences(tmp_adev
> , reset_context,
> +							=C2=A0=C2=A0=C2=A0 false);
> +	}
> +
> =C2=A0	return reset_handler->restore_hwcontext(adev->reset_cntl,
> =C2=A0						reset_context);
> =C2=A0}
> diff --git a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
> b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
> index 50ab2b690e7d..a563f88566bf 100644
> --- a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
> +++ b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
> @@ -589,10 +589,17 @@ void amdgpu_dpm_compute_clocks(struct
> amdgpu_device *adev)
> =C2=A0	if (adev->mode_info.num_crtc)
> =C2=A0		amdgpu_display_bandwidth_update(adev);
> =C2=A0
> -	for (i =3D 0; i < AMDGPU_MAX_RINGS; i++) {
> -		struct amdgpu_ring *ring =3D adev->rings[i];
> -		if (ring && ring->sched.ready)
> -			amdgpu_fence_wait_empty(ring);
> +	/*
> +	 * During a reset the fences of a hung ring are only force
> completed
> +	 * after the ASIC reset, waiting for them here would never
> return.
> +	 */
> +	if (!amdgpu_in_reset(adev)) {
> +		for (i =3D 0; i < AMDGPU_MAX_RINGS; i++) {
> +			struct amdgpu_ring *ring =3D adev->rings[i];
> +
> +			if (ring && ring->sched.ready)
> +				amdgpu_fence_wait_empty(ring);
> +		}
> =C2=A0	}
> =C2=A0
> =C2=A0	mutex_lock(&adev->pm.mutex);
