Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB50606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 08:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rz1PfZlO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B2E6C1131B3;
	Fri, 11 Dec 2026 08:00:50 +0000 (UTC)
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com
 [209.85.218.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B598D10E35B
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 23:42:26 +0000 (UTC)
Received: by mail-ej1-f52.google.com with SMTP id
 a640c23a62f3a-c55725f83eeso57381466b.0
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 15:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796946145; x=1797550945; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5F9AkiJurK56vYFf2WTfPzhqVh50F9LiVmm3KRDOrDs=;
 b=Rz1PfZlOCcO7s4wuCCoCGlpCm0rvdDWBlbzDOxmMXg/wXrhzHiC3ZTv75ZPCEPZRlW
 7yLXfrmZ+ij7tF2yyYfgy8xDPCHOUBa0nEnllh0EyZo1yroqWs8S56wGj0WFu/ow310b
 Ns8zjeBr51qahcdlVOwwV63qXplGCJK3+WsMSC9vUauF1q+OuLU+xN75f8edcJeMhSSr
 yg8j3IyRcm3cIsF2Kzqc+EeyLMc8pTWBj2pSwl0REmlz3S6Mzxu7YwMbAHF/HTcmzETb
 RR1n66ZZ6k9G40/2eujbL7+CaHriR6LIrnU20aZsBsAaqqjpM44mB1kmxROEer9B9ifa
 PNlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796946145; x=1797550945;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5F9AkiJurK56vYFf2WTfPzhqVh50F9LiVmm3KRDOrDs=;
 b=ngFbwqclvjETFxiF0TLNnag1/76MaaAD4zy0MYJaNrvBkEP030ht/Mk9YVxUdQNaSN
 PNfVzBLwMTMQTSJcS968egEIikDtJs97j7pr6z0RAhMWdoL0BVOrKqTLibW4JUFNgriF
 iCRbG766kCmzgKaa0c4dPb38vGa485d9c99g/q+juD5GEZtMW+9gUvd2oHPkSDDhDiwf
 4r0heifB8NV9Z0iGwWcaqEOEODYJNf+IJJIyv70rJSXVdcvUB1wNwtxWt5K1TFzHHZ6w
 WRbzz8Ok2cpHo7c6dpO1cUrqakSXlYUdgMG98/xgScRpqmVSA9I4Eo1/Q+kDCxMVyzXW
 FN+A==
X-Gm-Message-State: AB4q+uEdb3KwsBVt7QIoTHcklNoARRaGtPfO3/Qqpy8GBLWWALnuIHBQ
 0zzl2sW9b9ixGmyN930J2iXBAG4Bkq067REriTaOzGW7+q2OJTYO1421v08DVMS0
X-Gm-Gg: AZFdTZeg8KKfJnHp3TnzQS16mfE7fmhsQXTeIH/gnxH/U5qVI8hvcSfx5rPuhe87PsI
 v9MBsnxpVkzW2+IUr1U5j4QgxOXRmqI0VqRpJLW7zz52WzyeX2HOAZ+XTZg538nhg9Rku8eRbrq
 l2ysCHIb14KlvNIDBzicUPnilCSldFKOIjonrUvMP9IZ14TljkGpcBNVH0VgaPh/KyOQq/XtBN/
 SNrmQy/wOsnLvnCR4kCmhZ3o0uvj/M635dZBzTXC2Fa4BSKCDkATb9Z3EJV/3PVIhJufXJuRr1i
 SzUaljBGwI1QZei6OxtnyUkgLff8F9VuahQRGD7nsXxFiHmEAQQ6XJRDQRtBjoh4xHtRzDLe2QU
 yVV7gXmJN+z16BiepTODiDPdVTkk3/AV6kLHc8AH5EwL1oMrYYunz+vUZGC7pHZhKA9ljHQyOG3
 51ghAKy18ishYN0TCEDl/yYufvejBkpKfRdgMgekRLl+DKttrV/z86cFZ5LnqV85a4s7yWKVUIg
 pzNP0a1MLP4LxMYcxNj5SBqCmip329r5QrdHG1BW62sPW9X3uUJ6fQ+pFbCL/Z+wxjQKHSKdQKZ
 kDVJLau2sp/3aN8ceRhemV9UBwbPBIklkMHavD4AmRiFmQAPeXgPr3tm29xwrVtfuUXSLpwO/oW
 oCHvo0S4udNpWOWGddL8W
X-Received: by 2002:a17:907:948b:b0:c1f:983f:d8a with SMTP id
 a640c23a62f3a-c55d11832c2mr42588766b.24.1796946144772; 
 Thu, 10 Dec 2026 15:42:24 -0800 (PST)
Received: from localhost.localdomain (133-115-20-31.ftth.glasoperator.nl.
 [31.20.115.133]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d099270dsm24179766b.46.2026.12.10.15.42.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:42:24 -0800 (PST)
From: Robin van Westrenen <tribbin@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: Robin van Westrenen <tribbin@gmail.com>,
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH] drm/amd/display: keep the lowest UCLK unused when a debug bit
 is set
Date: Fri, 11 Dec 2026 00:42:23 +0100
Message-ID: <20261210234223.20138-1-tribbin@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 11 Dec 2026 08:00:44 +0000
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

A short blank cannot finish the full DRAM clock change required to enter
or leave the lowest UCLK level.

Moves between the higher levels are not that change. DCN3 has a single
p-state flag for all levels, so a blank that fits only the fast path
still allows the slow level. The dummy p-state table gives that level a
38 us latency. Replacing it with the real SOC latency makes p-state
switching unsupported, and dcn3_update_clocks() then pins UCLK at the
top of the table. Leave the dummy entry unchanged.

On one Navi 21 with one 3440x1440 panel, the 165 Hz blank is about
168 us. The full DRAM watermark was 412.7 us and does not fit. The dummy
entry in use was 38 us and does fit, so the stock driver also runs this
mode at 96 MHz. While UCLK was idle at 1124 MHz and about 38 W, the live
state still had dramclk_khz at 96000 and both p-state support flags
clear. With those flags clear, the stock function sends the top of the
table.

DC_DISABLE_LOWEST_UCLK (amdgpu.dcdebugmask=0x400000) raises every UCLK
hard-min below clock-table entry 1 to that entry. It does not look at
the blank. Entry 0 is the full DRAM change and the table is in DPM
order. A request already at or above entry 1 is sent unchanged,
including the path that pins UCLK at the top. The bit is clear by
default, and with it clear the number sent is unchanged. Other DCN
versions ignore the bit.

With the bit clear, idle still uses 96 MHz at about 16 W, and a GPU load
reaches 1124 MHz and returns to 96 MHz. With the bit set, at 165 Hz,
idle stays at 456 MHz and about 23 W, and a load reaches 1124 MHz and
returns to 456 MHz.

Signed-off-by: Robin van Westrenen <tribbin@gmail.com>
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c |  3 +
 .../display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c  | 58 ++++++++++++++-----
 drivers/gpu/drm/amd/display/dc/dc.h           |  1 +
 drivers/gpu/drm/amd/include/amd_shared.h      |  6 ++
 4 files changed, 54 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index f3fe64288..47d9e4b60 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -793,6 +793,9 @@ static int amdgpu_dm_init(struct amdgpu_device *adev)
 	if (amdgpu_dc_debug_mask & DC_SKIP_DETECTION_LT)
 		adev->dm.dc->debug.skip_detection_link_training = true;
 
+	if (amdgpu_dc_debug_mask & DC_DISABLE_LOWEST_UCLK)
+		adev->dm.dc->debug.disable_lowest_uclk = true;
+
 	adev->dm.dc->debug.visual_confirm = amdgpu_dc_visual_confirm;
 
 	/* TODO: Remove after DP2 receiver gets proper support of Cable ID feature */
diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
index 80bdaf762..e7bea584e 100644
--- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
+++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
@@ -190,6 +190,35 @@ static int dcn30_get_vco_frequency_from_reg(struct clk_mgr_internal *clk_mgr)
 	return dc_fixpt_floor(pll_req);
 }
 
+static unsigned int dcn3_uclk_min_mhz(struct clk_mgr *clk_mgr_base,
+			unsigned int requested_mhz)
+{
+	struct dc *dc = clk_mgr_base->ctx->dc;
+	struct clk_bw_params *bw = clk_mgr_base->bw_params;
+	unsigned int floor;
+
+	if (!dc || !dc->debug.disable_lowest_uclk)
+		return requested_mhz;
+
+	if (!bw || bw->clk_table.num_entries < 2)
+		return requested_mhz;
+
+	/* entry 0 is the full DRAM clock change; the table is in DPM order */
+	floor = bw->clk_table.entries[1].memclk_mhz;
+	if (!floor || requested_mhz >= floor)
+		return requested_mhz;
+
+	return floor;
+}
+
+static void dcn3_send_uclk_hard_min(struct clk_mgr *clk_mgr_base,
+			struct clk_mgr_internal *clk_mgr, unsigned int requested_mhz)
+{
+	uint16_t mhz = (uint16_t)dcn3_uclk_min_mhz(clk_mgr_base, requested_mhz);
+
+	dcn30_smu_set_hard_min_by_freq(clk_mgr, PPCLK_UCLK, mhz);
+}
+
 static void dcn3_update_clocks(struct clk_mgr *clk_mgr_base,
 			struct dc_state *context,
 			bool safe_to_lower)
@@ -269,12 +298,12 @@ static void dcn3_update_clocks(struct clk_mgr *clk_mgr_base,
 		if (!clk_mgr_base->clks.p_state_change_support) {
 			if (dc->clk_mgr->dc_mode_softmax_enabled &&
 				new_clocks->dramclk_khz <= (int)(dc->clk_mgr->bw_params->dc_mode_softmax_memclk * 1000))
-				dcn30_smu_set_hard_min_by_freq(clk_mgr, PPCLK_UCLK,
-					(uint16_t)dc->clk_mgr->bw_params->dc_mode_softmax_memclk);
+				dcn3_send_uclk_hard_min(clk_mgr_base, clk_mgr,
+						dc->clk_mgr->bw_params->dc_mode_softmax_memclk);
 			else
-				dcn30_smu_set_hard_min_by_freq(clk_mgr, PPCLK_UCLK,
-					(uint16_t)clk_mgr_base->bw_params->clk_table.entries[
-						clk_mgr_base->bw_params->clk_table.num_entries - 1].memclk_mhz);
+				dcn3_send_uclk_hard_min(clk_mgr_base, clk_mgr,
+						clk_mgr_base->bw_params->clk_table.entries[
+							clk_mgr_base->bw_params->clk_table.num_entries - 1].memclk_mhz);
 		}
 	}
 
@@ -287,7 +316,8 @@ static void dcn3_update_clocks(struct clk_mgr *clk_mgr_base,
 	/* set UCLK to requested value if P-State switching is supported, or to re-enable P-State switching */
 	if (clk_mgr_base->clks.p_state_change_support &&
 			(update_uclk || !clk_mgr_base->clks.prev_p_state_change_support))
-		dcn30_smu_set_hard_min_by_freq(clk_mgr, PPCLK_UCLK, (uint16_t)khz_to_mhz_ceil(clk_mgr_base->clks.dramclk_khz));
+		dcn3_send_uclk_hard_min(clk_mgr_base, clk_mgr,
+				khz_to_mhz_ceil(clk_mgr_base->clks.dramclk_khz));
 
 	if (should_set_clock(safe_to_lower, new_clocks->dppclk_khz, clk_mgr_base->clks.dppclk_khz)) {
 		if (clk_mgr_base->clks.dppclk_khz > new_clocks->dppclk_khz)
@@ -368,15 +398,15 @@ static void dcn3_set_hard_min_memclk(struct clk_mgr *clk_mgr_base, bool current_
 
 	if (current_mode) {
 		if (clk_mgr_base->clks.p_state_change_support)
-			dcn30_smu_set_hard_min_by_freq(clk_mgr, PPCLK_UCLK,
-					(uint16_t)khz_to_mhz_ceil(clk_mgr_base->clks.dramclk_khz));
+			dcn3_send_uclk_hard_min(clk_mgr_base, clk_mgr,
+					khz_to_mhz_ceil(clk_mgr_base->clks.dramclk_khz));
 		else
-			dcn30_smu_set_hard_min_by_freq(clk_mgr, PPCLK_UCLK,
-					(uint16_t)clk_mgr_base->bw_params->clk_table.entries[
-							clk_mgr_base->bw_params->clk_table.num_entries - 1].memclk_mhz);
+			dcn3_send_uclk_hard_min(clk_mgr_base, clk_mgr,
+					clk_mgr_base->bw_params->clk_table.entries[
+						clk_mgr_base->bw_params->clk_table.num_entries - 1].memclk_mhz);
 	} else {
-		dcn30_smu_set_hard_min_by_freq(clk_mgr, PPCLK_UCLK,
-				(uint16_t)clk_mgr_base->bw_params->clk_table.entries[0].memclk_mhz);
+		dcn3_send_uclk_hard_min(clk_mgr_base, clk_mgr,
+				clk_mgr_base->bw_params->clk_table.entries[0].memclk_mhz);
 	}
 }
 
@@ -408,7 +438,7 @@ static void dcn3_set_min_memclk(struct clk_mgr *clk_mgr_base, unsigned int memcl
 
 	if (!clk_mgr->smu_present)
 		return;
-	dcn30_smu_set_hard_min_by_freq(clk_mgr, PPCLK_UCLK, (uint16_t)memclk_mhz);
+	dcn3_send_uclk_hard_min(clk_mgr_base, clk_mgr, memclk_mhz);
 }
 
 /* Get current memclk states, update bounding box */
diff --git a/drivers/gpu/drm/amd/display/dc/dc.h b/drivers/gpu/drm/amd/display/dc/dc.h
index d30cb747d..385fcd4a2 100644
--- a/drivers/gpu/drm/amd/display/dc/dc.h
+++ b/drivers/gpu/drm/amd/display/dc/dc.h
@@ -1247,6 +1247,7 @@ struct dc_debug_options {
 	uint32_t fixed_vs_aux_delay_config_wa;
 	bool force_disable_subvp;
 	bool force_subvp_mclk_switch;
+	bool disable_lowest_uclk;
 	bool allow_sw_cursor_fallback;
 	unsigned int force_subvp_num_ways;
 	unsigned int force_mall_ss_num_ways;
diff --git a/drivers/gpu/drm/amd/include/amd_shared.h b/drivers/gpu/drm/amd/include/amd_shared.h
index db24bacb8..37d27756e 100644
--- a/drivers/gpu/drm/amd/include/amd_shared.h
+++ b/drivers/gpu/drm/amd/include/amd_shared.h
@@ -418,6 +418,12 @@ enum DC_DEBUG_MASK {
 	 * @DC_SKIP_DETECTION_LT: (0x200000) If set, skip detection link training
 	 */
 	DC_SKIP_DETECTION_LT = 0x200000,
+
+	/**
+	 * @DC_DISABLE_LOWEST_UCLK: (0x400000) If set, do not use the lowest
+	 * UCLK level.
+	 */
+	DC_DISABLE_LOWEST_UCLK = 0x400000,
 };
 
 enum amd_dpm_forced_level;

base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
-- 
2.47.3

