Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B346B606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 14:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xAHP/GqH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4E4B110F6C0;
	Mon, 14 Dec 2026 14:38:26 +0000 (UTC)
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com
 [209.85.218.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03AFD10F6C0
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 14:38:20 +0000 (UTC)
Received: by mail-ej1-f52.google.com with SMTP id
 a640c23a62f3a-c553eed3da8so456065466b.1
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 06:38:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797259098; x=1797863898; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GQQCvZDOFsSZr27LzqLx2cieV7QcbM5K7AsI+PT57mo=;
 b=xAHP/GqHQ/ntHRRDNW4P4YvKFyYNt1sEDQDzxXA461LCG1IgxF3+txu7UxnvcGVCMb
 x1Tm550/HUmRyQxGd/fgrVfAg4WD/mPE++F2FhY+OCHS6H9rSgXQOTXrEm2CXQ70UgHb
 OFa1sxacIWE9/3U6o4Uko6kPN58hN5rBfa8nUwwHITHVSXUC8IEqrbe/sST/R8VPKIFY
 4WEbIraQW7+CDKZ9t42C6wijVlvZyRRuu2CYxmm9HbhWJm9nIK0N/JVtCDrE7moYQ7Kf
 rtuqETfsxq1fezDCtJCMKU3M94Bbs8MskMtQv8GbYECMy+q9RULNbscCkzLNoOtE/Q/1
 c9Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797259098; x=1797863898;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GQQCvZDOFsSZr27LzqLx2cieV7QcbM5K7AsI+PT57mo=;
 b=WoyX2vOmqgAec0DjDIJAgiYdB4cxMqUf+wpfUqHOQi72qaZhvs/OGo6jxlGf3goCfV
 b559FyTnuPuQPMT7zlQn/ejan1yVOxcD1Zsoyuoek8LiVuF4pMzTikY4YLLOOHS8MGhM
 wL4vvTtCn4EF53QiQVx+K/JWGw19UdEqFCmO7sdg0HwvEWyEpZjINTxp3RoGFzWrrXYf
 frX14GmGJ4SfpLOvC+xWch4qBneFeJA/88LkueUVm62qbdLmtMpy388zVGKacRBW9tVO
 /pguSyqR3sgDmTyoWEU3O852g5ZfuCArnXGlmIx76DqIfp73yPh8lhwnF2eedJN8gxrB
 t4/g==
X-Gm-Message-State: AB4q+uGM1SSVeGfuCyz6ZaULpH5JOK84Tx9RXV+Pf5PT6O3A/suz6wVj
 BjMJR4guIL9kSbEKPhvLjRc1sqYAcqV8yU7LzHOfZgmHyelt7bzR3yK9zBz11a4A
X-Gm-Gg: AZFdTZesOEbz0gZ+wVa1BuKf/XRwjFMlM9It9M8FSGztTbNStqMEzt8rZcx6kUTgW2Y
 2ol+k6hJo0H2WyHpJy813dEDIInM89cPg4VKQyhXhigRoNA2Z9o2WOmpN8CTmeXveFmzoQbWFZc
 703NjONWBLj5Bkv5cHGy6/Neqy0uJ5tFZf6z3cUALdithorglUWi5rFpeU+4K5/+WYwFDTw19B4
 deINvwjvxk+dLT3lAH/aW/g9JAqxXrs0LNb4MYswhaI2pqSa90xIpcQ5L0JpzuPlEdtnSUbrXNP
 MkJv5p6UQlBEEDVtkVz1bhpA4lMQi8BmIdwOIrhrS76m2fmgXS+c4dHxLdpRu2qrUHaS2WTp53H
 JCaArZg1rbgP164FqgyWenipd/5Ziz4ZMSz93QCQVJSIUX2cWKw4Ld84WARAVtK0yKUA1VjqcEd
 rwRY4vXhunGVAZeK2UMx+8SPZREaP2RCXuM6mj93gk2g4D05in+r74Grzx+11dDNsbO7a06Ys9o
 bXml52ZHGlV13V12hr4QK67sAvPTaFTz/d3HwjSvOzDfakIanB+DmII3uZX+Ym+UVANKzPa9S6Q
 QQHsnJZfjoEdv/eglcAolRaw8WlOxDaH8uEA8IQoWajh/CXpL8E+8KLEdACBLJb9HLtro6jfRvb
 yNoujkuK1ONWhkgRG
X-Received: by 2002:a17:907:2d22:b0:c55:7123:77e3 with SMTP id
 a640c23a62f3a-c55f39a4107mr419403166b.22.1797259097559; 
 Mon, 14 Dec 2026 06:38:17 -0800 (PST)
Received: from trixie.lab.pionet (133-115-20-31.ftth.glasoperator.nl.
 [31.20.115.133]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56017b68b5sm187419066b.51.2026.12.14.06.38.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 06:38:17 -0800 (PST)
From: Robin van Westrenen <tribbin@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: Robin van Westrenen <tribbin@gmail.com>, harry.wentland@amd.com,
 sunpeng.li@amd.com, siqueira@igalia.com, alexander.deucher@amd.com
Subject: [PATCH v4] drm/amd/display: keep the lowest UCLK unused when a debug
 bit is set
Date: Mon, 14 Dec 2026 15:38:16 +0100
Message-ID: <20261214143816.408793-1-tribbin@gmail.com>
X-Mailer: git-send-email 2.47.3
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

A short blank cannot finish the full DRAM clock change required to enter
or leave the lowest UCLK level.

When the blank is too short, natural p-state validation fails and the
driver falls back to firmware based vblank stretching. The dummy p-state
table gives that fallback a 38 us latency entry that fits the blank, and
dcn20_calculate_dlg_params() sets p_state_change_support whenever
firmware switching is active, so the stock driver still sends the low
request. This patch does not touch the dummy table, the fallback, or
that flag. It changes only the number sent to the SMU.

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
Changes in v4:
- Note the DCN 3.0 scope in the DC_DISABLE_LOWEST_UCLK kernel-doc, per
  review; comment-only change, no functional code change.
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c |  3 +
 .../display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c  | 58 ++++++++++++++-----
 drivers/gpu/drm/amd/display/dc/dc.h           |  1 +
 drivers/gpu/drm/amd/include/amd_shared.h      |  7 +++
 4 files changed, 55 insertions(+), 14 deletions(-)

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
index db24bacb8..5bb758128 100644
--- a/drivers/gpu/drm/amd/include/amd_shared.h
+++ b/drivers/gpu/drm/amd/include/amd_shared.h
@@ -418,6 +418,13 @@ enum DC_DEBUG_MASK {
 	 * @DC_SKIP_DETECTION_LT: (0x200000) If set, skip detection link training
 	 */
 	DC_SKIP_DETECTION_LT = 0x200000,
+
+	/**
+	 * @DC_DISABLE_LOWEST_UCLK: (0x400000) If set, do not use the lowest
+	 * UCLK level. Implemented for DCN 3.0 only; other DCN versions
+	 * ignore the bit.
+	 */
+	DC_DISABLE_LOWEST_UCLK = 0x400000,
 };
 
 enum amd_dpm_forced_level;
-- 
2.47.3

