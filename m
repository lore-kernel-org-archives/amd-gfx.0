Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AAB0606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 19:46:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQ021RBa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07159112E0E;
	Thu, 10 Dec 2026 19:46:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 89063112E0E
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 19:46:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 00B5E6201B;
 Thu, 10 Dec 2026 19:46:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 999C21F0092B;
 Thu, 10 Dec 2026 19:46:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796931964;
 bh=gtTbY2vwIepHiSse2Ob4gmKkQ3Wu2UXShPdykVQq8aM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=EQ021RBaEsLGprTsIPlkU2JAXe6y3EiO8MzhSnjMXcbrZq2bdq6E8IjIlb/dYr8Dg
 SLSZCdXgDGBWuHLjSXgaP4lQBTXRTsPwlimJaMExru+ZIi8ftbI/h6+aIbfvdGLSgl
 bAo7+jQpFb9tatAqdZNtS9WtxP8vfq6xKtfc8nr+HvXzLn0Vof/01oO5Vrsu50XMRF
 UTBN0xJOeY6ugei7FZQUJVqtxAowe6o9D/kL05ztHX53eWdwrTz6zIx9ASuMpEjmQH
 jFng+mSvjrzPt5SRjuIeoQ9lJwDrGdi3RkwYCd/hHtMBBbR+1h11zAKEwPoW4L8ygW
 y2qT8wV8SbnGw==
Message-ID: <sashiko-outbox-261953@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/9] drm/amd/pm: add NVE slice power control
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261210192156.2354487-2-ruijing.dong@amd.com>
References: <20261210192156.2354487-1-ruijing.dong@amd.com>
 <20261210192156.2354487-2-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 19:46:04 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/amd/pm: race on smu->nve_slices between smu_resume() and
  pp_dpm_nveclk
- [Low] drm/amd/pm: smu_nve_set_soft_freq() desyncs limits on partial
  failure
- [Low] drm/amd/pm: smu_reset_nve_clk_limits() ignores NVE clock reset
  errors
- [Low] drm/amd/pm: smu_nve_force_clk_levels() skips DPM_NVE check when
  slice is off
- [Low] drm/amd/pm: smu_hw_fini() rolls back partial NVE slice turn-off
--

commit a771c471a8c4c731bff8dd447f32ae650c3191e1
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice power control

This patch adds amdgpu_dpm_set_nve_slices() to power NVE slices on and off,
along with pp_dpm_nveclk1..3 sysfs interfaces and SMU v15.0 helpers to
manage their soft clock limits.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c b/drivers/gpu/drm/=
amd/pm/swsmu/amdgpu_smu.c
> index e679b95a3bf37..22a38700df419 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c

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
Can a failure in set_nve_soft_max() or the second set_nve_soft_min() leave
PMFW and nve->soft_min_mhz/soft_max_mhz out of sync?

When an active slice is first limited, if set_nve_soft_max() succeeds and t=
he
second set_nve_soft_min() fails, smu_nve_force_clk_levels() returns early
without updating nve->soft_max_mhz[slice].  Hardware stays clamped to max_m=
hz
while soft_max_mhz[slice] remains 0, so smu_reset_nve_clk_limits() will skip
unclamping that slice when leaving manual DPM mode until the slice
power-cycles.

> +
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
Should this check SMU_FEATURE_DPM_NVE_BIT even when the slice is powered of=
f?

smu_v15_0_set_nve_soft_min() and smu_v15_0_set_nve_soft_max() only check
SMU_FEATURE_DPM_NVE_BIT when smu_nve_set_soft_freq() is called.  If DPM_NVE
is disabled in PMFW, writing pp_dpm_nveclk1..3 while a slice is off succeeds
and caches soft_min_mhz/soft_max_mhz, then every later smu_set_nve_slices()
turn-on fails to apply them and logs a warning.

> +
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
Is it safe to ignore the return value of smu_nve_force_clk_levels() and
clear soft_min_mhz/soft_max_mhz here?

If widening an active slice fails in PMFW (for example with SMU_RESP_CMD_FA=
IL,
which smu_cmn does not log), smu_force_performance_level() still returns 0.
The slice stays clamped at the old manual limit until it power-cycles, and
clearing soft_max_mhz[i] prevents later mode changes from retrying.

[ ... ]

> @@ -4356,3 +4464,57 @@ int smu_reset_vcn(struct smu_context *smu, uint32_=
t inst_mask)

[ ... ]

> +	ret =3D smu->ppt_funcs->dpm_set_nve_slices(smu, send, on, mhz);
> +	if (ret) {
> +		dev_err(smu->adev->dev, "NVE slices %s 0x%x failed\n",
> +			on ? "on" : "off", send);
> +		/* Undo a partial split turn-off. */
> +		if (!on && (send & ~nve->on))
> +			smu_set_nve_slices(smu, send & ~nve->on, true);
> +		return ret;
> +	}

[Severity: Low]
Should this rollback be skipped when called from smu_hw_fini()?

During teardown, smu_hw_fini() calls smu_set_nve_slices() to turn off any
lingering slices right before disabling DPM and tearing down the SMU.  If a
split turn-off powers down ENC/DEC and then fails on BASE, this rollback
turns ENC/DEC back on and reapplies soft clock limits instead of leaving on=
ly
BASE powered.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c b/drivers/gpu=
/drm/amd/pm/swsmu/smu15/smu_v15_0.c
> index e7a74b7326397..8349145f1786c 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c
> @@ -1508,3 +1508,89 @@ int smu_v15_0_disable_thermal_alert(struct smu_con=
text *smu)
> =20
>  	return amdgpu_irq_put(smu->adev, &smu->irq_source, 0);
>  }
> +
> +/* @clk and @lvl are in PMFW clock order. */
> +void smu_v15_0_init_nve_slices(struct smu_context *smu,
> +			       const uint32_t * const clk[SMU_NVE_NUM_SLICES],
> +			       const uint8_t lvl[SMU_NVE_NUM_SLICES],
> +			       uint8_t max_lvl,
> +			       const uint8_t slot[SMU_NVE_NUM_SLICES])
> +{
> +	struct smu_nve_slices *nve =3D &smu->nve_slices;
> +	int i, j;
> +
> +	for (i =3D 0; i < SMU_NVE_NUM_SLICES; i++) {
> +		struct smu_dpm_table *table =3D &nve->table[i];
> +		uint8_t s =3D slot[i];
> +
> +		nve->slot[i] =3D s;
> +		nve->start_mhz[i] =3D 0;
> +		memset(table, 0, sizeof(*table));
> +		if (!lvl[s] || lvl[s] > max_lvl || lvl[s] > SMU_MAX_DPM_LEVELS)
> +			continue;
> +
> +		nve->start_mhz[i] =3D clk[s][lvl[s] - 1];
> +		table->clk_type =3D SMU_NVECLK1 + s;
> +		table->count =3D lvl[s];
> +		for (j =3D 0; j < lvl[s]; j++) {
> +			table->dpm_levels[j].value =3D clk[s][j];
> +			table->dpm_levels[j].enabled =3D true;
> +		}
> +	}
> +}

[Severity: Medium]
Can smu_resume() during GPU reset race with pp_dpm_nveclk1..3 sysfs accesses
on smu->nve_slices?

struct smu_nve_slices is documented as protected by adev->pm.mutex, which t=
he
sysfs handlers acquire, but amdgpu_pm_dev_state_check() only checks
amdgpu_in_reset() locklessly without taking adev->reset_domain->sem.  During
GPU reset, smu_suspend() and smu_resume() hold reset_domain->sem without
adev->pm.mutex:

CPU0 (pp_dpm_nveclk write)        CPU1 (GPU reset)
amdgpu_pm_get_access()
  amdgpu_pm_dev_state_check()
  /* passes before reset starts */
amdgpu_dpm_force_clock_level()
  mutex_lock(&adev->pm.mutex)
                                  amdgpu_device_lock_reset_domain()
                                  smu_suspend()
                                  smu_resume()
                                    smu->nve_slices.on =3D 0
                                    ... -> smu_v15_0_init_nve_slices()
                                      memset(table, 0, sizeof(*table))
                                      table->count =3D lvl[s]
  smu_nve_force_clk_levels()
    min_mhz =3D dpm_levels[...].value  <-- reads 0 MHz before fill
                                      dpm_levels[j].value =3D clk[s][j]

Because table->count is written before dpm_levels[j].value is populated, a
concurrent sysfs write can read 0 MHz (sending 0 MHz to PMFW or caching it =
in
soft_min_mhz/soft_max_mhz) or issue SetSoftMinNve/SetSoftMaxNve during rese=
t,
and a concurrent sysfs read can report 0 MHz levels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210192156.2354=
487-1-ruijing.dong@amd.com?part=3D1
