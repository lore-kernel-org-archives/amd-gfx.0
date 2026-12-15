Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526A6606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 22:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Orzzzw1h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E5A5C112354;
	Tue, 15 Dec 2026 22:16:24 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4123710EDED
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 22:16:18 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4e8cea62795so683318f8f.0
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 14:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797372977; x=1797977777; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tcPCh6yS0KYETId2mQZfzJU1d8SH6cI0vXyDgAh0vls=;
 b=Orzzzw1h+EQALgS1Skk4ixdG4Spgijhtr9fLTO+eBLcHY8BfRhtLGDgArBShaKqeFY
 fGG2aGTbCHeHHCMqLViUDzRT9uzrnpf4mLzrykjv7jATe+CuZDHMh7Klx0NHrgZpF3rx
 MmpRWeV5Ictb1OedmeH91tquOHq6PMs8X4RZ7zb8aO4nC4PraecOau5qczuTCsHzqJ03
 EB9KSKEfaeL3Yhf1mLtrRC0Tk3dHqBeH3r/Qom5b4HXa8RxhbbXPrZv0vQZqGwxYtwUn
 2sIauW0Tf4bnZ25b1chKh6oUVZeS+msMakWlITNtoUVjJeQquctvFY/nwvLJKb31AzO8
 DwQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797372977; x=1797977777;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tcPCh6yS0KYETId2mQZfzJU1d8SH6cI0vXyDgAh0vls=;
 b=P2C1/wvrz85vRgnSrcpzneQVq80fCM9PJ0YDVu1HM+IjV6pBJarSeN5q1MYU1IGLFn
 AxlNB2L3dPtv2T15CYD/pNfKnq24biPolJcC3MqtOw2qQ3KPE00swkP2Dv0UWLYKwl89
 kDz712HqJXlPDqnKAe5KA1uvGR8SjjkJfSmzs+cW3T02plRRDNFgvaTlFZVhTru+kjj2
 j/A4BWPd8uRHXge6EWlN5ue8jyfDdzT2U1MQIetkx0DF1DTflYyGDHFUdm3VTH/V7jJg
 6bCnLOJXOWDD80nPNJKAQ01szgSezTno8EB4QGRM8WYVR5Vo+52eUlRYtjuAF0lJebCy
 zOeA==
X-Gm-Message-State: AB4q+uGM3Y11ICYXwguW+fZvftf+QkdivB0bpSz1PL1CRSsGtz+WlWLV
 dfc3jQ+9L9w2a9zVwtxwpJc4kndKzdNLV/SBg8iWAgdHt+vrD3k8FwjlXisn/ps=
X-Gm-Gg: AZFdTZcaMLQTBnhFjjxfFQpZ2HhhqN9eOgJLCtO7SdQPbGhicWyl6aNVtY791fit/QS
 rmF2PjDPSPjj6XpY9f26Kgnhuo2siYiQMrh/QQEsZjnllFmZqFJg4wiGPR9eakAr5MzcsPDFAQD
 4WHTAvwXImSkl8nymRfSiEZUrIwWifSs86ffBzgcGCOT5EHGwKic3aFe6lHfgOx1N+vkOCGCMQ8
 1COYO8Tl2DDx/hmlrjE3SQ58g1XHkoRVfhOoWljnbvfDwKWE8SxgLaZi4NL64l7VpbyS4ZWt+4R
 PyMd44R/x9+xbT18R49a699aN4MCd2EAsAYwCT2fewAEHNgPrargc5HUBwXDuXqTjcnIeo+/VMK
 qRhyucPDa2yPfRCBGbu0/q3ViTvja3ar2rYVYvtwnnBJOR6zyqeWrn/TUz+1o/M3z/norC5YQeC
 2I7ZY9YfuQf853qrJGfKZFRS5KhaK4fi6oLx952JEEY1LTQGHQlpJAAitPhLt63xbpESi15DMsz
 pkXGkaZNBfzlaHbaV5Wa7VfWaBlkWcuLtoBmhkBWRfHjdMWCWXSWZsD2+3HUyK3O8+Yi2TjQJAe
 J1TgfIYTX3C6AQPXBzG1mdLhA1PkVEdRz7aZQyri5HwlhGmRxxRCaNSunhC51bM8d/6ZvTjHG+s
 fMaALQoVjA2v6Z2QTWas/1K96
X-Received: by 2002:a5d:4411:0:b0:4a7:a8f:5297 with SMTP id
 ffacd0b85a97d-4ea7d5bcc0amr364338f8f.19.1797372976513; 
 Tue, 15 Dec 2026 14:16:16 -0800 (PST)
Received: from sylvain-imac101..
 (2a02-842b-2200-1001-c9dd-c326-70d8-6cda.rev.sfr.net.
 [2a02:842b:2200:1001:c9dd:c326:70d8:6cda])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c6f2sm1229775f8f.27.2026.12.15.14.16.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 14:16:15 -0800 (PST)
From: Xavier Payn <xavier.payn@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: Xavier Payn <xavier.payn@gmail.com>,
 Sashiko AI review <sashiko-bot@kernel.org>,
 Alex Deucher <alexander.deucher@amd.com>,
 Mario Kleiner <mario.kleiner.de@gmail.com>,
 Gilles Risch <gilles.risch@gmail.com>
Subject: [PATCH v4] drm/radeon: fix garbled LVDS panel on iMac10, 1 (21.5-inch)
Date: Tue, 15 Dec 2026 23:16:09 +0100
Message-ID: <20261215221609.11130-1-xavier.payn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-271498@kernel.org>
References: <sashiko-outbox-271498@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The 21.5-inch Apple iMac10,1 (A1311, Mac-F2268CC8) uses a Mobility
Radeon HD 4670 (RV730, DCE3.2, subsystem 106b:00b6) with a 1920x1080
dual-link LVDS panel on UNIPHY2 link B.  The panel's ATOM LCD_Info
table (format 1, content revision 2) carries only a 1400x1050 @ 108 MHz
placeholder timing and does not set the LCDPANEL_CAP_READ_EDID
capability, while the panel's real EDID (read correctly over the LVDS
DDC bus) specifies a 138.5 MHz dual-link mode.

The mode actually programmed on the CRTC comes from the EDID
(1920x1080 @ 138.5 MHz), but the LCD_Info table feeds the LVDS
encoder/transmitter setup through radeon_atombios_get_lvds_info(), so
the transmitter is programmed with the table's 108 MHz placeholder
while the CRTC streams a 138.5 MHz dual-link mode.  The internal panel
displays a garbled, tiled image as soon as KMS takes over, and
nomodeset is the only workaround.  The bug was reported in 2015 and
never resolved:

  https://bugs.freedesktop.org/show_bug.cgi?id=88799 (now drm/amd#580)

Fix it by correcting the driver's in-RAM copy of the LCD_Info table
(10800 -> 13850 in 10 kHz units, plus the RGB888 and FPDI bits matching
the panel's 8 bpc digital sink and FPDI framing) at the end of
radeon_atombios_get_lvds_info(), after lvds->native_mode has been built
from the table and before any ATOM command table consumes it.  The
table pixel clock is what the LVDS transmitter setup consumes, so this
brings the transmitter and the CRTC back in sync.  The change is
guarded by PCI identity (device 1002:9488 with subsystem 106b:00b6)
plus the exact table format/content revisions and the 108 MHz
placeholder pixel clock, so no other board is affected; the ROM itself
is never flashed.

To make the in-RAM table write safe, record the allocated length of
the BIOS copy in a new radeon_device::bios_size field, set it at every
site that allocates rdev->bios and cleared wherever it is freed or
reset; the fixup validates the LVDS_Info table offset and size against
it before writing (atom_parse_data_header() itself performs no bounds
checking).  The write is serialized against ATOMBIOS command table
execution (which reads ctx->bios under ctx->mutex from
atom_execute_table_locked()) by taking that same mutex.

While touching the BIOS paths, fix two pre-existing rdev->bios
inconsistencies the new invariant made visible: radeon_atrm_get_bios()
now records only the number of bytes actually fetched rather than the
full allocation and clears the pointer/size when the signature check
rejects the image, and radeon_read_platform_bios()'s local free_bios
label now clears the pointer and size after kfree() instead of leaving
a dangling pointer behind.

This is the same class of Apple panel quirk as commit 564d8a2cf3ab
("drm/radeon: Fix eDP for single-display iMac10,1 (v2)", dark eDP panel
on the 27-inch model) and the 2026 iMac11,1 fix, but a distinct defect:
here the panel garbles instead of going dark.

With this patch the internal panel works at its native 1920x1080 mode
under KMS, brightness control appears via radeon's DIG backlight
(/sys/class/backlight/radeon_bl1), and suspend/resume restores the
picture and backlight (with the mainline LVTMA_PWRSEQ restore in
place).

The fix originated in the out-of-tree OmaBoot project
(omarchy-vintage-intel-imac-fix, patches/panel-encoder-combined.patch,
GPL-2.0); this patch adapts it with a widened guard that accepts both
known VBIOS revisions of the LCD_Info table (ucLVDS_Misc 0x4d on the
OmaBoot test unit, 0x03 on the submitter's unit).  The adaptation and
hardware testing were carried out with the assistance of an AI coding
agent under the direction of the submitter.

v2: serialize the table write with atom_context->mutex; add the
    radeon_device::bios_size bounds check; fix guard description and
    commit-message accuracy (Sashiko review).
v3: move the fixup to radeon_atombios_get_lvds_info() (Alex Deucher);
    the EDID cross-check from v1/v2 is dropped since the EDID is not
    available there, the guard remains board-specific via PCI identity
    and table fingerprint.  Regenerated against mainline (the posted
    v1/v2 were generated against the Ubuntu 6.8 source where the
    testing was done; the 6.8 driver code for this path is functionally
    identical).
v4: ATRM now reports only the bytes actually fetched and clears
    pointer/size when the image is rejected; the platform-BIOS
    free_bios path clears pointer/size too (Sashiko review of v3);
    removed the stale connector-probing rationale from the mutex
    paragraph.

Link: https://bugs.freedesktop.org/show_bug.cgi?id=88799
Link: https://gitlab.freedesktop.org/drm/amd/-/issues/580
Link: https://lists.freedesktop.org/archives/amd-gfx/2026-December/160289.html
Link: https://lists.freedesktop.org/archives/amd-gfx/2026-December/160379.html
Link: https://lists.freedesktop.org/archives/amd-gfx/2026-December/160716.html
Reported-by: Sashiko AI review <sashiko-bot@kernel.org>
Signed-off-by: Xavier Payn <xavier.payn@gmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Mario Kleiner <mario.kleiner.de@gmail.com>
Cc: Gilles Risch <gilles.risch@gmail.com>
Cc: amd-gfx@lists.freedesktop.org
---
 drivers/gpu/drm/radeon/cik.c             |  1 +
 drivers/gpu/drm/radeon/evergreen.c       |  1 +
 drivers/gpu/drm/radeon/ni.c              |  1 +
 drivers/gpu/drm/radeon/r100.c            |  1 +
 drivers/gpu/drm/radeon/r300.c            |  1 +
 drivers/gpu/drm/radeon/r420.c            |  1 +
 drivers/gpu/drm/radeon/r600.c            |  1 +
 drivers/gpu/drm/radeon/radeon.h          |  1 +
 drivers/gpu/drm/radeon/radeon_atombios.c | 49 ++++++++++++++++++++++++
 drivers/gpu/drm/radeon/radeon_bios.c     | 17 +++++++-
 drivers/gpu/drm/radeon/rs400.c           |  1 +
 drivers/gpu/drm/radeon/rs600.c           |  1 +
 drivers/gpu/drm/radeon/rs690.c           |  1 +
 drivers/gpu/drm/radeon/rv515.c           |  1 +
 drivers/gpu/drm/radeon/rv770.c           |  1 +
 drivers/gpu/drm/radeon/si.c              |  1 +
 16 files changed, 79 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/radeon/cik.c b/drivers/gpu/drm/radeon/cik.c
index a136354..f5d799e 100644
--- a/drivers/gpu/drm/radeon/cik.c
+++ b/drivers/gpu/drm/radeon/cik.c
@@ -8736,6 +8736,7 @@ void cik_fini(struct radeon_device *rdev)
 	radeon_atombios_fini(rdev);
 	kfree(rdev->bios);
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 }
 
 void dce8_program_fmt(struct drm_encoder *encoder)
diff --git a/drivers/gpu/drm/radeon/evergreen.c b/drivers/gpu/drm/radeon/evergreen.c
index 3cbc6ee..320a978 100644
--- a/drivers/gpu/drm/radeon/evergreen.c
+++ b/drivers/gpu/drm/radeon/evergreen.c
@@ -5329,6 +5329,7 @@ void evergreen_fini(struct radeon_device *rdev)
 	radeon_atombios_fini(rdev);
 	kfree(rdev->bios);
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 }
 
 void evergreen_pcie_gen2_enable(struct radeon_device *rdev)
diff --git a/drivers/gpu/drm/radeon/ni.c b/drivers/gpu/drm/radeon/ni.c
index 3890911..7bb9763 100644
--- a/drivers/gpu/drm/radeon/ni.c
+++ b/drivers/gpu/drm/radeon/ni.c
@@ -2470,6 +2470,7 @@ void cayman_fini(struct radeon_device *rdev)
 	radeon_atombios_fini(rdev);
 	kfree(rdev->bios);
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 }
 
 /*
diff --git a/drivers/gpu/drm/radeon/r100.c b/drivers/gpu/drm/radeon/r100.c
index 533215d..f360d45 100644
--- a/drivers/gpu/drm/radeon/r100.c
+++ b/drivers/gpu/drm/radeon/r100.c
@@ -4014,6 +4014,7 @@ void r100_fini(struct radeon_device *rdev)
 	radeon_atombios_fini(rdev);
 	kfree(rdev->bios);
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 }
 
 /*
diff --git a/drivers/gpu/drm/radeon/r300.c b/drivers/gpu/drm/radeon/r300.c
index 60a7847..472810f 100644
--- a/drivers/gpu/drm/radeon/r300.c
+++ b/drivers/gpu/drm/radeon/r300.c
@@ -1498,6 +1498,7 @@ void r300_fini(struct radeon_device *rdev)
 	radeon_atombios_fini(rdev);
 	kfree(rdev->bios);
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 }
 
 int r300_init(struct radeon_device *rdev)
diff --git a/drivers/gpu/drm/radeon/r420.c b/drivers/gpu/drm/radeon/r420.c
index 9a31cde..a497947 100644
--- a/drivers/gpu/drm/radeon/r420.c
+++ b/drivers/gpu/drm/radeon/r420.c
@@ -373,6 +373,7 @@ void r420_fini(struct radeon_device *rdev)
 	}
 	kfree(rdev->bios);
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 }
 
 int r420_init(struct radeon_device *rdev)
diff --git a/drivers/gpu/drm/radeon/r600.c b/drivers/gpu/drm/radeon/r600.c
index 8b62f7f..9023843 100644
--- a/drivers/gpu/drm/radeon/r600.c
+++ b/drivers/gpu/drm/radeon/r600.c
@@ -3357,6 +3357,7 @@ void r600_fini(struct radeon_device *rdev)
 	radeon_atombios_fini(rdev);
 	kfree(rdev->bios);
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 }
 
 
diff --git a/drivers/gpu/drm/radeon/radeon.h b/drivers/gpu/drm/radeon/radeon.h
index 527b9d1..95e5eed 100644
--- a/drivers/gpu/drm/radeon/radeon.h
+++ b/drivers/gpu/drm/radeon/radeon.h
@@ -2314,6 +2314,7 @@ struct radeon_device {
 	int				disp_priority;
 	/* BIOS */
 	uint8_t				*bios;
+	size_t				bios_size;	/* allocated length of bios copy */
 	bool				is_atom_bios;
 	uint16_t			bios_header_start;
 	struct radeon_bo		*stolen_vga_memory;
diff --git a/drivers/gpu/drm/radeon/radeon_atombios.c b/drivers/gpu/drm/radeon/radeon_atombios.c
index c4e1272..92e339f 100644
--- a/drivers/gpu/drm/radeon/radeon_atombios.c
+++ b/drivers/gpu/drm/radeon/radeon_atombios.c
@@ -1766,6 +1766,55 @@ struct radeon_encoder_atom_dig *radeon_atombios_get_lvds_info(struct
 			}
 		}
 	}
+
+	/*
+	 * iMac10,1 (21.5-inch, Late 2009): the ATOM LVDS panel table carries
+	 * a 108 MHz placeholder clock while the panel EDID requires 138.5
+	 * MHz over dual-link LVDS.  Keeping the table clock at 108 MHz makes
+	 * the transmitter/DIG setup disagree with the programmed CRTC timing
+	 * and the internal panel shows a garbled tiled image (freedesktop
+	 * bug 88799).  Correct the driver's in-RAM copy of LCD_Info only;
+	 * the ROM is never flashed.  This runs after lvds->native_mode has
+	 * been built from the table, so only the raw table that later ATOM
+	 * command tables consume is changed.  The guard is based solely on
+	 * PCI identity and table contents; both known VBIOS revisions of
+	 * the table are accepted (ucLVDS_Misc 0x4d and 0x03).  The table
+	 * offset is validated against the allocated length of the in-RAM
+	 * BIOS copy (rdev->bios_size) before any write, and the writes are
+	 * serialized against ATOMBIOS command table execution (which reads
+	 * ctx->bios under ctx->mutex from atom_execute_table_locked()) by
+	 * taking that same mutex.
+	 */
+	{
+		struct atom_context *ctx = mode_info->atom_context;
+		uint16_t size;
+
+		if (rdev->pdev->device == 0x9488 &&
+		    rdev->pdev->subsystem_vendor == 0x106b &&
+		    rdev->pdev->subsystem_device == 0x00b6 &&
+		    atom_parse_data_header(ctx, index, &size, &frev, &crev,
+					   &data_offset) &&
+		    frev == 1 && crev == 2 &&
+		    size >= sizeof(struct _ATOM_LVDS_INFO_V12) &&
+		    data_offset + size <= rdev->bios_size) {
+			ATOM_LVDS_INFO_V12 *lcd =
+				(ATOM_LVDS_INFO_V12 *)(rdev->bios + data_offset);
+
+			mutex_lock(&ctx->mutex);
+			if (le16_to_cpu(lcd->sLCDTiming.usPixClk) == 10800 &&
+			    (lcd->ucLVDS_Misc == 0x03 || lcd->ucLVDS_Misc == 0x4d)) {
+				lcd->sLCDTiming.usPixClk = cpu_to_le16(13850);
+				/* RGB888 and FPDI; preserve dual-link and
+				 * dithering bits (spread spectrum is
+				 * tracked separately in ucSS_Id and is not
+				 * touched).
+				 */
+				lcd->ucLVDS_Misc |= 0x12;
+				DRM_INFO("iMac10,1 LVDS: ATOM panel clock 108000 -> 138500 kHz (RGB888/FPDI)\n");
+			}
+			mutex_unlock(&ctx->mutex);
+		}
+	}
 	return lvds;
 }
 
diff --git a/drivers/gpu/drm/radeon/radeon_bios.c b/drivers/gpu/drm/radeon/radeon_bios.c
index 8692405..71777b3 100644
--- a/drivers/gpu/drm/radeon/radeon_bios.c
+++ b/drivers/gpu/drm/radeon/radeon_bios.c
@@ -58,6 +58,7 @@ static bool igp_read_bios_from_vram(struct radeon_device *rdev)
 			return false;
 
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 	vram_base = pci_resource_start(rdev->pdev, 0);
 	bios = ioremap(vram_base, size);
 	if (!bios) {
@@ -78,6 +79,7 @@ static bool igp_read_bios_from_vram(struct radeon_device *rdev)
 	}
 	memcpy_fromio(rdev->bios, bios, size);
 	iounmap(bios);
+	rdev->bios_size = size;
 	return true;
 }
 
@@ -87,6 +89,7 @@ static bool radeon_read_bios(struct radeon_device *rdev)
 	size_t size;
 
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 	/* XXX: some cards may return 0 for rom size? ddx has a workaround */
 	bios = pci_map_rom(rdev->pdev, &size);
 	if (!bios) {
@@ -107,6 +110,7 @@ static bool radeon_read_bios(struct radeon_device *rdev)
 	}
 	memcpy_fromio(rdev->bios, bios, size);
 	pci_unmap_rom(rdev->pdev, bios);
+	rdev->bios_size = size;
 	return true;
 }
 
@@ -117,6 +121,7 @@ static bool radeon_read_platform_bios(struct radeon_device *rdev)
 	void __iomem *bios;
 
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 
 	if (!rom || romlen == 0)
 		return false;
@@ -124,6 +129,7 @@ static bool radeon_read_platform_bios(struct radeon_device *rdev)
 	rdev->bios = kzalloc(romlen, GFP_KERNEL);
 	if (!rdev->bios)
 		return false;
+	rdev->bios_size = romlen;
 
 	bios = ioremap(rom, romlen);
 	if (!bios)
@@ -138,6 +144,8 @@ static bool radeon_read_platform_bios(struct radeon_device *rdev)
 	return true;
 free_bios:
 	kfree(rdev->bios);
+	rdev->bios = NULL;
+	rdev->bios_size = 0;
 	return false;
 }
 
@@ -228,7 +236,6 @@ static bool radeon_atrm_get_bios(struct radeon_device *rdev)
 		DRM_ERROR("Unable to allocate bios\n");
 		return false;
 	}
-
 	for (i = 0; i < size / ATRM_BIOS_PAGE; i++) {
 		ret = radeon_atrm_call(atrm_handle,
 				       rdev->bios,
@@ -237,9 +244,13 @@ static bool radeon_atrm_get_bios(struct radeon_device *rdev)
 		if (ret < ATRM_BIOS_PAGE)
 			break;
 	}
+	/* record only what was actually fetched */
+	rdev->bios_size = i * ATRM_BIOS_PAGE;
 
 	if (i == 0 || rdev->bios[0] != 0x55 || rdev->bios[1] != 0xaa) {
 		kfree(rdev->bios);
+		rdev->bios = NULL;
+		rdev->bios_size = 0;
 		return false;
 	}
 	return true;
@@ -673,8 +684,10 @@ static bool radeon_acpi_vfct_bios(struct radeon_device *rdev)
 			    rdev->bios[0] != 0x55 || rdev->bios[1] != 0xaa) {
 				kfree(rdev->bios);
 				rdev->bios = NULL;
+				rdev->bios_size = 0;
 				goto out;
 			}
+			rdev->bios_size = vhdr->ImageLength;
 			r = true;
 			goto out;
 		}
@@ -712,6 +725,7 @@ bool radeon_get_bios(struct radeon_device *rdev)
 	if (!r || rdev->bios == NULL) {
 		DRM_ERROR("Unable to locate a BIOS ROM\n");
 		rdev->bios = NULL;
+		rdev->bios_size = 0;
 		return false;
 	}
 	if (rdev->bios[0] != 0x55 || rdev->bios[1] != 0xaa) {
@@ -742,5 +756,6 @@ bool radeon_get_bios(struct radeon_device *rdev)
 free_bios:
 	kfree(rdev->bios);
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 	return false;
 }
diff --git a/drivers/gpu/drm/radeon/rs400.c b/drivers/gpu/drm/radeon/rs400.c
index 13cd0a6..1a6b5f1 100644
--- a/drivers/gpu/drm/radeon/rs400.c
+++ b/drivers/gpu/drm/radeon/rs400.c
@@ -526,6 +526,7 @@ void rs400_fini(struct radeon_device *rdev)
 	radeon_atombios_fini(rdev);
 	kfree(rdev->bios);
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 }
 
 int rs400_init(struct radeon_device *rdev)
diff --git a/drivers/gpu/drm/radeon/rs600.c b/drivers/gpu/drm/radeon/rs600.c
index 88c8e91..5e290cd 100644
--- a/drivers/gpu/drm/radeon/rs600.c
+++ b/drivers/gpu/drm/radeon/rs600.c
@@ -1094,6 +1094,7 @@ void rs600_fini(struct radeon_device *rdev)
 	radeon_atombios_fini(rdev);
 	kfree(rdev->bios);
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 }
 
 int rs600_init(struct radeon_device *rdev)
diff --git a/drivers/gpu/drm/radeon/rs690.c b/drivers/gpu/drm/radeon/rs690.c
index 016eb49..7692bc6 100644
--- a/drivers/gpu/drm/radeon/rs690.c
+++ b/drivers/gpu/drm/radeon/rs690.c
@@ -805,6 +805,7 @@ void rs690_fini(struct radeon_device *rdev)
 	radeon_atombios_fini(rdev);
 	kfree(rdev->bios);
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 }
 
 int rs690_init(struct radeon_device *rdev)
diff --git a/drivers/gpu/drm/radeon/rv515.c b/drivers/gpu/drm/radeon/rv515.c
index 1b4dfb6..991e7d9 100644
--- a/drivers/gpu/drm/radeon/rv515.c
+++ b/drivers/gpu/drm/radeon/rv515.c
@@ -599,6 +599,7 @@ void rv515_fini(struct radeon_device *rdev)
 	radeon_atombios_fini(rdev);
 	kfree(rdev->bios);
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 }
 
 int rv515_init(struct radeon_device *rdev)
diff --git a/drivers/gpu/drm/radeon/rv770.c b/drivers/gpu/drm/radeon/rv770.c
index 7d4b0bf..518dff6 100644
--- a/drivers/gpu/drm/radeon/rv770.c
+++ b/drivers/gpu/drm/radeon/rv770.c
@@ -2015,6 +2015,7 @@ void rv770_fini(struct radeon_device *rdev)
 	radeon_atombios_fini(rdev);
 	kfree(rdev->bios);
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 }
 
 static void rv770_pcie_gen2_enable(struct radeon_device *rdev)
diff --git a/drivers/gpu/drm/radeon/si.c b/drivers/gpu/drm/radeon/si.c
index 4681ff2..db28388 100644
--- a/drivers/gpu/drm/radeon/si.c
+++ b/drivers/gpu/drm/radeon/si.c
@@ -6950,6 +6950,7 @@ void si_fini(struct radeon_device *rdev)
 	radeon_atombios_fini(rdev);
 	kfree(rdev->bios);
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 }
 
 /**
-- 
2.43.0

