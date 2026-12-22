Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C238C606A336
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 14:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4KgYwGY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 635DD10E495;
	Tue, 22 Dec 2026 14:47:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2A2910E495
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 14:47:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8E8FA444AC;
 Tue, 22 Dec 2026 14:47:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60C5F1F000D9;
 Tue, 22 Dec 2026 14:47:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797950848;
 bh=rCf2tD64afZRLgu7lHMBqCxKU/UFmLrZ4ChbLBYVQyY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=S4KgYwGYgaj7NWP0itd+EumLjkebo2KOwGqQLxZzfHrtqdDqFYd2MVjPLwItfRfp3
 bwWmKuz6FsSloh1/gNYLFatvmsIYwZ46ulDhPoXO+oyIQWvjjuY05/ix47wuZn+cPf
 SIvZaMsF4ESZ6PR1OjXADWh97MfJNUM0g7/2+xvKWcHab0f9/8n9Ux9gtSPiBvAVvI
 Q5r5yPz6ym/EyuK8w/Is51FoezrtvlbJWYRn0QSyO+wXa7qJcYo+Pvf14TMLMfQaGC
 XwPLp7FrZUbydDnf5SkddWsfZ8YUGGy2VGrwraEquignFqOMI92xDbZtYwe4+ezf5s
 8SCRhbfhyxG2w==
Message-ID: <sashiko-outbox-284485@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/2] drm/amdgpu: force complete HW fences only after
 the engines are stopped
To: "Dusica Milinkovic" <Dusica.Milinkovic@amd.com>
Cc: amd-gfx@lists.freedesktop.org
In-Reply-To: <20261222142840.18992-3-Dusica.Milinkovic@amd.com>
References: <20261221132425.25329-1-Dusica.Milinkovic@amd.com>
 <20261222142840.18992-1-Dusica.Milinkovic@amd.com>
 <20261222142840.18992-3-Dusica.Milinkovic@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 14:47:28 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/amdgpu: amdgpu_fence_fallback() reset check deadlocks
  late_init waits
- [Medium] drm/amdgpu: partial hive reset failure skips force-completing
  failed GPU
- [Medium] drm/amdgpu: failed full reset accesses inaccessible UVD VRAM
  for fences
--

commit 7be1c3bc35f5baab377332923d80f0a3e715e100
Author: Dusica Milinkovic <Dusica.Milinkovic@amd.com>

drm/amdgpu: force complete HW fences only after the engines are stopped

This commit changes GPU reset handling to only mark pending HW fences with
reset errors and stop fallback timers before the reset, deferring force
completion until after the engines are stopped or reset fails.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index f6a1c1ed61f0b..cf779c5531013 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c

[ ... ]

> @@ -5307,6 +5330,14 @@ int amdgpu_device_reinit_after_reset(struct amdgpu=
_reset_context *reset_context)
>  				if (r)
>  					goto out;
> =20
> +				/*
> +				 * The engines are stopped and VRAM, where the
> +				 * UVD fence is, is accessible again.
> +				 */
> +				if (reset_context->method !=3D AMD_RESET_METHOD_ON_INIT)
> +					amdgpu_device_force_complete_fences(tmp_adev,
> +									    reset_context);
> +
>  				vram_lost =3D amdgpu_device_check_vram_lost(tmp_adev);
> =20
>  				if (!test_bit(AMDGPU_SKIP_COREDUMP, &reset_context->flags))

[Severity: Medium]
Can a failed GPU in an XGMI hive have its fences left unsignaled forever
here?

If an earlier device in device_list_handle fails amdgpu_device_asic_init()
or amdgpu_device_ip_resume_phase1(), force completion is skipped for it.
If the last device succeeds, r is overwritten with 0 and the error fallback
in amdgpu_device_asic_reset() does not run.

Because amdgpu_device_pre_asic_reset() already stopped the fallback timers
without signaling the fences, waiters on the failed GPU hang permanently
and its pending fences leak their pm_runtime references.

[ ... ]

> @@ -5750,12 +5788,21 @@ static int amdgpu_device_asic_reset(struct amdgpu=
_device *adev,

[ ... ]

>  	} else {
>  		r =3D amdgpu_do_asic_reset(device_list, reset_context);
>  		if (r && r =3D=3D -EAGAIN)
>  			goto retry;
> +		if (r) {
> +			/* the ASIC may have never been reset, still release the waiters */
> +			list_for_each_entry(tmp_adev, device_list, reset_list)
> +				amdgpu_device_force_complete_fences(tmp_adev,
> +								    reset_context);
> +		}
>  	}

[Severity: Medium]
Can this access inaccessible UVD VRAM and leave UVD fences unsignaled when
a bare-metal full reset fails?

If reset, ASIC init, or IP resume phase 1 fails, GMC is not resumed and UVD
fence memory in VRAM is inaccessible.  Force completion writes sync_seq to
drv->cpu_addr and relies on amdgpu_fence_process() reading it back.

When VRAM is inaccessible, the write is lost and amdgpu_fence_read()
returns 0xffffffff, 0, or a stale sequence.  That either returns early on
seq =3D=3D last_seq or corrupts drv->last_seq to 0xffffffff and skips wrapp=
ed
slots, hanging UVD fence waiters and leaking their pm_runtime references.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_fence.c
> index 66ff53ad52f83..3c59446278b8b 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
> @@ -260,6 +260,12 @@ static void amdgpu_fence_fallback(struct timer_list =
*t)
>  	struct amdgpu_ring *ring =3D timer_container_of(ring, t,
>  						      fence_drv.fallback_timer);
> =20
> +	/* don't touch the fence memory during a reset, check again later */
> +	if (amdgpu_in_reset(ring->adev)) {
> +		amdgpu_fence_schedule_fallback(ring);
> +		return;
> +	}
> +
>  	if (amdgpu_fence_process(ring))
>  		dev_warn(ring->adev->dev,
>  			 "Fence fallback timer expired on ring %s\n",

[Severity: High]
Does this deadlock dma_fence_wait() calls during
amdgpu_device_ip_late_init() on a full reset?

During bare-metal full reset recovery, amdgpu_device_reinit_after_reset()
calls amdgpu_device_ip_late_init() while amdgpu_in_reset() is still true
and before amdgpu_irq_gpu_reset_resume_helper() re-enables ring EOP
interrupts.

On Carrizo and RAS-enabled GFX9 ASICs (Vega10, Vega20, Arcturus),
gfx_v8_0_do_edc_gpr_workarounds() and gfx_v9_0_do_edc_gpr_workarounds()
submit a direct IB on compute_ring[0] and call dma_fence_wait(f, false).

With EOP interrupts disabled, those waits rely on amdgpu_fence_fallback()
to signal the fence.  Rescheduling the timer while amdgpu_in_reset() is
true permanently deadlocks reset recovery with reset_domain->sem held for
writing.

amdgpu_ib_ring_tests() also runs while amdgpu_in_reset() is true and loses
fallback-timer recovery if a ring interrupt is missed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222142840.1899=
2-1-Dusica.Milinkovic@amd.com?part=3D2
