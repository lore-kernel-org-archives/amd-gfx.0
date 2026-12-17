Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68111606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 07:03:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrVDEHrl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05AE310E1B1;
	Thu, 17 Dec 2026 07:03:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 83D7310E1B1
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 07:02:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 374CC41A7F;
 Thu, 17 Dec 2026 07:02:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06C0A1F00936;
 Thu, 17 Dec 2026 07:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797490973;
 bh=a3Sfv9J5RXqFkpkXs56KJkVbQQ/OxcgCljPF4M0Eml0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=RrVDEHrlJnSl72ii1w34mDCVMKzQdyG/UoEoG4iqjw6gtrS7VKTf8JWnjxuAFDqt4
 Jql0hD303uR+oXbSKlnweLrMIusNxL6/6vqwFflZTdPFHJNfhODT98h6IJLNH9MuPZ
 yLGHA8+BTxIYwYIDadMCqvEPTbg9GqLfJZYldYlTJ4R0BwwfMmbSYAtjcRQJx1h+sp
 yIp64TJn6WXqv6HxvPb/bNestIA3z7aIsaZatMPFP2rqbhUH35Vs3vJEeISaewBIxE
 p4BmVlHpsLBva74sHeGb0lNv7+2ehuSMTw0pVRu056SAKwwiWolJvgCtzwGm8mHE6T
 iKOeupB48reDQ==
Message-ID: <sashiko-outbox-274653@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 11/14] drm/amdgpu/gfx11: include SOFT_RESET_GFX in
 the gfx engine soft reset
To: "Jesse Zhang" <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217063402.2388301-11-Jesse.Zhang@amd.com>
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
 <20261217063402.2388301-11-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:02:52 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/amdgpu: gfx11 SOFT_RESET_GFX races with unquiesced SDMA and
  compute
- [Medium] drm/amdgpu: gfx11 GC idle timeout leaves PFP/ME halted before
  MES resume
- [Medium] drm/amdgpu: unsynchronized RLC F32 halt races with RLC
  safe-mode callers
- [Medium] drm/amdgpu: RLC safe-mode vs amdgpu_mes_lock() race in gfx11
  soft reset
- [Medium] drm/amdgpu: redundant CP_STAT spin and long udelay loop in
  gfx11 reset
--

commit 89d856ba84e4bca2314b974770f351d35d338300
Author: Jesse Zhang <Jesse.Zhang@amd.com>

drm/amdgpu/gfx11: include SOFT_RESET_GFX in the gfx engine soft reset

This commit extends gfx_v11_0_soft_reset_gfx_cp() to halt MES and RLC F32,
poll GC memory interfaces and GCVM_L2_STATUS until idle, and pulse
SOFT_RESET_GFX alongside SOFT_RESET_CPF and SOFT_RESET_CPG.

> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v11_0.c
> index 032ea212b62c7..47f448c7dbf15 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> @@ -6836,15 +6836,75 @@ static void gfx_v11_0_emit_mem_sync(struct amdgpu=
_ring *ring)

[ ... ]

> +static int gfx_v11_0_wait_gc_idle(struct amdgpu_device *adev)
> +{
> +	const struct amdgpu_vmhub *hub =3D &adev->vmhub[AMDGPU_GFXHUB(0)];
> +	u32 busy, cpc, rlc;
> +	int i;
> +
> +	for (i =3D 0; i < adev->usec_timeout; i++) {
> +		busy =3D RREG32_SOC15(GC, 0, regGRBM_STATUS2) & GFX11_GC_MEM_BUSY;
> +		cpc =3D RREG32_SOC15(GC, 0, regCP_CPC_STATUS);
> +		rlc =3D RREG32_SOC15(GC, 0, regRLC_STAT);
> +
> +		/* The halted MES and F32 can stay busy, not their memory requests. */
> +		if (!(cpc & GENMASK(21, 0) & ~CP_CPC_STATUS__MES_BUSY_MASK))
> +			busy &=3D ~GRBM_STATUS2__CPC_BUSY_MASK;
> +		if (!(rlc & GFX11_RLC_MEM_BUSY))
> +			busy &=3D ~GRBM_STATUS2__RLC_BUSY_MASK;
> +
> +		if (!busy && !(RREG32_SOC15_IP(GC, hub->vm_l2_status) &
> +			       GCVM_L2_STATUS__L2_BUSY_MASK))
> +			return 0;
> +		udelay(1);
> +	}

[Severity: Medium]
Should this loop sleep or yield instead of busy-waiting with udelay(1) for
up to adev->usec_timeout iterations while holding amdgpu_mes_lock()?

gfx_v11_0_wait_gc_idle() runs in sleepable workqueue context, yet polls 3 to
4 PCIe MMIO registers per iteration for up to 100,000 iterations (1,000,000
in emulation).  On a stuck GFX hang that cannot drain the GC, this
monopolizes a CPU for hundreds of milliseconds and stalls concurrent KFD and
userq callers waiting on amdgpu_mes_lock() (such as add_queue_mes()).

In addition, when gfx_v11_0_wait_gc_idle() times out and skips the
GRBM_SOFT_RESET pulse, gfx_v11_0_soft_reset_gfx_cp() still falls through to
the post-reset CP_STAT & GFX11_CP_STAT_MEM_BUSY udelay(1) loop, adding a
redundant full adev->usec_timeout spin on a condition already polled before
the reset.  Moving that post-reset loop inside if (!r) would avoid it.

[ ... ]

>  static int gfx_v11_0_soft_reset_gfx_cp(struct amdgpu_device *adev)
>  {
> -	u32 tmp, cntl, me_cntl;
> -	int i;
> +	u32 tmp, cntl, me_cntl, mes_cntl, rlc_cntl;
> +	int i, r =3D 0;
> =20
>  	amdgpu_gfx_rlc_enter_safe_mode(adev, 0);
>  	/* MES fetches its queues through CPF: keep it out of the reset. */
>  	amdgpu_mes_lock(&adev->mes);

[Severity: Medium]
Can entering RLC safe mode before acquiring amdgpu_mes_lock() allow a
concurrent SDMA queue reset to disable safe mode before the reset runs?

sdma_v6_0_reset_queue() -> amdgpu_mes_reset_legacy_queue() acquires
amdgpu_mes_lock(&adev->mes) without holding reset_mutex and calls
mes_v11_0_reset_queue_mmio(), which enters and exits RLC safe mode inside
the lock:

CPU0                                CPU1
gfx_v11_0_soft_reset_gfx_cp()       sdma_v6_0_reset_queue()
                                      amdgpu_mes_reset_legacy_queue()
                                        amdgpu_mes_lock(&adev->mes)
                                        mes_v11_0_reset_queue_mmio()
                                          amdgpu_gfx_rlc_enter_safe_mode()
  amdgpu_gfx_rlc_enter_safe_mode()
  /* sees in_safe_mode[0] =3D=3D true */
  amdgpu_mes_lock(&adev->mes)  (blocks)
                                          amdgpu_gfx_rlc_exit_safe_mode()
                                        amdgpu_mes_unlock(&adev->mes)
  /* acquires lock, safe mode off */
  adev->gfx.rlc.funcs->stop(adev)
  SOFT_RESET_GFX =3D 1  <-- safe mode disabled

CPU0 then halts MES and RLC F32 and pulses SOFT_RESET_GFX with RLC safe mode
disabled, risking register corruption or a failed soft reset.  Calling
amdgpu_gfx_rlc_enter_safe_mode() after amdgpu_mes_lock() would close this
ordering inversion.

> =20
> +	/* SOFT_RESET_GFX needs the GC quiet: halt MES and RLC F32. */
> +	mes_cntl =3D RREG32_SOC15(GC, 0, regCP_MES_CNTL);
> +	WREG32_SOC15(GC, 0, regCP_MES_CNTL, mes_cntl | CP_MES_CNTL__MES_HALT_MA=
SK);
> +	rlc_cntl =3D RREG32_SOC15(GC, 0, regRLC_CNTL);
> +	adev->gfx.rlc.funcs->stop(adev);

[Severity: Medium]
Can halting RLC F32 here race with concurrent RLC safe-mode callers that do
not hold reset_mutex or amdgpu_mes_lock()?

amdgpu_device_ip_soft_reset() takes only down_read(&adev->reset_domain->sem)
for engine resets, so paths like kfd_profiler_perfmon_clk() and
soc21_update_umd_stable_pstate() can enter or exit RLC safe mode
concurrently under only perfmon_clk_mutex:

CPU0                                CPU1
gfx_v11_0_soft_reset_gfx_cp()       kfd_profiler_perfmon_clk()
                                      amdgpu_gfx_rlc_enter_safe_mode()
                                        is_rlc_enabled() -> true
  adev->gfx.rlc.funcs->stop(adev)
  /* clears RLC_ENABLE_F32 */
                                        gfx_v11_0_set_safe_mode()
                                          polls RLC_SAFE_MODE.CMD
                                            <-- times out, RLC F32 halted

Because in_safe_mode[0] is an unlocked, non-refcounted boolean, CPU1 times
out busy-waiting for an ack from the halted RLC F32 while still marking
in_safe_mode[0] true.  Similarly, a concurrent exit right before stop(adev)
leaves SOFT_RESET_GFX running with safe mode disabled, and an active
soc21_update_umd_stable_pstate() loses safe mode when this function
unconditionally calls amdgpu_gfx_rlc_exit_safe_mode().

[ ... ]

> @@ -6868,16 +6928,21 @@ static int gfx_v11_0_soft_reset_gfx_cp(struct amd=
gpu_device *adev)

[ ... ]

> +	r =3D gfx_v11_0_wait_gc_idle(adev);
> +	if (!r) {
> +		tmp =3D RREG32_SOC15(GC, 0, regGRBM_SOFT_RESET);
> +		tmp =3D REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_CPF, 1);
> +		tmp =3D REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_CPG, 1);
> +		tmp =3D REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_GFX, 1);
> +		WREG32_SOC15(GC, 0, regGRBM_SOFT_RESET, tmp);
> +		tmp =3D RREG32_SOC15(GC, 0, regGRBM_SOFT_RESET);
> +		udelay(50);

[Severity: High]
Can pulsing SOFT_RESET_GFX here race with unquiesced SDMA and compute
clients that issue GC memory requests?

amdgpu_device_ip_soft_reset() stops only AMDGPU_RING_TYPE_GFX rings under
down_read(&adev->reset_domain->sem).  Kernel SDMA rings submit directly via
sdma_v6_0_ring_set_wptr() without MES, amdgpu_mes_suspend() never suspends
SDMA gangs on GFX11, and on GFX11 with mes_rev < 0x63 amdgpu_mes_suspend()
returns 0 as a no-op (and otherwise drops amdgpu_mes_lock() before this
function re-acquires it, leaving a window for KFD/userq submissions):

CPU0                                CPU1
gfx_v11_0_soft_reset_gfx_cp()       sdma_v6_0_ring_set_wptr()
  gfx_v11_0_wait_gc_idle() -> 0
                                      WDOORBELL64(...)  /* new GC request */
  SOFT_RESET_GFX =3D 1
  udelay(50)  <-- drops SDMA request

As the comment notes, SOFT_RESET_GFX drops in-flight memory requests and
leaves their clients waiting forever, wedging unrelated SDMA or compute
workloads.  Conversely, continuous concurrent SDMA or compute traffic keeps
GFX11_GC_MEM_BUSY or L2_BUSY asserted until gfx_v11_0_wait_gc_idle() times
out, causing amdgpu_job_timedout() to escalate from an isolated engine soft
reset to a full GPU reset via amdgpu_device_gpu_recover().

[ ... ]

> @@ -6889,7 +6954,14 @@ static int gfx_v11_0_soft_reset_gfx_cp(struct amdg=
pu_device *adev)
>  	}
>  	/* A VMID reset the hung PFP didn't handle survives the reset. */
>  	WREG32_SOC15(GC, 0, regCP_VMID_RESET, 0);
> +	WREG32_SOC15(GC, 0, regRLC_CNTL, rlc_cntl);
> +	WREG32_SOC15(GC, 0, regCP_MES_CNTL, mes_cntl);
>  	amdgpu_mes_unlock(&adev->mes);
> +	if (r) {
> +		/* PFP/ME stay halted: a full reset follows. */
> +		amdgpu_gfx_rlc_exit_safe_mode(adev, 0);
> +		return r;
> +	}

[Severity: Medium]
Is it safe to return with PFP and ME halted here when the caller
unconditionally resumes MES on error?

When gfx_v11_0_soft_reset_gfx_cp() returns -ETIMEDOUT, its sole caller
gfx_v11_0_soft_reset_engine() logs "gfx CP still busy after reset" and jumps
to fail:, which calls amdgpu_mes_resume(adev, 0).  Submitting
MES_SCH_API_RESUME while PFP and ME remain halted risks a 2.1 s polling
timeout (210 s in emulation), or an infinite schedule() loop when
halt_if_hws_hang is set in mes_v11_0_submit_pkt_and_poll_completion(),
delaying or blocking fallback full GPU recovery.

This error path also writes regCP_VMID_RESET =3D 0 and runs the post-reset
CP_STAT wait loop even though no soft reset pulse occurred.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217063402.2388=
301-1-Jesse.Zhang@amd.com?part=3D11
