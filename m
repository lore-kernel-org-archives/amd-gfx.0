Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2987A606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=gl99ynVb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2442610E815;
	Mon,  7 Dec 2026 04:11:46 +0000 (UTC)
Received: from mail-4321.protonmail.ch (mail-4321.protonmail.ch [185.70.43.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2759B10E8D5
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 22:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1796423925; x=1796683125;
 bh=ntFZJEEyYN71i45Z9RFCgr4isormXsoxN0nTmfq3YU4=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=gl99ynVbuJdaQWX8pzQXe+Pf6bMngti34pcGFmazR0vHvXOqzKtLmIc5yVuNoEq5/
 GhL66SeeE9JcudLClZyAdevIgOtqDQeQ8xflutQMlEMBoZiBW/0/fGZZkmOtrzxK5K
 sCnSl77jCUmPmkqjA1MqhslHT2QBD13VSZNoWoszKhRIANYyTxlgbBur9oryxiEQTw
 28SnYwaV13KC/J8zbCbovrivZYQ6nAWr3KwKrL7hNwPpmvkz0waCQgiXDOM64M8uL0
 5h3bbhKccifvnefhWxY++jnGTx3f/o4lZI/DS5lvFZzH2nzviOyu1AMOCihwzBxw1w
 mUFknrTDYcvsw==
Date: Fri, 04 Dec 2026 22:38:41 +0000
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
From: Tom60chat <contact.tom60@proton.me>
Cc: "alexander.deucher@amd.com" <alexander.deucher@amd.com>,
 "christian.koenig@amd.com" <christian.koenig@amd.com>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: [PATCH] drm/radeon: enable DP_VIDEO_ON and fractional PLL on iMac10, 1
Message-ID: <ngwYR5Nt4Ml-S-hCvIPj5F8QfmAxJSy5-LRc5H4m9DMhBlVEp8M8hWMaEwH-TM9NfSv8lP4uadxZR1DXfTdyoPI0PuicEm-Cs7xce2ZYQMw=@proton.me>
Feedback-ID: 50902898:user:proton
X-Pm-Message-ID: aad0d5ff06b22a057e54bd5f1f66e63eaf02146c
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Mon, 07 Dec 2026 04:11:42 +0000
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The 27-inch Late 2009 iMac10,1 uses the same Mobility Radeon HD 4850
(RV770, DCE 3.1) GPU and 2560x1440 eDP internal panel as the iMac11,1,
but was omitted from the iMac11,1 DMI quirks in atombios_encoders.c
and atombios_crtc.c.

Because RV770 is DCE 3.1 rather than DCE 3.2 or DCE 4, omitting
iMac10,1 skips ATOM_ENCODER_CMD_DP_VIDEO_ON after eDP link training
and skips RADEON_PLL_USE_FRAC_FB_DIV above 165 MHz, resulting in a
black internal display at native 2560x1440 resolution.

Add DMI_PRODUCT_NAME "iMac10,1" alongside "iMac11,1" in both checks.

Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6247
Signed-off-by: Tom60chat <contact.tom60@proton.me>
---
 drivers/gpu/drm/radeon/atombios_crtc.c     | 4 +++-
 drivers/gpu/drm/radeon/atombios_encoders.c | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/radeon/atombios_crtc.c b/drivers/gpu/drm/radeo=
n/atombios_crtc.c
index 075eba2d4..dcb5a3936 100644
--- a/drivers/gpu/drm/radeon/atombios_crtc.c
+++ b/drivers/gpu/drm/radeon/atombios_crtc.c
@@ -596,7 +596,9 @@ static u32 atombios_adjust_pll(struct drm_crtc *crtc,
 =09=09if (((rdev->family =3D=3D CHIP_RS780) || (rdev->family =3D=3D CHIP_R=
S880))
 =09=09    && !radeon_crtc->ss_enabled)
 =09=09=09radeon_crtc->pll_flags |=3D RADEON_PLL_USE_FRAC_FB_DIV;
-=09=09if ((ASIC_IS_DCE32(rdev) || dmi_match(DMI_PRODUCT_NAME, "iMac11,1"))
+=09=09if ((ASIC_IS_DCE32(rdev) ||
+=09=09     dmi_match(DMI_PRODUCT_NAME, "iMac10,1") ||
+=09=09     dmi_match(DMI_PRODUCT_NAME, "iMac11,1"))
 =09=09    && mode->clock > 165000)
 =09=09=09radeon_crtc->pll_flags |=3D RADEON_PLL_USE_FRAC_FB_DIV;
 =09} else {
diff --git a/drivers/gpu/drm/radeon/atombios_encoders.c b/drivers/gpu/drm/r=
adeon/atombios_encoders.c
index 5b9c72bf4..3150dd896 100644
--- a/drivers/gpu/drm/radeon/atombios_encoders.c
+++ b/drivers/gpu/drm/radeon/atombios_encoders.c
@@ -1739,7 +1739,9 @@ radeon_atom_encoder_dpms_dig(struct drm_encoder *enco=
der, int mode)
 =09=09if (ENCODER_MODE_IS_DP(atombios_get_encoder_mode(encoder)) && connec=
tor) {
 =09=09=09/* DP_SET_POWER_D0 is set in radeon_dp_link_train */
 =09=09=09radeon_dp_link_train(encoder, connector);
-=09=09=09if (ASIC_IS_DCE4(rdev) || dmi_match(DMI_PRODUCT_NAME, "iMac11,1")=
)
+=09=09=09if (ASIC_IS_DCE4(rdev) ||
+=09=09=09    dmi_match(DMI_PRODUCT_NAME, "iMac10,1") ||
+=09=09=09    dmi_match(DMI_PRODUCT_NAME, "iMac11,1"))
 =09=09=09=09atombios_dig_encoder_setup(encoder, ATOM_ENCODER_CMD_DP_VIDEO_=
ON, 0);
 =09=09}
 =09=09if (radeon_encoder->devices & (ATOM_DEVICE_LCD_SUPPORT)) {
--=20
2.43.0
