Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A7A1606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 15:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VstG2FcT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BEE8310F71B;
	Mon, 14 Dec 2026 15:22:24 +0000 (UTC)
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com
 [209.85.210.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A81F10F71B
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 15:22:18 +0000 (UTC)
Received: by mail-ot1-f44.google.com with SMTP id
 46e09a7af769-862b273ed58so222534a34.2
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 07:22:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797261737; cv=none;
 d=google.com; s=arc-20260327;
 b=Ls45biUX5JXEzfG2hllYi2OFs4rR+TWvcJ5ALt+nc9elAhnuSnZKCc28oTw/3J9MMP
 SOo/CRMYraLjOLDsnVq07evP+W/bBbBZD+2RWpGiJvgj3o99VQIFp2cGXbeSO3WL6vkQ
 /DtGndMSIiekodn+FEOFq+ILKFkEls/MtK0c/O3s6B2+sRaVcvlZX5U6lvkkpIkZPrbk
 LhrdqY/KMayxHCzhniR32RxIRfhws+2JU0NwHy51ToEO05a4NH4R66/eW8JS7fnB/H/G
 rQJ69Lnv08IA8zUpoV/UTocNG0iX4/Apo3oLUGEQdfaqozW49uqSZujp80AdhhExo+wF
 DwtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=99IoOKJWyEOb4XoMUfMQIrIYoG7F+qYJoFMHh5oRBHE=;
 fh=5Akv6YTd/r+LAtMW+DgaH45vVxOGXzypgJO4I7TnxLo=;
 b=DCgd/PtcnIlSlNOQzpLKpT5c0vXfQLyv9zoplX06PuZmkD1lFTE8awEe1/N/FDkJCl
 feAm8uaQ6IddPlK9lM546qdaI/HWJjHWelAlkDzdnFkmeSvkBmQeJxIvtwHGphye/TUn
 cnfn/oJH02oWv7PE+Q15emzHCu+eU2O2caMyVWoGmmxt7aho6dQOwllCJVxBRU1FaLfT
 FDlyhpRFr5RnUA/dOsf5vo7cmOSpG7zEzadTQsprXizwqRs/ghrfNpfgwbkeAJa6TnED
 SJGmn8N1Utcfw0Mj1vpT57b2Y0sP6KyWngOjwv7aSBPUhIOh+s24VdZTAB6EJ4cH8zRk
 XAPA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797261737; x=1797866537; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=99IoOKJWyEOb4XoMUfMQIrIYoG7F+qYJoFMHh5oRBHE=;
 b=VstG2FcT2cUd/KG1H7dnT3epU5dHHj1uhK3BajBEVIzowAMycKk3aNqNd2BIhF46LD
 zP9COc0qH7jHB7Z0P9Nq6vWbgl+I55SXeeNZ4cj/aE+Ah+/oKpoNZa4zL1xN8cc04QpC
 QDAWkpjMBulSTSNaqhSS2kfBB/twAq1nXUVNqmE4oIHmkKUyLsdT9+TNsN54zR/cGRRz
 Ie31+5ifVMrCT+ONnEQ+1vEKNUKlxLC2N52lTKhwIryibCqeUu+gLaWRrgyLD1raDg1q
 y48XOzC0iXAhTyV7Pu0Z236OzYehPWEANIU/3gJQuaaHJ9rljXSZgTXv8RCAoaGr57j0
 QhCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797261737; x=1797866537;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=99IoOKJWyEOb4XoMUfMQIrIYoG7F+qYJoFMHh5oRBHE=;
 b=Y1hxVKUXWtjGeSd1u2tAxhvcCMep91uHiZDe7MaetIPufEK3CV5GXFMcFss/pQn8uN
 9M9XKKzAO4pUWfxiUsiYXgR00uGqQQfr6rRqBB9i3/srYe4qj0rAQzzjvoxurJUzQYEL
 cYmnj0HIAeHbNRR0/laCMcz5vBKVt3ep/78IyFpLlhFUoPD64P1oxivUI81f4TI+lNCE
 FHuXl/1JJPhMMRrqgeEzM0A0X8rP/1NC2m2VuNgFWYo8ayqddw0B157k4qppmPNWN5RR
 axwW3oJaBl6CSiH1I+2sGTGEkWtEdC8DRl8YxjRY+Vn35ocWPKL2Km5FNnpeg7Ce/nJE
 pP4A==
X-Gm-Message-State: APuU4Z9lyaVPy+4JgYI/FPPA7xb0X+8vzgjeRHvfZ/bqUTKffAuA624+
 qOnJ781DvYtJ6u4B910IkyJGny+PcnzvMSkdGc5wyTcUr5Zr0duurRPOkr7rknrY/OsqOuQHtdn
 x0XzLTj+6K0G718iu5oLBvJyD5TIlUFY=
X-Gm-Gg: AZFdTZesrUp3pedqECIYUQFXnnarynI4iTnyPajwvjMJZwQmaJkeC2+obmSp1OYv92d
 dmJrD91u4covt2D8RRGoR01qVbuPU8najtUgAJcFCPmRixIjQ+2DSPFq5BOXweqJWU12i5D3ZPq
 hudXQoengzbLMnounheWrjlmSgaJ5Hv6wGaGp83EfniTL9g3Zeo82AHRuqHAHQ12KyVXYmKNE1u
 6rAXTCyT5b0EF9aDb3ncdWKWVHpJsB4hv7OfsPBZ2AaGkov3pCIRRvnRt6n6wIwojtHJQTjNqIN
 wJHaaMEdac1bOJF3zjvpuzfNRFQalxfn2dDPJ7sKCgezYdtK++ONCrPpIqZr+R+IoXd6E20AGTW
 CAsBGcHdmRC/uFL17IADoU1Q8V67pQCNyVMKp61tb6zZBY79qbrCZF9ivEVZ4kswc+AlYQinr/N
 Wbn7yJTsNwD1pJGQCv/5xI7QqRHmxO/nOgqeWouYgLfWdsf9fWaCHMz5ra+wY=
X-Received: by 2002:a05:6820:a1c8:b0:71a:ee8a:5d26 with SMTP id
 006d021491bc7-71c52873cfdmr12736564eaf.0.1797261737370; Mon, 14 Dec 2026
 07:22:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213212104.15959-1-xavier.payn@gmail.com>
In-Reply-To: <20261213212104.15959-1-xavier.payn@gmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Mon, 14 Dec 2026 10:22:05 -0500
X-Gm-Features: Aa3M54oUH99PICQVi4foglcfr1PlbFwF1I7sVUCDzO3yP5OldudLVVzDN1qTRJA
Message-ID: <CADnq5_NwSaxfsPrSkhYapEuYitTmz-tWQARLRz8Dr2gw=rZu1g@mail.gmail.com>
Subject: Re: [PATCH] drm/radeon: fix garbled LVDS panel on iMac10,
 1 (21.5-inch)
To: Xavier Payn <xavier.payn@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, alexander.deucher@amd.com, 
 mario.kleiner.de@gmail.com, gilles.risch@gmail.com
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 4:21=E2=80=AFPM Xavier Payn <xavier.payn@gmail.com>=
 wrote:
>
> The 21.5-inch Apple iMac10,1 (A1311, Mac-F2268CC8) uses a Mobility
> Radeon HD 4670 (RV730, DCE3.2, subsystem 106b:00b6) with a 1920x1080
> dual-link LVDS panel on UNIPHY2 link B.  The panel's ATOM LCD_Info
> table (format 1, content revision 2) carries only a 1400x1050 @ 108 MHz
> placeholder timing and does not set the LCDPANEL_CAP_READ_EDID
> capability, while the panel's real EDID (read correctly over the LVDS
> DDC bus) specifies a 138.5 MHz dual-link mode.
>
> radeon therefore ends up with a native_mode whose clock (108 MHz,
> single-link range) disagrees with the mode actually selected from the
> EDID (138.5 MHz, requiring both link halves).  The transmitter/DIG
> programming then does not match the programmed CRTC timing, and the
> internal panel displays a garbled, tiled image as soon as KMS takes
> over.  nomodeset is the only workaround; the bug has been reported in
> 2015 and never resolved:
>
>   https://bugs.freedesktop.org/show_bug.cgi?id=3D88799 (now drm/amd#580)
>
> Fix it by correcting the driver's in-RAM copy of the LCD_Info table
> (10800 -> 13850 in 10 kHz units, RGB888 + FPDI) in
> radeon_fixup_lvds_native_mode(), after the EDID has provided the real
> panel mode.  The change is guarded to this exact board (PCI device
> 1002:9488 with subsystem 106b:00b6, DMI-independent, plus the exact
> table format/content revisions and placeholder pixel clock), so no
> other board is affected; the ROM itself is never touched.
>
> This is the same class of Apple panel quirk as commit 564d8a2cf3ab
> ("drm/radeon: Fix eDP for single-display iMac10,1 (v2)", dark eDP panel
> on the 27-inch model) and the 2026 iMac11,1 fix, but a distinct defect:
> here the panel garbles instead of going dark.
>
> With this patch the internal panel works at its native 1920x1080 mode
> under KMS, brightness control appears via radeon's DIG backlight
> (/sys/class/backlight/radeon_bl1), and suspend/resume restores the
> picture and backlight (with the mainline LVTMA_PWRSEQ restore in
> place).
>
> The fix originated in the out-of-tree OmaBoot project
> (omarchy-vintage-intel-imac-fix, patches/panel-encoder-combined.patch,
> GPL-2.0); this patch adapts it with a widened guard that accepts both
> known VBIOS revisions of the LCD_Info table (ucLVDS_Misc 0x4d on the
> OmaBoot test unit, 0x03 on the submitter's unit).  The adaptation and
> hardware testing were carried out with the assistance of an AI coding
> agent under the direction of the submitter.
>
> Link: https://bugs.freedesktop.org/show_bug.cgi?id=3D88799
> Link: https://gitlab.freedesktop.org/drm/amd/-/issues/580
> Signed-off-by: Xavier Payn <xavier.payn@gmail.com>
> Cc: Alex Deucher <alexander.deucher@amd.com>
> Cc: Mario Kleiner <mario.kleiner.de@gmail.com>
> Cc: Gilles Risch <gilles.risch@gmail.com>
> Cc: amd-gfx@lists.freedesktop.org
> ---
>  drivers/gpu/drm/radeon/radeon_connectors.c | 36 ++++++++++++++++++++++
>  1 file changed, 36 insertions(+)
>
> diff --git a/drivers/gpu/drm/radeon/radeon_connectors.c b/drivers/gpu/drm=
/radeon/radeon_connectors.c
> diff --git a/drivers/gpu/drm/radeon/radeon_connectors.c b/drivers/gpu/drm=
/radeon/radeon_connectors.c
> index b84b589..fd91bca 100644
> --- a/drivers/gpu/drm/radeon/radeon_connectors.c
> +++ b/drivers/gpu/drm/radeon/radeon_connectors.c
> @@ -34,6 +34,7 @@
>  #include "radeon_audio.h"
>  #include "atom.h"
>
> +#include <linux/pci.h>
>  #include <linux/pm_runtime.h>
>  #include <linux/vga_switcheroo.h>
>
> @@ -774,6 +775,42 @@ static void radeon_fixup_lvds_native_mode(struct drm=
_encoder *encoder,
>                 }
>         }
>
> +       /*
> +        * iMac10,1 (21.5-inch, Late 2009, Mac-F2268CC8): the ATOM LVDS p=
anel
> +        * table carries a 108 MHz placeholder clock while the panel EDID
> +        * requires 138.5 MHz over dual-link LVDS. Keeping the table cloc=
k at
> +        * 108 MHz makes the transmitter/DIG setup disagree with the
> +        * programmed CRTC timing and the internal panel shows a garbled
> +        * tiled image (freedesktop bug 88799). Correct the driver's in-R=
AM
> +        * copy of LCD_Info only; the ROM is never flashed. Guarded to th=
is
> +        * exact board; accepts both known VBIOS revisions of the table.
> +        */
> +       {
> +               struct radeon_device *rdev =3D connector->dev->dev_privat=
e;
> +               u16 size, offset;
> +               u8 frev, crev;
> +               ATOM_LVDS_INFO_V12 *lcd;
> +
> +               if (rdev->pdev->device =3D=3D 0x9488 &&
> +                   rdev->pdev->subsystem_vendor =3D=3D 0x106b &&
> +                   rdev->pdev->subsystem_device =3D=3D 0x00b6 &&
> +                   native_mode->hdisplay =3D=3D 1920 && native_mode->vdi=
splay =3D=3D 1080 &&
> +                   native_mode->clock =3D=3D 138500 &&
> +                   atom_parse_data_header(rdev->mode_info.atom_context,
> +                                          GetIndexIntoMasterTable(DATA, =
LVDS_Info),
> +                                          &size, &frev, &crev, &offset) =
&&
> +                   frev =3D=3D 1 && crev =3D=3D 2 && size >=3D sizeof(*l=
cd)) {
> +                       lcd =3D (ATOM_LVDS_INFO_V12 *)(rdev->bios + offse=
t);
> +                       if (le16_to_cpu(lcd->sLCDTiming.usPixClk) =3D=3D =
10800 &&
> +                           (lcd->ucLVDS_Misc =3D=3D 0x03 || lcd->ucLVDS_=
Misc =3D=3D 0x4d)) {
> +                               lcd->sLCDTiming.usPixClk =3D cpu_to_le16(=
13850);
> +                               /* RGB888 and FPDI; preserve dual-link/di=
thering/SS. */
> +                               lcd->ucLVDS_Misc |=3D 0x12;
> +                               DRM_INFO("iMac10,1 LVDS: ATOM panel clock=
 108000 -> 138500 kHz (RGB888/FPDI)\n");
> +                       }
> +               }
> +       }
> +

Can this be moved to radeon_atombios_get_lvds_info()?  Seems like a
cleaner place for this.

Alex

>         if (!native_mode->clock) {
>                 DRM_DEBUG_KMS("No LVDS native mode details, disabling RMX=
\n");
>                 radeon_encoder->rmx_type =3D RMX_OFF;
>
> --
> 2.43.0
>
