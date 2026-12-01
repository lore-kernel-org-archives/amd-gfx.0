Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB44606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 09:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OyUNoNeu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3198A10E23C;
	Tue,  1 Dec 2026 09:01:04 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010052.outbound.protection.outlook.com [52.101.56.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A002610E23C
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 09:00:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zti8JmtvzNB2RtZY5/G2ffNHapN3b5ecCfzrc5BakZx5nogofSToLhZIkJRvYuOkVW0WxmXmQae1m1sRILx6asP+KuGLCQ/LF+kA+ru/cQQsvMejqwNA5tDXThTf41ndZ7MiQ3J4abza74DmS/YYv76sIKdLDbLaneiR/fnl14EbGzqH6UHwPa3+8XbgjzQj1IvIcuGQGczdFAQRPStWd7VZ3z2/F20f8AWUyWeEmkVEufKXEQOgKWfNjVn/9GyxHWoA4KBCV/T7GweKE9ristas3G9pHqx0GT6qnYHnnE10q01QXTgotgV1NQy96e+ECIEeUmKzb0J5RdRwX5rS6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9/LK+ufX3okrazsCLgxzhlGY7RLwpeXNturZ8XzhCW8=;
 b=n3LFZi6GGAms8M1lJoaAtEyEmxusdiWVzFeQl7O7SdMzxkyIYYyROquJBOc+oGbnSFSwXOTgoxmdkdEQ/IoVRvv2khSvxvtB+1wVh5Nj+M3hTgZ9f58MZKT95AGrWv18rKF25zk2M+jdZ9AssCfp1ibWtXAgKfOVSWxbkA5Qv5+2d2j4ZZQjOw/P2Re2kc4Bon4JcoyDPkqIHl1j9h5DuDSlAQBb31o3pWRUwcDFbJiQGYqXEoFpAszZV3P3osAbbxFULcZmKHNXW7wZBA9fsf9P3q4k+8daSEb1F81vKZMELYeYbjX4pRPaIgE7qTYqpu224O6Qd/zrp7ElvjazqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9/LK+ufX3okrazsCLgxzhlGY7RLwpeXNturZ8XzhCW8=;
 b=OyUNoNeusJWb6ooJ+KqmPojki6T1yOX8lKiceVsgiXaPRQoIz91W/wAmabVM4vh0mYjN3m9c2n+aTwJx/XNE+rCqGWu/UkMavGR+CH1iG+7kKhT/7DYujTs155ob6v/3PgRXPwjZ4zth+6clhB3slJ0Hu4pQcpQXUU88Sk7wdDQ=
Received: from BY5PR03CA0012.namprd03.prod.outlook.com (2603:10b6:a03:1e0::22)
 by SJ0PR12MB6854.namprd12.prod.outlook.com (2603:10b6:a03:47c::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 09:00:55 +0000
Received: from SJ1PEPF000037A4.namprd04.prod.outlook.com
 (2603:10b6:a03:1e0:cafe::86) by BY5PR03CA0012.outlook.office365.com
 (2603:10b6:a03:1e0::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 09:00:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF000037A4.mail.protection.outlook.com (10.167.244.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 09:00:54 +0000
Received: from pyuan-Chachani-VN.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 03:00:49 -0600
From: Perry Yuan <perry.yuan@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Christian.Koenig@amd.com>,
 <Yifan1.Zhang@amd.com>, <perry.yuan@amd.com>
Subject: [PATCH 3/3] drm/ttm: Narrow the eviction lock scope when adding move
 fences
Date: Tue, 1 Dec 2026 17:00:28 +0800
Message-ID: <20261201090028.86494-3-perry.yuan@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201090028.86494-1-perry.yuan@amd.com>
References: <20261201090028.86494-1-perry.yuan@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037A4:EE_|SJ0PR12MB6854:EE_
X-MS-Office365-Filtering-Correlation-Id: ae424c9e-8202-4a7d-efb7-08df4f899b62
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|261009223027099003|261009221227099003|22082099003|18002099003|10067099003|56012099006|261102130727099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: WAHHQIvvcQJlMsa+y8n0TK0uN0k/bF8FDiZXVHfQs9KNTSTcsf7tUyygUQJ1IRsbC+grR0X3OtRQWkkUQUUIWcala1iERwNQ3N7kZC64hpf+FavGOZV2XS+XbyfH73T5WWjpv7MtetxTdg9k5XAef3yV/Nu7xVz4id7x/yU4AudH77Ezqju0u9N0GMPGckRSjWeyXp2VtdXCKJTetIkfd4TafF11UOIAmzsK0PXqZGZ+nfhLvQuRrC0khhB4yX9xRafbTzJzfs7uXAe6IamsymS/ixBJArgODX/sTKitJIRjAJqdwVMGFd7NZMLptmDoQRe0KDYhyewR30BNoyi5ElydBsGk6O83fzCt4wrmj4K6dt7tuNx1158qyo0ljJcyTRpsH/Era4C316IMmgZ6u8u/8nmPFRkMkuXbS01CVOKUVCyBx/Azk606y4g7FbMBxn81W4cooetsZXSdLECYeCyRCBjVyJPrF93UV/M/umHLrGvMJBpCHwM6Z0r3FipdxtukeV0EjH61f7eqcjUZvJ1IFVU1qdMc6EB4LU8Fs816KIvUfB9fx1R4nOfN3u1nwycGkaMh+e+vwq84iEHzgLZu6sfgUiVk7nDXcB7YT19DErNx3Q2ruhNl+29qKyGaAK7sE/tzQvLjDMTgoIBZbPR3Ob8sAMeJAzb9vU479Tl+gU+jwAiLTYuiPmkr4UYDFxSNh3vX4eBi3NLmP2/ZHQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(261009221227099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102130727099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261102123227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: HtGyI3hTILitjTkc+KdJaWJseO1cj0FGRGdzTqtP6a0bSHjYI5HiYsXp4HhoU6boYAUN4U7Mh+3AA2VEU3ArR9HA8rSibTk4/sJ9cvsFviMohxrjH3IuoocRmsJI78oqfhmkAfLVkk0zRF0k64AYoD9lHgvhS/EECfJkdbE8Me6wtGERL/Xv2b6lNquvxPSnzAl7QiKad84C9A2yk4pxrtAuKF28yt52MPKb1SWaKSXCl3NWv3ugJAmMrEg7Afptx8nWArq/UNc6SMFfJlv7k0Oc5BM7vGUw75cGpgkl07AE/zIb9XJBNHJ5zXXYsPw+3Mu3QwwkPmB5beuuFOF15n4DGpVmf/CQWYIjDsEmIWF/xGrLzv0sHighuCwwLSe6oarxBTazxOnlmmiMAGWxch3Ui4N+C4KPor1LOiWaLRaRbUBlwgQ5kGhfwQpA0Oc+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:00:54.4694 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ae424c9e-8202-4a7d-efb7-08df4f899b62
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037A4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6854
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

The resource manager's eviction_lock protects its eviction_fences array.
When attaching those fences to a BO, TTM also holds eviction_lock while
dma_resv_add_fence() scans the BO's reservation list for an entry to
replace. That list is protected by the reservation lock, not by the
manager lock.

Take references to pending fences under eviction_lock and add them to
the reservation object after dropping it. This keeps the list scan out
of the critical section shared with other allocators using the same
manager. Skip completed fences, which are no longer dependencies, and
keep returning -EBUSY for a pending fence in the no-wait path.

Signed-off-by: Perry Yuan <perry.yuan@amd.com>
---
 drivers/gpu/drm/ttm/ttm_bo.c | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/ttm/ttm_bo.c b/drivers/gpu/drm/ttm/ttm_bo.c
index ef56c18ded1b..45adcd2678a3 100644
--- a/drivers/gpu/drm/ttm/ttm_bo.c
+++ b/drivers/gpu/drm/ttm/ttm_bo.c
@@ -909,33 +909,38 @@ void ttm_bo_unpin(struct ttm_buffer_object *bo)
 EXPORT_SYMBOL(ttm_bo_unpin);
 
 /*
- * Add the pipelined eviction fencesto the BO as kernel dependency and reserve new
- * fence slots.
+ * Add pending eviction fences to the BO as kernel dependencies and reserve
+ * new fence slots.
  */
 static int ttm_bo_add_pipelined_eviction_fences(struct ttm_buffer_object *bo,
 						struct ttm_resource_manager *man,
 						bool no_wait_gpu)
 {
+	struct dma_fence *fences[TTM_NUM_MOVE_FENCES];
 	struct dma_fence *fence;
-	int i;
+	int i, count = 0;
 
 	spin_lock(&man->eviction_lock);
 	for (i = 0; i < TTM_NUM_MOVE_FENCES; i++) {
 		fence = man->eviction_fences[i];
-		if (!fence)
+		if (!fence || dma_fence_is_signaled(fence))
 			continue;
 
 		if (no_wait_gpu) {
-			if (!dma_fence_is_signaled(fence)) {
-				spin_unlock(&man->eviction_lock);
-				return -EBUSY;
-			}
-		} else {
-			dma_resv_add_fence(bo->base.resv, fence, DMA_RESV_USAGE_KERNEL);
+			spin_unlock(&man->eviction_lock);
+			return -EBUSY;
 		}
+
+		/* The manager may replace this fence once we drop the lock. */
+		fences[count++] = dma_fence_get(fence);
 	}
 	spin_unlock(&man->eviction_lock);
 
+	for (i = 0; i < count; i++) {
+		dma_resv_add_fence(bo->base.resv, fences[i], DMA_RESV_USAGE_KERNEL);
+		dma_fence_put(fences[i]);
+	}
+
 	/* TODO: this call should be removed. */
 	return dma_resv_reserve_fences(bo->base.resv, 1);
 }
-- 
2.34.1

