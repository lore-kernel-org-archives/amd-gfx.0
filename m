Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86797606A32C
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pbxGY+go
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1FEE8112EA9;
	Fri,  4 Dec 2026 10:54:50 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012001.outbound.protection.outlook.com [40.107.209.1])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1907A112EA9
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:54:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IM6rcNvKsHfaKvUDTDXKfIwBnuvkQC3zbwUtpUoblB0bcD71cl0HKMYb4knYryGZgLuHIXWmhYjxsSAIot5Hbb6r9mwRoLoPbkHs1zZitBWRIkF/pVhNrGXIrqF0EthEL4qfMKSbswTvqaj+KBOcHvYCB8aCu32LVD0e/2f6YWKrVC7Mo6EBbhiBlyZc24IlOmxhZx3fM5Qfdhbe28Mvf0aOd4mEIRJZKwMpFx4X40d+LtTpVyaJE1Rgz2Nt+3RoZcBh1Y/sTxXk4uRbSJe4gkcNaqxNZtqEkrqABAZWpN97zqDpNoQ2gJmr+lP2LD9GOvgTYajatjbV8zaL+Zwxyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z/Xdn6Cyd4xc09hWGOSRGcbhj/0/50Mn/5Ztt0dUFfg=;
 b=eLXF7CSalpVkJ5Yh0ZwHzEiQVzlCfTiqqXYVkC5gtglU9KYVUP7jX2Fpq83dtR3I+koztZYFkPfm73rGPDFSN68Cieg0j4vTdctFbCZ/Ffl/DkfDOyxQJivA9verMJcsQ9XTjgPn4H/pONdaATk4t5D3sFDs8jXqgNPHUtBNk2dT5Z3d1dkv74pKZ6Xw+dAlMb+zkiPq9La0MkTr1c0XUUYSRnCHOMey/SjBp9GAmIEdMp3QJ5vG9gl4OSL5F4YtrUSdIxDO1cJElkBy+vEY7OEFARddMCS6e9oUDhdGE5ixFwQfG/WwkDPJA6yGuyk3shcfOXLUonjswMdsbQtulA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z/Xdn6Cyd4xc09hWGOSRGcbhj/0/50Mn/5Ztt0dUFfg=;
 b=pbxGY+goEM9WkSAPnjbiBCoB+/P/z5XQQdNa7s1WtRDUWGzZhseG8YDFU1wAlGCJXT/F3Dw91wMgisSrzTFIRpR5tjDOYTqQjFEWpPredkuPnDEobG4XMo9TaEgWvK6yiaVoVlXmm9UlC4vQXy+SnK1oEKUt7DEocc9G7Nwn1JY=
Received: from BY5PR04CA0003.namprd04.prod.outlook.com (2603:10b6:a03:1d0::13)
 by PH7PR12MB7843.namprd12.prod.outlook.com (2603:10b6:510:27e::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 10:54:39 +0000
Received: from PH4PEPF0000B610.namprd21.prod.outlook.com
 (2603:10b6:a03:1d0:cafe::63) by BY5PR04CA0003.outlook.office365.com
 (2603:10b6:a03:1d0::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:54:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH4PEPF0000B610.mail.protection.outlook.com (10.167.243.91) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Fri, 4 Dec 2026 10:54:38 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:54:34 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:54:33 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 15/34] drm/amd/sriov: add GPUIOV service
Date: Fri, 4 Dec 2026 18:54:27 +0800
Message-ID: <76547ee4e3ef63798e7a3a26d4fb927333d22b93.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B610:EE_|PH7PR12MB7843:EE_
X-MS-Office365-Filtering-Correlation-Id: a35a9335-4725-4243-6f3e-08df51f4fdcd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|261102123227099003|56012099006|261022115727099003|261022113327099003|261022075727099003|261021121427099003|261026140227099003|261022105027099003|261028144727099003|261026121527099003|261021123027099003|10067099003|261009223027099003|22082099003|18002099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: AZD97U1UI0ifeSMt7QfWqSbJ299tu+lx43IX4krWt+RsuMfFacOT6qN9sG7KyOUqL7ab/IOSlrMwoS9/wZJo7E00WW5J/dAbF7w7pYezET32o4V5C4WgiE5HdRLUTjNUSgqNm82ff5PYvSivQvTH/0S3/Fk5dsmKmjEXKWd5gpn4r2xiOcHRcsLTNEe8Lpyo7i+EcVPfJIcAaQXJOva6bVPTsUBuz20q3ogpKKg1DDyUvfSyFDD9JCoBUrzZxFrjth5PTY/mSd9p3Hrv4I8kCSTtqNG+kaK/7E+8ybwMN5NkFIiZabhNe9FtOz6n4mOBNvWzT/WxnSR2f/yBT/+QW2jt7jkPg2efSaEao8Qpc+g+U6qmw5wC/OLzM+dMSb2Mniv++TWzFmw/epgRCfZXjUtraO+FfeC6kZYmTeXGr3Ylwa3uks1H3xAE37A+fwoFfjNx0Ah+quJmhEzSbUIt7I9orYMaRBNYUxK/qZ7O6wVpdgFQp4Yq+fMpq1eRSkkPjt0yAv3tyfpS1h4eH3icMRj3BgM7L4NdjG/KpZ+cak3NPHsrwBcP+HvHyjlxcHr3skZFQPQ5q731LpSDHD19sWMpY7sWvrGKiHaYKwxFpzy1HWmLJfvfdpQTNtEsBMm8h0sFm7tNRED2MYLvsPasJzAprARbnCvb6q+HurBWAtKrV/LLfYo+D2OSlICcmuZveJz9lHKjfbdJr45ea2KqLA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(261102123227099003)(56012099006)(261022115727099003)(261022113327099003)(261022075727099003)(261021121427099003)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261021123027099003)(10067099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: eP7F4tAx7Wsg+azR91+8RtbLY10q+5I48uER/OCaBSaDI/8kQW754MZrrCzpITPlXocfKd8Ha6u+r498/uiV3q/9BMuC4Yvrjxhb5ZS1LOp0rb+zZ7mTcHJe1huTJfBpCHSJso2PsL7y1nnbhFsqJGv3D4liRphK5wBh7w8Tno+T78HP1T211l1E/Pgy3atuwRpQUguYdp6JMBj5TFtpw9swy9ysWriESymkyUrEpgb3+lIBdcd52rbG8rZPbRjyaAgQxrsffhQahNQV21cvAUWfYWphEL5tpzUp8LBSWeW0oaAKaPzqWenurf6aLKV6cnlheIXc2ai4ayxAgPvUTmUsE2BwkIHpPYZCobm5QeeuAqFjAFlRX3qeGxJawccOLK2gz33p6kbvcqc7e+Hmiyjk4+EkcPUqR4H2Mk6u4ec4wxNFAPA6doQ6iM1lNb2W
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:54:38.1148 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a35a9335-4725-4243-6f3e-08df51f4fdcd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH4PEPF0000B610.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7843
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

Add GPUIOV VSEC discovery, control-block management, VF PCI exposure
helpers and command submission through register or IOVM-backed paths.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/Makefile       |   1 +
 drivers/gpu/drm/amd/sriov/sriov.c        |  82 ++++
 drivers/gpu/drm/amd/sriov/sriov.h        |  12 +
 drivers/gpu/drm/amd/sriov/sriov_gpuiov.c | 452 +++++++++++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_gpuiov.h | 136 +++++++
 5 files changed, 683 insertions(+)
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_gpuiov.h

diff --git a/drivers/gpu/drm/amd/sriov/Makefile b/drivers/gpu/drm/amd/sriov/Makefile
index 4fd54bced392..ae9996e2395c 100644
--- a/drivers/gpu/drm/amd/sriov/Makefile
+++ b/drivers/gpu/drm/amd/sriov/Makefile
@@ -27,3 +27,4 @@ AMD_SRIOV_FILES :=
 
 AMD_SRIOV_FILES += ../sriov/sriov.o
 AMD_SRIOV_FILES += ../sriov/sriov_iovm.o
+AMD_SRIOV_FILES += ../sriov/sriov_gpuiov.o
diff --git a/drivers/gpu/drm/amd/sriov/sriov.c b/drivers/gpu/drm/amd/sriov/sriov.c
index 7e8274c7638e..55fbc4f04dd4 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov.c
@@ -28,6 +28,9 @@
 #include "amdgpu_virt.h"
 #include "sriov.h"
 
+#define SRIOV_PCI_SRIOV_CAP_VF_10BIT_TAG	BIT(2)
+#define SRIOV_PCI_SRIOV_CTRL_VF_10BIT_TAG	BIT(5)
+
 void sriov_init_func_add(struct amdgpu_device *adev,
 			 const struct sriov_init_func *func)
 {
@@ -47,6 +50,7 @@ void sriov_init_func_add(struct amdgpu_device *adev,
 
 static int sriov_set_init_funcs(struct amdgpu_device *adev)
 {
+	sriov_init_func_add(adev, &sriov_gpuiov_func);
 	return 0;
 }
 
@@ -76,6 +80,8 @@ static int sriov_early_init(struct amdgpu_ip_block *ip_block)
 	return 0;
 
 err_fini:
+	kfree(sriov);
+	adev->sriov = NULL;
 	return r;
 }
 
@@ -92,6 +98,82 @@ static int sriov_fini(struct amdgpu_device *adev)
 	return 0;
 }
 
+static int sriov_host_enable_vf_10bit_tag(struct amdgpu_device *adev)
+{
+	u32 cap;
+	u16 ctrl;
+	int pos;
+	int r;
+
+	pos = pci_find_ext_capability(adev->pdev, PCI_EXT_CAP_ID_SRIOV);
+	if (!pos)
+		return -ENODEV;
+
+	r = pci_read_config_dword(adev->pdev, pos + PCI_SRIOV_CAP, &cap);
+	if (r)
+		return r;
+	if (!(cap & SRIOV_PCI_SRIOV_CAP_VF_10BIT_TAG))
+		return 0;
+
+	r = pci_read_config_word(adev->pdev, pos + PCI_SRIOV_CTRL, &ctrl);
+	if (r)
+		return r;
+
+	ctrl |= SRIOV_PCI_SRIOV_CTRL_VF_10BIT_TAG;
+	return pci_write_config_word(adev->pdev, pos + PCI_SRIOV_CTRL, ctrl);
+}
+
+int sriov_host_enable_vfs(struct amdgpu_device *adev)
+{
+	struct amdgpu_sriov *sriov = adev->sriov;
+	int enabled_vfs;
+	int r;
+
+	if (!amdgpu_sriov_pf(adev))
+		return 0;
+	if (!sriov)
+		return -EINVAL;
+	if (sriov->pci_vfs_enabled)
+		return 0;
+
+	enabled_vfs = pci_num_vf(adev->pdev);
+	if (enabled_vfs == adev->num_vfs) {
+		r = sriov_host_enable_vf_10bit_tag(adev);
+		if (r)
+			return r;
+		sriov->pci_vfs_enabled = true;
+		return 0;
+	}
+	if (enabled_vfs)
+		return -EBUSY;
+
+	r = pci_enable_sriov(adev->pdev, adev->num_vfs);
+	if (r)
+		return r;
+
+	r = sriov_host_enable_vf_10bit_tag(adev);
+	if (r) {
+		pci_disable_sriov(adev->pdev);
+		return r;
+	}
+
+	sriov->pci_vfs_enabled = true;
+	return 0;
+}
+
+void sriov_host_disable_vfs(struct amdgpu_device *adev)
+{
+	struct amdgpu_sriov *sriov = adev->sriov;
+
+	if (!sriov)
+		return;
+
+	if (sriov->pci_vfs_enabled || pci_num_vf(adev->pdev)) {
+		pci_disable_sriov(adev->pdev);
+		sriov->pci_vfs_enabled = false;
+	}
+}
+
 static int sriov_sw_init(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index 58f93c487440..8d1c551691a5 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -25,8 +25,11 @@
 #ifndef __SRIOV_H__
 #define __SRIOV_H__
 
+#include <linux/sizes.h>
 #include <linux/types.h>
 
+#include "sriov_gpuiov.h"
+
 struct amdgpu_device;
 
 struct sriov_init_func {
@@ -43,11 +46,18 @@ struct sriov_init_func {
 
 #define SRIOV_MAX_INIT_FUNCS	16
 
+#define SRIOV_VF_FB_ALIGNMENT	SZ_16M
+
+#define SRIOV_FLAG_GC_REG_RLC_EN		BIT_ULL(20)
+
 struct amdgpu_sriov {
 	struct amdgpu_device *adev;
+	u64 flags;
+	struct sriov_gpuiov gpuiov;
 	const struct sriov_init_func
 		*init_funcs[SRIOV_MAX_INIT_FUNCS];
 	unsigned int num_init_funcs;
+	bool pci_vfs_enabled;
 	bool sw_init;
 	bool hw_init;
 	bool late_init;
@@ -55,5 +65,7 @@ struct amdgpu_sriov {
 
 void sriov_init_func_add(struct amdgpu_device *adev,
 			 const struct sriov_init_func *func);
+int sriov_host_enable_vfs(struct amdgpu_device *adev);
+void sriov_host_disable_vfs(struct amdgpu_device *adev);
 
 #endif
diff --git a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
new file mode 100644
index 000000000000..be3fdc50fc50
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
@@ -0,0 +1,452 @@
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
+#include <linux/bitops.h>
+#include <linux/delay.h>
+#include <linux/jiffies.h>
+#include <linux/pci.h>
+#include <linux/slab.h>
+
+#include "amdgpu.h"
+#include "sriov_iovm.h"
+#include "sriov.h"
+
+#define SRIOV_GPUIOV_DEFAULT_CMD_TIMEOUT_US	(500 * 1000)
+#define SRIOV_GPUIOV_EMU_CMD_TIMEOUT_US	(4 * 60 * 1000 * 1000)
+#define SRIOV_GPUIOV_CMD_RESP_SIZE		PAGE_SIZE
+
+static int
+sriov_gpuiov_assign_ctrl_block(struct sriov_gpuiov *gpuiov,
+			       unsigned int hw_sched_id,
+			       const struct sriov_gpuiov_hw_sched_static_config *block)
+{
+	struct sriov_gpuiov_ctrl_block *ctrl_block;
+
+	if (hw_sched_id >= SRIOV_GPUIOV_MAX_CTRL_BLOCKS)
+		return -ENOSPC;
+	if (!(block->supported_modes &
+	      SRIOV_GPUIOV_SCHED_MODE_MASK(block->sched_mode)))
+		return -EINVAL;
+
+	ctrl_block = &gpuiov->ctrl_blocks[hw_sched_id];
+	ctrl_block->name = block->name;
+	ctrl_block->hw_sched_type = block->hw_sched_type;
+	ctrl_block->sched_block = block->sched_block;
+	ctrl_block->sched_mode = block->sched_mode;
+	ctrl_block->supported_modes = block->supported_modes;
+	ctrl_block->cur_gpu_state = SRIOV_GPUIOV_CMD_SHUTDOWN_GPU;
+	ctrl_block->cur_vf_id = SRIOV_GPUIOV_INVALID_FUNC_ID;
+	ctrl_block->hw_inst = block->hw_inst;
+	ctrl_block->enabled = true;
+
+	return 0;
+}
+
+static bool
+sriov_gpuiov_skip_block(struct amdgpu_device *adev,
+			const struct sriov_gpuiov_hw_sched_static_config *block,
+			unsigned int idx)
+{
+	if (block->hw_sched_type != SRIOV_GPUIOV_SCHED_GFX)
+		return false;
+
+	if (!adev->gfx.xcc_mask)
+		return false;
+
+	return !(adev->gfx.xcc_mask & BIT(block->hw_inst));
+}
+
+static int
+sriov_gpuiov_ctrl_block_setup(struct amdgpu_device *adev)
+{
+	return -EOPNOTSUPP;
+}
+
+static bool
+sriov_gpuiov_valid_func_id(struct sriov_gpuiov *gpuiov, unsigned int vf_idx)
+{
+	return vf_idx < gpuiov->num_vfs ||
+	       vf_idx == SRIOV_GPUIOV_PF_FUNC_ID;
+}
+
+static u32
+sriov_gpuiov_invalid_idx_vf(struct sriov_gpuiov *gpuiov)
+{
+	return gpuiov->num_vfs + 1;
+}
+
+static u32
+sriov_gpuiov_ctrl_block_xcc_mask(
+	struct sriov_gpuiov *gpuiov,
+	const struct sriov_gpuiov_ctrl_block *ctrl_block)
+{
+	if (!ctrl_block->enabled ||
+	    ctrl_block->hw_sched_type != SRIOV_GPUIOV_SCHED_GFX)
+		return 0;
+
+	return BIT(ctrl_block->hw_inst);
+}
+
+static u32
+sriov_gpuiov_hw_sched_mask_to_xcc_mask(struct sriov_gpuiov *gpuiov,
+				       u32 hw_sched_mask)
+{
+	u32 xcc_mask = 0;
+	unsigned int hw_sched_id;
+
+	if (!gpuiov || !hw_sched_mask)
+		return 0;
+
+	for (hw_sched_id = 0; hw_sched_id < gpuiov->num_ctrl_blocks;
+	     hw_sched_id++) {
+		if (!(hw_sched_mask & BIT(hw_sched_id)))
+			continue;
+		if (!gpuiov->ctrl_blocks[hw_sched_id].enabled)
+			continue;
+
+		xcc_mask |= sriov_gpuiov_ctrl_block_xcc_mask(
+			gpuiov, &gpuiov->ctrl_blocks[hw_sched_id]);
+	}
+
+	return xcc_mask;
+}
+
+static u32 sriov_gpuiov_find_vsec(struct amdgpu_device *adev)
+{
+	u32 header;
+	u16 pos = 0;
+	int r;
+
+	while ((pos = pci_find_next_ext_capability(adev->pdev, pos,
+						   PCI_EXT_CAP_ID_VNDR))) {
+		r = pci_read_config_dword(adev->pdev, pos + PCI_VNDR_HEADER,
+					  &header);
+		if (r != PCIBIOS_SUCCESSFUL)
+			continue;
+
+		if (PCI_VNDR_HEADER_ID(header) == SRIOV_PCI_GPUIOV_VSEC_ID)
+			return pos;
+	}
+
+	return 0;
+}
+
+static int sriov_gpuiov_sw_init(struct amdgpu_device *adev)
+{
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+
+	mutex_init(&gpuiov->lock);
+	gpuiov->vsec_pos = 0;
+	gpuiov->cmd_timeout_us = SRIOV_GPUIOV_DEFAULT_CMD_TIMEOUT_US;
+	if (amdgpu_emu_mode)
+		gpuiov->cmd_timeout_us = SRIOV_GPUIOV_EMU_CMD_TIMEOUT_US;
+	gpuiov->num_ctrl_blocks = 0;
+	gpuiov->cmd_resp_bo = NULL;
+	gpuiov->cmd_resp_mc_addr = 0;
+	gpuiov->cmd_resp_cpu_addr = NULL;
+	gpuiov->vf_gpu_states = NULL;
+	gpuiov->num_vfs = 0;
+	gpuiov->sw_init = true;
+	gpuiov->hw_init = false;
+
+	return 0;
+}
+
+static int sriov_gpuiov_sw_fini(struct amdgpu_device *adev)
+{
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+
+	if (!gpuiov->sw_init)
+		return 0;
+
+	kfree(gpuiov->vf_gpu_states);
+	gpuiov->vf_gpu_states = NULL;
+	gpuiov->num_ctrl_blocks = 0;
+	mutex_destroy(&gpuiov->lock);
+	gpuiov->sw_init = false;
+
+	return 0;
+}
+
+static int sriov_gpuiov_cmd_resp_init(struct amdgpu_device *adev)
+{
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+
+	if (gpuiov->cmd_resp_bo)
+		return 0;
+
+	return amdgpu_bo_create_kernel(adev, SRIOV_GPUIOV_CMD_RESP_SIZE,
+				       PAGE_SIZE, AMDGPU_GEM_DOMAIN_GTT,
+				       &gpuiov->cmd_resp_bo,
+				       &gpuiov->cmd_resp_mc_addr,
+				       &gpuiov->cmd_resp_cpu_addr);
+}
+
+static void sriov_gpuiov_cmd_resp_fini(struct amdgpu_device *adev)
+{
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+
+	amdgpu_bo_free_kernel(&gpuiov->cmd_resp_bo,
+			      &gpuiov->cmd_resp_mc_addr,
+			      &gpuiov->cmd_resp_cpu_addr);
+	gpuiov->cmd_resp_bo = NULL;
+	gpuiov->cmd_resp_mc_addr = 0;
+	gpuiov->cmd_resp_cpu_addr = NULL;
+}
+
+static int sriov_gpuiov_hw_init(struct amdgpu_device *adev)
+{
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	unsigned int state_count;
+	unsigned int i;
+	int r;
+
+	if (!gpuiov->sw_init)
+		return -EINVAL;
+
+	gpuiov->vsec_pos = sriov_gpuiov_find_vsec(adev);
+	if (!gpuiov->vsec_pos)
+		return -ENODEV;
+
+	r = sriov_gpuiov_ctrl_block_setup(adev);
+	if (r)
+		return r;
+
+	if (!gpuiov->num_ctrl_blocks)
+		return -EINVAL;
+
+	state_count = (adev->num_vfs + 1) * gpuiov->num_ctrl_blocks;
+	gpuiov->vf_gpu_states = kcalloc(state_count,
+					sizeof(*gpuiov->vf_gpu_states),
+					GFP_KERNEL);
+	if (!gpuiov->vf_gpu_states) {
+		gpuiov->num_ctrl_blocks = 0;
+		return -ENOMEM;
+	}
+
+	gpuiov->num_vfs = adev->num_vfs;
+	for (i = 0; i < state_count; i++)
+		gpuiov->vf_gpu_states[i] =
+			SRIOV_GPUIOV_CMD_SHUTDOWN_GPU;
+
+	r = sriov_gpuiov_cmd_resp_init(adev);
+	if (r)
+		goto err_free_state;
+
+	r = sriov_host_enable_vfs(adev);
+	if (r)
+		goto err_cmd_resp_fini;
+
+	gpuiov->hw_init = true;
+
+	return 0;
+
+err_cmd_resp_fini:
+	sriov_gpuiov_cmd_resp_fini(adev);
+err_free_state:
+	kfree(gpuiov->vf_gpu_states);
+	gpuiov->vf_gpu_states = NULL;
+	gpuiov->num_vfs = 0;
+
+	return r;
+}
+
+static int sriov_gpuiov_hw_fini(struct amdgpu_device *adev)
+{
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+
+	if (!gpuiov->hw_init)
+		return 0;
+
+	sriov_host_disable_vfs(adev);
+	sriov_gpuiov_cmd_resp_fini(adev);
+	kfree(gpuiov->vf_gpu_states);
+	gpuiov->vf_gpu_states = NULL;
+	gpuiov->num_vfs = 0;
+	gpuiov->vsec_pos = 0;
+	gpuiov->hw_init = false;
+
+	return 0;
+}
+
+int sriov_gpuiov_set_vf_access(struct amdgpu_device *adev,
+			       unsigned int vf_idx, u32 access_mode)
+{
+	if (!adev->sriov->gpuiov.hw_init)
+		return -EINVAL;
+	if (vf_idx >= adev->num_vfs)
+		return -EINVAL;
+
+	return sriov_iovm_drv_vf_access(adev, vf_idx, access_mode);
+}
+
+int sriov_gpuiov_set_vf_fb(struct amdgpu_device *adev,
+			   unsigned int vf_idx,
+			   u64 fb_offset, u64 fb_size)
+{
+	return -EOPNOTSUPP;
+}
+
+bool sriov_gpuiov_is_cmd_complete(struct amdgpu_device *adev,
+				  unsigned int hw_sched_id)
+{
+	return false;
+}
+
+static int sriov_gpuiov_wait_cmd_complete(struct amdgpu_device *adev,
+					  unsigned int hw_sched_id,
+					  u32 timeout_us)
+{
+	return -EOPNOTSUPP;
+}
+
+static int sriov_gpuiov_cmd_direct_locked(struct amdgpu_device *adev,
+					  unsigned int hw_sched_id,
+					  u32 vf_idx, u32 next_vf_idx,
+					  u32 cmd)
+{
+	return -EOPNOTSUPP;
+}
+
+static int
+sriov_gpuiov_cmd_direct_wait_locked(struct amdgpu_device *adev,
+				    unsigned int hw_sched_id,
+				    u32 vf_idx, u32 next_vf_idx,
+				    u32 cmd)
+{
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	int r;
+
+	r = sriov_gpuiov_cmd_direct_locked(adev, hw_sched_id, vf_idx,
+					   next_vf_idx, cmd);
+	if (r)
+		return r;
+
+	return sriov_gpuiov_wait_cmd_complete(adev, hw_sched_id,
+					      gpuiov->cmd_timeout_us);
+}
+
+static int sriov_gpuiov_cmd_iovm_locked(struct amdgpu_device *adev,
+					u32 hw_sched_mask,
+					u32 vf_idx, u32 next_vf_idx,
+					u32 cmd)
+{
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	u32 xcc_mask;
+	int r;
+
+	xcc_mask = sriov_gpuiov_hw_sched_mask_to_xcc_mask(gpuiov, hw_sched_mask);
+	if (!xcc_mask)
+		return -EINVAL;
+
+	if (!adev->psp.iovm_enabled)
+		return -EOPNOTSUPP;
+	if (!gpuiov->cmd_resp_cpu_addr || !gpuiov->cmd_resp_mc_addr)
+		return -ENODEV;
+
+	r = sriov_iovm_drv_gpuiov_cmd(adev, xcc_mask, 0, vf_idx,
+				      next_vf_idx, cmd,
+				      gpuiov->cmd_resp_mc_addr,
+				      gpuiov->cmd_resp_cpu_addr,
+				      SRIOV_GPUIOV_CMD_RESP_SIZE,
+				      gpuiov->cmd_timeout_us);
+	if (r != -EOPNOTSUPP && r != -ENODEV && r != -EIO)
+		return r;
+	if (!r)
+		return 0;
+
+	return -EOPNOTSUPP;
+}
+
+static int sriov_gpuiov_cmd_locked(struct amdgpu_device *adev,
+				   u32 hw_sched_mask,
+				   u32 vf_idx, u32 next_vf_idx, u32 cmd)
+{
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	unsigned int hw_sched_id;
+	int r;
+
+	if (!hw_sched_mask)
+		return -EINVAL;
+
+	r = sriov_gpuiov_cmd_iovm_locked(adev, hw_sched_mask, vf_idx,
+					 next_vf_idx, cmd);
+	if (!r)
+		return 0;
+	if (r != -EOPNOTSUPP && r != -ENODEV && r != -EIO)
+		return r;
+
+	for (hw_sched_id = 0; hw_sched_id < gpuiov->num_ctrl_blocks;
+	     hw_sched_id++) {
+		if (!(hw_sched_mask & BIT(hw_sched_id)))
+			continue;
+
+		r = sriov_gpuiov_cmd_direct_wait_locked(
+			adev, hw_sched_id, vf_idx, next_vf_idx, cmd);
+		if (r)
+			return r;
+	}
+
+	return 0;
+}
+
+int sriov_gpuiov_cmd_vf(struct amdgpu_device *adev,
+			u32 hw_sched_mask, unsigned int vf_idx,
+			u32 cmd)
+{
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	int r;
+
+	if (!gpuiov->hw_init)
+		return -EINVAL;
+	if (!hw_sched_mask)
+		return -EINVAL;
+	if (!sriov_gpuiov_valid_func_id(gpuiov, vf_idx))
+		return -EINVAL;
+
+	mutex_lock(&gpuiov->lock);
+	r = sriov_gpuiov_cmd_locked(
+		adev, hw_sched_mask, vf_idx,
+		sriov_gpuiov_invalid_idx_vf(gpuiov), cmd);
+	mutex_unlock(&gpuiov->lock);
+
+	return r;
+}
+
+int sriov_gpuiov_save_rlcv_state(struct amdgpu_device *adev,
+				 unsigned int hw_sched_id,
+				 unsigned int vf_idx)
+{
+	return sriov_gpuiov_cmd_vf(
+		adev, BIT(hw_sched_id), vf_idx,
+		SRIOV_GPUIOV_CMD_SAVE_RLCV_STATE);
+}
+
+const struct sriov_init_func sriov_gpuiov_func = {
+	.name = "gpuiov",
+	.sw_init = sriov_gpuiov_sw_init,
+	.sw_fini = sriov_gpuiov_sw_fini,
+	.hw_init = sriov_gpuiov_hw_init,
+	.hw_fini = sriov_gpuiov_hw_fini,
+};
diff --git a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.h b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.h
new file mode 100644
index 000000000000..e7bc765be046
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.h
@@ -0,0 +1,136 @@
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
+#ifndef __SRIOV_GPUIOV_H__
+#define __SRIOV_GPUIOV_H__
+
+#include <linux/bits.h>
+#include <linux/mutex.h>
+#include <linux/types.h>
+
+struct amdgpu_bo;
+struct amdgpu_device;
+struct sriov_init_func;
+struct pci_dev;
+
+#define SRIOV_PCI_GPUIOV_VSEC_ID		0x02
+#define SRIOV_PCI_GPUIOV_INTR_ENABLE		0x0c
+#define SRIOV_PCI_GPUIOV_INTR_STATUS		0x10
+#define SRIOV_PCI_GPUIOV_INTR_MAILBOX_ACK	BIT(24)
+#define SRIOV_PCI_GPUIOV_INTR_MAILBOX_VALID	BIT(25)
+
+#define SRIOV_GPUIOV_PF_FUNC_ID	31
+#define SRIOV_MAX_VF_NUM		SRIOV_GPUIOV_PF_FUNC_ID
+#define SRIOV_MAX_VF_SLOT		(SRIOV_MAX_VF_NUM + 1)
+#define SRIOV_GPUIOV_INVALID_FUNC_ID	U32_MAX
+
+#define SRIOV_GPUIOV_CMD_IDLE_GPU		0x01
+#define SRIOV_GPUIOV_CMD_SAVE_GPU_STATE		0x02
+#define SRIOV_GPUIOV_CMD_LOAD_GPU_STATE		0x03
+#define SRIOV_GPUIOV_CMD_RUN_GPU			0x04
+#define SRIOV_GPUIOV_CMD_INIT_GPU		0x07
+#define SRIOV_GPUIOV_CMD_SAVE_RLCV_STATE		0x08
+#define SRIOV_GPUIOV_CMD_LOAD_RLCV_STATE		0x09
+#define SRIOV_GPUIOV_CMD_CLEAR_VF_STATE		0x0a
+#define SRIOV_GPUIOV_CMD_SHUTDOWN_GPU		0x0d
+
+enum sriov_gpuiov_sched_type {
+	SRIOV_GPUIOV_SCHED_GFX,
+};
+
+enum sriov_gpuiov_sched_block {
+	SRIOV_GPUIOV_BLOCK_GFX = 0x0,
+	SRIOV_GPUIOV_BLOCK_UVD = 0x1,
+	SRIOV_GPUIOV_BLOCK_VCE = 0x2,
+	SRIOV_GPUIOV_BLOCK_UVD1 = 0x3,
+	SRIOV_GPUIOV_BLOCK_VCN = 0x4,
+	SRIOV_GPUIOV_BLOCK_VCN1 = 0x5,
+	SRIOV_GPUIOV_BLOCK_JPEG = 0x6,
+	SRIOV_GPUIOV_BLOCK_MAX = 0x7,
+	SRIOV_GPUIOV_BLOCK_ALL = 0xf0,
+};
+
+enum sriov_gpuiov_sched_mode {
+	SRIOV_GPUIOV_SCHED_FAIRNESS,
+	SRIOV_GPUIOV_SCHED_ROUND_ROBIN,
+};
+
+#define SRIOV_GPUIOV_SCHED_MODE_MASK(_mode) BIT(_mode)
+
+struct sriov_gpuiov_hw_sched_static_config {
+	const char *name;
+	enum sriov_gpuiov_sched_type hw_sched_type;
+	enum sriov_gpuiov_sched_block sched_block;
+	enum sriov_gpuiov_sched_mode sched_mode;
+	u32 supported_modes;
+	u8 hw_inst;
+};
+
+struct sriov_gpuiov_ctrl_block {
+	const char *name;
+	enum sriov_gpuiov_sched_type hw_sched_type;
+	enum sriov_gpuiov_sched_block sched_block;
+	enum sriov_gpuiov_sched_mode sched_mode;
+	u32 supported_modes;
+	u32 cur_gpu_state;
+	u32 cur_vf_id;
+	u8 hw_inst;
+	bool enabled;
+};
+
+#define SRIOV_GPUIOV_MAX_CTRL_BLOCKS	(20)
+
+struct sriov_gpuiov {
+	/* Protects GPUIOV command state transitions. */
+	struct mutex lock;
+	u32 vsec_pos;
+	u32 cmd_timeout_us;
+	u32 num_ctrl_blocks;
+	struct amdgpu_bo *cmd_resp_bo;
+	u64 cmd_resp_mc_addr;
+	void *cmd_resp_cpu_addr;
+	u32 *vf_gpu_states;
+	unsigned int num_vfs;
+	bool sw_init;
+	bool hw_init;
+	struct sriov_gpuiov_ctrl_block
+		ctrl_blocks[SRIOV_GPUIOV_MAX_CTRL_BLOCKS];
+};
+
+extern const struct sriov_init_func sriov_gpuiov_func;
+bool sriov_gpuiov_is_cmd_complete(struct amdgpu_device *adev,
+				  unsigned int hw_sched_id);
+int sriov_gpuiov_set_vf_access(struct amdgpu_device *adev,
+			       unsigned int vf_idx, u32 access_mode);
+int sriov_gpuiov_set_vf_fb(struct amdgpu_device *adev,
+			   unsigned int vf_idx,
+			   u64 fb_offset, u64 fb_size);
+int sriov_gpuiov_cmd_vf(struct amdgpu_device *adev,
+			u32 hw_sched_mask, unsigned int vf_idx,
+			u32 cmd);
+int sriov_gpuiov_save_rlcv_state(struct amdgpu_device *adev,
+				 unsigned int hw_sched_id,
+				 unsigned int vf_idx);
+
+#endif
-- 
2.34.1

