Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510ED606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 04:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4Usk5rN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E182F10FD08;
	Thu, 10 Dec 2026 04:49:55 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B840310FE60
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 04:49:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8941A40363;
 Thu, 10 Dec 2026 04:49:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 597A11F0092B;
 Thu, 10 Dec 2026 04:49:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796878189;
 bh=UwsiAFJVgRcgZXDlqU365LIfy2UMvSNXNTQ0YaQpI4Q=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Z4Usk5rNp2j5buGyKj+jRk9HSBGdogGSQIBf6hWD9pXboyGuHiAPZlbNjKuYKi2x3
 YP7GDtmiJG7YIGwW1JNZpahu82lXxwrw+5inHQBHVBK2NWnNMbJjc4cykKrm1PNkrY
 jJJZrFZFX4JByDj5Lq2iMOOaWtjr8p2xBa9Zc12yZIacKd5FQCDSgPfCd6L3nGyWYh
 bYStMrfwh724ngdAYjJ+LeYYcbyR5hxayHmc4QW+NlnN1rYQHX+W8JvM3uCc2Ps+4P
 hFR1ZwdLZqWFiVZ4zNJX4dT8XEICGzdT5iRuuwqx2ClUW3Ql7rDnNL7jZdp2+J3pRR
 3X16ZCLJWWcrg==
Message-ID: <sashiko-outbox-260205@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/9] drm/amd/pm: add NVE slice power control
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261210042743.1253273-2-ruijing.dong@amd.com>
References: <20261210042743.1253273-1-ruijing.dong@amd.com>
 <20261210042743.1253273-2-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 04:49:49 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/amd/pm: smu_reset_nve_clk_limits() ignores NVE clock reset
  errors
- [Low] drm/amd/pm: smu_nve_force_clk_levels() skips DPM_NVE check when
  slice is off
--

commit 0d8d4267121c3ba3db25c74dec593d7db3ba4ca4
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice power control

This commit adds amdgpu_dpm_set_nve_slices() to power NVE clock slices
(base, ENC, DEC) on and off, and exposes pp_dpm_nveclk1..3 sysfs
interfaces to configure NVE DPM clock levels with SMU v15.0 backend
helpers.

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c b/drivers/gpu/drm/=
amd/pm/swsmu/amdgpu_smu.c
> index e679b95a3bf37..7cb2497ce3a1f 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c

[ ... ]

> @@ -2660,6 +2676,78 @@ static enum amd_dpm_forced_level smu_get_performan=
ce_level(void *handle)
>  	return smu_dpm_ctx->dpm_level;
>  }

[ ... ]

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
Should smu_nve_force_clk_levels() check whether SMU_FEATURE_DPM_NVE_BIT is
enabled before caching soft_min_mhz and soft_max_mhz when the slice is off?

The feature check only runs inside smu_v15_0_set_nve_soft_min() and
smu_v15_0_set_nve_soft_max().  When DPM_NVE is disabled in PMFW, writing
pp_dpm_nveclk1..3 fails with -EINVAL while the slice is on, but succeeds
and caches the limits while the slice is idle.

Every later slice power-on in smu_set_nve_slices() then replays those
cached limits and logs a dev_warn() without clearing them.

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
Can smu_reset_nve_clk_limits() silently leave an active NVE slice clamped
if smu_nve_force_clk_levels() fails?

When leaving manual mode via smu_force_performance_level(), if PMFW rejects
the soft-limit update (for example with SMU_RESP_CMD_FAIL, which smu_cmn
does not log), the error is discarded and soft_min_mhz and soft_max_mhz are
still cleared to zero.

The hardware stays clamped at the old manual max until the slice cycles
power, and later transitions skip retrying because soft_max_mhz is zero.
Logging a warning or keeping the cached limits on failure would avoid
dropping the error silently.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210042743.1253=
273-1-ruijing.dong@amd.com?part=3D1
