Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D670606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:55:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=thundermail.com header.i=@thundermail.com header.a=ed25519-sha256 header.s=2025nov03e header.b=vL5lv7tB;
	dkim=pass (2048-bit key) header.d=thundermail.com header.i=@thundermail.com header.a=rsa-sha256 header.s=2025nov03r header.b=btyTZ/yb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8995C10F670;
	Mon, 14 Dec 2026 13:55:28 +0000 (UTC)
Authentication-Results: gabe.freedesktop.org;
	dkim=permerror (0-bit key) header.d=thundermail.com header.i=@thundermail.com header.b="vL5lv7tB";
	dkim=temperror (0-bit key) header.d=thundermail.com header.i=@thundermail.com header.b="btyTZ/yb";
	dkim-atps=neutral
Received: from mail.thundermail.com (smtp002.thundermail.com [5.60.96.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA8D210E0F1
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 00:47:38 +0000 (UTC)
DKIM-Signature: v=1; a=ed25519-sha256; s=2025nov03e; d=thundermail.com;
 c=relaxed/relaxed; r=y; 
 h=Message-ID:Date:Subject:To:From; t=1797209252; bh=wt1MXTs9FtIKl9O6RBV/SDl
 fCvJmwozPWe0xEIM5K+0=; b=vL5lv7tBUpO0YEY+DQ166/jydKlqUiUSUPH3XQq4DiJSaXYnQi
 UcH7Xk4yGMjvp1Kk8pk7jCQd0CfEHzVFnqAQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=2025nov03r; d=thundermail.com;
 c=relaxed/relaxed; r=y; 
 h=Message-ID:Date:Subject:To:From; t=1797209252; bh=wt1MXTs9FtIKl9O6RBV/SDl
 fCvJmwozPWe0xEIM5K+0=; b=btyTZ/yb0NkTiVD+6fSDTVnMwA2pyVCcoi1rFVJHTAs5P6sF6i
 mn87fRxiyyKJZtj5orBAsadyI363YlcxezIwjbsgB18Z3e56GZK1rSd8T8jLIR+VLEpYY541YbK
 CuMauQYccsRhvbxpfmy7eJqIeANSTz/SlkFbTa+sJkFeMXhg5FRI52X713tpT7K5OJWd+q8dYx0
 Bw/UsXAOrqYITb9qGnTZrTJrW1WMMQiHN+lUrBMKik+V3gORlrj6am9fXwAMzSCVTszia+j8lIX
 /Zl0J9coFAjR4QNC1c5OAYGShkgYkqKB1pilI8qxphpm+HMei1sKjtYyiHyXdJpB3kg==;
From: Gregory Pappas <gregorypappas@thundermail.com>
To: amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, christian.koenig@amd.com,
 mario.limonciello@amd.com, Gregory Pappas <gregorypappas@thundermail.com>
Subject: [PATCH v2] drm/amdgpu/gfx11: increase RLC_PG_DELAY_3 on GC 11.5/11.7
Date: Sun, 13 Dec 2026 18:47:30 -0600
Message-ID: <20261214004730.111129-1-gregorypappas@thundermail.com>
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

GC 11.5/11.7 APUs currently reuse RLC_PG_DELAY_3_DEFAULT_GC_11_0_1
(0x1388) in gfx_v11_cntl_power_gating(). On bursty GPU workloads, this
causes gfxclk to drop by ~300-480 MHz and increases GPU execution time
by ~15-40% (tested on GC 11.5.1 and GC 11.5.2).

Set RLC_PG_DELAY_3 to 0xffffffff for GC 11.5/11.7 to match the Windows
driver. This eliminates the slowdown while keeping power gating active
on longer idle periods and leaving idle and light-workload power
unchanged.

Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6293
Signed-off-by: Gregory Pappas <gregorypappas@thundermail.com>
---
Changes in v2:
- Keep GC 11.7 in the GC 11.5 case (Mario Limonciello)

 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index 8a63c68..426ce57 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -56,6 +56,7 @@
 
 #define RLCG_UCODE_LOADING_START_ADDRESS	0x00002000L
 #define RLC_PG_DELAY_3_DEFAULT_GC_11_0_1	0x1388
+#define RLC_PG_DELAY_3_DEFAULT_GC_11_5_0	0xffffffff
 
 #define regCGTT_WD_CLK_CTRL		0x5086
 #define regCGTT_WD_CLK_CTRL_BASE_IDX	1
@@ -5708,6 +5709,8 @@ static void gfx_v11_cntl_power_gating(struct amdgpu_device *adev, bool enable)
 		switch (amdgpu_ip_version(adev, GC_HWIP, 0)) {
 		case IP_VERSION(11, 0, 1):
 		case IP_VERSION(11, 0, 4):
+			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_0_1);
+			break;
 		case IP_VERSION(11, 5, 0):
 		case IP_VERSION(11, 5, 1):
 		case IP_VERSION(11, 5, 2):
@@ -5716,7 +5719,7 @@ static void gfx_v11_cntl_power_gating(struct amdgpu_device *adev, bool enable)
 		case IP_VERSION(11, 5, 6):
 		case IP_VERSION(11, 7, 0):
 		case IP_VERSION(11, 7, 1):
-			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_0_1);
+			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_5_0);
 			break;
 		default:
 			break;
-- 
2.56.1

