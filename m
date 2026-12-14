Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 283EB606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 17:34:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=N1/vcuwj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C319B10E19C;
	Mon, 14 Dec 2026 17:33:55 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012044.outbound.protection.outlook.com
 [40.107.200.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 51EC610E19C
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 17:33:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bq1ZfFk3bkaIxF2fkjIcWwi4XsikYpNim6lEil02EVNEfVOShhPrD0JbXqtlydf9Ki4Pyy03Tv3EV/cOByJGM49+pSQP9/S5FSIduqntyLOZrcE2zFvb8ViNr0o/fglXTIuoPek7uODCAlVEhRloqXHGyCVZbfEqLl8ER713P+n2Zet85jvS8x7mEw0MW4VmFBmUlqLOr9809xBOK3yR0jGodn8IXY6zlZvyg4qiifV7mI3dD79BxgcaVrlZwW2hXXUzZSIFhcsWrgF6dqPY4mhnnz//g42vm7DEfedIKzbzTDEZJ5+q5ik9U2s0Sz64JF1EEfDoTDfZLyvbkpLIgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SV/1L6ZeKSViXsGC/bdziujHGfShrrGKsrFVL2i5Fpk=;
 b=eqX97FL5sFjzzBGSmQ7vFqjOiOtvtF+yWoo8uV9SJpDO3KtR3JuHZKNjnRNuCShIzJiw3iWiG6nbLa+jqx5PMtfl5CEBg8kIGp7dxdx/lBeDfIT3FuMRu24DYs8Lxn2v2F6ITDUJzuJyKOKIxvqgPqVH5o6Qc9FAyBoKmnVUM7vAHg6iBqx+/cTF90hl+J9ZPi+04D+c9qCCpAIXaRp8vXXuOn8JIDTzkTn5dENF1A8w2cgVhkppwKzVELt/Mr0lVSrzd3b6UxNkNG9dAa8xv/iR2faVnH/usoU2sZO93ggbZUHrqQHB/1Gvd6jdtRJXfcPLvBXTmdaza0T03oCHtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SV/1L6ZeKSViXsGC/bdziujHGfShrrGKsrFVL2i5Fpk=;
 b=N1/vcuwjHahIn9TP4dDOZ7gRzv6qU9xgU9UZiLg0LLgRWEGrERRCZ1GFy23h+KXHWOx/5xfnPtqZt+dV8l0lD4HsilvkyoT4VYejQfXOOl0scYw5psVNRqArHQfaY+CQagcAVO6QCyiwCnQ1uKV78VcQ+vypTqv3zaT9J/gmcPY=
Received: from BN9PR03CA0678.namprd03.prod.outlook.com (2603:10b6:408:10e::23)
 by SA1PR12MB7441.namprd12.prod.outlook.com (2603:10b6:806:2b9::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 17:33:40 +0000
Received: from IA0PEPF00000041.namprd04.prod.outlook.com
 (2603:10b6:408:10e:cafe::38) by BN9PR03CA0678.outlook.office365.com
 (2603:10b6:408:10e::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 17:33:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 IA0PEPF00000041.mail.protection.outlook.com (10.167.249.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 17:33:37 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 11:33:35 -0600
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 11:33:35 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 1/2] drm/amdgpu: remove redundant enable_mes checks
Date: Mon, 14 Dec 2026 12:33:27 -0500
Message-ID: <20261214173328.38239-1-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000041:EE_|SA1PR12MB7441:EE_
X-MS-Office365-Filtering-Correlation-Id: 1f2099df-5150-4f55-f499-08df5a0862f3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|18002099003|10067099003|260925021311599003|260925022911599003|260925021911599003|261021121427099003|261021123027099003|261022105027099003|261026140227099003|261009223027099003|261026121527099003|261028144727099003|261102123227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 5GEnbPwww5xYW/50Z+aHZDrIjEvdxjW33pb83rRe4re5pDxjT4cf8qZ/jXs/zgIZoTW1fvfjzK8BYn+PmpBMfs6uII3hd2i8VSxNCsz+UG1BKRGsoq2RycKYTZMJyMiUPvXXh5ZtsdYAkQSTs0uiTbdVaFcrF9hioX1QRUJkSIZmOADWyDpaW5fctbD7RAdTZ1MFIeyiT8oBi9QL3ImoxRFe9ThJzUrpiWyQvMLgmzc+sKiokfO3S/mbbIjxM9gTW5mZ1Ospk6idWBTITqMilTo9QWwxeJZ2nnjCvil8adtzgaG7mq/CEhGuoN4teng0K1Acy3HCalcc6uvjbleEBCVLmLaAqXPckvUJ1S4y3/OzvdR0u9SHQvaSv7wwcZ3kzWtnM9Gzi8v5UbY3VJNbb3cckS/L+GvLyLa5nKiIc2LKluargVhGbBWwoOQ0ZcDgJO4rsPw8uBTH/mtrVaWWxEfpn4+TOj82ZuI3tbzoPfdn+N/1EjCqdVnGO4m6CapIybPzuc5XhlVbXAGnuMlZ3RmWw+sQSubcjKYuScvUg7AAFFJOY5UvXi5fKjepHoQDGDDO0EciMeP3igiHXDLwAaF2TOtMO+lZ0WgE74zFMk8Z89VK11MxNNvYbAvgrM9NrQHgBH3IYWGz1p9cyUV5Xq5FP6ZTa6Qsod5tdGZClJ7gAQNYOtIxLFejjNz+CwQNOweH8WM0o24SBeLatyxDyQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(261021121427099003)(261021123027099003)(261022105027099003)(261026140227099003)(261009223027099003)(261026121527099003)(261028144727099003)(261102123227099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: JvU5wbeAhOcvW6z7cbcbbohkJpHi5D3VmikOK4nJWkXQcV6ZH/SrdeMU5lJlKSTpaoQFgVeXycM6BXuCpjjP4i7xmWHTUqa1tCwVyPOFlrkk3MmDAaSbaUTHvSp23moDJyqyR9ZfwG+KOHQsERXJwi5bMZ8m55hfD1LNOP4q/zEl1fXHpBP6v2usd6E8Uh3GeQW4Gk9OE8COc0C3zjCi7JkN0/7i2MxnBwH4nAIt68o3qVB6I4+QO4MvEXu9IxHpqxrGq7ruXbRvGzl1WDlQ53mnRFtbTCgIHroVthqkodd2HOKbQ8kcDf0aD1lkyDyznP/WOc8oHBlfoP5N2q/xq0oCLfUYhjrOAN14VJLGLCFOSXc5Whibmu7L7NvxzVtH66RHkxF/73l2dAER8rBljI7S1kpwRevpcdePk98YjJMUAiZRiCuf0cFxj+Cjy8p6
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:33:37.5830 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f2099df-5150-4f55-f499-08df5a0862f3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000041.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7441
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

gfx11 and newer only support MES so the non-MES code is
unused.  Remove it.

Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c |  5 +--
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c |  5 +--
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c |  2 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c | 57 +-------------------------
 drivers/gpu/drm/amd/amdgpu/gmc_v10_0.c |  2 +-
 drivers/gpu/drm/amd/amdgpu/sdma_v6_0.c |  2 +-
 drivers/gpu/drm/amd/amdgpu/sdma_v7_0.c |  2 +-
 drivers/gpu/drm/amd/amdgpu/sdma_v7_1.c |  1 -
 drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c |  2 +-
 9 files changed, 11 insertions(+), 67 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index 1b1da53a62ca5..e6762c8d608fe 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -458,7 +458,7 @@ static void gfx11_kiq_unmap_queues(struct amdgpu_ring *kiq_ring,
 	struct amdgpu_device *adev = kiq_ring->adev;
 	uint32_t eng_sel = ring->funcs->type == AMDGPU_RING_TYPE_GFX ? 4 : 0;
 
-	if (adev->enable_mes && !adev->gfx.kiq[0].ring.sched.ready) {
+	if (!adev->gfx.kiq[0].ring.sched.ready) {
 		amdgpu_mes_unmap_legacy_queue(adev, ring, action,
 					      gpu_addr, seq, 0);
 		return;
@@ -6563,7 +6563,7 @@ static int gfx_v11_0_eop_irq(struct amdgpu_device *adev,
 		}
 	}
 
-	if (adev->enable_mes && doorbell_offset)
+	if (doorbell_offset)
 		amdgpu_userq_process_fence_irq(adev, doorbell_offset);
 
 	return 0;
@@ -7085,7 +7085,6 @@ static const struct amdgpu_ring_funcs gfx_v11_0_ring_funcs_gfx = {
 	.emit_cntxcntl = gfx_v11_0_ring_emit_cntxcntl,
 	.emit_gfx_shadow = gfx_v11_0_ring_emit_gfx_shadow,
 	.init_cond_exec = gfx_v11_0_ring_emit_init_cond_exec,
-	.preempt_ib = amdgpu_gfx_ring_preempt_ib,
 	.emit_frame_cntl = gfx_v11_0_ring_emit_frame_cntl,
 	.emit_wreg = gfx_v11_0_ring_emit_wreg,
 	.emit_reg_wait = gfx_v11_0_ring_emit_reg_wait,
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
index 56276bca87295..9e40543900889 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
@@ -360,7 +360,7 @@ static void gfx_v12_0_kiq_unmap_queues(struct amdgpu_ring *kiq_ring,
 	struct amdgpu_device *adev = kiq_ring->adev;
 	uint32_t eng_sel = ring->funcs->type == AMDGPU_RING_TYPE_GFX ? 4 : 0;
 
-	if (adev->enable_mes && !adev->gfx.kiq[0].ring.sched.ready) {
+	if (!adev->gfx.kiq[0].ring.sched.ready) {
 		amdgpu_mes_unmap_legacy_queue(adev, ring, action,
 					      gpu_addr, seq, 0);
 		return;
@@ -4908,7 +4908,7 @@ static int gfx_v12_0_eop_irq(struct amdgpu_device *adev,
 		}
 	}
 
-	if (adev->enable_mes && doorbell_offset)
+	if (doorbell_offset)
 		amdgpu_userq_process_fence_irq(adev, doorbell_offset);
 
 	return 0;
@@ -5409,7 +5409,6 @@ static const struct amdgpu_ring_funcs gfx_v12_0_ring_funcs_gfx = {
 	.pad_ib = amdgpu_ring_generic_pad_ib,
 	.emit_cntxcntl = gfx_v12_0_ring_emit_cntxcntl,
 	.init_cond_exec = gfx_v12_0_ring_emit_init_cond_exec,
-	.preempt_ib = amdgpu_gfx_ring_preempt_ib,
 	.emit_wreg = gfx_v12_0_ring_emit_wreg,
 	.emit_reg_wait = gfx_v12_0_ring_emit_reg_wait,
 	.emit_reg_write_reg_wait = gfx_v12_0_ring_emit_reg_write_reg_wait,
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
index e3cbb45e9c43c..122edf8a1184a 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -3549,7 +3549,7 @@ static int gfx_v12_1_eop_irq(struct amdgpu_device *adev,
 		return 0;
 	}
 
-	if (adev->enable_mes && doorbell_offset) {
+	if (doorbell_offset) {
 		amdgpu_userq_process_fence_irq(adev, doorbell_offset);
 	} else {
 		me_id = (entry->ring_id & 0x0c) >> 2;
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
index 6722212997e54..c12f8d71664a6 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
@@ -345,7 +345,7 @@ static void gfx_v13_0_kiq_unmap_queues(struct amdgpu_ring *kiq_ring,
 	struct amdgpu_device *adev = kiq_ring->adev;
 	uint32_t eng_sel = ring->funcs->type == AMDGPU_RING_TYPE_GFX ? 4 : 0;
 
-	if (adev->enable_mes && !adev->gfx.kiq[0].ring.sched.ready) {
+	if (!adev->gfx.kiq[0].ring.sched.ready) {
 		amdgpu_mes_unmap_legacy_queue(adev, ring, action,
 					      gpu_addr, seq, 0);
 		return;
@@ -4598,58 +4598,6 @@ static unsigned gfx_v13_0_ring_emit_init_cond_exec(struct amdgpu_ring *ring,
 	return ret;
 }
 
-static int gfx_v13_0_ring_preempt_ib(struct amdgpu_ring *ring)
-{
-	int i, r = 0;
-	struct amdgpu_device *adev = ring->adev;
-	struct amdgpu_kiq *kiq = &adev->gfx.kiq[0];
-	struct amdgpu_ring *kiq_ring = &kiq->ring;
-	unsigned long flags;
-
-	if (adev->enable_mes)
-		return -EINVAL;
-
-	if (!kiq->pmf || !kiq->pmf->kiq_unmap_queues)
-		return -EINVAL;
-
-	spin_lock_irqsave(&kiq->ring_lock, flags);
-
-	if (amdgpu_ring_alloc(kiq_ring, kiq->pmf->unmap_queues_size)) {
-		spin_unlock_irqrestore(&kiq->ring_lock, flags);
-		return -ENOMEM;
-	}
-
-	/* assert preemption condition */
-	amdgpu_ring_set_preempt_cond_exec(ring, false);
-
-	/* assert IB preemption, emit the trailing fence */
-	kiq->pmf->kiq_unmap_queues(kiq_ring, ring, PREEMPT_QUEUES_NO_UNMAP,
-				   ring->trail_fence_gpu_addr,
-				   ++ring->trail_seq);
-	amdgpu_ring_commit(kiq_ring);
-
-	spin_unlock_irqrestore(&kiq->ring_lock, flags);
-
-	/* poll the trailing fence */
-	for (i = 0; i < adev->usec_timeout; i++) {
-		if (ring->trail_seq ==
-		    le32_to_cpu(*(ring->trail_fence_cpu_addr)))
-			break;
-		udelay(1);
-		if (amdgpu_emu_mode == 1)
-			msleep(1);
-	}
-
-	if (i >= adev->usec_timeout) {
-		r = -EINVAL;
-		DRM_ERROR("ring %d failed to preempt ib\n", ring->idx);
-	}
-
-	/* deassert preemption condition */
-	amdgpu_ring_set_preempt_cond_exec(ring, true);
-	return r;
-}
-
 static void gfx_v13_0_ring_emit_rreg(struct amdgpu_ring *ring, uint32_t reg,
 				     uint32_t reg_val_offs)
 {
@@ -4894,7 +4842,7 @@ static int gfx_v13_0_eop_irq(struct amdgpu_device *adev,
 		}
 	}
 
-	if (adev->enable_mes && doorbell_offset)
+	if (doorbell_offset)
 		amdgpu_userq_process_fence_irq(adev, doorbell_offset);
 
 	return 0;
@@ -5526,7 +5474,6 @@ static const struct amdgpu_ring_funcs gfx_v13_0_ring_funcs_gfx = {
 	.pad_ib = amdgpu_ring_generic_pad_ib,
 	.emit_cntxcntl = gfx_v13_0_ring_emit_cntxcntl,
 	.init_cond_exec = gfx_v13_0_ring_emit_init_cond_exec,
-	.preempt_ib = gfx_v13_0_ring_preempt_ib,
 	.emit_wreg = gfx_v13_0_ring_emit_wreg,
 	.emit_reg_wait = gfx_v13_0_ring_emit_reg_wait,
 	.emit_reg_write_reg_wait = gfx_v13_0_ring_emit_reg_write_reg_wait,
diff --git a/drivers/gpu/drm/amd/amdgpu/gmc_v10_0.c b/drivers/gpu/drm/amd/amdgpu/gmc_v10_0.c
index 61e4b535d0a30..6e59ef24fc3ee 100644
--- a/drivers/gpu/drm/amd/amdgpu/gmc_v10_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gmc_v10_0.c
@@ -256,7 +256,7 @@ static void gmc_v10_0_flush_gpu_tlb(struct amdgpu_device *adev, uint32_t vmid,
 	/* This is necessary for SRIOV as well as for GFXOFF to function
 	 * properly under bare metal
 	 */
-	if (adev->gfx.kiq[0].ring.sched.ready && !adev->enable_mes &&
+	if (adev->gfx.kiq[0].ring.sched.ready &&
 	    (amdgpu_sriov_runtime(adev) || !amdgpu_sriov_vf(adev))) {
 		amdgpu_gmc_fw_reg_write_reg_wait(adev, req, ack, inv_req,
 						 1 << vmid, GET_INST(GC, 0));
diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v6_0.c b/drivers/gpu/drm/amd/amdgpu/sdma_v6_0.c
index bfceb3b5c49f2..9fa91820b9a84 100644
--- a/drivers/gpu/drm/amd/amdgpu/sdma_v6_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/sdma_v6_0.c
@@ -1623,7 +1623,7 @@ static int sdma_v6_0_process_fence_irq(struct amdgpu_device *adev,
 {
 	u32 doorbell_offset = entry->src_data[0];
 
-	if (adev->enable_mes && doorbell_offset) {
+	if (doorbell_offset) {
 		doorbell_offset >>= SDMA0_QUEUE0_DOORBELL_OFFSET__OFFSET__SHIFT;
 		amdgpu_userq_process_fence_irq(adev, doorbell_offset);
 	}
diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v7_0.c b/drivers/gpu/drm/amd/amdgpu/sdma_v7_0.c
index 2c61ab015982f..a820c3d8bb799 100644
--- a/drivers/gpu/drm/amd/amdgpu/sdma_v7_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/sdma_v7_0.c
@@ -1572,7 +1572,7 @@ static int sdma_v7_0_process_fence_irq(struct amdgpu_device *adev,
 {
 	u32 doorbell_offset = entry->src_data[0];
 
-	if (adev->enable_mes && doorbell_offset) {
+	if (doorbell_offset) {
 		doorbell_offset >>= SDMA0_QUEUE0_DOORBELL_OFFSET__OFFSET__SHIFT;
 		amdgpu_userq_process_fence_irq(adev, doorbell_offset);
 	}
diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v7_1.c b/drivers/gpu/drm/amd/amdgpu/sdma_v7_1.c
index ed2928b26a0ed..471020a3c3ac0 100644
--- a/drivers/gpu/drm/amd/amdgpu/sdma_v7_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/sdma_v7_1.c
@@ -1522,7 +1522,6 @@ static int sdma_v7_1_process_trap_irq(struct amdgpu_device *adev,
 	DRM_DEBUG("IH: SDMA trap\n");
 
 	if (drm_WARN_ON_ONCE(&adev->ddev,
-			     adev->enable_mes &&
 			     (entry->src_data[0] & AMDGPU_FENCE_MES_QUEUE_FLAG)))
 		return 0;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c b/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
index 2fa12c03fdd87..600d380a357cb 100644
--- a/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
@@ -1585,7 +1585,7 @@ static int sdma_v8_0_process_fence_irq(struct amdgpu_device *adev,
 {
 	u32 doorbell_offset = entry->src_data[0];
 
-	if (adev->enable_mes && doorbell_offset) {
+	if (doorbell_offset) {
 		doorbell_offset >>= SDMA0_SDMA_QUEUE0_DOORBELL_OFFSET__OFFSET__SHIFT;
 		amdgpu_userq_process_fence_irq(adev, doorbell_offset);
 	}
-- 
2.56.1

