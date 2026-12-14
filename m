Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63CCB606A327
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 14:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHPwdl0Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 003C210F667;
	Mon, 14 Dec 2026 14:05:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8433C10E344
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 14:05:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DA49A61826;
 Mon, 14 Dec 2026 14:05:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F23E1F00936;
 Mon, 14 Dec 2026 14:05:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797257148;
 bh=Vwo2D9OpXvYDofsvbXdUaqUSqF43xG4qRt4TyZD3T+c=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=VHPwdl0Q3mAXqCtwgn8qwAn+Y6FWhn5tH5LocnWhXVEOMt5FekzRrLelD1DfrQvz5
 ujZ9ehkOl11E3IdZzN/InSn2SyASSaE202kFHEKl+/kcScXULJMO73bOlbHsHvNGeX
 R+pMnldWgYsuwSOUPZN0NGy5WrFbouimugNxSwLcLBLsXOKFkHHhHRuVnJTObhHLYS
 BHslBYN0PMNb9oq9eeN1yzJVoT0Hk52exlk35m53CTg0qQ2HFyzO5cKzZ8TmLVIYKa
 c67I9+HLp3/g7PLG7XA8j5qfH0yzZweETFQ+Tg0BXWLrG0qyc+QdFgSdyIGEn47zD7
 /RJ7hra1lb1EQ==
Message-ID: <sashiko-outbox-268665@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu/gfx11: increase RLC_PG_DELAY_3 on GC 11.5
To: "Gregory Pappas" <gregorypappas@thundermail.com>,
 amd-gfx@lists.freedesktop.org
In-Reply-To: <20261213235351.76627-1-gregorypappas@thundermail.com>
References: <20261213235351.76627-1-gregorypappas@thundermail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 14:05:48 +0000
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
- [Medium] drm/amdgpu: 0xffffffff regRLC_PG_DELAY_3 in
  gfx_v11_cntl_power_gating()
--

commit eed0b5975426ed468e25d7f1a28909b500590e19
Author: Gregory Pappas <gregorypappas@thundermail.com>

drm/amdgpu/gfx11: increase RLC_PG_DELAY_3 on GC 11.5

This commit changes gfx_v11_cntl_power_gating() to write 0xffffffff
instead of 0x1388 to regRLC_PG_DELAY_3 for GC 11.5.x APUs while keeping
the existing value for GC 11.0.x and GC 11.7.x.

> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v11_0.c
> index 8a63c68e445ae..3379ed9ccb810 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> @@ -56,6 +56,7 @@
> =20
>  #define RLCG_UCODE_LOADING_START_ADDRESS	0x00002000L
>  #define RLC_PG_DELAY_3_DEFAULT_GC_11_0_1	0x1388
> +#define RLC_PG_DELAY_3_DEFAULT_GC_11_5_0	0xffffffff
> =20
>  #define regCGTT_WD_CLK_CTRL		0x5086
>  #define regCGTT_WD_CLK_CTRL_BASE_IDX	1
> @@ -5708,15 +5709,17 @@ static void gfx_v11_cntl_power_gating(struct amdg=
pu_device *adev, bool enable)
>  		switch (amdgpu_ip_version(adev, GC_HWIP, 0)) {
>  		case IP_VERSION(11, 0, 1):
>  		case IP_VERSION(11, 0, 4):
> +		case IP_VERSION(11, 7, 0):
> +		case IP_VERSION(11, 7, 1):
> +			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_0=
_1);
> +			break;
>  		case IP_VERSION(11, 5, 0):
>  		case IP_VERSION(11, 5, 1):
>  		case IP_VERSION(11, 5, 2):
>  		case IP_VERSION(11, 5, 3):
> -	        case IP_VERSION(11, 5, 4):
> +		case IP_VERSION(11, 5, 4):
>  		case IP_VERSION(11, 5, 6):
> -		case IP_VERSION(11, 7, 0):
> -		case IP_VERSION(11, 7, 1):
> -			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_0=
_1);
> +			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_5=
_0);
>  			break;
>  		default:
>  			break;

[Severity: Medium]
Is writing raw 0xffffffff to regRLC_PG_DELAY_3 valid for GC 11.5 RLC
firmware, or does it either set reserved bits or effectively disable CGPG?

In gc_11_5_0_sh_mask.h, RLC_PG_DELAY_3__CGCG_ACTIVE_BEFORE_CGPG_MASK is
0x000000FFL and bits 31:8 are RLC_PG_DELAY_3__RESERVED_MASK.  Unlike
gfx_v10_cntl_power_gating(), which masks writes to the 16-bit field
supported by RLC firmware, this writes all upper bits as 1.

If GC 11.5 RLC firmware instead treats all 32 bits as a refclk count,
0xffffffff at the ~99.81 MHz APU refclk (soc21_get_xclk()) is ~43 seconds
of continuous CGCG idle before CGPG can enter (or disables CGPG).  That
defeats CGPG on light workloads and risks idle-power regressions.

This also applies 0xffffffff to all six GC 11.5.x variants, each with its
own RLC firmware (gc_11_5_*_rlc.bin), though only 11.5.1 and 11.5.2 were
tested.  Should this write a bounded hysteresis value masked to the
firmware's supported bit width, or document 0xffffffff sentinel behavior?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213235351.7662=
7-1-gregorypappas@thundermail.com?part=3D1
