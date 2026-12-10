Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42F41606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 04:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnV0yU1K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD25B10E4BE;
	Thu, 10 Dec 2026 04:47:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 46BCE10E4BE
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 04:47:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0188644783;
 Thu, 10 Dec 2026 04:47:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5DF81F00A07;
 Thu, 10 Dec 2026 04:47:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796878070;
 bh=KT3hzHopNxYXhyVrMxXV+ptNFBYVxJnDFINqYBW2OJU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=gnV0yU1KHYB0pC5qivJYbO0HwUjCfymlSolSx+aksyqZU4d7fjpKhomVWzryVmqYV
 uFk+f3qtun3ZbU+CId3VcjlL8Lrt+O2Mtx5MFjImkV7sBYsdD7YrzVQ9mTPwxXbv7z
 Asznfjfpgt/sAAlUQdn9LYlSHBgONkF1zeZQbf/4oc2iIt6Xm+hmIICuh1gn/0Wxxk
 Kt9/8kobSD10xGY03AUK29BIe+JlFYc8FEA0MCQkcD2L4Sts/CkB6H/B/QyQdPAYzg
 b6dtpHKgFrX4iLNzjAkY/lLamb0PjtSPHsNkT/k1VuUk0Dhw1PS90ci4OF2uGq/Ac5
 q8vo4PdLPArng==
Message-ID: <sashiko-outbox-260196@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/9] drm/amd/pm: add NVE slice power control for SMU
 15.0.5
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261210042743.1253273-3-ruijing.dong@amd.com>
References: <20261210042743.1253273-1-ruijing.dong@amd.com>
 <20261210042743.1253273-3-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 04:47:50 +0000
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
- [Low] drm/amd/pm: missing smu_feature_init() for >64-bit SMU 15.0.5
  feature mask
--

commit 4f6cb1c1fd6d605842fd8d2457d3117e7b38049f
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice power control for SMU 15.0.5

This commit adds NVE slice power control and clock level reporting for
SMU 15.0.5, including reading three dwords of the SMU feature mask for
the NVE DPM bit (bit 67) and turning off the ENC and DEC slices before
the base slice.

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
> +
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
> =20
>  	return ret;
>  }

[Severity: Low]
Should smu_v15_0_0_set_ppt_funcs() also call smu_feature_init(smu, 96)
for SMU 15.0.5?

Without it, smu_early_init() leaves smu->smu_feature.feature_num at
SMU_FEATURE_NUM_DEFAULT (64).  smu_smc_hw_setup() then drops bit 67 when
populating SMU_FEATURE_LIST_SUPPORTED, and smu_feature_list_is_set()
rejects bit >=3D feature_num so SMU_FEATURE_DPM_NVE_BIT is never supported.

The 64-bit feature_num also makes smu_cmn_feature_is_enabled() check
bitmap fullness over bits 0..63 only, and causes
smu_cmn_get_pp_feature_mask() to stop at bit 63 and omit DPM_NVE from
pp_features.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210042743.1253=
273-1-ruijing.dong@amd.com?part=3D2
