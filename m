Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FC8606A337
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:57:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vQKKAIjX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94351112EC4;
	Fri,  4 Dec 2026 10:57:37 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012020.outbound.protection.outlook.com [40.107.209.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DF75112EC4
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:57:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iG1URIu59WxYclHviXUd6Wm4i7u7YqUnwHj2yn/jbFwiPxajlahGP+v53xaiJ6wWUduGngyDuIe56AkbQrgA9aTZopSE5Pl9g7M6l1bM4fU7qTkpZQlQP9uQLWqJ/xasUNsf9vjeUQLP2dC7jk23t+FXK3SbpRn64b3FFkyrqcVz+P/vLMj64SUEtyq/Z8RynufyE3WJEFjIENPSbIMutVP9d8lG6gfIpoa8DKUExKPlgVV7dIKrYLvs/poZD+m1MMNucHFmK7Kkyk6Bf60DvOWfdTOYvZ2FEeRs4fec8cqMAMD0IbVQYLFFNq/GuaAjglWKpzw+lVh9yl/WGPBPiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZWtIiuJV/1SAX3F9/nnCJKCFnuBsYeOxNiPJk2bAnuQ=;
 b=QHLv3QHdffrki5h1Dvi68gcxxQsuPu4vOcnoXc9v8wSSp6Hzz8V7E4Wuk6aWL5eMKADqRfOOBHeOH+pwuGN/G+tzfKjBh5rPlLVC3kdJ56Drx9gcD1XEh1zR4kDSwqanT6RFPNic4z7vZvbAKXLHUFZXuQ1lwGVXHsRFMrXPNYoMQD5BFkFCFwUTs+CxG8W9Yz8gGuvCYwyI+ZI8eJt6ng8ucWyqorRZ1bjXtqkZKLuEgpjSyY4JCynkIIweorsg6qwfvrdb+p3Z1pKo4cvbGWsXV5HchHOZZem/ygSYpYz+UwJxmq1RoGIHRPvNoMGoGM6In9ie90pilDSWmwZNqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZWtIiuJV/1SAX3F9/nnCJKCFnuBsYeOxNiPJk2bAnuQ=;
 b=vQKKAIjXdIHTs8MANkkwSv5raLwa7XWDPqwPqwhXFvewV2VZJ57cVuILeGbADLIfGRMIy3vMQaIG9t888Uri9k5vSoivwT5m25hpZdK3JfrJZ23zjrG0bMBlGcEbbQtTZEJph20FI8ivOH26jbqOQ+aVndbqjHT0wNNr92sc19w=
Received: from CH0PR03CA0445.namprd03.prod.outlook.com (2603:10b6:610:10e::31)
 by DS0PR12MB7948.namprd12.prod.outlook.com (2603:10b6:8:152::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:57:24 +0000
Received: from CH2PEPF000166BE.namprd04.prod.outlook.com
 (2603:10b6:610:10e:cafe::64) by CH0PR03CA0445.outlook.office365.com
 (2603:10b6:610:10e::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:57:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH2PEPF000166BE.mail.protection.outlook.com (10.167.252.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:57:24 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:57:23 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:57:22 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 32/34] drm/amd/sriov: add manual scheduler topology
Date: Fri, 4 Dec 2026 18:57:17 +0800
Message-ID: <25b158400fd3d65d894cb4fc4ac901948f97e684.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BE:EE_|DS0PR12MB7948:EE_
X-MS-Office365-Filtering-Correlation-Id: b640c4d1-9a28-4106-3fdf-08df51f5611b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|11063799006|6133799003|261009223027099003|3023799007|22082099003|18002099003|261022115727099003|56012099006|10067099003|261022075727099003|261102123227099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261022113327099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: peVyuiRUVm/WDcQj0mnXELdLnQor6atbamkoD2Q5wMounBY1ROg23UzM6X2DD27aCoaw2VHcu7izfZHcmyc2EhVDHobYqWO1dmyAj9IwTp/UGE7d+tY5eO1jvOldWiI09mZ4ZqE9DXsv13n3OLNY1xyGAxVLe6D29mjMFoeKqLZBFtJMLw7t+XT66hRpteRVStkNShlGakqmYJRXhEvKIdDu5E3S2P4vF4w890w1qHQp7xsKaMYjmAdkNIRWvVmYmVEJ7A5B53GH/jHP4qMszNVGBB1TuhD5jNkasIEO1Qqz5ELR+HWKA9RS2AyqsBhLrQDO5YqusGMhm9cS52D4kV87WIj58Y49nKwbsjJn4vDASNWzyF8HejdcQQqt03Ir0V3IF5jMS+lot580cnsEHTAfOiThQjM1Y/yKfrkwa6cw4ZcKy4aMcEU2UgHu6ikFKg7o9KM5txHn/cNUp58wFOdGaqrxwJF64OQK9DSQeaSxbqaaaP1H4ZWDjRh8uxfJ0S5dXbmovCcF0+41SrREz/euSwnLNgbj/dd9DDobcUOh2di588LrIZhXR2flZLC8hYsHVtAdkVpY02mih9nhytp0TRmqw11QKMyzqarKpqpLHVv2eE35Awoz7J1LT2uROUVdCftUeubdz0o8c0PdTLePYflG6PHCEfrP3QWrgQiGxsuUu0/lPvYpYC0yahKKXikNpVh6CitGze/qOVBiMA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(261022115727099003)(56012099006)(10067099003)(261022075727099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261022113327099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4Pgi19E8mUPDT6WhAfnsOT/MNLKHeLtUKr21RXXS5mCU50cMdX28hflXJFjpBy0O5MPrGUFlh3rUjMMjBA8YqKX3pkT/3515orvQOh6esNHH0apdPflGgqX/bFcJA8A7E9yDIPTMhm8BPRc5oAsehmbyZ1MAFYoWBwZwhoQWcH2DmAwFEfliCFG4mX5C6bBjHr0vzt1QI+Iw4Q1aTBZONHHTHDvFx2xzk2w/YBJTjnSMusKIETnEaOwOVudPRfdpY17IQaQ5Ya6CQuLgDOZBfSpTeGXQW1PUlzEG8P2kYkECgI62kOe4p1YS+CVAIH82TSzM54aEUZV0GQohypjujBKlvvzdID61Xo27YJaHGFqFRDXdsp7TV4NlGIKkorNLhGnNxqfaCtcUhEDJOwMF90GcJKd8Wb0Tlb7DUvPlNrP7veQvmfp9wLZD0257iPt1
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:57:24.7346 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b640c4d1-9a28-4106-3fdf-08df51f5611b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166BE.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7948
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add GPUIOV spatial-partition tables, VF-to-partition membership,
world-switch object wiring and spatial-partition topology for
the single-VF baseline.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/Makefile            |   1 +
 drivers/gpu/drm/amd/sriov/sriov.c             |   1 +
 drivers/gpu/drm/amd/sriov/sriov.h             |   1 +
 drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.c   |  22 +
 drivers/gpu/drm/amd/sriov/sriov_gpuiov.c      |  98 ++-
 drivers/gpu/drm/amd/sriov/sriov_gpuiov.h      |  31 +
 drivers/gpu/drm/amd/sriov/sriov_sched.c       |  21 +
 drivers/gpu/drm/amd/sriov/sriov_sched_event.c |  16 +-
 drivers/gpu/drm/amd/sriov/sriov_sched_event.h |  11 +
 .../gpu/drm/amd/sriov/sriov_sched_switch.c    | 611 ++++++++++++++++++
 .../gpu/drm/amd/sriov/sriov_sched_switch.h    | 196 ++++++
 11 files changed, 1000 insertions(+), 9 deletions(-)
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_sched_switch.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_sched_switch.h

diff --git a/drivers/gpu/drm/amd/sriov/Makefile b/drivers/gpu/drm/amd/sriov/Makefile
index 00888dbdaec4..456649b99199 100644
--- a/drivers/gpu/drm/amd/sriov/Makefile
+++ b/drivers/gpu/drm/amd/sriov/Makefile
@@ -38,5 +38,6 @@ AMD_SRIOV_FILES += ../sriov/sriov_sched.o
 AMD_SRIOV_FILES += ../sriov/sriov_sched_event.o
 AMD_SRIOV_FILES += ../sriov/sriov_sched_event_dispatch.o
 AMD_SRIOV_FILES += ../sriov/sriov_sched_event_handlers.o
+AMD_SRIOV_FILES += ../sriov/sriov_sched_switch.o
 AMD_SRIOV_FILES += ../sriov/sriov_psp_15_0_3.o
 AMD_SRIOV_FILES += ../sriov/sriov_ip_discovery.o
diff --git a/drivers/gpu/drm/amd/sriov/sriov.c b/drivers/gpu/drm/amd/sriov/sriov.c
index 52d97a8fff91..d8000cc35c5e 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov.c
@@ -136,6 +136,7 @@ static int sriov_early_init(struct amdgpu_ip_block *ip_block)
 		return -ENOMEM;
 
 	sriov->adev = adev;
+	sriov->flags = SRIOV_FLAG_DISABLE_SELF_SWITCH;
 	adev->sriov = sriov;
 
 	r = sriov_set_gfx_funcs(adev);
diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index b01f2a36ebce..fbb73be00cd5 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -54,6 +54,7 @@ struct sriov_init_func {
 struct sriov_gfx_funcs {
 	const struct sriov_gpuiov_hw_sched_static_config *
 		(*get_gpuiov_ctrl_blocks)(unsigned int *num_blocks);
+	int (*sched_copy_static_spatial_part_table)(struct amdgpu_device *adev);
 	int (*toggle_rlcg_vf_interface)(struct amdgpu_device *adev,
 					unsigned int vf_idx, bool enable);
 	int (*gpuiov_set_cmd)(struct amdgpu_device *adev,
diff --git a/drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.c b/drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.c
index 8e96622a46e8..ffc6b2c0af26 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.c
@@ -24,9 +24,12 @@
 
 #include <linux/delay.h>
 #include <linux/jiffies.h>
+#include <linux/string.h>
 
 #include "amdgpu.h"
 #include "sriov.h"
+#include "sriov_gpuiov.h"
+#include "sriov_sched_switch.h"
 #include "sriov_gfx_v13_0.h"
 #include "gc/gc_13_0_1_offset.h"
 #include "gc/gc_13_0_1_sh_mask.h"
@@ -56,6 +59,14 @@ sriov_gfx_v13_0_gpuiov_blocks[] = {
 	GFX_V13_0_GPUIOV_GFX_BLOCK("GFX_SCH0_RLCV", 0),
 };
 
+static const struct sriov_sched_spatial_part
+sriov_gfx_v13_0_block_configs_1x1[] = {
+	{
+		.idx_vf_mask = BIT(0) | BIT(SRIOV_GPUIOV_PF_FUNC_ID),
+		.hw_sched_mask = BIT(SRIOV_GFX_V13_0_HW_SCHED_GFX_SCH0_RLCV),
+	},
+};
+
 static const struct sriov_gpuiov_hw_sched_static_config *
 sriov_gfx_v13_0_get_gpuiov_ctrl_blocks(unsigned int *num_blocks)
 {
@@ -67,6 +78,15 @@ sriov_gfx_v13_0_get_gpuiov_ctrl_blocks(unsigned int *num_blocks)
 	return sriov_gfx_v13_0_gpuiov_blocks;
 }
 
+static int
+sriov_gfx_v13_0_sched_copy_static_spatial_part_table(struct amdgpu_device *adev)
+{
+	return sriov_sched_apply_static_spatial_part_table(
+		adev, sriov_gfx_v13_0_block_configs_1x1,
+		ARRAY_SIZE(sriov_gfx_v13_0_block_configs_1x1), 1,
+		SRIOV_GFX_V13_0_HW_SCHED_GFX_SCH0_RLCV);
+}
+
 static int sriov_gfx_v13_0_toggle_rlcg_vf_interface(struct amdgpu_device *adev,
 						    unsigned int vf_idx,
 						    bool enable)
@@ -261,6 +281,8 @@ static u32 sriov_gfx_v13_0_gpuiov_cp_sched_state(struct amdgpu_device *adev,
 
 const struct sriov_gfx_funcs sriov_gfx_v13_0_funcs = {
 	.get_gpuiov_ctrl_blocks = sriov_gfx_v13_0_get_gpuiov_ctrl_blocks,
+	.sched_copy_static_spatial_part_table =
+		sriov_gfx_v13_0_sched_copy_static_spatial_part_table,
 	.toggle_rlcg_vf_interface =
 		sriov_gfx_v13_0_toggle_rlcg_vf_interface,
 	.gpuiov_set_cmd = sriov_gfx_v13_0_gpuiov_set_cmd,
diff --git a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
index 58ae9a51bbc7..b86273822b3c 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
@@ -31,6 +31,7 @@
 #include "amdgpu.h"
 #include "sriov_iovm.h"
 #include "sriov.h"
+#include "sriov_sched_switch.h"
 
 #define SRIOV_GPUIOV_DEFAULT_CMD_TIMEOUT_US	(500 * 1000)
 #define SRIOV_GPUIOV_EMU_CMD_TIMEOUT_US	(4 * 60 * 1000 * 1000)
@@ -59,6 +60,7 @@ sriov_gpuiov_assign_ctrl_block(struct sriov_gpuiov *gpuiov,
 	ctrl_block->cur_vf_id = SRIOV_GPUIOV_INVALID_FUNC_ID;
 	ctrl_block->hw_inst = block->hw_inst;
 	ctrl_block->enabled = true;
+	ctrl_block->saved_rlcv_state = false;
 
 	return 0;
 }
@@ -497,6 +499,12 @@ static int sriov_gpuiov_cmd_locked(struct amdgpu_device *adev,
 	if (!hw_sched_mask)
 		return -EINVAL;
 
+	if (cmd == SRIOV_GPUIOV_CMD_SAVE_RLCV_STATE ||
+	    cmd == SRIOV_GPUIOV_CMD_LOAD_RLCV_STATE) {
+		r = 0;
+		goto mmio;
+	}
+
 	r = sriov_gpuiov_cmd_iovm_locked(adev, hw_sched_mask, vf_idx,
 					 next_vf_idx, cmd);
 	if (!r)
@@ -504,6 +512,7 @@ static int sriov_gpuiov_cmd_locked(struct amdgpu_device *adev,
 	if (r != -EOPNOTSUPP && r != -ENODEV && r != -EIO)
 		return r;
 
+mmio:
 	for (hw_sched_id = 0; hw_sched_id < gpuiov->num_ctrl_blocks;
 	     hw_sched_id++) {
 		if (!(hw_sched_mask & BIT(hw_sched_id)))
@@ -543,13 +552,98 @@ int sriov_gpuiov_cmd_vf(struct amdgpu_device *adev,
 	return r;
 }
 
+int sriov_gpuiov_get_active_vf_idx(struct amdgpu_device *adev,
+				   unsigned int hw_sched_id,
+				   unsigned int *vf_idx)
+{
+	if (!adev->sriov->gfx_funcs ||
+	    !adev->sriov->gfx_funcs->gpuiov_get_active_vf_idx)
+		return -EOPNOTSUPP;
+
+	return adev->sriov->gfx_funcs->gpuiov_get_active_vf_idx(
+		adev, hw_sched_id, vf_idx);
+}
+
 int sriov_gpuiov_save_rlcv_state(struct amdgpu_device *adev,
 				 unsigned int hw_sched_id,
 				 unsigned int vf_idx)
 {
-	return sriov_gpuiov_cmd_vf(
-		adev, BIT(hw_sched_id), vf_idx,
+	struct sriov_hw_state_machine *hwsm;
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	u32 state;
+	int r;
+
+	if (!sriov_gpuiov_is_hw_sched_type_gfx(gpuiov, hw_sched_id))
+		return 0;
+	if (!gpuiov->hw_init)
+		return -EINVAL;
+	if (!sriov_gpuiov_valid_func_id(gpuiov, vf_idx))
+		return -EINVAL;
+
+	hwsm = &adev->sriov->sched.hw_state_machine[hw_sched_id];
+	state = hwsm->cur_gpu_state;
+	if (state != SRIOV_GPUIOV_CMD_SAVE_GPU_STATE &&
+	    state != SRIOV_GPUIOV_CMD_RUN_GPU)
+		return 0;
+
+	mutex_lock(&gpuiov->lock);
+	r = sriov_gpuiov_cmd_direct_wait_locked(
+		adev, hw_sched_id, vf_idx,
+		sriov_gpuiov_invalid_idx_vf(gpuiov),
 		SRIOV_GPUIOV_CMD_SAVE_RLCV_STATE);
+	mutex_unlock(&gpuiov->lock);
+	if (r) {
+		dev_warn(adev->dev,
+			 "SR-IOV GPUIOV: save_rlcv failed hw_sched=%u vf=%u r=%d\n",
+			 hw_sched_id, vf_idx, r);
+		return r;
+	}
+
+	gpuiov->ctrl_blocks[hw_sched_id].saved_rlcv_state = true;
+
+	return 0;
+}
+
+int sriov_gpuiov_load_rlcv_state(struct amdgpu_device *adev,
+				 unsigned int hw_sched_id,
+				 unsigned int vf_idx)
+{
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	int r;
+
+	if (!sriov_gpuiov_is_hw_sched_type_gfx(gpuiov, hw_sched_id))
+		return 0;
+	if (!gpuiov->hw_init)
+		return -EINVAL;
+	if (!sriov_gpuiov_valid_func_id(gpuiov, vf_idx))
+		return -EINVAL;
+
+	if (!gpuiov->ctrl_blocks[hw_sched_id].saved_rlcv_state)
+		return 0;
+
+	mutex_lock(&gpuiov->lock);
+	r = sriov_gpuiov_cmd_direct_wait_locked(
+		adev, hw_sched_id, vf_idx,
+		sriov_gpuiov_invalid_idx_vf(gpuiov),
+		SRIOV_GPUIOV_CMD_LOAD_RLCV_STATE);
+	mutex_unlock(&gpuiov->lock);
+	if (r) {
+		dev_warn(adev->dev,
+			 "SR-IOV GPUIOV: load_rlcv failed hw_sched=%u vf=%u r=%d\n",
+			 hw_sched_id, vf_idx, r);
+		return r;
+	}
+
+	return 0;
+}
+
+void sriov_gpuiov_reset_saved_rlcv_state(struct amdgpu_device *adev)
+{
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	unsigned int i;
+
+	for (i = 0; i < gpuiov->num_ctrl_blocks; i++)
+		gpuiov->ctrl_blocks[i].saved_rlcv_state = false;
 }
 
 const struct sriov_init_func sriov_gpuiov_func = {
diff --git a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.h b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.h
index f638e486322c..00bf4f07abef 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.h
@@ -25,6 +25,7 @@
 #ifndef __SRIOV_GPUIOV_H__
 #define __SRIOV_GPUIOV_H__
 
+#include <linux/bitops.h>
 #include <linux/bits.h>
 #include <linux/mutex.h>
 #include <linux/types.h>
@@ -97,6 +98,7 @@ struct sriov_gpuiov_ctrl_block {
 	u32 cur_vf_id;
 	u8 hw_inst;
 	bool enabled;
+	bool saved_rlcv_state;
 };
 
 #define SRIOV_GPUIOV_MAX_CTRL_BLOCKS	(20)
@@ -133,6 +135,28 @@ sriov_gpuiov_is_hw_sched_type_gfx(struct sriov_gpuiov *gpuiov,
 	       SRIOV_GPUIOV_SCHED_GFX;
 }
 
+static inline bool
+sriov_gpuiov_hw_sched_active(struct sriov_gpuiov *gpuiov,
+			     unsigned int hw_sched_id)
+{
+	if (!gpuiov || hw_sched_id >= gpuiov->num_ctrl_blocks)
+		return false;
+
+	return gpuiov->ctrl_blocks[hw_sched_id].enabled;
+}
+
+#define sriov_gpuiov_vf_gpu_state(_gpuiov, _vf_idx, _hw_sched_id) ( \
+	(&(_gpuiov)->vf_gpu_states \
+	 [((_vf_idx) == SRIOV_GPUIOV_PF_FUNC_ID ? \
+	    (_gpuiov)->num_vfs : (_vf_idx)) * (_gpuiov)->num_ctrl_blocks + \
+	  (_hw_sched_id)]))
+
+#define BIT_MASK_UPPER(i) ((i) >= BITS_PER_LONG ? 0 : ~0UL << (i))
+
+#define sriov_gpuiov_for_each_hw_sched_id(_id, _mask) \
+	for ((_id) = ffs(_mask); (_id)-- != 0; \
+	     (_id) = ffs((_mask) & BIT_MASK_UPPER(_id + 1)))
+
 extern const struct sriov_init_func sriov_gpuiov_func;
 bool sriov_gpuiov_is_cmd_complete(struct amdgpu_device *adev,
 				  unsigned int hw_sched_id);
@@ -147,5 +171,12 @@ int sriov_gpuiov_cmd_vf(struct amdgpu_device *adev,
 int sriov_gpuiov_save_rlcv_state(struct amdgpu_device *adev,
 				 unsigned int hw_sched_id,
 				 unsigned int vf_idx);
+int sriov_gpuiov_load_rlcv_state(struct amdgpu_device *adev,
+				 unsigned int hw_sched_id,
+				 unsigned int vf_idx);
+void sriov_gpuiov_reset_saved_rlcv_state(struct amdgpu_device *adev);
+int sriov_gpuiov_get_active_vf_idx(struct amdgpu_device *adev,
+				   unsigned int hw_sched_id,
+				   unsigned int *vf_idx);
 
 #endif
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched.c b/drivers/gpu/drm/amd/sriov/sriov_sched.c
index 268a6914f7a5..4fc1b4006640 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched.c
@@ -24,6 +24,7 @@
 
 #include "amdgpu.h"
 #include "sriov.h"
+#include "sriov_sched_switch.h"
 
 static void sriov_sched_reset_vf_runtime_state(struct sriov_sched_vf *vf);
 
@@ -38,6 +39,8 @@ sriov_sched_reset_vf_runtime_state(struct sriov_sched_vf *vf)
 {
 	vf->state = SRIOV_SCHED_VF_UNAVAILABLE;
 	vf->full_access_event = SRIOV_EVENT_INVALID;
+	vf->ws_mask = 0;
+	vf->hw_sched_mask = 0;
 	vf->full_access_start = 0;
 	vf->init_data_ready = false;
 	vf->in_full_access = false;
@@ -89,19 +92,37 @@ static int sriov_sched_sw_fini(struct amdgpu_device *adev)
 static int sriov_sched_hw_init(struct amdgpu_device *adev)
 {
 	struct sriov_sched *sched = &adev->sriov->sched;
+	int r;
 
 	if (!sched->sw_init)
 		return -EINVAL;
 
+	r = sriov_sched_copy_static_spatial_part_table(adev);
+	if (r)
+		return r;
+
+	r = sriov_sched_ws_init(adev);
+	if (r)
+		goto err_switch_fini;
+
 	sched->hw_init = true;
 
 	return 0;
+
+err_switch_fini:
+	sriov_sched_ws_fini(adev);
+	return r;
 }
 
 static int sriov_sched_hw_fini(struct amdgpu_device *adev)
 {
 	struct sriov_sched *sched = &adev->sriov->sched;
 
+	if (!sched->hw_init)
+		return 0;
+
+	sriov_sched_stop_all(adev);
+	sriov_sched_ws_fini(adev);
 	sched->hw_init = false;
 
 	return 0;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
index 11155c6539ed..eadce6abefca 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
@@ -28,15 +28,21 @@
 
 #include "amdgpu.h"
 #include "sriov.h"
+#include "sriov_sched_switch.h"
 #include "sriov_sched_event_dispatch.h"
 #include "sriov_sched_event_priv.h"
 
+#define SRIOV_SCHED_EXCLUSIVE_TIMEOUT_MS_1VF	3000
 #define SRIOV_SCHED_EXCLUSIVE_TIMEOUT_MS_COMMON	1500
 #define SRIOV_SCHED_EVENT_QUEUE_SIZE		256
 
 static unsigned int
 sriov_sched_full_access_timeout_ms(struct amdgpu_device *adev)
 {
+	struct sriov_sched *sched = &adev->sriov->sched;
+
+	if (sched->num_vf_per_gfx_sched == 1)
+		return SRIOV_SCHED_EXCLUSIVE_TIMEOUT_MS_1VF;
 	return SRIOV_SCHED_EXCLUSIVE_TIMEOUT_MS_COMMON;
 }
 
@@ -249,7 +255,7 @@ static bool sriov_sched_single_vf_path(struct amdgpu_device *adev)
 {
 	struct sriov_sched *sched = &adev->sriov->sched;
 
-	return sched->num_vfs == 1 ||
+	return sched->num_vf_per_gfx_sched == 1 ||
 	       sriov_sched_active_vf_count(sched) == 0;
 }
 
@@ -533,9 +539,7 @@ sriov_sched_handle_req_gpu_reset(struct amdgpu_device *adev,
 static void sriov_sched_rlc_enter_safe_mode_vf(struct amdgpu_device *adev,
 					       unsigned int vf_idx)
 {
-	struct sriov_sched_vf *vf =
-		sriov_sched_vf_slot(&adev->sriov->sched, vf_idx);
-	u32 xcc_mask = vf ? vf->xcc_mask : 0;
+	u32 xcc_mask = sriov_sched_get_xcc_mask_by_vf(adev, vf_idx);
 	int xcc_id;
 
 	if (!xcc_mask)
@@ -548,9 +552,7 @@ static void sriov_sched_rlc_enter_safe_mode_vf(struct amdgpu_device *adev,
 static void sriov_sched_rlc_exit_safe_mode_vf(struct amdgpu_device *adev,
 					      unsigned int vf_idx)
 {
-	struct sriov_sched_vf *vf =
-		sriov_sched_vf_slot(&adev->sriov->sched, vf_idx);
-	u32 xcc_mask = vf ? vf->xcc_mask : 0;
+	u32 xcc_mask = sriov_sched_get_xcc_mask_by_vf(adev, vf_idx);
 	int xcc_id;
 
 	if (!xcc_mask)
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_event.h b/drivers/gpu/drm/amd/sriov/sriov_sched_event.h
index 24cd5d0da7ad..8f274bd2c26b 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_event.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_event.h
@@ -36,6 +36,7 @@
 #include "sriov_gpuiov.h"
 #include "sriov_mailbox.h"
 #include "sriov_sched_event_data.h"
+#include "sriov_sched_switch.h"
 
 struct amdgpu_device;
 struct sriov_init_func;
@@ -100,10 +101,20 @@ struct sriov_sched_vf {
 
 struct sriov_sched {
 	unsigned int num_vfs;
+	unsigned int num_ws;
+	unsigned int num_spatial_partitions;
+	unsigned int num_vf_per_gfx_sched;
+	u32 time_quanta_option[SRIOV_GPUIOV_BLOCK_MAX];
 	bool setup_vf_timeslice;
 	bool sw_init;
 	bool hw_init;
 	bool event_enabled;
+	struct sriov_hw_state_machine
+		hw_state_machine[SRIOV_GPUIOV_MAX_CTRL_BLOCKS];
+	struct sriov_sched_ws
+		ws[SRIOV_SCHED_MAX_WS];
+	struct sriov_sched_spatial_part
+		spatial_parts[SRIOV_SCHED_MAX_SPATIAL_PARTITIONS];
 	struct workqueue_struct *wq;
 	struct work_struct work;
 	struct delayed_work timeout_work;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_switch.c b/drivers/gpu/drm/amd/sriov/sriov_sched_switch.c
new file mode 100644
index 000000000000..fccd33e49961
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_switch.c
@@ -0,0 +1,611 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+
+#include "amdgpu.h"
+#include "sriov.h"
+#include "sriov_sched_switch.h"
+
+int sriov_sched_apply_static_spatial_part_table(
+	struct amdgpu_device *adev,
+	const struct sriov_sched_spatial_part *table,
+	unsigned int table_len, unsigned int gfx_partition_count,
+	unsigned int gfx_sch0_hw_sched_id)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	unsigned int i;
+	u32 num_vf = sched->num_vfs;
+
+	if (!table || !table_len || !num_vf || !gfx_partition_count)
+		return -EINVAL;
+	if (num_vf % gfx_partition_count)
+		return -EINVAL;
+
+	memset(sched->spatial_parts, 0, sizeof(sched->spatial_parts));
+
+	sched->num_spatial_partitions = table_len;
+	sched->num_vf_per_gfx_sched = num_vf / gfx_partition_count;
+
+	for (i = 0; i < sched->num_spatial_partitions; i++) {
+		sched->spatial_parts[i].hw_sched_mask = table[i].hw_sched_mask;
+		sched->spatial_parts[i].idx_vf_mask =
+			(table[i].idx_vf_mask & ((1U << num_vf) - 1)) |
+			BIT(SRIOV_GPUIOV_PF_FUNC_ID);
+		sched->spatial_parts[i].xcc_mask =
+			table[i].hw_sched_mask >> gfx_sch0_hw_sched_id;
+	}
+
+	return sched->spatial_parts[0].idx_vf_mask &&
+	       sched->spatial_parts[0].hw_sched_mask ? 0 : -EINVAL;
+}
+
+int sriov_sched_copy_static_spatial_part_table(struct amdgpu_device *adev)
+{
+	if (!adev->sriov || !adev->sriov->gfx_funcs ||
+	    !adev->sriov->gfx_funcs->sched_copy_static_spatial_part_table)
+		return -EOPNOTSUPP;
+
+	return adev->sriov->gfx_funcs->sched_copy_static_spatial_part_table(adev);
+}
+
+static void
+sriov_sched_ws_clear_vf_mapping(struct sriov_sched *sched)
+{
+	unsigned int i;
+
+	for (i = 0; i < SRIOV_MAX_VF_SLOT; i++) {
+		sched->vfs[i].ws_mask = 0;
+		sched->vfs[i].hw_sched_mask = 0;
+		sched->vfs[i].xcc_mask = 0;
+		memset(sched->vfs[i].block_map, 0,
+		       sizeof(sched->vfs[i].block_map));
+	}
+}
+
+static void
+sriov_sched_vf_map_add(struct amdgpu_device *adev,
+		       struct sriov_sched_vf *vf,
+		       struct sriov_sched_spatial_part *spatial_part)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	unsigned int hw_sched_id;
+	unsigned int ws_idx;
+	enum sriov_gpuiov_sched_block sched_block;
+
+	vf->ws_mask |= spatial_part->ws_mask;
+	vf->hw_sched_mask |= spatial_part->hw_sched_mask;
+	vf->xcc_mask |= spatial_part->xcc_mask;
+
+	for (hw_sched_id = 0; hw_sched_id < gpuiov->num_ctrl_blocks;
+	     hw_sched_id++) {
+		if (!(vf->hw_sched_mask & BIT(hw_sched_id)))
+			continue;
+		if (!gpuiov->ctrl_blocks[hw_sched_id].enabled)
+			continue;
+
+		sched_block = gpuiov->ctrl_blocks[hw_sched_id].sched_block;
+		if (sched_block >= SRIOV_GPUIOV_BLOCK_MAX)
+			continue;
+
+		vf->block_map[sched_block].hw_sched_mask |= BIT(hw_sched_id);
+	}
+
+	for (ws_idx = 0; ws_idx < sched->num_ws; ws_idx++) {
+		if (!(spatial_part->ws_mask & BIT(ws_idx)))
+			continue;
+
+		sched_block = sched->ws[ws_idx].sched_block;
+		if (sched_block >= SRIOV_GPUIOV_BLOCK_MAX)
+			continue;
+
+		vf->block_map[sched_block].ws_mask |= BIT(ws_idx);
+	}
+}
+
+static void
+sriov_sched_part_mapping_init(struct amdgpu_device *adev)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_sched_spatial_part *part;
+	unsigned int idx_part;
+	unsigned int ws_idx;
+	unsigned int vf_idx;
+
+	sriov_sched_ws_clear_vf_mapping(sched);
+
+	for (idx_part = 0; idx_part < sched->num_spatial_partitions; idx_part++) {
+		part = &sched->spatial_parts[idx_part];
+		part->ws_mask = 0;
+
+		for (ws_idx = 0; ws_idx < sched->num_ws; ws_idx++) {
+			if (!sched->ws[ws_idx].enabled)
+				continue;
+			if (!(part->hw_sched_mask &
+			      sched->ws[ws_idx].hw_sched_mask))
+				continue;
+
+			part->ws_mask |= BIT(ws_idx);
+		}
+
+		for (vf_idx = 0; vf_idx <= SRIOV_GPUIOV_PF_FUNC_ID;
+		     vf_idx++) {
+			struct sriov_sched_vf *vf;
+
+			if (!(part->idx_vf_mask & BIT(vf_idx)))
+				continue;
+
+			vf = sriov_sched_vf_slot(sched, vf_idx);
+			if (!vf)
+				continue;
+
+			sriov_sched_vf_map_add(adev, vf, part);
+		}
+	}
+}
+
+static void
+sriov_sched_ws_init_hw_state_baseline(struct amdgpu_device *adev)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	unsigned int hw_sched_id;
+	unsigned int vf_idx;
+	unsigned int slot;
+
+	for (hw_sched_id = 0; hw_sched_id < SRIOV_GPUIOV_MAX_CTRL_BLOCKS;
+	     hw_sched_id++)
+		mutex_init(&sched->hw_state_machine[hw_sched_id].lock);
+
+	slot = gpuiov->num_vfs;
+	for (hw_sched_id = 0; hw_sched_id < gpuiov->num_ctrl_blocks;
+	     hw_sched_id++) {
+		if (!gpuiov->ctrl_blocks[hw_sched_id].enabled)
+			continue;
+
+		gpuiov->vf_gpu_states[slot * gpuiov->num_ctrl_blocks +
+				      hw_sched_id] =
+			SRIOV_GPUIOV_CMD_SHUTDOWN_GPU;
+	}
+
+	for (vf_idx = 0; vf_idx < gpuiov->num_vfs; vf_idx++) {
+		for (hw_sched_id = 0; hw_sched_id < gpuiov->num_ctrl_blocks;
+		     hw_sched_id++) {
+			if (!gpuiov->ctrl_blocks[hw_sched_id].enabled)
+				continue;
+
+			*sriov_gpuiov_vf_gpu_state(gpuiov, vf_idx,
+						   hw_sched_id) =
+				SRIOV_GPUIOV_CMD_SHUTDOWN_GPU;
+		}
+	}
+}
+
+static void
+sriov_sched_ws_fini_hw_state_baseline(struct amdgpu_device *adev)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	unsigned int hw_sched_id;
+
+	for (hw_sched_id = 0; hw_sched_id < SRIOV_GPUIOV_MAX_CTRL_BLOCKS;
+	     hw_sched_id++)
+		mutex_destroy(&sched->hw_state_machine[hw_sched_id].lock);
+}
+
+static int sriov_sched_ws_init_sw_config(struct amdgpu_device *adev)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	struct sriov_sched_ws *ws;
+	struct sriov_sched_spatial_part *part;
+	unsigned int ws_idx = 0;
+	unsigned int start_idx = 0;
+	unsigned int hw_sched_id;
+	unsigned int idx_part;
+	unsigned int i;
+	bool hit;
+
+	memset(sched->ws, 0, sizeof(sched->ws));
+	sched->num_ws = 0;
+
+	for (idx_part = 0; idx_part < sched->num_spatial_partitions; idx_part++) {
+		part = &sched->spatial_parts[idx_part];
+
+		for (hw_sched_id = 0; hw_sched_id < gpuiov->num_ctrl_blocks;
+		     hw_sched_id++) {
+			if (!(part->hw_sched_mask & BIT(hw_sched_id)))
+				continue;
+			if (!gpuiov->ctrl_blocks[hw_sched_id].enabled)
+				continue;
+
+			hit = false;
+			for (i = 0; i < sched->num_ws; i++) {
+				ws = &sched->ws[i];
+				if (!ws->enabled)
+					continue;
+				if (!(ws->hw_sched_mask & BIT(hw_sched_id)))
+					continue;
+				hit = true;
+				break;
+			}
+			if (hit)
+				continue;
+
+			for (i = start_idx; i < sched->num_ws; i++) {
+				ws = &sched->ws[i];
+				if (!ws->enabled)
+					continue;
+				if (ws->sched_block !=
+				    gpuiov->ctrl_blocks[hw_sched_id].sched_block)
+					continue;
+
+				ws->hw_sched_mask |= BIT(hw_sched_id);
+				hit = true;
+				break;
+			}
+			if (hit)
+				continue;
+
+			if (ws_idx >= SRIOV_SCHED_MAX_WS)
+				return -ENOSPC;
+
+			ws = &sched->ws[ws_idx];
+			ws->adev = adev;
+			ws->enabled = true;
+			ws->sched_block =
+				gpuiov->ctrl_blocks[hw_sched_id].sched_block;
+			ws->sched_mode =
+				gpuiov->ctrl_blocks[hw_sched_id].sched_mode;
+			ws->curr_idx_vf = SRIOV_GPUIOV_PF_FUNC_ID;
+			ws->curr_vf_state =
+				SRIOV_GPUIOV_CMD_SHUTDOWN_GPU;
+			ws->hw_sched_mask = BIT(hw_sched_id);
+			ws_idx++;
+			sched->num_ws = ws_idx;
+		}
+
+		start_idx = ws_idx;
+	}
+
+	return sched->num_ws ? 0 : -EINVAL;
+}
+
+int sriov_sched_ws_init(struct amdgpu_device *adev)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	struct sriov_sched_ws *ws;
+	unsigned int i;
+	int r;
+
+	if (!sched->sw_init || !adev->sriov->gpuiov.hw_init)
+		return -EINVAL;
+	if (!sched->num_spatial_partitions)
+		return -EINVAL;
+
+	r = sriov_sched_ws_init_sw_config(adev);
+	if (r)
+		return r;
+
+	r = sriov_sched_ws_remap_vf_assignment(adev);
+	if (r)
+		return r;
+
+	sriov_sched_ws_init_hw_state_baseline(adev);
+
+	for (i = 0; i < sched->num_ws; i++) {
+		ws = &sched->ws[i];
+		unsigned int hw_sched_id;
+
+		if (!ws->enabled)
+			break;
+
+		ws->funcs = NULL;
+		for (hw_sched_id = 0; hw_sched_id < gpuiov->num_ctrl_blocks;
+		     hw_sched_id++) {
+			if (!(ws->hw_sched_mask & BIT(hw_sched_id)))
+				continue;
+			if (!gpuiov->ctrl_blocks[hw_sched_id].enabled)
+				continue;
+
+			ws->sched_mode =
+				gpuiov->ctrl_blocks[hw_sched_id].sched_mode;
+			sched->hw_state_machine[hw_sched_id].mode =
+				SRIOV_HW_SCHED_MODE_MANUAL;
+		}
+
+		if (!ws->funcs || !ws->funcs->init)
+			continue;
+
+		r = ws->funcs->init(adev, ws);
+		if (r)
+			goto err_fini;
+	}
+
+	return 0;
+
+err_fini:
+	while (i--) {
+		ws = &sched->ws[i];
+		if (ws->enabled && ws->funcs &&
+		    ws->funcs->fini)
+			ws->funcs->fini(adev, ws);
+	}
+
+	return r;
+}
+
+void sriov_sched_ws_fini(struct amdgpu_device *adev)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_sched_ws *ws;
+	unsigned int i;
+
+	if (!sched->num_ws && !sched->num_spatial_partitions)
+		return;
+
+	for (i = 0; i < sched->num_ws; i++) {
+		ws = &sched->ws[i];
+		if (ws->enabled && ws->funcs &&
+		    ws->funcs->fini)
+			ws->funcs->fini(adev, ws);
+	}
+	sriov_sched_ws_fini_hw_state_baseline(adev);
+	memset(sched->ws, 0, sizeof(sched->ws));
+	memset(sched->spatial_parts, 0, sizeof(sched->spatial_parts));
+	sched->num_ws = 0;
+	sched->num_spatial_partitions = 0;
+	if (sched->sw_init)
+		sriov_sched_ws_clear_vf_mapping(sched);
+}
+
+int sriov_sched_ws_remap_vf_assignment(struct amdgpu_device *adev)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_sched_ws *ws;
+	struct sriov_sched_spatial_part *part;
+	unsigned int idx_part;
+	unsigned int ws_idx;
+	bool hit;
+
+	sriov_sched_ws_clear_vf_mapping(sched);
+
+	for (ws_idx = 0; ws_idx < sched->num_ws; ws_idx++)
+		sched->ws[ws_idx].allowed_vf_assignment = 0;
+
+	for (idx_part = 0; idx_part < sched->num_spatial_partitions; idx_part++) {
+		part = &sched->spatial_parts[idx_part];
+		part->ws_mask = 0;
+		hit = false;
+
+		for (ws_idx = 0; ws_idx < sched->num_ws; ws_idx++) {
+			ws = &sched->ws[ws_idx];
+			if (!ws->enabled)
+				continue;
+			if (!(ws->hw_sched_mask & part->hw_sched_mask))
+				continue;
+
+			ws->allowed_vf_assignment |= part->idx_vf_mask;
+			part->ws_mask |= BIT(ws_idx);
+			hit = true;
+		}
+
+		if (!hit)
+			return -EINVAL;
+	}
+
+	sriov_sched_part_mapping_init(adev);
+
+	return 0;
+}
+
+int sriov_sched_start(struct amdgpu_device *adev, unsigned int vf_idx)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	u32 ws_mask;
+	unsigned int i;
+	int r;
+
+	if (vf_idx >= sched->num_vfs)
+		return -EINVAL;
+
+	ws_mask = sched->vfs[vf_idx].ws_mask;
+	if (!ws_mask)
+		return -EINVAL;
+
+	for (i = 0; i < sched->num_ws; i++) {
+		if (!(ws_mask & BIT(i)))
+			continue;
+		if (!sched->ws[i].funcs ||
+		    !sched->ws[i].funcs->start)
+			return -EOPNOTSUPP;
+
+		r = sched->ws[i].funcs->start(
+			adev, &sched->ws[i]);
+		if (r)
+			return r;
+	}
+
+	return 0;
+}
+
+int sriov_sched_start_all(struct amdgpu_device *adev)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	unsigned int i;
+	int r;
+	int phase;
+
+	for (phase = 0; phase < 2; phase++) {
+		for (i = 0; i < sched->num_ws; i++) {
+			if (!sched->ws[i].enabled)
+				continue;
+			if (phase == 0 &&
+			    sched->ws[i].sched_block ==
+				    SRIOV_GPUIOV_BLOCK_GFX)
+				continue;
+			if (phase == 1 &&
+			    sched->ws[i].sched_block !=
+				    SRIOV_GPUIOV_BLOCK_GFX)
+				continue;
+			if (!sched->ws[i].funcs ||
+			    !sched->ws[i].funcs->start)
+				return -EOPNOTSUPP;
+
+			r = sched->ws[i].funcs->start(
+				adev, &sched->ws[i]);
+			if (r)
+				return r;
+		}
+	}
+
+	return 0;
+}
+
+int sriov_sched_stop(struct amdgpu_device *adev, unsigned int vf_idx)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	u32 ws_mask;
+	unsigned int i;
+	int r;
+
+	if (vf_idx >= sched->num_vfs)
+		return -EINVAL;
+
+	ws_mask = sched->vfs[vf_idx].ws_mask;
+	if (!ws_mask)
+		return -EINVAL;
+
+	for (i = 0; i < sched->num_ws; i++) {
+		if (!(ws_mask & BIT(i)))
+			continue;
+
+		if (!sched->ws[i].funcs ||
+		    !sched->ws[i].funcs->stop)
+			return -EOPNOTSUPP;
+
+		r = sched->ws[i].funcs->stop(
+			adev, &sched->ws[i]);
+		if (r)
+			return r;
+	}
+
+	return 0;
+}
+
+int sriov_sched_stop_all(struct amdgpu_device *adev)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	unsigned int i;
+	int r;
+
+	for (i = 0; i < sched->num_ws; i++) {
+		if (!sched->ws[i].enabled)
+			continue;
+		if (!sched->ws[i].funcs ||
+		    !sched->ws[i].funcs->stop)
+			return -EOPNOTSUPP;
+
+		r = sched->ws[i].funcs->stop(
+			adev, &sched->ws[i]);
+		if (r)
+			return r;
+	}
+
+	return 0;
+}
+
+int sriov_sched_add_vf(struct amdgpu_device *adev, unsigned int vf_idx)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	u32 ws_mask;
+	unsigned int i;
+	int r;
+
+	if (vf_idx >= sched->num_vfs)
+		return -EINVAL;
+
+	ws_mask = sched->vfs[vf_idx].ws_mask;
+	if (!ws_mask)
+		return -EINVAL;
+
+	for (i = 0; i < sched->num_ws; i++) {
+		if (!(ws_mask & BIT(i)))
+			continue;
+
+		if (!sched->ws[i].funcs ||
+		    !sched->ws[i].funcs->add_vf)
+			return -EOPNOTSUPP;
+
+		r = sched->ws[i].funcs->add_vf(
+			adev, &sched->ws[i], vf_idx);
+		if (r)
+			return r;
+	}
+
+	return 0;
+}
+
+int sriov_sched_remove_vf(struct amdgpu_device *adev, unsigned int vf_idx)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	u32 ws_mask;
+	unsigned int i;
+	int r;
+
+	if (vf_idx >= sched->num_vfs)
+		return -EINVAL;
+
+	ws_mask = sched->vfs[vf_idx].ws_mask;
+	if (!ws_mask)
+		return -EINVAL;
+
+	for (i = 0; i < sched->num_ws; i++) {
+		if (!(ws_mask & BIT(i)))
+			continue;
+
+		if (!sched->ws[i].funcs ||
+		    !sched->ws[i].funcs->remove_vf)
+			return -EOPNOTSUPP;
+
+		r = sched->ws[i].funcs->remove_vf(
+			adev, &sched->ws[i], vf_idx);
+		if (r)
+			return r;
+	}
+
+	return 0;
+}
+
+u32 sriov_sched_get_xcc_mask_by_vf(struct amdgpu_device *adev,
+				   unsigned int vf_idx)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_sched_vf *vf;
+
+	vf = sriov_sched_vf_slot(sched, vf_idx);
+	if (!vf)
+		return 0;
+
+	return vf->xcc_mask;
+}
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_switch.h b/drivers/gpu/drm/amd/sriov/sriov_sched_switch.h
new file mode 100644
index 000000000000..1d19a9dfd65f
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_switch.h
@@ -0,0 +1,196 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+
+#ifndef __SRIOV_SCHED_SWITCH_H__
+#define __SRIOV_SCHED_SWITCH_H__
+
+#include <linux/list.h>
+#include <linux/mutex.h>
+#include <linux/workqueue.h>
+
+#include "sriov_gpuiov.h"
+
+#define SRIOV_SCHED_MAX_WS \
+	SRIOV_GPUIOV_MAX_CTRL_BLOCKS
+#define SRIOV_SCHED_MAX_SPATIAL_PARTITIONS \
+	SRIOV_GPUIOV_MAX_CTRL_BLOCKS
+
+#define sriov_for_each_ws_id(_ws_id, _ws_mask) \
+	for ((_ws_id) = ffs(_ws_mask); (_ws_id)-- != 0; \
+	     (_ws_id) = ffs((_ws_mask) & BIT_MASK_UPPER(_ws_id + 1)))
+
+struct amdgpu_device;
+struct sriov_sched;
+struct sriov_sched_ws;
+
+struct sriov_sched_ws_funcs {
+	int (*init)(struct amdgpu_device *adev,
+		    struct sriov_sched_ws *ws);
+	void (*fini)(struct amdgpu_device *adev,
+		     struct sriov_sched_ws *ws);
+	int (*start)(struct amdgpu_device *adev,
+		     struct sriov_sched_ws *ws);
+	int (*stop)(struct amdgpu_device *adev,
+		    struct sriov_sched_ws *ws);
+	int (*add_vf)(struct amdgpu_device *adev,
+		      struct sriov_sched_ws *ws,
+		      unsigned int vf_idx);
+	int (*remove_vf)(struct amdgpu_device *adev,
+			 struct sriov_sched_ws *ws,
+			 unsigned int vf_idx);
+	int (*update_time_slice)(struct amdgpu_device *adev,
+				 struct sriov_sched_ws *ws,
+				 unsigned int vf_idx);
+};
+
+struct sriov_sched_ws_manual {
+	/* Serializes manual WorldSwitch processing. */
+	struct mutex lock;
+	struct delayed_work work;
+	bool initialized;
+};
+
+struct sriov_sched_ws {
+	struct amdgpu_device *adev;
+	bool enabled;
+	bool switch_running;
+	enum sriov_gpuiov_sched_block sched_block;
+	enum sriov_gpuiov_sched_mode sched_mode;
+	const struct sriov_sched_ws_funcs *funcs;
+	struct sriov_sched_ws_manual manual;
+	u32 curr_idx_vf;
+	u32 curr_vf_state;
+	u32 vf_inited;
+	u32 allowed_vf_assignment;
+	u32 hw_sched_mask;
+	u32 time_quanta_option;
+	bool use_active_status;
+	bool context_abnormal;
+};
+
+struct sriov_sched_spatial_part {
+	u32 idx_vf_mask;
+	u32 hw_sched_mask;
+	u32 xcc_mask;
+	u32 ws_mask;
+};
+
+enum sriov_hw_sched_mode {
+	SRIOV_HW_SCHED_MODE_MANUAL = 0,
+	SRIOV_HW_SCHED_MODE_AUTO,
+};
+
+struct sriov_hw_state_machine {
+	u32 cur_gpu_state;
+	u32 cur_vf_id;
+	enum sriov_hw_sched_mode mode;
+	/* Held while a state transition is in progress. */
+	struct mutex lock;
+	int (*goto_state)(struct amdgpu_device *adev, unsigned int target_vf,
+			  unsigned int hw_sched_id, u32 target_state);
+};
+
+int sriov_sched_copy_static_spatial_part_table(struct amdgpu_device *adev);
+int sriov_sched_apply_static_spatial_part_table(
+	struct amdgpu_device *adev,
+	const struct sriov_sched_spatial_part *table,
+	unsigned int table_len, unsigned int gfx_partition_count,
+	unsigned int gfx_sch0_hw_sched_id);
+int sriov_sched_ws_init(struct amdgpu_device *adev);
+void sriov_sched_ws_fini(struct amdgpu_device *adev);
+int sriov_sched_ws_remap_vf_assignment(struct amdgpu_device *adev);
+int sriov_sched_start(struct amdgpu_device *adev, unsigned int vf_idx);
+int sriov_sched_start_all(struct amdgpu_device *adev);
+int sriov_sched_stop(struct amdgpu_device *adev, unsigned int vf_idx);
+int sriov_sched_stop_all(struct amdgpu_device *adev);
+int sriov_sched_add_vf(struct amdgpu_device *adev, unsigned int vf_idx);
+int sriov_sched_remove_vf(struct amdgpu_device *adev, unsigned int vf_idx);
+void sriov_sched_dump_gpu_state(struct amdgpu_device *adev);
+
+int sriov_sched_update_time_slice(
+	struct amdgpu_device *adev,
+	enum sriov_gpuiov_sched_block sched_block,
+	unsigned int vf_idx);
+int sriov_sched_setup_vf_timeslice(
+	struct amdgpu_device *adev, unsigned int vf_idx,
+	u32 time_slice_us,
+	enum sriov_gpuiov_sched_block sched_block);
+u32 sriov_sched_get_gfx_time_slice(struct amdgpu_device *adev);
+int sriov_sched_ws_get_curr_vf(
+	struct amdgpu_device *adev,
+	struct sriov_sched_ws *ws,
+	unsigned int *vf_idx);
+int sriov_sched_ws_save(
+	struct amdgpu_device *adev,
+	struct sriov_sched_ws *ws);
+int sriov_sched_ws_load(
+	struct amdgpu_device *adev,
+	struct sriov_sched_ws *ws,
+	unsigned int vf_idx);
+bool sriov_sched_ws_vf_allowed(
+	struct sriov_sched_ws *ws,
+	unsigned int vf_idx);
+
+u32 sriov_sched_get_ws_mask(
+	struct amdgpu_device *adev, unsigned int vf_idx,
+	enum sriov_gpuiov_sched_block sched_block);
+u32 sriov_sched_get_hw_sched_mask_by_sched_block(
+	struct amdgpu_device *adev, unsigned int vf_idx,
+	enum sriov_gpuiov_sched_block sched_block);
+u32 sriov_sched_get_hw_sched_mask_by_vf(struct amdgpu_device *adev,
+					unsigned int vf_idx);
+u32 sriov_sched_get_xcc_mask_by_vf(struct amdgpu_device *adev,
+				   unsigned int vf_idx);
+int sriov_sched_context_init(struct amdgpu_device *adev,
+			     unsigned int vf_idx,
+			     enum sriov_gpuiov_sched_block sched_block);
+int sriov_sched_context_load(struct amdgpu_device *adev,
+			     unsigned int vf_idx,
+			     enum sriov_gpuiov_sched_block sched_block);
+int sriov_sched_context_save(struct amdgpu_device *adev,
+			     unsigned int vf_idx,
+			     enum sriov_gpuiov_sched_block sched_block);
+int sriov_sched_context_save_all(struct amdgpu_device *adev,
+				 enum sriov_gpuiov_sched_block sched_block);
+int sriov_sched_context_load_only(struct amdgpu_device *adev,
+				  unsigned int vf_idx,
+				  enum sriov_gpuiov_sched_block sched_block);
+int sriov_sched_context_switch_to_vf_saved(struct amdgpu_device *adev,
+					   unsigned int vf_idx,
+					   enum sriov_gpuiov_sched_block sched_block);
+int sriov_sched_context_clear_state(struct amdgpu_device *adev,
+				    unsigned int vf_idx,
+				    enum sriov_gpuiov_sched_block sched_block);
+bool sriov_sched_is_state_ok(struct amdgpu_device *adev, unsigned int ws_id);
+bool sriov_sched_all_states_ok(struct amdgpu_device *adev);
+int sriov_sched_get_abnormal_ws(struct amdgpu_device *adev);
+int sriov_sched_context_one_time_loop(struct amdgpu_device *adev,
+				      enum sriov_gpuiov_sched_block sched_block);
+int sriov_sched_shutdown_vf(struct amdgpu_device *adev,
+			    unsigned int vf_idx);
+int sriov_sched_reset(struct amdgpu_device *adev,
+		      unsigned int vf_idx,
+		      enum sriov_gpuiov_sched_block sched_block);
+
+#endif
-- 
2.34.1

