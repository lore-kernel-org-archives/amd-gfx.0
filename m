Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65FA9606A320
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=oelXmWIW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E6FB810F022;
	Mon, 30 Nov 2026 13:32:09 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011004.outbound.protection.outlook.com
 [40.93.194.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BACDF10F00D
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LCXsuzTt+KtOeiFnPsHUM7RzOKbL02A3q3FK4iZwFGuQ9kY3ax2Mop5qXTaqBe9lE4xqEBiupYbmMQq2e/qNoTH9alb9ddATt/W1e9pqOgJrQ4TawI8wT/WOAURpygHiifh3BVQFOVoapfK/Zk+aY5BWON2cMRosZ4JY/qpozQSRSqqlUlaef8gFOkDZTp944fXGIBz5PustleeJPZ5ox/SoPhBPrD1teC9yCxXTG97dXEBOBtXT+XmjhQ7mZoONcnRlrxWtcC+9Bm90As26pwi8x2dV/Q4V9yt+drNzw2oji+wc/SHlesN6EAowCsAVtwX5u29akAjCpqDOD9a5/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=asIi4YbjOMDqmwclEWnutFgcVZd71PlYzFza4mHO8c4=;
 b=wh+BzMiOu9GUO+UOPqRGej9wyBXkxOnVlVVTCZA1nuyoOzKeCz1MyBK9d8Gb2FJKRVOV1lDqTWdej7wSFAqCtzhX9wTdgXSrO5KPjiZRi+Rpl15hQJRJEGa9sF4ATRJh2AeZwp4NfYDEK9v0ZXPJsAcgqbeiiWX1VenO67Pz1yC2YcYwbIKeGpjYmzuhlqxwBtchLOAWDhQXOugs+u9niK3Jiem/ozLD94QBqtMQftqSQdnm+EOK2gqW0EOSOpTjXX7TAG4s5jjuWY+UhIuvt9NEm67pK/4TPNz0uU6GGJ5WwSDUuZsXJp2Uq/xBBv9BBgcbyXqBowTgeWR068Sg/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=asIi4YbjOMDqmwclEWnutFgcVZd71PlYzFza4mHO8c4=;
 b=oelXmWIWeljx9p19/yUTS1tDyeoBwh/Rag1o5gAHolmO6ddg5A2iscb+xwAXxwSz/j2LCuJDV4JCCm1SHJrUspjSEkj0rgdxtLztkkNTqtybmzAShJgnxxsVze9VbOn1+3AFGfPpLNOddP/K8h/6HZDmNoMo57eBHjgHCPptzTs=
Received: from MW4PR04CA0053.namprd04.prod.outlook.com (2603:10b6:303:6a::28)
 by PH0PR12MB8799.namprd12.prod.outlook.com (2603:10b6:510:28e::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:31:38 +0000
Received: from SJ5PEPF00000204.namprd05.prod.outlook.com
 (2603:10b6:303:6a:cafe::96) by MW4PR04CA0053.outlook.office365.com
 (2603:10b6:303:6a::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:31:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF00000204.mail.protection.outlook.com (10.167.244.37) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:37 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:36 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 09/28] drm/amdgpu: add per-partition profiler manager
Date: Mon, 30 Nov 2026 08:30:58 -0500
Message-ID: <20261130133117.3281156-10-James.Zhu@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000204:EE_|PH0PR12MB8799:EE_
X-MS-Office365-Filtering-Correlation-Id: 35acf51e-e23c-4648-52a2-08df4ee6428d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|18002099003|22082099003|10067099003|11063799006|56012099006|261102123227099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: Gv2tNNfxzEoMhahWok/tuqrMBrvNEHbsTrwFo94SeLcsnJjmZO0IvC3fCtEs6EomL/9CBuxUEu99E7d/j9Ge+Eh5yVhrZ3cZ6hwUuU/MtZlTJQc5C13t/hhB+YFAweD3ua6j8aevUZsThnR8FLm60R1QWjPdPrqYCtxHfcwb0zLbVWtpUIqE2Gv562RsvM6i3wQHfO8m3iveYgRBnxQLbadpo+YPXYZ7OWO6MXFBaqMQqHfWmkyJkHow8ROHQtWU8I9YgrA8CC0gn6VBO+WGxzUZIfT9tqlYPC0AoPKviE2IHsFEiJpCCm8TF66JmKYWJDIH1HzECT0vqICRnAf1+rlZ2jp6jlwdmv8b3fOl4lAI7FETeKYuJBzsYR1N4fyYaX1Ne7EnJMjfktnfGLB60xksdsjreCq/fqEa5OCAgll3D16hZjYYNRwaVFEn3DTUif+xydnVYMjcyuuUJbKescRjwfew/sYHJ7w3NXKDq0ZVsX6Xb0ZW1Tv0Rtxx6joteh5wnm7nf0rDBpevXKBUmKtIOX0Czyr32WSEjHyNnFqgDxcY+F/3xrbSfPUyzbMsLZKqUGmBY7BhnYSDNzbH1xfxhWaFk0lTX/qinrXIX/7+pnyVqwektMAhD+ZO7GqRkAJ3sWmH1Zcm31Dfyb3SqBDUtFyCvgZYeXTdNTXVso49xDmgAVIcpCsTIxp6pWDKpooo/kueQINnEqqxD0YgNQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4uI8UuMd5JyjijaxRslQDawuaZWRBXF60QnfNTgu3XJsQnS1hsTTsCuXzWQ6sdDhkJ67hcT6OxKSGv2PPbDAsfZXLeE3YruQskShh+nrg2RQrKTUlEJAP5sMktDqf8eCw1Mhip8ONxjBMDyc6Svu2A7Lg1eTYR6kOhX8K2lVv2Qc+qhrRjFTkBELvPpM2zArEr9Yxda1s9p5A8qMS2LT1k1BtQBXpujNW2oaVX7GRlLgMHlOUgSRL5+CuJaZZNF2RbaLO0kC4U9iXrd+64Q5gYcGkTwNe37eRdBLy0c0292/nPkUuUqadlk1MISrm1KNZxVUSPWmcJF9mInGImaqZwsTVsV7bBFQf63or9saanGSpHqJBr3mHFxkbGXMEBpIFryZMmawtmpGumEjH4+lIHZr7Nw4mI5EpkgDCLcWn58DJUZRQJfebAmqDbvt5C2o
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:37.5247 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 35acf51e-e23c-4648-52a2-08df4ee6428d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000204.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8799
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

Add the base for per-partition (render node) profiler features such as
PC sampling.

struct amdgpu_profiler_mgr in amdgpu_device holds one
struct amdgpu_profiler_xcp_mgr per XCP and lives as long as the device.
At open, a file that is opened on a render node is bound to the XCP of
that node; on a device without partitions that is XCP 0, the whole
device. Files opened on the primary node are never bound. The binding
is latched in fpriv->prof_xcp_mgr, because fpriv->xcp_id can be
assigned later, also for a primary-node file.

VERSION, RESERVE and PMC stay device-wide and work on any file;
partition-scoped ops added later need a bound file.

amdgpu_profiler.h now includes what it uses.

Signed-off-by: James Zhu <James.Zhu@amd.com>
Assisted-by: Claude:claude-fable-5-2 checkpatch
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h          |  8 +++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c   |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c      |  3 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c | 33 ++++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h | 13 ++++++++
 5 files changed, 58 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index 81d96db916c5..dddf747c1d67 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -112,6 +112,7 @@
 #include "amdgpu_seq64.h"
 #include "amdgpu_reg_state.h"
 #include "amdgpu_userq.h"
+#include "amdgpu_profiler.h"
 #include "amdgpu_eviction_fence.h"
 #include "amdgpu_wb.h"
 #include "amdgpu_ip.h"
@@ -439,6 +440,12 @@ struct amdgpu_fpriv {
 
 	/** Signaled when a KFD interrupt drain fence for this PASID is seen */
 	struct completion	irq_drain_done;
+
+	/** Profiler XCP manager of the partition this file was opened on,
+	 *  latched by amdgpu_profiler_mgr_init(). NULL for a file that was
+	 *  not opened on a render node.
+	 */
+	struct amdgpu_profiler_xcp_mgr	*prof_xcp_mgr;
 };
 
 struct drm_device;
@@ -857,6 +864,7 @@ struct amdgpu_device {
 	struct xarray userq_doorbell_xa;
 
 	struct amdgpu_pmc_profiler	pmc_profiler;
+	struct amdgpu_profiler_mgr      prof_mgr;
 
 	/* df */
 	struct amdgpu_df                df;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 6a4089b43dfe..a1f214cef102 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -3880,6 +3880,7 @@ int amdgpu_device_init(struct amdgpu_device *adev,
 	mutex_init(&adev->benchmark_mutex);
 	mutex_init(&adev->gfx.reset_sem_mutex);
 	mutex_init(&adev->pmc_profiler.lock);
+	amdgpu_profiler_device_init(adev);
 
 	/* Associate locks with lockdep classes for ordering validation */
 	amdgpu_lockdep_set_class(adev);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
index 42fe741ef9ca..a531d185f288 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
@@ -1783,6 +1783,9 @@ int amdgpu_driver_open_kms(struct drm_device *dev, struct drm_file *file_priv)
 	amdgpu_ctx_mgr_init(&fpriv->ctx_mgr, adev);
 
 	file_priv->driver_priv = fpriv;
+
+	amdgpu_profiler_mgr_init(file_priv);
+
 	goto out_suspend;
 
 error_vm:
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
index c6ce78bbce7e..f746bae1dbf7 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
@@ -203,3 +203,36 @@ int amdgpu_profiler_ioctl(struct drm_device *dev, void *data, struct drm_file *f
 	drm_dev_exit(idx);
 	return ret;
 }
+
+/* Called once from amdgpu_device_init(), before any file can be opened */
+void amdgpu_profiler_device_init(struct amdgpu_device *adev)
+{
+	struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr;
+	u32 xcp_id;
+
+	for (xcp_id = 0; xcp_id < MAX_XCP; xcp_id++) {
+		prof_xcp_mgr = &adev->prof_mgr.prof_xcp_mgr[xcp_id];
+		prof_xcp_mgr->xcp_id = xcp_id;
+	}
+}
+
+/*
+ * Bind @filp to the profiler manager of the partition it was opened on. Only
+ * a file opened on a render node is bound. The binding is latched here: a
+ * file on the primary node gets an xcp_id later, which must not make it
+ * bound.
+ */
+void amdgpu_profiler_mgr_init(struct drm_file *filp)
+{
+	struct amdgpu_fpriv *fpriv = filp->driver_priv;
+	struct amdgpu_device *adev = drm_to_adev(filp->minor->dev);
+
+	if (!drm_is_render_client(filp))
+		return;
+
+	/* A render node always maps to a partition; this guards the index */
+	if (fpriv->xcp_id >= MAX_XCP)
+		return;
+
+	fpriv->prof_xcp_mgr = &adev->prof_mgr.prof_xcp_mgr[fpriv->xcp_id];
+}
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
index 532aa7881191..39de18100431 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
@@ -25,14 +25,27 @@
 #ifndef __AMDGPU_PROFILER_H__
 #define __AMDGPU_PROFILER_H__
 
+#include <linux/types.h>
 #include <drm/drm_device.h>
 #include <drm/drm_file.h>
 
+#include "amdgpu_xcp.h"
+
 struct amdgpu_device;
 
+struct amdgpu_profiler_xcp_mgr {
+	u32                            xcp_id;
+};
+
+struct amdgpu_profiler_mgr {
+	struct amdgpu_profiler_xcp_mgr prof_xcp_mgr[MAX_XCP];
+};
+
 int amdgpu_profiler_set_perfcount(struct amdgpu_device *adev, struct drm_file *filp,
 				  bool enable);
 int amdgpu_profiler_release_device(struct amdgpu_device *adev, struct drm_file *filp);
 int amdgpu_profiler_ioctl(struct drm_device *dev, void *data, struct drm_file *filp);
+void amdgpu_profiler_device_init(struct amdgpu_device *adev);
+void amdgpu_profiler_mgr_init(struct drm_file *filp);
 
 #endif /* __AMDGPU_PROFILER_H__ */
-- 
2.56.1

