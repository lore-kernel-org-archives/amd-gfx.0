Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DADC606A327
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 22:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VtPu2BuC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3CE7E10F2BC;
	Sun, 13 Dec 2026 22:16:36 +0000 (UTC)
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com
 [209.85.208.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 801BA10F2DB
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 22:16:30 +0000 (UTC)
Received: by mail-ed1-f41.google.com with SMTP id
 4fb4d7f45d1cf-6c2fa8129ccso2243540a12.3
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 14:16:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797200189; x=1797804989; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=8AKFmFStQ/QgLS3x4Uz1bl83bJcRFj9z1BcVxau9GZo=;
 b=VtPu2BuCCaT4zdIUNkPEd6L8n6ScoiYrwaMNCozurGgDfzQ8hf+U68cxqfOwq+Qpvu
 UnR6+QnW8lIUEkOzxMqWzU1D7Cvyle3DjAiVW6R9nvfQRFDxK/Ot+SH5JGTMK6eLbuv4
 OWlP/WdQr2GaYdnupjlGY5vYPHr5uOMElH069oGqA0HCDcYrgumOc1VNRqEk2+uPr+zV
 +fOXgzFkcUeTViL4qbFOwy3dEmAvdhEacBweyl5aBd5LsxhnbkK+4SjVVpmekMZ1E8z0
 RszZxTERbf2wdzYbLMRSQaeD3SgKm2lj3d9KLCvE9Sy5AefUCOcVunYEy3UD5FJj5maQ
 LvKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797200189; x=1797804989;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8AKFmFStQ/QgLS3x4Uz1bl83bJcRFj9z1BcVxau9GZo=;
 b=o61CBGSZeBCN1DtKT/CghQnRK0UNYq1nbPVrOnrnMrJWO9Dd/ZX1CmcvMbmgiH1mCY
 m2bZZIKpK6QmJ4T8AXaoPe97QSJmhUu2EsI3yY9DTiDEvAUmHuCajrJwLtihdLNThPtR
 ZeDhCYuwIMNqX3Z87FTjSdw4+Z9gsyAOgV91qXRS5iNSD+I1zf279k3tKtunXA0Jco88
 eEVRZCiXYi3oyk1JqDRDr9/URDpfegeCWHAhxiA2IuK7AlImdli0iG8/0KLlROmxQdls
 0xJngejVHdHZRTJoSSBKSkOHiUJw5Ug/iG2Omc6tbjBStcaBuceL1dnjDGZeOYOql4km
 vZgQ==
X-Gm-Message-State: AB4q+uGJlLdhFuZABpgwzA0rdfBFbKBTUgzPnEaOobX2KrAFnwzZnPVQ
 nQttG/RbCp2RJqiSlJJE9gKQZmubHC2uZZKh8JTQqt8Mzw7HDq/94yxj1SQvCBzM
X-Gm-Gg: AZFdTZeWXzO/avs1a55rZXWTn6hJpNRxcnXd3DyZC6+fxYymsfblnXbNOGws6CFgDOq
 /5yoQLPh03caLn0AfdkO4zWPjixPusrEbeP5TA+E/LyfT94ms/35g3WryJ8UJhNZ5f9rckRxY57
 Zv0OVEbtn8JB6+/3w0Ati2GFRYxs04zJ6Bt0ZAMjzrTOoaLUfFVIBPIzfl9VRMbO7/qacKh2LP1
 dlY86n/RRYwsr7lqcDcNSl0F9IKD1viHxO1zvpj9YXGUe8jQxisWNH/HiYnJjjrQSpWH02vtg+4
 Qgj2qYLkCKDl09+Q+t1ZF+RlJ0nL+Ozcj+BXRBxPrR2HCcktmnGr/nz4sFqvDfuRZGcEhQFoLw1
 9Fwzue3GCwrVJOHmYg9292GvS3WKY8NMCBN7IFTfwCRcfgj85MWPE0ulN+kg32nrthZTOqF6L34
 o60Z8HMKFqgU5XTiUOA1/LgErSzlhG3s+c2CVvgMpj4/4ZeSBdcbCI/lBca6ljpa38SKjNZ5B1m
 LuOQqI4uQ85MQRVsiPUNeFufupuWxwuK6kVofA4KJetRlhiFJGfNZ7Q7HU3CVTZOtCRpg2wjMOf
 Iqs0U++pmXaKML5H43vBn8nuO0CaO4I3GzMn7/+j5v+IB/gFHnxbHBJMALOOH/IaJTQ5x87EiP5
 G6uZb/PcbcEHuKA4=
X-Received: by 2002:a05:6402:a554:10b0:6bb:b89:8ee1 with SMTP id
 4fb4d7f45d1cf-6c36d401689mr1804807a12.41.1797200188575; 
 Sun, 13 Dec 2026 14:16:28 -0800 (PST)
Received: from trixie.lab.pionet (133-115-20-31.ftth.glasoperator.nl.
 [31.20.115.133]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c40d04b04fsm1490191a12.13.2026.12.13.14.16.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 14:16:28 -0800 (PST)
From: Robin van Westrenen <tribbin@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: Robin van Westrenen <tribbin@gmail.com>, harry.wentland@amd.com,
 sunpeng.li@amd.com, siqueira@igalia.com, alexander.deucher@amd.com
Subject: [PATCH v5] drm/amd/display: skip the UCLK min=max pin on S3 resume
Date: Sun, 13 Dec 2026 23:16:27 +0100
Message-ID: <20261213221627.25841-1-tribbin@gmail.com>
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
call is boot and keeps the stock pin. With no display connected no
clock update completes, so a system that boots headless does not arm
the guard until its first display commit; resumes before that run with
stock pinning. While it is armed, the first 1-to-0 transition of P-State
support skips the min=max send only when the commit enters firmware
based MCLK switching; the guard clears as soon as P-State support is
observed established. dcn3_init_clocks() re-initializes the clocks on
every resume, so the transition alone does not identify the mode: a mode
that genuinely lacks P-State switching keeps the stock pin, because that
path does not enter firmware based MCLK switching. Entering firmware
based MCLK switching after the window also keeps the stock pin.

The skipped send is the firmware-MCLK-switching entry pin; stock
releases it in dcn20_optimize_bandwidth(), and the reproduction's
failure was the release, not the entry. In the failure case the stock
pin latches UCLK high; skipping the entry send is the lesser risk. The
dummy-P-State watermarks assume a pinned UCLK; skipping the entry send
inside the resume window accepts that assumption gap for the window.
The scope bounds the rest: the guard skips at most one 1-to-0
transition per resume and clears when support is observed, so an
unusual resume phase or a safe_to_lower call can at most close the
window early; the recorded traces show the first resume call
committing the transient directly, with no arm-then-clear call. The
window's clks.p_state_change_support divergence ends with recovery.
The guard can also arm on GPU-reset recovery or a late hotplug after a
0-display resume; there it can only affect firmware-MCLK-switching
entry pins. With the guard clear, or the commit not entering firmware
based MCLK switching, the number sent is unchanged.

Signed-off-by: Robin van Westrenen <tribbin@gmail.com>
---
Changes in v5:
- No code change; the message addresses the review of v4.
- Documented limitation: a headless boot completes no clock update, so
  the guard does not arm until the first display commit; resumes before
  that run with stock pinning.
- Documented that in the reproduction's failure case the stock pin
  latches UCLK high, so skipping the entry send is the lesser risk.
- The remaining review points (two-phase resume disarm, safe_to_lower
  clear, watermark contract, pss-latch desync) are bounded by the
  first-transition scope and the observed traces; no code change was
  warranted.

 .../display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c  | 23 +++++++++++++++++--
 .../amd/display/dc/inc/hw/clk_mgr_internal.h  | 10 ++++++++
 2 files changed, 31 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
index 80bdaf762..de3a18eff 100644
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
@@ -265,8 +276,14 @@ static void dcn3_update_clocks(struct clk_mgr *clk_mgr_base,
 			update_pstate_unsupported_clk) {
 		clk_mgr_base->clks.p_state_change_support = p_state_change_support;
 
-		/* to disable P-State switching, set UCLK min = max */
-		if (!clk_mgr_base->clks.p_state_change_support) {
+		/* to disable P-State switching, set UCLK min = max; skip the
+		 * firmware-MCLK-switching entry pin for the first unsupported
+		 * transition after a resume while the guard is armed
+		 */
+		if (!clk_mgr_base->clks.p_state_change_support &&
+				!(clk_mgr->resume_uclk_pin_guard &&
+					clk_mgr_base->clks.prev_p_state_change_support &&
+					context->bw_ctx.bw.dcn.clk.fw_based_mclk_switching)) {
 			if (dc->clk_mgr->dc_mode_softmax_enabled &&
 				new_clocks->dramclk_khz <= (int)(dc->clk_mgr->bw_params->dc_mode_softmax_memclk * 1000))
 				dcn30_smu_set_hard_min_by_freq(clk_mgr, PPCLK_UCLK,
@@ -324,6 +341,8 @@ static void dcn3_update_clocks(struct clk_mgr *clk_mgr_base,
 		/*update dmcu for wait_loop count*/
 		dmcu->funcs->set_psr_wait_loop(dmcu,
 				clk_mgr_base->clks.dispclk_khz / 1000 / 7);
+
+	clk_mgr->update_clocks_done = true;
 }
 
 
diff --git a/drivers/gpu/drm/amd/display/dc/inc/hw/clk_mgr_internal.h b/drivers/gpu/drm/amd/display/dc/inc/hw/clk_mgr_internal.h
index ff43c1814..4ecb49553 100644
--- a/drivers/gpu/drm/amd/display/dc/inc/hw/clk_mgr_internal.h
+++ b/drivers/gpu/drm/amd/display/dc/inc/hw/clk_mgr_internal.h
@@ -552,6 +552,16 @@ struct clk_mgr_internal {
 
 	bool dpm_present;
 	bool pme_trigger_pending;
+	/* Set on resume, not boot; while set, the first 1-to-0 P-State
+	 * support transition entering firmware based MCLK switching skips the
+	 * UCLK min=max pin. Cleared when P-State support is observed
+	 * established.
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

