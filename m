Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1814606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 02:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F9TqDRCQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C2FE10E25F;
	Sun, 27 Dec 2026 02:55:22 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4215F10E25F
 for <amd-gfx@lists.freedesktop.org>; Sun, 27 Dec 2026 02:55:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 41B9460254;
 Sun, 27 Dec 2026 02:55:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB4C01F000D9;
 Sun, 27 Dec 2026 02:55:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798340115;
 bh=5S++Se+MsHnjAl85ZfYnsCPi/Rf193Hml2H8DFhwS8o=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=F9TqDRCQAwsskAyFZcNL8V3F0HSJbZuB/1tZkSDy0KQ/ktftD2nWSUH3m+Qigwg+b
 mz5EGbfRKtSh9McNhiyQGlh7XN/Yb9j2VRUyoo+lR0BcoYQgMh55CAiEsFeZX2SQNy
 7vb+NEjHHPxYYIqq0RMRGJJegMN7tDfI5ZM9UIhOKmDJuUgVCQ78E0wJQXh+i3xda7
 v6fkHvEjOHJZWvcjtpH/oLGSJ4ZBY/ZJYUJSkoHumtG1qUt0AXEXUWu6ecmxAFSrbV
 bY4yrxprBBqEh8hry/KI0siShPMKN3K2A1d7gKvUnmDgXsgGvN2QcHpSDZTEL7Z5rJ
 Vbzb/I2TPk+Fw==
Message-ID: <sashiko-outbox-289338@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/amdgpu/mes12: fail queue reset if shader stays
 busy after pipe reset
To: "Dominic Jackson Young" <dominicy77@proton.me>,
 amd-gfx@lists.freedesktop.org
In-Reply-To: <20261227-fix3-staging-v2-1-c1710869358a@proton.me>
References: <20261227-fix3-staging-v2-1-c1710869358a@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 02:55:14 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/amdgpu/mes12: recursive mes lock deadlock in
  mes_v12_0_shader_idle()
- [Medium] drm/amdgpu: unprotected GC MMIO read in
  mes_v12_0_shader_idle()
- [Low] drm/amdgpu/mes12: long udelay(1) spin in mes_v12_0_shader_idle()
- [Low] drm/amdgpu/mes12: per-queue shader idle check aborts batch reset
--

commit 333e10882a879be38e8b187f3f578d7b9c5b12ea
Author: Dominic Jackson Young <dominicy77@proton.me>

drm/amdgpu/mes12: fail queue reset if shader stays busy after pipe reset

This commit adds mes_v12_0_shader_idle() to poll GRBM_STATUS for TA and SPI
idle after a compute MEC pipe reset in mes_v12_0_reset_hw_queue(), returning
-ETIMEDOUT if they stay busy so the caller escalates to a full GPU reset.

> diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c b/drivers/gpu/drm/amd=
/amdgpu/mes_v12_0.c
> index 988e05823d2d7..1144681d8bf07 100644
> --- a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
> @@ -1200,6 +1200,30 @@ static void mes_v12_0_enable_unmapped_doorbell_han=
dling(
>  	WREG32_SOC15(GC, 0, regCP_UNMAPPED_DOORBELL, data);
>  }
> =20
> +/*
> + * When the HQD of a compute queue cannot be dequeued, the pipe reset re=
starts
> + * the MEC but does not clear work the queue left in the shader pipeline=
: a
> + * memory request of the hung queue can keep TA and SPI busy with no wav=
e left,
> + * and every later queue hangs behind it. Wait up to usec_timeout for TA=
 and
> + * SPI to go idle and report whether they did.
> + */
> +static bool mes_v12_0_shader_idle(struct amdgpu_device *adev)
> +{
> +	const u32 busy =3D GRBM_STATUS__TA_BUSY_MASK | GRBM_STATUS__SPI_BUSY_MA=
SK;
> +	u32 status =3D 0;
> +	int i;
> +
> +	for (i =3D 0; i < adev->usec_timeout; i++) {
> +		status =3D RREG32_SOC15(GC, 0, regGRBM_STATUS);

[Severity: Medium]
Can RREG32_SOC15() here self-deadlock on adev->mes.mutex_hidden under
SR-IOV?

Every caller of mes_v12_0_reset_hw_queue() holds adev->mes.mutex_hidden
via amdgpu_mes_lock().  On a GC 12.0 SR-IOV VF, RREG32_SOC15() omits
AMDGPU_REGS_NO_KIQ and routes through amdgpu_sriov_rreg() ->
amdgpu_kiq_rreg() -> amdgpu_mes_rreg(), re-locking it on the same thread.

Using RREG32_SOC15_NO_KIQ(GC, 0, regGRBM_STATUS) avoids routing this
recovery read back through MES.

> +		if (!(status & busy))
> +			return true;
> +		udelay(1);
> +	}

[Severity: Low]
Is a udelay(1) loop for adev->usec_timeout iterations appropriate here
when all callers are in sleepable context?

On the wedged-shader hang this patch targets, this loop runs to exhaustion
(100,000 iterations on silicon, 1,000,000 in emulation) with an uncached
MMIO read per iteration right after mes_v12_0_reset_queue_mmio() already
exhausted its own udelay(1) loop, hogging a CPU for hundreds of ms.

Using read_poll_timeout() with usleep_range() would avoid hogging the CPU
while holding adev->mes.mutex_hidden and bound the wait to wall-clock time.

[ ... ]

> @@ -1211,12 +1235,21 @@ static int mes_v12_0_reset_hw_queue(struct amdgpu=
_mes *mes,
>  						   input->me_id, input->pipe_id,
>  						   input->queue_id, input->vmid,
>  						   input->is_kq);
> -		if (r)
> -			return mes_v12_0_reset_pipe_mmio(mes, input->queue_type,
> -							 input->me_id, input->pipe_id,
> -							 input->queue_id, input->vmid,
> -							 input->is_kq);
> -		return 0;
> +		if (!r)
> +			return 0;
> +		r =3D mes_v12_0_reset_pipe_mmio(mes, input->queue_type,
> +					      input->me_id, input->pipe_id,
> +					      input->queue_id, input->vmid,
> +					      input->is_kq);
> +		/*
> +		 * The queue could not be dequeued. If the shader pipeline does
> +		 * not drain after the pipe reset, the reset did not recover the
> +		 * queue: fail, so that the caller escalates to a full GPU reset.
> +		 */
> +		if (!r && input->queue_type =3D=3D AMDGPU_RING_TYPE_COMPUTE &&
> +		    !mes_v12_0_shader_idle(mes->adev))
> +			r =3D -ETIMEDOUT;
> +		return r;

[Severity: Medium]
Is it safe to poll regGRBM_STATUS here after mes_v12_0_reset_pipe_mmio()
has already exited RLC safe mode and while GFXOFF is still allowed?

mes_v12_0_reset_compute_pipe_mmio() calls amdgpu_gfx_rlc_exit_safe_mode()
before returning, and nothing on the compute queue reset path disallows
GFXOFF via amdgpu_gfx_off_ctrl(adev, false).

Once a successful pipe reset leaves GC idle, preemption or delay before or
during the poll can let GC clock gating or GFXOFF engage.  Direct MMIO
reads of regGRBM_STATUS during GFXOFF on GC 12.0 can hang or return
0xffffffff, setting TA_BUSY and SPI_BUSY and forcing a full GPU reset.

Checking shader idle before amdgpu_gfx_rlc_exit_safe_mode() in
mes_v12_0_reset_compute_pipe_mmio(), and disallowing GFXOFF around the
MMIO reset sequence outside amdgpu_mes_lock(), would keep GC awake during
the poll.

[Severity: Low]
Will checking device-wide TA_BUSY and SPI_BUSY inside the per-queue reset
callback prematurely abort multi-queue resets?

amdgpu_gfx_reset_mes_compute() resets hung queues sequentially and aborts
on the first error.  When multiple compute queues hang on different MEC
pipes, an unreset peer queue can keep TA_BUSY or SPI_BUSY asserted, making
the first queue time out and forcing a full GPU reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-fix3-stagi=
ng-v2-1-c1710869358a@proton.me?part=3D1
