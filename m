Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5137C606A327
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YWhzDKOm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D220910F67F;
	Mon, 14 Dec 2026 13:55:35 +0000 (UTC)
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com
 [209.85.208.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 093FE8902A
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 16:46:47 +0000 (UTC)
Received: by mail-ed1-f43.google.com with SMTP id
 4fb4d7f45d1cf-6b8977f2785so3267980a12.3
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 08:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797180405; x=1797785205; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=S0CpPexKwqGzhMJbSBqrunNNkDxHe18nEE4lFJVf+Uk=;
 b=YWhzDKOmcp17UwipIcCdY6vs60h4DdExWbriqrz4WGIq7IQMOhPF/SjSs1XbGor27V
 bSz4FyVFDB3gerCsn7DiewxdYqti4gCaqyydDfKGLB9L+KSLcETGXTPn6PYjyOyTBEp5
 PvRtmVfOevUg4zXibcMFXpzg/GiqxreTrODRQPCgnoSvtzBchRRVwHa+S2rmSNqlfwcp
 34M6jbYwPcC/2jDui0//FxwmeBbdJZPenKaPy9Dyt0aAT38kzDq9+/NXxSeXkMUsq8Wa
 pCAgbD6yANOQlbdJSVKyIfpuYqjXuqBW8NhwH7p7O6hLZyjGnm7zj0U39hcJKgnCzOjW
 AJBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797180405; x=1797785205;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=S0CpPexKwqGzhMJbSBqrunNNkDxHe18nEE4lFJVf+Uk=;
 b=N7DGP/G7Ba2faUo0ns8WywglcH4ymZr+a70ssxk07mi6cA/i7cfJh11jspVocg1NeI
 yh25/rozmM4U2lcqXHChCrwYebaPORm1i5bR0zEaIq0fdd3YKvLgf41IPHdnNYg8ngY8
 9iJNHQnbl84jDruJtgiFlk9pJl9q+5hNulLVketxcmRMoi4XGWkdcEsrN1igGT7L7uvl
 S3GwlvRIluttC0HeUDf2gTRZFQEJRV8deBAV3BKMgehS8RV/2uw0yyCnkHpxjsqDCy93
 qdJORDiF+aZaIogRkyyghbx7H+1y3kxZZWEvNeZSy39Y1Iw+D04HWMwy8aZ98WLVwZXp
 ESaw==
X-Gm-Message-State: AB4q+uHwo2e9kOjWte8u2Xuish3lX9SsJ3duwv/N7YZryJpfVIhllr4l
 YThFAMBKUwk74mJ37ShBVG92U6L3gJAQfSQAADX3aeJe71haUO9SW4/iTpowe2/q
X-Gm-Gg: AZFdTZdoBhQL9dg8RGIatqwsZnpeOrcSAVGZE0I2b7owj6sEDA3EkvOAj9e7dZqaphF
 gu7WT/n4ptl/7nn3CkUUXy81BE50yD+9N+SFep1QEXeuKAaLG19p4Y/90iKB/uhN8qMdKQD4xYN
 667MAJUwrCX588PpGdYIvPXW8TFe5FlmgKWlyA1le4QBGnwnHCHT74Q3k85DIpDFUbHtQHl4Xx0
 trYd5kYDMlb1GpKN5kepUMpVRBAz6Nmp7MjGfadl0Y/5E7ZgyUzVnHZIIvQhdIdHSVAjV7PSmkn
 sgkfqEBOccLQDhCdQ5vqUYLmgOChLrmTbnvTPPHIO0x37J+fpJx1IRiaI0SQBJcfXT/Te/Jr2Pr
 6fVnWuCxqOIo4KMJORSL1vsZvgIzYAViblFzwafsZS9Oz7UnumiVX74o/kDxXWbnGCltpmK/ah8
 HUp7WJQvvvm43Q2o0ENO+OHjQ2Wax4bg5cVP4qD0GhGYrSfZ5Qf5EBKor065gPXHwID5u6Z9Hzp
 D79ns20SUYE9X0TROLmQyH0LF5BTu8kOJSO1Tsfu5AQiTBfM8UfP2pvsoAE2dvKacrmZG/HrjxQ
 JhO4yLMKjlCvys6bWhPS7H4nQUpiPQotmG4Go5jegFC7Klz6iQzKlxYEuBu4LGNb3yl97ywx8N+
 cW69cy6BuOu5L0q0=
X-Received: by 2002:a05:6402:1e90:b0:6c3:4944:a81b with SMTP id
 4fb4d7f45d1cf-6c36d400112mr2127474a12.41.1797180405235; 
 Sun, 13 Dec 2026 08:46:45 -0800 (PST)
Received: from trixie.lab.pionet (133-115-20-31.ftth.glasoperator.nl.
 [31.20.115.133]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56017a5a71sm79793966b.47.2026.12.13.08.46.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 08:46:44 -0800 (PST)
From: Robin van Westrenen <tribbin@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com,
 alexander.deucher@amd.com, Robin van Westrenen <tribbin@gmail.com>
Subject: [PATCH] drm/amd/display: skip the UCLK min=max pin on S3 resume
Date: Sun, 13 Dec 2026 17:46:44 +0100
Message-ID: <20261213164644.5549-1-tribbin@gmail.com>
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

After an S3 resume the first dcn3_update_clocks() calls run before DML
has re-established the post-resume bandwidth state, so
p_state_change_support reads 0 and the !p_state_change_support branch
pins UCLK min=max (1124 MHz here), leaving it high at idle. Tracing
shows mclk_sw, shut_down, freesync and refresh all correct across the
resume, so this is a driver-side DML transient, not the SMU.

Add a resume_uclk_pin_guard, set at the existing force_reset resume
marker, and skip the min=max send while it is open. The next force_reset
clears it. With the guard closed the number sent is unchanged.

Signed-off-by: Robin van Westrenen <tribbin@gmail.com>
---
 .../gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c  | 8 ++++++--
 drivers/gpu/drm/amd/display/dc/inc/hw/clk_mgr_internal.h  | 2 ++
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
index 80bdaf762..9f21349e5 100644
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
@@ -265,8 +268,9 @@ static void dcn3_update_clocks(struct clk_mgr *clk_mgr_base,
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
index ff43c1814..609ae6c49 100644
--- a/drivers/gpu/drm/amd/display/dc/inc/hw/clk_mgr_internal.h
+++ b/drivers/gpu/drm/amd/display/dc/inc/hw/clk_mgr_internal.h
@@ -552,6 +552,8 @@ struct clk_mgr_internal {
 
 	bool dpm_present;
 	bool pme_trigger_pending;
+	/* Set on resume/boot; suppresses the UCLK min=max pin until next force_reset. */
+	bool resume_uclk_pin_guard;
 };
 
 struct clk_mgr_internal_funcs {

base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
-- 
2.47.3

