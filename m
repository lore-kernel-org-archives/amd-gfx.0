Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E4DE606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 14:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QcyCK9BH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D7A6112B7E;
	Thu, 10 Dec 2026 14:44:39 +0000 (UTC)
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com
 [209.85.161.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A39E8112B7E
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 14:44:33 +0000 (UTC)
Received: by mail-oo1-f47.google.com with SMTP id
 006d021491bc7-6ddea4b8ec9so40244eaf.0
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 06:44:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796913873; cv=none;
 d=google.com; s=arc-20260327;
 b=IqLeOhPvd71a87h20VTj1ZU9qDIrywPuW6OZzmHPQj+vGCZtyFnCzBZcJUBjQ6vfkE
 95IonS8kRnJSdObw9Z2Hb7+XTbnK0+uikbzV6jdVa/eZtd+1JjXbOhmA2oqa691yT+Zh
 o8wj+m6Y+ZpCjyCqk+o54LqRcsj8OAGaaw+oXMsR1uPPBTg+J5NGVdcJo1PKgTcuNaPB
 3onvRb4hy2WLP6L3GqpramWITpOaYsdy8FFlBhNzX5misLMx+2m501qvlYEoItrGA84o
 dsug37f3LEb1/6XOwNV5ilBBCTOY9eY+lp9dz4SgSvltN6X31bIs7P0+TUreQFTV8iKX
 tT4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=o6+A8KOhf7DW5F/bX0OmxAkXd/zmph/CVwENIsSqTHY=;
 fh=1a1ELqvRXYJA8XRXq7cZkp5LHRtnL5583g3bTtXEY+I=;
 b=JtL2/KknR888i77BRJ0+zm5u4p/RRVCPHL6y3FEJGbt0b32SgKMY5jzDEdk2xdSj7z
 jeCdLVzRv7gsZ1XiRPnQa2sR9TEN07cW5IiVlkp5ruNYXbRd/Bor4tn6qfTwURyUV2yj
 /+1o2lzFlJZz3wvqr7zPg8B+taxGdCBizV9zTHxDJu+TTiy6OtON5YYVVSzjtEj4ZwLF
 nG5F/7bZ4x6FMJwSKx+jh2b4MrwNnP5GJR5vxW3OlSznGQNDUOK116S6vac+FAMVaLLp
 LAZYeSxzlQCq/+8PhC19KzOF9Zy32n0zDQ9IokJxDsfP6bNCnTg3DHvlejA5brDyKqTV
 M11Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796913873; x=1797518673; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=o6+A8KOhf7DW5F/bX0OmxAkXd/zmph/CVwENIsSqTHY=;
 b=QcyCK9BHev9GvR8FQGj2XkiwpEGCzgBxCxskDPPrRg849jjZ/OyB2vZGdzV5c6qzhx
 zWN75Q8qDXNs9Wc/HsmVi34FeFFjx9r8X0Ndeqbc4jSiqae2ob+qiBaLQxxvJiHwfKPO
 Zxl5QhMmUvWRTWxXOkSSuY7j+Mo+3B11efuHnJdxR7Jc6fTB07Crl5Ga/NKVbhoPbi7N
 3y7I7kmBQxZ7xiBI4dB+RUR6y7jwpKZB5Je90ni7qED0D0kddwULlLGA1U5TrJJ4fCvs
 lxAMGus3mmYpjeVTx6UlpxLkv5GT0o14t5QKokDWtysCfjHojpnaI2J67a043g/uVCtK
 SKTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796913873; x=1797518673;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=o6+A8KOhf7DW5F/bX0OmxAkXd/zmph/CVwENIsSqTHY=;
 b=qY4G1jKAcLmMjN+d0RaIImyBRHPiohu6En4YXJTZHamTfXH89WfVEf9YbnVi62FKE1
 rBzOEKPTL2IFvChNI+5dW4b7j0OTpK2lIpBhuu91L4We3ZKdQFxhPeUxjEANuGw+1iDR
 jC5Zk8hFntCImveyiDXiw2t/CY1COiyKb5T9hTVPDcZrZ/BpJWPaMFgs18U8p+Dbxl0b
 LmyuTIcVfEKVgGu0Sva9QBoMrF6Y1s4XZstDE9CqwZy8lA5OJCSlYrkVSrkJ3BQWdFMG
 yN+rIyuFON1dQAccWPVBfZhpYpyOJq/Vp6TcmkD7IZ5zfach8JgDy8AnhydQcGX4U3Fp
 0DNA==
X-Gm-Message-State: APuU4Z8TAM1ok+cp+P2usZQCsTy1+beg9DPfiR6C9JREev2AEaVyzik4
 F0Ex0BxXMkvGMfvkTGzGC6MIGSJ8LOuMvetU9+5QiEWSbisuO0zpI15pRyPiRv2EEx0mG9rYC7+
 JZInYFFAxL1y2Hn6T+0ZBzJg3IFo9Z+w=
X-Gm-Gg: AZFdTZcpCh2VqlkqG1gar5UsawWGK8gPtAiPhVnGR57UmwuF9XqjZHsLhtmxgcs+hmi
 CAwlHbNCIOoEGzX+aiqViv5TOGEflm7oW95wj0ltSZck7GD8SqrUt6YNMMgvjxd0nOWOK3tt3UC
 XpdB0GiHcfiWRIl5xKZ+OyQwmSFKmQ9qoE9D/gerWVAyDhHHzxAN380dfitTNintPx7cFWmoNw8
 TE1yo8IB9iSOkIWO+gKp3awD6/S0GkkhjJ2k/hvN/UYm2GBQKezGY8KVpCZEHaNaIU65np8olx+
 iIF4clfEWYnOrPCQ4p35IhRgL/ZBWPtDeEdAoVH8tDDmUiwZQAZULCQA+qBfYDsNP7QGYY/blZr
 +2cvZm/X55hrJSNiD6xmNZ/pKpm1aL1MnxO2A4sVmNSd3WrvAyDUxB5IIduL997Zkb9vujXoGpw
 8tNV//CURrryz1FKwFir8DUlSsFeVtSk5Pi95SIqtQzt/FVmMgum/9rp0D4TY=
X-Received: by 2002:a05:6820:c0c3:20b0:6d4:d6ba:c744 with SMTP id
 006d021491bc7-71c30a1e05bmr4160830eaf.0.1796913872679; Thu, 10 Dec 2026
 06:44:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210124559.3554698-1-kenneth.feng@amd.com>
In-Reply-To: <20261210124559.3554698-1-kenneth.feng@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 10 Dec 2026 09:44:21 -0500
X-Gm-Features: Aa3M54o0bojfu9kjSL_WSuEWN744RP6039cgRq_-jMMWeDpZF-dgdHYKe_REyIw
Message-ID: <CADnq5_OY+ey=hJLuBsnrhVCgCKiXZVB7Wtd796qvkv1DDH58YA@mail.gmail.com>
Subject: Re: [PATCH] drm/amd/pm: send EnableAudioStutterWA on smu
 13.0.0/13.0.7/14.0.2/14.0.3
To: Kenneth Feng <kenneth.feng@amd.com>
Cc: amd-gfx@lists.freedesktop.org, Kevin.Wang@amd.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 7:46=E2=80=AFAM Kenneth Feng <kenneth.feng@amd.com>=
 wrote:
>
> audio fifo underrun workaround
>
> Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/5949
> Signed-off-by: Kenneth Feng <kenneth.feng@amd.com>

Acked-by: Alex Deucher <alexander.deucher@amd.com>

> ---
>  drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h  |  3 ++-
>  .../drm/amd/pm/swsmu/smu13/smu_v13_0_0_ppt.c  | 23 +++++++++++++++++++
>  .../drm/amd/pm/swsmu/smu13/smu_v13_0_7_ppt.c  | 23 +++++++++++++++++++
>  .../drm/amd/pm/swsmu/smu14/smu_v14_0_2_ppt.c  | 23 +++++++++++++++++++
>  4 files changed, 71 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h b/drivers/gpu/d=
rm/amd/pm/swsmu/inc/smu_types.h
> index 31b4ef025351..74156cdfd41d 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h
> +++ b/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h
> @@ -307,7 +307,8 @@
>         __SMU_DUMMY_MAP(SetSoftMinGl2clk), \
>         __SMU_DUMMY_MAP(GetSystemMetricsVersion), \
>         __SMU_DUMMY_MAP(SetNpmLimit), \
> -       __SMU_DUMMY_MAP(PrepareNodeForUnload),
> +       __SMU_DUMMY_MAP(PrepareNodeForUnload), \
> +       __SMU_DUMMY_MAP(EnableAudioStutterWA),
>
>  #undef __SMU_DUMMY_MAP
>  #define __SMU_DUMMY_MAP(type)  SMU_MSG_##type
> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_0_ppt.c b/drive=
rs/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_0_ppt.c
> index 1a02ba70d300..21bd1aee02fc 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_0_ppt.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_0_ppt.c
> @@ -171,6 +171,7 @@ static struct cmn2asic_msg_mapping smu_v13_0_0_messag=
e_map[SMU_MSG_MAX_COUNT] =3D
>         MSG_MAP(AllowGpo,                       PPSMC_MSG_SetGpoAllow,   =
        0),
>         MSG_MAP(AllowIHHostInterrupt,           PPSMC_MSG_AllowIHHostInte=
rrupt,       0),
>         MSG_MAP(ReenableAcDcInterrupt,          PPSMC_MSG_ReenableAcDcInt=
errupt,       0),
> +       MSG_MAP(EnableAudioStutterWA,           PPSMC_MSG_EnableAudioStut=
terWA,        0),
>         MSG_MAP(DALNotPresent,          PPSMC_MSG_DALNotPresent,       0)=
,
>         MSG_MAP(EnableUCLKShadow,               PPSMC_MSG_EnableUCLKShado=
w,            0),
>  };
> @@ -2985,6 +2986,27 @@ static int smu_v13_0_0_set_df_cstate(struct smu_co=
ntext *smu,
>                                                NULL);
>  }
>
> +static int smu_v13_0_0_post_init(struct smu_context *smu)
> +{
> +       struct amdgpu_device *adev =3D smu->adev;
> +       int ret;
> +
> +       if (amdgpu_sriov_vf(adev))
> +               return 0;
> +
> +       /*
> +        * Audio stutter may be observed when PMFW puts the memory clock
> +        * into its low power states. Ask PMFW to apply the workaround
> +        * once, right after the SMU is brought up.
> +        */
> +       ret =3D smu_cmn_send_smc_msg_with_param(smu, SMU_MSG_EnableAudioS=
tutterWA,
> +                                             1, NULL);
> +       if (ret)
> +               dev_err(adev->dev, "Failed to enable audio stutter workar=
ound!\n");
> +
> +       return ret;
> +}
> +
>  static void smu_v13_0_0_set_mode1_reset_param(struct smu_context *smu,
>                                                 uint32_t supported_versio=
n,
>                                                 uint32_t *param)
> @@ -3380,6 +3402,7 @@ static const struct pptable_funcs smu_v13_0_0_ppt_f=
uncs =3D {
>         .enable_gfx_features =3D smu_v13_0_0_enable_gfx_features,
>         .set_mp1_state =3D smu_v13_0_0_set_mp1_state,
>         .set_df_cstate =3D smu_v13_0_0_set_df_cstate,
> +       .post_init =3D smu_v13_0_0_post_init,
>         .send_hbm_bad_pages_num =3D smu_v13_0_0_smu_send_bad_mem_page_num=
,
>         .send_hbm_bad_channel_flag =3D smu_v13_0_0_send_bad_mem_channel_f=
lag,
>         .gpo_control =3D smu_v13_0_gpo_control,
> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_7_ppt.c b/drive=
rs/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_7_ppt.c
> index fcc7646fb55f..e19ff0d8ed7a 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_7_ppt.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_7_ppt.c
> @@ -151,6 +151,7 @@ static struct cmn2asic_msg_mapping smu_v13_0_7_messag=
e_map[SMU_MSG_MAX_COUNT] =3D
>         MSG_MAP(OverridePcieParameters,         PPSMC_MSG_OverridePciePar=
ameters,      0),
>         MSG_MAP(ReenableAcDcInterrupt,          PPSMC_MSG_ReenableAcDcInt=
errupt,       0),
>         MSG_MAP(AllowIHHostInterrupt,           PPSMC_MSG_AllowIHHostInte=
rrupt,       0),
> +       MSG_MAP(EnableAudioStutterWA,           PPSMC_MSG_EnableAudioStut=
terWA,        0),
>         MSG_MAP(DramLogSetDramAddrHigh,         PPSMC_MSG_DramLogSetDramA=
ddrHigh,      0),
>         MSG_MAP(DramLogSetDramAddrLow,          PPSMC_MSG_DramLogSetDramA=
ddrLow,       0),
>         MSG_MAP(DramLogSetDramSize,             PPSMC_MSG_DramLogSetDramS=
ize,          0),
> @@ -2793,6 +2794,27 @@ static int smu_v13_0_7_set_df_cstate(struct smu_co=
ntext *smu,
>                                                NULL);
>  }
>
> +static int smu_v13_0_7_post_init(struct smu_context *smu)
> +{
> +       struct amdgpu_device *adev =3D smu->adev;
> +       int ret;
> +
> +       if (amdgpu_sriov_vf(adev))
> +               return 0;
> +
> +       /*
> +        * Audio stutter may be observed when PMFW puts the memory clock
> +        * into its low power states. Ask PMFW to apply the workaround
> +        * once, right after the SMU is brought up.
> +        */
> +       ret =3D smu_cmn_send_smc_msg_with_param(smu, SMU_MSG_EnableAudioS=
tutterWA,
> +                                             1, NULL);
> +       if (ret)
> +               dev_err(adev->dev, "Failed to enable audio stutter workar=
ound!\n");
> +
> +       return ret;
> +}
> +
>  static bool smu_v13_0_7_wbrf_support_check(struct smu_context *smu)
>  {
>         return smu->smc_fw_version > 0x00524600;
> @@ -3040,6 +3062,7 @@ static const struct pptable_funcs smu_v13_0_7_ppt_f=
uncs =3D {
>         .mode1_reset =3D smu_v13_0_7_mode1_reset,
>         .set_mp1_state =3D smu_v13_0_7_set_mp1_state,
>         .set_df_cstate =3D smu_v13_0_7_set_df_cstate,
> +       .post_init =3D smu_v13_0_7_post_init,
>         .gpo_control =3D smu_v13_0_gpo_control,
>         .is_asic_wbrf_supported =3D smu_v13_0_7_wbrf_support_check,
>         .enable_uclk_shadow =3D smu_v13_0_enable_uclk_shadow,
> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu14/smu_v14_0_2_ppt.c b/drive=
rs/gpu/drm/amd/pm/swsmu/smu14/smu_v14_0_2_ppt.c
> index 6459d5b7ed9b..8dac4bd28bd9 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/smu14/smu_v14_0_2_ppt.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu14/smu_v14_0_2_ppt.c
> @@ -150,6 +150,7 @@ static struct cmn2asic_msg_mapping smu_v14_0_2_messag=
e_map[SMU_MSG_MAX_COUNT] =3D
>                             PPSMC_MSG_SetBadMemoryPagesRetiredFlagsPerCha=
nnel,   0),
>         MSG_MAP(AllowIHHostInterrupt,           PPSMC_MSG_AllowIHHostInte=
rrupt,       0),
>         MSG_MAP(ReenableAcDcInterrupt,          PPSMC_MSG_ReenableAcDcInt=
errupt,       0),
> +       MSG_MAP(EnableAudioStutterWA,           PPSMC_MSG_EnableAudioStut=
terWA,        0),
>  };
>
>  static struct cmn2asic_mapping smu_v14_0_2_clk_map[SMU_CLK_COUNT] =3D {
> @@ -2221,6 +2222,27 @@ static int smu_v14_0_2_enable_gfx_features(struct =
smu_context *smu)
>                 return -EOPNOTSUPP;
>  }
>
> +static int smu_v14_0_2_post_init(struct smu_context *smu)
> +{
> +       struct amdgpu_device *adev =3D smu->adev;
> +       int ret;
> +
> +       if (amdgpu_sriov_vf(adev))
> +               return 0;
> +
> +       /*
> +        * Audio stutter may be observed when PMFW puts the memory clock
> +        * into its low power states. Ask PMFW to apply the workaround
> +        * once, right after the SMU is brought up.
> +        */
> +       ret =3D smu_cmn_send_smc_msg_with_param(smu, SMU_MSG_EnableAudioS=
tutterWA,
> +                                             1, NULL);
> +       if (ret)
> +               dev_err(adev->dev, "Failed to enable audio stutter workar=
ound!\n");
> +
> +       return ret;
> +}
> +
>  static void smu_v14_0_2_init_msg_ctl(struct smu_context *smu)
>  {
>         struct amdgpu_device *adev =3D smu->adev;
> @@ -3098,6 +3120,7 @@ static const struct pptable_funcs smu_v14_0_2_ppt_f=
uncs =3D {
>         .enable_gfx_features =3D smu_v14_0_2_enable_gfx_features,
>         .set_mp1_state =3D smu_v14_0_2_set_mp1_state,
>         .set_df_cstate =3D smu_v14_0_2_set_df_cstate,
> +       .post_init =3D smu_v14_0_2_post_init,
>  #if 0
>         .gpo_control =3D smu_v14_0_gpo_control,
>  #endif
> --
> 2.43.0
>
