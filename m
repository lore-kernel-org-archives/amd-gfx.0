Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D3E606A327
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 21:34:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S98Nxkur
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A9A5B10E1CE;
	Sun, 13 Dec 2026 21:34:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3066910E1CE
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 21:34:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C25D844FEE;
 Sun, 13 Dec 2026 21:34:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96D861F01565;
 Sun, 13 Dec 2026 21:34:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797197673;
 bh=8CnzFRCdRvvzMezse3c07D0C4jv7INl2vF6TAVKQQ6w=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=S98Nxkur+P3PRFPW3JRHoIgymrV7Xpv77RonYNpGQoWHRLtJDYIFvEW6jLfHHO8ED
 maw7QevOxDrIdGFu/swlyO10klh25Lg91xh0k4ax7ZB0gr+7+cQcNJCi5tuq1fOax9
 rnGjYt+keghse9FvjviXZ9cEPfySRlRF/omJc3WtywYafgfU6DRp5tUqAGxSl6ma4o
 JqOE31SFKHOppHD4Kb2nB614Toelns1aMWTdSIfJyQK/H50pCc0bLvGYmgPX4cMWv4
 z4v5yWXv7XJInOVwbxgmM3kd+JzaVnLh/a6psceu8W0cW4CuVG0K11wMzGbTtQsQvI
 nmWyWEcAza26w==
Message-ID: <sashiko-outbox-267292@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/radeon: fix garbled LVDS panel on iMac10,1 (21.5-inch)
To: "Xavier Payn" <xavier.payn@gmail.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261213212104.15959-1-xavier.payn@gmail.com>
References: <20261213212104.15959-1-xavier.payn@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 21:34:32 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/radeon: unlocked write to rdev->bios races with
  atom_execute_table()
- [Low] drm/radeon: commit message and comment contradict LVDS fixup
  code
- [Low] drm/radeon: missing bios buffer bounds check before writing
  rdev->bios
--

commit 1b4ae7290a4d12227075369b270caeecd345b3b1
Author: Xavier Payn <xavier.payn@gmail.com>

drm/radeon: fix garbled LVDS panel on iMac10,1 (21.5-inch)

This commit patches the driver's in-RAM ATOMBIOS LVDS_Info table for the
21.5-inch iMac10,1 (PCI 1002:9488, subsystem 106b:00b6) inside
radeon_fixup_lvds_native_mode(), updating the placeholder 108 MHz pixel
clock to 138.5 MHz and setting the RGB888 and FPDI bits in ucLVDS_Misc.

Link: https://bugs.freedesktop.org/show_bug.cgi?id=3D88799
Link: https://gitlab.freedesktop.org/drm/amd/-/issues/580

> radeon therefore ends up with a native_mode whose clock (108 MHz,
> single-link range) disagrees with the mode actually selected from the
> EDID (138.5 MHz, requiring both link halves).  The transmitter/DIG
> programming then does not match the programmed CRTC timing, and the
> internal panel displays a garbled, tiled image as soon as KMS takes
> over.

[Severity: Low]
Is this description accurate about native_mode?  Earlier in
radeon_fixup_lvds_native_mode(), the loop over connector->probed_modes
already copies the 1920x1080 @ 138.5 MHz EDID preferred mode into
radeon_encoder->native_mode, and the new guard itself checks
native_mode->clock =3D=3D 138500.  What stays at 108 MHz is
lcd->sLCDTiming.usPixClk in the in-RAM ATOMBIOS LVDS_Info table, not
native_mode.

Also, both accepted ucLVDS_Misc values (0x03 and 0x4d) already have bit 0
(ATOM_PANEL_MISC_DUAL) set, so the commit message does not explain why
forcing RGB888 (bit 1) and FPDI (bit 4) via ucLVDS_Misc |=3D 0x12 is needed.

Finally, the new inline comment says ucLVDS_Misc |=3D 0x12 preserves
"dual-link/dithering/SS", but in ATOM_LVDS_INFO_V12 spread spectrum lives
in the separate ucSS_Id field rather than ucLVDS_Misc.

> diff --git a/drivers/gpu/drm/radeon/radeon_connectors.c b/drivers/gpu/drm=
/radeon/radeon_connectors.c
> index 16b048f58c9be..b3f81c2b41aa8 100644
> --- a/drivers/gpu/drm/radeon/radeon_connectors.c
> +++ b/drivers/gpu/drm/radeon/radeon_connectors.c

[ ... ]

> @@ -754,6 +755,42 @@ static void radeon_fixup_lvds_native_mode(struct drm=
_encoder *encoder,

[ ... ]

> +		if (rdev->pdev->device =3D=3D 0x9488 &&
> +		    rdev->pdev->subsystem_vendor =3D=3D 0x106b &&
> +		    rdev->pdev->subsystem_device =3D=3D 0x00b6 &&
> +		    native_mode->hdisplay =3D=3D 1920 && native_mode->vdisplay =3D=3D =
1080 &&
> +		    native_mode->clock =3D=3D 138500 &&
> +		    atom_parse_data_header(rdev->mode_info.atom_context,
> +					   GetIndexIntoMasterTable(DATA, LVDS_Info),
> +					   &size, &frev, &crev, &offset) &&
> +		    frev =3D=3D 1 && crev =3D=3D 2 && size >=3D sizeof(*lcd)) {
> +			lcd =3D (ATOM_LVDS_INFO_V12 *)(rdev->bios + offset);

[Severity: Low]
Can this write past the end of rdev->bios if the ROM image is truncated or
malformed?  atom_parse_data_header() returns a 16-bit table offset and the
table's own usStructureSize field without checking either against the
allocated length of rdev->bios, which radeon_read_bios() and
radeon_acpi_vfct_bios() allocate to the variable ROM size without storing
the buffer length on struct radeon_device.

Because this introduces the first in-place writes to rdev->bios, a
corrupted or truncated option ROM with an out-of-range LVDS_Info offset
would cause a slab out-of-bounds write.  Recording the allocated BIOS size
on rdev and checking offset + sizeof(*lcd) <=3D bios_size would prevent it.

> +			if (le16_to_cpu(lcd->sLCDTiming.usPixClk) =3D=3D 10800 &&
> +			    (lcd->ucLVDS_Misc =3D=3D 0x03 || lcd->ucLVDS_Misc =3D=3D 0x4d)) {
> +				lcd->sLCDTiming.usPixClk =3D cpu_to_le16(13850);
> +				/* RGB888 and FPDI; preserve dual-link/dithering/SS. */
> +				lcd->ucLVDS_Misc |=3D 0x12;

[Severity: Medium]
Can these unlocked writes to rdev->bios race with concurrent ATOMBIOS
command table execution?

rdev->mode_info.atom_context->bios aliases rdev->bios.
radeon_fixup_lvds_native_mode() runs during connector probing under
mode_config.mutex and connection_mutex, without holding
atom_context->mutex.  Meanwhile, radeon_modeset_init() registers the
backlight sysfs device before the first connector probe, and a backlight
write calls atombios_set_backlight_level() -> atom_execute_table() taking
only atom_context->scratch_mutex and atom_context->mutex:

CPU0                              CPU1
radeon_fixup_lvds_native_mode()   radeon_atom_backlight_update_status()
  /* no atom_context->mutex */      atombios_set_backlight_level()
                                      atom_execute_table()
                                        mutex_lock(&ctx->mutex)
  lcd->sLCDTiming.usPixClk =3D ...        atom_execute_table_locked()
  lcd->ucLVDS_Misc |=3D 0x12;               get_u16(ctx->bios, ...) <-- race

Because the ATOM interpreter reads ctx->bios byte-by-byte via get_u16()
and get_u8(), a concurrent read while both bytes of usPixClk change from
0x2a30 to 0x361a can observe a torn 16-bit clock or a mismatched
ucLVDS_Misc, misprogramming the LVDS transmitter.  Moving the fixup to
single-threaded BIOS initialization or taking atom_context->mutex around
the writes would close the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213212104.1595=
9-1-xavier.payn@gmail.com?part=3D1
