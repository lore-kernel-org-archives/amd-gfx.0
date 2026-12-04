Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B25D8606A33F
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:55:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SMgGAfOr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F206112EAF;
	Fri,  4 Dec 2026 10:55:49 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012000.outbound.protection.outlook.com
 [40.107.200.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD0E2112EAF
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:55:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M7nFSnCy0wqHJbrFn5quX1LBqSlTpIZnjby+zBBHtyX6oW5gJDW5aWXwvAKn45Uko8cVeJwC/P8D9zNbXTkGaN2AV4mAlfEfu6iVki51eMTRlulFLKcJF3+DQN85q+v+P1N5qzZGQ61zfj5uYu5mhBKwK15v7h4mXrovuXYv2w1P0kfnkTW7LzMU4umFcLVQ1IX8q99TESp9hJkdDvO9DICq2uj7gK8VmO4PO/embHINLYV87OobR7GVmLmE5PByNRaid0yz6tOAyDkdCDQ1lHnE7FJX32OLXAIhbL8c31KKNPOmiyM3cIe3at+chfwR8mtlrx6/mrSfbdLke8OPew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NzHVWKCC7Zf8qgIWUbCKBrJQzZh9uqHHJy9ck05apwM=;
 b=GVx6tbAcAOyGh+AEuIvGsZGtSO6VXuLZLqvCHnhyitJTLx//ph9ON0pgkrQT0iRfvy6J2y5yFsFazOX+E3p550iAFB8FLu+yYkYrJIGDHln8ptfOJJeKRgVW+UkIaYJqXz1p0TvCY7fvtj1l+INkExncTxpdFKrzqyArXbK7L8Q9SgLCsNeYqIjeSjtFlSXr156GhrideCugsmdNBcOfxODBjKD0nMwwjTOPAOaNRpfuNBW2uqsajmFTEBncZSDGNJc2lpZof9kJmUUQYfWOeoI9mN97HnZgIep9UaL1yTqRGJzH7zE8fDO0pCIPXJH7Grlti1CmXWrNkIBgssYbdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NzHVWKCC7Zf8qgIWUbCKBrJQzZh9uqHHJy9ck05apwM=;
 b=SMgGAfOr1Ib7CtVqre95Yw3oF76Nf4mIrwxwMcv5p2Jzi6CWgpedaFhJctigdLxLD4HgK8r5LLE7rJYMkEirLA4mo2MEd+Hl623FvBlC0PZGxYeA0hPz6b/95XPbhfRy3yr6sYRsr2pQUHgTIXJt8oZorT0FdWJn9l1uyNyKRYA=
Received: from PH7P221CA0013.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:32a::9)
 by SJ0PR12MB6991.namprd12.prod.outlook.com (2603:10b6:a03:47c::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 10:55:37 +0000
Received: from PH4PEPF0000B60C.namprd21.prod.outlook.com
 (2603:10b6:510:32a:cafe::66) by PH7P221CA0013.outlook.office365.com
 (2603:10b6:510:32a::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:55:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH4PEPF0000B60C.mail.protection.outlook.com (10.167.243.87) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Fri, 4 Dec 2026 10:55:36 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:55:35 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:55:35 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:55:33 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 21/34] drm/amd/sriov: add VF manager
Date: Fri, 4 Dec 2026 18:55:27 +0800
Message-ID: <a7d31f32086b933a5ac3654d556db22b233d971b.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60C:EE_|SJ0PR12MB6991:EE_
X-MS-Office365-Filtering-Correlation-Id: f17c7e53-c353-4c68-a200-08df51f520ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|261009223027099003|3023799007|18002099003|22082099003|10067099003|56012099006|261026121527099003|261102123227099003|261021121427099003|261026140227099003|261028144727099003|261022115727099003|261022105027099003|261022113327099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: RNktHk0vJPreYL9qrKkKTkA8+ADgk+Qfcoasq1TCtlYqkayQCd6ieTIdAAlGDZiTnv7Z1n/p1ZeABIumfjBp7g0kUHSXw6Xai7PDD11fU4mEgL19/vk+YBSR2FvEfAMqf6UvdregWfxMv9zkkwUhynz55moipOai/GJV+vmDUp7WI/u9vnu4UXDxRFY128CtKt3hEpb5h6mR7BIsMTj/WhDijn21UJY/TzxBJ+BOnMRrHLaNsgCaQ8/UtU6rH2BxRw4WaV9KTSooaSvooO5HoLT2RoIW4Tzi7OOoYSSZ0rfsiwuaaXaYHnkqfMeHKvFO9eeBA3rxNbe+QnvXTwr1+IMLsSiLwTEscdu9xtJE4A0E72ocQdx/MCmCNffXO8wIGy4uvbZ4bLw9cXNgOMv+EtaIELz2QsWCfCrEQ4D9H8FWY+ltc9WsI02e0wDbOT+Orn1VtgNhpfw+jiqRer4tsGOmB9fzrVHWq1A8smXVjjkmJcctracpLp/1zczVn3E59HiT9tpUSkS4oH06punxzswEMLCanKzeorbZ3fzsiIHoqwzAWETt85nQdmfEEBFF9OfSL6OUeAf3+GbiUNjA9QSJ2eq36ONDT+pAfO5uKPw5LTvbVgSTexaQtS2Jw3FTKbjbW3znCj6Nnxi8a+iESXj6m8r0WC5xhayyQypV5y8OFv5SrFsI7NXfCSpNI8MfT3KWhAI4P09T8BPnVAtyFQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021121427099003)(261026140227099003)(261028144727099003)(261022115727099003)(261022105027099003)(261022113327099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: dspdc27LL2gNAuK216/I+/t3F6vtIW0aWRdaxuk1TB9VjWO6mkwYnVOtEqfwtUhyhnobNj4xLyKlRoURzPpToxLEitPHeQwoVvG3nS2k8emO/r4mZI7E0GR1MqXkCw1Tm9h4eaHo+b+gkNQxORY+0T8PlSwtjY1tIFxGn0UNiszXlFiJ96EGlenO3cmcTZYv8RzsVAVo1LLSOU1OtcQ4yBgXmA505N1iGBguJst48Z2P+INe1RIXhHBxR5eIp/6/k4QMbl1VcNvb+a5yXmuJJEQXS+URdBTCfku6KvpLWAZYEffMBYgdPwjiw8rDxnL1C0ktCNklyrQ0iljqiUkCxHwX1+6B0JHl/kyQoNbiKHFG2ECIwAd7kgj5xmdJNI2gWx94kelvauC3ky4k60+PIXr+6+JfaQHEeOzRwXX/uwCiMgYnLZvVqL6Qae4b+Fjo
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:55:36.7767 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f17c7e53-c353-4c68-a200-08df51f520ca
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH4PEPF0000B60C.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6991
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

Add VFMGR per-VF state, init/fini hooks and SR-IOV host service
ordering.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/Makefile      |   1 +
 drivers/gpu/drm/amd/sriov/sriov.c       |   1 +
 drivers/gpu/drm/amd/sriov/sriov.h       |   3 +
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.c | 114 ++++++++++++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.h |  96 ++++++++++++++++++++
 5 files changed, 215 insertions(+)
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_vfmgr.h

diff --git a/drivers/gpu/drm/amd/sriov/Makefile b/drivers/gpu/drm/amd/sriov/Makefile
index 4bfb541af56f..8ab8505ef554 100644
--- a/drivers/gpu/drm/amd/sriov/Makefile
+++ b/drivers/gpu/drm/amd/sriov/Makefile
@@ -33,3 +33,4 @@ AMD_SRIOV_FILES += ../sriov/sriov_gmc_v13_0.o
 AMD_SRIOV_FILES += ../sriov/sriov_mailbox.o
 AMD_SRIOV_FILES += ../sriov/sriov_nbif_v7_10.o
 AMD_SRIOV_FILES += ../sriov/sriov_ffbm.o
+AMD_SRIOV_FILES += ../sriov/sriov_vfmgr.o
diff --git a/drivers/gpu/drm/amd/sriov/sriov.c b/drivers/gpu/drm/amd/sriov/sriov.c
index 17833e8d1fd9..2abc6329a98e 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov.c
@@ -89,6 +89,7 @@ static int sriov_set_init_funcs(struct amdgpu_device *adev)
 	sriov_init_func_add(adev, &sriov_gpuiov_func);
 	sriov_init_func_add(adev, &sriov_mailbox_func);
 	sriov_init_func_add(adev, &sriov_ffbm_func);
+	sriov_init_func_add(adev, &sriov_vfmgr_func);
 	return 0;
 }
 
diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index 38cbf2a7fbe2..033a29e338b1 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -31,6 +31,7 @@
 #include "sriov_gpuiov.h"
 #include "sriov_mailbox.h"
 #include "sriov_ffbm.h"
+#include "sriov_vfmgr.h"
 
 struct amdgpu_device;
 
@@ -105,6 +106,8 @@ struct amdgpu_sriov {
 	struct sriov_gpuiov gpuiov;
 	struct sriov_mailbox mailbox;
 	struct sriov_ffbm ffbm;
+	struct sriov_vfmgr vfmgr;
+	struct sriov_vf_state vfs[SRIOV_MAX_VF_SLOT];
 	const struct sriov_init_func
 		*init_funcs[SRIOV_MAX_INIT_FUNCS];
 	unsigned int num_init_funcs;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
new file mode 100644
index 000000000000..d59fe45799c0
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
@@ -0,0 +1,114 @@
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
+#include <linux/slab.h>
+
+#include "amdgpu.h"
+#include "sriov.h"
+
+static int sriov_vfmgr_sw_init(struct amdgpu_device *adev)
+{
+	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
+	unsigned int i;
+
+	if (!adev->num_vfs)
+		return -EINVAL;
+
+	vfmgr->resources = kcalloc(adev->num_vfs, sizeof(*vfmgr->resources),
+				   GFP_KERNEL);
+	if (!vfmgr->resources)
+		return -ENOMEM;
+
+	vfmgr->num_vfs = adev->num_vfs;
+	for (i = 0; i < vfmgr->num_vfs; i++)
+		adev->sriov->vfs[i].vf_idx = i;
+	vfmgr->rollback_count = 0;
+	vfmgr->resources_ready = false;
+	vfmgr->total_fb_size = 0;
+	vfmgr->usable_fb_size = 0;
+	vfmgr->pf_fb_size = 0;
+	vfmgr->vf_fb_size = 0;
+	vfmgr->vf_reserved_offset = 0;
+	vfmgr->vf_reserved_size = 0;
+	vfmgr->extra_reserve_size = 0;
+	vfmgr->fb_alignment = SRIOV_VF_FB_ALIGNMENT;
+	vfmgr->hw_init = false;
+	vfmgr->sw_init = true;
+
+	return 0;
+}
+
+static int sriov_vfmgr_sw_fini(struct amdgpu_device *adev)
+{
+	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
+
+	kfree(vfmgr->resources);
+	vfmgr->resources = NULL;
+	vfmgr->num_vfs = 0;
+	vfmgr->resources_ready = false;
+	vfmgr->rollback_count = 0;
+	vfmgr->total_fb_size = 0;
+	vfmgr->usable_fb_size = 0;
+	vfmgr->pf_fb_size = 0;
+	vfmgr->vf_fb_size = 0;
+	vfmgr->vf_reserved_offset = 0;
+	vfmgr->vf_reserved_size = 0;
+	vfmgr->extra_reserve_size = 0;
+	vfmgr->fb_alignment = SRIOV_VF_FB_ALIGNMENT;
+	vfmgr->hw_init = false;
+	vfmgr->sw_init = false;
+
+	return 0;
+}
+
+static int sriov_vfmgr_hw_init(struct amdgpu_device *adev)
+{
+	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
+
+	if (!vfmgr->sw_init || !vfmgr->resources)
+		return -EINVAL;
+
+	vfmgr->resources_ready = false;
+	vfmgr->hw_init = true;
+
+	return 0;
+}
+
+static int sriov_vfmgr_hw_fini(struct amdgpu_device *adev)
+{
+	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
+
+	vfmgr->resources_ready = false;
+	vfmgr->hw_init = false;
+
+	return 0;
+}
+
+const struct sriov_init_func sriov_vfmgr_func = {
+	.name = "vfmgr",
+	.sw_init = sriov_vfmgr_sw_init,
+	.sw_fini = sriov_vfmgr_sw_fini,
+	.hw_init = sriov_vfmgr_hw_init,
+	.hw_fini = sriov_vfmgr_hw_fini,
+};
diff --git a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.h b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.h
new file mode 100644
index 000000000000..ff9c3153bf3e
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.h
@@ -0,0 +1,96 @@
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
+#ifndef __SRIOV_VFMGR_H__
+#define __SRIOV_VFMGR_H__
+
+#include <linux/types.h>
+
+#include "amdgv_sriovmsg.h"
+
+struct sriov_init_func;
+struct amdgpu_device;
+struct pci_dev;
+
+struct sriov_vf_state {
+	unsigned int vf_idx;
+	u64 fb_offset;
+	u64 fb_size;
+	u64 ffbm_gpa_base;
+	u64 ffbm_spa_base;
+	u64 init_data_offset;
+	u64 init_data_size;
+	u64 vbios_offset;
+	u64 vbios_size;
+	u64 ip_discovery_offset;
+	u64 ip_discovery_size;
+	u64 dataexchange_offset;
+	u64 dataexchange_size;
+	u64 pf2vf_offset;
+	u64 vf2pf_offset;
+	u64 vf_table_offsets[AMD_SRIOV_MSG_MAX_TABLE_ID];
+	u32 vf_table_sizes_kb[AMD_SRIOV_MSG_MAX_TABLE_ID];
+	u32 host_crit_region_caps;
+	u32 guest_crit_region_caps;
+	u32 vf_crit_region;
+	u32 guest_gpu_init_flags;
+	u64 doorbell_offset;
+	u64 doorbell_size;
+	u32 access_mask;
+	bool valid;
+	bool vf2pf_valid;
+};
+
+struct sriov_vf_resource {
+	struct pci_dev *pdev;
+	void __iomem *vf_mmio;
+	void __iomem *vf_fb;
+	u64 vf_mmio_size;
+	u64 vf_fb_size;
+	u64 mapped_fb_size;
+	bool res_mapped;
+	struct amd_sriov_msg_pf2vf_info pf2vf_msg;
+	struct amd_sriov_msg_vf2pf_info vf2pf_msg;
+};
+
+struct sriov_vfmgr {
+	unsigned int num_vfs;
+	bool sw_init;
+	bool hw_init;
+	bool resources_ready;
+	unsigned int rollback_count;
+	u64 total_fb_size;
+	u64 usable_fb_size;
+	u64 pf_fb_size;
+	u64 vf_fb_size;
+	u64 vf_reserved_offset;
+	u64 vf_reserved_size;
+	u64 extra_reserve_size;
+	u64 fb_alignment;
+	struct sriov_vf_resource *resources;
+};
+
+extern const struct sriov_init_func sriov_vfmgr_func;
+
+#endif
-- 
2.34.1

