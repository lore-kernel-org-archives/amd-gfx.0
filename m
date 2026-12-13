Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 659A3606A329
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TUco7ad7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E0E8910F644;
	Mon, 14 Dec 2026 13:55:22 +0000 (UTC)
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com
 [209.85.218.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B8DC10E07F
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 17:24:58 +0000 (UTC)
Received: by mail-ej1-f48.google.com with SMTP id
 a640c23a62f3a-c52640e8b95so484919666b.1
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 09:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797182696; x=1797787496; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vG7qcxAM66BiZ1CuARIZniL5yiWlA6JnVJJJie83slg=;
 b=TUco7ad7Sn3XEcF8TkiEkn76p/B1WCd1B3zs0Uiod4dCalIEZVPJ5aBetVboP1Wfw6
 8zKw1P8nFxcAxtBoWtTsxEyNM69YP3bqvNWrXmC7n0S+35npFgvrfBTNQpQ92eAujfhL
 1quotWBhaM8HcWn44MbvJpd9D6zz7LHRMY+UQIJu4Mmo6Dp6yrjHdaBXSgWChhLmq1Hr
 xLxElxgP0Tm8RjYytMA3Nn8hhBn0c0R+Ee7PgiqXBW0artELlNC5fBbym0sw9vOoWNHz
 ZmZCHqpjjZ8vdCUGFrKLQlEgq27EKuYobeVyoeASAf55m2nBjz+rh6Va9AfZCaWC7LQn
 roIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797182696; x=1797787496;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vG7qcxAM66BiZ1CuARIZniL5yiWlA6JnVJJJie83slg=;
 b=JeyVeT4om720F+9vc6iqYApNCm33ZlmuTqQcAXzZtXg9crUFeiZQ009oAsIi7X+SLg
 DzGvpcjHDoDLQ44DmyQ2ip1IYKWIebPJwKvfi4nEBq5vSxSeOy+bqY29Y3IVFEnKtBV7
 TPH4lqo5lUanHBJqnC0+HXq0OIOGRMaveQz+f4JuzkyFnNWUsAdZFEeI3jk6xr3OTnvp
 TQg3jnbEvCX+0vtbedyTCqCzHIjjnih1lheztMmVFso299CsHSn0wUZYeqKxwkYzgyKm
 h4p6D9gzLNjuNLy+am+SRT12FA92Ons4ylgKvc8zy79BM8nNFmedHnQ6UySBWIQqT/rD
 vIjg==
X-Gm-Message-State: AB4q+uFiMp7OIo2Fuspfq5om8OBZWpONut81i4ou+2ZW4LDuEjBMfIoC
 5ft3ByUiOzCJnwSDNc6tbAJ0RzhGtQoqA+4tJpu+Zqge+arlxTwSDmH0Lm5aSXIt
X-Gm-Gg: AZFdTZfpgypThWghizH7G3coctDM/K/2fGjJ/tLB7yKzL1BZ3Rb8bWsmKpf00t4hovp
 Sv4Uz7UA8eA8IPtRR2cBvLVE+1XAc74yqrcDDOkQZNgp9gbrEqFTejqP+VttNa1Neg5suTc0ZgY
 MvXEEGZ5XH6YrE97mgBOlwRj1YfPhq+49mFEtKVuQMAq+Lhx6CFzuRBQpsK34hizWxlBf33kF76
 LC5VvfPUUUPb8GwUy1D0vJtwxcMucU8q8l6FnFTy4sTVV/RKQE1b/53vDXmFnPS5jOeVtbGjs4c
 ISuKwLnhRGsq07dszDQSydU+hoR1SL4EBuyFiFcVUDF8TdkhP/pLA+GqgmpXVPTPW0piiIJIA90
 5+41d/5VhuLkWJ5glGOhQuCoq/XWJd/xvsY75jwPSpa3F0sniJzX4AMEG70YiGxDqzW//q1EgGe
 2nzl12zrmrXFVjO16xRR2aEuiTm7RURqJ3ifKRG2OvZXU4Ec6g8nvTjPE+JRpKmSPsy77JtfMAC
 pbw5eTscdw6xb0fNcy0vYcya4YsF1nknAZbLrBn3rthp2P9M5P3pBmliZ9b6uq2f/9g5XBfanEd
 vmuDIH99CART4asR4Bf+TdaguUlkGU/Jho5Q0wkEWMQmXvEyr5W8hmbKlE76tDkwrHSfIoViYhH
 btYi/zoA/dMRSKro=
X-Received: by 2002:a17:906:730f:b0:c55:78a0:cf5 with SMTP id
 a640c23a62f3a-c55f39aef10mr247680466b.36.1797182696085; 
 Sun, 13 Dec 2026 09:24:56 -0800 (PST)
Received: from trixie.lab.pionet (133-115-20-31.ftth.glasoperator.nl.
 [31.20.115.133]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56017fe33bsm84551866b.74.2026.12.13.09.24.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 09:24:55 -0800 (PST)
From: Robin van Westrenen <tribbin@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: Robin van Westrenen <tribbin@gmail.com>, harry.wentland@amd.com,
 sunpeng.li@amd.com, siqueira@igalia.com, alexander.deucher@amd.com
Subject: [PATCH v3] drm/amd/display: keep the lowest UCLK unused when a debug
 bit is set
Date: Sun, 13 Dec 2026 18:24:54 +0100
Message-ID: <20261213172454.20718-1-tribbin@gmail.com>
X-Mailer: git-send-email 2.47.3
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
Changes in v3:
- Reword the second paragraph of the commit message. The dummy p-state
  rationale is replaced by the actual fallback chain: natural p-state
  validation fails on a short blank, firmware vblank stretching takes
  over, and dcn20_calculate_dlg_params() sets p_state_change_support
  from fw_based_mclk_switching. Code unchanged.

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
-- 
2.47.3

