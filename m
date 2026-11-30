Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78905606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tt/vsHsh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD94110F031;
	Mon, 30 Nov 2026 13:44:17 +0000 (UTC)
Received: from mail-wr2-f0.google.com (mail-wr2-f0.google.com [74.125.225.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8E1A10E8CC
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 01:17:04 +0000 (UTC)
Received: by mail-wr2-f0.google.com with SMTP id
 ffacd0b85a97d-4a435d8cdaaso2183991f8f.1
 for <amd-gfx@lists.freedesktop.org>; Sun, 29 Nov 2026 17:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796001423; x=1796606223; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:subject:from:cc:to
 :content-language:user-agent:mime-version:date:message-id:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=yYTUbK5GDfsONpyBpkE5GdAVRjU0ENYS5GG6MbRMisw=;
 b=Tt/vsHshWHxIDi6rPOCnfUcLAUfQ5DO2YeeSZSunApIPQUuCjwP6hy/ND7GQ1+mEB/
 pOvYPD81qS638dSELTCKOCJZd24hDW+cHFam4s99rd2b0K2w5IfiOD/8R4jcpfyVxSvR
 AVrx9U20wn3wfvwQcgrAPR6tfL16L+cDBaLcgn00HTem5TKFC8u5nk33mgcVEOFCh059
 TrFKQdMum+pxdYlTFSNFh08tHG5fpnJGgz/ieC3lRl9PBiPVp8BBaEHFLfGypxbvWPml
 IXhNGww2FftNoyu1S8Kh5YY3sDw1mBnfWylfLJwhqilaUUYEEx0GuS3smV1Z85CQ09Lg
 UOzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796001423; x=1796606223;
 h=content-transfer-encoding:content-type:subject:from:cc:to
 :content-language:user-agent:mime-version:date:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yYTUbK5GDfsONpyBpkE5GdAVRjU0ENYS5GG6MbRMisw=;
 b=OWdFd0IKmQT38xPnDPOKFKUTdhJOEftPvjbPuaDa/bntWNqqBPjBagIKZRMUqjB6K4
 PhCU5yLusNhLd0vY+Xb1z/NnqSc/+17N+X4EhYWNCwS937d5vYXP+JuJzmiQ8rWJ4I2z
 AGjegC3bu4Z1yGi0+lKbXvF6pz1Lo8nhsP6UUSn1nhRkvPyv7FvYQLx6U7MVAozUX+ak
 3doDTZuiMu3Uz/4hAPPkgQ8YrtTrgl5fgoe+6jzPVyZoiyGtojq89zYKhD2PHHpisLCD
 7h1QBmmXX2YDNcvAWVHJ3VGbeDbB5RqsB+6YTGxHW/+YXhHitym2eiJ5u8f/wTpDg5I5
 xkpQ==
X-Gm-Message-State: APuU4Z9NOx9QaSouNWNOwvJiE1BeJ1qA8QsEAV5KF7q/VLfF+gttW1pM
 qrBxkW3C5Qko8giDQIfBe+QH4KEUBibxImQwwo6tAzOFGxXXCbz6s9CxBLF3GHHb9ZU=
X-Gm-Gg: AZFdTZfY3ALClqImyYCfFELC6zKyEgbNSnZtA/RcDeGw2S0mQT/xbtRSfjmyB0rPJ3w
 MVe5QYVoJ1E1fDR8ttmsGqcysHC5J1biFFAiO42KyVBf9pb5pINSUgRdWVVRtjHVUF0gPXTq2Eq
 H7wBmV33qJQ9bVCNppjDL+PvPt20dCSQ25/IzcycDXOiPXBB+z9DsY/A81XR1mItBjg8eDH/nnJ
 V4i9FuEdpNz5/1ZzYIdkaPRw5Y1hw2LTMI8sxoHc0scG/BiI90e/NSG2IWw2EEjGUzPAt+u3Idj
 RPpGTiAjYOgEqoR5Oe8f3j7wrZVPZg32OyDWq2nW6MGbOsf0IYnYSQ4p1iZ0A/F/nwZOxN+/BuP
 zxHLd1VNjO9eXy7nA5IHPTLKwI7DI5kYTe3hFK6G+S4l0vs/2YdfiEHaB2n3wzWsMY3eG8buXi1
 thU+51d97j0xJr0JBQziU4QMD8D0pw5uVEQE1zUBsI2u3gNLf46PP+qbw1uIhgNK+KO7X1JLelf
 qJlA/HtLUep84i6ozCJ6wEl+sCdF+1cmmKWhonuToSRm+rWykVjwTfvsu3rceYy25EXyPWLLIXQ
 UAgas9pFECMIAiBwkl9sTZAiH8rygLU25cy9
X-Received: by 2002:a05:600c:5303:b0:4a2:1a:a11d with SMTP id
 5b1f17b1804b1-4bb88785d24mr624462305e9.0.1796001423099; 
 Sun, 29 Nov 2026 17:17:03 -0800 (PST)
Received: from [192.168.1.11] ([31.94.68.154])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbc184d8dcsm67144745e9.1.2026.11.29.17.17.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 29 Nov 2026 17:17:02 -0800 (PST)
Message-ID: <dd25c767-190d-4ba7-aa67-0f537099c391@gmail.com>
Date: Mon, 30 Nov 2026 01:17:01 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Cc: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Richard Lane <richardlanedev@gmail.com>
From: Richard Lane <richardlanedev@gmail.com>
Subject: [PATCH v5 3/3] drm/amd/display: report synced displays to PowerPlay
 on DCE <= 10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 13:44:16 +0000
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On DCE 11.0 and 11.2, bw_calcs() computes all_displays_in_sync via
resource_are_streams_timing_synchronizable(), and
dce11_pplib_apply_display_requirements() copies it to
pp_display_cfg->all_displays_in_sync.

However, DCE 6, 8, and 10 (including iMac15,1 on DCE 8 and iMac17,1 on
DCE 10) use dce100_validate_bandwidth()—which does not call
bw_calcs()—and dce_pplib_apply_display_requirements() in
dce_clk_mgr.c, leaving pp_display_cfg->all_displays_in_sync unset
(false). Because PowerPlay is not informed that the streams have
synchronized vertical blanking intervals, SMU7 prevents MCLK switching
at idle or causes modeset underflows.

Set context->bw_ctx.bw.dce.all_displays_in_sync in
dce100_validate_bandwidth() using
resource_are_streams_timing_synchronizable() and copy it to
pp_display_cfg->all_displays_in_sync in
dce_pplib_apply_display_requirements(), matching the existing DCE 11
flow.

Signed-off-by: Richard Lane <richardlanedev@gmail.com>
---
 .../gpu/drm/amd/display/dc/clk_mgr/dce100/dce_clk_mgr.c  | 3 +++
 .../drm/amd/display/dc/resource/dce100/dce100_resource.c | 9 +++++++++
 2 files changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dce100/dce_clk_mgr.c b/drivers/gpu/drm/amd/display/dc/clk_mgr/dce100/dce_clk_mgr.c
index d891b3bfe2a1..1dd302ad19aa 100644
--- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dce100/dce_clk_mgr.c
+++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dce100/dce_clk_mgr.c
@@ -320,6 +320,9 @@ static void dce_pplib_apply_display_requirements(
 {
 	struct dm_pp_display_configuration *pp_display_cfg = &context->pp_display_cfg;
 
+	pp_display_cfg->all_displays_in_sync =
+		context->bw_ctx.bw.dce.all_displays_in_sync;
+
 	dce110_fill_display_configs(context, pp_display_cfg);
 
 	if (memcmp(&dc->current_state->pp_display_cfg, pp_display_cfg, sizeof(*pp_display_cfg)) !=  0)
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dce100/dce100_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dce100/dce100_resource.c
index 97ea22af5d2b..0c4b51c46f64 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dce100/dce100_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dce100/dce100_resource.c
@@ -888,6 +888,14 @@ enum dc_status dce100_validate_bandwidth(
 		/* TODO implement when needed but for now hardcode max value*/
 		context->bw_ctx.bw.dce.dispclk_khz = 681000;
 		context->bw_ctx.bw.dce.yclk_khz = 250000 * MEMORY_TYPE_MULTIPLIER_CZ;
+		context->bw_ctx.bw.dce.all_displays_in_sync = context->stream_count > 1;
+		for (i = 1; i < context->stream_count; i++) {
+			if (!resource_are_streams_timing_synchronizable(context->streams[0],
+									context->streams[i])) {
+				context->bw_ctx.bw.dce.all_displays_in_sync = false;
+				break;
+			}
+		}
 	} else {
 		/* On DCE 6.0 and 6.4 the PLL0 is both the display engine clock and
 		 * the DP clock, and shouldn't be turned off. Just select the display
@@ -900,6 +908,7 @@ enum dc_status dce100_validate_bandwidth(
 			context->bw_ctx.bw.dce.dispclk_khz = 0;
 
 		context->bw_ctx.bw.dce.yclk_khz = 0;
+		context->bw_ctx.bw.dce.all_displays_in_sync = false;
 	}
 
 	return DC_OK;
-- 
2.55.0
