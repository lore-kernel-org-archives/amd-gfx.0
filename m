Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA88A606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 21:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jMbn9Ncz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7996910F288;
	Sun, 13 Dec 2026 21:21:28 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA14310F288
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 21:21:22 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bc28257948so24301775e9.3
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 13:21:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797196881; x=1797801681; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=2lVKVl5VH3Dd8c/JfuZvnux0oIJevq7t5AbZo5dLbls=;
 b=jMbn9Nczllg6Ksy/+WG+xiHSD/GkQNV/j/AWcIsyyWK1V6lj8JUnyuMhu57QFKccdH
 f/VUMCw2yICTHPuRmifiauMNdp59knQX1yS7lygOj7Ij8ka2Uhgpl5SmHMX7Ue4YtpPV
 DgzCrSgBh0F4SDhWIRO0jtSDhex1B9J1mHX06kEtbmONJ+vgmkk5KLBsLWyLXDCeAtny
 //suC0WuyqT27qcR3kOG8lgfdQV8bzrp7NW/gGW13GahzvQ7uU16WWh8HluBLXa8vNQu
 No1LGs0xERUSiJXsmYtMO2XjQyed8JBHy7BZuL9tfxo12DAuYxgAklsCWLB+kXQZQTva
 Gp+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797196881; x=1797801681;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2lVKVl5VH3Dd8c/JfuZvnux0oIJevq7t5AbZo5dLbls=;
 b=sA/GhXQkAKxtHlSevxJr/qLxGyerrTXOxDHwu6gV/jBEgfUg6NmX6ZnYZ7DYDbBxNv
 Xp85p42bSmoiLibs2TwsyaiKajjVHdzDmBXQ0wce6RBTUwK15i5clBBWRvu6vEYo/yI/
 OZDWdVxc1q9Y9a/iUsWMFmJI4F38iCQkUy/ReB6PZmyxQOpSg2xEM7P8CWviei/DaLEF
 GqBijd/e4KInsql7ji3is8MYsZ0R9A/LIlrgh1wgyDsgTQLZoiMqjwjseWsx+vMqRotK
 2WmBzIZXZj1dGYwjP+LX9820MorqSbIhTAjHfghg4kBRTDNTII5tQelqP6XMTUWYlXBd
 ZHOw==
X-Gm-Message-State: APuU4Z8MmRp31j3Bv+MrYH4flauZKWxWopJ2ZQwOoX6qXw2N2Hcwrkby
 eAID+PrZOhvx4e0lP8JYQ0rH7cDJAAbmLFp63BA/l93cFA4DebU5zhw1iZnY
X-Gm-Gg: AZFdTZfLnKWK3sfPwvjS0RQCE337pSaLQQfZd2TP05Zn4lvLVYPvCEuOjgK6QuGKu6r
 lf14jcKPzE3BZWSLIlcnv9r1bSma8mwIDmF8TS488svI9ph1nA+4vUzlzBRImia4TIfs1hbRJ2B
 w4OIuBh79Gs0ZEYJvXCv4scc25CFe9Bx0Hgi8ym09iY3KIEvoSIpY8AQLfcntfQuI7txaLxf9q7
 wx1X6bMA7HwWgCgpWVY+rBUjmek//IgJCmm0el7GnpY9a5QgYAwdFpj9i8h9wLtv2KONvVCvfHM
 afvL93QTSGuOI7XJD3bzuBlaU/L8k8jg2YPWZcbTXbag8iok5BQyN0++BxAp+WQdKAY6MY0Ut12
 jkEKe3bYUKeXRhklRmyYTWLFcMt6D4/KN7ERMp2tQidt4hQ/LjuAhXR0QWFSn7pm4T+8kmDzg0u
 hGtClgz611xcHlx9Oh69ANxmi2PNdihrZHvOsPFXP2edkokAfdU4q1BXx38YS7RoowCEmKCWSRy
 ZEh3vJaZSKo/bOeoQr0ls3N5lVmjMNmjJK1akEGZ8sygy1mdrmQlWdZCE/gUlgjE2qjlpiYtS4o
 1nMZTFeWCQXEovUbv9u02Ft4FctJBpBE9UJLpT1kOPy4YlHi196qNeM2VJvolzb1yF2lIAeoO+P
 9WKAPdrOiQgPnRr0vrCjJx9mw
X-Received: by 2002:a05:600c:6995:b0:4bd:812a:585 with SMTP id
 5b1f17b1804b1-4bd812a0657mr28487285e9.5.1797196881103; 
 Sun, 13 Dec 2026 13:21:21 -0800 (PST)
Received: from sylvain-imac101..
 (2a02-842b-2200-1001-54c1-e7b9-dd3f-25f8.rev.sfr.net.
 [2a02:842b:2200:1001:54c1:e7b9:dd3f:25f8])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ba3e4sm228389175e9.15.2026.12.13.13.21.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 13:21:20 -0800 (PST)
From: Xavier Payn <xavier.payn@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, mario.kleiner.de@gmail.com,
 gilles.risch@gmail.com
Subject: [PATCH] drm/radeon: fix garbled LVDS panel on iMac10,1 (21.5-inch)
Date: Sun, 13 Dec 2026 22:21:03 +0100
Message-ID: <20261213212104.15959-1-xavier.payn@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The 21.5-inch Apple iMac10,1 (A1311, Mac-F2268CC8) uses a Mobility
Radeon HD 4670 (RV730, DCE3.2, subsystem 106b:00b6) with a 1920x1080
dual-link LVDS panel on UNIPHY2 link B.  The panel's ATOM LCD_Info
table (format 1, content revision 2) carries only a 1400x1050 @ 108 MHz
placeholder timing and does not set the LCDPANEL_CAP_READ_EDID
capability, while the panel's real EDID (read correctly over the LVDS
DDC bus) specifies a 138.5 MHz dual-link mode.

radeon therefore ends up with a native_mode whose clock (108 MHz,
single-link range) disagrees with the mode actually selected from the
EDID (138.5 MHz, requiring both link halves).  The transmitter/DIG
programming then does not match the programmed CRTC timing, and the
internal panel displays a garbled, tiled image as soon as KMS takes
over.  nomodeset is the only workaround; the bug has been reported in
2015 and never resolved:

  https://bugs.freedesktop.org/show_bug.cgi?id=88799 (now drm/amd#580)

Fix it by correcting the driver's in-RAM copy of the LCD_Info table
(10800 -> 13850 in 10 kHz units, RGB888 + FPDI) in
radeon_fixup_lvds_native_mode(), after the EDID has provided the real
panel mode.  The change is guarded to this exact board (PCI device
1002:9488 with subsystem 106b:00b6, DMI-independent, plus the exact
table format/content revisions and placeholder pixel clock), so no
other board is affected; the ROM itself is never touched.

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
Signed-off-by: Xavier Payn <xavier.payn@gmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Mario Kleiner <mario.kleiner.de@gmail.com>
Cc: Gilles Risch <gilles.risch@gmail.com>
Cc: amd-gfx@lists.freedesktop.org
---
 drivers/gpu/drm/radeon/radeon_connectors.c | 36 ++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/drivers/gpu/drm/radeon/radeon_connectors.c b/drivers/gpu/drm/radeon/radeon_connectors.c
diff --git a/drivers/gpu/drm/radeon/radeon_connectors.c b/drivers/gpu/drm/radeon/radeon_connectors.c
index b84b589..fd91bca 100644
--- a/drivers/gpu/drm/radeon/radeon_connectors.c
+++ b/drivers/gpu/drm/radeon/radeon_connectors.c
@@ -34,6 +34,7 @@
 #include "radeon_audio.h"
 #include "atom.h"
 
+#include <linux/pci.h>
 #include <linux/pm_runtime.h>
 #include <linux/vga_switcheroo.h>
 
@@ -774,6 +775,42 @@ static void radeon_fixup_lvds_native_mode(struct drm_encoder *encoder,
 		}
 	}
 
+	/*
+	 * iMac10,1 (21.5-inch, Late 2009, Mac-F2268CC8): the ATOM LVDS panel
+	 * table carries a 108 MHz placeholder clock while the panel EDID
+	 * requires 138.5 MHz over dual-link LVDS. Keeping the table clock at
+	 * 108 MHz makes the transmitter/DIG setup disagree with the
+	 * programmed CRTC timing and the internal panel shows a garbled
+	 * tiled image (freedesktop bug 88799). Correct the driver's in-RAM
+	 * copy of LCD_Info only; the ROM is never flashed. Guarded to this
+	 * exact board; accepts both known VBIOS revisions of the table.
+	 */
+	{
+		struct radeon_device *rdev = connector->dev->dev_private;
+		u16 size, offset;
+		u8 frev, crev;
+		ATOM_LVDS_INFO_V12 *lcd;
+
+		if (rdev->pdev->device == 0x9488 &&
+		    rdev->pdev->subsystem_vendor == 0x106b &&
+		    rdev->pdev->subsystem_device == 0x00b6 &&
+		    native_mode->hdisplay == 1920 && native_mode->vdisplay == 1080 &&
+		    native_mode->clock == 138500 &&
+		    atom_parse_data_header(rdev->mode_info.atom_context,
+					   GetIndexIntoMasterTable(DATA, LVDS_Info),
+					   &size, &frev, &crev, &offset) &&
+		    frev == 1 && crev == 2 && size >= sizeof(*lcd)) {
+			lcd = (ATOM_LVDS_INFO_V12 *)(rdev->bios + offset);
+			if (le16_to_cpu(lcd->sLCDTiming.usPixClk) == 10800 &&
+			    (lcd->ucLVDS_Misc == 0x03 || lcd->ucLVDS_Misc == 0x4d)) {
+				lcd->sLCDTiming.usPixClk = cpu_to_le16(13850);
+				/* RGB888 and FPDI; preserve dual-link/dithering/SS. */
+				lcd->ucLVDS_Misc |= 0x12;
+				DRM_INFO("iMac10,1 LVDS: ATOM panel clock 108000 -> 138500 kHz (RGB888/FPDI)\n");
+			}
+		}
+	}
+
 	if (!native_mode->clock) {
 		DRM_DEBUG_KMS("No LVDS native mode details, disabling RMX\n");
 		radeon_encoder->rmx_type = RMX_OFF;

-- 
2.43.0

