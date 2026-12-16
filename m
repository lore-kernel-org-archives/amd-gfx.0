Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3D8606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 19:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nXCAMZ+R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 25F5B10E67D;
	Wed, 16 Dec 2026 19:02:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7454F10E67D
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 19:02:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2BCE741AFC;
 Wed, 16 Dec 2026 19:02:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0C5F1F00936;
 Wed, 16 Dec 2026 19:02:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797447737;
 bh=KhGKIxF/JMyXFQp83RkP64ItJw0ZQWC4eu2qceuvnqU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=nXCAMZ+RtUyzh/UD45C9riaW/baxH04KozCQIXZNNj3BnjG6EsQ2bXQ5XMwrN5dCZ
 cvaZ5D+8eVz6ZRO0LxUDzs/Cj5phntrV5MHG3wTpxiHvMEV6c/K3AE3sCiP8N7cbPT
 VT26lC9dD/fvSkocZPX8O+UMA6Z6oWui+JcRBhdZa6XAW9NC2vOCOawiL8dyNtQvzE
 I4hJl9VfUj+0UFAAvh2P/S59GIj+jORm7PuLx7AhJ22tpdMKY5Q0LJvNqjlTp3rcTA
 RYE3+RpjqogfeVF7njdbwYD97aPlFZiRS6TTl5YarldplC7MDiPyrYPSZg29ONAyk7
 eXEyFYMyF+lJQ==
Message-ID: <sashiko-outbox-273682@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 1/9] drm/amd/pm: add NVE slice power control
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216184643.262366-2-ruijing.dong@amd.com>
References: <20261216184643.262366-1-ruijing.dong@amd.com>
 <20261216184643.262366-2-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 19:02:16 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amd/pm: 0 MHz soft clock sent in smu_nve_set_soft_freq()
--

commit 39ddc5f58926be41696e01a3656417369cf7ff3f
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice power control

This commit adds amdgpu_dpm_set_nve_slices() to turn NVE clock slices on
and off, along with pp_dpm_nveclk1..3 sysfs attributes and SMU v15.0
helpers to configure per-slice soft frequency limits.

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c b/drivers/gpu/drm/=
amd/pm/swsmu/amdgpu_smu.c
> index e679b95a3bf37..ad012daf9403a 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c

[ ... ]

> @@ -2660,6 +2696,107 @@ static enum amd_dpm_forced_level smu_get_performa=
nce_level(void *handle)
>  	return smu_dpm_ctx->dpm_level;
>  }
> =20
> +/* PMFW rejects a max below the current min. */
> +static int smu_nve_set_soft_freq(struct smu_context *smu, int slice,
> +				 uint32_t min_mhz, uint32_t max_mhz)
> +{
> +	const struct pptable_funcs *funcs =3D smu->ppt_funcs;
> +	uint32_t lowest;
> +	int ret;
> +
> +	lockdep_assert_held(&smu->nve_slices.lock);
> +
> +	lowest =3D smu->nve_slices.table[slice].dpm_levels[0].value;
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
> +
> +/* Send the cached limits of @slice, or its full range when it has none.=
 */
> +static int smu_nve_apply_soft_freq(struct smu_context *smu, int slice)
> +{
> +	struct smu_nve_slices *nve =3D &smu->nve_slices;
> +	struct smu_dpm_table *table =3D &nve->table[slice];
> +
> +	if (nve->soft_max_mhz[slice])
> +		return smu_nve_set_soft_freq(smu, slice, nve->soft_min_mhz[slice],
> +					     nve->soft_max_mhz[slice]);
> +	if (!table->count)
> +		return 0;
> +
> +	return smu_nve_set_soft_freq(smu, slice, table->dpm_levels[0].value,
> +				     table->dpm_levels[table->count - 1].value);
> +}

[Severity: Medium]
Can smu_nve_set_soft_freq() still send a 0 MHz limit to PMFW here?

smu_nve_force_clk_levels() rejects a 0 MHz min_mhz or max_mhz, but
smu_nve_set_soft_freq() unconditionally passes dpm_levels[0].value to
set_nve_soft_min(). If dpm_levels[0].value is 0 while higher levels are
non-zero, forcing a valid level or unclamping still sends 0 MHz.

smu_nve_apply_soft_freq() also checks nve->soft_max_mhz[slice] before
!table->count. On resume or GPU reset, smu_v15_0_init_nve_slices()
zeroes nve->table[i] without clearing soft_min_mhz[i] or soft_max_mhz[i]
when NVE DPM is off or lvl[s] is invalid.

Turning a slice back on via smu_set_nve_slices_internal() then calls
smu_nve_apply_soft_freq() on the zeroed table, sending 0 MHz to PMFW or
emitting a spurious user clock limit dropped warning.

Checking !table->count first, avoiding 0 MHz table entries for lowest
and the unclamp bounds, and clearing stale soft limits in
smu_v15_0_init_nve_slices() would handle both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216184643.2623=
66-1-ruijing.dong@amd.com?part=3D1
