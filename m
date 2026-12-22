Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B81B606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 09:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jgiQoDak
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F6CD10E327;
	Tue, 22 Dec 2026 09:06:53 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013061.outbound.protection.outlook.com
 [40.107.201.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D63810E95D
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 09:06:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NUcR8/Z3nn2gpHit8XjsjX4537n61Jp0BRXtIwERnPaA+xLFdjFshqkSOdj3hGtHilg/o9Qs2S3hp+Kkvx79CTV1sDzeBoXgmCJNZuBtlbLB6/CshrLpH5MhSlkVf/YrAj2wqd+HdFuyVZpJsM9IlVPiczZwsorrMjIf9feAFfzMB1kOwH9xpAjoX0jLtWIedlU+g/gBWj2b+ZZnh4kDeo9LmIpFrRT7qiw46Kkv0qCLhtLpWCMjIyfa+kKEcq47ptO9FvPxGcNNbnCVKk4eT9ZT6e0hbK40TIYAEM5aCdUT5y/Z+lXCE01b4Q2HMkocCZmdJ/IfO4DMDkUvhVEQEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Lm+NVLiyzxPWxdieP4VVeOtd42Hetn8sHPM4g0aUUdY=;
 b=lwfQQY1qynQLAiC13CEfQ8IHcaVie67lcb2xz7L0SFSsUxNXTxaeJpXFTrXHxPG8q9YP0zc7GtIq5txtxe7pq9sFNf0dHi+6dXCS3kVSWhyk1e/MXK07R/zAM3PI1tZQv/zdeu80HSxb0gDeAi1mb4ex9SOrsR5GTAFbom0NA5bDf89QERawSXqQUk9wdjBm9sNwPvv0P8EzhGmllBMKv81Eetgr6Qp2nY7v2z6k+5P2xtJQ8pyHgOcGAcOb/XHSBYZj4lAwjnCYhbPFpq3SC1c9Kr6Cf0jx/Am8pAQX70ePm4LK4bAIfuraaQV6Xo06hsnDkvE57F8qGrGMtL0U7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Lm+NVLiyzxPWxdieP4VVeOtd42Hetn8sHPM4g0aUUdY=;
 b=jgiQoDakMCNiJVQmvAAJsSHZPXq5+jqvHDYXWGauzM/bBl+nc56lBuwHGmqDwmsZ5zb1Om7fR51uUH97blvlquyVbRHZ1HoK7MVAzpDsyF/CGL371IhOwzJtT4ekijmBBoZvOJkLihzQ7G/rhcphhZeETmYWYMlfkOTYz0Ekqck=
Received: from CH2PR02CA0005.namprd02.prod.outlook.com (2603:10b6:610:4e::15)
 by CH2PR12MB4327.namprd12.prod.outlook.com (2603:10b6:610:7d::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 09:06:40 +0000
Received: from CH2PEPF000166BF.namprd04.prod.outlook.com
 (2603:10b6:610:4e:cafe::3) by CH2PR02CA0005.outlook.office365.com
 (2603:10b6:610:4e::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 22 Dec 2026 09:06:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH2PEPF000166BF.mail.protection.outlook.com (10.167.252.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 22 Dec 2026 09:06:39 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 03:06:39 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 01:06:38 -0800
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 22 Dec 2026 03:06:37 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <Lijo.Lazar@amd.com>, Jesse Zhang
 <Jesse.Zhang@amd.com>
Subject: [PATCH 02/11] drm/amdgpu/ring: preserve pending backups across reset
 escalation
Date: Tue, 22 Dec 2026 17:05:30 +0800
Message-ID: <20261222090629.653594-2-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222090629.653594-1-Jesse.Zhang@amd.com>
References: <20261222090629.653594-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BF:EE_|CH2PR12MB4327:EE_
X-MS-Office365-Filtering-Correlation-Id: e467e568-1a99-4a1a-fe81-08df600ae3ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|82310400026|36860700016|22082099003|18002099003|261026140227099003|10067099003|261009220027099003|261009223327099003|261009221227099003|261009221727099003|261102123227099003|261009223027099003|261021123027099003|261021121427099003|261022113327099003|261022075727099003|261028144727099003|261022105027099003|56012099006|11063799006|13003099007|3023799007|6133799003;
X-Microsoft-Antispam-Message-Info: FxpuvFjdvfU7CppZ5oU/wflrgo5/Q5pxnsX3xwtn6UnoEaxBnENQo2kPKGYKYwthtEzj+TOGwBAbWVPWD3pDZXgMbvqDXooAotc8I66wz5nJ04PF1io5LsdAysowPAJ7Gf6R/UnbAFDf0IjXqtBCV6gMf6lcpjo6vWX7+1dSVQAVS8RxbIZiztRTjjzjNKJ77R27p4PuzqJF0gg3YChtq7SajkAWSCWvJJZV5iwnruWPKPzh1sXhCPFiaTkKPFTUiEWvMquL4cDv1COrsykwAhpkCALrc/AWfVH7eLdQKIgzWNCLJB1NdqP3/ayKCYfeMqmkuz8HuiiQjSOP4ELu0oaj+XyRGEJVs47rIf6PNS5bytM8813hY89IVDmjHYEoxMeyWAlsDoJTmLiVKidWT/bsTBAgKFZj4/xBFqrvcL+OIxClC2JoiULsAAGjkvnW/IVSXxrraJ1MLzp2HekHm61DQxFn/AsZtJdCOD4QNcYtK0aCZOi5vVTPT9fy/OH6qtIEYfnW9ThqP1Lyb7oL5ljyQJKnrA4V24zr7IkpW8kKLRwmIssAijAdhvj2CtBeZGr7oRkqNc7HGMLlJNBy5ifhub3RCLpFKpjk2v1jD5IUxBiBdpAXLktCx035NEHSyd3EhFU4kFkkpUGN5T+oQA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(82310400026)(36860700016)(22082099003)(18002099003)(261026140227099003)(10067099003)(261009220027099003)(261009223327099003)(261009221227099003)(261009221727099003)(261102123227099003)(261009223027099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022075727099003)(261028144727099003)(261022105027099003)(56012099006)(11063799006)(13003099007)(3023799007)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: xstTIhUNiURK39OoOznx/wdc23jPAulDbXyXNVj2KTvWoJdX62Ke3dJGR58k4XPoXB6Fm7Yx3Y9UjXeyWBLt4681V2adQ8z03qE3NDgArIdAyPDKkbdiE7XVkRKnLcf/MCAJXxnYcP6ryBDZG8h7Orr17nSnbTgx+4Bwbh2yFvPQTFvI5+FU3NC6eCaaooEZLbXAaktRhbdMCG+CeaKRZMVMlRkZreIBR6lpXfVfZLQ1pUc7UeTvM3p1cubvoTMqDLkto9VNJpZkIHAcUJLLf1XR7Ub0BpzveS2PqBxPmWlBXevuN/u/ZMZRhPyH827FSEcFD2CIhGocaUTzm4i6STVyadqCf6WisYzyGIl48OtmOgY2wQfFnQstA/ZlJAfvPssCSa7iY+IXRA6Sk/p7neFy6ueq3QDn2GRndJj/XFYWZ2D2dX2aj51EiML3oDKM
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:06:39.9112 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e467e568-1a99-4a1a-fe81-08df600ae3ea
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166BF.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4327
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Timur Kristóf <timur.kristof@gmail.com>

A failed queue or pipe reset may already have cleared a ring whose
commands are still needed for replay. Comparing guilty fences cannot
tell whether that backup is still pending or was replayed on a previous
timeout of the same fence.

Track pending backups per ring. Preserve the first backup on escalation,
including an empty backup that suppresses replay of a repeated guilty
fence. Keep the guilty fence for error completion in that case.

Consume the backup after a successful ring test and replay decision.
A failed ring test leaves the backup available to the next recovery
step. Discard it when full recovery forces fence completion or when
pipe recovery leaves the original ring running.

v2: Skip the begin helper for a guilty ring already backed up by the
    failed ring reset (Jesse).
v6: Preserve each ring's backup across reset escalation, even if empty.
    Clear the pending flag before schedulers resume.

Link: https://lists.freedesktop.org/archives/amd-gfx/2026-November/158705.html
Link: https://lists.freedesktop.org/archives/amd-gfx/2026-November/158714.html
Signed-off-by: Timur Kristóf <timur.kristof@gmail.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |  2 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c  |  7 +++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c    | 36 ++++++++++++++++------
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h    |  8 ++---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c   | 11 +++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h   |  1 +
 6 files changed, 47 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 7777b69d7764..8161bfe86130 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5778,6 +5778,8 @@ static int amdgpu_device_sched_resume(struct list_head *device_list,
 		for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
 			struct amdgpu_ring *ring = tmp_adev->rings[i];
 
+			if (ring)
+				ring->ring_backup_pending = false;
 			if (!amdgpu_ring_sched_ready(ring))
 				continue;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
index faeaa65355ea..054b96fe65b1 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
@@ -671,6 +671,9 @@ void amdgpu_fence_driver_force_completion(struct amdgpu_ring *ring,
 	struct amdgpu_fence_driver *drv = &ring->fence_drv;
 	unsigned long flags;
 
+	ring->ring_backup_pending = false;
+	ring->guilty_fence = NULL;
+
 	spin_lock_irqsave(&drv->lock, flags);
 	for (unsigned int i = 0; i <= drv->num_fences_mask; ++i) {
 		struct dma_fence *fence;
@@ -820,10 +823,8 @@ void amdgpu_ring_backup_unprocessed_commands(struct amdgpu_ring *ring,
 	 * Avoid replay loops for a repeated guilty fence. NULL identifies a
 	 * collateral ring, whose pending commands still need backup.
 	 */
-	if (guilty_fence && ring->guilty_fence == guilty_fence) {
-		ring->guilty_fence = NULL;
+	if (guilty_fence && ring->guilty_fence == guilty_fence)
 		return;
-	}
 	ring->guilty_fence = guilty_fence;
 
 	while (last_seq != seq) {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index fc8a1c1427e8..b355ff7fdf7f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
@@ -2236,7 +2236,9 @@ int amdgpu_gfx_reset_mes_gfx(struct amdgpu_device *adev,
 		pipe = ring->pipe;
 	}
 
-	amdgpu_gfx_pipe_reset_prepare(adev, ring, me, pipe, &ctx);
+	r = amdgpu_gfx_pipe_reset_prepare(adev, ring, me, pipe, &ctx);
+	if (r)
+		goto resume_mes;
 
 	if (ring)
 		r = amdgpu_gfx_mes_reset_queue_start(ring, vmid, guilty_fence,
@@ -2244,6 +2246,7 @@ int amdgpu_gfx_reset_mes_gfx(struct amdgpu_device *adev,
 	else
 		r = mes_userq_reset_hw(queue, &queue_input);
 
+resume_mes:
 	resume_r = amdgpu_mes_resume(adev, 0);
 	if (!r)
 		r = resume_r;
@@ -2255,9 +2258,14 @@ int amdgpu_gfx_reset_mes_gfx(struct amdgpu_device *adev,
 	for (i = 0; !r && i < adev->gfx.num_gfx_rings; i++) {
 		struct amdgpu_ring *cring = &adev->gfx.gfx_ring[i];
 
-		/* MQD rebuild clears wptr; replay only rings rebuilt by pipe reset. */
-		if ((ctx.replay_mask & BIT(i)) && !cring->wptr)
+		if (!(ctx.replay_mask & BIT(i)))
+			continue;
+
+		/* Rebuilding the MQD clears wptr. */
+		if (!cring->wptr)
 			r = amdgpu_ring_reset_helper_end(cring, NULL);
+		else
+			cring->ring_backup_pending = false;
 	}
 
 	/* Leave stopped schedulers to GPU recovery if any part failed. */
@@ -2460,6 +2468,7 @@ static void amdgpu_gfx_reset_start_compute_scheds(struct amdgpu_device *adev,
 		ring = &adev->gfx.compute_ring[i];
 		if (ring == guilty_ring)
 			continue;
+		ring->ring_backup_pending = false;
 		drm_sched_wqueue_start(&ring->sched);
 	}
 }
@@ -2489,11 +2498,12 @@ bool amdgpu_gfx_me_pipe_reset_supported(struct amdgpu_device *adev)
 }
 
 /* Caller holds reset_mutex and attempted MES suspend before HQD lookup. */
-void amdgpu_gfx_pipe_reset_prepare(struct amdgpu_device *adev,
-				   struct amdgpu_ring *guilty_ring,
-				   u32 me, u32 pipe,
-				   struct amdgpu_gfx_pipe_reset_ctx *ctx)
+int amdgpu_gfx_pipe_reset_prepare(struct amdgpu_device *adev,
+				  struct amdgpu_ring *guilty_ring,
+				  u32 me, u32 pipe,
+				  struct amdgpu_gfx_pipe_reset_ctx *ctx)
 {
+	unsigned long affected = 0;
 	struct amdgpu_ring *ring;
 	int i;
 
@@ -2510,6 +2520,14 @@ void amdgpu_gfx_pipe_reset_prepare(struct amdgpu_device *adev,
 		    !amdgpu_ring_sched_ready(ring))
 			continue;
 
+		/* Leave a guilty ring's pending backup to its own recovery. */
+		if (ring->ring_backup_pending && ring->guilty_fence)
+			return -EBUSY;
+		affected |= BIT(i);
+	}
+
+	for_each_set_bit(i, &affected, adev->gfx.num_gfx_rings) {
+		ring = &adev->gfx.gfx_ring[i];
 		if (!drm_sched_is_stopped(&ring->sched)) {
 			drm_sched_wqueue_stop(&ring->sched);
 			ctx->sched_mask |= BIT(i);
@@ -2517,10 +2535,10 @@ void amdgpu_gfx_pipe_reset_prepare(struct amdgpu_device *adev,
 
 		if (amdgpu_fence_count_emitted(ring)) {
 			amdgpu_ring_reset_helper_begin(ring, NULL);
-			if (ring->ring_backup_entries_to_copy)
-				ctx->replay_mask |= BIT(i);
+			ctx->replay_mask |= BIT(i);
 		}
 	}
+	return 0;
 }
 
 /*
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
index c54dfde66704..f941a7308990 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
@@ -734,10 +734,10 @@ struct amdgpu_gfx_pipe_reset_ctx {
 };
 
 bool amdgpu_gfx_me_pipe_reset_supported(struct amdgpu_device *adev);
-void amdgpu_gfx_pipe_reset_prepare(struct amdgpu_device *adev,
-				   struct amdgpu_ring *guilty_ring,
-				   u32 me, u32 pipe,
-				   struct amdgpu_gfx_pipe_reset_ctx *ctx);
+int amdgpu_gfx_pipe_reset_prepare(struct amdgpu_device *adev,
+				  struct amdgpu_ring *guilty_ring,
+				  u32 me, u32 pipe,
+				  struct amdgpu_gfx_pipe_reset_ctx *ctx);
 int amdgpu_gfx_reset_mes_gfx(struct amdgpu_device *adev,
 			     struct amdgpu_ring *ring,
 			     struct amdgpu_fence *guilty_fence,
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
index db04440ea397..b276d13fa0a2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
@@ -403,6 +403,8 @@ void amdgpu_ring_fini(struct amdgpu_ring *ring)
 			      (void **)&ring->ring);
 	kvfree(ring->ring_backup);
 	ring->ring_backup = NULL;
+	ring->ring_backup_pending = false;
+	ring->guilty_fence = NULL;
 
 	dma_fence_put(ring->vmid_wait);
 	ring->vmid_wait = NULL;
@@ -906,8 +908,12 @@ bool amdgpu_ring_sched_ready(struct amdgpu_ring *ring)
 void amdgpu_ring_reset_helper_begin(struct amdgpu_ring *ring,
 				    struct amdgpu_fence *guilty_fence)
 {
-	/* back up the non-guilty commands */
-	amdgpu_ring_backup_unprocessed_commands(ring, guilty_fence);
+	/* Preserve the first backup across reset escalation, even if empty. */
+	if (!ring->ring_backup_pending)
+		amdgpu_ring_backup_unprocessed_commands(ring, guilty_fence);
+	else if (guilty_fence)
+		ring->guilty_fence = guilty_fence;
+	ring->ring_backup_pending = true;
 }
 
 int amdgpu_ring_reset_helper_end(struct amdgpu_ring *ring,
@@ -922,6 +928,7 @@ int amdgpu_ring_reset_helper_end(struct amdgpu_ring *ring,
 
 	/* set an error on all fences from the context and reemit */
 	amdgpu_ring_set_fence_errors_and_reemit(ring, guilty_fence);
+	ring->ring_backup_pending = false;
 
 	return 0;
 }
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
index b91a02d6eb75..0c82e8303258 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
@@ -311,6 +311,7 @@ struct amdgpu_ring {
 	/* backups for resets */
 	uint32_t		*ring_backup;
 	unsigned int		ring_backup_entries_to_copy;
+	bool			ring_backup_pending;
 	bool			reemit;
 	struct amdgpu_fence	*guilty_fence;
 	unsigned		rptr_offs;
-- 
2.50.1

