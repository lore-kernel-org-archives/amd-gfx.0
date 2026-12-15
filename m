Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BDFA606A691
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ee5zSSZc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49D1B11231B;
	Tue, 15 Dec 2026 21:50:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDE4211231B
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:50:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2AF5D6206E;
 Tue, 15 Dec 2026 21:50:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C10921F00936;
 Tue, 15 Dec 2026 21:50:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797371443;
 bh=RCCL8f2ye0wpV9ArlEDU/Gcv5HZDbRfYsiGHdh176YE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Ee5zSSZcoIYVqZj0+4d0TbhLwSchuOztazDRDUadDvIYSwtWN3d+OrebOzeClAIpb
 gG0sRXUf+HVHBudbrwfRiuFEvJmctx1QXjMGXxHYX+gglAKhevqIZ588+3kuzeJOuz
 8i35q1jCvhq5dkcfoFRTn91S5LbG0odRH6WAVOfD7SeDjVYz+ae/vRnUGFL8hPs9Xi
 mfPU93qPeb4ClsTltusquDamlu3MRkaQqlsUV8w7Lt6uJNgjV69JzGR+VJ7DW9wjUt
 nnXphW5akxcslzdyvCwfiXMEVJmIIBENCwenaU6O7nyWtFL1E9iKXjjBi13L04feVA
 HMCmDzc+9iIMQ==
Message-ID: <sashiko-outbox-271498@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/radeon: fix garbled LVDS panel on iMac10, 1
 (21.5-inch)
To: "Xavier Payn" <xavier.payn@gmail.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215213602.4098-1-xavier.payn@gmail.com>
References: <CADnq5_NwSaxfsPrSkhYapEuYitTmz-tWQARLRz8Dr2gw=rZu1g@mail.gmail.com>
 <20261215213602.4098-1-xavier.payn@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 21:50:43 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] drm/radeon: stale v2 rationale in commit message contradicts v3
  diff
- [Low] drm/radeon: radeon_atrm_get_bios() sets bios_size past fetched
  length
- [Low] drm/radeon: stale bios_size after kfree() in ATRM and platform
  BIOS paths
--

commit d3147654091f5a5287b321d144b2db6e06c17a19
Author: Xavier Payn <xavier.payn@gmail.com>

drm/radeon: fix garbled LVDS panel on iMac10, 1 (21.5-inch)

This commit patches the in-RAM ATOM LCD_Info table at the end of
radeon_atombios_get_lvds_info() for the 21.5-inch iMac10,1 to fix its
LVDS pixel clock and misc flags, and adds radeon_device::bios_size to
bounds-check the table before writing.

Link: https://bugs.freedesktop.org/show_bug.cgi?id=3D88799
Link: https://gitlab.freedesktop.org/drm/amd/-/issues/580
Link: https://lists.freedesktop.org/archives/amd-gfx/2026-December/160289.h=
tml
Link: https://lists.freedesktop.org/archives/amd-gfx/2026-December/160379.h=
tml

> The mode actually programmed on the CRTC comes from the EDID
> (1920x1080 @ 138.5 MHz), but the LCD_Info table feeds the LVDS
> encoder/transmitter setup through radeon_atombios_get_lvds_info(), so
> the transmitter is programmed with the table's 108 MHz placeholder
> while the CRTC streams a 138.5 MHz dual-link mode.

[ ... ]

> The write is further serialized against ATOMBIOS command
> table execution (which reads ctx->bios under ctx->mutex from
> atom_execute_table_locked()) by taking that same mutex, since the
> radeon backlight device can issue tables concurrently with connector
> probing.

[Severity: Low]
Do these two commit message descriptions still match the v3 code?

radeon_atombios_get_lvds_info() runs synchronously during
radeon_modeset_init() -> radeon_setup_enc_conn(), before
radeon_link_encoder_connector() registers the backlight device via
radeon_encoder_add_backlight() and before connector probing is enabled.

The fixup also runs at the end of radeon_atombios_get_lvds_info(), after
lvds->native_mode.clock and lvds->lcd_misc have already been copied from
the unmodified table, so it only updates the raw table consumed later by
ATOM command tables via ctx->bios, not the fields returned by
radeon_atombios_get_lvds_info().

[ ... ]

> diff --git a/drivers/gpu/drm/radeon/radeon_bios.c b/drivers/gpu/drm/radeo=
n/radeon_bios.c
> index a29e6e4572ffe..0e61189f967f0 100644
> --- a/drivers/gpu/drm/radeon/radeon_bios.c
> +++ b/drivers/gpu/drm/radeon/radeon_bios.c

[ ... ]

> @@ -117,6 +121,7 @@ static bool radeon_read_platform_bios(struct radeon_d=
evice *rdev)
>  	void __iomem *bios;
> =20
>  	rdev->bios =3D NULL;
> +	rdev->bios_size =3D 0;
> =20
>  	if (!rom || romlen =3D=3D 0)
>  		return false;
> @@ -124,6 +129,7 @@ static bool radeon_read_platform_bios(struct radeon_d=
evice *rdev)
>  	rdev->bios =3D kzalloc(romlen, GFP_KERNEL);
>  	if (!rdev->bios)
>  		return false;
> +	rdev->bios_size =3D romlen;
> =20
>  	bios =3D ioremap(rom, romlen);
>  	if (!bios)

[Severity: Low]
Does setting rdev->bios_size here leave it non-zero after
kfree(rdev->bios) if ioremap() or the 0x55/0xaa signature check fails?

radeon_atrm_get_bios() has the same pattern when the ATRM fetch or
signature check fails.  While radeon_get_bios() currently overwrites or
resets rdev->bios_size before returning, moving the rdev->bios_size
assignment to just before return true (matching igp_read_bios_from_vram()
and radeon_read_bios()) or clearing it on the kfree() error paths would
keep the helpers consistent with the commit message.

[ ... ]

> @@ -233,6 +239,7 @@ static bool radeon_atrm_get_bios(struct radeon_device=
 *rdev)
>  		DRM_ERROR("Unable to allocate bios\n");
>  		return false;
>  	}
> +	rdev->bios_size =3D size;
> =20
>  	for (i =3D 0; i < size / ATRM_BIOS_PAGE; i++) {
>  		ret =3D radeon_atrm_call(atrm_handle,

[Severity: Low]
Can radeon_atrm_get_bios() set rdev->bios_size past the fetched length?

rdev->bios is allocated uninitialized with kmalloc(size, GFP_KERNEL)
(256 KiB), and the loop breaks early whenever radeon_atrm_call() returns
fewer than ATRM_BIOS_PAGE bytes (for example on a 64 KiB or 128 KiB VBIOS
image, or a truncated fetch).

Because rdev->bios_size stays at 256 KiB, a bounds check such as
data_offset + size <=3D rdev->bios_size in radeon_atombios_get_lvds_info()
can accept offsets into the uninitialized heap tail on a truncated or
malformed ATRM payload.  Recording the actual fetched byte count in
rdev->bios_size (or allocating with kzalloc() and recording the fetched
length) avoids reading uninitialized slab memory.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215213602.4098=
-1-xavier.payn@gmail.com?part=3D1
