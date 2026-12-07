Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9FC3606A330
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GtT2ExzU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D0A910F178;
	Mon,  7 Dec 2026 10:20:57 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010067.outbound.protection.outlook.com [52.101.85.67])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A464610F17F
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:20:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BxBFGX8og6iKoD4z0401UFLMrdJafsiU5ebwogKc6V3O4YgbnXYHSGek4N20A4ZVSW2pk+4cpC9wnGM0/8/6NoiPLIQ2nPHuK8xx67I3ttNWDUzd3jhFzfsuzUDd44BVezjoA1MmUh1+Vu2CEmzZI2wSDjrcme496ceSo62w68T1Lux5RVpItEussMc4M++t1qW6snGQbgsBQkAKe+P512r262fPTLIBXtNx0T+tCByZCmSjGK24j/3c5f3scbd6ErC+kAEZdS0gg/wv6gppDG/I8mJR3U73bDCYjBDO7de6S0IFK41NvQhs2AG5JyjVJgqdIrOyY1se/vzlr1JVcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LNg13wbO6cOSgRHi7cMpJhoK4HZHXnD5epNEjvTqTaw=;
 b=Mgkvh7Fh7mOcvDLhWFhv7bAge22k+m09diqOB1cI7pl+lv0R66QqvthPgJZHdDvChv2p9J1Leu7PDtcJsBbAtFRK+XjWMqKmIqPkW+Nf3uPFjyo95FVrjWU4+lDu+SEinUtjuEXYl/P5ojgWX8+UYCTPg5+2J9JppjfBsH6Nydn15dM0YE6xcdojrqPyB4+kRdgPclqHsnTYMztUKMNryhr5l+GXGDKKkcFaV1kICn+F0y2VlYyBGQTDFR8n7jMyVOljs510uqL3BSUfD9e9LucNs4905uOYh92GoF1/IQuk6/mfzDWrZH1HgvZqY8ZPayUR96cwAXDn9P0NlKtGcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LNg13wbO6cOSgRHi7cMpJhoK4HZHXnD5epNEjvTqTaw=;
 b=GtT2ExzUAlJXXY9YZdtbdQOnuNxtPH+JfFSSH0/ZhVqD5BwfKP8dIGaaz5R+pTkcn9ndqQGCcS2ldLSEY2L8DTYvyGxwc2Da5562RthmTN0Q4HS58+VT+LtrUbWTixUkt+cUhfmbqLfhwqPe/MkNAC7hd6oGEkG+LPhOW7Lj1F4=
Received: from DM6PR01CA0020.prod.exchangelabs.com (2603:10b6:5:296::25) by
 CY5PR12MB6455.namprd12.prod.outlook.com (2603:10b6:930:35::10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 10:20:48 +0000
Received: from DS1PEPF00053453.namprd04.prod.outlook.com
 (2603:10b6:5:296:cafe::a7) by DM6PR01CA0020.outlook.office365.com
 (2603:10b6:5:296::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:20:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS1PEPF00053453.mail.protection.outlook.com (10.167.23.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:20:47 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:20:47 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:20:46 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 30/69] drm/amd/sriov: add the PF debugfs
 directory
Date: Mon, 7 Dec 2026 18:20:40 +0800
Message-ID: <12e1144f9508e34c4e2e833325a0cbb1018fd6ff.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF00053453:EE_|CY5PR12MB6455:EE_
X-MS-Office365-Filtering-Correlation-Id: 856e4d0f-e34d-408e-834d-08df544bc2e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|10067099003|56012099006|261026121527099003|261102123227099003|261022115727099003|261022075727099003|261022113327099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: xbJlTC6VMJCwx2OOct8MIvCp26fei1ptwXXVPrVnvnJNNcEnb8j45Zm5k6w8o7pKSL5g1PxOvdpYFvCY+m2GMsZ4K0Q1pT/MmkASHwF/B3iTV0AVShqwrJcUIKKKaDrdsv3bAvSD8GCSHBz4+ozcUCzR7k3QS2FmXIqUrJtaE6WVlV2nEecmiKKfkXSqtl9hmyh77KfQG0j6wPlf9hyfQs+RyvBzpePB3nDVulTZQP2q80E9k4tAWoou3QC3qfI171xqrZCA5hueacY3awFBUpXfrkdMaasocSLF34fHwwZ37StDLK/sSGC3UAXJ4F3+1S+MgDpTegOhyMcft8kQ7Hl3UXhMeDOvzGEZEbWtSmhUMTNa2xAG+7Kp0DbS6MK0bFUyIM8F30oAPBRRvYFAmpHmx1rKVOkHSfVFfQozT26f93/awJ/yRcoWayio3phHGTzRdCyfwz27s45U2KRseXiJQFeRG7xwpzajJyqVbE8S3FhNkrrkt++2BX9MkhqS3kJhgPUSGKIzXYjlkw5VM0ZEWWBQCg50pDmjA1XDgcNoBm/xejqzS2aSeYyxGhaJ/9KddtdUwTy90yNnv0J7XJc3plAT8RxYmG2dqf9N1kaG4UxBw0XxmOZdm66fUlyYkQ7nvfSxROUN5ZNg9sH21aV/ToJMFsskeN1W09vC0QlQbSpGpRTy3ldQDhO3X/ZNh+W9d3iHO1lTuzwz4kZ0Kg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261022115727099003)(261022075727099003)(261022113327099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261009223027099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: L5fzVWWhwqyP1ZzypbnmLr9dko3qZIU5cA7NW+1Qpy8FYXL05ZM30EBYvHsbxeAW5xtETwyROnLEF27g67F3SXg8HdgSlfY5arzBL9S1sI+2eBYKcae0Y8CBTFCLGF43OAH56QNQ4EHZLSci45gjCmPXGgkC62urvL12Qtu71XxhALxpDf7UWL+WRVaU+CYKtwCXZjoYS4isKA3F3LxYnD0/FZy6vD+ZXhprNiM/nuJs/oYbf0PT/ORyo4OrcRzG2sdY6tYxifGIAVuECaW/iGzcfa1ES4DAcyQ9R1scqMm2cxoRuhWjBB1Zknx94hvRbxXsGtrbKxBkqU0vpv5z3dzq/249ICoIFZQQzSnhXE6NPNR//KqJhlbP0eU6xO9+y4SUZEv0O//jEiGRLMnAOSNxOcmItgx1VAEET4ru49+J/hnXZNTVqjuDvufGRPog
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:20:47.8520 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 856e4d0f-e34d-408e-834d-08df544bc2e9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS1PEPF00053453.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6455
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

Create the sriov/pf debugfs directory on the PF host. Later commits
add the individual debugfs files under it.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_debugfs.c   |  2 +
 .../gpu/drm/amd/amdgpu/amdgpu_sriov_host.h    |  1 +
 drivers/gpu/drm/amd/sriov/Makefile            |  1 +
 drivers/gpu/drm/amd/sriov/sriov_debugfs.c     | 40 +++++++++++++++++++
 4 files changed, 44 insertions(+)
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_debugfs.c

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_debugfs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_debugfs.c
index 2d786639d081..85861608370f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_debugfs.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_debugfs.c
@@ -2601,6 +2601,8 @@ int amdgpu_debugfs_init(struct amdgpu_device *adev)
 		debugfs_create_blob("amdgpu_discovery", 0444, root,
 				    &adev->discovery.debugfs_blob);
 
+	sriov_host_debugfs_init(adev);
+
 	return 0;
 }
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h
index 12997f323f9b..763f86580b06 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h
@@ -33,6 +33,7 @@ struct amdgpu_ip_block_version;
 struct amdgpu_sriov;
 
 void sriov_host_parse_numvfs(struct amdgpu_device *adev);
+void sriov_host_debugfs_init(struct amdgpu_device *adev);
 void sriov_host_vf_in_use(const struct pci_driver *pdrv);
 bool sriov_host_pf_running(struct amdgpu_device *adev);
 extern const struct amdgpu_ip_block_version sriov_host_v1_0_ip_block;
diff --git a/drivers/gpu/drm/amd/sriov/Makefile b/drivers/gpu/drm/amd/sriov/Makefile
index 31cb96c06aad..f9d7a39633d5 100644
--- a/drivers/gpu/drm/amd/sriov/Makefile
+++ b/drivers/gpu/drm/amd/sriov/Makefile
@@ -26,6 +26,7 @@
 AMD_SRIOV_FILES :=
 
 AMD_SRIOV_FILES += ../sriov/sriov.o
+AMD_SRIOV_FILES += ../sriov/sriov_debugfs.o
 AMD_SRIOV_FILES += ../sriov/sriov_iovm.o
 AMD_SRIOV_FILES += ../sriov/sriov_gpuiov.o
 AMD_SRIOV_FILES += ../sriov/sriov_gfx_v13_0.o
diff --git a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
new file mode 100644
index 000000000000..fee63a020f51
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
@@ -0,0 +1,40 @@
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
+#include <linux/debugfs.h>
+
+#include "amdgpu.h"
+#include "sriov.h"
+
+void sriov_host_debugfs_init(struct amdgpu_device *adev)
+{
+	struct dentry *root;
+	struct dentry *sriov_dir;
+
+	if (!amdgpu_sriov_pf(adev) || !adev->sriov)
+		return;
+
+	root = adev_to_drm(adev)->primary->debugfs_root;
+	sriov_dir = debugfs_create_dir("sriov", root);
+	debugfs_create_dir("pf", sriov_dir);
+}
-- 
2.34.1

