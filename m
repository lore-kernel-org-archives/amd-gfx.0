Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD70606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 14:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=c7R39NWr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C35B10E71D;
	Fri, 18 Dec 2026 14:49:22 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013061.outbound.protection.outlook.com
 [40.93.196.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0CAB910E71D
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 14:49:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DaKC209DTQpWp0I9EZTW0BXxlK4IBoaNXczP0IxfTlL1MorNvYlG6AVqgRGrpkFeWe/rh4oNuB9n5y4UEOF+FeGvHCzoyejiRq8OQ2i0fm3QoADUg8LrmxtrHAj1vVbECmwHc6OhXobWHHanDd0wrarBXXPthJV0vUkKLuhoZ9FxdVgIQ0dQimzxcP82Xueyk60vu024jLb2Av1KDT6Orzf4nBmAh3SX1WI/D8VrT7cddbZP8LNFoR7BX+WiwiKzvhONUy3PjczKw4t88e+OHaH4vS80+OdpmcaKmJq3GvT5Ub/dgGjb81mbHxwMneJaKfD5KRBX1PAQ1kcoGDbWjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nejEba0zOJTfpr/m0KMeF1HwuGwD+g7vGEWdSbgPhzM=;
 b=CMleGPfAaKPVFkdauBd5njEhXIq7OG0xHjPbdeA5yJyxXV8kOpuZA1wYeOGC9+8lBeBWevDQ7dHXtTLnU04W/Mgb2ll1KV0BFbhfwHxki2q2dGZpVsaIdKtoghyugwasCif1FgCAnw53LVOwjZC2wkH14Ag8GDxAi2ewQpLbhcMDf1ISm2V6tQ8Tfgw8RBtJvIuFvL24E0m35BcbDSfw+y3EbFIlzca2Qw/YmcNDGqbvPcRUvt4uR4gtth+vKNWQ/of7K6NiNiQYibSpGBpCf1nAIAPNn9na98fqe+8IppaLZZ1ILUBOKOCz9zTPohGmRH3cKtjfgIAff0/WnwX/3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nejEba0zOJTfpr/m0KMeF1HwuGwD+g7vGEWdSbgPhzM=;
 b=c7R39NWrKZqqcyorx6PtlP4SD8VUMKTk+/aeg6rVwgoyOyVSJZjmj1l3HNPGSMx0C+y/5axT6c1+EAmfdFGdxNL1bi5GQnh3JmWKtYUsK9oMuqb82eb6wKqHWvsjbJcH+KOW9rCd6A21h2yjxjV2MrW289RPXXcvVOIuUs/Amas=
Received: from PH7PR02CA0027.namprd02.prod.outlook.com (2603:10b6:510:33d::16)
 by DS0PR12MB7534.namprd12.prod.outlook.com (2603:10b6:8:139::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 14:49:07 +0000
Received: from BY1PEPF000264B2.namprd02.prod.outlook.com
 (2603:10b6:510:33d:cafe::a0) by PH7PR02CA0027.outlook.office365.com
 (2603:10b6:510:33d::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 14:49:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BY1PEPF000264B2.mail.protection.outlook.com (10.167.242.118) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 14:49:06 +0000
Received: from 0yonsun-linux-dev.amd.com (10.180.168.240) by
 satlexmb10.amd.com (10.181.42.219) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 18 Dec 2026 08:49:05 -0600
From: Yongqiang Sun <Yongqiang.Sun@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, Yongqiang Sun <Yongqiang.Sun@amd.com>
Subject: [PATCH] drm/amdgpu: clear userptr PTEs when KFD and gfx BOs are
 invalidated
Date: Fri, 18 Dec 2026 09:48:41 -0500
Message-ID: <20261218144841.1514721-1-Yongqiang.Sun@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF000264B2:EE_|DS0PR12MB7534:EE_
X-MS-Office365-Filtering-Correlation-Id: 3da481cf-4646-4ab8-c260-08df5d1610f8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|18002099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261026140227099003|261022075727099003|261022105027099003|261028144727099003|261026121527099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: i5481cZ04/zE1eAc16j21uwjTrrCA5iGjNWt9V5bEgSHTEYx0oU4SyvXq0LGeGXlb10gkL7O/Ygofjvz5i2MUKQR5OjgwURe6FZOIUUjQ0/wqMe5L5jcQf9Yjn1BCHsP9cMF17VFeVk4xGqY09/99Zg5Ty34X0t2TyNy1z6aRMB5BDXW4iDZGdayKMJPB3b/nmSmkvXe0iW4xnqx2n3333lXWvKeG2SlGruD/q4xQ6MG4PWzvuOPTQHxvN2kYzSjy2uq/EKHgBsWgHIFqXxarMiLzz8YGrsuwoKWiMuA7vyAIgkGI/NJK498JgC0/fM5D8/7EzwrAruLvjf7Rc385LA8nWPnoRAaFXp7hUr8buOAleNS4dbezKMtJXLGfFrBeJq+hhdY5OCSqnzpJ8U5MKziHk2vbz4qLqpkomyN2BNY0DJs3IsXDw4GalBy0gRjtyg6+/aBF3wm0jLkucr3Lboeuy9wQrlExsqj+mFH1Xa/H0WUYPzWfSZNtc8hQXvjFLRco3MKzmIJ+y1bbRku2PaQ4d2LovDl6/xzdZZUA8Yg2OM5ndBkS3Jxfn9ZZ/4WrdsyzcFdYHfXZ39PuaKSMIj0lDNcK5HrPAdis8MZtGcY7czrXhlM1tG4JltgrsilSCx1iG+L+ozJ4/uhWbKBfbnUmImwM3GWCopX8iUIcN28YsqGnH/IM8uwicKKyydO0vDIuibSpbe/rEq+b0UFug==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026121527099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: iMbuYfbxYYCA2muZj8vjS29MVmuUZa+5pollTmuxOR7zKqb8NUeMyPzZ+L0Nx6+U3whEDZLZxb21UBQoCxQPTJmw/Raj+F7d0DVMkso63ppnYZiOfHWmE9PrwhW5SHmPqKNuZkTDeMPoODAzBvGcaNMQCQ2350QkQsEqDBnQpZptl2ymvL0eWSF6MYcJar5LbjJ/fE308PenWhRIaO0sofIoT2G8gyTwCEFJaG8OiIZ1WMKb0Qo0InuBoVRrDWi9U8UMkXBSu/qhM1+RN7p63p7AhMPWk57p8EuwPn/hvm9GZjvQ+nWMw66HrUJBr3k1AwRx2QtaC57RzqePoT9mUqzA8lXDl1cCAAfq+MUkaYRfkr+9RbgHTPYPiQQV0epz4SH48Lj0JAsuWyWWJ4Oy5ihBylxP3SugdnheRav5lsN6uGbTJ7os/tvLGcwI1Z8Q
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:49:06.4016 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3da481cf-4646-4ab8-c260-08df5d1610f8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF000264B2.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7534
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The gfx and KFD userptr MMU notifiers were separate callbacks. The KFD
callback only evicted the process's queues and never marked the BO's
mappings in the VM. The GPU PTEs for the old pages therefore stayed
valid, so a later command submission on the same VM could still write
through them after the pages were moved or freed.

Merge the two callbacks into amdgpu_hmm_invalidate(). For a KFD BO it
still evicts the queues. For every BO it marks the BO's mappings as
moved with amdgpu_vm_bo_invalidate(), so the next command submission
clears the PTEs in amdgpu_vm_handle_moved().

For a gfx BO, wait for the BOOKKEEP fences on the VM root reservation,
skipping KFD eviction fences, so that jobs already in flight finish
before the notifier returns. Waiting on a KFD eviction fence would evict
the process's queues again.

Signed-off-by: Yongqiang Sun <Yongqiang.Sun@amd.com>
---
 .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  |  4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c       | 89 +++++++++----------
 2 files changed, 46 insertions(+), 47 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
index d99b446aa6e59..22e6d7f67b870 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -1892,8 +1892,10 @@ int amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu(
 	}
 	bo->kfd_bo = *mem;
 	(*mem)->bo = bo;
-	if (user_addr)
+	if (user_addr) {
 		bo->flags |= AMDGPU_AMDKFD_CREATE_USERPTR_BO;
+		bo->parent = amdgpu_bo_ref(avm->root.bo);
+	}
 
 	(*mem)->va = va;
 	(*mem)->domain = domain;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
index 4452e6705b9ae..8eb9369a0cb83 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
@@ -52,70 +52,72 @@
 #include "amdgpu_hmm.h"
 
 /**
- * amdgpu_hmm_invalidate_gfx - callback to notify about mm change
+ * amdgpu_hmm_wait_resv - wait for all users of a reservation object
  *
- * @mni: the range (mm) is about to update
- * @range: details on the invalidation
- * @cur_seq: Value to pass to mmu_interval_set_seq()
+ * @resv: reservation object
  *
- * Block for operations on BOs to finish and mark pages as accessed and
- * potentially dirty.
+ * Wait for every fence on @resv except the KFD eviction fences. Waiting for
+ * those would trigger an eviction of the KFD queues.
  */
-static bool amdgpu_hmm_invalidate_gfx(struct mmu_interval_notifier *mni,
-				      const struct mmu_notifier_range *range,
-				      unsigned long cur_seq)
+static void amdgpu_hmm_wait_resv(struct dma_resv *resv)
 {
-	struct amdgpu_bo *bo = container_of(mni, struct amdgpu_bo, notifier);
-	struct amdgpu_device *adev = amdgpu_ttm_adev(bo->tbo.bdev);
-	long r;
+	struct dma_resv_iter cursor;
+	struct dma_fence *fence;
 
-	if (!mmu_notifier_range_blockable(range))
-		return false;
+	dma_resv_iter_begin(&cursor, resv, DMA_RESV_USAGE_BOOKKEEP);
 
-	mutex_lock(&adev->notifier_lock);
-
-	mmu_interval_set_seq(mni, cur_seq);
+	dma_resv_for_each_fence_unlocked(&cursor, fence) {
+		/* Skip KFD eviction fences: waiting on one triggers an eviction
+		 * of the process's KFD queues, which must not happen here.
+		 */
+		if (to_amdgpu_amdkfd_fence(fence))
+			continue;
 
-	amdgpu_vm_bo_invalidate(bo, false);
-	r = dma_resv_wait_timeout(bo->parent->tbo.base.resv,
-				  DMA_RESV_USAGE_BOOKKEEP, false,
-				  MAX_SCHEDULE_TIMEOUT);
-	mutex_unlock(&adev->notifier_lock);
-	if (r <= 0)
-		DRM_ERROR("(%ld) failed to wait for user bo\n", r);
-	return true;
+		dma_fence_wait(fence, false);
+	}
+	dma_resv_iter_end(&cursor);
 }
 
-static const struct mmu_interval_notifier_ops amdgpu_hmm_gfx_ops = {
-	.invalidate = amdgpu_hmm_invalidate_gfx,
-};
-
 /**
- * amdgpu_hmm_invalidate_hsa - callback to notify about mm change
+ * amdgpu_hmm_invalidate - callback to notify about mm change
  *
  * @mni: the range (mm) is about to update
  * @range: details on the invalidation
  * @cur_seq: Value to pass to mmu_interval_set_seq()
  *
- * We temporarily evict the BO attached to this range. This necessitates
- * evicting all user-mode queues of the process.
+ * For a KFD BO we temporarily evict the BO attached to this range. This
+ * necessitates evicting all user-mode queues of the process.
+ *
+ * Block for operations on the BO to finish.
  */
-static bool amdgpu_hmm_invalidate_hsa(struct mmu_interval_notifier *mni,
-				      const struct mmu_notifier_range *range,
-				      unsigned long cur_seq)
+static bool amdgpu_hmm_invalidate(struct mmu_interval_notifier *mni,
+				  const struct mmu_notifier_range *range,
+				  unsigned long cur_seq)
 {
 	struct amdgpu_bo *bo = container_of(mni, struct amdgpu_bo, notifier);
+	struct amdgpu_device *adev = amdgpu_ttm_adev(bo->tbo.bdev);
 
 	if (!mmu_notifier_range_blockable(range))
 		return false;
 
-	amdgpu_amdkfd_evict_userptr(mni, cur_seq, bo->kfd_bo);
+	if (bo->kfd_bo)
+		amdgpu_amdkfd_evict_userptr(mni, cur_seq, bo->kfd_bo);
+
+	mutex_lock(&adev->notifier_lock);
+
+	mmu_interval_set_seq(mni, cur_seq);
+
+	amdgpu_vm_bo_invalidate(bo, false);
+
+	amdgpu_hmm_wait_resv(bo->parent->tbo.base.resv);
+
+	mutex_unlock(&adev->notifier_lock);
 
 	return true;
 }
 
-static const struct mmu_interval_notifier_ops amdgpu_hmm_hsa_ops = {
-	.invalidate = amdgpu_hmm_invalidate_hsa,
+static const struct mmu_interval_notifier_ops amdgpu_hmm_ops = {
+	.invalidate = amdgpu_hmm_invalidate,
 };
 
 /**
@@ -131,14 +133,9 @@ int amdgpu_hmm_register(struct amdgpu_bo *bo, unsigned long addr)
 {
 	int r;
 
-	if (bo->kfd_bo)
-		r = mmu_interval_notifier_insert(&bo->notifier, current->mm,
-						    addr, amdgpu_bo_size(bo),
-						    &amdgpu_hmm_hsa_ops);
-	else
-		r = mmu_interval_notifier_insert(&bo->notifier, current->mm, addr,
-							amdgpu_bo_size(bo),
-							&amdgpu_hmm_gfx_ops);
+	r = mmu_interval_notifier_insert(&bo->notifier, current->mm,
+					 addr, amdgpu_bo_size(bo),
+					 &amdgpu_hmm_ops);
 	if (r)
 		/*
 		 * Make sure amdgpu_hmm_unregister() doesn't call
-- 
2.43.0

