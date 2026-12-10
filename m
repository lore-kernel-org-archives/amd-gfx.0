Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D4A1606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 19:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ff8jYKg/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F25F10E063;
	Thu, 10 Dec 2026 19:41:58 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5940310E063
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 19:41:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6B170605CB;
 Thu, 10 Dec 2026 19:41:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07AFF1F0092B;
 Thu, 10 Dec 2026 19:41:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796931710;
 bh=9wirIB9pPMUpEYkiBWyw6S0U9UDD+t9YEwItQZCvfVU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ff8jYKg/Xjef/gUPy1xIhDvfgVXRzKoRMkQ2SnqMBC7HSPFSzJ52A8S0NN4DdK6DK
 ya39bRaw0EOqEo/R6TCX+7XNdUuBFrjD7wT4PYmexQsjGv49omKPyNkwPkp08M1RH/
 0YpotoPM4DfwgNVmocFDvdK5Qm54Rvw19V3t9SJg5rfX8zsPFkBnn0FhPQBxWosBTu
 rZWnkN/5flICYmxduartPSFcIXLHwpUU31WPPwMVQYZN2BhwK2TBlDEcfhLjU/AjTi
 HCnlovauXAySbZppf3AShvb6eyMJqSf0ZUCixE+PAFIfl+xfaNY4YhR/SinwCC9IsE
 +FPuhUMgyhUcw==
Message-ID: <sashiko-outbox-261944@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/9] drm/amd/pm: add NVE slice power control for SMU
 15.0.5
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261210192156.2354487-3-ruijing.dong@amd.com>
References: <20261210192156.2354487-1-ruijing.dong@amd.com>
 <20261210192156.2354487-3-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 19:41:48 +0000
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
- [Medium] drm/amd/pm: uninitialized upper bits in
  smu_v15_0_0_get_enabled_mask()
- [Low] drm/amd/pm: missing smu_feature_init() for 96-bit SMU 15.0.5
  feature mask
--

commit e00fe3204b5960540b5c0c9e2832e1affa5d0f04
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice power control for SMU 15.0.5

This commit adds NVE slice power control and clock level reporting for
SMU 15.0.5, including reading three dwords of the feature mask for NVE
DPM (bit 67) and turning off the ENC and DEC slices before the base
slice.

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c b/drive=
rs/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c
> index c6ff61f419b27..7d9bcb8d0bed7 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c

[ ... ]

> @@ -576,20 +608,26 @@ static int smu_v15_0_0_read_sensor(struct smu_conte=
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

[Severity: Low]
Does smu->smu_feature.feature_num stay at SMU_FEATURE_NUM_DEFAULT (64) on
SMU 15.0.5?

smu_v15_0_0_set_ppt_funcs() never calls smu_feature_init(), so
smu_early_init() leaves feature_num at 64.  smu_smc_hw_setup() then copies
only 64 bits into SMU_FEATURE_LIST_SUPPORTED, dropping bit 67 and making
smu_cmn_feature_is_supported() always return false for DPM_NVE.

This also makes smu_cmn_feature_is_enabled() check smu_feature_bits_full()
over only 64 bits and smu_cmn_get_pp_feature_mask() stop at bit 63.
Calling smu_feature_init(smu, 96) for IP_VERSION(15, 0, 5) in
smu_v15_0_0_set_ppt_funcs() would keep feature_num consistent.

>  	ret =3D smu_cmn_send_smc_msg_with_params(smu,
>  					       SMU_MSG_GetEnabledSmuFeatures,
> -					       NULL, 0, out,
> -					       ARRAY_SIZE(out));
> +					       NULL, 0, out, nout);
> =20
>  	if (!ret)
> -		smu_feature_bits_from_arr32(feature_mask, out,
> -					    SMU_FEATURE_NUM_DEFAULT);
> +		smu_feature_bits_from_arr32(feature_mask, out, nbits);

[Severity: Medium]
Can this leave the upper bits of feature_mask uninitialized?

smu_feature_bits_from_arr32() wraps bitmap_from_arr32(), which only writes
BITS_TO_LONGS(nbits) words of the 128-bit struct smu_feature_bits.  Callers
like smu_v15_0_0_is_dpm_running() and smu_cmn_feature_is_enabled() pass an
uninitialized stack buffer.

On 32-bit builds the 96-bit path leaves bits 96..127 uninitialized, and on
SMU 15.0.0/15.0.9 bits 64..127 remain uninitialized.
smu_v15_0_0_is_dpm_running() tests all 128 bits, and querying the newly
mapped SMU_FEATURE_DPM_NVE_BIT on 15.0.0/15.0.9 reads uninitialized bit 67.

Calling smu_feature_bits_clearall(feature_mask) before
smu_feature_bits_from_arr32() would ensure all 128 bits are initialized.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210192156.2354=
487-1-ruijing.dong@amd.com?part=3D2
