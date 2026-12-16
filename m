Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90239606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 00:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lscRw4cY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2CBCC10E0D2;
	Wed, 16 Dec 2026 00:43:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 200F810E760
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 00:43:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 52404609F8;
 Wed, 16 Dec 2026 00:43:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E818D1F00936;
 Wed, 16 Dec 2026 00:43:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797381800;
 bh=FRrF/WHChdVKS+gWafGJeayVfqbNsqgUWN+4vA0saps=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=lscRw4cYzl9lWTlvFMZMagnf0JiSNDTq0chYL6ykAz3LIKaAqzAXRn3yOSINlYs+c
 eMY3g3mxbUbvd7wOUBJco15vOKwyW7iNUbSz7m41dSI4KxLkSUPIS3U5qpTEzlIJF7
 p4bk1oftefYuEdtLjlRZWrCoysFFv+YwIXyy25lvpkXaFpEQEREDkEFIqikCfr+VDy
 UT4gHsc42BHyblobVCiKxQhr7iCMBAkZKZKwK/TCF1WqIfH8+Cffw00pXo3AlkfL4p
 1AaZc27L1YWreHp95LeWajAWl157sg1cnGXe+uel0tomYVs5uYn7EZwUD2hCK6ARXJ
 gitOOsucjxs9A==
Message-ID: <sashiko-outbox-271727@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 1/9] drm/amd/pm: add NVE slice power control
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216002138.3243686-2-ruijing.dong@amd.com>
References: <20261216002138.3243686-1-ruijing.dong@amd.com>
 <20261216002138.3243686-2-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 00:43:19 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/amd/pm: unlocked nve_slices update in smu_resume() races
  with sysfs
- [Low] drm/amd/pm: smu_nve_force_clk_levels() skips DPM_NVE check when
  slice is off
- [Low] drm/amd/pm: smu_hw_fini() runs NVE slice power-on rollback
  during teardown
- [Low] drm/amd/pm: smu_reset_nve_clk_limits() ignores unclamp errors
  and clears state
- [Low] drm/amd/pm: NVE soft clock limits desync on partial failure or
  reset error
- [Low] drm/amd/pm: smu_suspend() and smu_resume() desync NVE slice
  state
--

commit e116d98f19458de8314967c729f1e9ceb085ce58
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice power control

This commit adds amdgpu_dpm_set_nve_slices() to turn the NVE clock slices
(base, ENC, DEC) on and off, along with pp_dpm_nveclk1..3 sysfs attributes
to select their clock levels and SMU v15.0 helpers to map logical slices to
PMFW clocks.

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c b/drivers/gpu/drm/=
amd/pm/swsmu/amdgpu_smu.c
> index e679b95a3bf37..22a38700df419 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c

[ ... ]

> @@ -2245,6 +2248,12 @@ static int smu_hw_fini(struct amdgpu_ip_block *ip_=
block)
>  	if (!smu->pm_enabled)
>  		return 0;
> =20
> +	if (smu->nve_slices.on) {
> +		dev_warn(adev->dev, "NVE slices 0x%x on at hw_fini\n",
> +			 smu->nve_slices.on);
> +		smu_set_nve_slices(smu, smu->nve_slices.on, false);
> +	}
> +
>  	adev->pm.dpm_enabled =3D false;

[Severity: Low]
Should smu_hw_fini() suppress the power-on rollback in smu_set_nve_slices()
during teardown?

If a split turn-off powers off ENC/DEC, clears them from nve_slices.on, and
then fails on AMD_NVE_SLICE_BASE, smu_set_nve_slices() turns the already
disabled slices back on and reapplies cached soft clock limits right before
smu_smc_hw_cleanup() and smu_reset_mp1_state().  Since smu_hw_fini() ignores
the return value, teardown proceeds with ENC and DEC newly powered back on
instead of leaving as many slices off as possible.

[ ... ]

> @@ -2304,6 +2313,10 @@ static int smu_suspend(struct amdgpu_ip_block *ip_=
block)
>  	if (!smu->pm_enabled)
>  		return 0;
> =20
> +	if (smu->nve_slices.on)
> +		dev_warn(adev->dev, "NVE slices 0x%x on at suspend\n",
> +			 smu->nve_slices.on);
> +
>  	adev->pm.dpm_enabled =3D false;

[Severity: Low]
Can smu_suspend() and smu_resume() desynchronize smu->nve_slices.on from
hardware when suspend unwinds or thaws without powering down the ASIC?

Unlike smu_hw_fini(), smu_suspend() only warns when smu->nve_slices.on is
non-zero instead of turning the slices off.  If a non-S0ix suspend aborts
and unwinds through amdgpu_device_ip_suspend_phase2(), smu_resume() clears
smu->nve_slices.on to 0 even though the ASIC never powered down.

If resume then stops before the NVE block turns slices back on, hardware
slices remain on while smu->nve_slices.on is 0, so later turn-off calls in
smu_set_nve_slices() compute send =3D=3D 0 and return 0 without messaging P=
MFW.

[ ... ]

> @@ -2342,6 +2355,9 @@ static int smu_resume(struct amdgpu_ip_block *ip_bl=
ock)
> =20
>  	dev_info(adev->dev, "SMU is resuming...\n");
> =20
> +	if (!adev->in_s0ix)
> +		smu->nve_slices.on =3D 0;
> +
>  	ret =3D smu_start_smc_engine(smu);

[Severity: Medium]
Can smu_resume() race with pp_dpm_nveclk1..3 sysfs accesses on
smu->nve_slices during GPU reset?

struct smu_nve_slices is documented as protected by adev->pm.mutex, which
sysfs callers hold, but amdgpu_pm_dev_state_check() only checks
amdgpu_in_reset() locklessly without adev->reset_domain->sem.  During GPU
reset, smu_suspend() and smu_resume() run without adev->pm.mutex:

CPU0 (sysfs write)                   CPU1 (GPU reset)
amdgpu_pm_dev_state_check()
  amdgpu_in_reset() =3D=3D 0
mutex_lock(&adev->pm.mutex)
                                     smu_suspend()
                                     smu_resume()
                                       smu->nve_slices.on =3D 0
                                       smu_smc_hw_setup()
                                         ... -> smu_v15_0_init_nve_slices()
                                           memset(table, 0, ...)
                                           table->count =3D lvl[s]
smu_nve_force_clk_levels()
  min_mhz =3D dpm_levels[min].value
  <-- reads 0 MHz before loop fills values
                                           dpm_levels[j].value =3D clk[s][j]

This data race can expose 0 MHz levels to sysfs reads or cause
smu_nve_force_clk_levels() to cache a 0 MHz soft_min_mhz, which
smu_set_nve_slices() then sends via SetSoftMinNve on every later turn-on.
Taking adev->pm.mutex around the smu->nve_slices updates in smu_suspend()
and smu_resume() avoids the race while preserving reset_domain->sem ->
adev->pm.mutex lock order.

[ ... ]

> @@ -2660,6 +2676,78 @@ static enum amd_dpm_forced_level smu_get_performan=
ce_level(void *handle)
>  	return smu_dpm_ctx->dpm_level;
>  }
> =20
> +/* PMFW rejects a max below the current min. */
> +static int smu_nve_set_soft_freq(struct smu_context *smu, int slice,
> +				 uint32_t min_mhz, uint32_t max_mhz)
> +{
> +	const struct pptable_funcs *funcs =3D smu->ppt_funcs;
> +	uint32_t lowest =3D smu->nve_slices.table[slice].dpm_levels[0].value;
> +	int ret;
> +
> +	ret =3D funcs->set_nve_soft_min(smu, slice, lowest);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D funcs->set_nve_soft_max(smu, slice, max_mhz);
> +	if (ret || min_mhz =3D=3D lowest)
> +		return ret;
> +
> +	return funcs->set_nve_soft_min(smu, slice, min_mhz);
> +}

[Severity: Low]
Can a partial failure in smu_nve_set_soft_freq() leave PMFW limits out of
sync with soft_min_mhz and soft_max_mhz?

If set_nve_soft_min(lowest) and set_nve_soft_max(max_mhz) succeed on an
active slice with no prior limit, and the final set_nve_soft_min(min_mhz)
fails, smu_nve_force_clk_levels() returns early without rolling back PMFW or
updating soft_max_mhz[slice].  PMFW stays clamped to max_mhz while
soft_max_mhz[slice] remains 0, so smu_reset_nve_clk_limits() later skips
unclamping that slice when leaving manual mode.

> +static int smu_nve_force_clk_levels(struct smu_context *smu,
> +				    enum smu_clk_type clk_type, uint32_t mask)
> +{
[ ... ]
> +	if (nve->on & BIT(slice)) {
> +		ret =3D smu_nve_set_soft_freq(smu, slice, min_mhz, max_mhz);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	nve->soft_min_mhz[slice] =3D min_mhz;
> +	nve->soft_max_mhz[slice] =3D max_mhz;
> +
> +	return 0;
> +}

[Severity: Low]
Does smu_nve_force_clk_levels() skip the SMU_FEATURE_DPM_NVE_BIT check when
the slice is powered off?

SMU_FEATURE_DPM_NVE_BIT is only checked inside smu_v15_0_set_nve_soft_min()
and smu_v15_0_set_nve_soft_max().  When DPM_NVE is disabled in PMFW and the
slice is off, a write to pp_dpm_nveclk1..3 succeeds and caches soft_min_mhz
and soft_max_mhz instead of failing, causing smu_set_nve_slices() to retry
and log a dev_warn() on every later slice turn-on without clearing them.

> +static void smu_reset_nve_clk_limits(struct smu_context *smu)
> +{
> +	struct smu_nve_slices *nve =3D &smu->nve_slices;
> +	int i;
> +
> +	for (i =3D 0; i < SMU_NVE_NUM_SLICES; i++) {
> +		if (!nve->soft_max_mhz[i])
> +			continue;
> +		if (nve->table[i].count)
> +			smu_nve_force_clk_levels(smu, SMU_NVECLK1 + nve->slot[i],
> +						 GENMASK(nve->table[i].count - 1, 0));
> +		nve->soft_min_mhz[i] =3D 0;
> +		nve->soft_max_mhz[i] =3D 0;
> +	}
> +}

[Severity: Low]
Should smu_reset_nve_clk_limits() handle errors from
smu_nve_force_clk_levels() before clearing soft_min_mhz and soft_max_mhz?

When leaving manual mode while a slice is active, a failed unclamp is
discarded without a warning (and SMU_RESP_CMD_FAIL logs nothing in smu_cmn),
leaving PMFW clamped to the old manual limits while zeroing soft_max_mhz[i]
prevents later performance-level transitions from retrying.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216002138.3243=
686-1-ruijing.dong@amd.com?part=3D1
