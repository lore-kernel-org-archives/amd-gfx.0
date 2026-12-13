Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75958606A33F
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 20:37:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdUeco3R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 12A6B10EB20;
	Sun, 13 Dec 2026 20:36:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4139D10EB20
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 20:36:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F101441199;
 Sun, 13 Dec 2026 20:36:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C04A71F01563;
 Sun, 13 Dec 2026 20:36:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797194210;
 bh=QxnEdIrIt/278olBM7KLhHO3JbY0/VlMa14g91yhtrM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=mdUeco3RmCSDNAlBpYi2XiLJOopr8CBoY8rStWQwJevUgCVLrWHfBEvupEVdWsSv0
 HvPj9FbGi0RhT45rm54bj7CM0QlsTvCzV6jVm6aNY1+F8XFQZsIEXh3rJEKnJNHAIO
 NMH7Dlxr631J7pGulBKWum+U/bG2We+pCg0k5mPwEJX/Ok+JuHRrNh3QZ6fV9sCSmC
 GzegumhDZEvBp9ynpjs5vf021wwjyJGjb4mz36V1SxoTZ77o7H6CKj3rgjyT0oVSM8
 0WuwJ0g4+aOJytEgVOX2m2uA139Bm4mLLDT+K58gFkLHdiSV3mKYOq+ukJjbHmmTJn
 tuHUVwS9Cai0w==
Message-ID: <sashiko-outbox-267221@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/9] drm/amd/pm: add NVE slice power control for SMU
 15.0.5
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261213202243.2872267-3-ruijing.dong@amd.com>
References: <20261213202243.2872267-1-ruijing.dong@amd.com>
 <20261213202243.2872267-3-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 20:36:50 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amd/pm: leave feature_num at 64 on SMU 15.0.5 despite bit 67
  NVE DPM
--

commit 3cbd3cb0960747684adac5ebc0f1d7e4ac07cb0b
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice power control for SMU 15.0.5

This commit adds NVE slice power control, clock table initialization,
and feature mask handling for SMU 15.0.5.

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c b/drive=
rs/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c
> index c6ff61f419b27..d43cdfe4dd0fe 100644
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
Does leaving smu->smu_feature.feature_num at 64 drop FEATURE_NVE_DPM_BIT
(bit 67) from pp_features and SMU_FEATURE_LIST_SUPPORTED on SMU 15.0.5?

smu_v15_0_0_set_ppt_funcs() does not call smu_feature_init(), so
smu_early_init() defaults feature_num to SMU_FEATURE_NUM_DEFAULT (64).
As a result, smu_cmn_get_pp_feature_mask() stops iterating at 64 and
silently omits DPM_NVE from the pp_features sysfs output.

For the same reason, smu_smc_hw_setup() only copies 64 bits into
SMU_FEATURE_LIST_SUPPORTED (making smu_cmn_feature_is_supported() always
return false for SMU_FEATURE_DPM_NVE_BIT), and smu_cmn_feature_is_enabled()
tests smu_feature_bits_full() over only 64 bits.

Calling smu_feature_init(smu, 96) for IP_VERSION(15, 0, 5) in
smu_v15_0_0_set_ppt_funcs() would keep feature_num consistent with the
three-dword mask read here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213202243.2872=
267-1-ruijing.dong@amd.com?part=3D2
