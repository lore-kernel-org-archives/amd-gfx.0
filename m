Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A8C606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 06:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abgZmmlk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B76E10E220;
	Thu, 17 Dec 2026 06:54:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E406D10E220
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:54:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5A241609CE;
 Thu, 17 Dec 2026 06:54:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E89251F00936;
 Thu, 17 Dec 2026 06:54:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797490488;
 bh=txus7siuqy45h2R4rg4iQ/Eit7ZdFWNmx+4hnOFWSFE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=abgZmmlkWa/Fy/WsYTpuE84S1TKK7w71mXvZa5P8qT4E0iV1tBdkBPrUx+szRuYFr
 aXwDJmWVsGF08ZRmCj9XVFwwqUM46JViH6kdcyTBOyN3yyFadi0l8AZK0R5i2C1wIG
 SGsqcy31SDwh/z6bgQSCSBgLqruHQpwmjT/EDDzoMsoen3rwy8GARKJte7Bc8zDjnn
 6Yov5iW5Y+BQOnQil85Suf/j/l4zaqKXXxzHVjuWCl/e70qmdM8df8BbTHj6JhsYtV
 B+81fG7Ze5IlPtdg5FQCsGI0LDk2HGb7GUpjkT8zBW8d0v94U0momkao98H2fcMrsB
 zeL/vCAmwyMLg==
Message-ID: <sashiko-outbox-274633@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 10/14] drm/amdgpu/gfx12: include SOFT_RESET_GFX in
 the gfx engine soft reset
To: "Jesse Zhang" <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217063402.2388301-10-Jesse.Zhang@amd.com>
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
 <20261217063402.2388301-10-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:54:47 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/amdgpu/gfx12: SOFT_RESET_GFX lacks SDMA and compute
  quiescing
- [High] drm/amdgpu/gfx12: MES halt and SOFT_RESET_GFX race with PASID
  TLB flush
- [Medium] drm/amdgpu/gfx12: SOFT_RESET_GFX loses hw_init golden and
  per-VMID state
- [Medium] drm/amdgpu/gfx12: wait_gc_idle() timeout leaves PFP and ME
  halted
- [Medium] drm/amdgpu/gfx12: RLC stop/restore in soft reset races with
  safe-mode callers
- [Medium] drm/amdgpu: gfx_v12_0_soft_reset_gfx_cp() leaves PFP/ME
  halted on timeout
- [Low] drm/amdgpu/gfx12: post-reset CP_STAT wait runs even when reset
  is skipped
--

commit 0bc87fdbff06de6750affea48991a049b4a73199
Author: Jesse Zhang <Jesse.Zhang@amd.com>

drm/amdgpu/gfx12: include SOFT_RESET_GFX in the gfx engine soft reset

This commit adds GRBM_SOFT_RESET.SOFT_RESET_GFX to the GFX12 engine soft
reset in gfx_v12_0_soft_reset_gfx_cp().  Before pulsing the reset, it halts
MES and RLC F32 and polls GC memory interfaces to drain via a new
gfx_v12_0_wait_gc_idle() helper, skipping the pulse and returning an error
on timeout.

> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v12_0.c
> index 7b1aa93ed3f51..e9eebefda80cf 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c

[ ... ]

> @@ -3888,16 +3888,78 @@ static int gfx_v12_0_wait_for_idle(struct amdgpu_=
ip_block *ip_block)

[ ... ]

>  static int gfx_v12_0_soft_reset_gfx_cp(struct amdgpu_device *adev)
>  {
> -	u32 tmp, cntl, me_cntl;
> -	int i;
> +	u32 tmp, cntl, me_cntl, mes_cntl, rlc_cntl;
> +	int i, r =3D 0;
> =20
>  	amdgpu_gfx_rlc_enter_safe_mode(adev, 0);
>  	/* MES fetches its queues through CPF: keep it out of the reset. */
>  	amdgpu_mes_lock(&adev->mes);
> =20
> +	/* SOFT_RESET_GFX needs the GC quiet: halt MES and RLC F32. */
> +	mes_cntl =3D RREG32_SOC15(GC, 0, regCP_MES_CNTL);
> +	WREG32_SOC15(GC, 0, regCP_MES_CNTL, mes_cntl | CP_MES_CNTL__MES_HALT_MA=
SK);

[Severity: High]
Can halting MES here race with concurrent PASID TLB invalidations on
AMDGPU_MES_KIQ_PIPE?

amdgpu_device_ip_soft_reset() only holds down_read(&adev->reset_domain->sem=
),
so amdgpu_gmc_flush_gpu_tlb_pasid_xccs() can run concurrently via
down_read_trylock().  On GC 12.0, flush_pasid_uses_kiq is false, so it calls
gmc_v12_0_flush_gpu_tlb_pasid(), which invokes
adev->mes.funcs->invalidate_tlbs_pasid() without amdgpu_mes_lock(&adev->mes)
and discards any error return:

CPU0                              CPU1
amdgpu_device_ip_soft_reset()
  down_read(&reset_domain->sem)
  ...
  gfx_v12_0_soft_reset_gfx_cp()
    amdgpu_mes_lock(&adev->mes)
                                  amdgpu_gmc_flush_gpu_tlb_pasid_xccs()
                                    down_read_trylock(&reset_domain->sem)
                                    gmc_v12_0_flush_gpu_tlb_pasid()
                                      invalidate_tlbs_pasid()
                                        submit MES_SCH_API_INV_TLBS on KIQ
    WREG32(regCP_MES_CNTL, ... | MES_HALT)
    ...
    pulse SOFT_RESET_GFX          <-- drops in-flight TLB flush request

Because CP_MES_CNTL__MES_HALT_MASK halts both MES pipes, an in-flight
MES_SCH_API_INV_TLBS request can be dropped by SOFT_RESET_GFX or time out
silently, leaving stale GPU TLB entries after unmap or HMM invalidation.
When enable_uni_mes is off, gmc_v12_0_flush_gpu_tlb_pasid() similarly issues
unsynchronized MMIO GFXHUB/GCVM_L2 flushes across the reset.

> +	rlc_cntl =3D RREG32_SOC15(GC, 0, regRLC_CNTL);
> +	adev->gfx.rlc.funcs->stop(adev);

[Severity: Medium]
Does stopping RLC F32 and toggling RLC safe mode here race with concurrent
safe-mode callers?

gfx_v12_0_soft_reset_gfx_cp() holds down_read(&adev->reset_domain->sem) and
mec.reset_mutex, but not adev->gfx.perfmon_clk_mutex or adev->pm.mutex.
Userspace paths such as kfd_ioctl_profiler() ->
amdgpu_gfx_perfmon_clk_override() and AMDGPU_CTX_OP_SET_STABLE_PSTATE ->
soc24_update_umd_stable_pstate() call amdgpu_gfx_rlc_enter_safe_mode() and
amdgpu_gfx_rlc_exit_safe_mode() under perfmon_clk_mutex:

CPU0                              CPU1
gfx_v12_0_soft_reset_gfx_cp()     soc24_update_umd_stable_pstate()
  ...                               mutex_lock(&perfmon_clk_mutex)
                                    amdgpu_gfx_rlc_enter_safe_mode()
                                      is_rlc_enabled() -> true
  rlc.funcs->stop(adev)
                                      set_safe_mode()
                                        poll RLC_SAFE_MODE.CMD <-- times out

Likewise, a concurrent amdgpu_gfx_rlc_exit_safe_mode() can observe
is_rlc_enabled() =3D=3D false and silently skip leaving safe mode, or clear=
 the
unprotected in_safe_mode[0] boolean and write GC/RLC registers such as
regRLC_CGTT_MGCG_OVERRIDE while SOFT_RESET_GFX is in progress.

[ ... ]

> @@ -3921,16 +3983,21 @@ static int gfx_v12_0_soft_reset_gfx_cp(struct amd=
gpu_device *adev)
>  	tmp =3D REG_SET_FIELD(tmp, CP_SOFT_RESET_CNTL, GFX_HQD_REG_RESET, 1);
>  	WREG32_SOC15(GC, 0, regCP_SOFT_RESET_CNTL, tmp);
> =20
> -	tmp =3D RREG32_SOC15(GC, 0, regGRBM_SOFT_RESET);
> -	tmp =3D REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_CPF, 1);
> -	tmp =3D REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_CPG, 1);
> -	WREG32_SOC15(GC, 0, regGRBM_SOFT_RESET, tmp);
> -	tmp =3D RREG32_SOC15(GC, 0, regGRBM_SOFT_RESET);
> -	udelay(50);
> -	tmp =3D REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_CPF, 0);
> -	tmp =3D REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_CPG, 0);
> -	WREG32_SOC15(GC, 0, regGRBM_SOFT_RESET, tmp);
> -	tmp =3D RREG32_SOC15(GC, 0, regGRBM_SOFT_RESET);
> +	r =3D gfx_v12_0_wait_gc_idle(adev);
> +	if (!r) {
> +		tmp =3D RREG32_SOC15(GC, 0, regGRBM_SOFT_RESET);
> +		tmp =3D REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_CPF, 1);
> +		tmp =3D REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_CPG, 1);
> +		tmp =3D REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_GFX, 1);
> +		WREG32_SOC15(GC, 0, regGRBM_SOFT_RESET, tmp);
> +		tmp =3D RREG32_SOC15(GC, 0, regGRBM_SOFT_RESET);
> +		udelay(50);
> +		tmp =3D REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_CPF, 0);
> +		tmp =3D REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_CPG, 0);
> +		tmp =3D REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_GFX, 0);
> +		WREG32_SOC15(GC, 0, regGRBM_SOFT_RESET, tmp);
> +		tmp =3D RREG32_SOC15(GC, 0, regGRBM_SOFT_RESET);
> +	}

[Severity: High]
Are SDMA and compute/MEC clients actually quiesced before waiting for GC
idle and pulsing SOFT_RESET_GFX?

amdgpu_device_ip_soft_reset() stops only AMDGPU_RING_TYPE_GFX rings under
down_read(&adev->reset_domain->sem), leaving kernel SDMA and compute rings
active.  In addition, amdgpu_mes_suspend() only sets suspend_all_sdma_gangs
on IP_VERSION(12, 1, 0) (and mes_v12_0_suspend_gang() does not pass it), and
gfx_v12_0_soft_reset_engine() ignores amdgpu_mes_suspend() errors and drops
amdgpu_mes_lock across amdgpu_userq_save_hqds(), leaving SDMA and compute
queues running.

Because gfx_v12_0_soft_reset_gfx_cp() only halts MES, RLC F32, and PFP/ME,
an unquiesced SDMA or compute client can issue a GC memory request right
after gfx_v12_0_wait_gc_idle() returns 0 and have it dropped during the 50 =
us
SOFT_RESET_GFX pulse, permanently wedging that engine.  Under active SDMA
traffic, GFX12_GC_MEM_BUSY and GCVM_L2_STATUS also stay busy until
gfx_v12_0_wait_gc_idle() times out, escalating an isolated GFX reset to a
full GPU reset.

[Severity: Medium]
Does pulsing SOFT_RESET_GFX wipe non-default registers programmed only
during gfx_v12_0_hw_init()?

After gfx_v12_0_soft_reset_gfx_cp(), gfx_v12_0_soft_reset_engine() only
re-enables KGQ and calls gfx_v12_0_cp_gfx_start(), while GFXOFF is held
disabled across the reset so RLC does not restore boot values.  As a result,
golden errata registers from gfx_v12_0_init_golden_registers()
(regDB_MEM_CONFIG, regCB_HW_CONTROL_1, regGL2C_CTRL5) and per-VMID state
from gfx_v12_0_constants_init() and gfx_v12_0_init_compute_vmid()
(regSH_MEM_CONFIG, regSH_MEM_BASES, regSPI_GDBG_PER_VMID_CNTL.TRAP_EN) are
never re-applied, risking rendering corruption, shader aperture faults, or
broken KFD trap handling until a full reset or suspend/resume.

[ ... ]

> @@ -3942,7 +4009,14 @@ static int gfx_v12_0_soft_reset_gfx_cp(struct amdg=
pu_device *adev)
>  	}
>  	/* A VMID reset the hung PFP didn't handle survives the reset. */
>  	WREG32_SOC15(GC, 0, regCP_VMID_RESET, 0);

[Severity: Low]
Should the post-reset regCP_STAT busy-wait loop be skipped when
gfx_v12_0_wait_gc_idle() fails and GRBM_SOFT_RESET is not pulsed?

When r is non-zero, the pre-reset regCP_STAT wait has already run and no
reset pulse occurred, so polling GFX12_CP_STAT_MEM_BUSY again adds another
full adev->usec_timeout stall while MES and RLC F32 remain halted and
amdgpu_mes_lock is held.  gfx_v12_0_soft_reset_engine() also then logs "gfx
CP still busy after reset" even though the reset pulse was skipped and
PFP/ME were intentionally left halted.

> +	WREG32_SOC15(GC, 0, regRLC_CNTL, rlc_cntl);
> +	WREG32_SOC15(GC, 0, regCP_MES_CNTL, mes_cntl);
>  	amdgpu_mes_unlock(&adev->mes);
> +	if (r) {
> +		/* PFP/ME stay halted: a full reset follows. */
> +		amdgpu_gfx_rlc_exit_safe_mode(adev, 0);
> +		return r;
> +	}

[Severity: Medium]
Is it safe to return with ME_HALT and PFP_HALT still set on a
gfx_v12_0_wait_gc_idle() timeout?

The caller gfx_v12_0_soft_reset_engine() jumps to its fail path and
immediately calls amdgpu_mes_resume(adev, 0) while PFP and ME are still
halted, risking a MES resume timeout.  In addition,
amdgpu_device_gpu_recover() is not guaranteed to execute a full ASIC reset
(for instance, if it yields to RAS recovery or takes the already-signaled
job fast path), which leaves PFP and ME halted.

[Severity: Medium]
If the timed-out GFX job finishes and signals job->hw_fence before
regCP_ME_CNTL halts PFP and ME, and gfx_v12_0_wait_gc_idle() then times out
(for example due to concurrent SDMA traffic), can PFP and ME be left
permanently halted?

When amdgpu_job_timedout() falls back to amdgpu_device_gpu_recover(), the
job_signaled fast path skips amdgpu_device_asic_reset() and restarts all
ring schedulers without unhalting PFP/ME:

drivers/gpu/drm/amd/amdgpu/amdgpu_device.c:amdgpu_device_gpu_recover() {
    ...
	if (job && (dma_fence_get_status(&job->hw_fence->base) > 0)) {
		job_signaled =3D true;
		dev_info(adev->dev, "Guilty job already signaled, skipping HW reset");
		goto post_resume;
	}
    ...
}

Subsequent GFX submissions then stall until another scheduler timeout
falsely faults an unrelated context.  Restoring regCP_ME_CNTL when the reset
pulse is skipped would avoid leaving the CP halted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217063402.2388=
301-1-Jesse.Zhang@amd.com?part=3D10
