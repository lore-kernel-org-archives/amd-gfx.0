Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DAFD606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 20:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdDnsGbt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 293B910EB55;
	Sun, 13 Dec 2026 20:47:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1BE4210F279
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 20:47:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CAF0D43942;
 Sun, 13 Dec 2026 20:47:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9955D1F00936;
 Sun, 13 Dec 2026 20:47:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797194863;
 bh=5Nvsx9cPQY9a0cHWx3mtn3pfV3jrsPIsCIxHuNkFNok=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=GdDnsGbtUtnPkrD1ng/WOyT2eFXmtg8KEnUM7c8xYa6SAqrfZjjnziNe/egXSzSfq
 tr/Rb7xw+88FL0B5/MNA4rhAxuZZhPfuNMm+JAeET8tn/YkqwKCfvLzOQiK/wkZ9Yp
 nx9WnCJ8JNgCtwbIi6X3vgzP8D/sAEBBBRHIBd43JEmcgRMFvdNBYS9wq7s8q/PKxG
 eTn07hAHOck14Y/BBSNpD3GCjUlIBxBD2VYfIX+/NmboR0zAfrEJJFkXyDvAB62wMf
 3CRMQ38kWgiLFcQPpQeqDXBMQVTF9H4sIMW6U3F6CooWCoHwiSMZRM+nYPY1wRV08t
 Ied9WkUdlG1Qg==
Message-ID: <sashiko-outbox-267245@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/9] drm/amd/pm: add NVE slice power control
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261213202243.2872267-2-ruijing.dong@amd.com>
References: <20261213202243.2872267-1-ruijing.dong@amd.com>
 <20261213202243.2872267-2-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 20:47:43 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] drm/amd/pm: smu_nve_force_clk_levels() skips DPM_NVE check when
  slice is off
- [Low] drm/amd/pm: smu_nve_set_soft_freq() desyncs cached limits on
  partial failure
- [Low] drm/amd/pm: smu_reset_nve_clk_limits() ignores NVE clock reset
  errors
- [Low] drm/amd/pm: smu_hw_fini() rolls back partial NVE slice turn-off
--

commit e35301668862a3cc87fb890cbb2890cb956e75ec
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice power control

This commit adds amdgpu_dpm_set_nve_slices() to turn NVE clock slices on
and off, along with pp_dpm_nveclk1..3 sysfs attributes and SMU v15.0
helpers to configure their soft clock limits.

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
Can a partial failure in smu_nve_set_soft_freq() leave PMFW limits out of
sync with nve->soft_min_mhz and nve->soft_max_mhz?

If set_nve_soft_max(max_mhz) succeeds on an active slice with no prior
limit, but the final set_nve_soft_min(min_mhz) fails,
smu_nve_force_clk_levels() returns early without updating
nve->soft_max_mhz[slice].  PMFW stays clamped at max_mhz while
soft_max_mhz[slice] remains 0, so smu_reset_nve_clk_limits() skips
unclamping that slice when leaving manual DPM mode until it power-cycles.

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
Should smu_nve_force_clk_levels() check SMU_FEATURE_DPM_NVE_BIT even when
the slice is powered off?

SMU_FEATURE_DPM_NVE_BIT is only checked in smu_v15_0_set_nve_soft_min()
and smu_v15_0_set_nve_soft_max(), which return -EOPNOTSUPP when disabled.
If DPM_NVE is disabled in PMFW, writing pp_dpm_nveclk1..3 fails while the
slice is on, but succeeds and caches soft_min_mhz and soft_max_mhz while
the slice is off.

Each later slice turn-on in smu_set_nve_slices() then retries
smu_nve_set_soft_freq() and logs a warning without clearing those cached
limits.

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
Does smu_reset_nve_clk_limits() drop errors from
smu_nve_force_clk_levels() silently?

If widening an active slice back to its full DPM range fails when leaving
manual mode, SMU_RESP_CMD_FAIL logs nothing in smu_cmn and
soft_min_mhz/soft_max_mhz are still zeroed.  The active slice stays
clamped in PMFW until it power-cycles, and clearing soft_max_mhz[i]
prevents later mode transitions from retrying.

[ ... ]

> @@ -4356,3 +4464,57 @@ int smu_reset_vcn(struct smu_context *smu, uint32_=
t inst_mask)
> =20
>  	return 0;
>  }
> +
> +int smu_set_nve_slices(struct smu_context *smu, uint32_t mask, bool on)
> +{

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
Should this partial turn-off rollback be skipped when called from
smu_hw_fini()?

During teardown, smu_hw_fini() calls smu_set_nve_slices(smu,
smu->nve_slices.on, false) right before smu_smc_hw_cleanup() and
smu_reset_mp1_state().  If a split turn-off backend powers off ENC/DEC
and clears their bits in nve->on, then fails to turn off BASE, this
branch powers ENC/DEC back on and reapplies user soft clock limits
instead of leaving only the failed slice on.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213202243.2872=
267-1-ruijing.dong@amd.com?part=3D1
