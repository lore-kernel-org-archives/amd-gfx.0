Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB2A606A6A3
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 19:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JsEsgD3V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 50E5210E62E;
	Thu, 17 Dec 2026 19:14:49 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010012.outbound.protection.outlook.com [52.101.46.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD62010E62E
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 19:14:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Op3koeKPy5hMgJBxwVUgv3YFfOxY9YxkDwOCKWYdAOiW26Kn8ZZYyqFj9jvAkJ10Rd0+NRz5WKtYnIgbob0yuUrtg2XL5aCpNfeA2+YHsiSY0IHSXePAimZoXIVWbaU/mBo3Y9gWEgS8v0EV9ZE9308nfTUFG5jcaE4PsijmntlCHn3VAQcVPld0nb0o6yRJ6x9PZXX9IPNPwDmymavMImVfSG5d6sIo2JgXvEEX2usTWkJjkIga+5oMbqwlNPTbLwhBLZ0hl205CDj6GlTlSpoXiq0KOK4eiDEO3dVW1iZ87a0UoqSdzDu7UywrJ7qYJGUzB/Wn1MqNqTwG7pFklw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DKyLt+pC3RICB2dOA/XUhm69609KkJrxNkczBujCQQ4=;
 b=G1NHo7zUn4MtsxDxqWzM8ZCf2gKyjdAhtaqfeURdn/4wD+Kdu1Dk6x4q7jT12l4y7rUzk6VQft7xFBMXFIcDYTBZZO1R3xs2R8JmtxoDPsIIrU960GMAPvABmEl57CvBI4Ah6iQJNUk3D/5mnlvKxa75QkP2dyRtGhljRbz6NvAQsRz5jNxdgHphc6SAa4YfHmnjWJzJHQNAL8WSI7K+ibO6/Tm+J5yQLkExZS8q49yfmY7WRLhyLJTyroYA8fpivD44mWSBogjddUSEsxWLQtogiuVxtm9hMFmtW27xaBiCpJwmu3Fow+EMuyQEVNZt8Pk2PMoMAcDKaO0R4Sbiyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DKyLt+pC3RICB2dOA/XUhm69609KkJrxNkczBujCQQ4=;
 b=JsEsgD3Vncn4EhD+NXPQO5zXZmFde+oug/V7PxpqS+0XRmHJMwBcryJG92uz6Eg/9t/JvyZYHWK5GZ5s8ZxmL78PgTXoj1CAFy38dYZKZ3aVyhb2zCBGLUl+B4E1RXuMuNlICs/7oQQIWk1bszPFBJvkbipofCnRYkXUyME5f1o=
Received: from CH0PR13CA0002.namprd13.prod.outlook.com (2603:10b6:610:b1::7)
 by CH8PR12MB9741.namprd12.prod.outlook.com (2603:10b6:610:27a::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Thu, 17 Dec
 2026 19:14:38 +0000
Received: from DSM2EPF00000011.namprd02.prod.outlook.com
 (2603:10b6:610:b1:cafe::10) by CH0PR13CA0002.outlook.office365.com
 (2603:10b6:610:b1::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Thu, 17
 Dec 2026 19:14:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DSM2EPF00000011.mail.protection.outlook.com (10.167.23.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 19:14:37 +0000
Received: from devkfd.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 13:14:37 -0600
From: Gang Ba <gang.ba@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Kent.Russell@amd.com>
Subject: [PATCH] drm/amdgpu: clear freed PTEs in restore path before queues
 resume
Date: Thu, 17 Dec 2026 14:14:31 -0500
Message-ID: <20261217191431.102360-1-gang.ba@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF00000011:EE_|CH8PR12MB9741:EE_
X-MS-Office365-Filtering-Correlation-Id: d92c5bf6-1aec-4e96-b7e6-08df5c71fe7e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|82310400026|23010399003|376014|18002099003|261021123027099003|10067099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261026121527099003|261022075727099003|261028144727099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: twLnIakZyTdysxg3txQLb2BuRqQaapLGNQHsiotI84gIvQkIMgEQvULG9iLAwu2cFllZUfRnmp6v+sPg1c8DtPCFvkaEnlN9+FwIwg65FCdHhhXyiMiQhQU2qcILtaQr4bl6QlEgjbLzV8aabhEaDhKdLgL+BhLTxw0g8rJuGnaB/ETzJNBt6UBgWHaz1n+LhF/rhdGb7VMbhL4GzvZGo0NjMaPr/G6Xcs2YuG9B2yKasx3ZwmqKUbm8LS58m/RpfBwtSmiGCeUJj1gOFUS+nTQ1cq1HRfxAUTQ80136cQIWo36osVjU87rHwoiVM6/+LByreWbY8B0D4M2KvcAoyvgeFTysbknQIvWkCTXx1PcBmSFh5ND/bdj7zbQoemYEeD1o1hq2FsOB2zu9k5eqP5Dd32F2+t6Y1uWMkHiesapq9pDf0Y5dZSYoMLtu5EZ49tEduOJT4HKzUtN/3ne4ENhwkBMvlW5/weT1lPNs7Bblq8Dzqm/A/x53NKMLBGx5G8OsPu6snY9VIfhjVyZN9+ByIkf3pJbxd3q0y5ism7GMRMS/55MdFxJ5El+h3SYnGe8xoFEK0LavvnXngbrCDDiW6irTkrIk0Fyl9gFJqpUaNMxFVLDmG3wlQ9BYez8XL7QElJpK/4DZeXZutK7S5DFKKEnTmgjOrfQMru0eFTe+JN5TxPm7T9XzVA+OCDAVHIgSYoucDkmCBJMEEZpE1w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(82310400026)(23010399003)(376014)(18002099003)(261021123027099003)(10067099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261026121527099003)(261022075727099003)(261028144727099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DD2t0ZdFh0S8iHxnHD128RTfzEb5UYiRrYr+pQkLfVlKVnQSncfXtaPFFSPByIKJd8ZaCn3bCJGdcEp1UC87+pu9nKgJKW6Pz/cA8ScrwJfVYhJQ07X5yoh8aM9I/+DeraYMPNVe3utnahyR6JHGCA77P4TqWhYeilgGUzyFx8LOkkhCWBsb5JMrlLZ3zm09ifEbqqg5cIsC/qqYXW2Xa6RV6BA9q5OTBQzxpPqtXjZfMy7HGgypcp0jBYQQu55iOqOnSZZ+h/r3Kr/zdF5VWC6sSh2bTZtckrWyp3CTRE+pK3rYEEC4DH/wRvMAkd0E0TTG1fvsuYJguIRM47GyAmFTWDspAr2UpCpmJ8LJxpWMVO6FJb/gUDHfvHq0xr9hdcqN3h/jbl1KWZXxlnf8wsP9CJx18A6AiG0NkpxCAImc0fhb2GJ93Y2xXzUZjP7e
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:14:37.9880 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d92c5bf6-1aec-4e96-b7e6-08df5c71fe7e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF00000011.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB9741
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
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c     | 24 +++++++++++++
 3 files changed, 66 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
index 5449e5a1ee13..ffd9773a53ab 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -3130,6 +3130,40 @@ int amdgpu_amdkfd_gpuvm_restore_process_bos(void *info, struct dma_fence __rcu *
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
index 783459f1c841..b6dd2334e932 100644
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
@@ -1272,6 +1287,14 @@ amdgpu_userq_vm_validate_and_restore_queue(struct amdgpu_userq_mgr *uq_mgr)
 	dma_fence_wait(fpriv->prt_va->last_pt_update, false);
 	dma_fence_wait(vm->last_update, false);
 
+	/* Wait for PTE clear and TLB invalidation before resuming queues */
+	if (clear_fence) {
+		dma_fence_wait(clear_fence, false);
+		dma_fence_put(clear_fence);
+		clear_fence = NULL;
+	}
+	dma_fence_wait(vm->last_tlb_inv, false);
+
 	xa_for_each(&uq_mgr->userq_xa, tmp_key, queue) {
 		bo = queue->wptr_obj.obj;
 		if (!bo) {
@@ -1299,6 +1322,7 @@ amdgpu_userq_vm_validate_and_restore_queue(struct amdgpu_userq_mgr *uq_mgr)
 	ret = amdgpu_userq_restore_all(uq_mgr);
 
 unlock_all:
+	dma_fence_put(clear_fence);
 	drm_exec_fini(&exec);
 free_ranges:
 	xa_for_each(&xa, tmp_key, range) {
-- 
2.43.0

