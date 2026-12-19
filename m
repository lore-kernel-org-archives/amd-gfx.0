Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12892606A680
	for <amd-gfx@archiver.kernel.org>; Sat, 19 Dec 2026 00:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ogPTu118
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A741210EF33;
	Sat, 19 Dec 2026 00:33:07 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC22810F302
 for <amd-gfx@lists.freedesktop.org>; Sat, 19 Dec 2026 00:33:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C941860E0C;
 Sat, 19 Dec 2026 00:33:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 713F21F000D9;
 Sat, 19 Dec 2026 00:33:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797640380;
 bh=/JGjWyxpxDH7GlAL3mBg2cd7rwiV/nM55YCIAMZOhhM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ogPTu118/iWdnPAk5MPf1EQNVbTpErMO8r4EDyypvfh0Vuk7GxFJrgYD4tZDkUhe7
 YBdXxQaFqLlbKqTveap0qb+/vKdxUl6MUXFGBc9o0HYNEFrlkZ6SH0nR1tzU/z2tY3
 VTzg87FZ4pQL4ZU4HXsFIwQj2umCWUThHJW6Q8+eSVmVcg9B5b4hmtAUuZl5AooRq2
 9C8NIc/RupL/Qp+vV7aN1NZHmkzcrHKGxvtyXQtoTKg5BN8npvcoghGBh6R98E6FoZ
 lTNJZ63LRzJh54ZhDSrhJ+cOByjxzGPixvR38rT1X156OW/GmmJ2pKggU6cQU1olLe
 ymucevFCag9Fg==
Message-ID: <sashiko-outbox-278856@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 04/11] drm/amd/pm: add NVE slice power control for
 SMU 15.0.5
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218232321.120056-5-ruijing.dong@amd.com>
References: <20261218232321.120056-1-ruijing.dong@amd.com>
 <20261218232321.120056-5-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 00:33:00 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amd/pm: contradictory 128-bit vs 96-bit SMU 15.0.5 feature
  mask width
--

commit d9ee0df0b94370d4213b03a0b54d892cbb959dda
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice power control for SMU 15.0.5

This commit adds NVE slice power and clock control for SMU 15.0.5,
including the TurnOnNve, TurnOffNve, SetSoftMinNve, and SetSoftMaxNve
messages and feature mask sizing for NVE DPM.

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu_v15_0_0_pmfw.h =
b/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu_v15_0_0_pmfw.h
> index c3b67ffa1bfa5..501debb6ed95b 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu_v15_0_0_pmfw.h
> +++ b/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu_v15_0_0_pmfw.h
> @@ -98,6 +98,9 @@
>  #define FEATURE_MMHUB_PG_BIT                63
>  #define NUM_FEATURES                        64
> =20
> +/* 15.0.5: feature mask is 128 bits. Bit 67 is NVE DPM. */
> +#define FEATURE_NVE_DPM_BIT                 67
> +
>  // Firmware Header/Footer
>  struct SMU_Firmware_Footer {
>    uint32_t Signature;

[ ... ]

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c b/drive=
rs/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c
> index facb7ddf904cc..7709839dd1cae 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c
> @@ -65,6 +65,9 @@
>  #define SMU_15_0_UMD_PSTATE_SOCCLK 678
>  #define SMU_15_0_UMD_PSTATE_FCLK 1800
> =20
> +/* The feature mask has 96 bits; NVE DPM is bit 67. */
> +#define SMU_15_0_5_FEATURE_NUM	96
> +
> =20
>  static const struct smu_feature_bits smu_v15_0_0_dpm_features =3D {
>  	.bits =3D {

[Severity: Low]
Is the SMU 15.0.5 feature mask 128 bits or 96 bits?  smu_v15_0_0_pmfw.h
states 128 bits, while SMU_15_0_5_FEATURE_NUM here is 96.

smu_v15_0_0_get_enabled_mask() reads 3 dwords, matching the three argument
registers in smu_v15_0_0_init_msg_ctl() (regMP1_SMN_C2PMSG_35 also exists).
If PMFW exposes 128 bits, bits 96..127 would be truncated once mapped;
otherwise the comment in smu_v15_0_0_pmfw.h should say 96 bits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218232321.1200=
56-1-ruijing.dong@amd.com?part=3D4
