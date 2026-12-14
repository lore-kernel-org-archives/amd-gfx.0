Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB56F606A329
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 16:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCWhxUYU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6635210EC15;
	Mon, 14 Dec 2026 16:54:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B42CA10F80F
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 16:54:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7B2C5419B7;
 Mon, 14 Dec 2026 16:54:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A5DF1F01567;
 Mon, 14 Dec 2026 16:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797267242;
 bh=djsWOE2Moo+h6igwxeldbe7rpij1p4d+7DRxizUVi5g=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=DCWhxUYULmfJk5OcrZ+gLmkxMgarVShqWVrlsMdvaHMjC+ybLnZl6QDNl3Cer5+4r
 CK8VgaiosA9q3SfbEbZJzxCfgENmqRM5OsOXRsY/ozNUJVNksC7G73uI/LOD7vVmlw
 NwfAKzFjDqf51xmS2790YalRUFfGdglfcdI72JAy6JajulnWltWZaNgwyxmM3ERWOD
 jzZCZo0mU8gnNsPMUmV7a3kaLEiTr+ypATi6aZ8QBrIOh8Eng6aMMkmv4yKVzc3ZDb
 z11P8olv/fnSTWu414qjiz0Kv11zrY+HwJ2autzIr3wbu+TZIAuH1IP3hymR/VjVhE
 DyjY028UutB9w==
Message-ID: <sashiko-outbox-269064@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/9] drm/amd/pm: add NVE slice power control
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214162845.961970-2-ruijing.dong@amd.com>
References: <20261214162845.961970-1-ruijing.dong@amd.com>
 <20261214162845.961970-2-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 16:54:01 +0000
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
- [Medium] drm/amd/pm: unlocked smu->nve_slices access in smu_resume()
  races with sysfs
- [Low] drm/amd/pm: smu_hw_fini() rolls back partial NVE slice turn-off
- [Low] drm/amd/pm: smu_nve_set_soft_freq() desyncs cached limits on
  partial failure
- [Low] drm/amd/pm: smu_nve_force_clk_levels() skips DPM_NVE check when
  slice is off
- [Low] drm/amd/pm: smu_reset_nve_clk_limits() silently ignores clock
  reset errors
--

commit 8033dcf735861bed43b12f6af48bcd9979b98718
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice power control

This commit adds amdgpu_dpm_set_nve_slices() and smu_set_nve_slices() to
power NVE clock slices on and off, exposes pp_dpm_nveclk1..3 sysfs
controls for manual clock level selection, and adds SMU v15.0 helpers for
NVE slice initialization, power control, and soft clock limits.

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
Should smu_hw_fini() avoid the split turn-off rollback in
smu_set_nve_slices()?

If a split turn-off backend turns off some slices and then fails on the
remaining slice, smu_set_nve_slices() unconditionally powers the
already-disabled slices back on and reprograms their soft clock limits
right before smu_hw_fini() disables DPM and resets MP1.  During teardown
it would be better to leave whatever slices succeeded powered off.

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
>  	if (ret) {
>  		dev_err(adev->dev, "SMC engine is not correctly up!\n");

[Severity: Medium]
Can smu_suspend() and smu_resume() race with sysfs accesses to
smu->nve_slices during GPU reset?

struct smu_nve_slices is documented as protected by adev->pm.mutex, but
smu_suspend() and smu_resume() run without it during GPU reset recovery.
Sysfs paths only do an unlocked amdgpu_in_reset() check in
amdgpu_pm_dev_state_check() before acquiring adev->pm.mutex.

Because smu_v15_0_init_nve_slices() zeroes each table in place and sets
table->count before filling dpm_levels[], a racing sysfs thread can see
transient 0 MHz entries:

CPU0 (GPU reset)                  CPU1 (sysfs write)
                                  amdgpu_set_pp_dpm_clock()
                                    amdgpu_pm_dev_state_check()
                                    mutex_lock(&adev->pm.mutex)
                                    smu_force_smuclk_levels()
                                      checks adev->pm.dpm_enabled
amdgpu_device_gpu_recover()
  smu_suspend()
    adev->pm.dpm_enabled =3D false
  smu_resume()
    smu->nve_slices.on =3D 0
    ...
    smu_v15_0_init_nve_slices()
      memset(table, 0, ...)
      table->count =3D lvl[s]
                                      smu_nve_force_clk_levels()
                                        reads dpm_levels[].value
                                        <-- data race (0 MHz)
      dpm_levels[j].value =3D ...

A racing read on pp_dpm_nveclk1..3 can report 0 MHz entries, and a
concurrent write can cache or send 0 MHz to PMFW.  Serializing the
nve_slices updates under adev->pm.mutex would avoid the race.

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
sync with nve->soft_min_mhz[] and nve->soft_max_mhz[]?

When an active slice has no prior limit (soft_max_mhz[slice] =3D=3D 0) and a
write requests min_mhz > lowest, a failure on the final
set_nve_soft_min(min_mhz) call leaves PMFW clamped to max_mhz while
smu_nve_force_clk_levels() returns early without updating soft_max_mhz[].

When exiting manual mode, smu_reset_nve_clk_limits() then skips that slice
because soft_max_mhz[slice] is still 0, leaving hardware clamped until the
slice power-cycles.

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
Should smu_nve_force_clk_levels() check whether SMU_FEATURE_DPM_NVE_BIT is
enabled even when the slice is powered off?

Right now that check only runs inside smu_v15_0_set_nve_soft_min() and
smu_v15_0_set_nve_soft_max(), which are skipped when !(nve->on & BIT(slice)=
).
With DPM_NVE disabled in PMFW, writes to pp_dpm_nveclk1..3 fail when the
slice is on, but succeed and cache limits when the slice is off.

Every subsequent slice turn-on in smu_set_nve_slices() then retries
smu_nve_set_soft_freq(), hits -EOPNOTSUPP, and repeatedly logs a warning
without clearing the cached limits.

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
Should smu_reset_nve_clk_limits() log a warning when
smu_nve_force_clk_levels() fails, matching smu_set_nve_slices()?

__smu_msg_v1_print_error() prints nothing for SMU_RESP_CMD_FAIL and the
smu_v15_0 soft-limit helpers only log at dev_dbg, so discarding the error
here leaves a failed unclamp completely silent while the active slice
stays clamped in hardware until it power-cycles.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214162845.9619=
70-1-ruijing.dong@amd.com?part=3D1
