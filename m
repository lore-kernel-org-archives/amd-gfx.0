Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B1F606A335
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YNV5Gxfz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 510D110EB1C;
	Mon, 21 Dec 2026 06:50:05 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010058.outbound.protection.outlook.com [52.101.61.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 93F6110E914
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:49:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Agdy1MLg3kCqaNsp91mjJat5kqP3P7H0PgZaPEG6nJj0y8pFQci9/I84O9sNL4z/SVST+jUjCKk0T/HydziYx6YqtNId9lOYSdkl7yz4Uu5h9/4D2fuQxNESEBY5ifBj4NlTRk3NZ3bjbFS5N+sKubdfgyCGsnRQR5Yqzbnk9ekfBjZz4Z1l8sXqb1pmqZBIFCY+xwRQuXvHW6VyXrXbhVyVvT29QJ2EhthQ5J1VpfPE1HpNb8w6A0ODi0KZvThYZ3HzSJHWNeJXSAfbvcBx6rtwRbgFM4Zv849PVFq6SEOeekNDjHmxUvnyFSLlw6h15if3sBq4dqdiw6oV2cPH3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j3tjJ7OLDjennNEO7F9USos5dSyEcNvbcLfgZ361+Cw=;
 b=qiMKZYS/bPbWPYaCYLrhr3vY8mFjtilINfufkQeOB1h27TzGI8ythf2Ty9r8bh/DZT43LJdMz8CEKHAU8EpgLQv8ZwVCyavKF1s8bLkB7qs3ELDKM+M+YZ02Umy66NluZtruxuEAcIbhJ7G2Yr+VKhl0hoLCV57r8oSzoPcBYHD1F0SM3MerdPMD2d+3So39dupyJCu4e6N+stN0BUqYDno874YxDJM/w1SwQw/2zlcOVShb9lD0Hx0qu+7hgEuP2yCyK3cQ9TZv1IlYdkSIGMXcB+54o4gNJvgmP4k5JqTtJnF4wP7NEbZEjODHg7tbZaCdTL+5g5wLF0B9G0aajA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j3tjJ7OLDjennNEO7F9USos5dSyEcNvbcLfgZ361+Cw=;
 b=YNV5GxfztkbmKJO/ds8YjDOzCLnjL2LIknr3bzBCPIPJGTZ6z8l2MKy0hKwcEupsZfuc1CtEhGrgKppkehIJcnEMhVpMi+IdYnmfITqXEjfBLDxmZ25U0l2Zv18jeTtmIg54K04e6liLSWCIrAJyWjIc/AmDAb8oOnbYT0nzMvs=
Received: from DS7PR05CA0034.namprd05.prod.outlook.com (2603:10b6:8:2f::35) by
 LV0PR12MB655752.namprd12.prod.outlook.com (2603:10b6:408:60e::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 06:49:51 +0000
Received: from DS2PEPF00007109.namprd05.prod.outlook.com
 (2603:10b6:8:2f:cafe::5c) by DS7PR05CA0034.outlook.office365.com
 (2603:10b6:8:2f::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Mon, 21
 Dec 2026 06:49:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00007109.mail.protection.outlook.com (10.167.23.72) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:49:51 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:49:48 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 30/30] drm/amd/ras: optimize ras rma reset handling
Date: Mon, 21 Dec 2026 14:48:02 +0800
Message-ID: <20261221064803.1501415-30-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221064803.1501415-1-YiPeng.Chai@amd.com>
References: <20261221064803.1501415-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00007109:EE_|LV0PR12MB655752:EE_
X-MS-Office365-Filtering-Correlation-Id: 6965043a-4946-4e36-9819-08df5f2e9cb8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261021121427099003|261022105027099003|261009223027099003|261022075727099003|261021123027099003|261028144727099003|261026140227099003|261102123227099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: HlqoCFw2mbj34PE6eHSt6APZv66GSpyn4ULOB6YWLDsGwFLxgBLlj57ntitnV8Y92c/0Q206uTR4OSUN51hYQSVNmDVjsNtmUN4uelI9Wrgq1rcnF7559WSCL22GLJtfverGgFo4oPP7puTgzBgxrX3ib2f2x+eqjQQX2rp6v9z7Gri6+fghFS12Octa4R9ONS/dpXA0ce6mNuPDdtbk1kWGNbdYUf9LVBmyr7Fgz1VndbEqT313JJniyCsYFoPjOQx3PF93tCeeUGHqECwipYxHEb6FUL5djCuxdALuGT24Vbljt+Bx2AW35ra1Qw6FKiGe+l/1auO0CON8xIkl0CeKKJWK2GiP8WtTccqJ2a6tYjmoZD6e7iT1V8PX92M0JnovPpPG0wyRdIRGZibKqxZrEvTJt3T/20P0V3/ovnhmGfot3D6XgyPQCbVoa/nZt3PSUW556vSwR+ag2GBa8LB9wt1lvreiQ2Q1klWiDTVy7OXoa0NEDLRDEjb2VUOngMMQempIGlHlnKVcrkyDRi9A4izkYUwGlMkVU5hN8XdbfYgR640x7u1HeF+tO7UhxqS0oFIUKFY7Vd1K7Hu0s0hqI6k9ksVhJHqQ4NExIeYIcb+N4uTE78GlkC1TaiqHvwPMNGiloy75VofDCAt5PHXEHQ4+x4Yn1vFxb4fn1aBSpUKwz2WFmNMbucndbDOJ
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261021121427099003)(261022105027099003)(261009223027099003)(261022075727099003)(261021123027099003)(261028144727099003)(261026140227099003)(261102123227099003)(6133799003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: im4zpYRFQjXIa/kU0zMkxG2rC9mncznMyZfbAJdo8xb1q/62wfX0tGKoI3YBJ2NCj/aSm0nF3gX4gRwwVHaacuna+3KmzNPbwCT1R67OVJlabW/1ZsP29hPQ/GmcKT1m4Dc9b3gI0DmSpa+UVe/m12kHmzWbFfOVLDCEUobW6T62C6Gj0woexJaQ15aubDcmHNCOe95dnHHFS2OFrUX4WhM/vrmiftQjGeajh6QmTAGQL/cTZJhs0HoQ3EXlE/6dU3oRr5iryI28vMkxmzDoKIgUg7Ppr2DaR96/P6mqOqggK+8rvYdolIF0L4XNufEYpPvt2AkJX9siHFXs9QaIeYcCqA0GZcz4el8CBdqf4sJXP5cS01kB39rNN7eRVBu9nmJlNY0ZUXAldOW2sj+XCfZvgFFD2yUimhR/q8mxND8SkrztHMm/ssec7/bwqldP
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:49:51.1618 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6965043a-4946-4e36-9819-08df5f2e9cb8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007109.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB655752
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Optimize ras rma reset handling.

Signed-off-by: YiPeng Chai <YiPeng.Chai@amd.com>
Reviewed-by: Tao Zhou <Tao.Zhou1@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c    |  7 ++++-
 drivers/gpu/drm/amd/ras/core/ras.h         | 10 +++----
 drivers/gpu/drm/amd/ras/core/ras_process.c | 33 ++++++++++++++++------
 3 files changed, 36 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
index e0d5b16117e4..363c9eef4fb7 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
@@ -2748,6 +2748,10 @@ static void amdgpu_ras_debug_override_reset_flags(struct amdgpu_device *adev,
 	struct amdgpu_ras_reset_flags *reset_flags =
 		(struct amdgpu_ras_reset_flags *)gpu_reset_flags;
 
+	/* RMA must keep the mode1 reset. */
+	if (amdgpu_ras_is_rma(adev))
+		return;
+
 	switch (amdgpu_reset_method) {
 	case 2:
 		reset_flags->flags = AMDGPU_RAS_GPU_RESET_MODE1_RESET;
@@ -4491,7 +4495,8 @@ int amdgpu_ras_reset_gpu(struct amdgpu_device *adev)
 	struct amdgpu_ras *ras = amdgpu_ras_get_context(adev);
 
 	/* mode1 is the only selection for RMA status */
-	if (amdgpu_ras_is_rma(adev)) {
+	if (amdgpu_ras_is_rma(adev) ||
+	    (ras->gpu_reset_flags & AMDGPU_RAS_GPU_RESET_RMA_RESET)) {
 		ras->gpu_reset_flags = 0;
 		ras->gpu_reset_flags |= AMDGPU_RAS_GPU_RESET_MODE1_RESET;
 	}
diff --git a/drivers/gpu/drm/amd/ras/core/ras.h b/drivers/gpu/drm/amd/ras/core/ras.h
index 14f891b001e6..cf1f33d6cad1 100644
--- a/drivers/gpu/drm/amd/ras/core/ras.h
+++ b/drivers/gpu/drm/amd/ras/core/ras.h
@@ -46,11 +46,11 @@
 #define RAS_ADDR_TO_PFN(addr) ((addr) >> RAS_GPU_PAGE_SHIFT)
 #define RAS_PFN_TO_ADDR(pfn) ((pfn) << RAS_GPU_PAGE_SHIFT)
 
-#define RAS_CORE_RESET_GPU 0x10000
-
-#define GPU_RESET_CAUSE_POISON  (RAS_CORE_RESET_GPU | 0x0001)
-#define GPU_RESET_CAUSE_FATAL   (RAS_CORE_RESET_GPU | 0x0002)
-#define GPU_RESET_CAUSE_RMA     (RAS_CORE_RESET_GPU | 0x0004)
+/* GPU reset flags, aligned with AMDGPU_RAS_GPU_RESET_*_RESET */
+#define RAS_GPU_RESET_MODE2_RESET  BIT(0)
+#define RAS_GPU_RESET_MODE1_RESET  BIT(1)
+#define RAS_GPU_RESET_RMA_RESET    BIT(2)
+#define RAS_GPU_RESET_MODE3_RESET  BIT(3)
 
 enum ras_gpu_health_status {
 	RAS_GPU_HEALTH_NONE = 0,
diff --git a/drivers/gpu/drm/amd/ras/core/ras_process.c b/drivers/gpu/drm/amd/ras/core/ras_process.c
index 2037c92ce74b..8044588826b9 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_process.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_process.c
@@ -109,8 +109,16 @@ static int ras_process_umc_event(struct ras_core_context *ras_core,
 		}
 	} while (detected_de_count < event_count);
 
-	if (detected_de_count && ras_core_gpu_is_rma(ras_core))
-		ras_process_add_reset_gpu_event(ras_core, GPU_RESET_CAUSE_RMA);
+	if (detected_de_count && ras_core_gpu_is_rma(ras_core) &&
+	    ras_process_add_reset_gpu_event(ras_core, RAS_GPU_RESET_RMA_RESET)) {
+		struct ras_reset_info rma_reset = {
+			.flags = RAS_GPU_RESET_RMA_RESET,
+		};
+
+		/* The event fifo is full, request the reset directly. */
+		ras_core_event_notify(ras_core, RAS_EVENT_ID__RESET_GPU, &rma_reset);
+		return -RAS_CORE_GPU_IN_MODE1_RESET;
+	}
 
 	return 0;
 }
@@ -129,6 +137,12 @@ static int ras_process_non_umc_event(struct ras_core_context *ras_core)
 		if (!ret)
 			continue;
 
+		/* RMA is a pure reset request, not a poison consumption. */
+		if (req.reset == RAS_GPU_RESET_RMA_RESET) {
+			reset.flags |= req.reset;
+			continue;
+		}
+
 		ras_core_event_notify(ras_core,
 			RAS_EVENT_ID__POISON_CONSUMPTION, &req);
 
@@ -138,9 +152,6 @@ static int ras_process_non_umc_event(struct ras_core_context *ras_core)
 			reset.partition_mask |= req.partition_mask;
 		}
 
-		if (req.reset == GPU_RESET_CAUSE_RMA)
-			continue;
-
 		if (req.reset)
 			RAS_DEV_INFO(ras_core->dev,
 				"{%llu} GPU reset for %s RAS poison consumption is issued!\n",
@@ -154,7 +165,7 @@ static int ras_process_non_umc_event(struct ras_core_context *ras_core)
 	if (reset.flags) {
 		ret = ras_core_event_notify(ras_core,
 				RAS_EVENT_ID__RESET_GPU, &reset);
-		if (!ret && (reset.flags & GPU_RESET_CAUSE_RMA))
+		if (!ret && (reset.flags & RAS_GPU_RESET_RMA_RESET))
 			return -RAS_CORE_GPU_IN_MODE1_RESET;
 	}
 
@@ -179,13 +190,19 @@ int ras_process_handle_ras_event(struct ras_core_context *ras_core)
 	    ras_eeprom_mgr_fw_record_enabled(ras_core))
 		ras_umc_dump_fw_records(ras_core);
 
-	if (ras_eeprom_mgr_get_gpu_op_status(ras_core) == RAS_GPU_OP_STATUS_RMA) {
+	if (ras_core_gpu_is_rma(ras_core) ||
+	    ras_eeprom_mgr_get_gpu_op_status(ras_core) == RAS_GPU_OP_STATUS_RMA) {
 		struct ras_reset_info rma_reset = {
-			.flags = GPU_RESET_CAUSE_RMA,
+			.flags = RAS_GPU_RESET_RMA_RESET,
 		};
 
+		/* Other RMA checks only look at is_rma, keep them consistent. */
+		ras_core->is_rma = true;
+
 		RAS_DEV_ERR(ras_core->dev, "Device is RMA, stop gpu work!\n");
 		ras_core_event_notify(ras_core, RAS_EVENT_ID__RESET_GPU, &rma_reset);
+		ras_core_event_notify(ras_core,
+				RAS_EVENT_ID__RAS_EVENT_PROC_END, NULL);
 		return -ERESTART;
 	}
 
-- 
2.43.0

