Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B10D606A320
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=H8o3bPzH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3151010F025;
	Mon, 30 Nov 2026 13:32:06 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013059.outbound.protection.outlook.com
 [40.93.196.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C32C610F01C
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GFo/WSymS+eivlfGnkSQCkJihYu1OOUFAjSywvIbMdLiD+SwRLdQungc0Y9/cAaXGqy/D7D6crBl+oJ35OuFiN7GUNiEmGLRDj/qWpcHmPYCNnOeyxWSRV24s1TOhqthFRXcRi56dLyuY19g04vPGhGkREiouModSHxo89cu5MI2aqt71iTraNtYCkIzvbdFABvZTfkYIQW8t1shR2Be7E3eypkXio4W/9RJ8m1LJQ/yXSqzLf9JXV/hS+21j15HiMQdyLxfOyKWXJCVFDSU7bq9LWN7YzoLW3prAFbEosmrTs1mnqY6jpapC1TJkOQEbocppXDu206MsGmvCvWwQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lFs7aaxLNgkEHCDFDNJKzcKXIvkKC7M3Qv1CGW2E4Vs=;
 b=U/IM9B29tIuTBieDumoN9Ik+4NEGUZOIdTfUC25Fj5v2XfaI6ltGFByWMoxHa3tT1EZWurcIbtxUDfoXcUEli7Vra2y7cwNCqV0B5zGyh0mDeKLa2I8CprqOmRpBcI5z0e6IiguHVVuMINca69TXaP46zVtUNm1e7GoWDwjsnIwmUF45zdYKUA8KmQ0/7bqhwdDUZZ/YPsYUG2ZfHP0BGeAYmFRs/y1rnH0BAueUmj77xMKSO/O7MXmLKWomfh7Q36wUDZgYR3SVDE5LusNJq9kftpFu7n/RJ0M/cpSYopP5Sjw3nOPWKepKhdXdnbp/g50XWTRt5Ac9/umtJxyztw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lFs7aaxLNgkEHCDFDNJKzcKXIvkKC7M3Qv1CGW2E4Vs=;
 b=H8o3bPzH6/OoNMTPhOas3dzrr74OsVLpseAcEGTFA0961pbfUwexhrfmZyXFQ3pVyiE8hjPcOR3htbxEDO0u5zqU9JutHSh8s8grPofNUQ+ZX7GMfmOCO8tN3LbpMx/JL4o3RVuhsUM2TqNOx65Qylu9zRD6ZcVG9z1oQyg/6U4=
Received: from SJ0PR03CA0296.namprd03.prod.outlook.com (2603:10b6:a03:39e::31)
 by MW3PR12MB4457.namprd12.prod.outlook.com (2603:10b6:303:2e::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:31:44 +0000
Received: from SJ5PEPF00000206.namprd05.prod.outlook.com
 (2603:10b6:a03:39e:cafe::5f) by SJ0PR03CA0296.outlook.office365.com
 (2603:10b6:a03:39e::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:31:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF00000206.mail.protection.outlook.com (10.167.244.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:44 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:43 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 26/28] drm/amdgpu/gfx12.1: implement the stochastic PC
 sampling callback
Date: Mon, 30 Nov 2026 08:31:15 -0500
Message-ID: <20261130133117.3281156-27-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130133117.3281156-1-James.Zhu@amd.com>
References: <20261130133117.3281156-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000206:EE_|MW3PR12MB4457:EE_
X-MS-Office365-Filtering-Correlation-Id: 720b867d-cee8-4a95-f4d9-08df4ee646a8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|6133799003|22082099003|18002099003|3023799007|5023799004|11063799006|10067099003|56012099006|261026121527099003|261021121427099003|261022075727099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: oYynVlzl/F1kp1Pp7+xGeyev7DVz7Y+xSTZlWInWmnEYENWJJfsTKh23uLXnzTqbMso+IGIQFHRuLonCPNJaiTeGvxzM2+S3BA595mQR3PcZSde7sZilPgJXnYjS9yd4fYlEf9iUaI2MeKOEgMrL0mVYFPHNmomv12jGLZkbbUS7JWS/tcJom6UlefOZ8SoS5zYq4PvjKkxG7Hry9CHMVgCKXCdLrt+ni4wEqDPPD56TjCqk+hDoptC4z6wjyPGAsHXavvmYPJCzWQwbulE8T6fCeOtGpB1bmo1YHiiPm8ik9RF6l0VDY2lnEL3OxSrQ9xFmf95qZziDGt0aD1rUpVcgAwtKcCuHEmScDL0/T5/Dzai7D6jpebgnWaEIq8b/WLL70Cd/dr4Xaxhi4iCNSIvXDzDu0hI+HR+Kgfe+U+ihqgnjMJxoFAV/xSoWVPcKHPgr59WZCnhYO613hEVM1SvyC/QTJg+BkJ4z24oc7yb8wsaHbar2WDjtr6jFwyOPjCd9kJMGPBrMQhAHuAZaqOHgyQSauckRpPiSzhXh+rNQb+wJb7DkAOGvcNej7wS+5tB4WNMW++OBvRmRmMpSpqIUZcQBA1Fes6k7zqb1uTpP0prYAgIKAmKKpLJGzXsJyyVxKotWHPGAo90u2GZZeZsg6Cw127hnNOMFYOxWmIdrlr+rnL5I9DsjQj2yG17hYIjt5OeJ6BGiKwo1UVN1ag==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(6133799003)(22082099003)(18002099003)(3023799007)(5023799004)(11063799006)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261022075727099003)(261009223027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WaEvSSnxT7KCFR3AD4xqStCV3nflJvOX2VHreiLQxD35Xz34ceRXPMuYqTOw+j4wVDNKfAM+euVQY209DBR4bpHxrDHPntEe8KZjfz2owRAkKarWjbSqfiWzADaIVtmfXe5xwAykYIgMQACz3JYnxH9Qrs0B/j4dkGWpEDQGodbteSnIMAknIyWRwkiiP/WO3I/ZmZLMBYpfw3ncvxnT7ZoDauSkjYwnQtD045MAIZl9WhOJDDf6UUx+dovyawIWZ46F0gWGEdTO4SLzjyiC/wHlixodbu+3SAIC0oswA98KE/nM9cX4srAf8nQRNRPE5xYaWoTQzjD/o6s9/pCaus07hHgw7kzrgaMrhMPU0Y0/zA8wCZJjCxKDX80iFLwEPOIZbBH0mav5d18eaKCPfOVOytr38V3Nm3M7Z5M2feQd4oJ5RmRerjMIWf+Ek8fz
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:44.3579 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 720b867d-cee8-4a95-f4d9-08df4ee646a8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000206.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4457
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Provide setup_stoch_sampling for GC 12.1.0. Stochastic sampling is
started and stopped per GFX instance in SQ_PERF_SNAPSHOT_CTRL. While it
is started, the SQ traps the running waves of all VMIDs about every
interval, which is a power of 2 from 256 to 2^20 clock cycles or
instructions.

Nothing calls the callback yet.

Signed-off-by: James Zhu <James.Zhu@amd.com>
Assisted-by: Claude:claude-fable-5-2 checkpatch
---
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c | 38 ++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
index 1273370f2438..fcf3316f5522 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -25,6 +25,7 @@
 #include <linux/firmware.h>
 #include <linux/module.h>
 #include <linux/pci.h>
+#include <linux/random.h>
 #include "amdgpu.h"
 #include "amdgpu_gfx.h"
 #include "amdgpu_psp.h"
@@ -2881,8 +2882,45 @@ static int gfx_v12_1_trigger_host_trap(struct amdgpu_device *adev,
 	return r;
 }
 
+/*
+ * Stochastic PC sampling: the SQ traps the running waves of all VMIDs about
+ * every @interval, a power of 2 from 256 to 2^20. Which of them record the PC
+ * is up to their trap handler.
+ */
+static int gfx_v12_1_setup_stoch_sampling(struct amdgpu_device *adev,
+					  bool enable,
+					  enum amdgpu_pcs_type type,
+					  u64 interval, u32 inst)
+{
+	u32 data = 0;
+	u8 seed;
+
+	if (enable) {
+		get_random_bytes(&seed, sizeof(seed));
+
+		data = REG_SET_FIELD(data, SQ_PERF_SNAPSHOT_CTRL, TIMER_ON_OFF, 1);
+		data = REG_SET_FIELD(data, SQ_PERF_SNAPSHOT_CTRL, VMID_MASK,
+				     GENMASK(AMDGPU_NUM_VMID - 1, 0));
+		data = REG_SET_FIELD(data, SQ_PERF_SNAPSHOT_CTRL, COUNT_SEL,
+				     type == AMDGPU_PCS_TYPE_INSTRUCTIONS);
+		data = REG_SET_FIELD(data, SQ_PERF_SNAPSHOT_CTRL, COUNT_INTERVAL,
+				     ffs(interval >> 9));
+		data = REG_SET_FIELD(data, SQ_PERF_SNAPSHOT_CTRL, RANDOM_SEED,
+				     seed);
+	}
+
+	mutex_lock(&adev->grbm_idx_mutex);
+	gfx_v12_1_xcc_select_se_sh(adev, 0xffffffff, 0xffffffff, 0xffffffff,
+				   inst);
+	WREG32_SOC15(GC, GET_INST(GC, inst), regSQ_PERF_SNAPSHOT_CTRL, data);
+	mutex_unlock(&adev->grbm_idx_mutex);
+
+	return 0;
+}
+
 static const struct amdgpu_gfx_pcs_funcs gfx_v12_1_pcs_funcs = {
 	.trigger_host_trap = gfx_v12_1_trigger_host_trap,
+	.setup_stoch_sampling = gfx_v12_1_setup_stoch_sampling,
 };
 
 static int gfx_v12_1_early_init(struct amdgpu_ip_block *ip_block)
-- 
2.56.1

