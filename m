Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E48D4606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 19:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NyfCNlcY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 874FF11220E;
	Tue, 15 Dec 2026 19:14:22 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 197E311220E
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 19:14:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 18DCD61897;
 Tue, 15 Dec 2026 19:14:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1CE01F00936;
 Tue, 15 Dec 2026 19:14:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797362054;
 bh=Dntc/dK4n4GHmzULZdyTKGhuSucahoRpKp59I+VtnXw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=NyfCNlcYBeLDflxNUTDKah0Fumfv5MK67R3mDzDFUu++ZxAxBsFyD/kZn9RIzoTQc
 AVyMcfErlagU8prx3h2OUrrk+wmbvwIX471IvTqCs3e//OyjI3NTgNt1pVm17HTQ+p
 bcRhawxa7FUJ7LsQbDUrRlBoBHgUQTxsoGoTQOkCGWH4tle07CT7dl+t2EhvXRnNlB
 QPMKccT6QZ/UAvjSG/1l/dErGVCOZvsQRSjloE9SDi1zmuADtjVsGoZPaKRSqCKRex
 1Z8bgS4vQKlv1fctW7EhXvv1Jd20FNEupvyJoUjK/PTh3+18AKo6vTV//hHnsA6VEQ
 p/lbZU+F1s0vA==
Message-ID: <sashiko-outbox-271318@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/9] drm/amd/pm: add NVE slice power control
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215184936.2742365-2-ruijing.dong@amd.com>
References: <20261215184936.2742365-1-ruijing.dong@amd.com>
 <20261215184936.2742365-2-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:14:14 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Low] drm/amd/pm: smu_reset_nve_clk_limits() silently drops clock
  reset errors
- [Low] drm/amd/pm: smu_nve_force_clk_levels() skips DPM_NVE check when
  slice is off
- [Low] drm/amd/pm: smu_hw_fini() rolls back partial NVE slice turn-off
- [Low] drm/amd/pm: smu_suspend() and smu_resume() desync NVE slice
  power state
- [Low] drm/amd/pm: smu_nve_set_soft_freq() desyncs cached limits on
  partial failure
--

commit e698bf4bb8285b347d4c83b3b3f98d1d4a2934b9
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice power control

This commit adds amdgpu_dpm_set_nve_slices() and smu_set_nve_slices() to
power NVE slices on and off, along with pp_dpm_nveclk1..3 sysfs attributes
and SMU v15.0 helpers to configure their DPM clock levels.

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
> =20
>  	ret =3D smu_smc_hw_cleanup(smu);

[Severity: Low]
Can smu_hw_fini() end up turning NVE slices back on during teardown?

If a split turn-off in dpm_set_nve_slices() powers off some slices, clears
their bits in nve_slices.on, and then fails on the remaining slice,
smu_set_nve_slices() runs its undo path and powers the already-disabled
slices back on (and reapplies cached clock limits) right before
smu_smc_hw_cleanup() and smu_reset_mp1_state().  The error is also ignored,
leaving smu->nve_slices.on stale if turn-off fails or if dpm_enabled is
already false.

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
>  	if (ret) {
>  		dev_err(adev->dev, "SMC engine is not correctly up!\n");

[Severity: Low]
Could smu_suspend() and smu_resume() desynchronize smu->nve_slices.on from
hardware on a failed suspend?

smu_suspend() warns about active slices without turning them off.  If a
non-S0ix suspend later aborts in amdgpu_device_ip_suspend_phase2(), the
unwind path calls smu_resume() without powering down the ASIC, and
smu_resume() clears smu->nve_slices.on to 0 while the slices are still on.
Later smu_set_nve_slices(..., false) calls then see no active bits and retu=
rn
as no-ops, leaving those slices stuck on.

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

On an active slice with soft_max_mhz[slice] =3D=3D 0, if set_nve_soft_min(l=
owest)
and set_nve_soft_max(max_mhz) succeed but the final set_nve_soft_min(min_mh=
z)
fails, smu_nve_force_clk_levels() returns early without updating the cached
limits.  PMFW remains clamped to max_mhz while soft_max_mhz[slice] stays 0,
so smu_reset_nve_clk_limits() will skip unclamping that slice when leaving
manual mode.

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
Should smu_nve_force_clk_levels() reject writes when SMU_FEATURE_DPM_NVE_BIT
is disabled even if the slice is powered off?

Right now SMU_FEATURE_DPM_NVE_BIT is only checked inside
smu_v15_0_set_nve_soft_min() and smu_v15_0_set_nve_soft_max(), which are
skipped when the slice is off.  Writing pp_dpm_nveclk1..3 while a slice is
off therefore succeeds and caches soft_min_mhz/soft_max_mhz, causing every
subsequent turn-on in smu_set_nve_slices() to fail with -EOPNOTSUPP and log
a warning without clearing those limits.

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
Does smu_reset_nve_clk_limits() silently drop failures when unclamping NVE
clocks on exit from manual mode?

If smu_nve_force_clk_levels() fails (for example with SMU_RESP_CMD_FAIL,
which __smu_msg_v1_print_error() does not log), no warning is emitted unlike
in smu_set_nve_slices().  Unconditionally clearing soft_min_mhz[i] and
soft_max_mhz[i] also leaves hardware clamped to the old manual limits until
the slice power-cycles and prevents later mode changes from retrying.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215184936.2742=
365-1-ruijing.dong@amd.com?part=3D1
