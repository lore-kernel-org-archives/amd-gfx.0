Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C382606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gzNIR8eW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 396B510F129;
	Mon,  7 Dec 2026 10:16:18 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012054.outbound.protection.outlook.com
 [40.107.200.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 74DD410F124
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:16:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZsxaXwBecLbABUCizyX2h1Y/m7awHgb4WQqaq4yx8D6CiFweEob+JJ7t+YIbIj5RdO0cTWSpCqcqjG8mJxIMmta4qMfAGhfMzJCY28UIM7H2PDZVc7viF0sfXpHFzJRhqBkvCeInrQoBhT3wTs+m4UGzMZnKoyButUhcyyjyKRzQfKU1XJdT9/b0spsVcJsuBNBFQllQWX0SGTOq5uZwy12wgDGFMw5dWqzqHIS4P+QV28h8iDq88eHSXoCnnyziJGg3oLdsYqVHEwdPGw/uZ6RDzM9bFiUsGxIRZC1raBTyH6Wgu70+w2/D0leUWmFFUbtMu1qd3wNbAPMBVbtcBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5Pm6XJ/SxflXJAM9GDCcTXlwKElZ7TBkUflgLrQceks=;
 b=Xd6SaxGU7lHxlDsAA9w99TGmVDp/KotnhaPSaK2zGh06Qg9LOq+tZm5MW6Ekt9NY2aIPPnNDUpHyhRQ6UT2GBWqS4vYVOvve6sbbKkA95etpr97VK37sAkdJ9AeBuYZtUv78CxotkYEjsdzhNOtnfa1TCXvfs71/sY9YNArLd2LCaXO9lWpe+YzXIOcl5UH0DxD4ymsmOE9P/RqyPCtYYn42Re34ZeZLaIFsJP4u0ZC/bB6bsUY1/oc3XmIc7LVUzLv137uHeuJSXsMjbdH/eKSzkvPyze8tY/FiAEw/xzofnDHrk+uaKoDKE48oV5ob3ZOqoZzA4dEd0dA4AdYEEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5Pm6XJ/SxflXJAM9GDCcTXlwKElZ7TBkUflgLrQceks=;
 b=gzNIR8eWa76QuIQLWC6uW8oroG+H6N39MwSwetMuOIbhBx67A8cvUGyQyvwwTbYZHHiTnH761NxnAANqyTHHYzEJ4FX9wemF2LFj5Zj55cuXNzLB1FKA5fgO9RePrRxMNfG81DAuT+tHAPHJs8A/wSR96x5oTrRBvfwfK+oQjrs=
Received: from PH7P221CA0063.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:328::11)
 by LV2PR12MB6013.namprd12.prod.outlook.com (2603:10b6:408:171::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:16:08 +0000
Received: from PH5PEPF00000031.namprd04.prod.outlook.com
 (2603:10b6:510:328:cafe::2) by PH7P221CA0063.outlook.office365.com
 (2603:10b6:510:328::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:16:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 PH5PEPF00000031.mail.protection.outlook.com (10.167.243.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:16:07 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:16:06 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:16:05 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 03/69] drm/amd/sriov: drop PF GFXOFF and reject
 host suspend
Date: Mon, 7 Dec 2026 18:16:05 +0800
Message-ID: <7702c10d4824b24daeb6d37a8ce01fd8fe377704.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF00000031:EE_|LV2PR12MB6013:EE_
X-MS-Office365-Filtering-Correlation-Id: 5269ca2a-33ba-4d17-db40-08df544b1be7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|11063799006|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: RJGlLmFs3Hpa6j1D5vAJ8hFiuXb4nGi18yhOo3Hn0DDT8e5Ux5VPJfLIFYvoC24yn4wRyokph/u1a1TaKSHH16tYbPqPXGuxzQCqiinOToteHewIHmqpsfRVeFZm7o1Ks1YMQ50Cv7ileWqC9ArNpocidv8tKHsENBv01HBKjCB9AclTGheldotFU8qmV2QWWVKp5bdQYcCwZcJMMdHdsWu2Dg+70C/uuZE9zZoWetPtSQvsnndwuBfjs3DBqpT8BKGonvVPjRtWQs+nfehsjMwG6Dj74AtUoPpG2S6AVI2qxWJdG9e2YQLLM6UDHnwzxqcAYrPU8bOqtoffnA6uTpphQjgjxzITyZQ1fky9vlkXb3CHp65xY8nKA+u3sJANgxIYNwgyYFQAg6mSDq04Ln0vF3bpodeKOyGfA1kf5piuUsHQFp4E6Zhx8frCwhobcUY1ce3A5hUTDO7A+AlpVaegEA0SyHs1XRcINerNc+lYvJ2W6D4p/WBim0fuVtm2bHTPtuLjgKvtladX7UTllBpbwEMDfFOMJliEYgriA+zu2Rd9po1L+FHJNFW5P+B/gj4gEke5Ewpllad7GWHl3mGRioxMQytgSie+eBAyV7iyKpJ9hzJc92nhvMecqS1JzUzWSvtqeDr14zWFf3Oh/b6RSk8qDpufek9d345OEgTd1EkHDXHv9pLQ2yvW379DHlEI0RX+izOGBqfU2tMS3Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: y8VBblzrK0nq8rO2PePadWy3+IX4scXcGvjxX9whfje4d1awS4l8sYcu+PkXBgtckgBfIZ1LflVTgb+T7cDMQbQ3zqUt2qNxgSLqsAv06B8gi124MNWadtAFWM4Vm69k6sc1239frStP1Ojs1Ei0eq0RoZ/IMQEHbxZfRfsxSGilZgxyGrzwpCR8cXJKYf8ezBxvmpSH7F3AWDGHjK2lU9SdmBPq3FML/Ttt9szG9we4PjGCFNJULlCzbjnnMlbxTOv0sqtggdHPRrYJLiBERwYsaoGeFovkrYN5uJYhiEyWGuh0V4NpuMi4/JvsZafKHcC8R5Z6sKd5Kc4Yvpf87cYobM+JMWvtizd17wUetLgCC4/VnBkIGi33IGoCnpgdLsgQkU2SW8V43erk4/SRd57ySEbmLx2596MFbMGnbsPB32eXhl/t5L1IiUanS57N
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:16:07.6162 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5269ca2a-33ba-4d17-db40-08df544b1be7
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH5PEPF00000031.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB6013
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

The early PF helper zeroed powerplay, clock gating, and power gating
before those values were written, so it did not stick. Clear GFXOFF
and power gating from SR-IOV early init. Leave clock gating on the
existing late-init path.

Host suspend is not supported on the PF. sriov_suspend() still runs
during reset, so reject the call only when the device is not in reset.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c | 15 ---------------
 drivers/gpu/drm/amd/sriov/sriov.c        | 12 ++++++++++++
 2 files changed, 12 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
index 46d6193a932b..608ca03b2d7b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
@@ -34,7 +34,6 @@
 #include "amdgpu_ras.h"
 #include "amdgpu_reset.h"
 #include "amdgpu_dpm.h"
-#include "amdgpu_smu.h"
 #include "amdgpu_video_codecs.h"
 #include "vi.h"
 #include "soc15.h"
@@ -93,17 +92,6 @@ bool amdgpu_sriov_pf_supported(struct amdgpu_device *adev)
 	}
 }
 
-static void amdgpu_sriov_pf_apply_param_defaults(struct amdgpu_device *adev)
-{
-	struct smu_context *smu = adev->powerplay.pp_handle;
-
-	adev->pm.pp_feature = 0;
-	adev->cg_flags = 0;
-	adev->pg_flags = 0;
-	if (smu)
-		smu->pm_enabled = false;
-}
-
 void amdgpu_parse_sriov_host_params(struct amdgpu_device *adev)
 {
 	const char *pci_address_name = pci_name(adev->pdev);
@@ -167,9 +155,6 @@ void amdgpu_parse_sriov_host_params(struct amdgpu_device *adev)
 		break;
 	}
 
-	if (amdgpu_sriov_pf(adev))
-		amdgpu_sriov_pf_apply_param_defaults(adev);
-
 	kfree(params);
 }
 
diff --git a/drivers/gpu/drm/amd/sriov/sriov.c b/drivers/gpu/drm/amd/sriov/sriov.c
index 5a5ce85e5e9f..320521cdd5f8 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov.c
@@ -119,6 +119,12 @@ static int sriov_set_init_funcs(struct amdgpu_device *adev)
 	return 0;
 }
 
+static void sriov_pf_mask_power_features(struct amdgpu_device *adev)
+{
+	adev->pg_flags = 0;
+	adev->pm.pp_feature &= ~PP_GFXOFF_MASK;
+}
+
 static int sriov_early_init(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
@@ -128,6 +134,8 @@ static int sriov_early_init(struct amdgpu_ip_block *ip_block)
 	if (!amdgpu_sriov_pf(adev))
 		return 0;
 
+	sriov_pf_mask_power_features(adev);
+
 	if (adev->sriov)
 		return 0;
 
@@ -470,6 +478,10 @@ static int sriov_suspend(struct amdgpu_ip_block *ip_block)
 	if (!sriov)
 		return 0;
 
+	if (!amdgpu_in_reset(adev)) {
+		dev_err(adev->dev, "SR-IOV: host suspend is not supported\n");
+		return -EBUSY;
+	}
 	for (i = sriov->num_init_funcs; i > 0; i--) {
 		func = sriov->init_funcs[i - 1];
 		if (!func->suspend)
-- 
2.34.1

