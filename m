Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD774606A326
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 03:52:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FIwdCS3O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2187A10E323;
	Wed, 16 Dec 2026 03:52:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CCBC610E2B7;
 Wed, 16 Dec 2026 03:52:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9B42743E20;
 Wed, 16 Dec 2026 03:52:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797393166;
 b=Z4HVo5Gt4k4b/JGdwC7rHpBK8nE3VylG7ZLiAYKFRre8iHbnpwx6KBDd0424M2EiXzHV
 P5I8x5IrwoYx4XhQr7u4CJXC3ohiE/5Sf9fmlQ+RTSmCGLKRJz41CVeMvMRjl5Bkamjna
 NgN4DRShxI3adO+yy24WNCc6B/Efr21UKhADv344XYrbfqhFx39Psg5sefQeQt7QhoxAH
 hj1JBHCFbdpc5epKPGvHcwUV5wbOP2tGCcu19OIPMmyU6a2f0nSxtDJseHqLNjqEubvFe
 dbS9+4slW66qo2LrxQszoHUE1KrdvimyjacLOfoHLlbfmdCrUunM62nGyuL9ezpCAbw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797393166;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=jBujhZhCIcNqBSyV3vEQRRqA6jaFoOtzv5mTrWJbgh0=;
 b=A0v0IHfuC6eDxYTXu3OOOoUCTXOD21mIBWJVAEfOT2LYN5vXRGi5yBK+SWMyiiESbv97
 VIT2HD/KhhR2XGZofFpyVxA4qmGORwB+g+QjseAFNcH3dg2mgAY/+59qiT1TRUv1tJ5y/
 Xg8nf1MZEDTpfOhjmQkakmSf23zGUnD76FMyDUQ41beoQvS6+5rVjJPPFlbT1XEto0mqo
 /whTxIT8BzKuioG4TnFxjLrrhYLdTYQQgm60DwYvNMpPhkxwATjt+Di8VsGP1YDB7a0UZ
 9k9fhXMbVAPYJkHYuEbvFVoWEsq1fDPe6rfSlZc0LLgXwsKjsCbDrHfogmEb3NW6zAQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id E1F971F01562;
 Wed, 16 Dec 2026 03:52:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797393166;
 bh=jBujhZhCIcNqBSyV3vEQRRqA6jaFoOtzv5mTrWJbgh0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=FIwdCS3OUsfq2SKikXW0ziFWCz8NKTpNo2yhz0q+2s1vLJ2wjH5EfgsZGIQ7aoM5/
 rh+BCVjxTcV7Fy/m07iuA6IThrmz/RVv2q2GyNV4jNpBrv09HoXSIuxCdU5RmuyfT7
 mpUbEP0fo/Z6MYboj68OIVQv7g0wtn2RM+jAFKOO1XQi/3f7oPzip57iJGcnq+vDs9
 mwI+zPNPtkAze+Vf+eHjHWlpMOG2poUtUHVQ2Qe5u+1vScxQxpBuVDOAhpeMFlfPCk
 jV1wgoHbraqNsQHnV/Ndi+W9vHwsFYIbXV45j3w8U4flx5vpcGqcQAQS/d91VgCMZH
 MyqQNqctLaiNw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 728F3544C2;
 Wed, 16 Dec 2026 03:52:45 +0000 (UTC)
From: Joshua Horne via B4 Relay <devnull+hornejd.etsu.edu@kernel.org>
Date: Tue, 15 Dec 2026 22:50:09 -0500
Subject: [PATCH v6 1/5] drm/amd/pm: check the smu8 clock divider lookups
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-smu8-overdrive-v6-1-0182380f79f6@etsu.edu>
References: <20261215-smu8-overdrive-v6-0-0182380f79f6@etsu.edu>
In-Reply-To: <20261215-smu8-overdrive-v6-0-0182380f79f6@etsu.edu>
To: Alex Deucher <alexander.deucher@amd.com>, 
 Kenneth Feng <kenneth.feng@amd.com>
Cc: =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>, 
 Lijo Lazar <lijo.lazar@amd.com>, Melissa Wen <mwen@igalia.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Joshua Horne <hornejd@etsu.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797393164; l=4693;
 i=hornejd@etsu.edu; s=20261109; h=from:subject:message-id;
 bh=yKtnbw60seqnxW0S0GjIVD3MqFUhY6lVw9Q+dH8+z8Y=;
 b=rLJudwB4Y+1kq/hWgWAz/z7pTwNOV44G/QKJZVC1E8fWEKzpgX4dFPndto//ZztEDZwKz0oh9
 rHfwlAHG126DwoqR4VC5w2nPXctSIdq+wN8Bik8PfXYEFP3XiEj+5GW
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


