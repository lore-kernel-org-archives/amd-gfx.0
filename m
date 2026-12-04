Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3DBC606A683
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=G5LiLBrc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6462A112EAE;
	Fri,  4 Dec 2026 10:55:34 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012066.outbound.protection.outlook.com
 [40.93.195.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 09D47112EAF
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:55:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QaebyNAFKh6etf08W6eI1vjeTAxgQF8H27tFt8LMMKx4k0FRYHef22E7nkewwgqAtF79ZIEup0bisriSPapPpwUF7I7GkVzLYZ1T6BVvjegCofccNU5QJuP9nwwByEKp1XqJILCbOIAj/Fxv7P2vX9jWgni5yjKzIIXpOzXspyR+eJTegaCeqd92RzHlZVC6XK0Smle3CAsWY06EWOUBkzQD+nTI97poAHbkAamg8AyCKa5/6U7cFwhDLXb9/ZfiCV6ZeYUm2H0vfAlsZQs3zj8JJeytRkJD9bnVG6a589U0KKhSnDEj0K2PhLJD7UZWcWCfDi3b7zCACjc8o4Sawg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Nk831CSHLV8CwCKF0yogBLap3XxjQ/lA8L/JVscocWE=;
 b=amRbWEucygcZFScA4i9Zpob4nnTQKzH+agQsHGWhH1KeO552Z9a4/e2xxiNFTb5SSydSDerJV135XpAIdlZywImm60pIwL2ueWwyUVPIeo0+bIOwyNoXIZGSLUFkKPdEJpN8HJ+lPxGOk+/oN0oVvgDhOInK66FWBjIsODNdM0SOsVLEanvTRARRFmJhp/QEbHKoGv1H+K2DZN5tI3OrTF1smwTlt3iQofHmtRbGZfZPn9RJiTdsuFVglEptajOsSFvFwOIH6oAYTQUC1Wh9DLWtPWVH3aljXc1z+GohY+A1o5pYaTCumYRm/kPME7DNssB2N7wxcoJs2y2sefxhHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nk831CSHLV8CwCKF0yogBLap3XxjQ/lA8L/JVscocWE=;
 b=G5LiLBrcW4LVT1mCUBa9nEZH+yKZ+xegCEcAnd5Bo5V14F7PJSYZZFIbXKda16Gc7XF2dB1UU4UNn/9kLejyxMMQRj6VN49hnFI9MZaA9PLdk9eXUvPYdhV4mTqFR8tZPzJxP39hjHH+GuxVAbyU/oeAxBUsAL+wy6xn7bypqrQ=
Received: from MW4PR04CA0106.namprd04.prod.outlook.com (2603:10b6:303:83::21)
 by PH7PR12MB6720.namprd12.prod.outlook.com (2603:10b6:510:1b3::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 10:55:22 +0000
Received: from SJ5PEPF000001EE.namprd05.prod.outlook.com
 (2603:10b6:303:83:cafe::80) by MW4PR04CA0106.outlook.office365.com
 (2603:10b6:303:83::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:55:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ5PEPF000001EE.mail.protection.outlook.com (10.167.242.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:55:22 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:55:22 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:55:21 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 20/34] drm/amd/sriov: add FFBM service
Date: Fri, 4 Dec 2026 18:55:20 +0800
Message-ID: <c619798608e3717c800ff1338847556901095f17.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EE:EE_|PH7PR12MB6720:EE_
X-MS-Office365-Filtering-Correlation-Id: 54913500-394a-4f7d-3598-08df51f5184f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|260925022911599003|56012099006|260925021311599003|261102123227099003|260925021911599003|261026121527099003|261021121427099003|261028144727099003|261022105027099003|10067099003|261022113327099003|261026140227099003|261022115727099003|261022075727099003|261009223027099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: kM8tiHLQbgp3raDAzjd+DKuueBbTYsVCIRsWI4/WWuEwdAhavUlvfZEw5Xovy05xo3LfonA4SFWxGaZe9+sEYx8GnDu0Wk44nZmPyWThPT7iFybd6n46YpPdJkU+55j5eJYPrZWiWgy6Gg7dbDfTSFsA3DJPiKo7FwImx776uneipYKAYwU0IseBF+E8uIQ95M0PUrv0hpjTHXSPj7R3+OYJG6Eml+jJw9Fib8k0Dc+JNt1l9l9E84/9Iuw5SCilcTHM4FAVbtiMZdCHexZ8AZoCRkjI/td+CDovXVGdYm/VBqEDwO9HNsu8aR+oflxRPA/DHbEGn79VOFYp92Kd2neGGb8vw+lc1ZLj35QRXu89gG9mUOxYPIIFsYBzSirLJKltq5c/iOibxcfYGUnXDCsiH4BEZ16/wjgFbS/zMVLEmvSBDGnVvr6+lCkCWDhHA3o9uyv5+NCU2LB9Y2s7pxBaT2RCMGkvnPiQnrv29UUheXR0MhMKlp2HnXJSgH2rWcxWJij2WQvwIWDAEadaYexPA5gjsu0IkwHRkUF5fGQ+qVSHWv7tH0I055c/DHGqQuXVjZ9E8q/qF5RVPvIex+n/7IrjS1QgCQ5IUzFFOTe8/r1NEmUZS2Gu4nEvJDn7lok7amIazPtrOpBkoWtGod7TZ67tJ5na2+z/rq23qgxNeTsvSeft8YEEXw3VsMkhkGgPDkoH0w7qwcZeM1Eqyw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(260925022911599003)(56012099006)(260925021311599003)(261102123227099003)(260925021911599003)(261026121527099003)(261021121427099003)(261028144727099003)(261022105027099003)(10067099003)(261022113327099003)(261026140227099003)(261022115727099003)(261022075727099003)(261009223027099003)(18002099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: tLop3uEDOYkp9UMyBgYsJ5OBVrW30MsIKpjyHOoACyGO8d6HpKyNRIaCCNamee9Tt7Xp8lq4onhprq7hY3VovHJkZbFukE/eQv/YtFKI8MYPGUeVVOWuTV1S0Qv3SwYYLefhPpnbAMB4N59Ol/qohkkXFsM3Htuz9IBuf+ZdCWNpn7mkUEJp3CKBqxXeOdSNP3RxLYq0wUzYmKQOTlOf4WXvlKo2aGQB9F3kUYoqrONL+JH90zpe031IGF2R2N8Z2ko5QZJDgLvpNX9sMLm5RBq1jQjNw8ublmW5Gvf4nrmDLgX824Ht3sCtM8bRWFOX4t2oOOY8UAlzoYsmFOIcFo1x1+ff0rm/e18/iNAHzkR6I8I5v1J0pb023pBzwXEeM0YXLzh6oGdsoyGbQ1s/judfK/RhInBSVcIBvfZKO7u4HSA7DhM6KDlOgNsnka4C
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:55:22.5582 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 54913500-394a-4f7d-3598-08df51f5184f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EE.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6720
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

Add FFBM fragment setup, initialization, PF reserved mapping and VF
map/unmap helpers backed by IOVM commands. Provide GPA-to-SPA
translation and mapping queries used by VFMGR resource setup.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/Makefile     |   1 +
 drivers/gpu/drm/amd/sriov/sriov.c      |   1 +
 drivers/gpu/drm/amd/sriov/sriov.h      |   2 +
 drivers/gpu/drm/amd/sriov/sriov_ffbm.c | 332 +++++++++++++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_ffbm.h |  71 ++++++
 5 files changed, 407 insertions(+)
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_ffbm.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_ffbm.h

diff --git a/drivers/gpu/drm/amd/sriov/Makefile b/drivers/gpu/drm/amd/sriov/Makefile
index 6d032f9bceac..4bfb541af56f 100644
--- a/drivers/gpu/drm/amd/sriov/Makefile
+++ b/drivers/gpu/drm/amd/sriov/Makefile
@@ -32,3 +32,4 @@ AMD_SRIOV_FILES += ../sriov/sriov_gfx_v13_0.o
 AMD_SRIOV_FILES += ../sriov/sriov_gmc_v13_0.o
 AMD_SRIOV_FILES += ../sriov/sriov_mailbox.o
 AMD_SRIOV_FILES += ../sriov/sriov_nbif_v7_10.o
+AMD_SRIOV_FILES += ../sriov/sriov_ffbm.o
diff --git a/drivers/gpu/drm/amd/sriov/sriov.c b/drivers/gpu/drm/amd/sriov/sriov.c
index d122bb615d5f..17833e8d1fd9 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov.c
@@ -88,6 +88,7 @@ static int sriov_set_init_funcs(struct amdgpu_device *adev)
 {
 	sriov_init_func_add(adev, &sriov_gpuiov_func);
 	sriov_init_func_add(adev, &sriov_mailbox_func);
+	sriov_init_func_add(adev, &sriov_ffbm_func);
 	return 0;
 }
 
diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index 11d1e6fd0d14..38cbf2a7fbe2 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -30,6 +30,7 @@
 
 #include "sriov_gpuiov.h"
 #include "sriov_mailbox.h"
+#include "sriov_ffbm.h"
 
 struct amdgpu_device;
 
@@ -103,6 +104,7 @@ struct amdgpu_sriov {
 	u64 flags;
 	struct sriov_gpuiov gpuiov;
 	struct sriov_mailbox mailbox;
+	struct sriov_ffbm ffbm;
 	const struct sriov_init_func
 		*init_funcs[SRIOV_MAX_INIT_FUNCS];
 	unsigned int num_init_funcs;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_ffbm.c b/drivers/gpu/drm/amd/sriov/sriov_ffbm.c
new file mode 100644
index 000000000000..dafc66f1a08a
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_ffbm.c
@@ -0,0 +1,332 @@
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
+#include <linux/bitmap.h>
+
+#include "amdgpu.h"
+#include "sriov_iovm.h"
+#include "sriov.h"
+
+#define SRIOV_FFBM_MAX_RESERVED_BLOCK	0
+#define SRIOV_FFBM_PF_IDX		31
+
+static int sriov_ffbm_get_default_fragment(struct amdgpu_device *adev,
+					   u8 *fragment)
+{
+	if (!fragment)
+		return -EINVAL;
+
+	switch (amdgpu_ip_version(adev, GC_HWIP, 0)) {
+	case IP_VERSION(13, 0, 1):
+		*fragment = 10;
+		return 0;
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static u64 sriov_ffbm_page_size(const struct sriov_ffbm *ffbm)
+{
+	return 1ULL << (ffbm->default_fragment + 12);
+}
+
+static bool sriov_ffbm_map_valid(struct sriov_ffbm *ffbm, u64 size)
+{
+	if (!size)
+		return false;
+
+	return IS_ALIGNED(size, sriov_ffbm_page_size(ffbm));
+}
+
+static int sriov_ffbm_sw_init(struct amdgpu_device *adev)
+{
+	struct sriov_ffbm *ffbm = &adev->sriov->ffbm;
+	u8 default_fragment;
+	int r;
+
+	if (!adev->num_vfs)
+		return -EINVAL;
+
+	r = sriov_ffbm_get_default_fragment(adev, &default_fragment);
+	if (r)
+		return r;
+
+	ffbm->vf_mapped = bitmap_zalloc(adev->num_vfs, GFP_KERNEL);
+	if (!ffbm->vf_mapped)
+		return -ENOMEM;
+
+	mutex_init(&ffbm->lock);
+	mutex_lock(&ffbm->lock);
+	ffbm->num_vfs = adev->num_vfs;
+	ffbm->map_count = 0;
+	ffbm->map_fail_count = 0;
+	ffbm->default_fragment = default_fragment;
+	ffbm->max_reserved_block = SRIOV_FFBM_MAX_RESERVED_BLOCK;
+	ffbm->reserved_pool_size = 0;
+	ffbm->resources_ready = false;
+	ffbm->hw_init = false;
+	ffbm->sw_init = true;
+	mutex_unlock(&ffbm->lock);
+
+	return 0;
+}
+
+static int sriov_ffbm_sw_fini(struct amdgpu_device *adev)
+{
+	struct sriov_ffbm *ffbm = &adev->sriov->ffbm;
+
+	if (!ffbm->sw_init)
+		return 0;
+
+	mutex_lock(&ffbm->lock);
+	ffbm->resources_ready = false;
+	ffbm->hw_init = false;
+	ffbm->sw_init = false;
+	ffbm->num_vfs = 0;
+	ffbm->map_count = 0;
+	ffbm->map_fail_count = 0;
+	ffbm->default_fragment = 0;
+	ffbm->max_reserved_block = 0;
+	ffbm->reserved_pool_size = 0;
+	mutex_unlock(&ffbm->lock);
+
+	bitmap_free(ffbm->vf_mapped);
+	ffbm->vf_mapped = NULL;
+	mutex_destroy(&ffbm->lock);
+
+	return 0;
+}
+
+static int sriov_ffbm_hw_init(struct amdgpu_device *adev)
+{
+	struct sriov_ffbm *ffbm = &adev->sriov->ffbm;
+	u64 available_fb_size = 0;
+	u64 reserved_pool_size;
+	int r = 0;
+
+	mutex_lock(&ffbm->lock);
+	if (!ffbm->sw_init) {
+		r = -EINVAL;
+		goto out_unlock;
+	}
+
+out_unlock:
+	mutex_unlock(&ffbm->lock);
+
+	if (r)
+		return r;
+
+	if (!adev->psp.iovm_enabled)
+		return 0;
+
+	r = sriov_iovm_drv_ffbm_config(adev, ffbm->default_fragment);
+	if (r == -EOPNOTSUPP)
+		return 0;
+	if (r)
+		return r;
+
+	reserved_pool_size = (u64)ffbm->max_reserved_block *
+			     sriov_ffbm_page_size(ffbm);
+	r = sriov_iovm_drv_ffbm_init(adev, adev->gmc.real_vram_size,
+				     reserved_pool_size, &available_fb_size);
+	if (r == -EOPNOTSUPP)
+		return 0;
+	if (r)
+		return r;
+
+	mutex_lock(&ffbm->lock);
+	ffbm->reserved_pool_size = reserved_pool_size;
+	ffbm->resources_ready = true;
+	ffbm->hw_init = true;
+	mutex_unlock(&ffbm->lock);
+
+	return r;
+}
+
+static int sriov_ffbm_hw_fini(struct amdgpu_device *adev)
+{
+	struct sriov_ffbm *ffbm = &adev->sriov->ffbm;
+
+	if (!ffbm->sw_init)
+		return 0;
+
+	mutex_lock(&ffbm->lock);
+	ffbm->resources_ready = false;
+	ffbm->hw_init = false;
+	ffbm->reserved_pool_size = 0;
+	mutex_unlock(&ffbm->lock);
+
+	return 0;
+}
+
+bool sriov_ffbm_ready(struct amdgpu_device *adev)
+{
+	struct sriov_ffbm *ffbm;
+	bool ready;
+
+	if (!adev->sriov)
+		return false;
+
+	ffbm = &adev->sriov->ffbm;
+	mutex_lock(&ffbm->lock);
+	ready = ffbm->sw_init && ffbm->hw_init && ffbm->resources_ready;
+	mutex_unlock(&ffbm->lock);
+
+	return ready;
+}
+
+int sriov_ffbm_map_pf_reserved(struct amdgpu_device *adev, u64 size)
+{
+	struct sriov_ffbm *ffbm;
+	u64 gpa_base = 0;
+	u64 spa_base = 0;
+	int r;
+
+	if (!sriov_ffbm_ready(adev))
+		return -EINVAL;
+
+	ffbm = &adev->sriov->ffbm;
+	if (!sriov_ffbm_map_valid(ffbm, size))
+		return -EINVAL;
+
+	r = sriov_iovm_drv_ffbm_map_vf(adev, SRIOV_FFBM_PF_IDX,
+				       size, SRIOV_FFBM_PERM_RW,
+				       ffbm->default_fragment, &gpa_base,
+				       &spa_base);
+	if (r)
+		return r;
+
+	return gpa_base ? -EIO : 0;
+}
+
+int sriov_ffbm_map_vf(struct amdgpu_device *adev, unsigned int vf_idx,
+		      u64 size, u64 *gpa_base_out, u64 *spa_base_out)
+{
+	struct sriov_ffbm *ffbm;
+	u64 gpa_base = 0;
+	u64 spa_base = 0;
+	int r;
+
+	if (!sriov_ffbm_ready(adev))
+		return -EINVAL;
+
+	ffbm = &adev->sriov->ffbm;
+	if (!ffbm->vf_mapped || vf_idx >= ffbm->num_vfs)
+		return -EINVAL;
+	if (!sriov_ffbm_map_valid(ffbm, size))
+		return -EINVAL;
+
+	r = sriov_iovm_drv_ffbm_map_vf(adev, vf_idx, size,
+				       SRIOV_FFBM_PERM_RW,
+				       ffbm->default_fragment, &gpa_base,
+				       &spa_base);
+	if (r) {
+		mutex_lock(&ffbm->lock);
+		ffbm->map_fail_count++;
+		mutex_unlock(&ffbm->lock);
+		return r;
+	}
+
+	if (gpa_base_out)
+		*gpa_base_out = gpa_base;
+	if (spa_base_out)
+		*spa_base_out = spa_base;
+
+	mutex_lock(&ffbm->lock);
+	set_bit(vf_idx, ffbm->vf_mapped);
+	ffbm->map_count++;
+	mutex_unlock(&ffbm->lock);
+
+	return 0;
+}
+
+int sriov_ffbm_unmap_vf(struct amdgpu_device *adev, unsigned int vf_idx)
+{
+	struct sriov_ffbm *ffbm;
+	u64 unmapped = 0;
+	int r;
+
+	if (!sriov_ffbm_ready(adev))
+		return -EINVAL;
+
+	ffbm = &adev->sriov->ffbm;
+	if (!ffbm->vf_mapped || vf_idx >= ffbm->num_vfs)
+		return -EINVAL;
+
+	r = sriov_iovm_drv_ffbm_unmap_vf(adev, vf_idx, 0, 0, &unmapped);
+	if (r)
+		return r;
+
+	mutex_lock(&ffbm->lock);
+	clear_bit(vf_idx, ffbm->vf_mapped);
+	if (ffbm->map_count)
+		ffbm->map_count--;
+	mutex_unlock(&ffbm->lock);
+
+	return 0;
+}
+
+u64 sriov_ffbm_gpa_to_spa(struct amdgpu_device *adev, unsigned int vf_idx,
+			  u64 gpa)
+{
+	u32 permission = 0;
+	u32 fragment = 0;
+	u32 valid = 0;
+	u64 spa = U64_MAX;
+
+	if (!sriov_ffbm_ready(adev))
+		return U64_MAX;
+
+	if (sriov_iovm_drv_ffbm_gpa_to_spa(adev, vf_idx, gpa, &spa,
+					   &permission, &fragment, &valid))
+		return U64_MAX;
+
+	return valid ? spa : U64_MAX;
+}
+
+int sriov_ffbm_get_vf_fb_mapping_list(struct amdgpu_device *adev,
+				      unsigned int vf_idx,
+				      struct sriov_vf_ffbm_map_list *list)
+{
+	struct sriov_ffbm *ffbm;
+
+	if (!list || !sriov_ffbm_ready(adev))
+		return -EINVAL;
+
+	ffbm = &adev->sriov->ffbm;
+	if (!ffbm->vf_mapped || vf_idx >= ffbm->num_vfs)
+		return -EINVAL;
+	if (!test_bit(vf_idx, ffbm->vf_mapped))
+		return -EINVAL;
+
+	return sriov_iovm_drv_ffbm_query_vf_mappings(adev, vf_idx, list);
+}
+
+const struct sriov_init_func sriov_ffbm_func = {
+	.name = "ffbm",
+	.sw_init = sriov_ffbm_sw_init,
+	.sw_fini = sriov_ffbm_sw_fini,
+	.hw_init = sriov_ffbm_hw_init,
+	.hw_fini = sriov_ffbm_hw_fini,
+};
diff --git a/drivers/gpu/drm/amd/sriov/sriov_ffbm.h b/drivers/gpu/drm/amd/sriov/sriov_ffbm.h
new file mode 100644
index 000000000000..d8164263385e
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_ffbm.h
@@ -0,0 +1,71 @@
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
+#ifndef __SRIOV_FFBM_H__
+#define __SRIOV_FFBM_H__
+
+#include <linux/bits.h>
+#include <linux/mutex.h>
+#include <linux/types.h>
+
+#include "sriov_iovm.h"
+
+struct amdgpu_device;
+struct sriov_init_func;
+
+enum sriov_ffbm_perm {
+	SRIOV_FFBM_PERM_READ = BIT(0),
+	SRIOV_FFBM_PERM_WRITE = BIT(1),
+	SRIOV_FFBM_PERM_RW = SRIOV_FFBM_PERM_READ |
+				    SRIOV_FFBM_PERM_WRITE,
+};
+
+struct sriov_ffbm {
+	/* Protects the FFBM state and counters below. */
+	struct mutex lock;
+	unsigned long *vf_mapped;
+	unsigned int num_vfs;
+	unsigned int map_count;
+	unsigned int map_fail_count;
+	u8 default_fragment;
+	u8 max_reserved_block;
+	u64 reserved_pool_size;
+	bool sw_init;
+	bool hw_init;
+	bool resources_ready;
+};
+
+extern const struct sriov_init_func sriov_ffbm_func;
+bool sriov_ffbm_ready(struct amdgpu_device *adev);
+int sriov_ffbm_map_pf_reserved(struct amdgpu_device *adev, u64 size);
+int sriov_ffbm_map_vf(struct amdgpu_device *adev, unsigned int vf_idx,
+		      u64 size, u64 *gpa_base, u64 *spa_base);
+int sriov_ffbm_unmap_vf(struct amdgpu_device *adev, unsigned int vf_idx);
+u64 sriov_ffbm_gpa_to_spa(struct amdgpu_device *adev, unsigned int vf_idx,
+			  u64 gpa);
+int sriov_ffbm_get_vf_fb_mapping_list(struct amdgpu_device *adev,
+				      unsigned int vf_idx,
+				      struct sriov_vf_ffbm_map_list *list);
+
+#endif
-- 
2.34.1

