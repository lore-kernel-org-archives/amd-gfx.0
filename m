Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F787606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 09:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=thundermail.com header.i=@thundermail.com header.a=ed25519-sha256 header.s=2025nov03e header.b=1j1O7yMD;
	dkim=pass (2048-bit key, unprotected) header.d=thundermail.com header.i=@thundermail.com header.a=rsa-sha256 header.s=2025nov03r header.b=xUVOJX0Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB8D7113505;
	Fri, 18 Dec 2026 09:09:30 +0000 (UTC)
Authentication-Results: gabe.freedesktop.org;
	dkim=permerror (0-bit key) header.d=thundermail.com header.i=@thundermail.com header.b="1j1O7yMD";
	dkim=temperror (0-bit key) header.d=thundermail.com header.i=@thundermail.com header.b="xUVOJX0Y";
	dkim-atps=neutral
Received: from mail.thundermail.com (smtp000.thundermail.com [5.60.96.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D24310F09B
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 21:54:15 +0000 (UTC)
DKIM-Signature: v=1; a=ed25519-sha256; s=2025nov03e; d=thundermail.com;
 c=relaxed/relaxed; r=y; 
 h=Message-ID:Date:Subject:To:From; t=1797544453; bh=qtsKhJfNOiqC5+Y1c+886/I
 L2zo/tmLuD4GiRY+spvo=; b=1j1O7yMDaFieYlcZBdvIVVmYbh8GlCiFPrPhXFtngyFWgJKqQo
 rXgFzdnqSU/Z6zD2KXQ8vrfE6NIhbWU2C9AA==;
DKIM-Signature: v=1; a=rsa-sha256; s=2025nov03r; d=thundermail.com;
 c=relaxed/relaxed; r=y; 
 h=Message-ID:Date:Subject:To:From; t=1797544453; bh=qtsKhJfNOiqC5+Y1c+886/I
 L2zo/tmLuD4GiRY+spvo=; b=xUVOJX0YjwHmDiMnoa1QG+g0ziuILU+kzO9NxLgmv8N/WzXMgT
 66OBM733Nl4KX510LpzC7POVVDoJjCWhXHXhLNoglsHk2vtZ4ZRIQGmwlvNHdL1VPfFURJl3aoE
 H09tiNp9mJOBZjKQ9vG5QOnFxjtergpschgs1ZGakvOjJG/An6yYF+WcPvIsrjt1WzL2O9PA1yR
 kglBKLCYOgNWh1m2vIGpXTzALtzyo+ojsEp/hRMAIwTw5T8ylFi6MFZg4TJ3dO6CU5TrLjGZvaA
 qM5i/aApeQSQYhZXS+WNUUze4X9eaWXtQtq5MA1CL0zHAcz0JrnKhsZeHcWKHsodp9w==;
From: Gregory Pappas <gregorypappas@thundermail.com>
To: amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, christian.koenig@amd.com,
 mario.limonciello@amd.com, kenneth.feng@amd.com,
 Gregory Pappas <gregorypappas@thundermail.com>
Subject: [PATCH v3] drm/amdgpu/gfx11: increase RLC_PG_DELAY_3 on GC 11.5/11.7
Date: Thu, 17 Dec 2026 15:54:11 -0600
Message-ID: <20261217215411.84438-1-gregorypappas@thundermail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 18 Dec 2026 09:08:53 +0000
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

GC 11.5/11.7 APUs currently reuse RLC_PG_DELAY_3_DEFAULT_GC_11_0_1
(0x1388) in gfx_v11_cntl_power_gating(). On bursty GPU workloads, this
causes gfxclk to drop by ~300-480 MHz and increases GPU execution time
by ~15-40% (tested on GC 11.5.1 and GC 11.5.2).

Update RLC_PG_DELAY_3 to match the Windows driver settings:
- 0xffffffff for GC 11.5.0, 11.5.1, 11.5.2, 11.5.3, and 11.5.6
- 0x1c20 for GC 11.5.4, 11.7.0, 11.7.1, and 11.7.2

This eliminates the slowdown while keeping power gating active on longer
idle periods and leaving idle and light-workload power unchanged.

Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6293
Signed-off-by: Gregory Pappas <gregorypappas@thundermail.com>
---
Changes in v3:
- Set GC 11.5.4, 11.7.0, 11.7.1, and 11.7.2 to 0x1c20 to match the Windows
  driver settings provided by Kenneth Feng (Mario Limonciello)
Changes in v2:
- Keep GC 11.7 in the GC 11.5 case (Mario Limonciello)

 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index da4e1cf9e..262f1c757 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -56,6 +56,8 @@
 
 #define RLCG_UCODE_LOADING_START_ADDRESS	0x00002000L
 #define RLC_PG_DELAY_3_DEFAULT_GC_11_0_1	0x1388
+#define RLC_PG_DELAY_3_DEFAULT_GC_11_5_0	0xffffffff
+#define RLC_PG_DELAY_3_DEFAULT_GC_11_5_4	0x1c20
 
 #define regCGTT_WD_CLK_CTRL		0x5086
 #define regCGTT_WD_CLK_CTRL_BASE_IDX	1
@@ -5826,15 +5828,20 @@ static void gfx_v11_cntl_power_gating(struct amdgpu_device *adev, bool enable)
 		switch (amdgpu_ip_version(adev, GC_HWIP, 0)) {
 		case IP_VERSION(11, 0, 1):
 		case IP_VERSION(11, 0, 4):
+			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_0_1);
+			break;
 		case IP_VERSION(11, 5, 0):
 		case IP_VERSION(11, 5, 1):
 		case IP_VERSION(11, 5, 2):
 		case IP_VERSION(11, 5, 3):
-	        case IP_VERSION(11, 5, 4):
 		case IP_VERSION(11, 5, 6):
+			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_5_0);
+			break;
+		case IP_VERSION(11, 5, 4):
 		case IP_VERSION(11, 7, 0):
 		case IP_VERSION(11, 7, 1):
-			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_0_1);
+		case IP_VERSION(11, 7, 2):
+			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_5_4);
 			break;
 		default:
 			break;
-- 
2.56.1
