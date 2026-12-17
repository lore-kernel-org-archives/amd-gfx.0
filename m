Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B37F1606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 04:12:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jXXk5J96
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5224D10E432;
	Thu, 17 Dec 2026 04:12:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ABB8C10E547
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 04:12:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8E0D860220;
 Thu, 17 Dec 2026 04:12:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 326211F00936;
 Thu, 17 Dec 2026 04:12:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797480725;
 bh=1vwERWBJn1UysQe2vQ80wAxfUkBzwT4XhdD1XYR9rgA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=jXXk5J96bMf12iMh/qLbB31tQo4zYXEUNVWp/kk2ZywzrnHSjnqNi1qjsLaazjrKm
 xoHQ7zsnUISxk5hbXsopEzywcuJVEAJggvmLjpACCw+bJlZ7e9irbi0Tgp0GHMacjQ
 CrIxcBXkmBNiVyK5vBa6fWqYnRbh2wcG+9FDrutz8jdwUsptKFtKDpFaK47O0Fgb94
 kPFzXeYO6JYrS4BWvmPi0OHVf3EP/iQ7fjKS47oxJHQT3soiNB+SuuA8GAYxwNZupX
 X5AwcSagIL6Zk7DvHifd6ULsSb9iMo06Hzmi09HkAp7fb2omIifX52qBgNauAF+h69
 Z2UrFwox28JrA==
Message-ID: <sashiko-outbox-274455@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 02/10] drm/amd/pm: add NVE slice power control
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217035138.1031171-3-ruijing.dong@amd.com>
References: <20261217035138.1031171-1-ruijing.dong@amd.com>
 <20261217035138.1031171-3-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 04:12:04 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amd/pm: smu_nve_force_clk_levels() accepts zero mask and
  desyncs state
--

commit a8ef007c40a4607a16abcd781ce7bec57d7ff93b
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice power control

This commit adds NVE clock slice power control via
amdgpu_dpm_set_nve_slices() and exposes pp_dpm_nveclk1..3 sysfs attributes
for selecting NVE slice clock levels.

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c b/drivers/gpu/drm/=
amd/pm/swsmu/amdgpu_smu.c
> index e679b95a3bf37..7a3c6cc5315c9 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c

[ ... ]

> @@ -2660,6 +2694,108 @@ static enum amd_dpm_forced_level smu_get_performa=
nce_level(void *handle)
>  	return smu_dpm_ctx->dpm_level;
>  }
> =20

[ ... ]

> +static int smu_nve_force_clk_levels(struct smu_context *smu,
> +				    enum smu_clk_type clk_type, uint32_t mask)
> +{
> +	struct smu_nve_slices *nve =3D &smu->nve_slices;
> +	struct smu_dpm_table *dpm_table;
> +	uint32_t min_level =3D mask ? (ffs(mask) - 1) : 0;
> +	uint32_t max_level =3D mask ? (fls(mask) - 1) : 0;
> +	uint32_t min_mhz, max_mhz;
> +	int slice, ret;

[Severity: Low]
Should smu_nve_force_clk_levels() reject a zero mask with -EINVAL instead of
mapping it to level 0?

A space-prefixed write to pp_dpm_nveclk1..3 (such as " 1\n") passes
amdgpu_read_mask() with *mask =3D=3D 0, because sysfs_streq() does not strip
spaces and strsep() breaks immediately on the empty leading token.

Accepting mask =3D=3D 0 stores a level-0 clamp in nve->soft_min_mhz and
nve->soft_max_mhz while smu_force_smuclk_levels() records
user_dpm_profile.clk_mask[clk_type] =3D 0.

That desynchronizes the two: smu_restore_dpm_user_profile() skips restoring
the clock on resume, while later smu_set_nve_slices_internal() turn-on calls
keep re-applying the level-0 clamp.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217035138.1031=
171-1-ruijing.dong@amd.com?part=3D2
