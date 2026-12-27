Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 728B7606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 02:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=niZiyK/U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 11CAC10E1F9;
	Sun, 27 Dec 2026 02:37:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F90A10E1F9
 for <amd-gfx@lists.freedesktop.org>; Sun, 27 Dec 2026 02:37:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BA8A9415F5;
 Sun, 27 Dec 2026 02:37:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B1B71F000D9;
 Sun, 27 Dec 2026 02:37:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798339069;
 bh=l+yL3w9FhI7+XpORPdKF3JwfYjMnIamooF6dnRYMl6M=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=niZiyK/UGuoMt9Q4JBaKLwwqm3h5GPYrbu/7++BnbeTU3uTQ88oPSxIHXw6a4pt3M
 Wb9jrF+01ZT8PSY/EJw40zQYnrUgTx6qXPFSBVraf3qyf5jnwE8qLbUZWL7PW6xFNt
 C1AxaNIFz+z6wOYGPUT3YdrDL0aL9/2G0OZEUC90TGlYA8y0erGFOqwmvmhfc2Ms0C
 901jcB+YEcfmGFJ5VneRz176L4WBv7/1/dDrLcxzwiIlVxPCBX5nPRZmp0U3sS5PiC
 Sm+4iDhBTTQcrC8RyPIsexbDTxkmhNG2StDAdPcC3733AkngraqUieaRnOhWVwcJ/B
 jszF6QrA4N03g==
Message-ID: <sashiko-outbox-289335@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu/mes12: fail queue reset if shader stays busy
 after pipe reset
To: Techlm77 <dominicy77@proton.me>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261227-fix3-staging-v1-1-98ef9734d22e@proton.me>
References: <20261227-fix3-staging-v1-1-98ef9734d22e@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 02:37:49 +0000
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
- [Medium] drm/amdgpu/mes12: unprotected GC MMIO read in
  mes_v12_0_shader_idle()
- [Medium] drm/amdgpu/mes12: recursive mes lock deadlock in
  mes_v12_0_shader_idle()
- [Low] drm/amdgpu/mes12: per-queue GRBM_STATUS poll aborts multi-queue
  compute reset
- [Low] drm/amdgpu/mes12: non-sleeping udelay(1) MMIO spin in
  mes_v12_0_shader_idle()
--

commit 836a6662ff8cb4f0c177bd0638cf86a6e55054fd
Author: Techlm77 <dominicy77@proton.me>

drm/amdgpu/mes12: fail queue reset if shader stays busy after pipe reset

This commit polls regGRBM_STATUS for TA_BUSY and SPI_BUSY after a compute
MMIO pipe reset in mes_v12_0_reset_hw_queue(), returning -ETIMEDOUT if the
shader pipeline does not go idle so callers escalate to a full GPU reset.

> diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c b/drivers/gpu/drm/amd=
/amdgpu/mes_v12_0.c
> index 988e05823d2d7..1144681d8bf07 100644
> --- a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
> @@ -1200,6 +1200,30 @@ static void mes_v12_0_enable_unmapped_doorbell_han=
dling(

[ ... ]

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
Can this RREG32_SOC15() call recursively deadlock on adev->mes.mutex_hidden
under SR-IOV?

All callers of mes_v12_0_reset_hw_queue(), such as
amdgpu_mes_reset_queue_mmio(), already hold adev->mes.mutex_hidden via
amdgpu_mes_lock().  On a GC 12.0 SR-IOV VF at runtime, RREG32_SOC15() passes
acc_flags without AMDGPU_REGS_NO_KIQ, so amdgpu_device_rreg() routes the
read through amdgpu_kiq_rreg() -> amdgpu_mes_rreg() -> amdgpu_mes_lock(),
permanently hanging the reset thread and blocking all MES operations.

Using RREG32_SOC15_NO_KIQ(GC, 0, regGRBM_STATUS) would keep the poll on
direct MMIO without re-entering MES.

> +		if (!(status & busy))
> +			return true;
> +		udelay(1);
> +	}

[Severity: Low]
Should this poll sleep instead of busy-waiting with udelay(1)?

mes_v12_0_reset_hw_queue() runs in sleepable context holding
adev->mes.mutex_hidden, and this loop only executes after
mes_v12_0_reset_queue_mmio() has already exhausted a full adev->usec_timeout
spin.  When the shader stays wedged, this spins for another 100,000 uncached
PCIe MMIO reads on silicon (1,000,000 in emulation mode), pinning a CPU core
for hundreds of milliseconds while holding adev->mes.mutex_hidden.

Using a wall-clock-bounded sleeping poll such as read_poll_timeout() with
usleep_range() would avoid pegging the CPU.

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

[Severity: Medium]
Is it safe to poll regGRBM_STATUS here after mes_v12_0_reset_pipe_mmio()
has exited RLC safe mode and without GFXOFF disallowed?

mes_v12_0_reset_compute_pipe_mmio() clears all HQDs on the pipe and calls
amdgpu_gfx_rlc_exit_safe_mode() before returning, and nothing on the compute
reset path calls amdgpu_gfx_off_ctrl(adev, false).  If the pipe reset
actually cleared the hang, GC is now idle and clock gating or GFXOFF can
engage before or during mes_v12_0_shader_idle(); a gated read returning
0xffffffff sets both TA_BUSY and SPI_BUSY, causing a spurious escalation to
a full GPU reset.

Running mes_v12_0_shader_idle() before amdgpu_gfx_rlc_exit_safe_mode() in
mes_v12_0_reset_compute_pipe_mmio(), and disallowing GFXOFF around the MMIO
reset sequence outside amdgpu_mes_lock(), would protect the register read.

[Severity: Low]
Won't polling GPU-wide TA_BUSY and SPI_BUSY inside the per-queue reset
callback prematurely abort multi-queue compute recovery?

amdgpu_gfx_reset_mes_compute() resets hung compute queues sequentially and
jumps to out on the first error.  When two compute queues are hung on
different MEC pipes, resetting the first pipe leaves the second hung queue
keeping TA_BUSY or SPI_BUSY asserted, so mes_v12_0_shader_idle() times out
and triggers a full GPU reset before the remaining hung queues get a chance
to be reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-fix3-stagi=
ng-v1-1-98ef9734d22e@proton.me?part=3D1
