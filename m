Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3700C606A33C
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 16:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UtjvA5Kc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C862610EC0B;
	Mon, 14 Dec 2026 16:45:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E81F10EC0B
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 16:45:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B1946601F6;
 Mon, 14 Dec 2026 16:45:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55E8E1F01564;
 Mon, 14 Dec 2026 16:45:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797266724;
 bh=yN8L5DYBy14zvijhDM30O06n0Ohymgk4WJD1VfzSsWQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=UtjvA5Kc8teiFyb9wEieE30aK9IRPZoqBTTkE3tTccmRkP90lYzhdRaa1zc2N+0h+
 77RpCOCAcHwwAo+Aa2wVKfCBALUJUpm0JZIR8sg5WeJ8JTKij/l3IcwDT+9EX7Dh9d
 v6Krdlv9LiWMpcH0Vzg7ghXP7CbQsoQ1pS7KEfMLxZPM0dt781UwnwmaRKfXDjVuPs
 a3ibp+XE3LGFPosPVgoc75q95apkL8i6Tpo8dfLYS0eBf7WUjSgQHsc1GBTNgbwLm3
 PIyDWScuybkb7qSb2xw+Nlo3Bn6YlUt8xCnSYkfjRuf+0RT28AtrOHjfU/choBU5C5
 pTiSteU70aijA==
Message-ID: <sashiko-outbox-269040@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/9] drm/amd/pm: add NVE slice power control for SMU
 15.0.5
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214162845.961970-3-ruijing.dong@amd.com>
References: <20261214162845.961970-1-ruijing.dong@amd.com>
 <20261214162845.961970-3-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 16:45:24 +0000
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
- [Low] drm/amd/pm: leave feature_num at 64 on SMU 15.0.5 despite bit 67
  NVE DPM
--

commit c1da44eae23d2cfc2dc9de1e145ff2dfb2e84b79
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice power control for SMU 15.0.5

This commit adds SMU 15.0.5 NVE slice power control messages, clock table
parsing, two-step slice turn-off, and 96-bit feature mask reading for NVE D=
PM.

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
Should smu_v15_0_0_set_ppt_funcs() also call smu_feature_init(smu, 96) for
IP_VERSION(15, 0, 5)?

Without it, smu_early_init() leaves smu->smu_feature.feature_num at
SMU_FEATURE_NUM_DEFAULT (64), while FEATURE_NVE_DPM_BIT is bit 67.  As a
result, smu_cmn_get_pp_feature_mask() stops iterating at feature_num and
silently omits DPM_NVE from the pp_features sysfs output.

smu_smc_hw_setup() also copies only feature_num bits into
SMU_FEATURE_LIST_SUPPORTED, so smu_cmn_feature_is_supported(smu,
SMU_FEATURE_DPM_NVE_BIT) always returns false.

In addition, the smu_feature_bits_full() shortcut in
smu_cmn_feature_is_enabled() only checks bits 0..63 and returns 1 when all
lower 64 bits are set even if bit 67 is clear.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214162845.9619=
70-1-ruijing.dong@amd.com?part=3D2
