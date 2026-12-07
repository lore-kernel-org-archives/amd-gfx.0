Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CB2606A321
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VUgvdL2T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 99B8710E257;
	Mon,  7 Dec 2026 04:23:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD11310E257;
 Mon,  7 Dec 2026 04:23:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 045E161840;
 Mon,  7 Dec 2026 04:23:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AA4B1F00A07;
 Mon,  7 Dec 2026 04:23:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796617387;
 bh=FKF1TU7EAQignk0EuXAC6T60ec08l4tUH//I7TIpNuU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VUgvdL2TidpfuSOK0psFha9wsQufCSOzOgd0gfFrqhv52KV0sx0x47/G+O1oSDvNL
 APPj6WJAXUVB+uske3KisKyTdvGOd7YhdpyoEBFRTjwKCs9etfknHPZQzw3eZmn7wT
 7khDyZ3JVn0+xXyetMio3EG+Ex3nJoOtTqgQpyNU/xPsw90iiaV0UaxxqWFW1C9KtW
 uDW7xvJV8mmlYLKdYKLDCrXFuVbeymS/jh3kwyBQT2w5joGoQGISZuM9UCMlXPP+Gm
 RExoGUp41QiyDAJ4xeK5KUSnr72H/PlmnbGFfNPBzWH0I+CP6ZlyMmF/8JzZV1xxZB
 9EaZUmQIgR2Vw==
Message-ID: <sashiko-outbox-253262@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/radeon: enable DP_VIDEO_ON and fractional PLL on
 iMac10, 1
To: Tom60chat <contact.tom60@proton.me>, =?utf-8?b?YW1kLWdmeEBsaXN0cy5m?=
 =?utf-8?b?cmVlZGVza3RvcC5vcmc=?= <amd-gfx@lists.freedesktop.org>
Cc: =?utf-8?b?ZHJpLWRldmVsQGxpc3RzLmZyZWVkZXNrdG9wLm9yZw==?=
 <dri-devel@lists.freedesktop.org>
In-Reply-To: <ngwYR5Nt4Ml-S-hCvIPj5F8QfmAxJSy5-LRc5H4m9DMhBlVEp8M8hWMaEwH-TM9NfSv8lP4uadxZR1DXfTdyoPI0PuicEm-Cs7xce2ZYQMw=@proton.me>
References: <ngwYR5Nt4Ml-S-hCvIPj5F8QfmAxJSy5-LRc5H4m9DMhBlVEp8M8hWMaEwH-TM9NfSv8lP4uadxZR1DXfTdyoPI0PuicEm-Cs7xce2ZYQMw=@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 04:23:05 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/radeon: unscoped iMac10,1 quirk in
  radeon_atom_encoder_dpms_dig()
--

commit 92710580d0eeb4314a2371ad8a3b2562100b26b5
Author: Tom60chat <contact.tom60@proton.me>

drm/radeon: enable DP_VIDEO_ON and fractional PLL on iMac10, 1

This commit adds DMI_PRODUCT_NAME "iMac10,1" alongside "iMac11,1" in
atombios_adjust_pll() and radeon_atom_encoder_dpms_dig() to enable
RADEON_PLL_USE_FRAC_FB_DIV above 165 MHz and ATOM_ENCODER_CMD_DP_VIDEO_ON
after DP link training.

> diff --git a/drivers/gpu/drm/radeon/atombios_encoders.c b/drivers/gpu/drm=
/radeon/atombios_encoders.c
> index 5b9c72bf40994..3150dd8963809 100644
> --- a/drivers/gpu/drm/radeon/atombios_encoders.c
> +++ b/drivers/gpu/drm/radeon/atombios_encoders.c
> @@ -1739,7 +1739,9 @@ radeon_atom_encoder_dpms_dig(struct drm_encoder *en=
coder, int mode)
>  		if (ENCODER_MODE_IS_DP(atombios_get_encoder_mode(encoder)) && connecto=
r) {
>  			/* DP_SET_POWER_D0 is set in radeon_dp_link_train */
>  			radeon_dp_link_train(encoder, connector);
> -			if (ASIC_IS_DCE4(rdev) || dmi_match(DMI_PRODUCT_NAME, "iMac11,1"))
> +			if (ASIC_IS_DCE4(rdev) ||
> +			    dmi_match(DMI_PRODUCT_NAME, "iMac10,1") ||
> +			    dmi_match(DMI_PRODUCT_NAME, "iMac11,1"))
>  				atombios_dig_encoder_setup(encoder, ATOM_ENCODER_CMD_DP_VIDEO_ON, 0);

[Severity: Medium]
Can this unqualified iMac10,1 DMI match regress iMac10,1 machines with an
RV730 (DCE 3.2) GPU?

Apple also shipped iMac10,1 with the Mobility Radeon HD 4670 (CHIP_RV730),
as noted in radeon_atom_apple_edp_pwrseq_restore() in this file.  Because
ASIC_IS_DCE4(rdev) is false for CHIP_RV730, this check newly invokes
atombios_dig_encoder_setup() with ATOM_ENCODER_CMD_DP_VIDEO_ON on DPMS-on.

For pre-DCE4 GPUs, atombios_dig_encoder_setup2() dispatches to the legacy
DIG1EncoderControl or DIG2EncoderControl table, whose v1
DIG_ENCODER_CONTROL_PARAMETERS ucAction only defines ATOM_DISABLE (0) and
ATOM_ENABLE (1), not the DCE4 ATOM_ENCODER_CMD_DP_VIDEO_ON (0x0d) action.

Passing an unsupported action to the RV730 VBIOS can break working internal
eDP or external DisplayPort output on those models.  Gating the iMac10,1
check on rdev->family =3D=3D CHIP_RV770 (or !ASIC_IS_DCE32(rdev)) would avo=
id
changing behavior on RV730 iMac10,1 hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ngwYR5Nt4Ml-S-hCvIP=
j5F8QfmAxJSy5-LRc5H4m9DMhBlVEp8M8hWMaEwH-TM9NfSv8lP4uadxZR1DXfTdyoPI0PuicEm=
-Cs7xce2ZYQMw=3D@proton.me?part=3D1
