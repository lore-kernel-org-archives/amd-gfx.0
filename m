Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137C3606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XfxV9V1d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A4A3C10F1A9;
	Mon,  7 Dec 2026 10:25:49 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010017.outbound.protection.outlook.com
 [40.93.198.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C69D310F1A9
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:25:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NlqqUAmRj4WtebGvL+Y41Lnz16GXLutzeiMQksS7rHNTzBrYToSVJYshOeVZ25uaciJsKvCTxxtJQkRh5osb8Qh8F+ikxP8fK0fm/UpREJsax+tLONmqlfFoLWw4Ledn/RLGWv4aH0kazR4Uxm1mKcqM6DYOokKCNk+7cZWhiaMIm8jRQ60RPypJp7E4PyNmcYN5bJ2WqwqrLuXZfDtRJln3ynZFyyVfkm3lKHf9GH8HQta2anrtKIELlg8widZToh/WVUFQ+jmLFN2YMY0sjzkkPDtmcjg5Pn6PUXklQitauX8qEy7UclyiImpqasFNTEhI98tTq/1KPd/druoqMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M3kfFa0TSdh/vAVo30aIsoH5hvpSsBUkgVpLcBRhpsU=;
 b=plSUr4R9Bb0q9sO6yUgIgDWSD13CzBCelloSsFFRTh5ABSJwhsKBuciC8C3P/yDS+LGjPcMh5XEz/6WDQkXcd48oT2oUnPhQokHAeWwB6MiHgAkKe6Jh4r+zZDNhckOZOz0C14/vvg86UKQc342c3/UZgozi6ta5Avwpgva0+CFFMv6fFgyS0Zp4TefWOBheQ2TAL2JrNtTwo7B/b1Z+LJAO2nEX1RbdSxDy8PdCiOJV1ehUHEqPrwnDCvO3Rq2LMo8K8zD1OityvIlJx1YJcNvJDhg5p1lL+APZVeONhOPi1xpxMkJaMaBB42QJtEVL/6QWz9eKZ473AZvNOGo8cA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M3kfFa0TSdh/vAVo30aIsoH5hvpSsBUkgVpLcBRhpsU=;
 b=XfxV9V1dCM4GfI0UQ42w7ZqbyyHfKvO75QeyGzFWkRvZc7bUi1ZQC71Zd7DZO3lLG+nrhCigEHId9rtGoLzszIRHOghk32egbq8NEpzhRIR11zhwvJj1vfVHB1kiM43ztzEPFWkCqepfZBi19BMa9eSQzmWbL/5SeG+jobrZ4Yw=
Received: from SJ0PR03CA0265.namprd03.prod.outlook.com (2603:10b6:a03:3a0::30)
 by SA1PR12MB9469.namprd12.prod.outlook.com (2603:10b6:806:45a::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:25:38 +0000
Received: from CO1PEPF0001885D.namprd02.prod.outlook.com
 (2603:10b6:a03:3a0:cafe::e) by SJ0PR03CA0265.outlook.office365.com
 (2603:10b6:a03:3a0::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:25:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CO1PEPF0001885D.mail.protection.outlook.com (10.167.249.246) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:25:38 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:25:37 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:25:36 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 60/69] drm/amd/sriov: add VF FLR reset framework
Date: Mon, 7 Dec 2026 18:25:36 +0800
Message-ID: <f767abc04acdc483d4e3fa0de03d66b8bc86a908.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF0001885D:EE_|SA1PR12MB9469:EE_
X-MS-Office365-Filtering-Correlation-Id: 88facec7-16cc-4c26-f92f-08df544c7011
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261022105027099003|56012099006|261102123227099003|261021123027099003|261022075727099003|261028144727099003|261021121427099003|261026140227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: ST5sork3JHvQXzPBpPLoWPhfmkGlrxKK4dfnPYE4vURmCILDiDx4UeWRD58wFoviSgrbErQO5nW9tF3L5/AusVVkiYODAc00Klr836bNDSRKMzCC0UFs+016ZpKmZtG/NOURjrHAmkj91HDC8TIQUdpN/0AQVD5Ffg3K/xz7zdDgAFqwi5cQUJDiMeJoovoRWkVqW5VyDNw/DT7pN5GafpmsHsbIZbe+bwIWfshpa2Uu0RZ85zGm6J3qpqFrPm3zVfpgj1GwdfPopb+/uqRMbFr5o9t+eZF+FDbM7x7iXETgyXZR+7zeTAYJ3v99eWacDYNxwkveIX3ArSQp4Bif+LzczM99WtV1ER02ED4WrVXAkyDnFxdYLGJiHjwHNiKGWcmmbZs0AWkN0SiLbDpKDcJsCaxbLf119bA2IneTnjBt7iwA0KE9rsUNSx0uV/q6FA0l42Mc1gU+4pA6dfY4wkoMe0yRCGRjORLsKm7xC36oDh03YSztLMZbp9/N27Br7dq74ceV0bvOVPtJqvI+aRSOtP0Ks1qa1zLWVIrSwpiOqvvrOC+aJIA2z8MP7vMfuBKE3oIP0Sw0Jt6VYxOjXZYc2ViOz32UdxXD2YvOPXtS16WT1ZkJrbNpSEZJjaVmSn1Edj252r2qMwGaIgO3mHtzn8/J5wJ5a1tGAk0Mf4kbPLpoJhLdEVFxQoc7zvpjvmStTaFQYClVLATgO8a8uA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261022105027099003)(56012099006)(261102123227099003)(261021123027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261026140227099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ZekknMZKhEj7gIysqVAUH6CqVxbGFdgJDpUgHtnZO4Jy+5JIPYmt33uNsgw0tXqzIzGQ0HGTQQ7UogUtLOYJCyZSrK0ToF0zWIMVHYEU8WXg8yxGkRWYF+nvJnp69j4U6fi68HX/+9hDG41LVvXbghvq/zK4ToX8z6tHHNnujW9gu/75ptNAnlYMTwiSe4POaEDnBgptnDBrRISg/yQql1jYkRFKs/Q5/W+RE6lGT/8lr7XAIayfh0jxf9En0CkHjVAzE00wZEIuoL40Hqiq/eQcfGhhrUblUANSJcY94iJND9Z1iKl1CH7wkyOQEf10rLq88jWnl6yKAmkxGBdXpMGYHKnGJzXC39N6UZPIw0A5Xo8rdBtpM45XfSVHXA9GWYOP7qUVYvoKWGREB/udNkF0eaBGSNqOyDbS0WU4NrsVJecRReWTOiMoqx5+ckeA
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:25:38.3625 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 88facec7-16cc-4c26-f92f-08df544c7011
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CO1PEPF0001885D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB9469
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

Reset one VF under reset.lock with the NBIF strap, wait for RLC
autoload, and fall back to whole-GPU reset when the trigger is
unsupported or fails. Save CP_INT_CNTL and CP_INT_CNTL_RING0 before
the reset and write them back after the FLR post path.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov_reset.c | 140 +++++++++++++++++++++++-
 drivers/gpu/drm/amd/sriov/sriov_reset.h |  16 +++
 2 files changed, 151 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_reset.c b/drivers/gpu/drm/amd/sriov/sriov_reset.c
index a9a52ffca4e7..d4111e16cbf7 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_reset.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_reset.c
@@ -21,11 +21,135 @@
  *
  */
 
+#include <linux/pci.h>
+
 #include "amdgpu.h"
 #include "amdgpu_reset.h"
 #include "sriov.h"
 #include "sriov_reset.h"
 
+static int sriov_reset_gfx_vf_flr_pre(struct amdgpu_device *adev,
+				      struct sriov_vf_flr_context *ctx)
+{
+	const struct sriov_gfx_funcs *gfx;
+
+	gfx = adev->sriov->gfx_funcs;
+	if (!gfx || !gfx->save_cp_int_cntl)
+		return 0;
+
+	gfx->save_cp_int_cntl(adev, &ctx->cp_int_cntl, &ctx->cp_int_cntl_ring0);
+	ctx->cp_int_cntl_saved = true;
+
+	return 0;
+}
+
+static void sriov_reset_gfx_restore_cp_int_cntl(struct amdgpu_device *adev,
+						struct sriov_vf_flr_context *ctx)
+{
+	const struct sriov_gfx_funcs *gfx;
+
+	if (!ctx->cp_int_cntl_saved)
+		return;
+
+	gfx = adev->sriov->gfx_funcs;
+	if (!gfx || !gfx->restore_cp_int_cntl)
+		return;
+
+	gfx->restore_cp_int_cntl(adev, ctx->cp_int_cntl, ctx->cp_int_cntl_ring0);
+	ctx->cp_int_cntl_saved = false;
+}
+
+static int sriov_reset_gfx_vf_flr_post(struct amdgpu_device *adev,
+				       struct sriov_vf_flr_context *ctx)
+{
+	const struct amdgpu_rlc_funcs *rlc;
+	int r;
+
+	if (!ctx->flr_succeeded)
+		return 0;
+
+	rlc = adev->gfx.rlc.funcs;
+	if (!rlc || !rlc->wait_for_autoload)
+		r = -ENODEV;
+	else
+		r = rlc->wait_for_autoload(adev);
+	if (r)
+		ctx->flr_succeeded = false;
+
+	return r;
+}
+
+static int sriov_reset_trigger_vf_flr(struct amdgpu_device *adev,
+				      unsigned int vf_idx)
+{
+	struct pci_dev *pdev = adev->sriov->vfmgr.resources[vf_idx].pdev;
+
+	if (adev->sriov->nbio_funcs &&
+	    adev->sriov->nbio_funcs->enable_vf_flr)
+		adev->sriov->nbio_funcs->enable_vf_flr(adev);
+
+	if (pdev)
+		pci_wait_for_pending_transaction(pdev);
+
+	if (adev->sriov->nbio_funcs &&
+	    adev->sriov->nbio_funcs->disable_vf_flr)
+		adev->sriov->nbio_funcs->disable_vf_flr(adev);
+
+	if (pdev)
+		pci_set_master(pdev);
+
+	return -EOPNOTSUPP;
+}
+
+static int sriov_reset_vf_flr(struct amdgpu_device *adev, unsigned int vf_idx,
+			      enum sriov_gpuiov_sched_block sched_block)
+{
+	struct sriov_reset *reset;
+	struct sriov_vf_flr_context ctx = { 0 };
+	int cleanup_r;
+	int r = 0;
+
+	if (!adev || !amdgpu_sriov_pf(adev) || !adev->sriov)
+		return -EINVAL;
+	if (vf_idx == SRIOV_GPUIOV_PF_FUNC_ID)
+		return -EINVAL;
+	if (vf_idx >= adev->num_vfs || vf_idx >= adev->sriov->vfmgr.num_vfs)
+		return -EINVAL;
+
+	reset = &adev->sriov->reset;
+	mutex_lock(&reset->lock);
+
+	if (amdgpu_in_reset(adev)) {
+		r = -EBUSY;
+		goto unlock;
+	}
+
+	ctx.vf_idx = vf_idx;
+	ctx.sched_block = sched_block;
+
+	r = sriov_reset_gfx_vf_flr_pre(adev, &ctx);
+	if (!r) {
+		r = sriov_reset_trigger_vf_flr(adev, vf_idx);
+		if (!r || r == -ETIME)
+			ctx.hardware_triggered = true;
+		if (!r)
+			ctx.flr_succeeded = true;
+	}
+
+	cleanup_r = sriov_reset_gfx_vf_flr_post(adev, &ctx);
+	if (cleanup_r && !r)
+		r = cleanup_r;
+
+	sriov_reset_gfx_restore_cp_int_cntl(adev, &ctx);
+	if (!r)
+		dev_info(adev->dev, "SR-IOV reset: VF%u FLR completed\n",
+			 vf_idx);
+
+unlock:
+	mutex_unlock(&reset->lock);
+	return r;
+}
+
 static int sriov_reset_gpu_recover(struct amdgpu_device *adev,
 				   unsigned int trigger_vf_idx,
 				   enum amd_reset_method method,
@@ -96,12 +220,18 @@ static int sriov_reset_schedule_wgr(struct amdgpu_device *adev,
 int sriov_reset_vf(struct amdgpu_device *adev, unsigned int vf_idx,
 		   enum sriov_gpuiov_sched_block sched_block)
 {
-	if (!adev || !amdgpu_sriov_pf(adev) || !adev->sriov)
-		return -EINVAL;
-	if (vf_idx >= adev->num_vfs)
-		return -EINVAL;
+	int r;
+
+	r = sriov_reset_vf_flr(adev, vf_idx, sched_block);
+	if (!r)
+		return 0;
+
 	if (amdgpu_in_reset(adev))
-		return -EBUSY;
+		return r;
+
+	dev_warn(adev->dev,
+		 "SR-IOV reset: VF%u FLR failed (%d), fallback to WGR\n",
+		 vf_idx, r);
 
 	return sriov_reset_schedule_wgr(adev, vf_idx);
 }
diff --git a/drivers/gpu/drm/amd/sriov/sriov_reset.h b/drivers/gpu/drm/amd/sriov/sriov_reset.h
index b3639d019845..084a827436f0 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_reset.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_reset.h
@@ -31,11 +31,27 @@
 #include "sriov_gpuiov.h"
 
 struct amdgpu_device;
+struct pci_dev;
 struct sriov_init_func;
 
 #define SRIOV_VF_MSIX_VEC_COUNT		3
 #define SRIOV_VF_MSIX_DWORD_COUNT	(SRIOV_VF_MSIX_VEC_COUNT * 4)
 
+struct sriov_vf_flr_context {
+	unsigned int vf_idx;
+	enum sriov_gpuiov_sched_block sched_block;
+	struct pci_dev *pdev;
+	bool notify_vf;
+	bool guest_notified;
+	bool hardware_triggered;
+	bool flr_succeeded;
+	u32 msix_tab[SRIOV_VF_MSIX_DWORD_COUNT];
+	bool msix_saved;
+	u32 cp_int_cntl;
+	u32 cp_int_cntl_ring0;
+	bool cp_int_cntl_saved;
+};
+
 struct sriov_wgr_vf_pci_snap {
 	bool saved;
 	bool msix_saved;
-- 
2.34.1

