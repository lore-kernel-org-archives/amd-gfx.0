Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD31606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 21:22:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ce5dxQYe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D246B10E140;
	Wed,  9 Dec 2026 21:21:55 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9715D10E140
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 21:21:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 50BD943C59;
 Wed,  9 Dec 2026 21:21:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EA821F0092B;
 Wed,  9 Dec 2026 21:21:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796851309;
 bh=j8HEX4SQePgNXxP9T34f+OdgLjFd7dWUfEZJG7amcFI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Ce5dxQYe/EYsQ3I6/zZmq+DgV2LtbN+2p8j7qPeP6O5lEGaVPc70yUXX00XaLlpXV
 s6/5wzo2rAKbup0mRKgXdA8rbl1WIEvRuRF110oQ4a1PQndeCT/nV85HuLd7rq7QFI
 57Eiz/VMG+Jb14LjwDpwGBfRyXSggr25nP+OdcYePsFaJJ7QCb8H8Bf9IKYjQh/Xa2
 vx35ETpEsDrT/7tIKpzE+utYLjvP2oQLwO2qY5X1RwWX4JTBF6N2qZtgy1q3eO2qWg
 6H5YNFxM9qU2BA8rm13HPQ3ELdlpR34NdQXK2KxHVeI3vWRMkRJulzTP66aOCQs8oM
 AxcEIVoQLftOA==
Message-ID: <sashiko-outbox-259708@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/9] drm/amd/pm: add NVE slice power control for SMU 15.0.5
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209210007.564033-3-ruijing.dong@amd.com>
References: <20261209210007.564033-1-ruijing.dong@amd.com>
 <20261209210007.564033-3-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 21:21:48 +0000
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

commit c69940002b596d507bb439abc75d22fb8ac58d6b
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice power control for SMU 15.0.5

This commit adds SMU 15.0.5 NVE slice power control messages, maps NVE
clock levels from the DPM clocks table, extends feature mask reads to
three dwords for bit 67, and wires up two-step slice power-off.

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
Does smu->smu_feature.feature_num also need to be set to 96 for SMU
15.0.5?

smu_v15_0_0_set_ppt_funcs() leaves feature_num unset, so smu_early_init()
defaults it to 64.  smu_smc_hw_setup() then truncates
SMU_FEATURE_LIST_SUPPORTED to 64 bits, and smu_feature_list_is_set()
rejects bit 67 so smu_cmn_feature_is_supported() always returns false.

smu_cmn_feature_is_enabled() also checks smu_feature_bits_full() over only
64 bits, so all-ones in bits 0..63 would report SMU_FEATURE_DPM_NVE_BIT as
enabled even when bit 67 is clear.  Calling smu_feature_init(smu, 96) for
IP_VERSION(15, 0, 5) in smu_v15_0_0_set_ppt_funcs() would fix both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209210007.5640=
33-1-ruijing.dong@amd.com?part=3D2
