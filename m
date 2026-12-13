Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D968B606A331
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 21:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6rUylW/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B40410EB4E;
	Sun, 13 Dec 2026 21:29:52 +0000 (UTC)
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com
 [209.85.218.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF73310E343
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 21:29:45 +0000 (UTC)
Received: by mail-ej1-f47.google.com with SMTP id
 a640c23a62f3a-c5235be7be9so355176566b.2
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 13:29:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797197384; x=1797802184; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=cLwyFDYqLaEabqL1z7CHyKfOg9E6ZYkyyI295iafGMA=;
 b=r6rUylW/D51+y9NhnP9O4dYNbhp2xFnYEopZ51RFAlg6vUO2WagOWzlER12TamDSk5
 sJ88b3BbKa7QOF0jWWrA0KDJNujxLV8TpDoRGpnAyAi9cnXq/u3UgjOu0xooEOLePQLG
 4D/GyCpFSwVkLC4sk/vHSLCcmCIt8D73888TTQK8tK1cOBy8O6i2uX2dlEjYs4mFMwis
 o5Yyta63Ap/e2vA7PRTrfC5CMLODY0kXS13OlsZL5xSA/n4Y8y4pzgGIgFh6ohcz5qGu
 bweqmPpVAK3Wd2tPafaTYVg8bwaKsVP+geqY3/zrD+xzX9Goi6NjibTFD2vFXyV/rfVq
 a7qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797197384; x=1797802184;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cLwyFDYqLaEabqL1z7CHyKfOg9E6ZYkyyI295iafGMA=;
 b=fFA6cjB7Dj84khTZNziZOyn4026ffR918Cb16+f2JkfrR53zJri4GRayrGQuqhdIhI
 HFamao8lidq8RNDTnsazP1+Z3P8AUK3pY+04M92iMEoZF/cKSzxc8DAaE8Q2DSMQ4nOP
 gHM7ig88AX3fDalmfvABrl08Rslhty9FJU38i0SleSu2RsSsM9Y5QecePGl9FD5Yne1u
 cFjuzUSphWC2/HKlyRWqFZ/IorHdZ5aqQvTqxfG+5y7t+kXo0HlQPrWnzrDajSmp7iwM
 9chK5Sdd2RTQ0OnH/MmPUQr58nDAVksIIJ92jkgvoncnkUwK8TDL4uhn9tDoEQUzIGq4
 e85w==
X-Gm-Message-State: AB4q+uH3UaSxnnZD209oh0SS9PeGZWNq2NVph3g1btwQjQzjzwqGj1pD
 +5V+QpbphzymO5r5d3NZWO1KzH2L+45OsEBESmJTi0T0Isjab2XnimkCPtW3VWQ7
X-Gm-Gg: AZFdTZeBhgRXPOxpUu74cZZpKeG/dLokJWnnOVovSy5JCx+tLnFreM6a1MTx2wnmEA0
 dQR3O80W0pJmAVWn7PXnn6OlqNkkIxzllz8OLoO4Za0S3T7bExau/hD6RZtp+ycYn2LEVE82VHQ
 fFTGGFvEQoAoC9zI7BIE/ALAEtYIiMecFBU9+B3GM3N2YCC5rn20ZG0Q1tm5vFJ6+aoABo1Y2aW
 jqNanyFWfBn2kEvrrlpnhBP5MkbZ3o7bjl3Arvepj7cL9//MLf8bocpQJeoaDABiS5eXkJDsuWO
 SaX+MrI443FojVDruC+gGW6bUJb3yjDd+uwuFIem7GeGAl/kyK4HMMzKMtygZ4QPnf+NiERHk+r
 5mIXYlYkmOoeN32v9WJaCHg34WG555AihIMnLTzZ6PqqWjgsFcl2PHNavTmAf0J63F9xa5HIWlu
 60OTd6A9pgN+g78/A/LfXD3yXmso90IP2VAnyk9wR3zHEk84KRKDvek5NziN9X4azhkjrOA0OYw
 fnUv6kdSIUAxcbike3X8Bztyki8sAPut8QppeSmp4KgXwjJT775f/oZRtoOBQ2BBsMUyiLCQjpK
 60ClzZN78dEcymU4gv3Cx+WjTXue4ul5/8EChljoVK/yBzLGs4qIK7Lw404SC5MqRgwpBHDNkJW
 5KypvfetnsKqdskbhEH48kEnK9/KCdyWG7zYo
X-Received: by 2002:a17:907:d310:b0:c51:982e:28be with SMTP id
 a640c23a62f3a-c55edd72146mr247015066b.26.1797197384013; 
 Sun, 13 Dec 2026 13:29:44 -0800 (PST)
Received: from trixie.lab.pionet (133-115-20-31.ftth.glasoperator.nl.
 [31.20.115.133]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5601819f68sm97848066b.82.2026.12.13.13.29.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 13:29:43 -0800 (PST)
From: Robin van Westrenen <tribbin@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: Robin van Westrenen <tribbin@gmail.com>, harry.wentland@amd.com,
 sunpeng.li@amd.com, siqueira@igalia.com, alexander.deucher@amd.com
Subject: [PATCH v4] drm/amd/display: skip the UCLK min=max pin on S3 resume
Date: Sun, 13 Dec 2026 22:29:43 +0100
Message-ID: <20261213212943.9475-1-tribbin@gmail.com>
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
call is boot and keeps the stock pin. While it is armed, the first
1-to-0 transition of P-State support skips the min=max send only when
the commit enters firmware based MCLK switching; the guard clears as
soon as P-State support is observed established. dcn3_init_clocks()
re-initializes the clocks on every resume, so the transition alone
does not identify the mode: a mode that genuinely lacks P-State
switching keeps the stock pin, because that path does not enter
firmware based MCLK switching. Entering firmware based MCLK switching
after the window also keeps the stock pin.

The skipped send is the firmware-MCLK-switching entry pin; stock
releases it in dcn20_optimize_bandwidth(), and the reproduction's
failure was the release, not the entry. The dummy-P-State watermarks
assume a pinned UCLK; skipping the entry send inside the resume window
accepts that assumption gap for the window. The guard can also arm on
GPU-reset recovery or a late hotplug after a 0-display resume; there
it can only affect firmware-MCLK-switching entry pins. With the guard
clear, or the commit not entering firmware based MCLK switching, the
number sent is unchanged.

Signed-off-by: Robin van Westrenen <tribbin@gmail.com>
---
Changes in v4:
- Address the review of v3. The skip now also requires the commit to
  enter firmware based MCLK switching: dcn3_init_clocks() re-initializes
  the clocks on every resume, erasing the pre-suspend support state, so
  the transition condition alone also skipped the pin of a mode that
  genuinely lacks P-State switching.
- Correct the commit message claim about modes whose support was 0
  before the resume.
- Document the bounded arming cases (GPU-reset recovery, late hotplug)
  and the entry-pin watermark assumption.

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

