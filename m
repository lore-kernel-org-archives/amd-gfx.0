Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C62606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 03:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wH1Xvv50
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E821D10E907;
	Wed, 16 Dec 2026 03:18:55 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012009.outbound.protection.outlook.com [52.101.43.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BCB3810E907
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 03:18:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AoHBQpin3+RJVxvGijLdMg8T4G7YthGcTnXkOsiEyzOXJN64rhZTFck3H5roXCxz4uKVnz2ZsDgL5pe9vnnjprvDdTo4PqCcLboHuhNRrE2jYsVHi7i4W0qn1Df+qb4LMI1Yqh4qKuFh/JwQMd2VTp52343Yf6G9Xw6/+2rXg3BSdMiiuxwBrENH/FnI8x307Q+yDeWAd5PrIBOe03CN4q7xyAltdaxfK1kYs/5srGPYyVEgLghWoih+btV44ZxxoF8Nc1lQLpjJjkHvy4syP7er4EvDEDOUE2TR/UrmRJIqAicJVp7rV3HJqIfuD+10KSd8ULVif1+BH+UXXqJ3Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XdU59ccUzIBIi/VrhrtFl8H+/TKBChiVpGexyRNusRM=;
 b=JjBFph5/VdfDNZ7kxr8P76DJ1HMnjJxKfBr0o8VdZ3I7N2wfml8Zpx1uEQG1Y3omXWQwa5HVEEenTSTi3EhPSgVnoEiAa+HBZGkacR+lG8zg5CBieJAyZGHCAzW5sNJhsEqhnB2S6h2PxE6usIZZSmf5kv9JqB1s4mwAuKjNEyrh4Bd52pC/6MgfsOav+TRJa7HP67woRLED02crJrabpAP7eSqj2A5WCEziHlIIv/kWouJdbpsCZcnqQSriuAIYxc9Jtf1KPL9saFjuw0c3+2oMsHRaF4NQTrvNAiYZvGqQwRSG4lnX04ovvFcvTqIeGjtYr0K/g8cnrb1ns5d7xg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XdU59ccUzIBIi/VrhrtFl8H+/TKBChiVpGexyRNusRM=;
 b=wH1Xvv505tVXHNSFd1RHYO83agJE4QCjRv7WjZfgSFxuBbLMJuB1yV2FXzTdwwG9R/23tswE/Xxk5U+C11PHAxjgYxe4uckw/uvUrtxttirJEkHgTEWDQgJf22UArGaXEaluBvYcG+szECXYTmFu99IXRTK14cf2etz5OcX4U2k=
Received: from CH3P221CA0026.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1e7::27)
 by CY8PR12MB7363.namprd12.prod.outlook.com (2603:10b6:930:51::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Wed, 16 Dec
 2026 03:18:45 +0000
Received: from DS2PEPF00007106.namprd05.prod.outlook.com
 (2603:10b6:610:1e7:cafe::9f) by CH3P221CA0026.outlook.office365.com
 (2603:10b6:610:1e7::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 03:18:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00007106.mail.protection.outlook.com (10.167.23.69) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 03:18:44 +0000
Received: from pyuan-Chachani-VN.amd.com (10.180.168.240) by
 satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 15 Dec 2026 21:18:41 -0600
From: Perry Yuan <perry.yuan@amd.com>
To: <Alexander.Deucher@amd.com>, <Christian.Koenig@amd.com>,
 <Yifan1.Zhang@amd.com>, <amd-gfx@lists.freedesktop.org>
CC: <perry.yuan@amd.com>
Subject: [PATCH] drm/amdkfd: optimize multi-GPU SVM map and unmap by batching
 fence waits
Date: Wed, 16 Dec 2026 11:18:34 +0800
Message-ID: <20261216031834.1188303-1-perry.yuan@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00007106:EE_|CY8PR12MB7363:EE_
X-MS-Office365-Filtering-Correlation-Id: 607fa63d-9a55-4600-313c-08df5b234ad0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|56012099006|11063799006|6133799003|261009223027099003|18002099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261021121427099003|261022105027099003|10067099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: m6yHB3PpU1PyqbrhaKu5ATzGc5kkZPH6QMN9RDboRZgPA27j/Kn+X+l/z9yYtkjy9lLpsnOFqBWHkh84G11UbO0W1jwoV+pUhicQbZA9dATHdFi/bf+Hy1ggPiAEfiR60SIFGXWqvTtmnzqrsoJICE3TzvXwe5BD7mhkIpCyYzRw3pYOC3WXfUHbtW4j4opUqtD36H5FTmmJ1eu9J7B7GjEjl3pqK40ve6Tg9SCEtNwOwJUYlIfH85JBDCY3HQ2Adm7LeorJOCR1Q5eFfWu7K28pTCnzGLrj9Hm6amJ89Wkuu2tQtkNANhBJk9UdkbKQx8brh9NFE68f1HebVg7DkP6EnI23mvwXkBsRIo/v8KYjXVA4U9gHIl+o1Qz2LxKR9PPJ0DLtQ6aqB0w6FtTIvjRxYpXw65MlpfY8mO51a/kXeqPsPkYcA4u4/mhOctlp6izNhuKS7SwrLk38KxFQVEGhfPlynMghus2Q1wXj9MrqD5ZaZqC7wyCNObBVarqGSc0v3+zpvICbrrVjTBMh22BM4oBaiItY7Ba4hOWSfZ9B2Up7a3GXqXWF0MUHclpKoxB4L5JFFHW4lJN9LeM/UzYNBaXx09ZA141W8zs8jtuP2cVvhDLGHoy/J1tminYdgXXcBKRS2XAqCVSHvuLO6T51xTU5hpGD8GcfBO+tCZ/XHWHLb1o6l7LpeAFN4O82TwcllBJNsCOzfqEQqJ9tEw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(6133799003)(261009223027099003)(18002099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022105027099003)(10067099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: sl+rS/DgDciVVt6IK7rW5VwEEna9EHHlgeSO9GPKV+Etoe6tMydSjGLox6Kz/fb1/KDguco2yLwziqzve+uaNG8RZ7I2/GmUTsB2RMFgFEQnlS31uuF/yxUxf9gruRUaAYc/7awKCGeyzUEGg/GqgFDCiwNbr6nKmLhij1PYiy55BulQve4PHDOlheEZLx2274qBCIeU72Pq+D9F/tKAyb8un2OcX2Yb/rvsBDlaCoCbOYWk/FgJ3MJgeMsQW7YFyMOAPYiUHUh2yzBMx49ZJG3zYC24579z3oDEIBWldBw7SzMlvvwtr3Kl20ykqHW+s5p10LF5vDk8h4R1A2Cb9nC5EwmiXW4YzAqNxbd/QShMKUVkxgMc2tnS8yF0TkS9nOxgPWvjlFqDiSCJ0n/XD/mE7q+ZdXoXi5oa5RUgdA5H2Bk3A8l9b4xxwbgPQ1gb
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:18:44.6212 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 607fa63d-9a55-4600-313c-08df5b234ad0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007106.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7363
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

svm_range_map_to_gpus() and svm_range_unmap_from_gpus() handle one GPU at
a time: submit the page table update, wait for its fence, flush the TLB,
then start with the next GPU. Each GPU has its own VM and updates its
page tables independently, so for a range that is mapped on several GPUs
the waits add up although the updates could run at the same time.

Submit the page table updates of all GPUs first, collect the fences in an
amdgpu_sync object and wait for them together, then flush the TLBs. The
TLB flush of a GPU still comes after its page table update has
completed. That order is required, because
amdgpu_vm_flush_compute_tlb() only flushes for completed updates.

If a fence cannot be added to the sync object, wait for it right away as
before. On an error, the GPUs that were already updated are still waited
for and flushed, as before.

Ranges that are mapped on a single GPU are not affected. When mapping,
only the callers that wait for the update are affected, which are the
restore worker and the attribute changes.

Map and unmap time of ranges that are mapped on 8 GPUs:

Map (us)
  GPUs     Size     Before      After    Saved
     8   64 KiB     595.71     418.88  +29.68%
     8    2 MiB     799.68     519.43  +35.05%
     8   32 MiB    3353.79    1751.97  +47.76%
     8  128 MiB   13508.31    8119.93  +39.89%
     8  256 MiB   27148.47   16511.06  +39.18%

Unmap (us)
  GPUs     Size     Before      After    Saved
     8   64 KiB     524.78     371.28  +29.25%
     8    2 MiB     566.09     434.73  +23.21%
     8   32 MiB    1838.40    1574.77  +14.34%
     8  128 MiB    6570.59    5739.62  +12.65%
     8  256 MiB   13282.81   11872.68  +10.62%

Signed-off-by: Perry Yuan <perry.yuan@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c | 90 +++++++++++++++++++++++-----
 1 file changed, 76 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index fe4e33e06a6a..e76a60e2ecaa 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -1494,19 +1494,67 @@ svm_range_unmap_from_gpu(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 	return ret == -EBUSY ? 0 : ret;
 }
 
+/*
+ * Remember the page table update fence of one GPU so that the updates of all
+ * GPUs can be waited for together. Wait right away if it cannot be tracked.
+ */
+static int
+svm_range_sync_pt_update(struct amdgpu_sync *sync, struct dma_fence *fence)
+{
+	int r = 0;
+
+	if (amdgpu_sync_fence(sync, fence, GFP_KERNEL))
+		r = dma_fence_wait(fence, false);
+	dma_fence_put(fence);
+
+	return r;
+}
+
+/*
+ * Wait for the page table updates collected in @sync, then flush the TLB of
+ * every GPU in @bitmap. The flush only covers updates that have completed.
+ */
+static int
+svm_range_wait_and_flush_tlbs(struct kfd_process *p, struct amdgpu_sync *sync,
+			      unsigned long *bitmap)
+{
+	struct kfd_process_device *pdd;
+	u32 gpuidx;
+	int r;
+
+	r = amdgpu_sync_wait(sync, false);
+	amdgpu_sync_free(sync);
+	if (r)
+		return r;
+
+	for_each_set_bit(gpuidx, bitmap, MAX_GPU_INSTANCE) {
+		pdd = kfd_process_device_from_gpuidx(p, gpuidx);
+		if (pdd)
+			kfd_flush_tlb(pdd);
+	}
+
+	return 0;
+}
+
 static int
 svm_range_unmap_from_gpus(struct svm_range *prange, unsigned long start,
 			  unsigned long last, unsigned long *bitmap_unmap,
 			  uint32_t trigger)
 {
+	DECLARE_BITMAP(bitmap_updated, MAX_GPU_INSTANCE);
 	struct kfd_process_device *pdd;
 	struct dma_fence *fence = NULL;
+	struct amdgpu_sync sync;
 	struct kfd_process *p;
 	uint32_t gpuidx;
-	int r = 0;
+	int r = 0, ret;
 
 	p = container_of(prange->svms, struct kfd_process, svms);
 
+	amdgpu_sync_create(&sync);
+	bitmap_zero(bitmap_updated, MAX_GPU_INSTANCE);
+
+	/* The GPUs update their page tables independently, submit them all */
 	for_each_set_bit(gpuidx, bitmap_unmap, MAX_GPU_INSTANCE) {
 		if (prange->start == start && prange->last == last) {
 			pr_debug("unmap svms 0x%p prange 0x%p from gpu_idx 0x%x\n",
@@ -1517,7 +1565,8 @@ svm_range_unmap_from_gpus(struct svm_range *prange, unsigned long start,
 		pdd = kfd_process_device_from_gpuidx(p, gpuidx);
 		if (!pdd) {
 			pr_debug("failed to find device idx %d\n", gpuidx);
-			return -EINVAL;
+			r = -EINVAL;
+			break;
 		}
 
 		kfd_smi_event_unmap_from_gpu(pdd->dev, p->lead_thread,
@@ -1530,16 +1579,18 @@ svm_range_unmap_from_gpus(struct svm_range *prange, unsigned long start,
 			break;
 
 		if (fence) {
-			r = dma_fence_wait(fence, false);
-			dma_fence_put(fence);
+			r = svm_range_sync_pt_update(&sync, fence);
 			fence = NULL;
 			if (r)
 				break;
 		}
-		kfd_flush_tlb(pdd);
+
+		__set_bit(gpuidx, bitmap_updated);
 	}
 
-	return r;
+	ret = svm_range_wait_and_flush_tlbs(p, &sync, bitmap_updated);
+
+	return r ? r : ret;
 }
 
 static int
@@ -1637,28 +1688,38 @@ svm_range_map_to_gpus(struct svm_range *prange, unsigned long offset,
 		      unsigned long npages, bool readonly,
 		      unsigned long *bitmap, bool wait, bool flush_tlb)
 {
+	DECLARE_BITMAP(bitmap_updated, MAX_GPU_INSTANCE);
 	struct kfd_process_device *pdd;
 	struct amdgpu_device *bo_adev = NULL;
 	struct kfd_process *p;
 	struct dma_fence *fence = NULL;
+	struct amdgpu_sync sync;
 	uint32_t gpuidx;
-	int r = 0;
+	int r = 0, ret;
 
 	if (prange->svm_bo && prange->ttm_res)
 		bo_adev = prange->svm_bo->node->adev;
 
+	amdgpu_sync_create(&sync);
+	bitmap_zero(bitmap_updated, MAX_GPU_INSTANCE);
+
 	p = container_of(prange->svms, struct kfd_process, svms);
+
+	/* The GPUs update their page tables independently, submit them all */
 	for_each_set_bit(gpuidx, bitmap, MAX_GPU_INSTANCE) {
 		pr_debug("mapping to gpu idx 0x%x\n", gpuidx);
 		pdd = kfd_process_device_from_gpuidx(p, gpuidx);
 		if (!pdd) {
 			pr_debug("failed to find device idx %d\n", gpuidx);
-			return -EINVAL;
+			r = -EINVAL;
+			break;
 		}
 
 		pdd = kfd_bind_process_to_device(pdd->dev, p);
-		if (IS_ERR(pdd))
-			return -EINVAL;
+		if (IS_ERR(pdd)) {
+			r = -EINVAL;
+			break;
+		}
 
 		if (bo_adev && pdd->dev->adev != bo_adev &&
 		    !amdgpu_xgmi_same_hive(pdd->dev->adev, bo_adev)) {
@@ -1676,8 +1737,7 @@ svm_range_map_to_gpus(struct svm_range *prange, unsigned long offset,
 			break;
 
 		if (fence) {
-			r = dma_fence_wait(fence, false);
-			dma_fence_put(fence);
+			r = svm_range_sync_pt_update(&sync, fence);
 			fence = NULL;
 			if (r) {
 				pr_debug("failed %d to dma fence wait\n", r);
@@ -1685,10 +1745,12 @@ svm_range_map_to_gpus(struct svm_range *prange, unsigned long offset,
 			}
 		}
 
-		kfd_flush_tlb(pdd);
+		__set_bit(gpuidx, bitmap_updated);
 	}
 
-	return r;
+	ret = svm_range_wait_and_flush_tlbs(p, &sync, bitmap_updated);
+
+	return r ? r : ret;
 }
 
 struct svm_validate_context {
-- 
2.34.1

