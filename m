Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C56A1606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 09:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHx25K81
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C2BAF10E243;
	Tue, 15 Dec 2026 09:32:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 046F410E07C;
 Tue, 15 Dec 2026 09:32:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7AF1C6128B;
 Tue, 15 Dec 2026 09:32:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797327127;
 b=twB89os2xqgB6IsHVMDw+oAZ1uj/fl1z0mPbZ+mDZwMY2l58XeRjxtGxPS2YF35bwhvz
 /0efQFr10fbneZ9GbVDjcNuUG54xej3xVCOL+fnk73XkDiXjqeAHfUkVbhT1IXnDOFJRX
 WVerf02p5epjd1OMH9Vbnn8n2REW8cO5uZlxm4gM0NE5Lp0jPXvIlHQ4nDiecEnadaUce
 OyusI1hKJkgCY/8EnEz1pghgXugMLPYaUQC2BEAASpcetrG4Jk65scSWidZHcX3jVnx/f
 d9HkpDOdy9FUU3Y8GG3JLjfie6lDpuxnUdsrD2cu+WymLOvka4zH/YNJt1X+s3yKCrQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797327127;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=jBujhZhCIcNqBSyV3vEQRRqA6jaFoOtzv5mTrWJbgh0=;
 b=Nx0+b/i25+X8/v4g7owNFIQgo2DaT1DcZw6HKXcMY3oyVYceFqnN3qNTXJv9waUWNQJL
 HyLLICxA8T4p5EuUsE5nWBY2RpUFipREsXE3FMq7p7Mg+y6BYcjIDtxUY86GftOMaAYLH
 IftWcYXkvZFdrohlHB/jPmyjhpGH9wH/wPXit+QYD4FQRQz8YYHZQokXrKM4+1zAYW3pq
 eOCMdlTKAyw16zUQoQTVsBCes1paSaBWdCzWLzjgJbEdAYk0rRNdQD5Hoqs8zVDQncSNY
 IdJYWwb6sqPW0QoedlLsbkuYeneI3kjbgd0w3Cko20BKsMjffsugH2iqyPHInSYzgwA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 7588D1F01565;
 Tue, 15 Dec 2026 09:32:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797327127;
 bh=jBujhZhCIcNqBSyV3vEQRRqA6jaFoOtzv5mTrWJbgh0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=WHx25K81Z2qTFVbQLfTQxLWTKta13ZE8t2GyQSiow/mWIlA9aeKb3qVFOe8+hDxos
 /f8y5AwzLbwWp0V1RqaP1DWmEYK4nEt2vto1grE3bJgRor2Y8mUHmJL5JVQa+LWXTs
 N0Akhts2wIa0NismP6YC74AJErv+RPtc2UjCq9dGqibDbP/lL8LSverXiGXYqCCa1m
 x3MwKrUV+3iaTLJiTz02C9SmkJ9dCffIm+Cr//ATTMKv5wPHGckIF9e2/1mXzu+RDR
 /a+qtGGgpSywd/1SuZdH1yMFtwmRm5UmErfgd3YletuPAMtgJ3p8w12qGnBgzkIwn+
 fMMtc0M9yJ4hw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 05E495407C;
 Tue, 15 Dec 2026 09:32:06 +0000 (UTC)
From: Joshua Horne via B4 Relay <devnull+hornejd.etsu.edu@kernel.org>
Date: Tue, 15 Dec 2026 04:30:43 -0500
Subject: [PATCH v5 1/5] drm/amd/pm: check the smu8 clock divider lookups
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-smu8-overdrive-v5-1-e67f37990220@etsu.edu>
References: <20261215-smu8-overdrive-v5-0-e67f37990220@etsu.edu>
In-Reply-To: <20261215-smu8-overdrive-v5-0-e67f37990220@etsu.edu>
To: Alex Deucher <alexander.deucher@amd.com>, 
 Kenneth Feng <kenneth.feng@amd.com>
Cc: =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>, 
 Lijo Lazar <lijo.lazar@amd.com>, Melissa Wen <mwen@igalia.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Joshua Horne <hornejd@etsu.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797327123; l=4693;
 i=hornejd@etsu.edu; s=20261109; h=from:subject:message-id;
 bh=yKtnbw60seqnxW0S0GjIVD3MqFUhY6lVw9Q+dH8+z8Y=;
 b=z9JrHhKddlmm9CgxWMKYzmQqwJRFkG7tqdJJr8nFIXSed5ZtFT086hzZQei2lFbQ0Mc6trob8
 ffo2Oiaczf3ADwQEM43w7Y35x5lZxorM8JLUBEW2D/Y8fIeUXzUvl1X
X-Developer-Key: i=hornejd@etsu.edu; a=ed25519;
 pk=HNOtiwerBbrJhfhzLHLxj3GDsUH9udRXflqnaI8sQmQ=
X-Endpoint-Received: by B4 Relay for hornejd@etsu.edu/20261109 with
 auth_id=1469
X-Original-From: Joshua Horne <hornejd@etsu.edu>
Content-Transfer-Encoding: 7bit
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: hornejd@etsu.edu
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Joshua Horne <hornejd@etsu.edu>

smu8_upload_pptable_to_smu() looks up the PLL post divider of every
sclk, aclk, vclk, dclk and eclk level with
atomctrl_get_engine_pll_dividers_kong() and ignores the result. That
function writes the dividers only when the ComputeMemoryEnginePLL table
succeeds, so after a failed lookup the clock table sent to the SMU gets
the divider of the previous lookup, or uninitialized stack data for the
first one. A failing lookup has not been seen, and what the SMU does with
a wrong divider is not known.

Return the error instead, as ci_smumgr.c, fiji_smumgr.c and
tonga_smumgr.c do for their divider lookups. The lookups also cover the
unused entries of each table, at 0 MHz, and run again on every resume,
so a failing lookup now stops both driver load and resume. On an
A10-8700P all of them succeed.

Fixes: 9c0bad907413 ("drm/amd/powerplay: implement smc state upload for CZ")
Signed-off-by: Joshua Horne <hornejd@etsu.edu>
---
 .../gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c    | 35 ++++++++++++----------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
index 5f0e79b32dfc..4fe4dd4ee007 100644
--- a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
+++ b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
@@ -442,9 +442,10 @@ static int smu8_upload_pptable_to_smu(struct pp_hwmgr *hwmgr)
 		clock_table->SclkBreakdownTable.ClkLevel[i].Frequency =
 			(i < vddc_table->count) ? vddc_table->entries[i].clk : 0;
 
-		atomctrl_get_engine_pll_dividers_kong(hwmgr,
-						      clock_table->SclkBreakdownTable.ClkLevel[i].Frequency,
-						      &dividers);
+		ret = atomctrl_get_engine_pll_dividers_kong(hwmgr,
+				clock_table->SclkBreakdownTable.ClkLevel[i].Frequency,
+				&dividers);
+		PP_ASSERT_WITH_CODE(!ret, "Fail to get clock dividers from VBIOS!", return ret;);
 
 		clock_table->SclkBreakdownTable.ClkLevel[i].DfsDid =
 			(uint8_t)dividers.pll_post_divider;
@@ -459,9 +460,10 @@ static int smu8_upload_pptable_to_smu(struct pp_hwmgr *hwmgr)
 		clock_table->AclkBreakdownTable.ClkLevel[i].Frequency =
 			(i < acp_table->count) ? acp_table->entries[i].acpclk : 0;
 
-		atomctrl_get_engine_pll_dividers_kong(hwmgr,
-						      clock_table->AclkBreakdownTable.ClkLevel[i].Frequency,
-						      &dividers);
+		ret = atomctrl_get_engine_pll_dividers_kong(hwmgr,
+				clock_table->AclkBreakdownTable.ClkLevel[i].Frequency,
+				&dividers);
+		PP_ASSERT_WITH_CODE(!ret, "Fail to get clock dividers from VBIOS!", return ret;);
 
 		clock_table->AclkBreakdownTable.ClkLevel[i].DfsDid =
 			(uint8_t)dividers.pll_post_divider;
@@ -473,9 +475,10 @@ static int smu8_upload_pptable_to_smu(struct pp_hwmgr *hwmgr)
 		clock_table->VclkBreakdownTable.ClkLevel[i].Frequency =
 			(i < uvd_table->count) ? uvd_table->entries[i].vclk : 0;
 
-		atomctrl_get_engine_pll_dividers_kong(hwmgr,
-						      clock_table->VclkBreakdownTable.ClkLevel[i].Frequency,
-						      &dividers);
+		ret = atomctrl_get_engine_pll_dividers_kong(hwmgr,
+				clock_table->VclkBreakdownTable.ClkLevel[i].Frequency,
+				&dividers);
+		PP_ASSERT_WITH_CODE(!ret, "Fail to get clock dividers from VBIOS!", return ret;);
 
 		clock_table->VclkBreakdownTable.ClkLevel[i].DfsDid =
 			(uint8_t)dividers.pll_post_divider;
@@ -485,9 +488,10 @@ static int smu8_upload_pptable_to_smu(struct pp_hwmgr *hwmgr)
 		clock_table->DclkBreakdownTable.ClkLevel[i].Frequency =
 			(i < uvd_table->count) ? uvd_table->entries[i].dclk : 0;
 
-		atomctrl_get_engine_pll_dividers_kong(hwmgr,
-						      clock_table->DclkBreakdownTable.ClkLevel[i].Frequency,
-						      &dividers);
+		ret = atomctrl_get_engine_pll_dividers_kong(hwmgr,
+				clock_table->DclkBreakdownTable.ClkLevel[i].Frequency,
+				&dividers);
+		PP_ASSERT_WITH_CODE(!ret, "Fail to get clock dividers from VBIOS!", return ret;);
 
 		clock_table->DclkBreakdownTable.ClkLevel[i].DfsDid =
 			(uint8_t)dividers.pll_post_divider;
@@ -499,9 +503,10 @@ static int smu8_upload_pptable_to_smu(struct pp_hwmgr *hwmgr)
 			(i < vce_table->count) ? vce_table->entries[i].ecclk : 0;
 
 
-		atomctrl_get_engine_pll_dividers_kong(hwmgr,
-						      clock_table->EclkBreakdownTable.ClkLevel[i].Frequency,
-						      &dividers);
+		ret = atomctrl_get_engine_pll_dividers_kong(hwmgr,
+				clock_table->EclkBreakdownTable.ClkLevel[i].Frequency,
+				&dividers);
+		PP_ASSERT_WITH_CODE(!ret, "Fail to get clock dividers from VBIOS!", return ret;);
 
 		clock_table->EclkBreakdownTable.ClkLevel[i].DfsDid =
 			(uint8_t)dividers.pll_post_divider;

-- 
2.56.1


