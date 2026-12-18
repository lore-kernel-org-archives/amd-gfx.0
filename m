Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDA1B606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 23:47:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SqzAh8Ty
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 788F010F2FF;
	Fri, 18 Dec 2026 23:47:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B90E110F2E5
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 23:47:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4FF6740F23;
 Fri, 18 Dec 2026 23:47:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DFD41F000D9;
 Fri, 18 Dec 2026 23:47:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797637640;
 bh=ffOBefyAhMlMYo9tMa89YE3g3taCR4GhVOdJE4T/4g0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=SqzAh8TyEg+SiziScihcWqFhooQpk5eaUcjvldDQF4BHWumJI/mlSka6bYlJFJtJU
 4M/5rF+4sY2t41DAXJE4WRFh3F5Az9bnGp8AHO88wswMkRS0T93R/DEzJrQ51GpxaE
 97OjeJCUGizLht/7uZOKvJd+gS3YWOBRo9v5g1smLeBgzA5nEo9qaUHSSgou3TFW9A
 flI53BYe47Ryp79jRChj3lnaUT8dr+0gQkT441MTt36RYKtY+nik6af1sp2PwFMyzR
 0P7P3vkq9U/rt/9xgsQErFINSN3XTg+015Mlb75EXHYGhyb7EfBF3ELYsiLNBsyjnJ
 R9Io2PNTGBL7g==
Message-ID: <sashiko-outbox-278827@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 01/11] drm/amd/pm: add NVE slice power control
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218232321.120056-2-ruijing.dong@amd.com>
References: <20261218232321.120056-1-ruijing.dong@amd.com>
 <20261218232321.120056-2-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:47:19 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/amd/pm: unlocked nve_slices accesses in SMU lifecycle
  callbacks
- [Medium] drm/amd/pm: unsynchronized NVE slice state accesses during
  GPU reset
- [Low] drm/amd/pm: stale smu->nve_slices.on bits retained across
  smu_reset()
- [Low] drm/amd/pm: smu_set_nve_slices_internal() logs mutated nve->on
  mask
- [Low] drm/amd/pm: corrupted dev_dbg before-state on split NVE slice
  turn-off
- [Low] drm/amd/pm: undocumented locking contract on new NVE slice APIs
--

commit 4be1136ebd8f7fe3d31234afc1740cd6febafd23
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice power control

This commit adds amdgpu_dpm_set_nve_slices() and per-SMU slice tracking to
power NVE clock slices on and off.  It also turns off active slices during
smu_hw_fini() and smu_suspend() and clears the tracked slice mask on
non-S0ix resume.

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c b/drivers/gpu/drm/=
amd/pm/swsmu/amdgpu_smu.c
> index e679b95a3bf37..84fa03e8e2205 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c

[ ... ]

> @@ -2245,6 +2248,12 @@ static int smu_hw_fini(struct amdgpu_ip_block *ip_=
block)
>  	if (!smu->pm_enabled)
>  		return 0;
> =20
> +	if (nve->on) {
> +		dev_warn(adev->dev, "NVE slices 0x%x on at hw_fini\n",
> +			 nve->on);
> +		smu_set_nve_slices_internal(smu, nve->on, false, false);
> +	}
> +
>  	adev->pm.dpm_enabled =3D false;
> =20
>  	ret =3D smu_smc_hw_cleanup(smu);

[Severity: Low]
Can stale bits remain in smu->nve_slices.on across smu_reset()?

smu_hw_fini() ignores errors from smu_set_nve_slices_internal() and does
not clear nve->on before tearing down MP1.  When smu_reset() (via
smu_sys_set_pp_table()) calls smu_hw_fini() followed directly by
smu_hw_init(), smu_resume() is bypassed and neither function resets
smu->nve_slices.on to 0.  Any stale bit left set causes later
amdgpu_dpm_set_nve_slices(adev, mask, true) calls to compute
send =3D mask & ~nve->on =3D=3D 0 and return 0 without powering the slice b=
ack on.

Clearing smu->nve_slices.on in smu_hw_fini() or smu_hw_init() would avoid
leaving stale state after a reset.

[ ... ]

> @@ -2304,6 +2314,14 @@ static int smu_suspend(struct amdgpu_ip_block *ip_=
block)
>  	if (!smu->pm_enabled)
>  		return 0;
> =20
> +	if (nve->on) {
> +		dev_warn(adev->dev, "NVE slices 0x%x on at suspend\n",
> +			 nve->on);
> +		/* Not on S0ix: the NVE block keeps its slice mask over S0ix. */
> +		if (!adev->in_s0ix)
> +			smu_set_nve_slices_internal(smu, nve->on, false, false);
> +	}
> +
>  	adev->pm.dpm_enabled =3D false;
> =20
>  	ret =3D smu_smc_hw_cleanup(smu);

[Severity: Medium]
Can smu_suspend(), smu_resume(), and smu_hw_fini() race with runtime NVE
slice callers on smu->nve_slices.on and adev->pm.dpm_enabled?

amdgpu_dpm_set_nve_slices() and PM sysfs handlers serialize under
adev->pm.mutex, and amdgpu_pm_dev_state_check() checks amdgpu_in_reset()
and adev->in_suspend locklessly.  The SMU lifecycle callbacks do not hold
adev->pm.mutex, so an in-flight caller can overlap with teardown:

CPU0                              CPU1
amdgpu_dpm_set_nve_slices()       smu_suspend()
  mutex_lock(&adev->pm.mutex)
  smu_set_nve_slices_internal()
    check dpm_enabled (true)
    send =3D mask & ~nve->on
                                    if (nve->on)
                                      smu_set_nve_slices_internal(...)
                                    adev->pm.dpm_enabled =3D false
                                    smu_smc_hw_cleanup()
    nve->set_slices(smu, send, 1)   <-- powers on slice during teardown
    nve->on =3D next                  <-- lost update / stale mask
  mutex_unlock(&adev->pm.mutex)

The same lack of locking also lets concurrent split turn-offs corrupt the
send & ~nve->on rollback check.  Note that smu_hw_fini() cannot simply
acquire adev->pm.mutex unconditionally because amdgpu_dpm_set_pp_table()
already holds it across smu_sys_set_pp_table() -> smu_reset() ->
smu_hw_fini(), so serialization needs either a dedicated mutex nested
inside adev->pm.mutex or locked/unlocked helpers for smu_hw_fini().

[ ... ]

> @@ -2342,6 +2360,9 @@ static int smu_resume(struct amdgpu_ip_block *ip_bl=
ock)
> =20
>  	dev_info(adev->dev, "SMU is resuming...\n");
> =20
> +	if (!adev->in_s0ix)
> +		smu->nve_slices.on =3D 0;
> +
>  	ret =3D smu_start_smc_engine(smu);
>  	if (ret) {
>  		dev_err(adev->dev, "SMC engine is not correctly up!\n");

[Severity: Medium]
Is smu->nve_slices state synchronized against GPU reset?

During GPU reset, amdgpu_device_gpu_recover() holds
adev->reset_domain->sem and runs smu_suspend() and smu_resume() without
adev->pm.mutex.  Neither sysfs nor the stable-pstate path serializes with
reset: amdgpu_pm_dev_state_check() checks amdgpu_in_reset() locklessly, and
amdgpu_ctx_stable_pstate() and amdgpu_ctx_fini() call
amdgpu_dpm_force_performance_level() without checking amdgpu_in_reset() or
holding adev->reset_domain->sem.

With follow-up commits "drm/amd/pm: add NVE slice helpers for SMU 15.0",
"drm/amd/pm: add pp_dpm_nveclk sysfs files", and "drm/amd/pm: add NVE slice
power control for SMU 15.0.5", smu_resume() -> smu_smc_hw_setup() ->
smu_v15_0_init_nve_slices() clears and repopulates nve->slot[] and
nve->table[] in place unlocked while sysfs reads and performance-level
resets access them under only adev->pm.mutex:

CPU0                              CPU1
pp_dpm_nveclk1_show()             amdgpu_device_gpu_recover()
  amdgpu_pm_dev_state_check()
    amdgpu_in_reset() =3D=3D false
                                    down_write(&reset_domain->sem)
                                    smu_suspend()
                                    smu_resume()
                                      smu->nve_slices.on =3D 0
                                      smu_v15_0_init_nve_slices()
                                        memset(table, 0, ...)
                                        table->count =3D lvl[s]
  mutex_lock(&adev->pm.mutex)
  smu_v15_0_0_emit_clk_levels()
    read table->dpm_levels[i]       <-- torn 0 MHz levels before fill
                                        table->dpm_levels[j].value =3D ...

This data race can expose torn 0 MHz levels or spurious -ENOENT to
userspace, and can let smu_v15_0_nve_reset_clk_limits() observe stale
nve->on state and send clock-limit messages during reset recovery.

[ ... ]

> +	ret =3D nve->set_slices(smu, send, on);
> +	if (ret) {
> +		if (ret !=3D -EOPNOTSUPP)
> +			dev_err(smu->adev->dev, "NVE slices %s 0x%x failed\n",
> +				on ? "on" : "off", send);
> +		/* Undo a partial split turn-off. */
> +		if (undo && !on && (send & ~nve->on))
> +			smu_set_nve_slices_internal(smu, send & ~nve->on,
> +						    true, false);
> +		return ret;
> +	}
> +
> +	next =3D on ? nve->on | send : nve->on & ~send;
> +	dev_dbg(smu->adev->dev, "NVE slices %s req 0x%x sent 0x%x: 0x%x -> 0x%x=
\n",
> +		on ? "on" : "off", mask, send, nve->on, next);
> +	nve->on =3D next;

[Severity: Low]
Does dev_dbg() print the already-mutated nve->on mask after a split
turn-off?

Because nve->set_slices() clears bits in nve->on for each part it turns
off, nve->on has already been updated by the time dev_dbg() runs (for
example logging 0x1 -> 0x0 instead of 0x7 -> 0x0).  Saving the original
nve->on before calling nve->set_slices() would keep the trace accurate.

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h b/drivers/gpu/=
drm/amd/pm/swsmu/inc/amdgpu_smu.h
> index 4e6dc9d412562..7e65e1d7e226e 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h
> +++ b/drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h
> @@ -489,6 +489,18 @@ struct smu_power_gate {
>  	atomic_t umsch_mm_gated;
>  };
> =20
> +#define SMU_NVE_MAX_SLICES	3
> +
> +struct smu_nve_slices {
> +	uint32_t on;
> +	uint32_t mask;		/* slices that the SMU has */
> +	/*
> +	 * NULL: no NVE slice control. A split turn-off must clear @on for
> +	 * each part that it turned off.
> +	 */
> +	int (*set_slices)(struct smu_context *smu, uint32_t mask, bool on);
> +};

[Severity: Low]
Does requiring set_slices() to mutate core-owned nve->on in place split
state ownership unnecessarily?

When a backend clears bits from nve->on during a split turn-off (as in
commit "drm/amd/pm: add NVE slice power control for SMU 15.0.5"),
smu_set_nve_slices_internal() ends up logging the post-mutation mask as the
before-state in dev_dbg(), and the contract also has no matching partial
rollback path for split turn-on.  Having set_slices() report the completed
slice mask via an out-parameter would keep nve->on updates solely in core
code.

[ ... ]

> @@ -2008,6 +2021,7 @@ int smu_reset_sdma(struct smu_context *smu, uint32_=
t inst_mask);
>  bool smu_reset_sdma_is_supported(struct smu_context *smu);
>  int smu_reset_vcn(struct smu_context *smu, uint32_t inst_mask);
>  bool smu_reset_vcn_is_supported(struct smu_context *smu);
> +int smu_set_nve_slices(struct smu_context *smu, uint32_t mask, bool on);
>  int smu_set_pm_policy(struct smu_context *smu, enum pp_pm_policy p_type,
>  		      int level);

[Severity: Low]
Should the locking requirements for smu_set_nve_slices() and
struct smu_nve_slices be documented and asserted?

amdgpu_dpm_set_nve_slices() holds adev->pm.mutex across
smu_set_nve_slices() and set_slices(), while smu_hw_fini() and
smu_suspend() do not.  Without documentation or
lockdep_assert_held(&smu->adev->pm.mutex), a future backend whose
set_slices() acquires adev->pm.mutex to update nve->on would self-deadlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218232321.1200=
56-1-ruijing.dong@amd.com?part=3D1
