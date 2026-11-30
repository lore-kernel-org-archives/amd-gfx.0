Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264D0606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 12:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IMg2tQO/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B2FF110EF6D;
	Mon, 30 Nov 2026 12:11:07 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011049.outbound.protection.outlook.com
 [40.93.194.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E55210EF5A
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 12:11:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LZnBrBcsi39kIRVwAqQt7nuO0lPZIQ1OZMPc5hJLrPp6j0G2p9BGXbknClFQCZPwBgEmcUA1T1zNf7rRLYvzA+uG2N3mnPA6oES31vE97Q7v2ZE5AFlxjfvz77g5S92oUbTkg1kLpmZaCxevwRgiVTZey3gImqmoZpWKfYFTxTDcRxHq6j/gss7uhqRUjSTuO4cqzRByi9lSBN3O+jsgROByibLM0Qn0oo1mxOxz3h86k9aGJQwFs0yv2aqQpmMrPVQGfPD81MrL5xV2B9bfbfSaCEochhRoxDMFKsJa2uE45cNRkC76KmPyp7Ka1WJKdQaH3laSTmQYqND8MBvk3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UTh73njFETuT6UVFJtaFVQlYRIVzciGRI7UVfxwuATw=;
 b=NYPNbI6o47gKOeSwtBY8UtmlnYqUZ1RaEcnjgowgfvq6dCxsBdRPQ1IK+ekYY1OJHYBPrhTgpLgOY9fNxJV7BlC2iuw6Lj5ZcrngLtF8vsi+j6PGhcxpTaqZwIDDVPrnG8Fj8V6PFUikj/xDzmxj/Vi5+IbUx/ijDRDMPiU3C2h4H+Ib0jdYIRM/mFg9/QJjFX7HeY3G8kVdi1w6SBaaBqA5PBjlvsB5C7zUfmaflcY8Cef8C9BTSYHxmnM61gKL0WV69kSI4HhFDCiAN4QXTEv+5aX+ioyKz9C27uhtDkYB36h2rK6qg+qRSgz7C57U+PyE/JdrqBz/lBiQXWO0Mw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UTh73njFETuT6UVFJtaFVQlYRIVzciGRI7UVfxwuATw=;
 b=IMg2tQO/Ehv5zEEQ/jtT33b8CGLW2jkSQl+CBcFE1ZLqrYuReiZOkuWzEAp9HlnHohdp0wjbVl7Ntq9f6y2FeFTMwara20Vw8oUrxOLX/QjJPIJW+IShZ/f03l1m4wdr2KzWDw6cwwR4uUt8zcUFad2w9N95nCUfI/pewP62xqI=
Received: from BN9PR03CA0480.namprd03.prod.outlook.com (2603:10b6:408:139::35)
 by IA3PR12MB447718.namprd12.prod.outlook.com (2603:10b6:208:711::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 12:10:55 +0000
Received: from LV8PEPF0000005A.namprd02.prod.outlook.com
 (2603:10b6:408:139:cafe::ae) by BN9PR03CA0480.outlook.office365.com
 (2603:10b6:408:139::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 12:10:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 LV8PEPF0000005A.mail.protection.outlook.com (10.167.245.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 12:10:55 +0000
Received: from arun-X570-AORUS-ELITE-WIFI.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 06:10:53 -0600
From: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
To: <christian.koenig@amd.com>, <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, Arunpravin Paneer Selvam
 <Arunpravin.PaneerSelvam@amd.com>, <stable@vger.kernel.org>
Subject: [PATCH v2 3/3] drm/amdgpu: Don't free VRAM as cleared if its wipe
 predates a GPU reset
Date: Mon, 30 Nov 2026 17:40:48 +0530
Message-ID: <20261130121049.26541-3-Arunpravin.PaneerSelvam@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130121049.26541-1-Arunpravin.PaneerSelvam@amd.com>
References: <20261130121049.26541-1-Arunpravin.PaneerSelvam@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005A:EE_|IA3PR12MB447718:EE_
X-MS-Office365-Filtering-Correlation-Id: 507abbfb-e44b-4bb0-f2e4-08df4edafc75
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|261009223027099003|18002099003|22082099003|260925021311599003|260925021911599003|260925022911599003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: s3nJBJ092OlEvgqbl0c3jgzVVhEDqBsZ//6okoOd59shXenbMf1IIjvDuwIkO4ZjDT19H2RyeoecF6rTJPldrXpoaf0QKwF5vIdudeCDxrKaRSztnzIHkXp8GVK0Fq0WWmpkLL3oZvzQ5jf1uOGo8TwVnLvUfms/x7Ucuny0zV0bRg+qpSgV8+gChJJ+O9GdH61TKWYdLas3cn36N88sRd6IGu28jO2VSl8a0XStQ7s5as9fq8opmHmoJyxieyc7ws409Ad1/acwpcGggioHXH/fjflMBzUhCSt0RQ22GXtcK9ikYw2DKgghD4JTS9rWJWxzMyZY7L5p/PXPY1w61/M7EfKclMBPezIDcdx+H5DmFw0+rJWUOqfDdklcBDL+OCDWwd/wQm5z8buqZomNDgXHTGB0Bn3Z/Da7EpHOYxLyVl6mmQKE3bKdYYrpTEbdo+7lQ81Izn4a0QK0iqLUGfLheP2ugoWfKJ0RvkaTuc+lNmOgWKVjNsxPptX+OnrWm3P29FsvLiPit/5R1FtMrQkKuByuVutHfiOZbj0/eTM1X38SUoVR3xIl11LJTM7GwQeGXNfhbgE6MkrRapsPwHrnp8xc6ziUicDbdYL33zwTR5fmCvJgxQlmDW20hmBE1EKX+EqtMzGlSs3K0a2fwq+5yn+KDpf8uGEBryqTX8P4jJxuKcIZJjYr74Qy8MBToFKhINvrIF3KYCVhdzdsXg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(260925021311599003)(260925021911599003)(260925022911599003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /pRsTF4IvpHDeKQ8I59dL5PVpdLfSHNSw4K3xqKR2OoJgAxWq168zgAL2vV6d8+O+8F1n5MNspujB5AxDNMeDHemy2lu5b7ueRCmNiuERkVcEAzsu+RmcvqyLPEJc02MF3XKLMWAokScQ5eJXHWq99At6/OEFg7UGqK/Jkfqcz+Drwu5wNjIhveeHcqBl1wVborTQgi1xjwOx80IoasVnWdiUOMpjQbZXvTAkaFWFbg+vhjdaUDRJO73luMX7RApDgnblN2oA/GNMaJxdDS8hPmNTupcBANTBNd1lz10C7SxfGFITobEVPPvIwbBVRGE+OCx13Ug8wgOZx+Pi/2AGFIm7hxRyCLzkjx1THkMVE9roCM5apSg8muFekFT+oQYXtsMMYIZPOYyb6Yp6VEbFiL9YV8oUJzNikqcN7MHPoh5IYuU2jTxMRvxzW/VNbeI
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:10:55.4612 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 507abbfb-e44b-4bb0-f2e4-08df4edafc75
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF0000005A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB447718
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Blocks whose wipe was queued before a GPU reset are freed as cleared, but
the wipe may have been cancelled by the reset. Record the GPU reset
counter when queueing the wipe and drop the cleared state on free if it
changed.

v2:
- Split into multiple patches (Christian)
- Use gpu_reset_counter, set before job cancel and on any reset (Christian)

Fixes: a68c7eaa7a8f ("drm/amdgpu: Enable clear page functionality")
Cc: stable@vger.kernel.org
Signed-off-by: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_object.c   | 5 +++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c      | 4 +++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c | 3 +++
 drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h | 5 ++++-
 4 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
index d4651f2d437c..01d18e46aa1b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
@@ -1366,7 +1366,7 @@ void amdgpu_bo_release_notify(struct ttm_buffer_object *bo)
 	struct amdgpu_device *adev = amdgpu_ttm_adev(bo->bdev);
 	struct dma_fence *fence = NULL;
 	struct amdgpu_bo *abo;
-	int r;
+	int reset_counter, r;
 
 	if (!amdgpu_bo_is_amdgpu_bo(bo))
 		return;
@@ -1398,13 +1398,14 @@ void amdgpu_bo_release_notify(struct ttm_buffer_object *bo)
 	if (r)
 		goto out;
 
+	reset_counter = atomic_read(&adev->gpu_reset_counter);
 	r = amdgpu_ttm_clear_buffer(amdgpu_ttm_next_clear_entity(adev),
 				    abo, &bo->base._resv, &fence,
 				    false, AMDGPU_KERNEL_JOB_ID_CLEAR_ON_RELEASE);
 	if (WARN_ON(r))
 		goto out;
 
-	amdgpu_vram_mgr_set_cleared(bo->resource);
+	amdgpu_vram_mgr_set_cleared(bo->resource, reset_counter);
 	dma_resv_add_fence(&bo->base._resv, fence, DMA_RESV_USAGE_KERNEL);
 	dma_fence_put(fence);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index 346e7be57fd8..fa21e2db545a 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -435,13 +435,15 @@ static int amdgpu_move_blit(struct ttm_buffer_object *bo,
 	/* clear the space being freed */
 	if (old_mem->mem_type == TTM_PL_VRAM &&
 	    (abo->flags & AMDGPU_GEM_CREATE_VRAM_WIPE_ON_RELEASE)) {
+		int reset_counter = atomic_read(&adev->gpu_reset_counter);
 		struct dma_fence *wipe_fence = NULL;
+
 		r = amdgpu_ttm_clear_buffer(entity, abo, NULL, &wipe_fence,
 					    false, AMDGPU_KERNEL_JOB_ID_MOVE_BLIT);
 		if (r) {
 			goto error;
 		} else if (wipe_fence) {
-			amdgpu_vram_mgr_set_cleared(bo->resource);
+			amdgpu_vram_mgr_set_cleared(bo->resource, reset_counter);
 			dma_fence_put(fence);
 			fence = wipe_fence;
 		}
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c
index d947e048952d..0706224583ce 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c
@@ -666,6 +666,9 @@ static void amdgpu_vram_mgr_del(struct ttm_resource_manager *man,
 		vis_usage += amdgpu_vram_mgr_vis_size(adev, block);
 
 	amdgpu_vram_mgr_check_reset(adev, mgr);
+	if ((vres->flags & GPU_BUDDY_CLEARED) &&
+	    vres->clear_reset_counter != mgr->gpu_reset_counter)
+		vres->flags &= ~GPU_BUDDY_CLEARED;
 
 	gpu_buddy_free_list(mm, &vres->blocks, vres->flags);
 	amdgpu_vram_mgr_do_reserve(man);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h
index da1efd0e26a1..abd7bc1811fc 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h
@@ -59,6 +59,7 @@ struct amdgpu_vram_mgr_resource {
 	unsigned long flags;
 	struct list_head vres_node;
 	struct amdgpu_vres_task task;
+	int clear_reset_counter;
 };
 
 static inline u64 amdgpu_vram_mgr_block_start(struct gpu_buddy_block *block)
@@ -82,12 +83,14 @@ to_amdgpu_vram_mgr_resource(struct ttm_resource *res)
 	return container_of(res, struct amdgpu_vram_mgr_resource, base);
 }
 
-static inline void amdgpu_vram_mgr_set_cleared(struct ttm_resource *res)
+static inline void amdgpu_vram_mgr_set_cleared(struct ttm_resource *res,
+					       int reset_counter)
 {
 	struct amdgpu_vram_mgr_resource *ares = to_amdgpu_vram_mgr_resource(res);
 
 	WARN_ON(ares->flags & GPU_BUDDY_CLEARED);
 	ares->flags |= GPU_BUDDY_CLEARED;
+	ares->clear_reset_counter = reset_counter;
 }
 
 int amdgpu_vram_mgr_query_address_block_info(struct amdgpu_vram_mgr *mgr,
-- 
2.53.0

