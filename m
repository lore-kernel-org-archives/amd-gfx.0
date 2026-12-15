Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F9F606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RMq2noZ3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C1761122FF;
	Tue, 15 Dec 2026 21:40:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C33FB1122EE
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:40:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2AC384001D;
 Tue, 15 Dec 2026 21:40:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEA361F01564;
 Tue, 15 Dec 2026 21:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797370821;
 bh=TXYVjRL8MpT4ifagUL+HRDDiwWzw2UG5zQk8mkyjdXo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=RMq2noZ3dRjyfBStMl7hnA8fTW98uiMy9pcCE2jIedDvD7im+Ti0K1t02qC9s1m9N
 A+SRuu67so3gdr4ryXPJ4yxK9WBwFSzDog0ZIqOgHozE/BDKauWcNXaTwef/RMOJ/H
 vjqoFWlo2caRLT1LBNlZf7oYB+9MPPZInsFKZO1lqkko41/cGBXW27VktthdwmVdH7
 9d43hsz1MJNzBtxqaNbjPEfxSXvrOg1tfh1Krloz2HrFVvBoGn4VfTJ+WrFviMN204
 0HqWPLkkfju14YUmZ6iXVHn1J6IZpK0nQZXYvXwlBeZfMcG+fk11BJBsxmZumD/DgX
 8VjUl0GpXKFLQ==
Message-ID: <sashiko-outbox-271483@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/9] drm/amd/pm: add NVE slice power control
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215212055.2966004-2-ruijing.dong@amd.com>
References: <20261215212055.2966004-1-ruijing.dong@amd.com>
 <20261215212055.2966004-2-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 21:40:20 +0000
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
- [Medium] drm/amd/pm: unlocked smu->nve_slices accesses race with sysfs
  during reset
- [Low] drm/amd/pm: smu_nve_force_clk_levels() skips DPM_NVE check when
  slice is off
- [Low] drm/amd/pm: smu_nve_set_soft_freq() desyncs cached limits on
  partial failure
- [Low] drm/amd/pm: smu_reset_nve_clk_limits() silently ignores unclamp
  errors
- [Low] drm/amd/pm: smu_hw_fini() runs NVE power-on rollback during
  teardown
- [Low] drm/amd/pm: smu_suspend() and smu_resume() desync NVE slice
  power state
--

commit cd27bd72d469e91522319587914e4a8001881b82
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice power control

This commit adds amdgpu_dpm_set_nve_slices() to power NVE clock slices on
and off, along with pp_dpm_nveclk1..3 sysfs attributes and SMU v15.0
helpers for NVE soft frequency limits.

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
Can this smu_set_nve_slices() call turn already-disabled slices back on
during teardown?

If a split turn-off backend powers off part of the mask, clears those bits
in nve_slices.on, and then fails on the remaining slice,
smu_set_nve_slices() runs its undo path and powers the disabled slices back
on (and reapplies cached soft clock limits) right before
smu_smc_hw_cleanup() and smu_reset_mp1_state().  Skipping the rollback
during hw_fini would keep already-disabled slices powered off.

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
> =20
>  	ret =3D smu_smc_hw_cleanup(smu);
> @@ -2342,6 +2355,9 @@ static int smu_resume(struct amdgpu_ip_block *ip_bl=
ock)
> =20
>  	dev_info(adev->dev, "SMU is resuming...\n");
> =20
> +	if (!adev->in_s0ix)
> +		smu->nve_slices.on =3D 0;
> +
>  	ret =3D smu_start_smc_engine(smu);

[Severity: Low]
Can smu_suspend() and smu_resume() desynchronize nve_slices.on from
hardware state on a failed non-S0ix suspend?

Unlike smu_hw_fini(), smu_suspend() only warns when slices are still on
without turning them off.  If a later IP block fails in
amdgpu_device_ip_suspend_phase2(), the unwind path calls smu_resume()
without powering down the ASIC, clearing smu->nve_slices.on to 0 while the
slices remain powered on in hardware.  If unwind then fails before NVE
resumes, later smu_set_nve_slices(..., false) calls compute send =3D=3D 0 a=
nd
return as a no-op, stranding those slices on.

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
active slice with no prior limit, but the final set_nve_soft_min(min_mhz)
fails, smu_nve_force_clk_levels() returns early without updating
nve->soft_max_mhz[slice].  PMFW stays clamped at max_mhz while
soft_max_mhz[slice] remains 0, so smu_reset_nve_clk_limits() skips
unclamping that slice when leaving manual DPM mode.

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
Should this check SMU_FEATURE_DPM_NVE_BIT even when the slice is powered
off?

Because smu_v15_0_set_nve_soft_min() and smu_v15_0_set_nve_soft_max() are
the only places checking SMU_FEATURE_DPM_NVE_BIT, writing pp_dpm_nveclk1..3
when DPM_NVE is disabled fails if the slice is on, but succeeds and caches
soft_min_mhz/soft_max_mhz if the slice is off.  Every subsequent turn-on in
smu_set_nve_slices() then retries smu_nve_set_soft_freq() and repeatedly
logs a dev_warn() without clearing the cached limits.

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
Does smu_reset_nve_clk_limits() silently drop failures when unclamping
active slices?

smu_nve_force_clk_levels() errors are ignored here and soft_max_mhz[i] is
still cleared to 0.  Since __smu_msg_v1_print_error() suppresses output for
SMU_RESP_CMD_FAIL and the soft min/max helpers only log at dev_dbg(), a
failed unclamp leaves PMFW clamped to the old manual limits with no warning
in dmesg and prevents later performance-level changes from retrying.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h b/drivers/gpu/=
drm/amd/pm/swsmu/inc/amdgpu_smu.h
> index 4e6dc9d412562..ec2c57da32ecc 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h
> +++ b/drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h
> @@ -489,6 +489,41 @@ struct smu_power_gate {
>  	atomic_t umsch_mm_gated;
>  };
> =20
> +#define SMU_NVE_NUM_SLICES	3
> +
> +/* Protected by adev->pm.mutex. */
> +struct smu_nve_slices {
> +	uint32_t on;
> +	uint8_t slot[SMU_NVE_NUM_SLICES];	/* logical slice -> PMFW clock index =
*/
> +	uint32_t start_mhz[SMU_NVE_NUM_SLICES];
> +	struct smu_dpm_table table[SMU_NVE_NUM_SLICES];
> +	uint32_t soft_min_mhz[SMU_NVE_NUM_SLICES];	/* 0 =3D no limit */
> +	uint32_t soft_max_mhz[SMU_NVE_NUM_SLICES];	/* 0 =3D no limit */
> +};

[Severity: Medium]
Can SMU lifecycle callbacks race with sysfs accesses on smu->nve_slices
during GPU reset?

While runtime callers hold adev->pm.mutex, smu_hw_init(), smu_hw_fini(),
smu_suspend(), smu_resume(), and smu_late_init() ->
smu_restore_dpm_user_profile() access smu->nve_slices without it.  Sysfs
handlers for pp_dpm_nveclk1..3 check amdgpu_in_reset() locklessly in
amdgpu_pm_dev_state_check(), so a concurrent GPU reset can run
smu_resume() -> smu_v15_0_init_nve_slices() while a sysfs call holds
adev->pm.mutex:

CPU0                              CPU1
amdgpu_set_pp_dpm_nveclk1()
  amdgpu_pm_dev_state_check()
  mutex_lock(&adev->pm.mutex)
                                  amdgpu_device_gpu_recover()
                                    smu_resume()
                                      smu_v15_0_init_nve_slices()
                                        memset(table, 0, sizeof(*table))
                                        table->count =3D lvl[s]
  smu_nve_force_clk_levels()
    min_mhz =3D dpm_levels[min].value  <-- reads 0 MHz from torn table
                                        dpm_levels[j].value =3D clk[s][j]

Concurrent sysfs reads can observe 0 MHz levels, and writes can cache or
send 0 MHz soft frequency limits to PMFW while SMU is resuming.  Taking
adev->pm.mutex around the smu->nve_slices accesses in the SMU lifecycle
paths would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215212055.2966=
004-1-ruijing.dong@amd.com?part=3D1
