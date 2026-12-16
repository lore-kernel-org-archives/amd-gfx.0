Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA29606A336
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 21:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OAKTuM4O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A44F510EEEA;
	Wed, 16 Dec 2026 21:50:56 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013063.outbound.protection.outlook.com
 [40.93.201.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 265D410EEEA
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 21:50:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pgVpa6waoJmVdjpld0JkruGKeBAwkscuR+iZ53zA9/tigvV6KHrAkbUC56jaPqNlggP9bMthGRBmA1reZ9HCC/P2HvTgvDsYaTLWMqOJNqQhUTW/kngSSWVIcfe9mDe7pKwoEE/Uzr13eb3RYXv34Tp3D/tCd2i27N4Zc1uo5IjxXDamNlwML0GcWr4u6Spghx1/EFlXzFOB1P1BXdtWAfvXJw+AbG8PJHOKvQnTJ3u/MOPw4XQSuQmvJ7cdkZKaBu1azTyEUMVYQ8NjLgyKUO0VZ0IXXub3semjDoHHcFfiIPcETzPJqZyj819haqFrCIrYx4XbcflWg1u+X5nCXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hNVIHSd6EF9f1i+8vzmZbZNZEZNsMUBaols+8ggCelg=;
 b=Ra5A5JunIrb/wUt82jfc4aXaVfQBBaOBNQsPpg5F0dIaVZc6Nl9Q2wN1uhNOi4v+3luVkatQj5n3Xyz1CV/m32VdWwtiv4702mg1vUH8cOYXLrO8CSj6Uj/IT9VioN3YpL03fVzZfXRbx6Gfff8p/xR7r9aMCDVV3wF6HG2FAdIZsVMG1BixVme0gC6XVYSqrcOcCXTXRR+uE5DXDkkNEYEe+0ZOS87mGfbTwslkGdJ//yxCk6DrrNBdm+XX5nIDKooe8N4+psW3Dw1D+1zrfsymr+/63mcBPt8USAwsY7AXQiuI43Suh6hQaPCZ9DVF2cB8EWgCSrxfg8ebyTEEwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hNVIHSd6EF9f1i+8vzmZbZNZEZNsMUBaols+8ggCelg=;
 b=OAKTuM4OqcpiCG1peknJQOvPIfSkup29oPJc31siEaUfXn+FLEm9i3X3oL+Tit8r+rUkvJZOeHAstSRphHhIodAC9jBzs0W3Xxfb0xjLmouwDoXdJiHXr1FnbvZO1SAXr/SD7rldYOc1M1galCz1a0ebuMlzdDMM2RgXAjqyFFU=
Received: from DS7P220CA0077.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:259::8) by
 PH7PR12MB5877.namprd12.prod.outlook.com (2603:10b6:510:1d5::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 21:50:44 +0000
Received: from DSM2EPF0000000B.namprd02.prod.outlook.com
 (2603:10b6:8:259:cafe::31) by DS7P220CA0077.outlook.office365.com
 (2603:10b6:8:259::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 21:50:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DSM2EPF0000000B.mail.protection.outlook.com (10.167.23.5) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 21:50:43 +0000
Received: from eric-hp-elitebook-845-g7.amd.com (10.180.168.240) by
 satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 16 Dec 2026 15:50:40 -0600
From: Eric Huang <jinhuieric.huang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Eric Huang <jinhuieric.huang@amd.com>
Subject: [PATCH 2/4] drm/amdkfd: fix SVM GPU unmap bookkeeping and stale PTEs
 on VM eviction
Date: Wed, 16 Dec 2026 16:50:22 -0500
Message-ID: <20261216215024.63356-2-jinhuieric.huang@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216215024.63356-1-jinhuieric.huang@amd.com>
References: <20261216215024.63356-1-jinhuieric.huang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000B:EE_|PH7PR12MB5877:EE_
X-MS-Office365-Filtering-Correlation-Id: c5b56461-2ee1-45b8-1b29-08df5bbea2a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|11063799006|56012099006|5023799004|6133799003|3023799007|261009223027099003|22082099003|18002099003|261022105027099003|261022075727099003|261021121427099003|261026121527099003|261021123027099003|261102123227099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 1QGelMcQYUARpVQsoqpemxyPchAqH/ctb8uSE3tetIUrIWGx8ItUeJdOujhww540b9LOBAVfJq5afMgWoIMPQdwGOJZAQHm8TeQ2FR4tw0BGpGeGvWHbH9C39kuQZIfcHv4sOuhqAbIJG491Kcvp2rlMNtQUbxGBVN/BB49pyqbGhKEZ1BJPu0cB8q38UmT2mxt7oLGsNxyg/6KWKGZrD55MQOSIWuWW7auodYCHMuN2DB/6O2rblnudQYb+DqnVFW854RHwpNAs7cEljCye9ZsuUba1uRAAwgmHN3wYyCQ+n5sQgpsGPJwtgwl/kf1Un94aO1UaDUTnr9eNKjJdSVlhM5xvp/eIOwmVFG1dfOiEZhcLLtFehJqacJJSgQrxQw9AB+HRya/sPyBb+rZ5ZQGA1sN8RSTLkc8aSqTnSyJXEtYKkgcnMUUI3uY6yyf5Z+m4c4/HuihwD8UJmiaZr+S12/BoFfc1qax0VfGW0IlZrj8Be4O4Oi2P1XSDWTU+96NFAuOFCanyd9lS6vs3cTt1cP4stYOCRfDPPc3q+jedFw7Mm+WCGwxTVDaywh/QbFRavAA8ivB7pkzV0hb6YH/ZtTf6klkEarjdk98kUOC1GHa0D5CaONeu+qO6LTAKH+335vOwEB2vTVSrm/srqn8tK1tec1aDl8egFlVSW35fsBskKAw9vsSQ/P954UGWqcTXCAL0kiRQn+Yd/RdhYA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(11063799006)(56012099006)(5023799004)(6133799003)(3023799007)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026121527099003)(261021123027099003)(261102123227099003)(261028144727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: VlDeipro0uHP1gYe7CpA6xQ9bpOh1M7t9FVy9CaG3v/Jy7zbwzZ1oI6vvTmwCi0cWl25P7eH2m83uNJAsaW/FF875NiPtapMctgHfO9jOKFDDQecSw0qvxpCY6dHY5Cys0XVtWBGQlJw/eEZMPqK0COPt8D9GlN6L8XzfH6TeuNVsBZpPV4qN1siesalBTo/J1YjETVNlZrJK0rZ5En5u5oRtvhAqmTzOrziKCBp8Lv3tkcHRZh/UyeVzZg+AqJkkxhEet5DepMll0ajZppN91/D+GSdhyMj13Oz3HEWw1XcGMJa1NjOuW/AA7CNu3GUkl5c/F9nVlT5TTmrb1VLH6IAWi5xH9Wz6CgzgXsmPLYRbdtBsaP0IeR6OnQCWtqcgI0M6hrhM982uwmZXXtMG+o6+U6MP3YD9tkfMSUR1/HDfVknI6S9bZAzSRrq7qxA
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 21:50:43.9776 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c5b56461-2ee1-45b8-1b29-08df5bbea2a6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5877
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

svm_range_unmap_from_gpu() can fail because the GPU's VM is evicting
(vm->evicting, e.g. TTM reclaiming one of the VM's own PT/PD BOs):
amdgpu_vm_update_range() returns -EBUSY without touching any PTEs, so
the GPU keeps a valid mapping to a CPU page munmap() is about to free.

svm_range_unmap_from_gpus() cleared bitmap_mapped regardless of that
failure, and svm_range_unmap_from_cpu() discarded the error, so nothing
reflected or acted on the unmap never having happened.

Fix this: only clear bitmap_mapped once the unmap truly succeeds;
propagate failures so set_attr() doesn't silently re-map a GPU whose
no-access request failed; quiesce queues on failure, skipping the
resulting benign -ESRCH warning on normal process exit.
For the eviction case, defer the missed clear onto a new per-pdd
pending list (kfd_process_device.svm_pending_unmaps) instead of
dropping it. amdgpu_amdkfd_gpuvm_restore_process_bos() drains it before
resuming queues -- safe since queues are already quiesced for the
whole eviction window (vm->root.bo shares the eviction_fence with
every PT/PD BO). Kept in KFD rather than reusing vm->freed so the
shared struct amdgpu_vm doesn't need a new lock for this.

Fixes: b96f26104946 ("drm/amdkfd: Unmap svm range from GPU set to no-access")
Signed-off-by: Eric Huang <jinhuieric.huang@amd.com>
---
 .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  |  50 ++++++
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h         |  18 +++
 drivers/gpu/drm/amd/amdkfd/kfd_process.c      |  11 ++
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c          | 144 ++++++++++++++----
 4 files changed, 194 insertions(+), 29 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
index bb201e20fd646..6c7c855e1cf0e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -3124,10 +3124,60 @@ int amdgpu_amdkfd_gpuvm_restore_process_bos(void *info, struct dma_fence __rcu *
 			vm_list_node) {
 		struct amdgpu_device *adev = amdgpu_ttm_adev(
 			peer_vm->root.bo->tbo.bdev);
+		struct kfd_process *p =
+			container_of(process_info, struct kfd_process, kgd_process_info);
+		struct kfd_process_device *pdd = NULL;
+		int i;
 
 		struct amdgpu_fpriv *fpriv =
 			container_of(peer_vm, struct amdgpu_fpriv, vm);
 
+		for (i = 0; i < p->n_pdds; i++) {
+			if (drm_priv_to_vm(p->pdds[i]->drm_priv) == peer_vm) {
+				pdd = p->pdds[i];
+				break;
+			}
+		}
+
+		/*
+		 * Finish any PTE clears KFD SVM deferred onto
+		 * pdd->svm_pending_unmaps while this VM was evicting (e.g. a
+		 * failed svm_range_unmap_from_gpu() -- see kfd_svm.c) before
+		 * the queues below get resumed.
+		 */
+		while (pdd) {
+			struct kfd_svm_pending_unmap *pending;
+			struct dma_fence *fence = NULL;
+
+			spin_lock(&pdd->svm_pending_unmaps_lock);
+			pending = list_first_entry_or_null(&pdd->svm_pending_unmaps,
+						struct kfd_svm_pending_unmap, list);
+			if (pending)
+				list_del(&pending->list);
+			spin_unlock(&pdd->svm_pending_unmaps_lock);
+			if (!pending)
+				break;
+
+			ret = amdgpu_vm_update_range(adev, peer_vm, false, false, true,
+						      false, NULL, pending->start,
+						      pending->last,
+						      adev->gmc.init_pte_flags, 0, 0,
+						      NULL, NULL, &fence);
+			kfree(pending);
+			if (ret) {
+				dev_dbg(adev->dev,
+					"Memory eviction: clear pending SVM PTEs failed, pid %8d. Try again.\n",
+					pid_nr(process_info->pid));
+				goto validate_map_fail;
+			}
+			if (fence) {
+				ret = amdgpu_sync_fence(&sync_obj, fence, GFP_KERNEL);
+				dma_fence_put(fence);
+				if (ret)
+					goto validate_map_fail;
+			}
+		}
+
 		ret = amdgpu_vm_bo_update(adev, fpriv->prt_va, false);
 		if (ret) {
 			dev_dbg(adev->dev,
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 10bb14b088242..4172c9176bf41 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -903,6 +903,24 @@ struct kfd_process_device {
 	bool ptl_disable_req;
 	/* Holds a dispatch-mode perfmon clock override until released or exit */
 	bool perfmon_clk_req;
+
+	/* GPU-VM PTE clears deferred by svm_range_unmap_from_gpu() while this
+	 * pdd's VM was evicting. List of struct kfd_svm_pending_unmap.
+	 */
+	struct list_head svm_pending_unmaps;
+	spinlock_t svm_pending_unmaps_lock;
+};
+
+/*
+ * A GPU-VM PTE clear that svm_range_unmap_from_gpu() couldn't apply because
+ * the VM was mid-eviction. Queued on kfd_process_device.svm_pending_unmaps
+ * and drained by amdgpu_amdkfd_gpuvm_restore_process_bos() once the VM is
+ * revalidated, before queues resume.
+ */
+struct kfd_svm_pending_unmap {
+	struct list_head list;
+	uint64_t start;
+	uint64_t last;
 };
 
 #define qpd_to_pdd(x) container_of(x, struct kfd_process_device, qpd)
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 7fc09674a3bd8..7c60dc20a10f1 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1293,6 +1293,15 @@ static void kfd_process_destroy_pdds(struct kfd_process *p)
 		atomic_dec(&pdd->dev->kfd->kfd_processes_count);
 		mutex_destroy(&pdd->doorbell_mutex);
 
+		while (!list_empty(&pdd->svm_pending_unmaps)) {
+			struct kfd_svm_pending_unmap *pending =
+				list_first_entry(&pdd->svm_pending_unmaps,
+						  struct kfd_svm_pending_unmap, list);
+
+			list_del(&pending->list);
+			kfree(pending);
+		}
+
 		kfree(pdd->vm_fault_exc_data);
 		kfree(pdd);
 		p->pdds[i] = NULL;
@@ -1914,6 +1923,8 @@ struct kfd_process_device *kfd_create_process_device_data(struct kfd_node *dev,
 	pdd->dev = dev;
 	INIT_LIST_HEAD(&pdd->qpd.queues_list);
 	INIT_LIST_HEAD(&pdd->qpd.priv_queue_list);
+	INIT_LIST_HEAD(&pdd->svm_pending_unmaps);
+	spin_lock_init(&pdd->svm_pending_unmaps_lock);
 	mutex_init(&pdd->doorbell_mutex);
 	pdd->qpd.dqm = dev->dqm;
 	pdd->qpd.pqm = &p->pqm;
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index fe4e33e06a6ac..b23ec4f1da5bd 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -1470,10 +1470,11 @@ svm_range_get_pte_flags(struct kfd_node *node, struct amdgpu_vm *vm,
 }
 
 static int
-svm_range_unmap_from_gpu(struct amdgpu_device *adev, struct amdgpu_vm *vm,
+svm_range_unmap_from_gpu(struct kfd_process_device *pdd, struct amdgpu_vm *vm,
 			 uint64_t start, uint64_t last,
 			 struct dma_fence **fence)
 {
+	struct amdgpu_device *adev = pdd->dev->adev;
 	uint64_t init_pte_value = adev->gmc.init_pte_flags;
 	uint64_t gpu_start, gpu_end;
 	int ret;
@@ -1488,10 +1489,30 @@ svm_range_unmap_from_gpu(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 	ret = amdgpu_vm_update_range(adev, vm, false, true, true, false, NULL, gpu_start,
 				      gpu_end, init_pte_value, 0, 0, NULL, NULL,
 				      fence);
-	/* EBUSY here means "vm not ready for updates because it in the process of evicting."
-	 * If that is true, it's safe to not update the range now since the vm is not in use.
-	 */
-	return ret == -EBUSY ? 0 : ret;
+	if (ret == -EBUSY) {
+		/* vm is evicting (one of its PT/PD BOs is being reclaimed), so
+		 * the update above was never attempted and these GPU PTEs are
+		 * untouched. The process's queues are already quiesced for
+		 * the whole eviction window -- vm->root.bo shares the
+		 * process's eviction fence with every PT/PD BO, so nothing
+		 * evicts here until that fence is signaled -- so defer the
+		 * clear onto pdd->svm_pending_unmaps instead of dropping it:
+		 * it survives even if this prange gets freed before the VM is
+		 * ready again, and amdgpu_amdkfd_gpuvm_restore_process_bos()
+		 * drains it once the VM is revalidated, before queues resume.
+		 */
+		struct kfd_svm_pending_unmap *pending = kzalloc_obj(*pending);
+
+		if (!pending)
+			return -ENOMEM;
+		pending->start = gpu_start;
+		pending->last = gpu_end;
+		spin_lock(&pdd->svm_pending_unmaps_lock);
+		list_add(&pending->list, &pdd->svm_pending_unmaps);
+		spin_unlock(&pdd->svm_pending_unmaps_lock);
+		return 0;
+	}
+	return ret;
 }
 
 static int
@@ -1508,12 +1529,6 @@ svm_range_unmap_from_gpus(struct svm_range *prange, unsigned long start,
 	p = container_of(prange->svms, struct kfd_process, svms);
 
 	for_each_set_bit(gpuidx, bitmap_unmap, MAX_GPU_INSTANCE) {
-		if (prange->start == start && prange->last == last) {
-			pr_debug("unmap svms 0x%p prange 0x%p from gpu_idx 0x%x\n",
-				 prange->svms, prange, gpuidx);
-			clear_bit(gpuidx, prange->bitmap_mapped);
-		}
-
 		pdd = kfd_process_device_from_gpuidx(p, gpuidx);
 		if (!pdd) {
 			pr_debug("failed to find device idx %d\n", gpuidx);
@@ -1523,12 +1538,23 @@ svm_range_unmap_from_gpus(struct svm_range *prange, unsigned long start,
 		kfd_smi_event_unmap_from_gpu(pdd->dev, p->lead_thread,
 					     start, last, trigger);
 
-		r = svm_range_unmap_from_gpu(pdd->dev->adev,
+		r = svm_range_unmap_from_gpu(pdd,
 					     drm_priv_to_vm(pdd->drm_priv),
 					     start, last, &fence);
 		if (r)
 			break;
 
+		/* Only clear bitmap_mapped once the GPU unmap actually
+		 * succeeded. If svm_range_unmap_from_gpu() above failed
+		 * (e.g. VM not ready), the PTEs are still valid, so this
+		 * GPU must still be treated as mapped for this range.
+		 */
+		if (prange->start == start && prange->last == last) {
+			pr_debug("unmap svms 0x%p prange 0x%p from gpu_idx 0x%x\n",
+				 prange->svms, prange, gpuidx);
+			clear_bit(gpuidx, prange->bitmap_mapped);
+		}
+
 		if (fence) {
 			r = dma_fence_wait(fence, false);
 			dma_fence_put(fence);
@@ -2691,7 +2717,7 @@ svm_range_unmap_split(struct svm_range *parent, struct svm_range *prange, unsign
 	}
 }
 
-static void
+static int
 svm_range_unmap_from_cpu(struct mm_struct *mm, struct svm_range *prange,
 			 unsigned long start, unsigned long last)
 {
@@ -2701,20 +2727,21 @@ svm_range_unmap_from_cpu(struct mm_struct *mm, struct svm_range *prange,
 	struct kfd_process *p;
 	unsigned long s, l;
 	bool unmap_parent;
+	int r = 0, ret;
 
 	if (atomic_read(&prange->queue_refcount)) {
-		int r;
+		int qr;
 
 		pr_warn("Freeing queue vital buffer 0x%lx, queue evicted\n",
 			prange->start << PAGE_SHIFT);
-		r = kgd2kfd_quiesce_mm(mm, KFD_QUEUE_EVICTION_TRIGGER_SVM);
-		if (r)
-			pr_debug("failed %d to quiesce KFD queues\n", r);
+		qr = kgd2kfd_quiesce_mm(mm, KFD_QUEUE_EVICTION_TRIGGER_SVM);
+		if (qr)
+			pr_debug("failed %d to quiesce KFD queues\n", qr);
 	}
 
 	p = kfd_lookup_process_by_mm(mm);
 	if (!p)
-		return;
+		return -ESRCH;
 	svms = &p->svms;
 
 	pr_debug("svms 0x%p prange 0x%p [0x%lx 0x%lx] [0x%lx 0x%lx]\n", svms,
@@ -2728,17 +2755,50 @@ svm_range_unmap_from_cpu(struct mm_struct *mm, struct svm_range *prange,
 		mutex_lock_nested(&pchild->lock, 1);
 		s = max(start, pchild->start);
 		l = min(last, pchild->last);
-		if (l >= s)
-			svm_range_unmap_from_gpus(pchild, s, l, prange->bitmap_mapped, trigger);
+		if (l >= s) {
+			ret = svm_range_unmap_from_gpus(pchild, s, l, prange->bitmap_mapped, trigger);
+			if (ret)
+				r = ret;
+		}
 		svm_range_unmap_split(prange, pchild, start, last);
 		mutex_unlock(&pchild->lock);
 	}
 	s = max(start, prange->start);
 	l = min(last, prange->last);
-	if (l >= s)
-		svm_range_unmap_from_gpus(prange, s, l, prange->bitmap_mapped, trigger);
+	if (l >= s) {
+		ret = svm_range_unmap_from_gpus(prange, s, l, prange->bitmap_mapped, trigger);
+		if (ret)
+			r = ret;
+	}
 	svm_range_unmap_split(prange, prange, start, last);
 
+	if (r) {
+		/* GPU PTEs for this range could not be invalidated
+		 * (bitmap_mapped is left set above for any GPU that failed).
+		 * VM eviction (-EBUSY) no longer reaches here -- it's handled
+		 * inside svm_range_unmap_from_gpu() by deferring the clear
+		 * onto pdd->svm_pending_unmaps, which is guaranteed to be
+		 * drained by amdgpu_amdkfd_gpuvm_restore_process_bos() before
+		 * queues resume. This is for the other, genuinely unrecoverable
+		 * failures (-ENOMEM/-ENODEV from amdgpu_vm_update_range(), an
+		 * unknown gpuidx, a failed dma_fence_wait() on the unmap
+		 * fence) that have no equivalent guaranteed retry point.
+		 * svm_range_free() below only tears down the DMA/IOMMU
+		 * mapping, not the GPU-VM PTE svm_range_unmap_from_gpu() just
+		 * failed to invalidate, and this prange is about to be freed
+		 * (SVM_OP_UNMAP_RANGE), so there's no later point at which
+		 * that stale PTE gets fixed up. Quiesce the process's queues
+		 * and leave them quiesced -- same fallback as the "vital
+		 * queue buffer" case above -- rather than risk the GPU
+		 * running against a CPU page that's since been freed/reused.
+		 */
+		pr_warn("failed %d to unmap svms 0x%p prange 0x%p [0x%lx 0x%lx] from gpu, quiescing queues\n",
+			r, svms, prange, start, last);
+		ret = kgd2kfd_quiesce_mm(mm, KFD_QUEUE_EVICTION_TRIGGER_SVM);
+		if (ret)
+			pr_debug("failed %d to quiesce KFD queues\n", ret);
+	}
+
 	if (unmap_parent)
 		svm_range_add_list_work(svms, prange, mm, SVM_OP_UNMAP_RANGE);
 	else
@@ -2747,6 +2807,7 @@ svm_range_unmap_from_cpu(struct mm_struct *mm, struct svm_range *prange,
 	schedule_deferred_list_work(svms);
 
 	kfd_unref_process(p);
+	return r;
 }
 
 /**
@@ -2797,9 +2858,20 @@ svm_range_cpu_invalidate_pagetables(struct mmu_interval_notifier *mni,
 	mmu_interval_set_seq(mni, cur_seq);
 
 	switch (range->event) {
-	case MMU_NOTIFY_UNMAP:
-		svm_range_unmap_from_cpu(mni->mm, prange, start, last);
+	case MMU_NOTIFY_UNMAP: {
+		int r = svm_range_unmap_from_cpu(mni->mm, prange, start, last);
+
+		/* -ESRCH means the process is already gone, e.g. normal
+		 * exit_mmap() teardown removes it from kfd_processes_table
+		 * (and tears down its queues) before this notifier can fire
+		 * for every range -- that's not a GPU unmap failure, so
+		 * don't warn about it.
+		 */
+		if (r && r != -ESRCH)
+			pr_warn("SVM failed to fully unmap svms 0x%p prange 0x%p [0x%lx 0x%lx] from GPU\n",
+				prange->svms, prange, start, last);
 		break;
+	}
 	default:
 		svm_range_evict(prange, mni->mm, start, last, range->event);
 		break;
@@ -3841,8 +3913,10 @@ int svm_range_evict_svm_bo(struct amdgpu_bo *bo)
 	return r;
 }
 
-static bool svm_range_needs_unmap(struct kfd_process *p, struct svm_range *prange)
+static bool svm_range_needs_unmap(struct kfd_process *p, struct svm_range *prange, int *err)
 {
+	int r;
+
 	if (bitmap_empty(prange->bitmap_needs_unmap, MAX_GPU_INSTANCE))
 		return false;
 
@@ -3851,9 +3925,21 @@ static bool svm_range_needs_unmap(struct kfd_process *p, struct svm_range *prang
 
 	svm_range_update_checkpoint_timestamp(p);
 
-	svm_range_unmap_from_gpus(prange, prange->start,
-				  prange->last, prange->bitmap_needs_unmap,
-				  KFD_SVM_UNMAP_TRIGGER_UNMAP_FROM_CPU);
+	r = svm_range_unmap_from_gpus(prange, prange->start,
+				      prange->last, prange->bitmap_needs_unmap,
+				      KFD_SVM_UNMAP_TRIGGER_UNMAP_FROM_CPU);
+	if (r) {
+		/* A GPU still has valid PTEs for this range (bitmap_mapped
+		 * stays set for it). Leave bitmap_needs_unmap set so a later
+		 * no-access request retries the unmap, report the failure to
+		 * the caller, and tell it to skip migration/re-map below --
+		 * that path would otherwise re-validate this GPU's mapping
+		 * via bitmap_mapped as if the no-access request had worked.
+		 */
+		if (err && !*err)
+			*err = r;
+		return true;
+	}
 
 	bitmap_clear(prange->bitmap_needs_unmap, 0, MAX_GPU_INSTANCE);
 
@@ -3939,7 +4025,7 @@ svm_range_set_attr(struct kfd_process *p, struct mm_struct *mm,
 	list_for_each_entry(prange, &update_list, update_list) {
 		bool migrated;
 
-		if (svm_range_needs_unmap(p, prange))
+		if (svm_range_needs_unmap(p, prange, &ret))
 			continue;
 
 		mutex_lock(&prange->migrate_mutex);
-- 
2.43.0

