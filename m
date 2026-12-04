Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71520606A330
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KByJzw7L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0CAED112EAA;
	Fri,  4 Dec 2026 10:55:01 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013025.outbound.protection.outlook.com
 [40.93.196.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 23DF6112EAA
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:54:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E7nGVuJE1F7rdPhBUyRKS9BSeac9DPxwIs5nybudr6JEQo7T0tnnvlnhgcHjjPzipV/Gnj2RkdG2kHUXcLR61AEU9yOo53rFqk9eq6N68I0Ubex+bHgwrsokhlDyYB9mPN8EJyUqNRYZ1/zgmEyMl97faC/5joxxenP2WKrVOg39bBvrRmOVHNuX30+/9q7efuL6Dv7pzPlYEqu5/6E3K6I6oMkCPPoP5yKTN4jSDYu4TFcwXol+1VeIQyQJPCo6HMuiYLHzyLFtAW/MGDZlPoAnriT43YNf/Zv1PF+dnIN/bhNxhfbHY4wg8dUGbJWyuVaNukMzEYPpPe1dvyZX/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o6LbEB+EtuThLbczLOqCQJPE3zDbH0mNvCW7g+4zVhs=;
 b=QAWK13v//TJlObYwTVUPCcONYMdjHb+Jc60Loli5pvx3cozlGZ6URjrwkSlv6WLeVInlbYvA7bO3vuwwksj+ia13eckHK+OcbRekU4GFxs/ZaJsYp0nJHhrRpBIkPHwQmSDurJm/1pvz5re58S2jQrVPvpb8IYffd5AK0LzhTKoJOys8jUIk7mkWpsAKRbMd1pKeAkHSHQJt0TPkNnivyJCZouhfr0cYwoxWVvM5inGdAUNcNa+6pT+d2o8Ih/xYW0sf330ZuQOuqChIvNWyJX+SegC85BU2xAVPqzs9RMQQVeu3cuIPx+FLT53RXpHuPsNA63lZeVISeNyaMyZJSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o6LbEB+EtuThLbczLOqCQJPE3zDbH0mNvCW7g+4zVhs=;
 b=KByJzw7LqPQEVCZzFPVqeRd29Imix6lNj1ENQEzQAHn39vA9b/2jUEaxPqSD7gkQ9chOaCyYCal/lfd0L7X4DBUOTX2eSMIrmkkJ2yk4x6a0XD/0LKsGGIPfIM/9xnQRxJVMX/cu4/HDV05RoDJVz0avneS21sQHxdi38Z7vjuU=
Received: from PH7PR03CA0003.namprd03.prod.outlook.com (2603:10b6:510:339::8)
 by BY5PR12MB4130.namprd12.prod.outlook.com (2603:10b6:a03:20b::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 10:54:48 +0000
Received: from PH4PEPF0000B60B.namprd21.prod.outlook.com
 (2603:10b6:510:339:cafe::88) by PH7PR03CA0003.outlook.office365.com
 (2603:10b6:510:339::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:54:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH4PEPF0000B60B.mail.protection.outlook.com (10.167.243.86) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Fri, 4 Dec 2026 10:54:48 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:54:47 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:54:46 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:54:46 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 16/34] drm/amd/sriov: add GC 13.0.1 GPUIOV provider
Date: Fri, 4 Dec 2026 18:54:40 +0800
Message-ID: <5b32c78ceb2a11bd368ce19c858769f24fcc5207.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60B:EE_|BY5PR12MB4130:EE_
X-MS-Office365-Filtering-Correlation-Id: 157e87ae-b4b0-4293-6e1a-08df51f503d3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|3023799007|18002099003|22082099003|10067099003|56012099006|261021121427099003|261021123027099003|261022105027099003|261028144727099003|261102123227099003|261022075727099003|261026121527099003|261026140227099003|261022113327099003|261022115727099003;
X-Microsoft-Antispam-Message-Info: wDtmc0518GTSwrSS004zIFtgeHUED4Iv7KbdkTeV2F9OgcgEHr/jem/oLfUvkddi4THeVFr0bX3xLv05zv4CYuH1tQklTQR9qAUQkAlo3V66WqOVfn+ORTdsUIJ9IFMsrkjEDa2CCQd79M9iBLxuUoRhKk6Vlw49rPoHA5ZtlrK+fBhKIqyqAgsB27K2YdvjDiwzfe+9d4bq/Ab3zVY18uu2M1iub615fNqSoDGYm84TAW/3hOXfR/sXWQRzTRjQzKilDkFOuxKcakxBe3JXSPOyt7HuwwQ3M7cxyZN2KOyy8rjPodShezTdXIs0am8kcjHHcDXxx9dGMf12B99h4f4hjj8n2rNecotiKZgd52Np7/VskBMhKB8QfdgFMrcBHvV6NQ7PpYeRl8Eh2XSs4LfkZs/Cu+elKiYx+52wJKtjDk+CAoA8USDDZ5cSxBeOpLlj+HQyKascvxcdOpbImr3Uyad8bQwW1Koujt5AYed8thDdqM/VkTFU3od/N5svQNsujzlY9YnFn+FA2xoIW5win02ZTWKW9IucsbNAhUeyBnPN71xscnbI0grOkRR9cwvu504c2eRQg6rZV+qTgmt/vsCR3hmpDCFrS/63HjvhaIfUEbWrCIp9YzL+LQ1X3Iz5gZYFCab7hG+qXsg5F6rWznYPoKR7sSIdPAzMPAVag84CShoVTbaq+fN+Regkc3Fy+jPFtagdCmacpND2aA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261022105027099003)(261028144727099003)(261102123227099003)(261022075727099003)(261026121527099003)(261026140227099003)(261022113327099003)(261022115727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /p71YejyWRnS0kFdnCYWu5SkHnAHa+5DEt9QVpb8d/M5aB+NWIusAq2SsMQX6hF6zuwDiUfv5GAxUi9BgememqN8z4pcuCIXd0fvYGcOJURCo9baKmpl3CEIWVlTBO6qG+HDrLwcFz9t94is/NSSOxYMfk1a83o4IIMx310kG5VBp3oxoX1HCvwA520niriVeAr2ZluQ1+ynMU8Ao/RGvQNdkuLqz2OgRJeObmGcnQ+7yG1KLnncMb+8Ip332MW3FmDL0nX7yf8qdXH23dLYlnQ3lBDJhLk0WN3GsXmOevEx1IXyr3SCW5sWbjGR2mgHk1Ru2mTrLeV7YcDBN7+xJafJHAzeq8N2JoQLAfScyvcuyX8UySVRwQl9HKjHUpaQD9Rf5uKZ3C/fasX+9xJimqrzAHhsFfeqq5RV0meHI3T6OQH6pjEG6ETGU6Agy+Ql
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:54:48.1804 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 157e87ae-b4b0-4293-6e1a-08df51f503d3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH4PEPF0000B60B.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4130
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

Add the GC GPUIOV backend for control-block discovery, command submission
and active-VF queries.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/Makefile          |   1 +
 drivers/gpu/drm/amd/sriov/sriov.c           |  16 ++
 drivers/gpu/drm/amd/sriov/sriov.h           |  22 ++
 drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.c | 273 ++++++++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.h |  32 +++
 drivers/gpu/drm/amd/sriov/sriov_gpuiov.c    | 112 +++++++-
 drivers/gpu/drm/amd/sriov/sriov_gpuiov.h    |  15 ++
 7 files changed, 463 insertions(+), 8 deletions(-)
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.h

diff --git a/drivers/gpu/drm/amd/sriov/Makefile b/drivers/gpu/drm/amd/sriov/Makefile
index ae9996e2395c..b9339fd532de 100644
--- a/drivers/gpu/drm/amd/sriov/Makefile
+++ b/drivers/gpu/drm/amd/sriov/Makefile
@@ -28,3 +28,4 @@ AMD_SRIOV_FILES :=
 AMD_SRIOV_FILES += ../sriov/sriov.o
 AMD_SRIOV_FILES += ../sriov/sriov_iovm.o
 AMD_SRIOV_FILES += ../sriov/sriov_gpuiov.o
+AMD_SRIOV_FILES += ../sriov/sriov_gfx_v13_0.o
diff --git a/drivers/gpu/drm/amd/sriov/sriov.c b/drivers/gpu/drm/amd/sriov/sriov.c
index 55fbc4f04dd4..8d2900730bad 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov.c
@@ -27,6 +27,7 @@
 #include "amdgpu.h"
 #include "amdgpu_virt.h"
 #include "sriov.h"
+#include "sriov_gfx_v13_0.h"
 
 #define SRIOV_PCI_SRIOV_CAP_VF_10BIT_TAG	BIT(2)
 #define SRIOV_PCI_SRIOV_CTRL_VF_10BIT_TAG	BIT(5)
@@ -48,6 +49,17 @@ void sriov_init_func_add(struct amdgpu_device *adev,
 	sriov->init_funcs[sriov->num_init_funcs++] = func;
 }
 
+static int sriov_set_gfx_funcs(struct amdgpu_device *adev)
+{
+	switch (amdgpu_ip_version(adev, GC_HWIP, 0)) {
+	case IP_VERSION(13, 0, 1):
+		adev->sriov->gfx_funcs = &sriov_gfx_v13_0_funcs;
+		return 0;
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
 static int sriov_set_init_funcs(struct amdgpu_device *adev)
 {
 	sriov_init_func_add(adev, &sriov_gpuiov_func);
@@ -73,6 +85,10 @@ static int sriov_early_init(struct amdgpu_ip_block *ip_block)
 	sriov->adev = adev;
 	adev->sriov = sriov;
 
+	r = sriov_set_gfx_funcs(adev);
+	if (r)
+		goto err_fini;
+
 	r = sriov_set_init_funcs(adev);
 	if (r)
 		goto err_fini;
diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index 8d1c551691a5..3097bd287301 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -44,6 +44,27 @@ struct sriov_init_func {
 	void (*late_fini)(struct amdgpu_device *adev);
 };
 
+struct sriov_gfx_funcs {
+	const struct sriov_gpuiov_hw_sched_static_config *
+		(*get_gpuiov_ctrl_blocks)(unsigned int *num_blocks);
+	int (*toggle_rlcg_vf_interface)(struct amdgpu_device *adev,
+					unsigned int vf_idx, bool enable);
+	int (*gpuiov_set_cmd)(struct amdgpu_device *adev,
+			      unsigned int hw_sched_id,
+			      u32 vf_idx, u32 next_vf_idx, u32 cmd);
+	bool (*gpuiov_is_cmd_complete)(struct amdgpu_device *adev,
+				       unsigned int hw_sched_id,
+				       u32 *command, u32 *status);
+	int (*gpuiov_get_active_vf_idx)(struct amdgpu_device *adev,
+					unsigned int hw_sched_id,
+					unsigned int *vf_idx);
+	int (*gpuiov_get_active_vf_status)(struct amdgpu_device *adev,
+					   unsigned int hw_sched_id,
+					   u8 *status);
+	u32 (*gpuiov_cp_sched_state)(struct amdgpu_device *adev,
+				     unsigned int vf_idx);
+};
+
 #define SRIOV_MAX_INIT_FUNCS	16
 
 #define SRIOV_VF_FB_ALIGNMENT	SZ_16M
@@ -52,6 +73,7 @@ struct sriov_init_func {
 
 struct amdgpu_sriov {
 	struct amdgpu_device *adev;
+	const struct sriov_gfx_funcs *gfx_funcs;
 	u64 flags;
 	struct sriov_gpuiov gpuiov;
 	const struct sriov_init_func
diff --git a/drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.c b/drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.c
new file mode 100644
index 000000000000..8e96622a46e8
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.c
@@ -0,0 +1,273 @@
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
+#include <linux/delay.h>
+#include <linux/jiffies.h>
+
+#include "amdgpu.h"
+#include "sriov.h"
+#include "sriov_gfx_v13_0.h"
+#include "gc/gc_13_0_1_offset.h"
+#include "gc/gc_13_0_1_sh_mask.h"
+
+#define GFX_V13_0_GPUIOV_SUPPORTED_MODES			\
+	(SRIOV_GPUIOV_SCHED_MODE_MASK(SRIOV_GPUIOV_SCHED_FAIRNESS) | \
+	 SRIOV_GPUIOV_SCHED_MODE_MASK(SRIOV_GPUIOV_SCHED_ROUND_ROBIN))
+
+#define GFX_V13_0_GPUIOV_GFX_BLOCK(_name, _hw_inst)		\
+	{ _name, SRIOV_GPUIOV_SCHED_GFX,			\
+	  SRIOV_GPUIOV_BLOCK_GFX,			\
+	  SRIOV_GPUIOV_SCHED_FAIRNESS,			\
+	  GFX_V13_0_GPUIOV_SUPPORTED_MODES, _hw_inst }
+
+enum sriov_gfx_v13_0_hw_sched_block {
+	SRIOV_GFX_V13_0_HW_SCHED_GFX_SCH0_RLCV = 0,
+};
+
+#define GFX_V13_0_RLC_XT_INT_MSG_TRIGGER	0x30
+#define GFX_V13_0_RLCG_TOGGLE_TIMEOUT_US	100000
+#define GFX_V13_0_GPUIOV_CMD_EXECUTE		BIT(4)
+#define GFX_V13_0_GPUIOV_CMD_STATUS_DONE	0
+#define GFX_V13_0_GPUIOV_INVALID_CMD		0x10
+
+static const struct sriov_gpuiov_hw_sched_static_config
+sriov_gfx_v13_0_gpuiov_blocks[] = {
+	GFX_V13_0_GPUIOV_GFX_BLOCK("GFX_SCH0_RLCV", 0),
+};
+
+static const struct sriov_gpuiov_hw_sched_static_config *
+sriov_gfx_v13_0_get_gpuiov_ctrl_blocks(unsigned int *num_blocks)
+{
+	if (!num_blocks)
+		return NULL;
+
+	*num_blocks = ARRAY_SIZE(sriov_gfx_v13_0_gpuiov_blocks);
+
+	return sriov_gfx_v13_0_gpuiov_blocks;
+}
+
+static int sriov_gfx_v13_0_toggle_rlcg_vf_interface(struct amdgpu_device *adev,
+						    unsigned int vf_idx,
+						    bool enable)
+{
+	unsigned long deadline;
+	u32 msg;
+	u32 rsp;
+	u32 result;
+
+	if (vf_idx >= adev->num_vfs)
+		return -EINVAL;
+	if (!(adev->sriov->flags & SRIOV_FLAG_GC_REG_RLC_EN))
+		return 0;
+
+	WREG32_SOC15(GC, 0, regRLC_XT_INT_CLIENT4_ARG, enable ? 1 : 0);
+	msg = (GFX_V13_0_RLC_XT_INT_MSG_TRIGGER <<
+	       RLC_XT_INT_CLIENT4_MSG__MESSAGE__SHIFT) &
+	      RLC_XT_INT_CLIENT4_MSG__MESSAGE_MASK;
+	WREG32_SOC15(GC, 0, regRLC_XT_INT_CLIENT4_MSG, msg);
+
+	deadline = jiffies +
+		   usecs_to_jiffies(GFX_V13_0_RLCG_TOGGLE_TIMEOUT_US);
+	do {
+		msg = RREG32_SOC15(GC, 0, regRLC_XT_INT_CLIENT4_MSG);
+		if (msg & RLC_XT_INT_CLIENT4_MSG__COMPLETE_MASK)
+			break;
+
+		usleep_range(1000, 2000);
+	} while (time_before(jiffies, deadline));
+
+	rsp = RREG32_SOC15(GC, 0, regRLC_XT_INT_CLIENT4_RSP);
+	result = (msg & RLC_XT_INT_CLIENT4_MSG__RESULT_MASK) >>
+		 RLC_XT_INT_CLIENT4_MSG__RESULT__SHIFT;
+	if (!(msg & RLC_XT_INT_CLIENT4_MSG__COMPLETE_MASK) || result) {
+		dev_err(adev->dev,
+			"SR-IOV: RLCG VF interface toggle failed vf=%u enable=%u msg=0x%08x rsp=0x%08x result=0x%08x\n",
+			vf_idx, enable, msg, rsp, result);
+		return -EIO;
+	}
+
+	return 0;
+}
+
+static u32 sriov_gfx_v13_0_gpuiov_func_id(struct amdgpu_device *adev,
+					  u32 vf_idx)
+{
+	if (vf_idx == SRIOV_GPUIOV_PF_FUNC_ID ||
+	    vf_idx >= adev->num_vfs)
+		return 0;
+
+	return 0x80 | (vf_idx & 0xf);
+}
+
+static u32 sriov_gfx_v13_0_gpuiov_map_cmd(u32 cmd)
+{
+	switch (cmd) {
+	case SRIOV_GPUIOV_CMD_IDLE_GPU:
+	case SRIOV_GPUIOV_CMD_SAVE_GPU_STATE:
+	case SRIOV_GPUIOV_CMD_LOAD_GPU_STATE:
+	case SRIOV_GPUIOV_CMD_RUN_GPU:
+	case SRIOV_GPUIOV_CMD_INIT_GPU:
+	case SRIOV_GPUIOV_CMD_SHUTDOWN_GPU:
+		return cmd;
+	default:
+		return GFX_V13_0_GPUIOV_INVALID_CMD;
+	}
+}
+
+static int sriov_gfx_v13_0_gpuiov_set_cmd(struct amdgpu_device *adev,
+					  unsigned int hw_sched_id,
+					  u32 vf_idx, u32 next_vf_idx,
+					  u32 cmd)
+{
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	struct sriov_gpuiov_ctrl_block *ctrl_block;
+	u32 func_id;
+	u32 next_func_id;
+	u32 data;
+
+	if (hw_sched_id >= gpuiov->num_ctrl_blocks)
+		return -EINVAL;
+
+	ctrl_block = &gpuiov->ctrl_blocks[hw_sched_id];
+	if (ctrl_block->hw_sched_type != SRIOV_GPUIOV_SCHED_GFX)
+		return -EOPNOTSUPP;
+
+	cmd = sriov_gfx_v13_0_gpuiov_map_cmd(cmd);
+	if (cmd == GFX_V13_0_GPUIOV_INVALID_CMD)
+		return 0;
+
+	func_id = sriov_gfx_v13_0_gpuiov_func_id(adev, vf_idx);
+	next_func_id = sriov_gfx_v13_0_gpuiov_func_id(adev, next_vf_idx);
+	data = (cmd & 0xf) | GFX_V13_0_GPUIOV_CMD_EXECUTE |
+	       (func_id << 8) | (next_func_id << 16);
+
+	WREG32_SOC15(GC, ctrl_block->hw_inst, regRLC_GPU_IOV_CFG_REG1, data);
+
+	return 0;
+}
+
+static bool sriov_gfx_v13_0_gpuiov_is_cmd_complete(struct amdgpu_device *adev,
+						   unsigned int hw_sched_id,
+						   u32 *command_out,
+						   u32 *status_out)
+{
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	struct sriov_gpuiov_ctrl_block *ctrl_block;
+	u32 command;
+	u32 status;
+
+	if (hw_sched_id >= gpuiov->num_ctrl_blocks)
+		return false;
+
+	ctrl_block = &gpuiov->ctrl_blocks[hw_sched_id];
+	if (ctrl_block->hw_sched_type != SRIOV_GPUIOV_SCHED_GFX)
+		return false;
+
+	command = RREG32_SOC15(GC, ctrl_block->hw_inst,
+			       regRLC_GPU_IOV_CFG_REG1);
+	status = RREG32_SOC15(GC, ctrl_block->hw_inst,
+			      regRLC_RLCS_IOV_CMD_STATUS) & 0xff;
+
+	if (command_out)
+		*command_out = command;
+	if (status_out)
+		*status_out = status;
+
+	return !(command & GFX_V13_0_GPUIOV_CMD_EXECUTE) &&
+	       status == GFX_V13_0_GPUIOV_CMD_STATUS_DONE;
+}
+
+static int sriov_gfx_v13_0_gpuiov_get_active_vf_idx(struct amdgpu_device *adev,
+						    unsigned int hw_sched_id,
+						    unsigned int *vf_idx)
+{
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	struct sriov_gpuiov_ctrl_block *ctrl_block;
+	u32 data;
+
+	if (!vf_idx)
+		return -EINVAL;
+	if (hw_sched_id >= gpuiov->num_ctrl_blocks)
+		return -EINVAL;
+
+	ctrl_block = &gpuiov->ctrl_blocks[hw_sched_id];
+	if (ctrl_block->hw_sched_type != SRIOV_GPUIOV_SCHED_GFX)
+		return -EOPNOTSUPP;
+
+	data = RREG32_SOC15(GC, ctrl_block->hw_inst,
+			    regRLC_GPU_IOV_ACTIVE_FCN_ID);
+	if (data & 0x80)
+		*vf_idx = data & 0x1f;
+	else
+		*vf_idx = SRIOV_GPUIOV_PF_FUNC_ID;
+
+	return 0;
+}
+
+static int
+sriov_gfx_v13_0_gpuiov_get_active_vf_status(struct amdgpu_device *adev,
+					    unsigned int hw_sched_id,
+					    u8 *status)
+{
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	struct sriov_gpuiov_ctrl_block *ctrl_block;
+	u32 data;
+
+	if (!status)
+		return -EINVAL;
+	if (hw_sched_id >= gpuiov->num_ctrl_blocks)
+		return -EINVAL;
+
+	ctrl_block = &gpuiov->ctrl_blocks[hw_sched_id];
+	if (ctrl_block->hw_sched_type != SRIOV_GPUIOV_SCHED_GFX)
+		return -EOPNOTSUPP;
+
+	data = RREG32_SOC15(GC, ctrl_block->hw_inst,
+			    regRLC_GPU_IOV_ACTIVE_FCN_ID);
+	*status = (data >> 8) & 0xf;
+
+	return 0;
+}
+
+static u32 sriov_gfx_v13_0_gpuiov_cp_sched_state(struct amdgpu_device *adev,
+						 unsigned int vf_idx)
+{
+	if (vf_idx == SRIOV_GPUIOV_PF_FUNC_ID)
+		return 1;
+
+	return RREG32_SOC15(GC, 0, regRLC_CP_SCHEDULERS);
+}
+
+const struct sriov_gfx_funcs sriov_gfx_v13_0_funcs = {
+	.get_gpuiov_ctrl_blocks = sriov_gfx_v13_0_get_gpuiov_ctrl_blocks,
+	.toggle_rlcg_vf_interface =
+		sriov_gfx_v13_0_toggle_rlcg_vf_interface,
+	.gpuiov_set_cmd = sriov_gfx_v13_0_gpuiov_set_cmd,
+	.gpuiov_is_cmd_complete = sriov_gfx_v13_0_gpuiov_is_cmd_complete,
+	.gpuiov_get_active_vf_idx =
+		sriov_gfx_v13_0_gpuiov_get_active_vf_idx,
+	.gpuiov_get_active_vf_status =
+		sriov_gfx_v13_0_gpuiov_get_active_vf_status,
+	.gpuiov_cp_sched_state = sriov_gfx_v13_0_gpuiov_cp_sched_state,
+};
diff --git a/drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.h b/drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.h
new file mode 100644
index 000000000000..d25cd367c87c
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.h
@@ -0,0 +1,32 @@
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
+#ifndef __SRIOV_GFX_V13_0_H__
+#define __SRIOV_GFX_V13_0_H__
+
+#include "sriov.h"
+
+extern const struct sriov_gfx_funcs sriov_gfx_v13_0_funcs;
+
+#endif
diff --git a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
index be3fdc50fc50..76c689e360df 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
@@ -80,7 +80,37 @@ sriov_gpuiov_skip_block(struct amdgpu_device *adev,
 static int
 sriov_gpuiov_ctrl_block_setup(struct amdgpu_device *adev)
 {
-	return -EOPNOTSUPP;
+	const struct sriov_gpuiov_hw_sched_static_config *blocks;
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	unsigned int num_blocks;
+	unsigned int i;
+	int r;
+
+	if (!adev->sriov->gfx_funcs ||
+	    !adev->sriov->gfx_funcs->get_gpuiov_ctrl_blocks)
+		return -EOPNOTSUPP;
+
+	blocks = adev->sriov->gfx_funcs->get_gpuiov_ctrl_blocks(&num_blocks);
+	if (!blocks || !num_blocks)
+		return -EOPNOTSUPP;
+
+	gpuiov->num_ctrl_blocks = num_blocks;
+	memset(gpuiov->ctrl_blocks, 0, sizeof(gpuiov->ctrl_blocks));
+	for (i = 0; i < num_blocks; i++) {
+		if (sriov_gpuiov_skip_block(adev, &blocks[i], i))
+			continue;
+
+		r = sriov_gpuiov_assign_ctrl_block(gpuiov, i, &blocks[i]);
+		if (r)
+			return r;
+	}
+
+	for (i = 0; i < gpuiov->num_ctrl_blocks; i++) {
+		if (gpuiov->ctrl_blocks[i].enabled)
+			return 0;
+	}
+
+	return -ENODEV;
 }
 
 static bool
@@ -311,14 +341,52 @@ int sriov_gpuiov_set_vf_fb(struct amdgpu_device *adev,
 bool sriov_gpuiov_is_cmd_complete(struct amdgpu_device *adev,
 				  unsigned int hw_sched_id)
 {
-	return false;
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	u32 command = 0;
+	u32 status = 0;
+
+	if (!gpuiov->hw_init || hw_sched_id >= gpuiov->num_ctrl_blocks ||
+	    !gpuiov->ctrl_blocks[hw_sched_id].enabled)
+		return false;
+
+	if (!sriov_gpuiov_is_hw_sched_type_gfx(gpuiov, hw_sched_id))
+		return false;
+
+	if (!adev->sriov->gfx_funcs ||
+	    !adev->sriov->gfx_funcs->gpuiov_is_cmd_complete)
+		return false;
+
+	return adev->sriov->gfx_funcs->gpuiov_is_cmd_complete(
+		adev, hw_sched_id, &command, &status);
 }
 
 static int sriov_gpuiov_wait_cmd_complete(struct amdgpu_device *adev,
 					  unsigned int hw_sched_id,
 					  u32 timeout_us)
 {
-	return -EOPNOTSUPP;
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	unsigned long deadline;
+
+	if (hw_sched_id >= gpuiov->num_ctrl_blocks ||
+	    !gpuiov->ctrl_blocks[hw_sched_id].enabled)
+		return -EINVAL;
+
+	if (!timeout_us)
+		timeout_us = 1;
+
+	deadline = jiffies + usecs_to_jiffies(timeout_us);
+	do {
+		if (sriov_gpuiov_is_cmd_complete(adev, hw_sched_id))
+			return 0;
+
+		usleep_range(1000, 2000);
+	} while (time_before(jiffies, deadline));
+
+	dev_warn(adev->dev,
+		 "SR-IOV GPUIOV: command timeout hw_sched=%u\n",
+		 hw_sched_id);
+
+	return -ETIMEDOUT;
 }
 
 static int sriov_gpuiov_cmd_direct_locked(struct amdgpu_device *adev,
@@ -326,7 +394,21 @@ static int sriov_gpuiov_cmd_direct_locked(struct amdgpu_device *adev,
 					  u32 vf_idx, u32 next_vf_idx,
 					  u32 cmd)
 {
-	return -EOPNOTSUPP;
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+
+	if (hw_sched_id >= gpuiov->num_ctrl_blocks ||
+	    !gpuiov->ctrl_blocks[hw_sched_id].enabled)
+		return -EINVAL;
+	if (!adev->sriov->gfx_funcs ||
+	    !adev->sriov->gfx_funcs->gpuiov_set_cmd)
+		return -EOPNOTSUPP;
+
+	if (!sriov_gpuiov_is_hw_sched_type_gfx(gpuiov, hw_sched_id))
+		return -EOPNOTSUPP;
+
+	return adev->sriov->gfx_funcs->gpuiov_set_cmd(adev, hw_sched_id,
+						      vf_idx, next_vf_idx,
+						      cmd);
 }
 
 static int
@@ -353,6 +435,7 @@ static int sriov_gpuiov_cmd_iovm_locked(struct amdgpu_device *adev,
 					u32 cmd)
 {
 	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	unsigned int hw_sched_id;
 	u32 xcc_mask;
 	int r;
 
@@ -371,12 +454,23 @@ static int sriov_gpuiov_cmd_iovm_locked(struct amdgpu_device *adev,
 				      gpuiov->cmd_resp_cpu_addr,
 				      SRIOV_GPUIOV_CMD_RESP_SIZE,
 				      gpuiov->cmd_timeout_us);
-	if (r != -EOPNOTSUPP && r != -ENODEV && r != -EIO)
+	if (r)
 		return r;
-	if (!r)
-		return 0;
 
-	return -EOPNOTSUPP;
+	for (hw_sched_id = 0; hw_sched_id < gpuiov->num_ctrl_blocks;
+	     hw_sched_id++) {
+		if (!(hw_sched_mask & BIT(hw_sched_id)))
+			continue;
+		if (!gpuiov->ctrl_blocks[hw_sched_id].enabled)
+			continue;
+
+		r = sriov_gpuiov_wait_cmd_complete(adev, hw_sched_id,
+						   gpuiov->cmd_timeout_us);
+		if (r)
+			return r;
+	}
+
+	return 0;
 }
 
 static int sriov_gpuiov_cmd_locked(struct amdgpu_device *adev,
@@ -401,6 +495,8 @@ static int sriov_gpuiov_cmd_locked(struct amdgpu_device *adev,
 	     hw_sched_id++) {
 		if (!(hw_sched_mask & BIT(hw_sched_id)))
 			continue;
+		if (!gpuiov->ctrl_blocks[hw_sched_id].enabled)
+			continue;
 
 		r = sriov_gpuiov_cmd_direct_wait_locked(
 			adev, hw_sched_id, vf_idx, next_vf_idx, cmd);
diff --git a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.h b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.h
index e7bc765be046..f638e486322c 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.h
@@ -118,6 +118,21 @@ struct sriov_gpuiov {
 		ctrl_blocks[SRIOV_GPUIOV_MAX_CTRL_BLOCKS];
 };
 
+#define sriov_is_hw_sched_type_gfx(adev, hw_sched_id) \
+	sriov_gpuiov_is_hw_sched_type_gfx(&(adev)->sriov->gpuiov, (hw_sched_id))
+
+static inline bool
+sriov_gpuiov_is_hw_sched_type_gfx(struct sriov_gpuiov *gpuiov,
+				  unsigned int hw_sched_id)
+{
+	if (!gpuiov || hw_sched_id >= gpuiov->num_ctrl_blocks)
+		return false;
+
+	return gpuiov->ctrl_blocks[hw_sched_id].enabled &&
+	       gpuiov->ctrl_blocks[hw_sched_id].hw_sched_type ==
+	       SRIOV_GPUIOV_SCHED_GFX;
+}
+
 extern const struct sriov_init_func sriov_gpuiov_func;
 bool sriov_gpuiov_is_cmd_complete(struct amdgpu_device *adev,
 				  unsigned int hw_sched_id);
-- 
2.34.1

