Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673E6606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 20:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SyDrfMVi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03A6C10E470;
	Fri, 18 Dec 2026 20:26:14 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011023.outbound.protection.outlook.com
 [40.93.194.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 534E710E470
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 20:26:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jMlw6GUXFrpyl+09vv0DtDbadbHSniIQk0YShWc4wa2Cl6/lNOyMtN++zR5vU5p3JEiKhy8BR3JEAU7jFz4cMBmH+i5eL0Rl/Op/LJPg0lyky5qiZGIy5tPWeGEw/VWIoDo00SbMRRkJHgYzdnzEQNuscKF4onBpJlXyXfZXDft8gPOAblLe9BaEOc5Psl4NCPEFHA1S2Eh9MCJ8a3XeqxJozoqx34QwIocw0qwg8NZBdjlL94kJlk/cG4ypWD8LBpJOjqEjZDI3r0IZ/GwEsJYw3MFplm4KgDKiN7P8WCOXrqjmJXXlW7wM+Sq4EsiVUoZHgqgnevs/8MUsboiXIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kMkZhLtwVmyQe9i8SaR+Sk13Pj/BHchVRLq3qqtEl28=;
 b=JVnxzQvEaHwlLZwzazJGtJCRPjJLvMaSbYy6MllM4aJhW8IPEATSI3LR2WQTd7ur1Ymvcj1nSezzmgKMhTx3zzfpIWFYeI45ulKlyVWayiVrMLlDZc+A84oLaxMP7awIwMOd4pbuXRumZgOmls7OxkaxjxE4Q389nXOP3bmBqB01JjldnKyBAhKW2FZoHmn0tZvRGQaDNewzADS5LBjOL10SgxEfIigUstRr9rKCq1fX3tBMQfm/rUxFq1HfpaBiQz7i2ndyr84UPnyyuC5wa70vT4u7EnwAurASBbvuugttAIixJbS704iIt1CD6Q2CL/k5sqon0yDB8eghov/U+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kMkZhLtwVmyQe9i8SaR+Sk13Pj/BHchVRLq3qqtEl28=;
 b=SyDrfMViP9jSZ7DjeLlD1k99ebHsTGk/mt+O2+NaqRe5x5zNb2zx7irkvbRwQUHTimLP3zpV3arC2bPn2WIzFz69oFv7k5zsXWmsBNq+kb9XDM5ggi2s3dKGO6nXRgTnpssXzxEXzojy4ttgUA5MNvEqvPVUSMZ54wEnp9OiT9w=
Received: from BN9PR03CA0137.namprd03.prod.outlook.com (2603:10b6:408:fe::22)
 by DS4PR12MB999077.namprd12.prod.outlook.com (2603:10b6:8:2f9::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 20:26:04 +0000
Received: from LV8PEPF00000069.namprd03.prod.outlook.com
 (2603:10b6:408:fe:cafe::56) by BN9PR03CA0137.outlook.office365.com
 (2603:10b6:408:fe::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 20:26:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 LV8PEPF00000069.mail.protection.outlook.com (10.167.248.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 20:26:03 +0000
Received: from devkfd.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 14:26:03 -0600
From: Gang Ba <gang.ba@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Kent.Russell@amd.com>
Subject: [PATCH] drm/amdgpu: clear freed PTEs in restore path before queues
 resume
Date: Fri, 18 Dec 2026 15:25:45 -0500
Message-ID: <20261218202545.339059-1-gang.ba@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF00000069:EE_|DS4PR12MB999077:EE_
X-MS-Office365-Filtering-Correlation-Id: c9b55a85-62e4-4680-e7ee-08df5d452364
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|82310400026|36860700016|23010399003|56012099006|11063799006|18002099003|261026121527099003|261022075727099003|261028144727099003|261021123027099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: o+zSydU6ZTEfrdtlz7wq0n9x/QzbEwAve5BiRUq6/Y9b2CfpykULZk7thcTbhDwVNUPp0moJyouTZ6REBh0d4NE51X5a4gH0fMc7MxjzDVzl+2Cm69XrnQ+sHFWTgZQ0dmziXmI1HNUykFEwZfZkPWGNaumq1kawXUzqH7YZjbQvxkbAOg7kcmpEXPa9/HNleQP5B9R259nGxaY22vqVlbwhycSynFsz3FWADej0R0aERd58oU96OT4TeCg/5xOMJG9wetC0QyBSa+XzYRAVH2sGq9BTnR2TkzXQ52aArXjZBOdiy9u5eK7J/S8gZe+FA5P2P8AMFg57B8Cv9psZfkIFbKfSC3z1eCRJlDdJvCepK4jHY5YMOQxO0fENQIi+9aPrh4J3Rbmyy+Lq8urLJZghpNG4bVyosu40F4Lpt8DZ1OT32OIipNyhYmF9N7llxKgAY80cj15m+tyjSbx/jJU/QJM7btiAfCVeh+uFBvc0mGPDsoPiTKehN5wypyDhe8QvYWegqPj4+cS0kd07X5VFg95m9f2JPSk9kQlqR0omzQMgDsLIbjm+S+HREa2tvqPGL+wE+WiFa2HPeXz+Fbb01CHiSunfYbN/1FQiyQ1GvwCy3KXD6QfEb8aqQsSCDf5H9wgwxFLSGezzDBA6JqQo2EGgtphOdQ3V1+OmlPb1nPrxRXBUQ1ndMDy/JcGFC6A4dRESZ++B5m+sIPs5uw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(82310400026)(36860700016)(23010399003)(56012099006)(11063799006)(18002099003)(261026121527099003)(261022075727099003)(261028144727099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: x49Kola9ut2m20lQ2JEDuzGaC6K3DFrHvn5NzM1vg/ff1JJR0cyDuzA4eZNBFOvmPUMw3Kzg2GXxlX1mSXOLIhozvkme6hgFAfZEGdXJjcrKIm7N7Q3EZr4g2sa8mC3DsDJGDHJZmerb2cn/6XuKL+uy9Z1qpFtu9nuUk8KAiee9Azu/h/Jm8ha5GuLA5ZZjvEi1Zqs+k1GTsOS53oV3uy4owpToh3wHQUyRDXLKyQnzrF5lPoThY8EwFLvrO5UCtNXADFkuOP+UOlS0uHUaZkUyKBjMz3UjjWSQaI56iHvlbjrxRHd/5xxTLDQm0FlrU8tFB/YnfTmvOHBo7vPszujhiSGKTz+wOXQBvATOTJ+KnjItcc111wTm/HuxMLWBsBGNVOm1NgVqWtDLPrc8Y728JjGqLYhb7hs1WOBa+0qIQAig1cM7h5stQPD3FrUr
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 20:26:03.7396 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c9b55a85-62e4-4680-e7ee-08df5d452364
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF00000069.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB999077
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

When amdgpu_vm_ready() returns false, unmap and free operations skip
clearing page-table entries, adding mappings to vm->freed instead.
If a process sharing the VM is killed while compute queues continue
running, those queues could access freed memory through stale PTEs.

Fix by calling amdgpu_vm_clear_freed() in the restore paths BEFORE
any PTE writes occur:

- In amdgpu_amdkfd_gpuvm_restore_process_bos(): clear freed mappings
  before update_gpuvm_pte() to prevent clobbering reused VAs, and
  sync both the clear fence and TLB invalidation fence.

- In amdgpu_userq_vm_validate_and_restore_queue(): clear freed mappings
  before amdgpu_userq_bo_validate(), capture the fence, and wait on
  both it and vm->last_tlb_inv before resuming queues.

- In amdgpu_gem_object_close(): move eviction fence detach after
  amdgpu_vm_ready() check to keep queues stopped until PTEs are cleared.

Both restore paths check amdgpu_vm_ready() before calling clear_freed
to avoid deadlock on stopped scheduler entities.

Tested on MI48 with DKMS 7.3.0 - VA reuse and restore path work correctly.

Fixes: 10c382ec6c6d ("drm/amdkfd: Don't clear PT after process killed")
Signed-off-by: Gang Ba <gang.ba@amd.com>
Assisted-by: Claude:Sonnet-4-5
---
 .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 34 +++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c       | 10 ++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c     | 25 ++++++++++++++
 3 files changed, 67 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
index d99b446aa6e5..60054b1b1839 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -3090,6 +3090,40 @@ int amdgpu_amdkfd_gpuvm_restore_process_bos(void *info, struct dma_fence __rcu *
 		goto validate_map_fail;
 	}
 
+	/*
+	 * Clear any pending freed mappings BEFORE updating PTEs.
+	 * This prevents clobbering newly written PTEs if a VA is reused,
+	 * and ensures stale entries are cleared before queues resume.
+	 * Only clear if VM is ready to avoid deadlock on stopped entities.
+	 */
+	list_for_each_entry(peer_vm, &process_info->vm_list_head,
+			vm_list_node) {
+		struct amdgpu_device *adev = amdgpu_ttm_adev(
+			peer_vm->root.bo->tbo.bdev);
+		struct dma_fence *clear_fence = NULL;
+
+		if (!amdgpu_vm_ready(peer_vm))
+			continue;
+
+		ret = amdgpu_vm_clear_freed(adev, peer_vm, &clear_fence);
+		if (ret) {
+			dev_dbg(adev->dev,
+				"Memory eviction: clear freed failed, pid %8d. Try again.\n",
+				pid_nr(process_info->pid));
+			goto validate_map_fail;
+		}
+		if (clear_fence) {
+			ret = amdgpu_sync_fence(&sync_obj, clear_fence, GFP_KERNEL);
+			dma_fence_put(clear_fence);
+			if (ret)
+				goto validate_map_fail;
+		}
+		/* Also sync the TLB invalidation fence */
+		ret = amdgpu_sync_fence(&sync_obj, peer_vm->last_tlb_inv, GFP_KERNEL);
+		if (ret)
+			goto validate_map_fail;
+	}
+
 	/* Update mappings managed by KFD. */
 	list_for_each_entry(mem, &process_info->kfd_bo_list,
 			    validate_list) {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
index 67b2bba3d9e0..f0815ae8c994 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
@@ -356,8 +356,6 @@ static void amdgpu_gem_object_close(struct drm_gem_object *obj,
 	if (bo_va && --bo_va->ref_count)
 		goto out_unlock;
 
-	if (!amdgpu_vm_is_bo_always_valid(vm, bo))
-		amdgpu_evf_mgr_detach_fence(&fpriv->evf_mgr, bo);
 	if (!bo_va)
 		goto out_unlock;
 
@@ -366,6 +364,14 @@ static void amdgpu_gem_object_close(struct drm_gem_object *obj,
 	if (!amdgpu_vm_ready(vm))
 		goto out_unlock;
 
+	/*
+	 * Only detach the eviction fence after we know the VM is ready
+	 * and we can clear the page-table entries. Otherwise queues may
+	 * still access the freed memory through stale entries.
+	 */
+	if (!amdgpu_vm_is_bo_always_valid(vm, bo))
+		amdgpu_evf_mgr_detach_fence(&fpriv->evf_mgr, bo);
+
 	r = amdgpu_vm_clear_freed(adev, vm, &fence);
 	if (unlikely(r < 0) && !drm_dev_is_unplugged(adev_to_drm(adev)))
 		dev_err(adev->dev, "failed to clear page "
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 783459f1c841..191422b06481 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -1098,6 +1098,7 @@ static int
 amdgpu_userq_vm_validate_and_restore_queue(struct amdgpu_userq_mgr *uq_mgr)
 {
 	struct amdgpu_fpriv *fpriv = uq_mgr_to_fpriv(uq_mgr);
+	struct dma_fence *clear_fence = NULL;
 	bool invalidated = false, new_addition = false;
 	struct ttm_operation_ctx ctx = { true, false };
 	struct amdgpu_device *adev = uq_mgr->adev;
@@ -1144,6 +1145,20 @@ amdgpu_userq_vm_validate_and_restore_queue(struct amdgpu_userq_mgr *uq_mgr)
 		 */
 		amdgpu_vm_spm_update(adev, vm);
 
+		/*
+		 * Clear any pending freed mappings BEFORE updating PTEs.
+		 * This prevents clobbering newly written PTEs if a VA is reused.
+		 * Skip if VM is not ready to avoid deadlock on stopped entities.
+		 * Store the fence to wait on later before resuming queues.
+		 */
+		if (amdgpu_vm_ready(vm)) {
+			dma_fence_put(clear_fence);
+			clear_fence = NULL;
+			ret = amdgpu_vm_clear_freed(adev, vm, &clear_fence);
+			if (ret)
+				goto unlock_all;
+		}
+
 		/* This locks and validates the remaining evicted BOs */
 		ret = amdgpu_userq_bo_validate(adev, &exec, vm);
 		drm_exec_retry_on_contention(&exec);
@@ -1272,6 +1287,15 @@ amdgpu_userq_vm_validate_and_restore_queue(struct amdgpu_userq_mgr *uq_mgr)
 	dma_fence_wait(fpriv->prt_va->last_pt_update, false);
 	dma_fence_wait(vm->last_update, false);
 
+	/* Wait for PTE clear and TLB invalidation before resuming queues */
+	if (clear_fence) {
+		dma_fence_wait(clear_fence, false);
+		dma_fence_put(clear_fence);
+		clear_fence = NULL;
+	}
+	if (vm->last_tlb_inv)
+		dma_fence_wait(vm->last_tlb_inv, false);
+
 	xa_for_each(&uq_mgr->userq_xa, tmp_key, queue) {
 		bo = queue->wptr_obj.obj;
 		if (!bo) {
@@ -1301,6 +1325,7 @@ amdgpu_userq_vm_validate_and_restore_queue(struct amdgpu_userq_mgr *uq_mgr)
 unlock_all:
 	drm_exec_fini(&exec);
 free_ranges:
+	dma_fence_put(clear_fence);
 	xa_for_each(&xa, tmp_key, range) {
 		if (!range)
 			continue;
-- 
2.43.0

