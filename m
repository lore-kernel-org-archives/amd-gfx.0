Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7013C606A329
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 22:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QUdW4TRY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1101210E581;
	Sun, 13 Dec 2026 22:35:36 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011005.outbound.protection.outlook.com
 [40.93.194.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C7D5610E581
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 22:35:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BCs4weM07wJ3F0E0hYSO11cEbAus+X5mqEXBb4qY8lz1+pv/fBxyfplfSKKAHd2J0nFjVkxL4I500wxBg2/jJWDvhEEarhuYuUvtaamh/1ceEfVhk6eQ0cNZSbMLa1lkFFC8kQOfDPAwU3A1D8wRJ3O9M/w6Eobnr1PT8ml8r3F3vd55wvBw2f9I4yRwItymxBhuvN4T8fQ7EzZL+o/6thI6Mzc6l3d1Ve7du7RGRq8Ws7aryldDJIa1Ga3XrQ/SMNuKrkzK5Z8qBtx8O2NXhe5ivI0Fv2dBntlL5fgwrnxvMkCDVZbFjqcd3pmkJb9LQergUMfhfPYVotjHUcDqwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0s4HXvt0y0oZaJ9dKVjeaFYyPLPrZl/99TcSmT4M/sw=;
 b=sKoviYwr1GGc9O+ccEvRunl3zbf1GDwT+A1ZlVQfDvQaJzfUipWXMas9AXmxSLMH2PuI7Pu+5bojXVaA4fMy35j08U3ZDuC6Ntpj3uoxZHVIy0cBeBZnBxGUVGK66T8jKVl9nw8KF6HjvdTDejbNZdOVjpv2vte+VyQ/bYFzTs/P4mUpk5OopO4TipNj2UQc2lBmJI9XaF+OkdwOmpdJZyFWT5XZE0YrkRnkdhzgKc/c8Dno1PVFAtvtTNxK/OdPpFYUEC65yLSi7fn7LXlaSGnaYTT7ifNcup2p4qEHYuf74RjTTLN3Qsaf96TlCZZksANNBiBY6Yfa6Tj46gpWgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0s4HXvt0y0oZaJ9dKVjeaFYyPLPrZl/99TcSmT4M/sw=;
 b=QUdW4TRYHcIQAJQg42cWHgDH/LBPzYsMyKpv2zOlk/AzeAqn6JQafJzgOsIKOHgQzWq3IImr8wOSjBdgwyqXasaPWpNXKFyAfsG7QtTadap+pijtb7CX21G/CriTjqF14Hm30T5wcf6Qlw9PLCxq1R/gSpEJWerKULk4uttuOks=
Received: from CYZPR17CA0012.namprd17.prod.outlook.com (2603:10b6:930:8c::16)
 by DS2PR12MB9686.namprd12.prod.outlook.com (2603:10b6:8:27a::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 22:35:24 +0000
Received: from PH3PEPF0005961C.namprd05.prod.outlook.com
 (2603:10b6:930:8c:cafe::61) by CYZPR17CA0012.outlook.office365.com
 (2603:10b6:930:8c::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 22:35:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 PH3PEPF0005961C.mail.protection.outlook.com (10.167.243.26) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 22:35:23 +0000
Received: from amir-devpc.tail3064dc.ts.net (10.180.168.240) by
 satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 16:35:22 -0600
From: Amir Shetaia <amir.shetaia@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Felix Kuehling <felix.kuehling@amd.com>, Harish Kasiviswanathan
 <harish.kasiviswanathan@amd.com>, =?UTF-8?q?Christian=20K=C3=B6nig?=
 <christian.koenig@amd.com>, Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH v2] drm/amdkfd: clear freed mappings before restarting KFD
 queues
Date: Sun, 13 Dec 2026 17:34:46 -0500
Message-ID: <20261213223446.684391-1-amir.shetaia@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211214811.3219956-1-amir.shetaia@amd.com>
References: <20261211214811.3219956-1-amir.shetaia@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH3PEPF0005961C:EE_|DS2PR12MB9686:EE_
X-MS-Office365-Filtering-Correlation-Id: 764a78e3-a7a0-4b94-06cd-08df596960a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|23010399003|36860700016|376014|10067099003|6133799003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261009223027099003|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: 1w5Cjll1Ky/dm+PjfI6QONlygDw/sKstv6G5eTkptypUw/lSITfn9vUAnPFta4NM07uIDn/N/NYWSYRsogbad6EgS2vEJmiDSF/Hw/GzqSV8AohiuyBgf7e1BieGTNpLi/CQg/vfXy+1+AGWLD5p0/eZJZ1qsWLzlb8hU99WqcIuoauBq5WJd0pOj2yUN4IlmnPrMJxEcETo+DOUj/4tz1A5azNkqAROWzSV9Q9nVa3reV3H8u1Z1edssfpooj/XzgtxJXaay3C4WMBjAj5YGtEhe/2HP7myUxhe4/651JvtIOs1wWjnOnA82OwvkRf7wQaaF/pk2bilBSuPSs1HZzDiYs9jkPE0nkvb0b957AKs/LIO2Hf3ALFTJ9zDEB7L3DbmxDXde6/0kBqjR3xpDe2dynsXi9Rf4+hDFkp07kaKMg6G9rpUvOXWxhXxZbYMFcbGjpNpJn6TZYewcEBH0MaIwl+Zws1Msuas/57+9OxHMKGvJZI4tquE9q9cG0c1tsFghdSrIUPKZ+xP91k5ga32VP5PB78mBKA7YgZHuDKFJ7FXFDJUzLxSq1GEMJNnJE54bo1fcSEjZAPkjPojdrWqg/ZyOKA8Lg2RY3GTeap10w6vs5HaSBP8Q5v+wdNiss9CnA5tCqaO6xaTiCCq8Ilyu1UkWxUwTb9qaMrbLMoMuoDrdpyPSXIuO3IAWZ/8GSBd2VN/GkuwJmHt/AZJug==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(23010399003)(36860700016)(376014)(10067099003)(6133799003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006)(56012099006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: QrlxEEytpwjkfkc/nm2b+edN6uO1HqcQ35uAQ2b7AkrtrEm/N5nE16zNv/XW862XK8SHnTFGniE/OwJjUkTSgr/l6gO+DQXVVKaaZoBNwNeNUPeR3ynR1ACN4/sgVvPuJg/SoEzwRv+1Qx5tREsJZGIdczCS8eiaD+NpVDnaQ+fX3gSEysXV4P8URPdcNyTj9onbMOJ1kKDh6QiR0LYopI6hX4ahNuixszcrAfDBK0jRYaeceRSvKb8kA7sH1Mnvf8T9LeXnnLyY9jzvbUf3BPsz1mu71hTFkzsPyvYC0lDdcF/F6mgDKGWqDL1yO9CxqymtH4D0dPg+lE0s7dxaIyVF0fAGy2ImC5vBcTc+7HXxK0PZ4jdrYn/IE0umQEbCutNP9zSoTBCUTjK3g078WM4+g7G3cLDC88pgLTqtetJnWFxkFOa2lx9vYg8hkkvy
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 22:35:23.6698 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 764a78e3-a7a0-4b94-06cd-08df596960a6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH3PEPF0005961C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9686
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

Mappings removed with AMDGPU_VM_DELAY_UPDATE stay on vm->freed with
valid PTEs until amdgpu_vm_clear_freed() runs. Command submission does
that before every job, but KFD user queues don't go through CS and
neither KFD restore path flushes vm->freed, so after an eviction the
queues can come back with PTEs for ranges that are no longer mapped.

Clear freed mappings in validate_invalid_user_pages() and
amdgpu_amdkfd_gpuvm_restore_process_bos() after the VMs are validated
and before PTEs are updated, and wait for the TLB invalidation as well
as the PTE update before the queues restart. Also clear them in
amdgpu_amdkfd_gpuvm_map_memory_to_gpu() before a new mapping is written,
so a later clear can't wipe it.

Also keep a mapping on vm->freed when amdgpu_vm_clear_freed() fails to
update its PTEs instead of freeing it, so a retry still clears them.

v2: skip VMs that aren't ready, wait for last_tlb_inv before restarting
    queues, and sync the clear in map_memory_to_gpu() even when every
    attachment is already mapped (Sashiko review)

Fixes: a46a2cd103a8 ("drm/amdgpu: Add GPUVM memory management functions for KFD")
Fixes: 5ae0283e831a ("drm/amdgpu: Add userptr support for KFD")
Signed-off-by: Amir Shetaia <amir.shetaia@amd.com>

---
Not changed from the review:
- A delayed unmap that lands after the restore leaves PTEs to memory that is
  still allocated. Freeing it later goes through another eviction and
  restore, or through the KFD unmap path, and both clear vm->freed.
- amdgpu_vm_clear_freed() flushes the TLB per mapping for every caller, and
  vm->freed is normally empty at restore; coalescing that can be a separate
  patch.

 .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 51 +++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c        |  4 +-
 2 files changed, 54 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
index a6616447abc8..8c89804cb687 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -1377,6 +1377,33 @@ static int process_validate_vms(struct amdkfd_process_info *process_info,
 	return 0;
 }
 
+/* DELAY_UPDATE unmaps leave valid PTEs on vm->freed and KFD has no CS to clear
+ * them. Skip VMs stopped by a process kill, as unmap_bo_from_gpuvm() does.
+ */
+static int vm_clear_freed(struct amdgpu_vm *vm)
+{
+	if (!amdgpu_vm_ready(vm))
+		return 0;
+
+	return amdgpu_vm_clear_freed(amdgpu_ttm_adev(vm->root.bo->tbo.bdev),
+				     vm, &vm->last_update);
+}
+
+static int process_clear_freed(struct amdkfd_process_info *process_info)
+{
+	struct amdgpu_vm *peer_vm;
+	int ret;
+
+	list_for_each_entry(peer_vm, &process_info->vm_list_head,
+			    vm_list_node) {
+		ret = vm_clear_freed(peer_vm);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
 static int process_sync_pds_resv(struct amdkfd_process_info *process_info,
 				 struct amdgpu_sync *sync)
 {
@@ -1408,6 +1435,13 @@ static int process_update_pds(struct amdkfd_process_info *process_info,
 		ret = vm_update_pds(peer_vm, sync);
 		if (ret)
 			return ret;
+
+		/* Compute VMs invalidate the TLB asynchronously, and restoring
+		 * queues doesn't flush it, so wait before they restart.
+		 */
+		ret = amdgpu_sync_fence(sync, peer_vm->last_tlb_inv, GFP_KERNEL);
+		if (ret)
+			return ret;
 	}
 
 	return 0;
@@ -2119,6 +2153,13 @@ int amdgpu_amdkfd_gpuvm_map_memory_to_gpu(
 	if (unlikely(ret))
 		goto out_unreserve;
 
+	/* Clear first so a later clear can't wipe new PTEs, and always sync it */
+	ret = vm_clear_freed(avm);
+	if (!ret)
+		ret = vm_update_pds(avm, ctx.sync);
+	if (unlikely(ret))
+		goto out_unreserve;
+
 	list_for_each_entry(entry, &mem->attachments, list) {
 		if (entry->bo_va->base.vm != avm || entry->is_mapped)
 			continue;
@@ -2752,6 +2793,10 @@ static int validate_invalid_user_pages(struct amdkfd_process_info *process_info)
 	if (ret)
 		goto unreserve_out;
 
+	ret = process_clear_freed(process_info);
+	if (ret)
+		goto unreserve_out;
+
 	/* Validate BOs and update GPUVM page tables */
 	list_for_each_entry_safe(mem, tmp_mem,
 				 &process_info->userptr_inval_list,
@@ -3065,6 +3110,12 @@ int amdgpu_amdkfd_gpuvm_restore_process_bos(void *info, struct dma_fence __rcu *
 		goto validate_map_fail;
 	}
 
+	ret = process_clear_freed(process_info);
+	if (ret) {
+		pr_debug("Memory eviction: clear freed failed. Try again\n");
+		goto validate_map_fail;
+	}
+
 	/* Update mappings managed by KFD. */
 	list_for_each_entry(mem, &process_info->kfd_bo_list,
 			    validate_list) {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index 592a018598ba..de59df5fb93b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -1659,11 +1659,13 @@ int amdgpu_vm_clear_freed(struct amdgpu_device *adev,
 		r = amdgpu_vm_update_range(adev, vm, false, false, true, false,
 					   &sync, mapping->start, mapping->last,
 					   0, 0, 0, NULL, NULL, &f);
-		amdgpu_vm_free_mapping(adev, vm, mapping, f);
 		if (r) {
+			/* PTEs may still be valid, keep the mapping for a retry */
+			list_add(&mapping->list, &vm->freed);
 			dma_fence_put(f);
 			goto error_free;
 		}
+		amdgpu_vm_free_mapping(adev, vm, mapping, f);
 	}
 
 	if (fence && f) {
-- 
2.43.0

