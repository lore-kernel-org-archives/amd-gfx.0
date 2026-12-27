Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D035606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 04:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OH8nWNq6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 113CE10E04C;
	Sun, 27 Dec 2026 04:19:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 45C8C10E164
 for <amd-gfx@lists.freedesktop.org>; Sun, 27 Dec 2026 04:19:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 23980605D6;
 Sun, 27 Dec 2026 04:19:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC54A1F000DA;
 Sun, 27 Dec 2026 04:19:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798345168;
 bh=9Dll3VjS5p3kGxI52Kt5D/e1vp2wJYDXWOBrZ7lR6PU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=OH8nWNq6uIbP/77J0uuGHu6qxtul1Va8FfCUv0Wl3fwqC/e13oQ+pwHQG3m3RnTpT
 VErJ0KgFu1R/4KHGuDDbijjFvsPKRik+fgpZMDTvporJ/3MTTZhctyv01ZxLxayRyO
 6jy3DEg4RQAP5k+4lN2CfeSUt0v54F2dQ4CT+1TVDTZYO/0N5Npk+0mZBc4o2u4z/V
 R6TodFS1w1WfZGsr+ID/OEP67KhNNRoURceCuDMrI4AHOruKPo8dTg3raFqwUYeZr3
 3MP5a8GwWyuHZHoklKDhh3VWWT+zrc9dGAsxvGjbH2LJI8do8U0LOB37+oe05sjQsu
 tgmnYQzmZay4Q==
Message-ID: <sashiko-outbox-289394@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/amdgpu: escalate if shader stays busy after a
 compute pipe reset
To: "Dominic Jackson Young" <dominicy77@proton.me>,
 amd-gfx@lists.freedesktop.org
In-Reply-To: <20261227-fix3-staging-v3-1-239931545192@proton.me>
References: <20261227-fix3-staging-v3-1-239931545192@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 04:19:28 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: replay runs on deferred rings after
  check_pipe_reset() fails
- [Medium] drm/amdgpu: unsynchronized RLC safe mode race in
  mes_v12_0_check_pipe_reset()
--

commit 0b241c97e0b6d152e9458610f33be36cef81856b
Author: Dominic Jackson Young <dominicy77@proton.me>

drm/amdgpu: escalate if shader stays busy after a compute pipe reset

This commit tracks when a GFX12 compute queue reset falls back to an MMIO
MEC pipe reset and adds a check_pipe_reset callback that polls GRBM_STATUS
for TA and SPI to go idle.  If the shader pipeline remains busy,
amdgpu_gfx_reset_mes_compute() fails so the caller escalates to a full GPU
reset.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_gfx.c
> index 225815e980985..da5411741a01a 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c

[ ... ]

> @@ -2665,6 +2666,20 @@ int amdgpu_gfx_reset_mes_compute(struct amdgpu_dev=
ice *adev,
>  			goto out;
>  	}
> =20
> +	/*
> +	 * A queue reset that had to fall back to a pipe reset may have left the
> +	 * hung work in the shader pipeline. Check once all hung queues have be=
en
> +	 * reset, and fail so that the caller does a full GPU reset.
> +	 */
> +	if (adev->mes.pipe_reset_needs_check) {
> +		adev->mes.pipe_reset_needs_check =3D false;
> +		if (adev->mes.funcs->check_pipe_reset) {
> +			r =3D adev->mes.funcs->check_pipe_reset(&adev->mes);
> +			if (r)
> +				goto out;
> +		}
> +	}
> +
>  remove_bad_queue:

[Severity: Medium]
When check_pipe_reset() fails and jumps to out:, does this still run
amdgpu_ring_reset_helper_end() on every ring recorded in deferred_end[]?

drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c:amdgpu_gfx_reset_mes_compute() {
    ...
out:
    ...
	ring_err =3D r;
	for (i =3D 0; i < n_deferred; i++) {
		int er =3D amdgpu_ring_reset_helper_end(deferred_end[i].ring,
						      deferred_end[i].fence);
    ...
}

Because the MEC pipe was just reset and the ring test only writes a CP
scratch register, amdgpu_ring_test_ring() can pass while TA/SPI remain
wedged.  amdgpu_ring_reset_helper_end() then force-completes the guilty
fence or replays backed-up jobs onto the wedged GPU before full reset.

Gating the deferred_end[] loop on !r, as amdgpu_gfx_reset_mes_gfx() does,
avoids testing or replaying rings after a failed reset.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c b/drivers/gpu/drm/amd=
/amdgpu/mes_v12_0.c
> index 988e05823d2d7..34cbbe7168f2d 100644
> --- a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c

[ ... ]

> @@ -1200,6 +1201,35 @@ static void mes_v12_0_enable_unmapped_doorbell_han=
dling(
>  	WREG32_SOC15(GC, 0, regCP_UNMAPPED_DOORBELL, data);
>  }
> =20
> +/*
> + * After a compute queue could not be dequeued, its MEC pipe is reset. T=
hat
> + * restarts the MEC but does not clear work the queue left in the shader
> + * pipeline: a memory request of the hung queue can keep TA and SPI busy=
 with
> + * no wave left, and every later queue hangs behind it. Called once all =
hung
> + * queues have been reset: wait up to usec_timeout for TA and SPI to go =
idle.
> + */
> +static int mes_v12_0_check_pipe_reset(struct amdgpu_mes *mes)
> +{
> +	struct amdgpu_device *adev =3D mes->adev;
> +	const u32 busy =3D GRBM_STATUS__TA_BUSY_MASK | GRBM_STATUS__SPI_BUSY_MA=
SK;
> +	u32 reg =3D SOC15_REG_OFFSET(GC, 0, regGRBM_STATUS);
> +	u32 status;
> +	int r;
> +
> +	/* keep GC powered and its clocks ungated while it is read */
> +	amdgpu_gfx_off_ctrl(adev, false);
> +	amdgpu_gfx_rlc_enter_safe_mode(adev, 0);
> +	r =3D read_poll_timeout(RREG32_NO_KIQ, status, !(status & busy),
> +			      100, adev->usec_timeout, false, reg);
> +	amdgpu_gfx_rlc_exit_safe_mode(adev, 0);
> +	amdgpu_gfx_off_ctrl(adev, true);
> +	if (r)
> +		dev_err(adev->dev,
> +			"shader still busy after compute pipe reset, GRBM_STATUS 0x%08x\n",
> +			status);
> +	return r;
> +}

[Severity: Medium]
Can the RLC safe-mode calls here race with other GFX12 callers on
adev->gfx.rlc.in_safe_mode[0]?

in_safe_mode[0] is an unsynchronized, non-refcounted boolean: entering
returns early if it is already true, and exiting unconditionally drops
hardware safe mode.  mes_v12_0_check_pipe_reset() holds only
adev->gfx.mec.reset_mutex across the sleeping poll, while other GFX12
callers hold adev->gfx.perfmon_clk_mutex:

CPU0                                  CPU1
amdgpu_gfx_reset_mes_compute()
  lock(&mec.reset_mutex)
  mes_v12_0_check_pipe_reset()
    amdgpu_gfx_rlc_enter_safe_mode()
      in_safe_mode[0] =3D true
    read_poll_timeout(...)
                                      gfx_v12_0_update_gfx_clock_gating()
                                        lock(&perfmon_clk_mutex)
                                        amdgpu_gfx_rlc_enter_safe_mode()
                                          /* returns early */
    amdgpu_gfx_rlc_exit_safe_mode()
      unset_safe_mode()  <-- exits RLC safe mode while CPU1 is active
      in_safe_mode[0] =3D false
                                        /* programs CG registers
                                         * with safe mode dropped */

The reverse ordering drops safe mode while CPU0 is still polling
GRBM_STATUS.  Similarly, if soc24_update_umd_stable_pstate() left
in_safe_mode[0] set for an active UMD stable pstate, this function
unconditionally exits RLC safe mode when it finishes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-fix3-stagi=
ng-v3-1-239931545192@proton.me?part=3D1
