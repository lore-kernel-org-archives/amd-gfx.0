Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A44606A327
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 22:45:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HFH1qtQT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4767210EEF0;
	Wed, 16 Dec 2026 22:45:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9968E10EEF0
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 22:45:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1E6AA6151E;
 Wed, 16 Dec 2026 22:45:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B65221F00936;
 Wed, 16 Dec 2026 22:45:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797461101;
 bh=qldqegoqbIVSnn2qjNmlRtS/leflDfoT0um5+yEOTCQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=HFH1qtQTmVtXyxaZBZpbZVap20Lj2sd5MpmoJTz5CsdjaEKiYBfY1GHitZR+eU12Q
 gwIS6ZSGT9+CdM/89JQeFpPIKbrODC/MLDXdGU85An7b10Iexv5WRLiUSXqQm3kHiT
 qBZJnWY1cqCOeIAbbcXT6tdZ4R/JrJXdl6g7zOtQ38lHkEa+sABKohxuFBrrv/j0UJ
 +UvE83rXn5xOfcRUBcc3E//uJYQr5c3Vy/JxZKE/O2OGjwXYvkus8Iq3cv5P0DhH3r
 XPg9+R7qFjbHMLbexctremMrscQO0+xLzULMwKRzwz4z5HqGDxbPh7cIH+6ApExqmh
 ZfOYTnBpH7uug==
Message-ID: <sashiko-outbox-274132@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 2/9] drm/amd/pm: add NVE slice power control for SMU
 15.0.5
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216222949.615093-3-ruijing.dong@amd.com>
References: <20261216222949.615093-1-ruijing.dong@amd.com>
 <20261216222949.615093-3-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 22:45:01 +0000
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
- [Low] drm/amd/pm: feature_num stays 64 on SMU 15.0.5 despite bit 67
  NVE DPM
--

commit 29726398d19208567a20ceca695ed7beeed06eb2
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice power control for SMU 15.0.5

This commit adds NVE slice power and clock control for SMU 15.0.5,
including NVE DPM clock table parsing, slice power control, and reading
three dwords of the enabled feature mask to cover bit 67.

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c b/drive=
rs/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c
> index facb7ddf904cc..89be1158d69fb 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c

[ ... ]

> @@ -576,20 +608,29 @@ static int smu_v15_0_0_read_sensor(struct smu_conte=
xt *smu,
>  static int smu_v15_0_0_get_enabled_mask(struct smu_context *smu,
>  					struct smu_feature_bits *feature_mask)
>  {
> -	uint32_t out[2];
> +	uint32_t out[3] =3D {};
> +	unsigned int nbits =3D SMU_FEATURE_NUM_DEFAULT;
> +	size_t nout =3D 2;
>  	int ret;
> =20
>  	if (!feature_mask)
>  		return -EINVAL;
> =20
> +	/* On 15.0.5 NVE DPM is bit 67: read the first three dwords of the feat=
ure mask. */
> +	if (amdgpu_ip_version(smu->adev, MP1_HWIP, 0) =3D=3D IP_VERSION(15, 0, =
5)) {
> +		nout =3D 3;
> +		nbits =3D nout * 32;
> +	}
> +
>  	ret =3D smu_cmn_send_smc_msg_with_params(smu,
>  					       SMU_MSG_GetEnabledSmuFeatures,
> -					       NULL, 0, out,
> -					       ARRAY_SIZE(out));
> +					       NULL, 0, out, nout);
> =20
> -	if (!ret)
> -		smu_feature_bits_from_arr32(feature_mask, out,
> -					    SMU_FEATURE_NUM_DEFAULT);
> +	if (!ret) {
> +		/* from_arr32() sets only nbits. */
> +		smu_feature_bits_clearall(feature_mask);
> +		smu_feature_bits_from_arr32(feature_mask, out, nbits);
> +	}
> =20
>  	return ret;
>  }

[Severity: Low]
Should smu->smu_feature.feature_num also be updated for SMU 15.0.5?

smu_v15_0_0_set_ppt_funcs() does not call smu_feature_init(), so
smu_early_init() leaves feature_num at 64.  Because FEATURE_NVE_DPM_BIT
is bit 67, smu_cmn_get_pp_feature_mask() stops iterating at 64 and
silently omits DPM_NVE from the pp_features sysfs output.

smu_smc_hw_setup() also truncates bit 67 when populating
SMU_FEATURE_LIST_SUPPORTED, so smu_cmn_feature_is_supported() always
returns false for SMU_FEATURE_DPM_NVE_BIT.  smu_cmn_feature_is_enabled()
also checks smu_feature_bits_full() over only 64 bits instead of 96.

Calling smu_feature_init(smu, 96) for IP_VERSION(15, 0, 5) in
smu_v15_0_0_set_ppt_funcs() would keep feature_num aligned with the
96-bit mask read here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216222949.6150=
93-1-ruijing.dong@amd.com?part=3D2
