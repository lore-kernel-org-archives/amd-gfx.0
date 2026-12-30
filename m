Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B6F606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 10:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLa+wkaz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B629E10E42E;
	Wed, 30 Dec 2026 10:18:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8AF7910E63B;
 Wed, 30 Dec 2026 10:18:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3957B40795;
 Wed, 30 Dec 2026 10:18:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFFD41F000D9;
 Wed, 30 Dec 2026 10:18:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798625917;
 bh=iEUGdGxrBV2WVE+OtCZX8p8jV0t4pIS8+hEKN7bLnr4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LLa+wkaz416yVDq6Yle3t4SdoDODYjedt1AsMJpz9zkkwI72hr/PfttNxvo3p2UsP
 dfeYubcFY0Qy9+WT7Nol8j+NBYzk5YmrzQFWTAC1W7obQj4ZK6a+MX9iT6t8XIv+ll
 /uAfcN/F6rOUaDx6GOGBv2pPhad5iEh5S8B0w7s49MB27YKrQLd8yp9kVOSsaBQdEC
 7zkxWqX+CRjvebUR6gZLQXCJmoHf7sVyanWXYERbr/Y6ti5+SoekiNxiZDJmBl/OMw
 b2o6juCAPsaXIgngnqv07sSsoN89Llo6NioNJqiuaaKxq4ajekmtH+83w8IpiK/g4/
 CJ4Equ27yZG4A==
Message-ID: <sashiko-outbox-292679@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amd/display: Scale backlight level for the 8-bit
 BIOS scratch field
To: "Paul Friedrich" <paul.friedrich.dev@outlook.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <DB9PR05MB10328CEAC481E3EB052F0AE02CB21A@DB9PR05MB10328.eurprd05.prod.outlook.com>
References: <DB9PR05MB10328CEAC481E3EB052F0AE02CB21A@DB9PR05MB10328.eurprd05.prod.outlook.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 10:18:36 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amd/display: unclamped user_brightness wraps 8-bit
  scratch field
--

commit 87dde25d32e23d4db7b727080dc00c75a9cb95a7
Author: Paul Friedrich <paul.friedrich.dev@outlook.com>

drm/amd/display: Scale backlight level for the 8-bit BIOS scratch field

This commit scales user_brightness to the 8-bit range in
amdgpu_dm_backlight_set_level() before writing it to the BIOS scratch
register.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c =
b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
> index eabda0174f580..9a09b34849286 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
> @@ -244,9 +244,16 @@ void amdgpu_dm_backlight_set_level(struct amdgpu_dis=
play_manager *dm,
>  	caps =3D &dm->backlight_caps[bl_idx];
> =20
>  	dm->brightness[bl_idx] =3D user_brightness;
> -	/* update scratch register */
> -	if (bl_idx =3D=3D 0)
> -		amdgpu_atombios_scratch_regs_set_backlight_level(dm->adev, dm->brightn=
ess[bl_idx]);
> +	/* update scratch register, its backlight field is only 8 bits wide */
> +	if (bl_idx =3D=3D 0) {
> +		unsigned int min, max;
> +		u32 level;
> +
> +		if (!get_brightness_range(caps, &min, &max))
> +			max =3D MAX_BACKLIGHT_LEVEL;
> +		level =3D DIV_ROUND_CLOSEST_ULL((u64)user_brightness * AMDGPU_MAX_BL_L=
EVEL, max);
> +		amdgpu_atombios_scratch_regs_set_backlight_level(dm->adev, level);
> +	}

[Severity: Medium]
Can user_brightness exceed max here and wrap the 8-bit scratch field?

bd->props.max_brightness is only set in amdgpu_dm_register_backlight_device=
(),
while amdgpu_dm_update_connector_after_detect() re-runs
amdgpu_dm_update_connector_ext_caps() on resume or hotplug and can lower max
without updating bd->props.max_brightness or dm->brightness[0].

When user_brightness exceeds max, level can reach 0x100 or more.
amdgpu_atombios_scratch_regs_set_backlight_level() masks the shifted value =
to
8 bits without saturating, so multiples of 0x100 wrap to 0 and can re-trigg=
er
the hotkey blanking bug.

Clamping with min(user_brightness, max), as
convert_brightness_to_millipercent() does, would prevent the wraparound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/DB9PR05MB10328CEAC4=
81E3EB052F0AE02CB21A@DB9PR05MB10328.eurprd05.prod.outlook.com?part=3D1
