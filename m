Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58334606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 19:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fn49QaP1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EFF7B10E470;
	Sun, 13 Dec 2026 19:52:11 +0000 (UTC)
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com
 [209.85.218.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C04A810E470
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 19:52:05 +0000 (UTC)
Received: by mail-ej1-f42.google.com with SMTP id
 a640c23a62f3a-c55abbe80d3so452019466b.3
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 11:52:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797191524; x=1797796324; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=uqZW531AjEc7ZUVA4zzOlYnBhEU4Bx7pmW0swOKy1Hc=;
 b=Fn49QaP1EQKKWKtQt/R7zo1I8s109r2NZb5RJOHXZaKn1HBvR688LIdPV2CX/hriSl
 SLtccQwRvNRGGQhW6dPaBOIWYBCHG6+ZrmwMb0Dy9U+0bqYHg7i1wbEuETMGQOmgQ9eK
 wwkZy7DuiQAIN8Hm9BDYaOx/aORUEAjgfQ9c/m/iB0CHI/E5VvhPNj9Cfz+M5OIGAc3f
 MsFS1DEyiHGMOCMUzJtABdz7VXd79URV7nwycp9t7kTHT3lYQxhAAl+OxuvUWwoS1xgD
 vfMLTlZ4/2z8tK6WtHbbMPxUFq+bOg6lVrQU0WeLoCgpobGF+ddXa4r9nQr0oliJKLWw
 yVJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797191524; x=1797796324;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uqZW531AjEc7ZUVA4zzOlYnBhEU4Bx7pmW0swOKy1Hc=;
 b=qvUynf8I/EX7BKvJmEXOlUdlk1/KnxAUpycCmm0kRPREQS0GbVPicfjMfadX9tu4bm
 APuwPJ2WaEBiSSSK2XGWMERsOeSDivqwl8ix2gElHj/MTNpAG4Z4EvITMqDoH1eFdCHJ
 N8jpY9BT9iVxvpBwZEk39QBSiStHWgzYyBfIHEe706NMhB4EyvmXWydTlCepQV5hlsMz
 OFWpxZR9VfJFAKJ1m8D8LEcUr+/QvGUk3uurAUJNfXJ4vIP9wIQdaki8/Q5PbGD1gWcn
 ICBP0PRnHrDD1SorCgdkGpXTq1MPtPD984M689XiQ/qVTJd5rLcp+BJZ7qf9Ui3Zodbd
 kZVw==
X-Gm-Message-State: APuU4Z+/I+Y8FDJuf0Uwbik/y/teGQYSo+e481e+ePdNdcJ6V7OUhxi3
 UPnpzv13AtVETo6zZyB/eM0VQxOBtGjxEUtb9nrGy6XMW4IL0LInDwUGnGAWrMaX
X-Gm-Gg: AZFdTZdycrWWGVfYHDxhrTPFRy7kMgL/zfksdPv2SXH5VL5h7J3qXjQ1+zNcI8fOsNM
 1FX4HldCvVBbqx8W04lMW43vu56wYhNhvthSATdvhXvoSJck1a5Oa91N8LQmhlM/P/C44wOC/tI
 UEvlyyvu6r+NbntCueiM6d1rJvjd3fuB38CJD1F/XrRyWdp7s9GItZ3N8xhq4+zj70yQiIosp23
 xzjHQWEm6thVWkt9Q1tV5RU0FME8SDCLup/fp57oUNsmGw8XNPZngTiuEA/gYIeYO127hyBQwQ5
 hFMnXW6YRs/deZweD7qpQzM8GNPehzuwiSjAWL4Q7qCqeEgJJnZl6X0RApQb2Wq+nTnmBBFwAaR
 iVLjXdlgFFVsAtW+pJg7Q05tLkpJmEL6wly79yENHxgJ9Ea8p9OztjDXM7j6VjopjfI4t5Zi+cM
 K19G7l3xL+stlTJ50UBiYfVzfOepeWEnZSiw0cagYKuHgphEU4jI8lLRtnFkAoKQ98T6mzbymIJ
 P055HseinsVMVHNm1JLPcVM3qQfJE/udQ0ETIF7ztRJxZ519jfZSlbBEZBwanynYlfwpGjZZTa3
 KmyonXwqbIt6NQ97hmbNw5gh5WBD9tCsZ5bAbiEBV8gxL9hsb16b6WCYwFcMA6VjBj/zczOoWiq
 a29CeUoDFUXz4Ihs=
X-Received: by 2002:a17:906:d555:b0:c52:7180:8abf with SMTP id
 a640c23a62f3a-c55ede23f29mr267228666b.49.1797191523923; 
 Sun, 13 Dec 2026 11:52:03 -0800 (PST)
Received: from trixie.lab.pionet (133-115-20-31.ftth.glasoperator.nl.
 [31.20.115.133]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56017b68c3sm93512166b.55.2026.12.13.11.52.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 11:52:03 -0800 (PST)
From: Robin van Westrenen <tribbin@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: Robin van Westrenen <tribbin@gmail.com>, harry.wentland@amd.com,
 sunpeng.li@amd.com, siqueira@igalia.com, alexander.deucher@amd.com
Subject: [PATCH v2] drm/amd/display: skip the UCLK min=max pin on S3 resume
Date: Sun, 13 Dec 2026 20:52:02 +0100
Message-ID: <20261213195202.15901-1-tribbin@gmail.com>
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

Add a resume_uclk_pin_guard. It is set on the resume/boot force_reset
path and cleared as soon as P-State support is observed established.
While it is set, the min=max send in the !p_state_change_support branch
is skipped, so the post-resume state cannot latch UCLK high. Once P-State
support is established the guard is clear, the supported branch programs
UCLK as before, and a later drop of support sends the stock pin again.
With the guard clear the number sent is unchanged.

Signed-off-by: Robin van Westrenen <tribbin@gmail.com>
---
Changes in v2:
- Clear resume_uclk_pin_guard when P-State support is observed
  established. v1 set the guard on the resume/boot path but never
  cleared it, so after the first resume the min=max pin stayed
  suppressed for the whole session.
- Reword the commit message: describe the reproduced state and the
  observed sends, and leave the cause of the post-resume P-State
  support being clear open instead of attributing it to a DML
  transient. The clk_mgr_internal.h comment is updated to match.

 .../drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c | 12 ++++++++++--
 .../gpu/drm/amd/display/dc/inc/hw/clk_mgr_internal.h |  4 ++++
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
index 80bdaf762..9d6aa6e98 100644
--- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
+++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
@@ -216,6 +216,9 @@ static void dcn3_update_clocks(struct clk_mgr *clk_mgr_base,
 		/* this is from resume or boot up, if forced_clock cfg option used, we bypass program dispclk and DPPCLK, but need set them for S3. */
 		force_reset = true;
 
+		/* Resume/boot: hold off the UCLK min=max pin (resume_uclk_pin_guard). */
+		clk_mgr->resume_uclk_pin_guard = true;
+
 		dcn2_read_clocks_from_hw_dentist(clk_mgr_base);
 
 		/* force_clock_mode 0x1:  force reset the clock even it is the same clock as long as it is in Passive level. */
@@ -252,6 +255,10 @@ static void dcn3_update_clocks(struct clk_mgr *clk_mgr_base,
 	clk_mgr_base->clks.prev_p_state_change_support = clk_mgr_base->clks.p_state_change_support;
 	p_state_change_support = new_clocks->p_state_change_support;
 
+	/* P-State support observed; close the resume guard */
+	if (p_state_change_support)
+		clk_mgr->resume_uclk_pin_guard = false;
+
 	// invalidate the current P-State forced min in certain dc_mode_softmax situations
 	if (dc->clk_mgr->dc_mode_softmax_enabled && safe_to_lower && !p_state_change_support) {
 		int softmax_memclk_khz = dc->clk_mgr->bw_params->dc_mode_softmax_memclk * 1000;
@@ -265,8 +272,9 @@ static void dcn3_update_clocks(struct clk_mgr *clk_mgr_base,
 			update_pstate_unsupported_clk) {
 		clk_mgr_base->clks.p_state_change_support = p_state_change_support;
 
-		/* to disable P-State switching, set UCLK min = max */
-		if (!clk_mgr_base->clks.p_state_change_support) {
+		/* to disable P-State switching, set UCLK min = max; skip while guard open */
+		if (!clk_mgr_base->clks.p_state_change_support &&
+				!clk_mgr->resume_uclk_pin_guard) {
 			if (dc->clk_mgr->dc_mode_softmax_enabled &&
 				new_clocks->dramclk_khz <= (int)(dc->clk_mgr->bw_params->dc_mode_softmax_memclk * 1000))
 				dcn30_smu_set_hard_min_by_freq(clk_mgr, PPCLK_UCLK,
diff --git a/drivers/gpu/drm/amd/display/dc/inc/hw/clk_mgr_internal.h b/drivers/gpu/drm/amd/display/dc/inc/hw/clk_mgr_internal.h
index ff43c1814..1e66e70c8 100644
--- a/drivers/gpu/drm/amd/display/dc/inc/hw/clk_mgr_internal.h
+++ b/drivers/gpu/drm/amd/display/dc/inc/hw/clk_mgr_internal.h
@@ -552,6 +552,10 @@ struct clk_mgr_internal {
 
 	bool dpm_present;
 	bool pme_trigger_pending;
+	/* Set on resume/boot; while set, the UCLK min=max pin is skipped.
+	 * Cleared when P-State support is observed established.
+	 */
+	bool resume_uclk_pin_guard;
 };
 
 struct clk_mgr_internal_funcs {
-- 
2.47.3

