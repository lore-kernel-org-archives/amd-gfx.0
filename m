Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E3C606A686
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 09:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0gq2qpy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0EF2810ED1A;
	Sat, 12 Dec 2026 09:32:30 +0000 (UTC)
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com
 [209.85.208.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4213710E77A
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 10:07:22 +0000 (UTC)
Received: by mail-ed1-f41.google.com with SMTP id
 4fb4d7f45d1cf-6bc48670261so862491a12.1
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 02:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796983640; x=1797588440; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=sNi3kee6QTmmBCDQtcWPX0PqdZLvpJmRxCbV5wB4gho=;
 b=e0gq2qpyKsmtwrWD1eUQjdzpjh9veZ8og6Bpg52nQ2kuqNOCzjb+RyMPMobXhQnZFt
 MT7S2pIYypRZKBXzeFvzVDIwvmONf20hEbti+8nAUVyrKbsHZVCTgZkzmzzp/1GaMuQe
 xNH9YxhxDglcT+qwk3RGKvlECym8rp8L8FD9CHniDOj1SPZpnUzvnAmCBwsPojm3Yejb
 xrjiatdpc3QOJG5dQerNP0GRW8MaRBRnduoc1EtBXKshEVamsybRq/J4KWiuiVxgPSWf
 AwdN0fbpy55hi4naiGXER7Z8pOlpJQblTEEVRtpW9t7jhEU96EnS5twBsP+GK9Mw/ppu
 Pd2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796983640; x=1797588440;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sNi3kee6QTmmBCDQtcWPX0PqdZLvpJmRxCbV5wB4gho=;
 b=XKytRaUpDRgy1QJLENKnQ+PFkegDsAzDkzHo5YCbZlPNklu41++k101BkRlmGPr8PF
 n5wsc3KAfEqupU7vUEX7qqFXnwwOaNAG7UehGZkIk9FkWqoi1uF16Hamf2WWQIVj2GFn
 YI+TBIgNGiUBgIS+5Dsn+BuS/nNhGEH6IxZzNqgWKnra0tOD/D4FgryNxmYguCZB0XmU
 u7QWQNRQYY8+DGZzB07bpssPLN60up6d7z1JCDgV7GkAC+Pj6ZwiCaeuRefhMmjtJmsB
 gP5SOlk1qvCJPkSinAMSLDgTgubdtQBUbK4HFm+S6/4a8/CnKjHFvKFWWWJcDkb0JctJ
 EmPw==
X-Gm-Message-State: AB4q+uGAg5qVEA8MB0FH/mppRIAgVTT03Aa0O2fLBsuHrtrbYnSX/RdP
 v+W+Y1Lmgn9zTk+adBPnapy7SZ/HlEfFiUiRVCy6l3riNuibXqnTPxR8cExgx9KG
X-Gm-Gg: AZFdTZcPvxXkFN45JD6o41qgNK8cbYSr/0AYqL4rEwn0yzEBqIbQwMJbGYUyKnusIbD
 5KACc6/iCnvokVvyG8vd70nKgNbLw6psNuTK4auz+2+58AVPkHo/wp1HcZou9Bt2JSYvZKDbTLs
 hoKE7vkW61+muDa6yEKHfQUV5El0OzWefiuKem7kSQ5bF8W6NSy/wVCLwS5BFWGsYXecL9OulXk
 33hAi7HP5KYxek5Y96EFxsFvUaGIz4jtN8NchS90kvdoLwVbOrB8aW4uEH6bcqkSrxOJZtkZaMo
 bQPw15JhMa0yol5dfTaGNDziDeXipgXiLF1iIuVWiNgTzp3jn4dSCxAwUj1br4+VqL5rj7B74AM
 DkeHIS2C/nOQbsR7Vr4ryjIIuvg0cZ1H47gFRXr8XirvnRSgWO/veXi3JhoExpVTnEUNwZxaBQv
 ITLVrAbdRhToL2C7Br4gLnbJwLCxv7vXbXb/ar2DQ1tauZp6RhsY6rIpJPSSDwenjw+EZynBsKA
 7+9jyKg/B2i0ICYIGwmP/kcPttqhK1+ALHKYlMost72r5w3rNg7wD9ZGpWROvdJCN/6Lgu31C1T
 BUzD0GKFM78Y4uJ59oB0eyBKnkiydSm/1R6pQVo9K8QmcC96hoBaFhfwrLAdQc7kUBzYa1tbB0T
 WWi78SIdi/ERwo4yjZBA6
X-Received: by 2002:a17:907:2d24:b0:c51:9b3f:454 with SMTP id
 a640c23a62f3a-c55d7ece0e9mr91616066b.18.1796983640401; 
 Fri, 11 Dec 2026 02:07:20 -0800 (PST)
Received: from localhost.localdomain (133-115-20-31.ftth.glasoperator.nl.
 [31.20.115.133]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d0bbf545sm65433066b.66.2026.12.11.02.07.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 02:07:20 -0800 (PST)
From: Robin van Westrenen <tribbin@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com,
 alexander.deucher@amd.com, Robin van Westrenen <tribbin@gmail.com>
Subject: [PATCH v2] drm/amd/display: keep the lowest UCLK unused when a debug
 bit is set
Date: Fri, 11 Dec 2026 11:05:18 +0100
Message-ID: <20261211100518.46785-1-tribbin@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 12 Dec 2026 09:32:28 +0000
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

Moves between the higher levels do not require a full DRAM clock
change. DCN3 has a single p-state flag for all levels, so a blank that
fits only the fast path still allows the slow level. The dummy p-state
table gives that level a 38 us latency. This patch does not touch that
table or the validation that uses it. It changes only the number sent
to the SMU.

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
Changes in v2:
- Reword the comment in dcn3_uclk_min_mhz() and the second paragraph of
  the commit message. The dummy p-state table rationale was inaccurate.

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
index 80bdaf762..b43091125 100644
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
+	/* the floor is the next level up; the table is in DPM order */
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

