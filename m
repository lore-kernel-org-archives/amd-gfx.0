Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F589606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 20:49:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=smWDZrxL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 025C710E7C1;
	Sun, 13 Dec 2026 20:49:00 +0000 (UTC)
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com
 [209.85.208.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D92710E7C1
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 20:48:54 +0000 (UTC)
Received: by mail-ed1-f41.google.com with SMTP id
 4fb4d7f45d1cf-6ba12b00c76so2927390a12.0
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 12:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797194932; x=1797799732; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=HeeOzjrYOcK/1LFurrGvv3qvBvhR1k2TBeH0iQ9ry0w=;
 b=smWDZrxLjTop3VB8DjWaTxMFbvbulNUdjrF9LzD+RkQ157w1mk82KeoDaa/LSRjdeG
 389ScgO5HQi1AJwCMraRyx2svvyiFEetQ4E17GpsgiP38RT7jYRGCjsaVIJ8p4Pa84s1
 I9DtEnnPZXGZYcoQVZzdx1bZN/x1vZ3iWSaTTd1gVw89dnRF9hUvXFBYx4zuX9FhLsdG
 OZHY8vK3eyduuQktBUqKyvBVCMZoAXDUudD7qs4+q8IGHt/7kaPpCZylhqpfte7tWO2w
 MvMKkNmbTWCBj1kEg2VDp//patFzxS3/Z4K76o1DGfaRpGHWhNGzGs5+sSXsCs4sQpfB
 z0kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797194932; x=1797799732;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HeeOzjrYOcK/1LFurrGvv3qvBvhR1k2TBeH0iQ9ry0w=;
 b=n1n1doaupdzWNoxv8cGYYDkDQFVOYe/jddLr0gHy4JomQzxFsTtA2VAoUQCVb6Oxol
 tff5EOW0G+LRXto32vH5JxZtUzomM/akoHlofRlVpHAMmikE0VUS9jAVCEHzMtwtsaUx
 4vPrRCqTnaAP3aQb6iZJQdmS7lEcfoA8tiyaz7lVDUHHhLDhbS5WcsSGZ4/gH0J6/4wY
 4dUWYIT+J4HK4zwSL5t0UnV3dOfZ068jmmuMcb4fJHQRC8ZSwIlvsK46cIRC3gg3u/Oi
 8rdrWwazK6VNORgwWhtF31TkCPlptpmuKZ3bxvYtiZ3nDR2S1xZGTHVQcL22n415evd3
 Ru9Q==
X-Gm-Message-State: AB4q+uE2vIA/L93OtIKHQRMKtngjghm7xt434ZO8Efj5Zt10fKaiECiV
 XxrZq6Nlom/tQD3oH1v+YJYOMCHpPS6YJ8N6qg0PJsVb8krMuKG2HTxFKwCUbaKS
X-Gm-Gg: AZFdTZdkRpxkc+toxy5vJ2Lr1ssdZ9E3m+kGzDLNpMZgIIfQheZIJrns6NA3HTkkJie
 SSfdmEfTJ5pOJSbwW20dQJ6RX4JlguzL2y3xeE/Obl6e75cz6lTov1p9GlOiOqU2lrwztSXLJw+
 tcvebjhRYgqpR7qAOOZHOPjxfikdZb2ZjlpzWHislp6mTsdHvu286nixrQWcvoRUpo2TMS3Sw8Y
 GezSQqVs7QrlxZ07g1JXU7QG1ofutmQ8teAx7XcladBvS0ZxF3nX8LDAdkhLJ21TjqZKEW9pgxf
 Y284BreB6l9MTvB/yzqioZXqkStMM2OMSpCkERfpSNGYhvMY3fFWE+5qtFBvBEVRGMFrYwnSdVd
 CHLP9dIvKYve5WIeG8B6oFgjP0DVniCH7gAuKUJj36zDEZWycQwzC52SgxfSLpaYga8Daq3mzK7
 F2pKqdAfA4ReavNvSi5EqivXbcPLxIMWUGVrWXxRK6xu7gYP6UWPm8PgRJb3TCuRKVWa4hdIvxt
 wtx/8v/Flnx3lnZQvg0m6lCdGPng99GBEo/NpGocAIyMSCYNjoZB8xg8/D8ZRFdeZw9POq3h2Lc
 PuTHD0QSeScS8CJNIf0cXv1ExBHp+7LccSay9CKJVHx49YpD8ggHTZglYyfZqmVQ6Tp3opYkJWw
 mu5Ssi/1wuVvKZn4=
X-Received: by 2002:a05:6402:5d6:b0:6c5:d31d:6142 with SMTP id
 4fb4d7f45d1cf-6c5d31d633emr377123a12.15.1797194932358; 
 Sun, 13 Dec 2026 12:48:52 -0800 (PST)
Received: from trixie.lab.pionet (133-115-20-31.ftth.glasoperator.nl.
 [31.20.115.133]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c40e4dfe72sm1358748a12.33.2026.12.13.12.48.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 12:48:52 -0800 (PST)
From: Robin van Westrenen <tribbin@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: Robin van Westrenen <tribbin@gmail.com>, harry.wentland@amd.com,
 sunpeng.li@amd.com, siqueira@igalia.com, alexander.deucher@amd.com
Subject: [PATCH v3] drm/amd/display: skip the UCLK min=max pin on S3 resume
Date: Sun, 13 Dec 2026 21:48:51 +0100
Message-ID: <20261213204851.10581-1-tribbin@gmail.com>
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

A single S3 suspend/resume cycle reproduces the idle UCLK stuck-high
state on one Navi 21: after resume the memory clock sits at the top of
the table (1124 MHz) with the GPU idle. The captured post-resume state
has p_state_change_support and fw_based_mclk_switching clear and
dramclk_khz at the lowest level, and the probe trace shows
dcn3_update_clocks() sending UCLK min=max=1124 twice through the
!p_state_change_support branch.

Why P-State support is clear after resume is not established here: it
is consistent with the post-resume bandwidth state not being
re-established yet, and with the SMU not re-advertising mclk switching
support. The min=max send is a driver-side action either way, and it is
what latches UCLK high.

Add a resume_uclk_pin_guard. It is armed when the force_reset path
finds the clocks field unprogrammed and at least one clock update has
completed since probe, which is the resume case; the first post-probe
call is boot and keeps the stock pin. While it is armed, a 1-to-0
transition of P-State support skips the min=max send; the guard clears
as soon as P-State support is observed established, so at most the
first transition after a resume is skipped and a later drop of support
sends the stock pin. A mode whose P-State support was already 0 before
the resume never triggers the skip, and entering firmware based MCLK
switching after the window keeps the stock pin.

The reproduced transient is the firmware-MCLK-switching entry: support
evaluates as available while the committed state still lacks it, and the
entry pin is what latches UCLK high. The dummy-P-State watermarks assume
a pinned UCLK; skipping the send inside the resume window accepts that
assumption gap for the window, and the residual is a mode change into a
P-State unsupported mode inside the window. With the guard clear the
number sent is unchanged.

Signed-off-by: Robin van Westrenen <tribbin@gmail.com>
---
Changes in v3:
- Address the review of v2. The guard is armed only when the force_reset
  path finds the clocks field unprogrammed and an update has completed
  since probe, so boot keeps the stock pin.
- The min=max send is skipped only for a 1-to-0 transition of P-State
  support while the guard is armed, and the guard clears as soon as
  support is observed established, so the pin is not suppressed for the
  whole session and modes that genuinely lack P-State switching keep it.
- The commit message documents the firmware-MCLK-switching entry-pin
  tension and the residuals.

 .../display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c  | 22 +++++++++++++++++--
 .../amd/display/dc/inc/hw/clk_mgr_internal.h  |  9 ++++++++
 2 files changed, 29 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
index 80bdaf762..41cbf2465 100644
--- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
+++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
@@ -216,6 +216,13 @@ static void dcn3_update_clocks(struct clk_mgr *clk_mgr_base,
 		/* this is from resume or boot up, if forced_clock cfg option used, we bypass program dispclk and DPPCLK, but need set them for S3. */
 		force_reset = true;
 
+		/* Resume only: boot keeps the stock pin, which a mode that
+		 * genuinely lacks P-State switching needs. update_clocks_done
+		 * marks the first post-probe call as boot rather than resume.
+		 */
+		if (clk_mgr_base->clks.dispclk_khz == 0 && clk_mgr->update_clocks_done)
+			clk_mgr->resume_uclk_pin_guard = true;
+
 		dcn2_read_clocks_from_hw_dentist(clk_mgr_base);
 
 		/* force_clock_mode 0x1:  force reset the clock even it is the same clock as long as it is in Passive level. */
@@ -252,6 +259,10 @@ static void dcn3_update_clocks(struct clk_mgr *clk_mgr_base,
 	clk_mgr_base->clks.prev_p_state_change_support = clk_mgr_base->clks.p_state_change_support;
 	p_state_change_support = new_clocks->p_state_change_support;
 
+	/* P-State support observed; close the resume guard */
+	if (p_state_change_support)
+		clk_mgr->resume_uclk_pin_guard = false;
+
 	// invalidate the current P-State forced min in certain dc_mode_softmax situations
 	if (dc->clk_mgr->dc_mode_softmax_enabled && safe_to_lower && !p_state_change_support) {
 		int softmax_memclk_khz = dc->clk_mgr->bw_params->dc_mode_softmax_memclk * 1000;
@@ -265,8 +276,13 @@ static void dcn3_update_clocks(struct clk_mgr *clk_mgr_base,
 			update_pstate_unsupported_clk) {
 		clk_mgr_base->clks.p_state_change_support = p_state_change_support;
 
-		/* to disable P-State switching, set UCLK min = max */
-		if (!clk_mgr_base->clks.p_state_change_support) {
+		/* to disable P-State switching, set UCLK min = max; skip the
+		 * first unsupported transition after a resume while the guard
+		 * is armed
+		 */
+		if (!clk_mgr_base->clks.p_state_change_support &&
+				!(clk_mgr->resume_uclk_pin_guard &&
+					clk_mgr_base->clks.prev_p_state_change_support)) {
 			if (dc->clk_mgr->dc_mode_softmax_enabled &&
 				new_clocks->dramclk_khz <= (int)(dc->clk_mgr->bw_params->dc_mode_softmax_memclk * 1000))
 				dcn30_smu_set_hard_min_by_freq(clk_mgr, PPCLK_UCLK,
@@ -324,6 +340,8 @@ static void dcn3_update_clocks(struct clk_mgr *clk_mgr_base,
 		/*update dmcu for wait_loop count*/
 		dmcu->funcs->set_psr_wait_loop(dmcu,
 				clk_mgr_base->clks.dispclk_khz / 1000 / 7);
+
+	clk_mgr->update_clocks_done = true;
 }
 
 
diff --git a/drivers/gpu/drm/amd/display/dc/inc/hw/clk_mgr_internal.h b/drivers/gpu/drm/amd/display/dc/inc/hw/clk_mgr_internal.h
index ff43c1814..ef9f770dc 100644
--- a/drivers/gpu/drm/amd/display/dc/inc/hw/clk_mgr_internal.h
+++ b/drivers/gpu/drm/amd/display/dc/inc/hw/clk_mgr_internal.h
@@ -552,6 +552,15 @@ struct clk_mgr_internal {
 
 	bool dpm_present;
 	bool pme_trigger_pending;
+	/* Set on resume, not boot; while set, the first 1-to-0 P-State
+	 * support transition skips the UCLK min=max pin. Cleared when P-State
+	 * support is observed established.
+	 */
+	bool resume_uclk_pin_guard;
+	/* Set when dcn3_update_clocks() completes; distinguishes the first
+	 * post-probe call (boot) from later force_reset entries (resume).
+	 */
+	bool update_clocks_done;
 };
 
 struct clk_mgr_internal_funcs {
-- 
2.47.3

