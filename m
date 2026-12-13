Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A90606A33E
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 22:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oDNpc7AD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 76A4E10F2A2;
	Sun, 13 Dec 2026 22:08:38 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D164F10F2AF
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 22:08:31 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bc287e4799so27442725e9.3
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 14:08:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797199710; x=1797804510; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EkLVnnftcIrKQCxk34RzUCYZPTqTIIWrbjcEh5rG+co=;
 b=oDNpc7ADeC/p54sQ2XoM1Z3AWV7xDmSjaWPJpXKFCde5ZgFtJiFZ8LhvQC37mZlhZ4
 bMW+Mzt47VMhShjRvRrD+70Aw6+aCln6zXosM4x75L9eW7tgJTIMRYOhhb+PrRokCK8c
 /bEqZqGZSHLlut9o4V9A3bzQ1QnLFWYB7mEYU5UgZ8/46NgCeW7PAgQi3M6+cCBRuuQQ
 NoK8Y98MqkuoiAhhyCgfSEdgu/hUR2ke8i84ZacdQly6JtkDr7Hj952+7RgTpYGnLH5S
 5GIW86bzK3RRnZWypoFeDepZdS8ugx1my3F0EeYPmtr/inxpGrGAlKCC4wT/oCMLBfgw
 PuHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797199710; x=1797804510;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=EkLVnnftcIrKQCxk34RzUCYZPTqTIIWrbjcEh5rG+co=;
 b=Q/RVSUWbSLVzlLCFEUjzSMuuWrVaP6MFb5Xf+ojB2UKGyVo0DkUGrRSFscj++ompiJ
 Kj65+p/lwK3o0I5us/tQtPH+GL2w+8n+LqpmzQB84qmooNqKjE+14R7zA3kDZccgi4yX
 J4g/gSZ2x5ekah3YQ+NP/mEO6+ujpr6oKlJk2tg44ZU8Kyg1N2EctL4dMNwim02q+izT
 KcinepGA9aq5Z19t4+TZI+ElQkusLBYrUq8glR/gWOMai2M8+Ll0dRsTItcoIEVfLypE
 MzKO4pJogoIFa7gl3ZxDWz1AJf4WDTx7vt4PyR1olgxO8zQ7EaHenv62OyGQPx9+47bh
 l8Ug==
X-Gm-Message-State: APuU4Z80k+mPGXVE5+havIflRA5v0N1eL2zncF0MrCjWwum/Ni0xdRt6
 1gDSAeYVPHDCqoFTgWqgeobZqADms7fHh7mHVLH6VY2pR+ozWNY4sEF6Sc6TnSI=
X-Gm-Gg: AZFdTZf6fvVFbWZKVkobzF4Y1vqGVrysUsNspUy5qRhiI8klmugmLpVT3J5DT50BmSa
 XaAYtyKxuC53BBfwihMJTLv2k9iY8eGCNlpZUgLC0NwziWoriIAWNFZP28D591a9G95AjA4+3sV
 hCNfHfemIVaA00uALZ/eHM5AMduyYJgiI8Tz5heOnqGDTjbz+abUWcxy03Qhu+8374KboA1oL1Z
 SIStesuZI4WIMYonmm622fVatDoUgyQmrpkPF8DZRrFwFsLBGHtCd8IYTUNbYjR7X+qa5mm3v8f
 Tp80dtcsX70O5RJ6GOgOsSDpkHp5V8YbEsA3KKbmaxifQV9RRJ5sotDyQa3Bxg+XxGAX5hNXxWu
 B6z1jZ7NOfjhpJ84Gkh3rSDIMRBlCLGGDtl5dZtAgo+1ZIiUzkcqXGISGbUNcaD6Phb1wMZiyYD
 V2+stNxjFFRv3SPtCGzJjt6QIIE8ve+Bu4HeK/7K0h4tEen919lr7CsiPD1v14vekYP5qcG/9Zo
 j2rxUr/Jzgn6BheWvq/8VyJJUOOV3J0sN3RkZnQrmE15Xb1iLqyjQ1YAIZLtVu4Ki0D9MKzlD8h
 HrBFPmxNXfWQxC2VRa5rD8cq9gmH3dqywbHWIGo1REq5RKU4vBe7K/9JJ/NcIjLwN1TxG09w25G
 CLabdZVBl2varkjZQlPTacF1G
X-Received: by 2002:a05:600c:b8d:b0:4bc:2f0e:b8 with SMTP id
 5b1f17b1804b1-4bc36785d6fmr87240145e9.0.1797199710070; 
 Sun, 13 Dec 2026 14:08:30 -0800 (PST)
Received: from sylvain-imac101..
 (2a02-842b-2200-1001-54c1-e7b9-dd3f-25f8.rev.sfr.net.
 [2a02:842b:2200:1001:54c1:e7b9:dd3f:25f8])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a4c5fa8sm191550265e9.13.2026.12.13.14.08.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 14:08:29 -0800 (PST)
From: Xavier Payn <xavier.payn@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com
Subject: [PATCH v2] drm/radeon: fix garbled LVDS panel on iMac10, 1 (21.5-inch)
Date: Sun, 13 Dec 2026 23:08:07 +0100
Message-ID: <20261213220807.28046-1-xavier.payn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-267292@kernel.org>
References: <sashiko-outbox-267292@kernel.org>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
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
the panel's 8 bpc digital sink and FPDI framing) in
radeon_fixup_lvds_native_mode(), after the EDID has provided the real
panel mode.  The table pixel clock is what the LVDS transmitter setup
consumes, so this brings the transmitter and the CRTC back in sync.
The change is guarded by PCI identity (device 1002:9488 with subsystem
106b:00b6) plus the exact table format/content revisions and the
108 MHz placeholder pixel clock, and by the EDID having provided the
native 1920x1080@138500 mode, so no other board is affected; the ROM
itself is never flashed.

To make the in-RAM table write safe, record the allocated length of
the BIOS copy in a new radeon_device::bios_size field, set it at every
site that allocates rdev->bios and cleared wherever it is freed or
reset; the fixup validates the LVDS_Info table offset and size against
it before writing (atom_parse_data_header() itself performs no bounds
checking).  The write is further serialized against ATOMBIOS command
table execution (which reads ctx->bios under ctx->mutex from
atom_execute_table_locked()) by taking that same mutex, since the
radeon backlight device can issue tables concurrently with connector
probing.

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

Link: https://bugs.freedesktop.org/show_bug.cgi?id=88799
Link: https://gitlab.freedesktop.org/drm/amd/-/issues/580
Link: https://lists.freedesktop.org/archives/amd-gfx/2026-December/160289.html
Reported-by: Sashiko AI review <sashiko-bot@kernel.org>
Signed-off-by: Xavier Payn <xavier.payn@gmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Mario Kleiner <mario.kleiner.de@gmail.com>
Cc: Gilles Risch <gilles.risch@gmail.com>
Cc: amd-gfx@lists.freedesktop.org
---
 drivers/gpu/drm/radeon/cik.c               |  1 +
 drivers/gpu/drm/radeon/evergreen.c         |  1 +
 drivers/gpu/drm/radeon/ni.c                |  1 +
 drivers/gpu/drm/radeon/r100.c              |  1 +
 drivers/gpu/drm/radeon/r300.c              |  1 +
 drivers/gpu/drm/radeon/r420.c              |  1 +
 drivers/gpu/drm/radeon/r600.c              |  1 +
 drivers/gpu/drm/radeon/radeon.h            |  1 +
 drivers/gpu/drm/radeon/radeon_bios.c       | 13 ++++-
 drivers/gpu/drm/radeon/radeon_connectors.c | 58 ++++++++++++++++++++++
 drivers/gpu/drm/radeon/rs400.c             |  1 +
 drivers/gpu/drm/radeon/rs600.c             |  1 +
 drivers/gpu/drm/radeon/rs690.c             |  1 +
 drivers/gpu/drm/radeon/rv515.c             |  1 +
 drivers/gpu/drm/radeon/rv770.c             |  1 +
 drivers/gpu/drm/radeon/si.c                |  1 +
 16 files changed, 84 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/radeon/cik.c b/drivers/gpu/drm/radeon/cik.c
index 341441b..295b415 100644
--- a/drivers/gpu/drm/radeon/cik.c
+++ b/drivers/gpu/drm/radeon/cik.c
@@ -8718,6 +8718,7 @@ void cik_fini(struct radeon_device *rdev)
 	radeon_atombios_fini(rdev);
 	kfree(rdev->bios);
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 }
 
 void dce8_program_fmt(struct drm_encoder *encoder)
diff --git a/drivers/gpu/drm/radeon/evergreen.c b/drivers/gpu/drm/radeon/evergreen.c
index 66b786c..d60dba6 100644
--- a/drivers/gpu/drm/radeon/evergreen.c
+++ b/drivers/gpu/drm/radeon/evergreen.c
@@ -5322,6 +5322,7 @@ void evergreen_fini(struct radeon_device *rdev)
 	radeon_atombios_fini(rdev);
 	kfree(rdev->bios);
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 }
 
 void evergreen_pcie_gen2_enable(struct radeon_device *rdev)
diff --git a/drivers/gpu/drm/radeon/ni.c b/drivers/gpu/drm/radeon/ni.c
index 4cd89fd..28b29a5 100644
--- a/drivers/gpu/drm/radeon/ni.c
+++ b/drivers/gpu/drm/radeon/ni.c
@@ -2483,6 +2483,7 @@ void cayman_fini(struct radeon_device *rdev)
 	radeon_atombios_fini(rdev);
 	kfree(rdev->bios);
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 }
 
 /*
diff --git a/drivers/gpu/drm/radeon/r100.c b/drivers/gpu/drm/radeon/r100.c
index eea9b9a..36f17cd 100644
--- a/drivers/gpu/drm/radeon/r100.c
+++ b/drivers/gpu/drm/radeon/r100.c
@@ -4012,6 +4012,7 @@ void r100_fini(struct radeon_device *rdev)
 	radeon_atombios_fini(rdev);
 	kfree(rdev->bios);
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 }
 
 /*
diff --git a/drivers/gpu/drm/radeon/r300.c b/drivers/gpu/drm/radeon/r300.c
index b0c9970..9dec103 100644
--- a/drivers/gpu/drm/radeon/r300.c
+++ b/drivers/gpu/drm/radeon/r300.c
@@ -1497,6 +1497,7 @@ void r300_fini(struct radeon_device *rdev)
 	radeon_atombios_fini(rdev);
 	kfree(rdev->bios);
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 }
 
 int r300_init(struct radeon_device *rdev)
diff --git a/drivers/gpu/drm/radeon/r420.c b/drivers/gpu/drm/radeon/r420.c
index b3a747a..d10fa95 100644
--- a/drivers/gpu/drm/radeon/r420.c
+++ b/drivers/gpu/drm/radeon/r420.c
@@ -372,6 +372,7 @@ void r420_fini(struct radeon_device *rdev)
 	}
 	kfree(rdev->bios);
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 }
 
 int r420_init(struct radeon_device *rdev)
diff --git a/drivers/gpu/drm/radeon/r600.c b/drivers/gpu/drm/radeon/r600.c
index 98d075c..dda5874 100644
--- a/drivers/gpu/drm/radeon/r600.c
+++ b/drivers/gpu/drm/radeon/r600.c
@@ -3357,6 +3357,7 @@ void r600_fini(struct radeon_device *rdev)
 	radeon_atombios_fini(rdev);
 	kfree(rdev->bios);
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 }
 
 
diff --git a/drivers/gpu/drm/radeon/radeon.h b/drivers/gpu/drm/radeon/radeon.h
index e0a02b3..594bffb 100644
--- a/drivers/gpu/drm/radeon/radeon.h
+++ b/drivers/gpu/drm/radeon/radeon.h
@@ -2317,6 +2317,7 @@ struct radeon_device {
 	int				disp_priority;
 	/* BIOS */
 	uint8_t				*bios;
+size_t				bios_size;	/* allocated length of bios copy */
 	bool				is_atom_bios;
 	uint16_t			bios_header_start;
 	struct radeon_bo		*stolen_vga_memory;
diff --git a/drivers/gpu/drm/radeon/radeon_bios.c b/drivers/gpu/drm/radeon/radeon_bios.c
index ef2567f..df8d162 100644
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
@@ -228,6 +234,7 @@ static bool radeon_atrm_get_bios(struct radeon_device *rdev)
 		DRM_ERROR("Unable to allocate bios\n");
 		return false;
 	}
+	rdev->bios_size = size;
 
 	for (i = 0; i < size / ATRM_BIOS_PAGE; i++) {
 		ret = radeon_atrm_call(atrm_handle,
@@ -645,8 +652,10 @@ static bool radeon_acpi_vfct_bios(struct radeon_device *rdev)
 			rdev->bios = kmemdup(&vbios->VbiosContent,
 					     vhdr->ImageLength,
 					     GFP_KERNEL);
-			if (rdev->bios)
+			if (rdev->bios) {
+				rdev->bios_size = vhdr->ImageLength;
 				r = true;
+			}
 
 			goto out;
 		}
@@ -684,6 +693,7 @@ bool radeon_get_bios(struct radeon_device *rdev)
 	if (!r || rdev->bios == NULL) {
 		DRM_ERROR("Unable to locate a BIOS ROM\n");
 		rdev->bios = NULL;
+		rdev->bios_size = 0;
 		return false;
 	}
 	if (rdev->bios[0] != 0x55 || rdev->bios[1] != 0xaa) {
@@ -714,5 +724,6 @@ bool radeon_get_bios(struct radeon_device *rdev)
 free_bios:
 	kfree(rdev->bios);
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 	return false;
 }
diff --git a/drivers/gpu/drm/radeon/radeon_connectors.c b/drivers/gpu/drm/radeon/radeon_connectors.c
index b84b589..a08beb2 100644
--- a/drivers/gpu/drm/radeon/radeon_connectors.c
+++ b/drivers/gpu/drm/radeon/radeon_connectors.c
@@ -34,6 +34,7 @@
 #include "radeon_audio.h"
 #include "atom.h"
 
+#include <linux/pci.h>
 #include <linux/pm_runtime.h>
 #include <linux/vga_switcheroo.h>
 
@@ -774,6 +775,63 @@ static void radeon_fixup_lvds_native_mode(struct drm_encoder *encoder,
 		}
 	}
 
+	/*
+	 * iMac10,1 (21.5-inch, Late 2009): the ATOM LVDS panel table carries
+	 * a 108 MHz placeholder clock while the panel EDID requires 138.5 MHz
+	 * over dual-link LVDS.  Keeping the table clock at 108 MHz makes the
+	 * transmitter/DIG setup disagree with the programmed CRTC timing and
+	 * the internal panel shows a garbled tiled image (freedesktop bug
+	 * 88799).  Correct the driver's in-RAM copy of LCD_Info only; the ROM
+	 * is never flashed.
+	 *
+	 * The guard is based solely on PCI identity and table contents: the
+	 * device must be 1002:9488 with subsystem 106b:00b6, the EDID must
+	 * have provided the real 1920x1080@138500 mode, and the table must
+	 * be a v1.2 LCD_Info whose pixel clock is the 10800 placeholder.
+	 * Both known VBIOS revisions of this table are accepted
+	 * (ucLVDS_Misc 0x4d and 0x03).
+	 *
+	 * The table offset is validated against the allocated length of the
+	 * in-RAM BIOS copy (rdev->bios_size) before any write, and the
+	 * writes are serialized against ATOMBIOS command table execution
+	 * (which reads ctx->bios under ctx->mutex from
+	 * atom_execute_table_locked()) by taking that same mutex.
+	 */
+	{
+		struct radeon_device *rdev = connector->dev->dev_private;
+		struct atom_context *ctx = rdev->mode_info.atom_context;
+		u16 size, offset;
+		u8 frev, crev;
+		ATOM_LVDS_INFO_V12 *lcd;
+
+		if (rdev->pdev->device == 0x9488 &&
+		    rdev->pdev->subsystem_vendor == 0x106b &&
+		    rdev->pdev->subsystem_device == 0x00b6 &&
+		    native_mode->hdisplay == 1920 && native_mode->vdisplay == 1080 &&
+		    native_mode->clock == 138500 &&
+		    atom_parse_data_header(ctx,
+					   GetIndexIntoMasterTable(DATA, LVDS_Info),
+					   &size, &frev, &crev, &offset) &&
+		    frev == 1 && crev == 2 &&
+		    size >= sizeof(*lcd) &&
+		    offset + size <= rdev->bios_size) {
+			lcd = (ATOM_LVDS_INFO_V12 *)(rdev->bios + offset);
+
+			mutex_lock(&ctx->mutex);
+			if (le16_to_cpu(lcd->sLCDTiming.usPixClk) == 10800 &&
+			    (lcd->ucLVDS_Misc == 0x03 || lcd->ucLVDS_Misc == 0x4d)) {
+				lcd->sLCDTiming.usPixClk = cpu_to_le16(13850);
+				/* RGB888 and FPDI; preserve dual-link and
+				 * dithering bits (spread spectrum is tracked
+				 * separately in ucSS_Id and is not touched).
+				 */
+				lcd->ucLVDS_Misc |= 0x12;
+				DRM_INFO("iMac10,1 LVDS: ATOM panel clock 108000 -> 138500 kHz (RGB888/FPDI)\n");
+			}
+			mutex_unlock(&ctx->mutex);
+		}
+	}
+
 	if (!native_mode->clock) {
 		DRM_DEBUG_KMS("No LVDS native mode details, disabling RMX\n");
 		radeon_encoder->rmx_type = RMX_OFF;
diff --git a/drivers/gpu/drm/radeon/rs400.c b/drivers/gpu/drm/radeon/rs400.c
index a6f90ce..efca857 100644
--- a/drivers/gpu/drm/radeon/rs400.c
+++ b/drivers/gpu/drm/radeon/rs400.c
@@ -525,6 +525,7 @@ void rs400_fini(struct radeon_device *rdev)
 	radeon_atombios_fini(rdev);
 	kfree(rdev->bios);
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 }
 
 int rs400_init(struct radeon_device *rdev)
diff --git a/drivers/gpu/drm/radeon/rs600.c b/drivers/gpu/drm/radeon/rs600.c
index fa4cc2a..dddb625 100644
--- a/drivers/gpu/drm/radeon/rs600.c
+++ b/drivers/gpu/drm/radeon/rs600.c
@@ -1095,6 +1095,7 @@ void rs600_fini(struct radeon_device *rdev)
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
index 19a26d8..1f258ea 100644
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
index 312fe76..bd18124 100644
--- a/drivers/gpu/drm/radeon/si.c
+++ b/drivers/gpu/drm/radeon/si.c
@@ -6969,6 +6969,7 @@ void si_fini(struct radeon_device *rdev)
 	radeon_atombios_fini(rdev);
 	kfree(rdev->bios);
 	rdev->bios = NULL;
+	rdev->bios_size = 0;
 }
 
 /**
-- 
2.43.0

