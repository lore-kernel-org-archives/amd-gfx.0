Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A599606A32F
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:57:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jdHYP0J5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE4E8112EDA;
	Fri,  4 Dec 2026 10:57:48 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011017.outbound.protection.outlook.com [52.101.57.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D9E8112ECE
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:57:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v+UqLYmYoe3uhYjDxsqGuIQGP4eMPpxDhLQEsEW7DbxlMl97j2RRcr6INRQXYyPUmdO5jFPSJ6Vo6fARBi/m6dhdPOxkDfAEtTnYtfntE6pFhlYhjEdSSkzhu69gH0vcWstZEDDsbsejvv5JBCfOzr94Kt6qPR6KmuNC66g6xPLJ/mxDuUjiwrKtG+2ZhvwkqSCFSeAiNkDcqcEY9szPGqFuI6jlj7KOwC8OoF5PK1e26++BaPGuJWLc7+AjAFd4VNwXANFjAz8R+W+ZzlGsAUAXgM8rsr0DWAU70EUR76gK1loo335NlvDwy1bYH5JYeap0egUvoruGFegKnAoHow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xqeMKe9V3ENFwKZbbejXZFXY7wPDCXLAmdkUOTBp6QM=;
 b=HLa/8mAv5OD/y2dIT8A43MptAUj0YTxG+ytxw1wAJFGRJQsEpvFvv1la0G/NJo8FTGyWkQdMePiPjVfLiDe0syAdfB5wy8qa4CNTxbvI08g9E61i/5A74kiCZRtTmrp3LkucK6pLuGgjkgIP1mcBxZuIk1ezepvAOCIuG2CxahGKPQ3cNsmSkf56BtjSCB9rkOjTUNw55cafDQk4mo2ONUvLBIAkvd6ZLdk5EmAeh/Gfvcgh2vpB0BnjMHO+mYnlyF4wDUJRuPxM7FXPV0Mo8s6IitZKBD22O6VJ6RtCxdtzyjzQIO7hVejVZVCvxw7SgnR4kppbVJLnaUXlWDxlWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xqeMKe9V3ENFwKZbbejXZFXY7wPDCXLAmdkUOTBp6QM=;
 b=jdHYP0J5mcJUZuE35QOfSm59r9qmQtTL2XGcoWYvLN9Sf2gXhi5RO1NOHfCscBYphHJrNa0Ssj+OpjyZ0EYLAEvCiviud08iP6p1cac51qBho/6pag9jy9rbzBCeQ6mgMdiGWODrPnRMF1SqPRKBX2UostJB+szyP1YFLrWWuB0=
Received: from CH0PR03CA0439.namprd03.prod.outlook.com (2603:10b6:610:10e::8)
 by SA5PPFD8C5D7E64.namprd12.prod.outlook.com
 (2603:10b6:80f:fc04::8e3) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Fri, 4 Dec 2026
 10:57:33 +0000
Received: from CH2PEPF000166BE.namprd04.prod.outlook.com
 (2603:10b6:610:10e:cafe::3a) by CH0PR03CA0439.outlook.office365.com
 (2603:10b6:610:10e::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:57:33 +0000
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
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:57:33 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:57:32 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:57:32 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:57:30 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 33/34] drm/amd/sriov: add manual world switch support
Date: Fri, 4 Dec 2026 18:57:29 +0800
Message-ID: <81d7bc19420de81a65fba9883bedcf6478cab831.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BE:EE_|SA5PPFD8C5D7E64:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f8b4540-5c9d-41a1-2291-08df51f56632
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|23010399003|376014|82310400026|261022113327099003|261021121427099003|261028144727099003|261026121527099003|261022075727099003|10067099003|56012099006|261102123227099003|261022115727099003|261021123027099003|261022105027099003|261026140227099003|261009223027099003|261009223327099003|261009221727099003|6133799003|22082099003|11063799006|18002099003|261009220027099003|261009221227099003|3023799007;
X-Microsoft-Antispam-Message-Info: Euuh/Z6EklrKF1qo9rFnchYYiNuFOnYaiQqLa3AAwnlbyNVmcnlKj+e4sIkd3kkNzfNx92O72FQvfucN2GGZiZAjf9SNvmShlYZG5eiqlkttEuFlEfV3Zf55Pw6w1W7tp4LwFsrPeyFyhOt4d+92aWr9/rHCqqp6r8Ils/71qc3lswAq5v1TLnMzfN5goMj5ci2IaGKmP9GXe1sSmc7jOnaPdZo1YIeL3rO64DKqxyf9MTumHklCNVF59inOvWAXC8usJZEEr8UcUqhW6eKolyHJyHK5ccbVXrRerH78APeCFiB7nvjC93/8mhS3q5uJdqD6BgePMBCCIaU65YiQdD0xiLD3dvquPw3ky6vXTDO/qZMB8Y92pXNsPlqbvJA7U5fd6bF4O06kr58bDOhwInMUKRuybkToSF/zXPdO1ZNv04SGPgFKjdy8JDGJjMovorWbjLEHiUN6E3GqbZDpKb+iTNHlOreJqXQEa13ysrJQdvv1JJTDADL3u4yQlvBJjrTHstVEvl4qkbf8q3hyHnYZjT+HdoReXJqxk/KwPpf86KLzATxi7dJA7CjXwT6BOcm1YN6IMjYgHO82i/EZdMY1x2phfqc8i4bZyxtW3kXYavGCD1QaPdkYRmlIzTFWoHyX/XW8v2tJsIu5xiaNHU7tPUcOqjwVSfHVzK9lh293Bjg53B8ahVIo/NhFIRTiGAv1qlXpsXqISZseQz7MLw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(23010399003)(376014)(82310400026)(261022113327099003)(261021121427099003)(261028144727099003)(261026121527099003)(261022075727099003)(10067099003)(56012099006)(261102123227099003)(261022115727099003)(261021123027099003)(261022105027099003)(261026140227099003)(261009223027099003)(261009223327099003)(261009221727099003)(6133799003)(22082099003)(11063799006)(18002099003)(261009220027099003)(261009221227099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: l5B+fUawsu2G8x0wGmHgd/YenciCuPSOwiirVTo2s6xmwD9zkUezxon/sF3hWcrzlPg4Zqp1uJV7pcuapw2o207ObeNCSLIVUchbTj9K0dwm8+J7sc954TVfau0Te8eFawhCXBdJm+a1HiZVoTGpkcVaLoZZ6MjEChMXmHoK6tKWbD0YiWkQOkcFU7yilTKWzNk0vCIzUWRuV90PCDzCKoe5Rc0F3HAdAeBQVZcnQ2b2xqIgODQ0Fpk+ar2d5hnuQP68YMnOeQY52GZ1H6z9AiM0VIZRxS/Mmc4Jv1vUTNLq8dVG/jFfEyMq0hI6atSPmQbniRWx7tr0WABmbeZOjFsY2YfJZoNl0M0J+s6shuP4td4FHaNRTxkfHWPq5L1L35l8oFog5aakOJD/8bDJQ5ryHJugCM82HDbUfRrlWdZjVHG/S2dAW82YU8ZoCE/i
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:57:33.2759 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f8b4540-5c9d-41a1-2291-08df51f56632
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166BE.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPFD8C5D7E64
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

Implement manual save/load/run/shutdown/reset world-switch actions and
connect them to scheduler lifecycle events for the single-VF baseline.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/Makefile            |   2 +
 drivers/gpu/drm/amd/sriov/sriov_gpuiov.c      |  40 +
 drivers/gpu/drm/amd/sriov/sriov_gpuiov.h      |   2 +
 drivers/gpu/drm/amd/sriov/sriov_hwsm.c        | 235 +++++
 drivers/gpu/drm/amd/sriov/sriov_hwsm.h        |  50 +
 drivers/gpu/drm/amd/sriov/sriov_sched.c       |  35 +
 drivers/gpu/drm/amd/sriov/sriov_sched_event.c | 262 ++++-
 .../gpu/drm/amd/sriov/sriov_sched_switch.c    | 953 ++++++++++++++++++
 .../gpu/drm/amd/sriov/sriov_sched_switch.h    |  19 +-
 .../gpu/drm/amd/sriov/sriov_sched_ws_manual.c | 512 ++++++++++
 .../gpu/drm/amd/sriov/sriov_sched_ws_manual.h |  33 +
 11 files changed, 2138 insertions(+), 5 deletions(-)
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_hwsm.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_hwsm.h
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_sched_ws_manual.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_sched_ws_manual.h

diff --git a/drivers/gpu/drm/amd/sriov/Makefile b/drivers/gpu/drm/amd/sriov/Makefile
index 456649b99199..e2b514ce7e66 100644
--- a/drivers/gpu/drm/amd/sriov/Makefile
+++ b/drivers/gpu/drm/amd/sriov/Makefile
@@ -38,6 +38,8 @@ AMD_SRIOV_FILES += ../sriov/sriov_sched.o
 AMD_SRIOV_FILES += ../sriov/sriov_sched_event.o
 AMD_SRIOV_FILES += ../sriov/sriov_sched_event_dispatch.o
 AMD_SRIOV_FILES += ../sriov/sriov_sched_event_handlers.o
+AMD_SRIOV_FILES += ../sriov/sriov_hwsm.o
+AMD_SRIOV_FILES += ../sriov/sriov_sched_ws_manual.o
 AMD_SRIOV_FILES += ../sriov/sriov_sched_switch.o
 AMD_SRIOV_FILES += ../sriov/sriov_psp_15_0_3.o
 AMD_SRIOV_FILES += ../sriov/sriov_ip_discovery.o
diff --git a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
index b86273822b3c..3a4ffe442dc2 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
@@ -322,6 +322,45 @@ static int sriov_gpuiov_hw_fini(struct amdgpu_device *adev)
 	return 0;
 }
 
+const char *sriov_gpuiov_cmd_name(u32 cmd)
+{
+	switch (cmd) {
+	case SRIOV_GPUIOV_CMD_IDLE_GPU:
+		return "IDLE";
+	case SRIOV_GPUIOV_CMD_SAVE_GPU_STATE:
+		return "SAVE";
+	case SRIOV_GPUIOV_CMD_LOAD_GPU_STATE:
+		return "LOAD";
+	case SRIOV_GPUIOV_CMD_RUN_GPU:
+		return "RUN";
+	case SRIOV_GPUIOV_CMD_INIT_GPU:
+		return "INIT";
+	case SRIOV_GPUIOV_CMD_SAVE_RLCV_STATE:
+		return "SAVE_RLCV";
+	case SRIOV_GPUIOV_CMD_LOAD_RLCV_STATE:
+		return "LOAD_RLCV";
+	case SRIOV_GPUIOV_CMD_CLEAR_VF_STATE:
+		return "CLEAR_VF";
+	case SRIOV_GPUIOV_CMD_SHUTDOWN_GPU:
+		return "SHUTDOWN";
+	default:
+		return "UNKNOWN";
+	}
+}
+
+void sriov_gpuiov_format_vf(unsigned int vf_idx, char *buf, size_t buflen)
+{
+	if (!buf || !buflen)
+		return;
+
+	if (vf_idx == SRIOV_GPUIOV_INVALID_FUNC_ID)
+		scnprintf(buf, buflen, "none");
+	else if (vf_idx == SRIOV_GPUIOV_PF_FUNC_ID)
+		scnprintf(buf, buflen, "PF");
+	else
+		scnprintf(buf, buflen, "VF%u", vf_idx);
+}
+
 int sriov_gpuiov_set_vf_access(struct amdgpu_device *adev,
 			       unsigned int vf_idx, u32 access_mode)
 {
@@ -400,6 +439,7 @@ static int sriov_gpuiov_wait_cmd_complete(struct amdgpu_device *adev,
 	dev_warn(adev->dev,
 		 "SR-IOV GPUIOV: command timeout hw_sched=%u\n",
 		 hw_sched_id);
+	sriov_sched_dump_gpu_state(adev);
 
 	return -ETIMEDOUT;
 }
diff --git a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.h b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.h
index 00bf4f07abef..055f4b61b24e 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.h
@@ -158,6 +158,8 @@ sriov_gpuiov_hw_sched_active(struct sriov_gpuiov *gpuiov,
 	     (_id) = ffs((_mask) & BIT_MASK_UPPER(_id + 1)))
 
 extern const struct sriov_init_func sriov_gpuiov_func;
+const char *sriov_gpuiov_cmd_name(u32 cmd);
+void sriov_gpuiov_format_vf(unsigned int vf_idx, char *buf, size_t buflen);
 bool sriov_gpuiov_is_cmd_complete(struct amdgpu_device *adev,
 				  unsigned int hw_sched_id);
 int sriov_gpuiov_set_vf_access(struct amdgpu_device *adev,
diff --git a/drivers/gpu/drm/amd/sriov/sriov_hwsm.c b/drivers/gpu/drm/amd/sriov/sriov_hwsm.c
new file mode 100644
index 000000000000..82eaca028eba
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_hwsm.c
@@ -0,0 +1,235 @@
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
+ * Per-hw_sched IOV command state machine (goto_state manual).
+ */
+
+#include "amdgpu.h"
+#include "sriov.h"
+#include "sriov_hwsm.h"
+
+#define SRIOV_WS_LOOP_LIMIT	20
+
+static int sriov_ws_hw_sched_cmd(struct amdgpu_device *adev,
+				 struct sriov_gpuiov *gpuiov,
+				 struct sriov_hw_state_machine *hwsm,
+				 unsigned int hw_sched_id,
+				 unsigned int vf_idx, u32 cmd)
+{
+	int r;
+
+	r = sriov_gpuiov_cmd_vf(adev, BIT(hw_sched_id), vf_idx, cmd);
+	if (r)
+		return r;
+
+	*sriov_gpuiov_vf_gpu_state(gpuiov, vf_idx, hw_sched_id) = cmd;
+	hwsm->cur_gpu_state = cmd;
+	hwsm->cur_vf_id = vf_idx;
+	sriov_hw_sched_sync_ctrl_blocks(adev, hw_sched_id);
+
+	return 0;
+}
+
+void sriov_hw_sched_sync_ctrl_blocks(struct amdgpu_device *adev,
+				     unsigned int hw_sched_id)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	struct sriov_hw_state_machine *hwsm;
+	struct sriov_gpuiov_ctrl_block *ctrl_block;
+
+	if (hw_sched_id >= gpuiov->num_ctrl_blocks ||
+	    !gpuiov->ctrl_blocks[hw_sched_id].enabled)
+		return;
+
+	hwsm = &sched->hw_state_machine[hw_sched_id];
+	ctrl_block = &gpuiov->ctrl_blocks[hw_sched_id];
+	ctrl_block->cur_gpu_state = hwsm->cur_gpu_state;
+	ctrl_block->cur_vf_id = hwsm->cur_vf_id;
+}
+
+int sriov_goto_state_manual(struct amdgpu_device *adev,
+			    unsigned int target_vf,
+			    unsigned int hw_sched_id,
+			    u32 target_state)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	struct sriov_hw_state_machine *hwsm;
+	unsigned int cur_vf;
+	u32 cur_state;
+	unsigned int next_vf;
+	u32 next_state;
+	unsigned int loop = SRIOV_WS_LOOP_LIMIT;
+	int r = 0;
+
+	if (hw_sched_id >= gpuiov->num_ctrl_blocks ||
+	    !gpuiov->ctrl_blocks[hw_sched_id].enabled)
+		return -EINVAL;
+
+	hwsm = &sched->hw_state_machine[hw_sched_id];
+
+	if (!mutex_trylock(&hwsm->lock))
+		return -EBUSY;
+
+	while (hwsm->cur_gpu_state != target_state ||
+	       hwsm->cur_vf_id != target_vf) {
+		cur_vf = hwsm->cur_vf_id;
+		cur_state = hwsm->cur_gpu_state;
+		next_vf = cur_vf;
+
+		if (!loop--) {
+			dev_err(adev->dev,
+				"SR-IOV WS: infinite loop hw_sched=%u\n",
+				hw_sched_id);
+			r = -ELOOP;
+			goto ws_exit;
+		}
+
+		switch (cur_state) {
+		case SRIOV_GPUIOV_CMD_IDLE_GPU:
+			next_state = SRIOV_GPUIOV_CMD_SAVE_GPU_STATE;
+			break;
+
+		case SRIOV_GPUIOV_CMD_SAVE_GPU_STATE:
+			if (target_state == SRIOV_GPUIOV_CMD_SHUTDOWN_GPU &&
+			    cur_vf == target_vf) {
+				next_state = SRIOV_GPUIOV_CMD_SHUTDOWN_GPU;
+				break;
+			}
+			goto shutdown_gpu_manual;
+		case SRIOV_GPUIOV_CMD_SHUTDOWN_GPU:
+shutdown_gpu_manual:
+			if (target_state == SRIOV_GPUIOV_CMD_SHUTDOWN_GPU &&
+			    cur_vf != target_vf &&
+			    *sriov_gpuiov_vf_gpu_state(gpuiov, target_vf, hw_sched_id) ==
+			    SRIOV_GPUIOV_CMD_SAVE_GPU_STATE) {
+				next_state = SRIOV_GPUIOV_CMD_SHUTDOWN_GPU;
+			} else if (*sriov_gpuiov_vf_gpu_state(gpuiov, target_vf, hw_sched_id) ==
+				   SRIOV_GPUIOV_CMD_SAVE_GPU_STATE) {
+				next_state = SRIOV_GPUIOV_CMD_LOAD_GPU_STATE;
+			} else {
+				next_state = SRIOV_GPUIOV_CMD_INIT_GPU;
+			}
+			next_vf = target_vf;
+			break;
+
+		case SRIOV_GPUIOV_CMD_LOAD_GPU_STATE:
+		case SRIOV_GPUIOV_CMD_INIT_GPU:
+			next_state = SRIOV_GPUIOV_CMD_RUN_GPU;
+			break;
+
+		case SRIOV_GPUIOV_CMD_RUN_GPU:
+			next_state = SRIOV_GPUIOV_CMD_IDLE_GPU;
+			break;
+
+		default:
+			dev_warn(adev->dev,
+				 "SR-IOV WS: unknown GPU state %u hw_sched=%u\n",
+				 cur_state, hw_sched_id);
+			r = -EINVAL;
+			goto ws_exit;
+		}
+
+		r = sriov_ws_hw_sched_cmd(adev, gpuiov, hwsm, hw_sched_id,
+					  next_vf, next_state);
+		if (r)
+			goto ws_exit;
+	}
+
+ws_exit:
+	if (r)
+		sriov_sched_dump_gpu_state(adev);
+	mutex_unlock(&hwsm->lock);
+
+	return r;
+}
+
+int sriov_hwsm_run(struct amdgpu_device *adev,
+		   unsigned int vf_idx,
+		   unsigned int hw_sched_id)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	struct sriov_sched_vf *vf;
+	struct sriov_hw_state_machine *hwsm;
+	u32 target_state;
+	int r;
+
+	if (vf_idx != SRIOV_GPUIOV_PF_FUNC_ID &&
+	    vf_idx < sched->num_vfs)
+		vf = &sched->vfs[vf_idx];
+	else
+		vf = NULL;
+
+	hwsm = &sched->hw_state_machine[hw_sched_id];
+	if (!hwsm->goto_state)
+		return -EINVAL;
+
+	if (hwsm->cur_gpu_state == SRIOV_GPUIOV_CMD_RUN_GPU &&
+	    sriov_is_hw_sched_type_gfx(adev, hw_sched_id)) {
+		r = sriov_ws_hw_sched_cmd(adev, gpuiov, hwsm, hw_sched_id,
+					  hwsm->cur_vf_id,
+					  SRIOV_GPUIOV_CMD_IDLE_GPU);
+		if (r) {
+			sriov_sched_dump_gpu_state(adev);
+			return r;
+		}
+	}
+
+	if (vf && vf->skip_run)
+		target_state = SRIOV_GPUIOV_CMD_LOAD_GPU_STATE;
+	else
+		target_state = SRIOV_GPUIOV_CMD_RUN_GPU;
+
+	return hwsm->goto_state(adev, vf_idx, hw_sched_id, target_state);
+}
+
+int sriov_hwsm_pause(struct amdgpu_device *adev,
+		     unsigned int vf_idx,
+		     unsigned int hw_sched_id)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_hw_state_machine *hwsm =
+		&sched->hw_state_machine[hw_sched_id];
+
+	if (!hwsm->goto_state)
+		return -EINVAL;
+
+	return hwsm->goto_state(adev, vf_idx, hw_sched_id,
+				SRIOV_GPUIOV_CMD_SAVE_GPU_STATE);
+}
+
+int sriov_hwsm_shutdown(struct amdgpu_device *adev,
+			unsigned int vf_idx,
+			unsigned int hw_sched_id)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_hw_state_machine *hwsm =
+		&sched->hw_state_machine[hw_sched_id];
+
+	if (!hwsm->goto_state)
+		return -EINVAL;
+
+	return hwsm->goto_state(adev, vf_idx, hw_sched_id,
+				SRIOV_GPUIOV_CMD_SHUTDOWN_GPU);
+}
diff --git a/drivers/gpu/drm/amd/sriov/sriov_hwsm.h b/drivers/gpu/drm/amd/sriov/sriov_hwsm.h
new file mode 100644
index 000000000000..d852ca31c7c1
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_hwsm.h
@@ -0,0 +1,50 @@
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
+#ifndef __SRIOV_HWSM_H__
+#define __SRIOV_HWSM_H__
+
+#include "sriov_sched_event.h"
+
+struct amdgpu_device;
+
+void sriov_sched_dump_gpu_state(struct amdgpu_device *adev);
+
+int sriov_goto_state_manual(struct amdgpu_device *adev,
+			    unsigned int target_vf,
+			    unsigned int hw_sched_id,
+			    u32 target_state);
+void sriov_hw_sched_sync_ctrl_blocks(struct amdgpu_device *adev,
+				     unsigned int hw_sched_id);
+
+int sriov_hwsm_run(struct amdgpu_device *adev,
+		   unsigned int vf_idx,
+		   unsigned int hw_sched_id);
+int sriov_hwsm_pause(struct amdgpu_device *adev,
+		     unsigned int vf_idx,
+		     unsigned int hw_sched_id);
+int sriov_hwsm_shutdown(struct amdgpu_device *adev,
+			unsigned int vf_idx,
+			unsigned int hw_sched_id);
+#endif
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched.c b/drivers/gpu/drm/amd/sriov/sriov_sched.c
index 4fc1b4006640..1c07c756d7f6 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched.c
@@ -41,9 +41,15 @@ sriov_sched_reset_vf_runtime_state(struct sriov_sched_vf *vf)
 	vf->full_access_event = SRIOV_EVENT_INVALID;
 	vf->ws_mask = 0;
 	vf->hw_sched_mask = 0;
+	memset(vf->block_map, 0, sizeof(vf->block_map));
+	memset(vf->time_slice, 0, sizeof(vf->time_slice));
 	vf->full_access_start = 0;
+	vf->used_time_full_access = 0;
 	vf->init_data_ready = false;
 	vf->in_full_access = false;
+	vf->unshutdown = false;
+	vf->skip_run = false;
+	vf->auto_run = false;
 	vf->guest_gpu_init_flags = 0;
 	vf->guest_crit_region_caps = 0;
 	vf->guest_crit_region_version = 0;
@@ -62,6 +68,8 @@ static int sriov_sched_sw_init(struct amdgpu_device *adev)
 	for (i = 0; i < SRIOV_MAX_VF_SLOT; i++)
 		sriov_sched_reset_vf_runtime_state(&sched->vfs[i]);
 
+	sched->setup_vf_timeslice = true;
+
 	sriov_sched_event_queue_init(adev);
 
 	r = sriov_sched_event_queue_process_init(adev);
@@ -92,19 +100,40 @@ static int sriov_sched_sw_fini(struct amdgpu_device *adev)
 static int sriov_sched_hw_init(struct amdgpu_device *adev)
 {
 	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
+	u32 gfx_time_slice_us;
+	unsigned int i;
 	int r;
 
 	if (!sched->sw_init)
 		return -EINVAL;
 
+	if (vfmgr->hw_init) {
+		for (i = 0; i < vfmgr->num_vfs; i++)
+			sched->vfs[i].state = SRIOV_SCHED_VF_AVAILABLE;
+	}
+
 	r = sriov_sched_copy_static_spatial_part_table(adev);
 	if (r)
 		return r;
 
+	gfx_time_slice_us = sriov_sched_get_gfx_time_slice(adev);
+	for (i = 0; i < sched->num_vfs; i++)
+		sched->vfs[i].time_slice[SRIOV_GPUIOV_BLOCK_GFX] =
+			gfx_time_slice_us;
+	sched->vfs[SRIOV_GPUIOV_PF_FUNC_ID].time_slice[
+		SRIOV_GPUIOV_BLOCK_GFX] = gfx_time_slice_us;
+
 	r = sriov_sched_ws_init(adev);
 	if (r)
 		goto err_switch_fini;
 
+	r = sriov_sched_context_init(
+		adev, SRIOV_GPUIOV_PF_FUNC_ID,
+		SRIOV_GPUIOV_BLOCK_ALL);
+	if (r)
+		goto err_switch_fini;
+
 	sched->hw_init = true;
 
 	return 0;
@@ -130,6 +159,12 @@ static int sriov_sched_hw_fini(struct amdgpu_device *adev)
 
 static int sriov_sched_late_init(struct amdgpu_device *adev)
 {
+	int r;
+
+	r = sriov_sched_context_save_all(adev, SRIOV_GPUIOV_BLOCK_ALL);
+	if (r)
+		return r;
+
 	return sriov_sched_event_queue_process_start(adev);
 }
 
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
index eadce6abefca..f6d73acc9360 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
@@ -27,6 +27,7 @@
 #include <linux/slab.h>
 
 #include "amdgpu.h"
+#include "amdgpu_psp.h"
 #include "sriov.h"
 #include "sriov_sched_switch.h"
 #include "sriov_sched_event_dispatch.h"
@@ -52,7 +53,6 @@ static int sriov_sched_sanitize_queue_event(struct amdgpu_device *adev,
 {
 	struct sriov_sched *sched = &adev->sriov->sched;
 	const struct sriov_sched_event_desc *desc;
-
 	if (!sched->hw_init || !sched->wq)
 		return -EINVAL;
 	if (!sriov_sched_vf_idx_valid(sched, vf_idx))
@@ -467,6 +467,14 @@ sriov_sched_handle_req_gpu_init(struct amdgpu_device *adev,
 			return r;
 	}
 
+	r = sriov_sched_context_init(adev, vf_idx, sched_block);
+	if (r) {
+		dev_err(adev->dev,
+			"SR-IOV sched: VF%u context_init failed r=%d\n",
+			vf_idx, r);
+		return r;
+	}
+
 	if (!vf->init_data_ready) {
 		r = sriov_vfmgr_update_init_data(adev, vf_idx);
 		if (r)
@@ -507,6 +515,14 @@ sriov_sched_handle_req_gpu_fini(struct amdgpu_device *adev,
 		return -EINVAL;
 	}
 
+	r = sriov_sched_remove_vf(adev, vf_idx);
+	if (r)
+		return r;
+
+	r = sriov_sched_context_load(adev, vf_idx, sched_block);
+	if (r)
+		return r;
+
 	sched->req_gpu_fini_cnt++;
 
 	return 0;
@@ -525,6 +541,10 @@ sriov_sched_handle_req_gpu_reset(struct amdgpu_device *adev,
 	    vf->state != SRIOV_SCHED_VF_ACTIVE)
 		return -EINVAL;
 
+	r = sriov_sched_context_init(adev, vf_idx, sched_block);
+	if (r)
+		return r;
+
 	r = sriov_vfmgr_update_pf2vf_message(adev, vf_idx);
 	if (r)
 		return r;
@@ -581,6 +601,7 @@ void sriov_sched_exit_full_access_timeout(struct amdgpu_device *adev,
 {
 	struct sriov_sched *sched = &adev->sriov->sched;
 	struct sriov_sched_vf *vf = &sched->vfs[vf_idx];
+	int r;
 
 	if (!vf->in_full_access)
 		return;
@@ -598,9 +619,34 @@ void sriov_sched_exit_full_access_timeout(struct amdgpu_device *adev,
 		SRIOV_VF_ACCESS_DOORBELL |
 		SRIOV_VF_ACCESS_MMIO_REG_WRITE);
 
+	if (!adev->sriov->nbio_funcs ||
+	    !adev->sriov->nbio_funcs->gpuiov_set_vf_access)
+		sriov_sched_context_save(
+			adev, vf_idx, SRIOV_GPUIOV_BLOCK_ALL);
+
+	r = sriov_sched_reset(adev, vf_idx, SRIOV_GPUIOV_BLOCK_ALL);
+	if (r)
+		goto out;
+
+	/*
+	 * Match normal exit_full_access: skip one_time_loop on the single-VF
+	 * path. GFX time_slice is U32_MAX there and would block the timeout
+	 * worker for ~71 minutes.
+	 */
+	if (!sriov_sched_single_vf_path(adev) && !sched->lock_world_switch) {
+		r = sriov_sched_context_one_time_loop(adev, vf_idx);
+		if (r)
+			dev_warn(adev->dev,
+				 "SR-IOV sched: VF%u one-time loop failed after FA timeout r=%d\n",
+				 vf_idx, r);
+	}
+
+out:
 	sriov_sched_psp_set_mb_int(adev, vf_idx, false);
 	sriov_sched_toggle_rlcg_vf_interface(adev, vf_idx, false);
 	sriov_sched_clear_full_access(adev, vf_idx);
+	if (!r)
+		sriov_sched_start(adev, vf_idx);
 	sched->full_access_timeout_cnt++;
 }
 
@@ -609,13 +655,27 @@ int sriov_sched_handle_orphan_vf(struct amdgpu_device *adev,
 {
 	struct sriov_sched *sched = &adev->sriov->sched;
 	struct sriov_sched_vf *vf = &sched->vfs[vf_idx];
+	int r;
 
 	if (vf->state != SRIOV_SCHED_VF_ACTIVE)
 		return 0;
 
+	r = sriov_sched_remove_vf(adev, vf_idx);
+	if (r)
+		return r;
+
+	r = sriov_sched_context_load_only(
+		adev, vf_idx, SRIOV_GPUIOV_BLOCK_ALL);
+	if (r)
+		dev_warn(adev->dev,
+			 "SR-IOV sched: switch to orphan VF%u failed r=%d\n",
+			 vf_idx, r);
+
 	vf->state = SRIOV_SCHED_VF_AVAILABLE;
 
-	return 0;
+	r = sriov_sched_reset(
+		adev, vf_idx, SRIOV_GPUIOV_BLOCK_ALL);
+	return r;
 }
 
 int sriov_sched_enter_full_access(struct amdgpu_device *adev,
@@ -624,6 +684,7 @@ int sriov_sched_enter_full_access(struct amdgpu_device *adev,
 	struct sriov_sched *sched = &adev->sriov->sched;
 	struct sriov_sched_vf *vf = &sched->vfs[event->idx_vf];
 	bool rlc_safe_entered = false;
+	bool sched_stopped = false;
 	int r;
 
 	if (vf->in_full_access) {
@@ -631,6 +692,72 @@ int sriov_sched_enter_full_access(struct amdgpu_device *adev,
 		return -EBUSY;
 	}
 
+	r = sriov_sched_stop(adev, event->idx_vf);
+	if (r)
+		return r;
+	sched_stopped = true;
+
+	if (!sriov_sched_ws_mask_states_ok(adev, vf->ws_mask)) {
+		int ws_id = sriov_sched_get_abnormal_ws_in_mask(adev,
+								vf->ws_mask);
+		struct sriov_sched_ws *abnormal_ws = NULL;
+
+		if (ws_id >= 0)
+			abnormal_ws = &sched->ws[ws_id];
+
+		if (abnormal_ws) {
+			dev_warn(adev->dev,
+				 "SR-IOV sched: VF%u hung on block %u when stopping WS for %s\n",
+				 abnormal_ws->curr_idx_vf,
+				 abnormal_ws->sched_block,
+				 sriov_sched_event_get_desc(event->id)->name);
+		}
+
+		if (event->id == SRIOV_EVENT_REQ_GPU_FINI && abnormal_ws &&
+		    event->idx_vf == abnormal_ws->curr_idx_vf) {
+			int reset_r, ready_r;
+
+			dev_warn(adev->dev,
+				 "SR-IOV sched: VF%u REQ_GPU_FINI unblock (abnormal WS block=%u curr_state=%s)\n",
+				 event->idx_vf, abnormal_ws->sched_block,
+				 sriov_gpuiov_cmd_name(abnormal_ws->curr_vf_state));
+
+			reset_r = sriov_sched_reset(
+				adev, event->idx_vf,
+				SRIOV_GPUIOV_BLOCK_ALL);
+			ready_r = sriov_mailbox_send_ready_to_access(
+				adev, event->idx_vf);
+
+			return ready_r ? ready_r : (reset_r ? reset_r : -EIO);
+		}
+
+		{
+			unsigned int reset_vf = event->idx_vf;
+
+			if (abnormal_ws)
+				reset_vf = abnormal_ws->curr_idx_vf;
+
+			if (reset_vf == SRIOV_GPUIOV_PF_FUNC_ID) {
+				dev_err(adev->dev,
+					"SR-IOV sched: enter FA aborted: abnormal WS on PF for %s\n",
+					sriov_sched_event_get_desc(event->id)->name);
+				r = -EIO;
+				goto err_restart_sched;
+			}
+
+			sriov_sched_reset(
+				adev, reset_vf, SRIOV_GPUIOV_BLOCK_ALL);
+
+			if (!sriov_sched_ws_mask_states_ok(adev, vf->ws_mask)) {
+				dev_err(adev->dev,
+					"SR-IOV sched: enter FA aborted: WS still abnormal after reset VF%u\n",
+					reset_vf);
+				r = -EIO;
+				goto err_restart_sched;
+			}
+		}
+	}
+
 	if (event->id == SRIOV_EVENT_REQ_GPU_INIT ||
 	    event->id == SRIOV_EVENT_REQ_GPU_RESET) {
 		r = sriov_sched_handle_orphan_vf(adev, event->idx_vf);
@@ -655,6 +782,10 @@ int sriov_sched_enter_full_access(struct amdgpu_device *adev,
 		r = sriov_sched_handle_req_gpu_init(adev,
 						    event->idx_vf,
 						    event->sched_block);
+		if (r)
+			dev_err(adev->dev,
+				"SR-IOV sched: VF%u REQ_GPU_INIT failed r=%d\n",
+				event->idx_vf, r);
 		break;
 	case SRIOV_EVENT_REQ_GPU_FINI:
 		r = sriov_sched_handle_req_gpu_fini(adev,
@@ -673,6 +804,15 @@ int sriov_sched_enter_full_access(struct amdgpu_device *adev,
 	if (r)
 		goto err_close_gates;
 
+	if (!sriov_sched_ws_mask_states_ok(adev, vf->ws_mask)) {
+		dev_err(adev->dev,
+			"SR-IOV sched: VF%u hung after %s handler, abort FA\n",
+			event->idx_vf,
+			sriov_sched_event_get_desc(event->id)->name);
+		r = -EIO;
+		goto err_close_gates;
+	}
+
 	vf->in_full_access = true;
 	vf->full_access_event = event->id;
 	vf->full_access_start = jiffies;
@@ -702,6 +842,8 @@ int sriov_sched_enter_full_access(struct amdgpu_device *adev,
 err_disable_mb_int:
 	sriov_sched_psp_set_mb_int(adev, event->idx_vf, false);
 err_restart_sched:
+	if (sched_stopped)
+		sriov_sched_reset(adev, event->idx_vf, SRIOV_GPUIOV_BLOCK_ALL);
 	return r;
 }
 
@@ -712,6 +854,14 @@ sriov_sched_handle_rel_gpu_init(struct amdgpu_device *adev,
 {
 	struct sriov_sched *sched = &adev->sriov->sched;
 	struct sriov_sched_vf *vf = &sched->vfs[vf_idx];
+	int r;
+
+	r = 0;
+	if (!skip_save) {
+		r = sriov_sched_context_save(adev, vf_idx, sched_block);
+		if (r)
+			return r;
+	}
 
 	vf->state = SRIOV_SCHED_VF_ACTIVE;
 	sched->rel_gpu_init_cnt++;
@@ -728,6 +878,16 @@ sriov_sched_handle_rel_gpu_fini(struct amdgpu_device *adev,
 	struct sriov_sched_vf *vf = &sched->vfs[vf_idx];
 	int r;
 
+	r = sriov_sched_context_save(adev, vf_idx, SRIOV_GPUIOV_BLOCK_ALL);
+	if (r)
+		return r;
+
+	if (!sched->lock_world_switch) {
+		r = sriov_sched_shutdown_vf(adev, vf_idx);
+		if (r)
+			return r;
+	}
+
 	if (adev->sriov->psp_funcs && adev->sriov->psp_funcs->clear_vf_fw) {
 		r = adev->sriov->psp_funcs->clear_vf_fw(adev, vf_idx);
 		if (r)
@@ -746,6 +906,7 @@ int sriov_sched_exit_full_access(struct amdgpu_device *adev,
 {
 	struct sriov_sched *sched = &adev->sriov->sched;
 	struct sriov_sched_vf *vf = &sched->vfs[event->idx_vf];
+	bool vf_init = false;
 	bool one_vf = false;
 	int r = 0;
 	int cleanup_r;
@@ -766,6 +927,24 @@ int sriov_sched_exit_full_access(struct amdgpu_device *adev,
 			adev, event->idx_vf, one_vf, event->sched_block);
 		if (cleanup_r && !r)
 			r = cleanup_r;
+		vf_init = true;
+		if (!cleanup_r &&
+		    !sriov_sched_cp_sched_state(adev, event->idx_vf)) {
+			vf_init = false;
+			if (one_vf) {
+				cleanup_r = sriov_sched_context_save(
+					adev, event->idx_vf,
+					SRIOV_GPUIOV_BLOCK_GFX);
+				if (cleanup_r && !r)
+					r = cleanup_r;
+			}
+			if (!cleanup_r) {
+				cleanup_r = sriov_sched_shutdown_vf(
+					adev, event->idx_vf);
+				if (cleanup_r && !r)
+					r = cleanup_r;
+			}
+		}
 		break;
 	case SRIOV_EVENT_REL_GPU_FINI:
 		sriov_sched_close_full_access_gates(
@@ -791,11 +970,74 @@ int sriov_sched_exit_full_access(struct amdgpu_device *adev,
 	if (cleanup_r && !r)
 		r = cleanup_r;
 
+	if (r || !sriov_sched_ws_mask_states_ok(adev, vf->ws_mask)) {
+		int ws_id = sriov_sched_get_abnormal_ws_in_mask(adev,
+								vf->ws_mask);
+
+		dev_warn(adev->dev,
+			 "SR-IOV sched: hung detected on VF%u exit full access r=%d ws_ok=%d abnormal_ws=%d\n",
+			 event->idx_vf, r,
+			 sriov_sched_ws_mask_states_ok(adev, vf->ws_mask),
+			 ws_id);
+		if (ws_id >= 0) {
+			struct sriov_sched_ws *abws = &sched->ws[ws_id];
+
+			dev_warn(adev->dev,
+				 "SR-IOV sched: abnormal ws=%u block=%u curr_vf=%u state=%s\n",
+				 ws_id, abws->sched_block, abws->curr_idx_vf,
+				 sriov_gpuiov_cmd_name(abws->curr_vf_state));
+		}
+		vf_init = false;
+		sriov_sched_reset(
+			adev, event->idx_vf, SRIOV_GPUIOV_BLOCK_ALL);
+	}
+
+	if (adev->sriov->psp_funcs &&
+	    adev->sriov->psp_funcs->get_mb_int_status) {
+		bool mb_enabled;
+		u32 mb_status;
+		int mb_r;
+
+		mb_r = adev->sriov->psp_funcs->get_mb_int_status(
+			adev, event->idx_vf, &mb_enabled, &mb_status);
+		if (mb_r) {
+			dev_warn(adev->dev,
+				 "SR-IOV sched: VF%u PSP mailbox status read failed r=%d\n",
+				 event->idx_vf, mb_r);
+		} else if (mb_status & SRIOV_MBSTATUS_ERRSTATUS_MASK) {
+			dev_warn(adev->dev,
+				 "SR-IOV sched: VF%u PSP mailbox error status=0x%x enabled=%d\n",
+				 event->idx_vf,
+				 mb_status & SRIOV_MBSTATUS_ERRSTATUS_MASK,
+				 mb_enabled);
+		}
+	}
+
 	cleanup_r = sriov_sched_psp_set_mb_int(adev, event->idx_vf, false);
 	if (cleanup_r && !r)
 		r = cleanup_r;
 
+	if (event->id == SRIOV_EVENT_REL_GPU_INIT && vf_init) {
+		cleanup_r = sriov_sched_add_vf(adev, event->idx_vf);
+		if (cleanup_r) {
+			dev_warn(adev->dev,
+				 "SR-IOV sched: VF%u REL_GPU_INIT add_vf failed r=%d\n",
+				 event->idx_vf, cleanup_r);
+			if (!r)
+				r = cleanup_r;
+			vf_init = false;
+			sriov_sched_reset(
+				adev, event->idx_vf,
+				SRIOV_GPUIOV_BLOCK_ALL);
+		}
+	}
+
 out_clear_full_access:
+	if (!r && !one_vf && !sched->lock_world_switch &&
+	    (event->id == SRIOV_EVENT_REL_GPU_INIT ||
+	     event->id == SRIOV_EVENT_REL_GPU_FINI))
+		r = sriov_sched_context_one_time_loop(adev, event->idx_vf);
+
 	sriov_sched_clear_full_access(adev, event->idx_vf);
 
 	return r ? r : SRIOV_SCHED_EVENT_CONTINUE;
@@ -892,9 +1134,25 @@ static void sriov_sched_process_event(struct amdgpu_device *adev)
 
 		spin_lock_irqsave(&sched->lock, flags);
 		has_queued_events = sched->event_enabled &&
+				    !sched->lock_world_switch &&
 				    !list_empty(&sched->event_queue);
 		spin_unlock_irqrestore(&sched->lock, flags);
 	} while (has_queued_events);
+
+	if (sched->lock_world_switch)
+		return;
+
+	if (!sched->logical_sched_fa_mask) {
+		sriov_sched_start_all(adev);
+	} else {
+		unsigned int i;
+
+		for (i = 0; i < sched->num_vfs; i++) {
+			if (!sriov_sched_any_share_engine_vf_in_full_access(
+				    sched, i))
+				sriov_sched_start(adev, i);
+		}
+	}
 }
 
 static void sriov_sched_work(struct work_struct *work)
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_switch.c b/drivers/gpu/drm/amd/sriov/sriov_sched_switch.c
index fccd33e49961..b3068586f055 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_switch.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_switch.c
@@ -22,9 +22,14 @@
  *
  */
 
+#include <linux/delay.h>
+
 #include "amdgpu.h"
 #include "sriov.h"
+#include "sriov_hwsm.h"
 #include "sriov_sched_switch.h"
+#include "sriov_sched_ws_manual.h"
+#include "sriov_sched_event.h"
 
 int sriov_sched_apply_static_spatial_part_table(
 	struct amdgpu_device *adev,
@@ -330,6 +335,7 @@ int sriov_sched_ws_init(struct amdgpu_device *adev)
 
 			ws->sched_mode =
 				gpuiov->ctrl_blocks[hw_sched_id].sched_mode;
+			ws->funcs = &sriov_sched_ws_manual_funcs;
 			sched->hw_state_machine[hw_sched_id].mode =
 				SRIOV_HW_SCHED_MODE_MANUAL;
 		}
@@ -609,3 +615,950 @@ u32 sriov_sched_get_xcc_mask_by_vf(struct amdgpu_device *adev,
 
 	return vf->xcc_mask;
 }
+
+#define SRIOV_SCHED_DEFAULT_GFX_TIME_SLICE_US	6000
+#define SRIOV_SCHED_1VF_GFX_TIME_SLICE_US		U32_MAX
+#define SRIOV_SCHED_1VF_SELF_SWITCH_US		(500 * 1000)
+
+static bool sriov_sched_pf_active(struct amdgpu_device *adev)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+
+	return sched->vfs[SRIOV_GPUIOV_PF_FUNC_ID].state ==
+	       SRIOV_SCHED_VF_ACTIVE;
+}
+
+u32 sriov_sched_get_gfx_time_slice(struct amdgpu_device *adev)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	u32 num_vf = sched->num_vf_per_gfx_sched;
+
+	if (num_vf > 1 || sriov_sched_pf_active(adev))
+		return SRIOV_SCHED_DEFAULT_GFX_TIME_SLICE_US;
+	if (num_vf == 1) {
+		if (adev->sriov->flags & SRIOV_FLAG_DISABLE_SELF_SWITCH)
+			return SRIOV_SCHED_1VF_GFX_TIME_SLICE_US;
+
+		return SRIOV_SCHED_1VF_SELF_SWITCH_US;
+	}
+
+	return SRIOV_SCHED_1VF_GFX_TIME_SLICE_US;
+}
+
+int sriov_sched_setup_vf_timeslice(
+	struct amdgpu_device *adev, unsigned int vf_idx,
+	u32 time_slice_us,
+	enum sriov_gpuiov_sched_block sched_block)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+
+	if (sched_block != SRIOV_GPUIOV_BLOCK_GFX)
+		return 0;
+	if (vf_idx != SRIOV_GPUIOV_PF_FUNC_ID &&
+	    vf_idx >= sched->num_vfs)
+		return -EINVAL;
+
+	if (vf_idx != SRIOV_GPUIOV_PF_FUNC_ID)
+		sched->vfs[vf_idx].time_slice[sched_block] = time_slice_us;
+
+	return 0;
+}
+
+int sriov_sched_ws_get_curr_vf(
+	struct amdgpu_device *adev,
+	struct sriov_sched_ws *ws,
+	unsigned int *vf_idx)
+{
+	unsigned int hw_sched_id;
+	int r;
+
+	if (!ws || !vf_idx)
+		return -EINVAL;
+
+	*vf_idx = ws->curr_idx_vf;
+	if (!ws->use_active_status || !ws->switch_running)
+		return 0;
+
+	hw_sched_id = __ffs(ws->hw_sched_mask);
+	if (!hw_sched_id)
+		return 0;
+	hw_sched_id--;
+
+	r = sriov_gpuiov_get_active_vf_idx(adev, hw_sched_id, vf_idx);
+	if (r)
+		*vf_idx = ws->curr_idx_vf;
+
+	return 0;
+}
+
+int sriov_sched_update_time_slice(
+	struct amdgpu_device *adev,
+	enum sriov_gpuiov_sched_block sched_block,
+	unsigned int vf_idx)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	u32 ws_mask;
+	unsigned int i;
+	int r;
+
+	if (vf_idx != SRIOV_GPUIOV_PF_FUNC_ID &&
+	    vf_idx >= sched->num_vfs)
+		return -EINVAL;
+
+	if (sched_block == SRIOV_GPUIOV_BLOCK_ALL) {
+		for (i = 0; i < SRIOV_GPUIOV_BLOCK_MAX; i++) {
+			r = sriov_sched_update_time_slice(adev, i, vf_idx);
+			if (r)
+				return r;
+		}
+		return 0;
+	}
+
+	ws_mask = sriov_sched_get_ws_mask(adev, vf_idx, sched_block);
+	for (i = 0; i < sched->num_ws; i++) {
+		if (!(ws_mask & BIT(i)))
+			continue;
+		if (!sched->ws[i].enabled || !sched->ws[i].funcs ||
+		    !sched->ws[i].funcs->update_time_slice)
+			continue;
+
+		r = sched->ws[i].funcs->update_time_slice(
+			adev, &sched->ws[i], vf_idx);
+		if (r)
+			return r;
+	}
+
+	return 0;
+}
+
+static bool
+sriov_sched_ws_valid_func_id(struct sriov_gpuiov *gpuiov, unsigned int vf_idx)
+{
+	return vf_idx < gpuiov->num_vfs ||
+	       vf_idx == SRIOV_GPUIOV_PF_FUNC_ID;
+}
+
+bool sriov_sched_ws_vf_allowed(
+	struct sriov_sched_ws *ws,
+	unsigned int vf_idx)
+{
+	if (vf_idx == SRIOV_GPUIOV_PF_FUNC_ID)
+		return true;
+
+	return ws->allowed_vf_assignment & BIT(vf_idx);
+}
+
+void sriov_sched_dump_gpu_state(struct amdgpu_device *adev)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	unsigned int hw_sched_id;
+
+	for (hw_sched_id = 0; hw_sched_id < gpuiov->num_ctrl_blocks;
+	     hw_sched_id++) {
+		char hwsm_vf[16], ctrl_vf[16];
+
+		if (!sriov_gpuiov_hw_sched_active(gpuiov, hw_sched_id))
+			continue;
+
+		sriov_gpuiov_format_vf(
+			sched->hw_state_machine[hw_sched_id].cur_vf_id,
+			hwsm_vf, sizeof(hwsm_vf));
+		sriov_gpuiov_format_vf(
+			gpuiov->ctrl_blocks[hw_sched_id].cur_vf_id,
+			ctrl_vf, sizeof(ctrl_vf));
+
+		dev_err(adev->dev,
+			"SR-IOV WS dump: hw_sched=%u mode=%u hwsm(%s@%s) ctrl(%s@%s)\n",
+			hw_sched_id,
+			sched->hw_state_machine[hw_sched_id].mode,
+			hwsm_vf,
+			sriov_gpuiov_cmd_name(
+				sched->hw_state_machine[hw_sched_id].cur_gpu_state),
+			ctrl_vf,
+			sriov_gpuiov_cmd_name(
+				gpuiov->ctrl_blocks[hw_sched_id].cur_gpu_state));
+	}
+}
+
+static void sriov_sched_ws_mark_abnormal(struct sriov_sched_ws *ws)
+{
+	ws->context_abnormal = true;
+}
+
+int sriov_sched_ws_save(
+	struct amdgpu_device *adev,
+	struct sriov_sched_ws *ws)
+{
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	unsigned int vf_idx;
+	unsigned int hw_sched_id;
+	u32 state;
+	bool mark_bad = false;
+	int r;
+
+	if (!ws->enabled)
+		return 0;
+	if (!sriov_sched_ws_vf_allowed(ws, ws->curr_idx_vf))
+		return 0;
+
+	state = ws->curr_vf_state;
+	if (state != SRIOV_GPUIOV_CMD_RUN_GPU &&
+	    state != SRIOV_GPUIOV_CMD_SHUTDOWN_GPU)
+		return -EINVAL;
+
+	if (state != SRIOV_GPUIOV_CMD_RUN_GPU)
+		return 0;
+
+	vf_idx = ws->curr_idx_vf;
+	sriov_gpuiov_for_each_hw_sched_id(hw_sched_id,
+					  ws->hw_sched_mask) {
+		if (!sriov_gpuiov_hw_sched_active(gpuiov, hw_sched_id))
+			continue;
+		r = sriov_hwsm_pause(adev, vf_idx, hw_sched_id);
+		if (r)
+			mark_bad = true;
+	}
+	if (mark_bad) {
+		sriov_sched_ws_mark_abnormal(ws);
+		ws->curr_vf_state = SRIOV_GPUIOV_CMD_SHUTDOWN_GPU;
+		return -EIO;
+	}
+
+	ws->curr_vf_state = SRIOV_GPUIOV_CMD_SAVE_GPU_STATE;
+	return 0;
+}
+
+static int
+sriov_sched_ws_init_ctx(
+	struct amdgpu_device *adev,
+	struct sriov_sched_ws *ws,
+	unsigned int vf_idx)
+{
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	unsigned int hw_sched_id;
+	u32 state;
+	bool mark_bad = false;
+	char tgt_lbl[16];
+	int r;
+
+	if (!ws->enabled)
+		return 0;
+	if (!sriov_sched_ws_vf_allowed(ws, vf_idx))
+		return 0;
+
+	state = ws->curr_vf_state;
+	if (state != SRIOV_GPUIOV_CMD_SAVE_GPU_STATE &&
+	    state != SRIOV_GPUIOV_CMD_SHUTDOWN_GPU) {
+		sriov_gpuiov_format_vf(vf_idx, tgt_lbl, sizeof(tgt_lbl));
+		dev_warn(adev->dev,
+			 "SR-IOV WS: ws_init_ctx block=%u target=%s bad ws_state=%s\n",
+			 ws->sched_block, tgt_lbl,
+			 sriov_gpuiov_cmd_name(state));
+		return -EINVAL;
+	}
+
+	ws->curr_idx_vf = vf_idx;
+	if (vf_idx != SRIOV_GPUIOV_PF_FUNC_ID)
+		ws->vf_inited |= BIT(vf_idx);
+
+	sriov_gpuiov_for_each_hw_sched_id(hw_sched_id,
+					  ws->hw_sched_mask) {
+		if (!sriov_gpuiov_hw_sched_active(gpuiov, hw_sched_id))
+			continue;
+		r = sriov_hwsm_run(adev, vf_idx, hw_sched_id);
+		if (r)
+			mark_bad = true;
+	}
+	if (mark_bad) {
+		sriov_sched_ws_mark_abnormal(ws);
+		ws->curr_vf_state = SRIOV_GPUIOV_CMD_SHUTDOWN_GPU;
+		return -EIO;
+	}
+
+	ws->curr_vf_state = SRIOV_GPUIOV_CMD_RUN_GPU;
+	return 0;
+}
+
+int sriov_sched_ws_load(
+	struct amdgpu_device *adev,
+	struct sriov_sched_ws *ws,
+	unsigned int vf_idx)
+{
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	unsigned int hw_sched_id;
+	u32 state;
+	bool mark_bad = false;
+	char tgt_lbl[16];
+	int r;
+
+	if (!ws->enabled)
+		return 0;
+	if (!sriov_sched_ws_vf_allowed(ws, vf_idx))
+		return 0;
+
+	state = ws->curr_vf_state;
+	if (state != SRIOV_GPUIOV_CMD_SAVE_GPU_STATE &&
+	    state != SRIOV_GPUIOV_CMD_SHUTDOWN_GPU) {
+		sriov_gpuiov_format_vf(vf_idx, tgt_lbl, sizeof(tgt_lbl));
+		dev_warn(adev->dev,
+			 "SR-IOV WS: ws_load block=%u target=%s bad ws_state=%s\n",
+			 ws->sched_block, tgt_lbl,
+			 sriov_gpuiov_cmd_name(state));
+		return -EINVAL;
+	}
+
+	ws->curr_idx_vf = vf_idx;
+
+	sriov_gpuiov_for_each_hw_sched_id(hw_sched_id,
+					  ws->hw_sched_mask) {
+		if (!sriov_gpuiov_hw_sched_active(gpuiov, hw_sched_id))
+			continue;
+		r = sriov_hwsm_run(adev, vf_idx, hw_sched_id);
+		if (r)
+			mark_bad = true;
+	}
+	if (mark_bad) {
+		sriov_sched_ws_mark_abnormal(ws);
+		ws->switch_running = false;
+		ws->curr_vf_state = SRIOV_GPUIOV_CMD_SHUTDOWN_GPU;
+		return -EIO;
+	}
+
+	ws->curr_vf_state = SRIOV_GPUIOV_CMD_RUN_GPU;
+	return 0;
+}
+
+static int
+sriov_sched_ws_shutdown(
+	struct amdgpu_device *adev,
+	struct sriov_sched_ws *ws,
+	unsigned int vf_idx)
+{
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	unsigned int hw_sched_id;
+	bool mark_bad = false;
+	int r;
+
+	if (!ws->enabled)
+		return 0;
+	if (!sriov_sched_ws_vf_allowed(ws, vf_idx))
+		return 0;
+
+	sriov_gpuiov_for_each_hw_sched_id(hw_sched_id,
+					  ws->hw_sched_mask) {
+		if (!sriov_gpuiov_hw_sched_active(gpuiov, hw_sched_id))
+			continue;
+		r = sriov_hwsm_shutdown(adev, vf_idx, hw_sched_id);
+		if (r)
+			mark_bad = true;
+	}
+	if (mark_bad) {
+		sriov_sched_ws_mark_abnormal(ws);
+		return -EIO;
+	}
+
+	if (ws->curr_idx_vf == vf_idx)
+		ws->curr_idx_vf = SRIOV_GPUIOV_PF_FUNC_ID;
+	if (vf_idx != SRIOV_GPUIOV_PF_FUNC_ID)
+		ws->vf_inited &= ~BIT(vf_idx);
+	ws->curr_vf_state = SRIOV_GPUIOV_CMD_SHUTDOWN_GPU;
+
+	return 0;
+}
+
+static int
+sriov_sched_ws_reset(
+	struct amdgpu_device *adev,
+	struct sriov_sched_ws *ws,
+	unsigned int vf_idx)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	unsigned int hw_sched_id;
+	unsigned int tmp_vf_idx;
+	bool mark_bad = false;
+	int r;
+
+	if (!ws->enabled)
+		return 0;
+	if (!sriov_sched_ws_vf_allowed(ws, vf_idx))
+		return 0;
+
+	if (ws->sched_block == SRIOV_GPUIOV_BLOCK_GFX) {
+		sriov_gpuiov_for_each_hw_sched_id(hw_sched_id,
+						  ws->hw_sched_mask) {
+			if (!sriov_gpuiov_hw_sched_active(gpuiov, hw_sched_id))
+				continue;
+
+			r = sriov_gpuiov_load_rlcv_state(
+				adev, hw_sched_id, vf_idx);
+			if (r) {
+				dev_warn(adev->dev,
+					 "SR-IOV WS: ws_reset load_rlcv failed hw_sched=%u vf=%u r=%d\n",
+					 hw_sched_id, vf_idx, r);
+				return r;
+			}
+		}
+	}
+
+	sriov_gpuiov_for_each_hw_sched_id(hw_sched_id,
+					  ws->hw_sched_mask) {
+		struct sriov_hw_state_machine *hwsm =
+			&sched->hw_state_machine[hw_sched_id];
+
+		hwsm->cur_gpu_state = SRIOV_GPUIOV_CMD_SAVE_GPU_STATE;
+
+		for (tmp_vf_idx = 0; tmp_vf_idx < sched->num_vfs;
+		     tmp_vf_idx++) {
+			if (sched->vfs[tmp_vf_idx].state !=
+			    SRIOV_SCHED_VF_ACTIVE)
+				continue;
+
+			*sriov_gpuiov_vf_gpu_state(gpuiov, tmp_vf_idx,
+						   hw_sched_id) =
+				SRIOV_GPUIOV_CMD_SAVE_GPU_STATE;
+		}
+
+		if (!sriov_gpuiov_hw_sched_active(gpuiov, hw_sched_id))
+			continue;
+
+		r = sriov_hwsm_shutdown(adev, vf_idx, hw_sched_id);
+		if (r) {
+			dev_warn(adev->dev,
+				 "SR-IOV WS: ws_reset shutdown failed hw_sched=%u vf=%u r=%d\n",
+				 hw_sched_id, vf_idx, r);
+			mark_bad = true;
+		}
+	}
+
+	if (mark_bad) {
+		sriov_sched_ws_mark_abnormal(ws);
+		return -EIO;
+	}
+
+	ws->switch_running = false;
+	ws->context_abnormal = false;
+	if (ws->curr_idx_vf == vf_idx)
+		ws->curr_idx_vf = SRIOV_GPUIOV_PF_FUNC_ID;
+	if (vf_idx != SRIOV_GPUIOV_PF_FUNC_ID)
+		ws->vf_inited &= ~BIT(vf_idx);
+	ws->curr_vf_state = SRIOV_GPUIOV_CMD_SHUTDOWN_GPU;
+
+	return 0;
+}
+
+static bool
+sriov_sched_context_block_matches(
+	struct sriov_sched_ws *ws,
+	enum sriov_gpuiov_sched_block sched_block)
+{
+	return sched_block == SRIOV_GPUIOV_BLOCK_ALL ||
+	       ws->sched_block == sched_block;
+}
+
+u32 sriov_sched_get_ws_mask(
+	struct amdgpu_device *adev, unsigned int vf_idx,
+	enum sriov_gpuiov_sched_block sched_block)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_sched_vf *vf;
+
+	vf = sriov_sched_vf_slot(sched, vf_idx);
+	if (!vf)
+		return 0;
+
+	if (sched_block == SRIOV_GPUIOV_BLOCK_ALL)
+		return vf->ws_mask;
+
+	if (sched_block >= SRIOV_GPUIOV_BLOCK_MAX)
+		return 0;
+
+	return vf->block_map[sched_block].ws_mask;
+}
+
+u32 sriov_sched_get_hw_sched_mask_by_vf(struct amdgpu_device *adev,
+					unsigned int vf_idx)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_sched_vf *vf;
+
+	vf = sriov_sched_vf_slot(sched, vf_idx);
+	if (!vf)
+		return 0;
+
+	return vf->hw_sched_mask;
+}
+
+u32 sriov_sched_get_hw_sched_mask_by_sched_block(
+	struct amdgpu_device *adev, unsigned int vf_idx,
+	enum sriov_gpuiov_sched_block sched_block)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_sched_vf *vf;
+
+	vf = sriov_sched_vf_slot(sched, vf_idx);
+	if (!vf)
+		return 0;
+
+	if (sched_block == SRIOV_GPUIOV_BLOCK_ALL)
+		return vf->hw_sched_mask;
+
+	if (sched_block >= SRIOV_GPUIOV_BLOCK_MAX)
+		return 0;
+
+	return vf->block_map[sched_block].hw_sched_mask;
+}
+
+bool sriov_sched_is_state_ok(struct amdgpu_device *adev, unsigned int ws_id)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+
+	if (ws_id >= sched->num_ws)
+		return false;
+
+	if (!sched->ws[ws_id].enabled)
+		return true;
+
+	return !sched->ws[ws_id].context_abnormal;
+}
+
+bool sriov_sched_ws_mask_states_ok(struct amdgpu_device *adev, u32 ws_mask)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	unsigned int i;
+
+	for (i = 0; i < sched->num_ws; i++) {
+		if (!(ws_mask & BIT(i)))
+			continue;
+		if (!sriov_sched_is_state_ok(adev, i))
+			return false;
+	}
+
+	return true;
+}
+
+bool sriov_sched_all_states_ok(struct amdgpu_device *adev)
+{
+	return sriov_sched_ws_mask_states_ok(adev, ~0U);
+}
+
+int sriov_sched_get_abnormal_ws_in_mask(struct amdgpu_device *adev, u32 ws_mask)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	unsigned int i;
+
+	for (i = 0; i < sched->num_ws; i++) {
+		if (!(ws_mask & BIT(i)))
+			continue;
+		if (!sriov_sched_is_state_ok(adev, i))
+			return (int)i;
+	}
+
+	return -ENOENT;
+}
+
+int sriov_sched_get_abnormal_ws(struct amdgpu_device *adev)
+{
+	return sriov_sched_get_abnormal_ws_in_mask(adev, ~0U);
+}
+
+static int sriov_sched_world_context_one_time_loop(
+	struct amdgpu_device *adev,
+	struct sriov_sched_ws *ws)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	unsigned int idx_vf;
+	u32 time_slice;
+	int r;
+
+	if (ws->sched_block != SRIOV_GPUIOV_BLOCK_GFX)
+		return 0;
+
+	for (idx_vf = 0; idx_vf <= SRIOV_GPUIOV_PF_FUNC_ID; idx_vf++) {
+		struct sriov_sched_vf *vf;
+
+		if (!sriov_sched_vf_idx_valid(sched, idx_vf))
+			continue;
+		if (!sriov_sched_ws_vf_allowed(ws, idx_vf))
+			continue;
+
+		vf = &sched->vfs[idx_vf];
+		if (vf->unshutdown)
+			continue;
+		if (vf->state != SRIOV_SCHED_VF_ACTIVE)
+			continue;
+
+		time_slice = sched->vfs[idx_vf].time_slice[ws->sched_block];
+		if (!time_slice)
+			continue;
+
+		r = sriov_sched_ws_load(adev, ws, idx_vf);
+		if (r)
+			return r;
+
+		/* Single-VF GFX uses U32_MAX; do not sleep "forever" here. */
+		if (time_slice != U32_MAX)
+			usleep_range(time_slice, time_slice + 100);
+
+		r = sriov_sched_ws_save(adev, ws);
+		if (r)
+			return r;
+	}
+
+	return 0;
+}
+
+int sriov_sched_context_one_time_loop(
+	struct amdgpu_device *adev,
+	unsigned int vf_idx)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	u32 ws_mask;
+	unsigned int i;
+	int r;
+
+	if (sriov_sched_active_vf_count(sched) == 0)
+		return 0;
+
+	if (!sriov_sched_vf_idx_valid(sched, vf_idx))
+		return -EINVAL;
+
+	ws_mask = sched->vfs[vf_idx].ws_mask;
+	if (!ws_mask)
+		return 0;
+
+	for (i = 0; i < sched->num_ws; i++) {
+		if (!(ws_mask & BIT(i)))
+			continue;
+
+		r = sriov_sched_world_context_one_time_loop(adev, &sched->ws[i]);
+		if (r)
+			goto failed;
+	}
+
+	return 0;
+
+failed:
+	dev_warn(adev->dev,
+		 "SR-IOV sched: VF%u one-time loop failed r=%d, reset VF\n",
+		 vf_idx, r);
+	if (sriov_sched_reset(adev, vf_idx, SRIOV_GPUIOV_BLOCK_ALL))
+		return r;
+	return 0;
+}
+
+int sriov_sched_context_save_all(
+	struct amdgpu_device *adev,
+	enum sriov_gpuiov_sched_block sched_block)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	unsigned int i;
+	int r;
+
+	if (!gpuiov->hw_init)
+		return -EINVAL;
+
+	for (i = 0; i < sched->num_ws; i++) {
+		if (!sriov_sched_context_block_matches(
+			    &sched->ws[i], sched_block))
+			continue;
+
+		r = sriov_sched_ws_save(
+			adev, &sched->ws[i]);
+		if (r)
+			return r;
+	}
+
+	return 0;
+}
+
+int sriov_sched_context_save(
+	struct amdgpu_device *adev, unsigned int vf_idx,
+	enum sriov_gpuiov_sched_block sched_block)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	u32 ws_mask;
+	unsigned int i;
+	int r;
+
+	if (!gpuiov->hw_init)
+		return -EINVAL;
+	if (!sriov_sched_ws_valid_func_id(gpuiov, vf_idx))
+		return -EINVAL;
+
+	ws_mask =
+		sriov_sched_get_ws_mask(
+			adev, vf_idx, sched_block);
+	if (!ws_mask)
+		return -EINVAL;
+
+	for (i = 0; i < sched->num_ws; i++) {
+		if (!(ws_mask & BIT(i)))
+			continue;
+		if (!sriov_sched_context_block_matches(
+			    &sched->ws[i], sched_block))
+			continue;
+
+		r = sriov_sched_ws_save(
+			adev, &sched->ws[i]);
+		if (r)
+			return r;
+	}
+
+	return 0;
+}
+
+int sriov_sched_context_init(
+	struct amdgpu_device *adev, unsigned int vf_idx,
+	enum sriov_gpuiov_sched_block sched_block)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	struct sriov_sched_ws *ws;
+	u32 ws_mask;
+	unsigned int ws_id;
+	int r;
+
+	if (!gpuiov->hw_init)
+		return -EINVAL;
+	if (!sriov_sched_ws_valid_func_id(gpuiov, vf_idx))
+		return -EINVAL;
+
+	/* INIT non-GFX engines before GFX (RLCV INIT can clear VF FB). */
+	ws_mask = sriov_sched_get_ws_mask(adev, vf_idx, sched_block);
+
+	sriov_for_each_ws_id(ws_id, ws_mask) {
+		ws = &sched->ws[ws_id];
+		if (ws->sched_block == SRIOV_GPUIOV_BLOCK_GFX)
+			continue;
+
+		r = sriov_sched_ws_init_ctx(adev, ws, vf_idx);
+		if (r)
+			return r;
+	}
+
+	sriov_for_each_ws_id(ws_id, ws_mask) {
+		ws = &sched->ws[ws_id];
+		if (ws->sched_block != SRIOV_GPUIOV_BLOCK_GFX)
+			continue;
+
+		r = sriov_sched_ws_init_ctx(adev, ws, vf_idx);
+		if (r)
+			return r;
+	}
+
+	return 0;
+}
+
+int sriov_sched_context_load(
+	struct amdgpu_device *adev, unsigned int vf_idx,
+	enum sriov_gpuiov_sched_block sched_block)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	struct sriov_sched_ws *ws;
+	u32 ws_mask;
+	unsigned int ws_id;
+	int r;
+
+	if (!gpuiov->hw_init)
+		return -EINVAL;
+	if (!sriov_sched_ws_valid_func_id(gpuiov, vf_idx))
+		return -EINVAL;
+
+	ws_mask =
+		sriov_sched_get_ws_mask(
+			adev, vf_idx, sched_block);
+
+	sriov_for_each_ws_id(ws_id, ws_mask) {
+		ws = &sched->ws[ws_id];
+
+		r = sriov_sched_ws_load(adev, ws, vf_idx);
+		if (r)
+			return r;
+	}
+
+	return 0;
+}
+
+int sriov_sched_context_load_only(
+	struct amdgpu_device *adev, unsigned int vf_idx,
+	enum sriov_gpuiov_sched_block sched_block)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	u32 ws_mask;
+	unsigned int i;
+	int r;
+
+	if (!gpuiov->hw_init)
+		return -EINVAL;
+	if (!sriov_sched_ws_valid_func_id(gpuiov, vf_idx))
+		return -EINVAL;
+
+	ws_mask =
+		sriov_sched_get_ws_mask(
+			adev, vf_idx, sched_block);
+	for (i = 0; i < sched->num_ws; i++) {
+		if (!(ws_mask & BIT(i)))
+			continue;
+		if (!sriov_sched_context_block_matches(
+			    &sched->ws[i], sched_block))
+			continue;
+
+		r = sriov_sched_ws_load(
+			adev, &sched->ws[i], vf_idx);
+		if (r)
+			return r;
+	}
+
+	return 0;
+}
+
+int sriov_sched_context_switch_to_vf_saved(
+	struct amdgpu_device *adev, unsigned int vf_idx,
+	enum sriov_gpuiov_sched_block sched_block)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	u32 ws_mask;
+	unsigned int i;
+	int r;
+
+	if (!gpuiov->hw_init)
+		return -EINVAL;
+	if (vf_idx >= sched->num_vfs ||
+	    sched->vfs[vf_idx].state != SRIOV_SCHED_VF_ACTIVE)
+		return 0;
+
+	ws_mask =
+		sriov_sched_get_ws_mask(
+			adev, vf_idx, sched_block);
+	for (i = 0; i < sched->num_ws; i++) {
+		if (!(ws_mask & BIT(i)))
+			continue;
+		if (!sriov_sched_context_block_matches(
+			    &sched->ws[i], sched_block))
+			continue;
+		if (!(sched->ws[i].vf_inited & BIT(vf_idx)))
+			continue;
+		if (sched->ws[i].curr_idx_vf == vf_idx &&
+		    sched->ws[i].curr_vf_state ==
+			    SRIOV_GPUIOV_CMD_SAVE_GPU_STATE)
+			continue;
+
+		r = sriov_sched_ws_load(
+			adev, &sched->ws[i], vf_idx);
+		if (r)
+			return r;
+		r = sriov_sched_ws_save(
+			adev, &sched->ws[i]);
+		if (r)
+			return r;
+	}
+
+	return 0;
+}
+
+int sriov_sched_context_clear_state(
+	struct amdgpu_device *adev, unsigned int vf_idx,
+	enum sriov_gpuiov_sched_block sched_block)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	struct sriov_sched_ws *ws;
+	u32 ws_mask;
+	unsigned int hw_sched_id;
+	unsigned int i;
+
+	if (!gpuiov->hw_init)
+		return -EINVAL;
+	if (!sriov_sched_ws_valid_func_id(gpuiov, vf_idx))
+		return -EINVAL;
+
+	ws_mask =
+		sriov_sched_get_ws_mask(
+			adev, vf_idx, sched_block);
+	for (i = 0; i < sched->num_ws; i++) {
+		if (!(ws_mask & BIT(i)))
+			continue;
+		ws = &sched->ws[i];
+		if (!sriov_sched_context_block_matches(ws, sched_block))
+			continue;
+
+		ws->context_abnormal = false;
+		ws->curr_vf_state =
+			SRIOV_GPUIOV_CMD_SHUTDOWN_GPU;
+		if (ws->curr_idx_vf !=
+		    SRIOV_GPUIOV_PF_FUNC_ID)
+			ws->vf_inited &= ~BIT(ws->curr_idx_vf);
+
+		for (hw_sched_id = 0; hw_sched_id < gpuiov->num_ctrl_blocks;
+		     hw_sched_id++) {
+			if (!(ws->hw_sched_mask & BIT(hw_sched_id)))
+				continue;
+			*sriov_gpuiov_vf_gpu_state(
+				gpuiov, vf_idx, hw_sched_id) =
+				SRIOV_GPUIOV_CMD_SHUTDOWN_GPU;
+		}
+	}
+
+	return 0;
+}
+
+int sriov_sched_shutdown_vf(struct amdgpu_device *adev, unsigned int vf_idx)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	unsigned int i;
+	int r;
+
+	if (!gpuiov->hw_init)
+		return -EINVAL;
+	if (!sriov_sched_ws_valid_func_id(gpuiov, vf_idx))
+		return -EINVAL;
+
+	for (i = 0; i < sched->num_ws; i++) {
+		r = sriov_sched_ws_shutdown(
+			adev, &sched->ws[i], vf_idx);
+		if (r)
+			return r;
+	}
+
+	return 0;
+}
+
+int sriov_sched_reset(
+	struct amdgpu_device *adev, unsigned int vf_idx,
+	enum sriov_gpuiov_sched_block sched_block)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	unsigned int i;
+	int r;
+
+	if (!gpuiov->hw_init)
+		return -EINVAL;
+	if (!sriov_sched_ws_valid_func_id(gpuiov, vf_idx))
+		return -EINVAL;
+	if (vf_idx == SRIOV_GPUIOV_PF_FUNC_ID)
+		return -EINVAL;
+
+	for (i = 0; i < sched->num_ws; i++) {
+		if (!sriov_sched_context_block_matches(
+			    &sched->ws[i], sched_block))
+			continue;
+
+		r = sriov_sched_ws_reset(
+			adev, &sched->ws[i], vf_idx);
+		if (r)
+			return r;
+	}
+
+	sriov_gpuiov_reset_saved_rlcv_state(adev);
+
+	return 0;
+}
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_switch.h b/drivers/gpu/drm/amd/sriov/sriov_sched_switch.h
index 1d19a9dfd65f..10e65d28378b 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_switch.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_switch.h
@@ -64,10 +64,21 @@ struct sriov_sched_ws_funcs {
 				 unsigned int vf_idx);
 };
 
+#define SRIOV_SCHED_INVALID_VF_IDX	SRIOV_MAX_VF_SLOT
+
+struct sriov_sched_active_vf_entry {
+	struct list_head list;
+	unsigned int idx_vf;
+	bool dummy_vf;
+};
+
 struct sriov_sched_ws_manual {
 	/* Serializes manual WorldSwitch processing. */
 	struct mutex lock;
 	struct delayed_work work;
+	struct list_head active_vf_list;
+	struct sriov_sched_active_vf_entry array_vf[SRIOV_MAX_VF_SLOT];
+	bool fairness_mode;
 	bool initialized;
 };
 
@@ -184,11 +195,13 @@ int sriov_sched_context_clear_state(struct amdgpu_device *adev,
 				    enum sriov_gpuiov_sched_block sched_block);
 bool sriov_sched_is_state_ok(struct amdgpu_device *adev, unsigned int ws_id);
 bool sriov_sched_all_states_ok(struct amdgpu_device *adev);
+bool sriov_sched_ws_mask_states_ok(struct amdgpu_device *adev, u32 ws_mask);
 int sriov_sched_get_abnormal_ws(struct amdgpu_device *adev);
+int sriov_sched_get_abnormal_ws_in_mask(struct amdgpu_device *adev,
+					u32 ws_mask);
 int sriov_sched_context_one_time_loop(struct amdgpu_device *adev,
-				      enum sriov_gpuiov_sched_block sched_block);
-int sriov_sched_shutdown_vf(struct amdgpu_device *adev,
-			    unsigned int vf_idx);
+				      unsigned int vf_idx);
+int sriov_sched_shutdown_vf(struct amdgpu_device *adev, unsigned int vf_idx);
 int sriov_sched_reset(struct amdgpu_device *adev,
 		      unsigned int vf_idx,
 		      enum sriov_gpuiov_sched_block sched_block);
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_ws_manual.c b/drivers/gpu/drm/amd/sriov/sriov_sched_ws_manual.c
new file mode 100644
index 000000000000..2b1fd667a58e
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_ws_manual.c
@@ -0,0 +1,512 @@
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
+ * Manual ws policy: fairness dummy active list + delayed-work timer.
+ */
+
+#include <linux/jiffies.h>
+
+#include "amdgpu.h"
+#include "sriov.h"
+#include "sriov_sched_ws_manual.h"
+#include "sriov_sched_switch.h"
+#include "sriov_hwsm.h"
+
+static bool
+sriov_sched_ws_manual_entry_valid(
+	const struct sriov_sched_active_vf_entry *entry)
+{
+	return entry->idx_vf != SRIOV_SCHED_INVALID_VF_IDX;
+}
+
+static bool
+sriov_sched_ws_manual_vf_active(
+	struct amdgpu_device *adev,
+	struct sriov_sched_ws *ws,
+	unsigned int vf_idx)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+
+	if (vf_idx == SRIOV_GPUIOV_PF_FUNC_ID)
+		return sched->vfs[SRIOV_GPUIOV_PF_FUNC_ID].state ==
+		       SRIOV_SCHED_VF_ACTIVE;
+
+	return ws->vf_inited & BIT(vf_idx);
+}
+
+static void
+sriov_sched_ws_manual_hw_sched_init(
+	struct amdgpu_device *adev,
+	struct sriov_sched_ws *ws)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	unsigned int hw_sched_id;
+
+	for (hw_sched_id = 0; hw_sched_id < gpuiov->num_ctrl_blocks; hw_sched_id++) {
+		if (!(ws->hw_sched_mask & BIT(hw_sched_id)))
+			continue;
+		if (!gpuiov->ctrl_blocks[hw_sched_id].enabled)
+			continue;
+		if (sched->hw_state_machine[hw_sched_id].mode !=
+		    SRIOV_HW_SCHED_MODE_MANUAL)
+			continue;
+
+		sched->hw_state_machine[hw_sched_id].goto_state =
+			sriov_goto_state_manual;
+		sched->hw_state_machine[hw_sched_id].cur_gpu_state =
+			SRIOV_GPUIOV_CMD_SHUTDOWN_GPU;
+		sched->hw_state_machine[hw_sched_id].cur_vf_id =
+			SRIOV_GPUIOV_INVALID_FUNC_ID;
+		sriov_hw_sched_sync_ctrl_blocks(adev, hw_sched_id);
+	}
+}
+
+static u32
+sriov_sched_ws_manual_time_slice(
+	struct amdgpu_device *adev,
+	struct sriov_sched_ws *ws,
+	unsigned int idx_vf)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_sched_active_vf_entry *entry =
+		&ws->manual.array_vf[idx_vf];
+	unsigned int ts_vf = idx_vf;
+
+	if (ws->sched_block >= SRIOV_GPUIOV_BLOCK_MAX)
+		return 0;
+
+	if (entry->dummy_vf)
+		ts_vf = SRIOV_GPUIOV_PF_FUNC_ID;
+
+	return sched->vfs[ts_vf].time_slice[ws->sched_block];
+}
+
+static int
+sriov_sched_ws_manual_schedule_vfs(
+	struct amdgpu_device *adev,
+	struct sriov_sched_ws *ws,
+	unsigned int *idx_vf,
+	u32 *time_slice)
+{
+	struct sriov_sched_active_vf_entry *entry;
+	struct list_head *active_list = &ws->manual.active_vf_list;
+
+re_schedule:
+	if (list_empty(active_list))
+		return -ENOENT;
+
+	entry = list_first_entry(active_list,
+				 struct sriov_sched_active_vf_entry, list);
+
+	if (entry->idx_vf == SRIOV_GPUIOV_PF_FUNC_ID &&
+	    !sriov_sched_ws_manual_vf_active(adev, ws,
+					     SRIOV_GPUIOV_PF_FUNC_ID)) {
+		list_move_tail(&entry->list, active_list);
+		if (list_empty(active_list))
+			return -ENOENT;
+		entry = list_first_entry(active_list,
+					 struct sriov_sched_active_vf_entry,
+					 list);
+	}
+
+	*idx_vf = entry->idx_vf;
+	*time_slice = sriov_sched_ws_manual_time_slice(adev, ws, entry->idx_vf);
+	if (!*time_slice) {
+		list_move_tail(&entry->list, active_list);
+		goto re_schedule;
+	}
+
+	if (ws->manual.fairness_mode && entry->dummy_vf) {
+		list_move_tail(&entry->list, active_list);
+		*idx_vf = SRIOV_GPUIOV_PF_FUNC_ID;
+	}
+
+	return 0;
+}
+
+static void
+sriov_sched_ws_manual_queue_locked(
+	struct amdgpu_device *adev,
+	struct sriov_sched_ws *ws,
+	unsigned long delay_jiffies)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+
+	if (!sched->wq || !ws->switch_running)
+		return;
+
+	queue_delayed_work(sched->wq, &ws->manual.work, delay_jiffies);
+}
+
+static void
+sriov_sched_ws_manual_process(
+	struct amdgpu_device *adev,
+	struct sriov_sched_ws *ws)
+{
+	struct sriov_sched_ws_manual *manual = &ws->manual;
+	struct sriov_sched_active_vf_entry *entry;
+	unsigned int idx_vf = SRIOV_GPUIOV_PF_FUNC_ID;
+	u32 time_slice = 0;
+	int r;
+
+	if (!ws->switch_running)
+		return;
+
+	if (list_empty(&manual->active_vf_list)) {
+		if (ws->curr_vf_state != SRIOV_GPUIOV_CMD_RUN_GPU) {
+			time_slice = sriov_sched_ws_manual_time_slice(
+				adev, ws, idx_vf);
+			goto load;
+		}
+		return;
+	}
+
+	if (ws->curr_vf_state == SRIOV_GPUIOV_CMD_RUN_GPU) {
+		entry = &manual->array_vf[ws->curr_idx_vf];
+		r = sriov_sched_ws_save(adev, ws);
+		if (r)
+			goto fail;
+
+		if (sriov_sched_ws_manual_entry_valid(entry)) {
+			if (entry->idx_vf != SRIOV_GPUIOV_PF_FUNC_ID ||
+			    sriov_sched_ws_manual_vf_active(
+				    adev, ws, SRIOV_GPUIOV_PF_FUNC_ID))
+				list_move_tail(&entry->list,
+					       &manual->active_vf_list);
+		}
+	}
+
+	r = sriov_sched_ws_manual_schedule_vfs(adev, ws, &idx_vf,
+					       &time_slice);
+	if (r)
+		return;
+
+load:
+	r = sriov_sched_ws_load(adev, ws, idx_vf);
+	if (r)
+		goto fail;
+
+	if (time_slice == U32_MAX)
+		return;
+
+	sriov_sched_ws_manual_queue_locked(
+		adev, ws, usecs_to_jiffies(time_slice));
+	return;
+
+fail:
+	ws->switch_running = false;
+	ws->curr_vf_state = SRIOV_GPUIOV_CMD_SHUTDOWN_GPU;
+	sriov_sched_reset(adev, ws->curr_idx_vf, ws->sched_block);
+}
+
+static void sriov_sched_ws_manual_work(struct work_struct *work)
+{
+	struct sriov_sched_ws_manual *manual =
+		container_of(to_delayed_work(work),
+			     struct sriov_sched_ws_manual, work);
+	struct sriov_sched_ws *ws =
+		container_of(manual, struct sriov_sched_ws, manual);
+	struct amdgpu_device *adev = ws->adev;
+
+	mutex_lock(&manual->lock);
+	sriov_sched_ws_manual_process(adev, ws);
+	mutex_unlock(&manual->lock);
+}
+
+static int
+sriov_sched_ws_manual_init(
+	struct amdgpu_device *adev,
+	struct sriov_sched_ws *ws)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_sched_ws_manual *manual = &ws->manual;
+	struct sriov_sched_active_vf_entry *entry;
+	unsigned int i;
+
+	mutex_init(&manual->lock);
+	INIT_DELAYED_WORK(&manual->work, sriov_sched_ws_manual_work);
+	INIT_LIST_HEAD(&manual->active_vf_list);
+	ws->use_active_status = false;
+	ws->context_abnormal = false;
+
+	for (i = 0; i < SRIOV_MAX_VF_SLOT; i++)
+		manual->array_vf[i].idx_vf = SRIOV_SCHED_INVALID_VF_IDX;
+
+	if (ws->sched_mode != SRIOV_GPUIOV_SCHED_FAIRNESS) {
+		manual->fairness_mode = false;
+
+		entry = &manual->array_vf[SRIOV_GPUIOV_PF_FUNC_ID];
+		INIT_LIST_HEAD(&entry->list);
+		entry->idx_vf = SRIOV_GPUIOV_PF_FUNC_ID;
+	} else {
+		manual->fairness_mode = true;
+
+		for (i = 0; i < sched->num_vfs; i++) {
+			if (!(ws->allowed_vf_assignment & BIT(i)))
+				continue;
+
+			entry = &manual->array_vf[i];
+			INIT_LIST_HEAD(&entry->list);
+			entry->idx_vf = i;
+			entry->dummy_vf = true;
+			list_add_tail(&entry->list, &manual->active_vf_list);
+		}
+
+		entry = &manual->array_vf[SRIOV_GPUIOV_PF_FUNC_ID];
+		INIT_LIST_HEAD(&entry->list);
+		entry->idx_vf = SRIOV_GPUIOV_PF_FUNC_ID;
+		entry->dummy_vf = false;
+	}
+
+	manual->initialized = true;
+	sriov_sched_ws_manual_hw_sched_init(adev, ws);
+
+	return 0;
+}
+
+static void
+sriov_sched_ws_manual_fini(
+	struct amdgpu_device *adev,
+	struct sriov_sched_ws *ws)
+{
+	struct sriov_sched_ws_manual *manual = &ws->manual;
+	struct sriov_sched_active_vf_entry *entry;
+	unsigned int i;
+
+	if (!manual->initialized)
+		return;
+
+	mutex_lock(&manual->lock);
+	ws->switch_running = false;
+	mutex_unlock(&manual->lock);
+
+	cancel_delayed_work_sync(&manual->work);
+
+	for (i = 0; i < SRIOV_MAX_VF_SLOT; i++) {
+		entry = &manual->array_vf[i];
+		if (!sriov_sched_ws_manual_entry_valid(entry))
+			continue;
+
+		list_del_init(&entry->list);
+		entry->idx_vf = SRIOV_SCHED_INVALID_VF_IDX;
+	}
+
+	mutex_destroy(&manual->lock);
+	manual->initialized = false;
+}
+
+static int
+sriov_sched_ws_manual_start(
+	struct amdgpu_device *adev,
+	struct sriov_sched_ws *ws)
+{
+	mutex_lock(&ws->manual.lock);
+	if (ws->context_abnormal) {
+		ws->switch_running = false;
+		goto out_unlock;
+	}
+
+	if (ws->manual.fairness_mode) {
+		if (list_empty(&ws->manual.active_vf_list)) {
+			ws->switch_running = false;
+			goto out_unlock;
+		}
+	} else if (!ws->vf_inited) {
+		ws->switch_running = false;
+		goto out_unlock;
+	}
+
+	ws->switch_running = true;
+	sriov_sched_ws_manual_queue_locked(adev, ws, 0);
+
+out_unlock:
+	mutex_unlock(&ws->manual.lock);
+	return 0;
+}
+
+static int
+sriov_sched_ws_manual_stop(
+	struct amdgpu_device *adev,
+	struct sriov_sched_ws *ws)
+{
+	int r;
+
+	mutex_lock(&ws->manual.lock);
+	ws->switch_running = false;
+	mutex_unlock(&ws->manual.lock);
+
+	cancel_delayed_work_sync(&ws->manual.work);
+
+	mutex_lock(&ws->manual.lock);
+	r = sriov_sched_ws_save(adev, ws);
+	mutex_unlock(&ws->manual.lock);
+
+	return r;
+}
+
+static int
+sriov_sched_ws_manual_add_vf(
+	struct amdgpu_device *adev,
+	struct sriov_sched_ws *ws,
+	unsigned int vf_idx)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_sched_active_vf_entry *entry;
+	unsigned int hw_sched_id;
+	u32 time_slice;
+	int r = 0;
+
+	if (vf_idx >= sched->num_vfs ||
+	    !sriov_sched_ws_vf_allowed(ws, vf_idx))
+		return -EINVAL;
+
+	time_slice = sched->vfs[vf_idx].time_slice[ws->sched_block];
+	if (!time_slice)
+		return 0;
+
+	mutex_lock(&ws->manual.lock);
+	entry = &ws->manual.array_vf[vf_idx];
+	ws->vf_inited |= BIT(vf_idx);
+
+	if (ws->manual.fairness_mode &&
+	    vf_idx != SRIOV_GPUIOV_PF_FUNC_ID) {
+		entry->dummy_vf = false;
+		goto save_rlcv;
+	}
+
+	INIT_LIST_HEAD(&entry->list);
+	entry->idx_vf = vf_idx;
+	entry->dummy_vf = false;
+	list_add_tail(&entry->list, &ws->manual.active_vf_list);
+
+save_rlcv:
+	for (hw_sched_id = 0; hw_sched_id < adev->sriov->gpuiov.num_ctrl_blocks;
+	     hw_sched_id++) {
+		if (!(ws->hw_sched_mask & BIT(hw_sched_id)))
+			continue;
+		r = sriov_gpuiov_save_rlcv_state(adev, hw_sched_id, vf_idx);
+		if (r)
+			dev_warn(adev->dev,
+				 "SR-IOV WS: manual add_vf save_rlcv failed (ignored) block=%u hw_sched=%u vf=%u r=%d\n",
+				 ws->sched_block, hw_sched_id, vf_idx, r);
+	}
+
+	if (ws->switch_running)
+		sriov_sched_ws_manual_queue_locked(adev, ws, 0);
+	mutex_unlock(&ws->manual.lock);
+
+	return 0;
+}
+
+static int
+sriov_sched_ws_manual_remove_vf(
+	struct amdgpu_device *adev,
+	struct sriov_sched_ws *ws,
+	unsigned int vf_idx)
+{
+	struct sriov_sched_active_vf_entry *entry;
+	unsigned int hw_sched_id;
+	bool was_current;
+	bool keep_running;
+	int r = 0;
+
+	if (vf_idx >= adev->sriov->sched.num_vfs)
+		return -EINVAL;
+
+	mutex_lock(&ws->manual.lock);
+	entry = &ws->manual.array_vf[vf_idx];
+
+	if (!sriov_sched_ws_manual_entry_valid(entry)) {
+		r = -EINVAL;
+		goto out_unlock;
+	}
+
+	was_current = ws->curr_idx_vf == entry->idx_vf &&
+		      ws->curr_vf_state == SRIOV_GPUIOV_CMD_RUN_GPU;
+	if (was_current) {
+		r = sriov_sched_ws_save(adev, ws);
+		if (r) {
+			ws->switch_running = false;
+			goto save_rlcv;
+		}
+	}
+
+	if (ws->manual.fairness_mode &&
+	    vf_idx != SRIOV_GPUIOV_PF_FUNC_ID) {
+		entry->dummy_vf = true;
+		goto save_rlcv;
+	}
+
+	list_del_init(&entry->list);
+	ws->vf_inited &= ~BIT(vf_idx);
+	if (vf_idx != SRIOV_GPUIOV_PF_FUNC_ID)
+		entry->idx_vf = SRIOV_SCHED_INVALID_VF_IDX;
+
+save_rlcv:
+	for (hw_sched_id = 0; hw_sched_id < adev->sriov->gpuiov.num_ctrl_blocks;
+	     hw_sched_id++) {
+		if (!(ws->hw_sched_mask & BIT(hw_sched_id)))
+			continue;
+		r = sriov_gpuiov_save_rlcv_state(adev, hw_sched_id, vf_idx);
+		if (r)
+			break;
+	}
+	mutex_unlock(&ws->manual.lock);
+
+	cancel_delayed_work_sync(&ws->manual.work);
+
+	mutex_lock(&ws->manual.lock);
+	keep_running = !list_empty(&ws->manual.active_vf_list) ||
+			ws->manual.fairness_mode;
+	if (!r && keep_running) {
+		if (ws->switch_running)
+			sriov_sched_ws_manual_queue_locked(adev, ws, 0);
+	} else {
+		ws->switch_running = false;
+	}
+
+out_unlock:
+	mutex_unlock(&ws->manual.lock);
+	return r;
+}
+
+static int
+sriov_sched_ws_manual_update_time_slice(
+	struct amdgpu_device *adev,
+	struct sriov_sched_ws *ws,
+	unsigned int vf_idx)
+{
+	/* Next rotation reads sched->vfs[vf_idx].time_slice directly. */
+	return 0;
+}
+
+const struct sriov_sched_ws_funcs
+sriov_sched_ws_manual_funcs = {
+	.init = sriov_sched_ws_manual_init,
+	.fini = sriov_sched_ws_manual_fini,
+	.start = sriov_sched_ws_manual_start,
+	.stop = sriov_sched_ws_manual_stop,
+	.add_vf = sriov_sched_ws_manual_add_vf,
+	.remove_vf = sriov_sched_ws_manual_remove_vf,
+	.update_time_slice = sriov_sched_ws_manual_update_time_slice,
+};
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_ws_manual.h b/drivers/gpu/drm/amd/sriov/sriov_sched_ws_manual.h
new file mode 100644
index 000000000000..f653970371e2
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_ws_manual.h
@@ -0,0 +1,33 @@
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
+#ifndef __SRIOV_SCHED_WS_MANUAL_H__
+#define __SRIOV_SCHED_WS_MANUAL_H__
+
+#include "sriov_sched_event.h"
+
+extern const struct sriov_sched_ws_funcs
+	sriov_sched_ws_manual_funcs;
+
+#endif
-- 
2.34.1

