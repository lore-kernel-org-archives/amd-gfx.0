Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91CDD606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 22:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nK0M+pHo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2939C10E187;
	Tue, 15 Dec 2026 22:25:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 956BB10E187
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 22:25:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3AD9D444CD;
 Tue, 15 Dec 2026 22:25:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AB8A1F00936;
 Tue, 15 Dec 2026 22:25:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797373545;
 bh=b0A3i06ZeJhfCW0X2AxALvgKJadlbz3XCcfeXOaAGqE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=nK0M+pHo3Ux8AzTtRZiPliqMRLxIO3O+gQ0Kzj3xEjpmJyJmpXK6rLAEFMC96E9Tx
 WY9k0S6IZDTOUjyRx+MqOm68gOD/28QTVbl33yM4aTbLOpwCew6HCTzwaV1DheDEWj
 87RfeC2pBsERMb/FxfcBMcUzHaj1xmDtqMW29utJxygan1Fyg3PVGCZOK0LafENg2q
 se9w12/o4kFoNT4dKgOI7XObHAxDIiTbSn1J5CRCER2AFTAN6du5WotXBTDuqULHBy
 gG9OxBGrT33i7nVjJUd0YB68PCY0viAM0+IJmCBjScUCaAF9kf3ZN2gllg0xWp9v0r
 Rhhr3kC+Vv/eQ==
Message-ID: <sashiko-outbox-271518@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] drm/radeon: fix garbled LVDS panel on iMac10, 1
 (21.5-inch)
To: "Xavier Payn" <xavier.payn@gmail.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215221609.11130-1-xavier.payn@gmail.com>
References: <sashiko-outbox-271498@kernel.org>
 <20261215221609.11130-1-xavier.payn@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 22:25:44 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/radeon: commit message contradicts
  radeon_atombios_get_lvds_info() fixup
- [Low] drm/radeon: radeon_atrm_get_bios() drops partial page from
  rdev->bios_size
--

commit c8f0ea8b0b7e2f7e8e4e6d55c7747fb7b1fa4cd8
Author: Xavier Payn <xavier.payn@gmail.com>

drm/radeon: fix garbled LVDS panel on iMac10, 1 (21.5-inch)

This commit patches the in-RAM copy of the ATOM LVDS_Info table on the
21.5-inch iMac10,1 to fix a garbled internal panel, and adds
radeon_device::bios_size to bounds-check the in-RAM BIOS write.

Link: https://bugs.freedesktop.org/show_bug.cgi?id=3D88799
Link: https://gitlab.freedesktop.org/drm/amd/-/issues/580
Link: https://lists.freedesktop.org/archives/amd-gfx/2026-December/160289.h=
tml
Link: https://lists.freedesktop.org/archives/amd-gfx/2026-December/160379.h=
tml
Link: https://lists.freedesktop.org/archives/amd-gfx/2026-December/160716.h=
tml

> The mode actually programmed on the CRTC comes from the EDID
> (1920x1080 @ 138.5 MHz), but the LCD_Info table feeds the LVDS
> encoder/transmitter setup through radeon_atombios_get_lvds_info(), so
> the transmitter is programmed with the table's 108 MHz placeholder
> while the CRTC streams a 138.5 MHz dual-link mode.

[Severity: Low]
Does this paragraph contradict how the fixup actually works?

radeon_atombios_get_lvds_info() populates lvds->native_mode.clock and
lvds->lcd_misc before patching the in-RAM table, so the returned struct
still holds the 108 MHz values.

On RV730/DCE3.2, atombios_dig_encoder_setup() and
atombios_dig_transmitter_setup() run ATOM command tables that read
LCD_Info directly from ctx->bios rather than using the struct returned by
radeon_atombios_get_lvds_info(), as the next paragraph describes.

[ ... ]

> diff --git a/drivers/gpu/drm/radeon/radeon_bios.c b/drivers/gpu/drm/radeo=
n/radeon_bios.c
> index a29e6e4572ffe..9e279702a7f97 100644
> --- a/drivers/gpu/drm/radeon/radeon_bios.c
> +++ b/drivers/gpu/drm/radeon/radeon_bios.c

[ ... ]

> @@ -233,7 +241,6 @@ static bool radeon_atrm_get_bios(struct radeon_device=
 *rdev)
>  		DRM_ERROR("Unable to allocate bios\n");
>  		return false;
>  	}
> -
>  	for (i =3D 0; i < size / ATRM_BIOS_PAGE; i++) {
>  		ret =3D radeon_atrm_call(atrm_handle,
>  				       rdev->bios,
> @@ -242,9 +249,13 @@ static bool radeon_atrm_get_bios(struct radeon_devic=
e *rdev)
>  		if (ret < ATRM_BIOS_PAGE)
>  			break;
>  	}
> +	/* record only what was actually fetched */
> +	rdev->bios_size =3D i * ATRM_BIOS_PAGE;

[Severity: Low]
Can this drop a trailing partial page from rdev->bios_size?

When radeon_atrm_call() reads the last chunk of a ROM not aligned to
ATRM_BIOS_PAGE, it copies and returns 0 < ret < ATRM_BIOS_PAGE.  Breaking
before incrementing i omits those bytes from rdev->bios_size, so bounds
checks against rdev->bios_size would reject valid tables in that page.

Accumulating ret into a fetched-byte counter whenever ret > 0 before
breaking would record the exact fetched length.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215221609.1113=
0-1-xavier.payn@gmail.com?part=3D1
