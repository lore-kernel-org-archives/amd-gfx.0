Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09D9C606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 15:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OEzdPqVh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D7BC1123EA;
	Wed,  9 Dec 2026 15:56:57 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010043.outbound.protection.outlook.com [52.101.61.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B4EA51123EA
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 15:56:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=be9qF4IBzBF/jV5sASjuTnrC8bodMXznwqknHorU4ubivxg5Qg3C3naRLXytQzhq7czPYfqxkpe9sYKHyGdcsPhQXStz34OzI1qEqXP2YdYkAXfCbqsHVWTuQMPx4svgNQz9Wep31bEv15zgAOVvYvvkTIDJA/Ev+pWUJcKhrWUzpez6MF4xLIKpm0T1SIni0981DaBHYQ2A0rCuugCH2GIdREZpn0d3uljVbKJb+yn6jRBi1zdioIag5iEx656ZkFhm4LxfkSn5JOFDucSE8OCI9U3BM85YYdrq64mfBssLKZVnPloGCVR2pic8b8X27B+CfeOA+X9TC3f+moA5Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YayJrFTbskZN4XglX86FGKtfQ3/R6QhNTzuFhZqj06s=;
 b=cBjX5Q+Cg6ksOXN2XBBeuljg+GLLuNSkNxEBmZ2Yq8LMv9NtcN4ETTbHLwf4gwVyoIYGVAeOpt91/5feHbr0biNExB2ng8lXBTVFro7ewtfk9P96z/WgjU/XmS/g0X2peDgnxenjle02KyIrnZ0zBPBCTujJDJHlaeFW8WELypLlmFP5Dxmco3XYXXJsi0YYLmMqf35z0uAzU0PBE6Lh5oQ3x2QqtgIMILDFQi0keI2rfzUl5dSxK+pwDHVIM9gICVU0ZyC0P3tKL+h21g6ikG4xFSbdsGSP1vFl4wmFgH15NASvZsOKpHIvzTOtmfVr3NbXTBhi1rH2KY/t4NH+XQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YayJrFTbskZN4XglX86FGKtfQ3/R6QhNTzuFhZqj06s=;
 b=OEzdPqVhG/ZmHWun6f44iCYrb+dPGFXjOlbFpuTRlomBsoQWtlV+MAjdVYSy7ltiOAMeYfhhDu98p0J9L8729coSCHRG+dpB+xO1qcXTEkyxfzeg0oPWqnZrPFhQ/M5K2JXMi8s5gneK6ybprgShbsPiBDYR6bzVfvX/9gBRBwA=
Received: from CH0PR03CA0056.namprd03.prod.outlook.com (2603:10b6:610:b3::31)
 by PH7PR12MB7377.namprd12.prod.outlook.com (2603:10b6:510:20c::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 15:55:29 +0000
Received: from CH2PEPF00016D48.namprd02.prod.outlook.com
 (2603:10b6:610:b3:cafe::76) by CH0PR03CA0056.outlook.office365.com
 (2603:10b6:610:b3::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 15:55:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH2PEPF00016D48.mail.protection.outlook.com (10.167.244.117) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 15:55:29 +0000
Received: from aus0006770c4n-lx01.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 09:55:28 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Mario Limonciello <mario.limonciello@amd.com>
Subject: [PATCH] drm/amdgpu: Remove deprecated gttsize module parameter
Date: Wed, 9 Dec 2026 09:55:14 -0600
Message-ID: <20261209155514.3143399-1-mario.limonciello@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D48:EE_|PH7PR12MB7377:EE_
X-MS-Office365-Filtering-Correlation-Id: 566ced79-75d0-4109-7ed3-08df560cd930
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|1800799024|23010399003|82310400026|10067099003|56012099006|261022075727099003|261028144727099003|261021123027099003|261022105027099003|261026121527099003|261009223027099003|261026140227099003|18002099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: KJhDMcbSQgqdnwjRuqGNiNKXbhNCzMnfggRBCzrFrbA/cJNkgLb+cFUgsPe9Nxx7k4xRjdlYsAaOIr26lCqzFG4eYS+Xf7JHdzTQvLtEO/xb52mVUidAukmqZT7yYrw+/zvXhImc9qrAT3tY/GX0lasdpJHvi/QPas/gRkeDakaWI1rM8LgdhSqRBO44eRhplFo7RufHmvY/1TFPlTIOGSLtPULEzQyVC3GbDjQ/umcpTS6rJgTR5rnkhIaxmpl4MSp9+ohloz05Y5CF+Zt72qQn3qkaEh3MOzGcYdgez4QqtbYjbC2mrAd5SArxhuBgXkUVEwSi9bfvQJaoZTlD1jI3hrxrfbNAtCA5QGWt2Cyba+4sAo4MnA9prddnYiWFaqVguRJpa7E4vYYTwOdTjmek6qkshylz0vd8fxhtuj2c15JXhUW/qGViG7OuL0KJGdTf8nr12ob7Bvbn5NnLSebUfUFTwCfm/BLq3b8kICQe4UgKL0BRqto7iKLhUY3H5TUYisasFi4ymby3NDH+JNMtJQ287TCe6D1XTbcgdpDPObWlzozuHwK4CZvrFqd9X4SgPQU9k2fQcM+awEbpkt40o7tCVLVkwshzgFdoI0dns475+cbWIco+Ac/Rgyl/4Vs6ckmByUMgl3p71I0S2cuDP5sMPSqL7ITcHQjNCbZCYz+NRuE9WoGxYJeXORdpHz27GB83EXgs9yFXTa8GSw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(1800799024)(23010399003)(82310400026)(10067099003)(56012099006)(261022075727099003)(261028144727099003)(261021123027099003)(261022105027099003)(261026121527099003)(261009223027099003)(261026140227099003)(18002099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: V6nj3X0wtyoZ3zfPjKlltz+Opv+gtQFAqYpvLqhUcZrsCmEdjwM19O89f2+Uo73bscUkNQN953Lagj76npHeTaAimMwJtQMp/obwSZ5T0eZC8JH5OQxyrdqm3oN+fZnOxaFhMx8CcDtR1N9Vg52mkkafgeUTERXAWaPH6O896ZmmN8nZuUuRCdq88FZUxjqnWPPgctj8eKoqkxxK2zoZYtRD9D4l4GJUnQbqrbTLhXt720tNftJqmJxEDMS9T0s7hyeiKOIBLRyVqiE5ZOwmnet2Fu9kg41pYYXCfKLZs3C2LVAUDsQYIMUnmRq1GbE59BQAFTrEGPjJm+i3wCrfwDXlp8zArtZYL3FmFJznZyxJvGjJGhpTXhygmmvU7XKwzPw3eg9JbcvoldFA+fhCzOh5sWtxLTCn84wGXkHzibYcC5XAf+wlMp1DRHPu9G2F
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:55:29.2765 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 566ced79-75d0-4109-7ed3-08df560cd930
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF00016D48.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7377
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu.gttsize has been deprecated since 6.15 by
commit 50e30e3a0ef3 ("drm/amd: Mark amdgpu.gttsize parameter as
deprecated and show warnings on use"). Using it prints a warning
pointing at ttm.pages_limit, and the parameter's documentation says
it will be removed.

Drop the parameter, its validation in amdgpu_device_check_arguments()
and its override in amdgpu_ttm_init().  GTT size is now always derived
from ttm_tt_pages_limit(), still capped to physical RAM on APUs.

TTM's limit is the supported way to size GTT, so a second driver knob
that can disagree with it no longer makes sense.  Users passing
amdgpu.gttsize should switch to ttm.pages_limit.

Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |  1 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |  7 -------
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c    | 10 ----------
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c    | 12 ------------
 4 files changed, 30 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index 9d7fa1aa63a0b..07780222aeab6 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -160,7 +160,6 @@ extern int amdgpu_modeset;
 extern unsigned int amdgpu_vram_limit;
 extern int amdgpu_vis_vram_limit;
 extern int amdgpu_gart_size;
-extern int amdgpu_gtt_size;
 extern int amdgpu_moverate;
 extern int amdgpu_audio;
 extern int amdgpu_pcie_gen2;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 557292ea265f7..a13e6a99051ae 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -1597,13 +1597,6 @@ static int amdgpu_device_check_arguments(struct amdgpu_device *adev)
 		amdgpu_gart_size = -1;
 	}
 
-	if (amdgpu_gtt_size != -1 && amdgpu_gtt_size < 32) {
-		/* gtt size must be greater or equal to 32M */
-		dev_warn(adev->dev, "gtt size (%d) too small\n",
-				 amdgpu_gtt_size);
-		amdgpu_gtt_size = -1;
-	}
-
 	/* valid range is between 4 and 9 inclusive */
 	if (amdgpu_vm_fragment_size != -1 &&
 	    (amdgpu_vm_fragment_size > 9 || amdgpu_vm_fragment_size < 4)) {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 60d1c194d8cff..d3d22634a2cca 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -158,7 +158,6 @@ enum AMDGPU_DEBUG_MASK {
 unsigned int amdgpu_vram_limit = UINT_MAX;
 int amdgpu_vis_vram_limit;
 int amdgpu_gart_size = -1; /* auto */
-int amdgpu_gtt_size = -1; /* auto */
 int amdgpu_moverate = -1; /* auto */
 int amdgpu_audio = -1;
 int amdgpu_pcie_gen2 = -1;
@@ -299,15 +298,6 @@ module_param_named(vis_vramlimit, amdgpu_vis_vram_limit, int, 0444);
 MODULE_PARM_DESC(gartsize, "Size of kernel GART to setup in megabytes (32, 64, etc., -1=auto)");
 module_param_named(gartsize, amdgpu_gart_size, uint, 0600);
 
-/**
- * DOC: gttsize (int)
- * Restrict the size of GTT domain (for userspace use) in MiB for testing.
- * The default is -1 (Use value specified by TTM).
- * This parameter is deprecated and will be removed in the future.
- */
-MODULE_PARM_DESC(gttsize, "Size of the GTT userspace domain in megabytes (-1 = auto)");
-module_param_named(gttsize, amdgpu_gtt_size, int, 0600);
-
 /**
  * DOC: moverate (int)
  * Set maximum buffer migration rate in MB/s. The default is -1 (8 MB/s).
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index 4c0339b7389f0..9d59a01e5ecd5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -2203,18 +2203,6 @@ int amdgpu_ttm_init(struct amdgpu_device *adev)
 	 * or whatever the user passed on module init.
 	 */
 	gtt_size = ttm_tt_pages_limit() << PAGE_SHIFT;
-	if (amdgpu_gtt_size != -1) {
-		uint64_t configured_size = (uint64_t)amdgpu_gtt_size << 20;
-
-		drm_warn(&adev->ddev,
-			"Configuring gttsize via module parameter is deprecated, please use ttm.pages_limit\n");
-		if (gtt_size != configured_size)
-			drm_warn(&adev->ddev,
-				"GTT size has been set as %llu but TTM size has been set as %llu, this is unusual\n",
-				configured_size, gtt_size);
-
-		gtt_size = configured_size;
-	}
 
 	/* Cap GTT so that it does not exceed total physical RAM. */
 	if (adev->flags & AMD_IS_APU) {
-- 
2.43.0

