Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C87606A32C
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 16:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjIyIDIv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D897111207C;
	Tue, 15 Dec 2026 16:53:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D8B7311207C
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 16:52:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A564A42223;
 Tue, 15 Dec 2026 16:52:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74DFD1F00936;
 Tue, 15 Dec 2026 16:52:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797353576;
 bh=mC2dbKL7YuxIMqPdcN7j01WsPvGsHTeD6P1JZ1+FfH4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ZjIyIDIv7s2Z8q2mNX7/9+QfaKZ2wN7ryYESVzNl4Bk80VwHgMel8YJbTXR7HH5KX
 9uHkrqZeDzfciPx3di1FypCGeJtdvpOtWzH+SbgwkgMXggUL4naODCe+UNbeIUDGe/
 tbhxeZAWygI0cGBy+iVU/NJOsiLHMShC/Egph5/W1G73geXGkCKYDBOAUiGMpEiuMV
 l3Q+0NswGVuHjGlpjf3FF880Riw6SXOiu1a2n1I/Juqy9NN2SubK+mADw15Zvrp/xU
 USBxHzuSLrzDDtygpzsLkysuZN0uWOvcljdmvPJCc1tej4VepD9+amv93K2QBsdwUd
 Mz3k5B6ATrDqg==
Message-ID: <sashiko-outbox-271114@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/9] drm/amd/pm: add NVE slice power control
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215163457.2543856-2-ruijing.dong@amd.com>
References: <20261215163457.2543856-1-ruijing.dong@amd.com>
 <20261215163457.2543856-2-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 16:52:56 +0000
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
- [Medium] drm/amd/pm: unlocked smu->nve_slices accesses in SMU
  lifecycle callbacks
- [Low] drm/amd/pm: smu_nve_set_soft_freq() desyncs cached limits on
  partial failure
- [Low] drm/amd/pm: smu_reset_nve_clk_limits() silently ignores clock
  reset errors
- [Low] drm/amd/pm: smu_suspend() and smu_resume() desync NVE slice
  power state
- [Low] drm/amd/pm: smu_hw_fini() rolls back partial NVE slice turn-off
- [Low] drm/amd/pm: smu_nve_force_clk_levels() skips DPM_NVE check when
  slice is off
--

commit 676c7830b8152b3a3285924ec6ed9e8f65257747
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice power control

This commit adds amdgpu_dpm_set_nve_slices() to turn NVE clock slices
(base, ENC, DEC) on and off, and exposes pp_dpm_nveclk1..3 sysfs files
to select their DPM clock levels.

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
Can smu_hw_fini() power NVE slices back on during teardown?

If a split turn-off backend powers off ENC/DEC, clears their bits in
smu->nve_slices.on, and then fails to turn off AMD_NVE_SLICE_BASE,
smu_set_nve_slices() runs its undo path and powers ENC/DEC back on (and
reapplies soft clock limits) right before smu_smc_hw_cleanup() and
smu_reset_mp1_state().  smu_hw_fini() also leaves smu->nve_slices.on
non-zero on failure.  Should teardown do a best-effort turn-off without
rolling back partial progress?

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
Can smu_suspend() and smu_resume() desync smu->nve_slices.on from the
hardware state?

Unlike smu_hw_fini(), smu_suspend() only warns when smu->nve_slices.on
is non-zero instead of powering the remaining slices off before
smu_smc_hw_cleanup().  If a non-S0ix suspend aborts after smu_suspend()
(for instance when a later IP block fails in
amdgpu_device_ip_suspend_phase2()), the unwind path runs smu_resume()
without the hardware losing power and clears smu->nve_slices.on to 0.
Later smu_set_nve_slices(..., false) calls then see nve->on =3D=3D 0 and
return early as a no-op, leaving those slices stuck powered on.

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
Can a partial failure in smu_nve_set_soft_freq() leave PMFW limits out
of sync with nve->soft_min_mhz[] and nve->soft_max_mhz[]?

On an active slice with no prior limit (soft_max_mhz[slice] =3D=3D 0), if
set_nve_soft_max(max_mhz) succeeds and the final
set_nve_soft_min(min_mhz) fails, smu_nve_force_clk_levels() returns
early without updating the cached limits.  PMFW remains clamped to
max_mhz while soft_max_mhz[slice] stays 0, so
smu_reset_nve_clk_limits() skips unclamping that slice when exiting
manual DPM mode until the slice power-cycles.

> +
> +static int smu_nve_force_clk_levels(struct smu_context *smu,
> +				    enum smu_clk_type clk_type, uint32_t mask)
> +{
> +	struct smu_nve_slices *nve =3D &smu->nve_slices;
> +	int slice =3D smu_nve_clk_to_slice(nve, clk_type);
> +	struct smu_dpm_table *dpm_table;
> +	uint32_t min_level =3D mask ? (ffs(mask) - 1) : 0;
> +	uint32_t max_level =3D mask ? (fls(mask) - 1) : 0;
> +	uint32_t min_mhz, max_mhz;
> +	int ret;
> +
> +	if (slice < 0)
> +		return -EINVAL;
> +	if (!smu->ppt_funcs || !smu->ppt_funcs->set_nve_soft_min ||
> +	    !smu->ppt_funcs->set_nve_soft_max)
> +		return -EOPNOTSUPP;
> +	dpm_table =3D &nve->table[slice];
> +	if (!dpm_table->count)
> +		return -EOPNOTSUPP;
> +	if (max_level >=3D dpm_table->count)
> +		return -EINVAL;
> +
> +	min_mhz =3D dpm_table->dpm_levels[min_level].value;
> +	max_mhz =3D dpm_table->dpm_levels[max_level].value;
> +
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
Should smu_nve_force_clk_levels() check whether
SMU_FEATURE_DPM_NVE_BIT is enabled even when the slice is powered off?

Right now SMU_FEATURE_DPM_NVE_BIT is only checked inside
smu_v15_0_set_nve_soft_min() and smu_v15_0_set_nve_soft_max().  When
DPM_NVE is disabled in PMFW, writing pp_dpm_nveclk1..3 while a slice is
off succeeds and caches soft_min_mhz/soft_max_mhz, while the same write
fails when the slice is on.  Every subsequent turn-on in
smu_set_nve_slices() then retries smu_nve_set_soft_freq(), hits
-EOPNOTSUPP, and repeatedly logs a warning without clearing the cached
limits.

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
Should smu_reset_nve_clk_limits() check the return value of
smu_nve_force_clk_levels() before clearing soft_min_mhz/soft_max_mhz?

__smu_msg_v1_print_error() prints nothing for SMU_RESP_CMD_FAIL and
smu_v15_0_set_nve_soft_{min,max}() only log at dev_dbg, so a failed
unclamp when exiting manual DPM mode is completely silent (unlike the
dev_warn() in smu_set_nve_slices()).  PMFW keeps the old manual clamp
until the slice power-cycles, and zeroing soft_max_mhz[i] prevents
later mode transitions from retrying.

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
Can SMU lifecycle callbacks race on smu->nve_slices with sysfs or
amdgpu_dpm_set_nve_slices() callers?

struct smu_nve_slices is documented as protected by adev->pm.mutex, but
smu_hw_fini(), smu_suspend(), smu_resume(), and smu_late_init() access
it without holding that mutex.  Because amdgpu_pm_dev_state_check()
checks amdgpu_in_reset() and adev->in_suspend unlocked, a sysfs thread
on pp_dpm_nveclk1..3 can race with GPU reset recovery:

CPU0 (GPU reset)                  CPU1 (sysfs write pp_dpm_nveclk1)
                                  amdgpu_pm_dev_state_check()  /* passes */
smu_resume()                      /* no adev->pm.mutex on CPU0 */
  smu->nve_slices.on =3D 0
  ...
  smu_v15_0_init_nve_slices()
    memset(table, 0, ...)
    table->count =3D lvl[s]
                                  amdgpu_dpm_force_clock_level()
                                    mutex_lock(&adev->pm.mutex)
                                    smu_nve_force_clk_levels()
                                      reads dpm_levels[].value =3D=3D 0  <-=
- race
    dpm_levels[j].value =3D clk[s][j]

A concurrent sysfs read can report 0 MHz levels, and a concurrent write
can cache or send 0 MHz to PMFW or interleave smu_nve_set_soft_freq()
with smu_late_init() -> smu_restore_dpm_user_profile().  Similarly,
smu_hw_fini() reads smu->nve_slices.on and calls smu_set_nve_slices()
without adev->pm.mutex, racing with asynchronous
amdgpu_dpm_set_nve_slices() callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215163457.2543=
856-1-ruijing.dong@amd.com?part=3D1
