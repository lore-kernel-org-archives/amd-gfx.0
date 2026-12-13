Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32065606A32C
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:55:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=thundermail.com header.i=@thundermail.com header.a=ed25519-sha256 header.s=2025nov03e header.b=Zk3DedXL;
	dkim=pass (2048-bit key, unprotected) header.d=thundermail.com header.i=@thundermail.com header.a=rsa-sha256 header.s=2025nov03r header.b=CmH5D973
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A951410E7D5;
	Mon, 14 Dec 2026 13:55:20 +0000 (UTC)
Authentication-Results: gabe.freedesktop.org;
	dkim=permerror (0-bit key) header.d=thundermail.com header.i=@thundermail.com header.b="Zk3DedXL";
	dkim=temperror (0-bit key) header.d=thundermail.com header.i=@thundermail.com header.b="CmH5D973";
	dkim-atps=neutral
X-Greylist: delayed 428 seconds by postgrey-1.36 at gabe;
 Mon, 14 Dec 2026 00:01:03 UTC
Received: from mail.thundermail.com (smtp003.thundermail.com [5.60.96.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 15B8310E0D6
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 00:01:02 +0000 (UTC)
DKIM-Signature: v=1; a=ed25519-sha256; s=2025nov03e; d=thundermail.com;
 c=relaxed/relaxed; r=y; 
 h=Message-ID:Date:Subject:To:From; t=1797206033; bh=WgEGH4X++lKr19UOuj4ZWOU
 LpPB2R1dQhnQ7I6aLc/0=; b=Zk3DedXLrGgj0l9+H6VwShPVp8adZ8lXQDLzUHfCSiapUbr+vg
 X9lQYDv6pcUslXoRpf96meDa0Se6nTghpkAg==;
DKIM-Signature: v=1; a=rsa-sha256; s=2025nov03r; d=thundermail.com;
 c=relaxed/relaxed; r=y; 
 h=Message-ID:Date:Subject:To:From; t=1797206033; bh=WgEGH4X++lKr19UOuj4ZWOU
 LpPB2R1dQhnQ7I6aLc/0=; b=CmH5D973QJh5ZTnDJfaoat820M070rPXsH5HyCqYYGBckCHMIh
 5Saw/0FaQ8gOyy/y1EYmF90woCywIJdIeJUsAnV3d7qSGciku1qVwZ1d8t0tat04xZZvByH5kxY
 t544n+6ese2mj3s1nw2xAoiObd8n6qEvA8ZaWV2g82Xh02sxhqNzHdX548lpFzW+SqXh3W5C9dI
 oXtewotbMeuWvUxhkbfErg6UFdAbiidv0pUKOFta4OtP3/BKyqPUwPhHt9Kl+EtBt5okBtfZGBC
 uBoeF06G1ricefAIjMJYrC87C/MRvOsM/5pVRQJOZ11Rh4+pd001XxwfYsoWT5OfYdg==;
From: Gregory Pappas <gregorypappas@thundermail.com>
To: amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, christian.koenig@amd.com,
 mario.limonciello@amd.com
Subject: [PATCH] drm/amdgpu/gfx11: increase RLC_PG_DELAY_3 on GC 11.5
Date: Sun, 13 Dec 2026 17:53:51 -0600
Message-ID: <20261213235351.76627-1-gregorypappas@thundermail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 13:55:19 +0000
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

GC 11.5 APUs currently reuse RLC_PG_DELAY_3_DEFAULT_GC_11_0_1 (0x1388)
in gfx_v11_cntl_power_gating(). On bursty GPU workloads, this causes
gfxclk to drop by ~300-480 MHz and increases GPU execution time by
~15-40% (tested on GC 11.5.1 and GC 11.5.2).

Set RLC_PG_DELAY_3 to 0xffffffff for GC 11.5.x to match the Windows
driver. This eliminates the slowdown while keeping power gating active
on longer idle periods and leaving idle and light-workload power
unchanged.

Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6293
Signed-off-by: Gregory Pappas <gregorypappas@thundermail.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index 16602d0..eac582e 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -56,6 +56,7 @@
 
 #define RLCG_UCODE_LOADING_START_ADDRESS	0x00002000L
 #define RLC_PG_DELAY_3_DEFAULT_GC_11_0_1	0x1388
+#define RLC_PG_DELAY_3_DEFAULT_GC_11_5_0	0xffffffff
 
 #define regCGTT_WD_CLK_CTRL		0x5086
 #define regCGTT_WD_CLK_CTRL_BASE_IDX	1
@@ -5832,15 +5833,17 @@ static void gfx_v11_cntl_power_gating(struct amdgpu_device *adev, bool enable)
 		switch (amdgpu_ip_version(adev, GC_HWIP, 0)) {
 		case IP_VERSION(11, 0, 1):
 		case IP_VERSION(11, 0, 4):
+		case IP_VERSION(11, 7, 0):
+		case IP_VERSION(11, 7, 1):
+			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_0_1);
+			break;
 		case IP_VERSION(11, 5, 0):
 		case IP_VERSION(11, 5, 1):
 		case IP_VERSION(11, 5, 2):
 		case IP_VERSION(11, 5, 3):
-	        case IP_VERSION(11, 5, 4):
+		case IP_VERSION(11, 5, 4):
 		case IP_VERSION(11, 5, 6):
-		case IP_VERSION(11, 7, 0):
-		case IP_VERSION(11, 7, 1):
-			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_0_1);
+			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_5_0);
 			break;
 		default:
 			break;
-- 
2.56.1
