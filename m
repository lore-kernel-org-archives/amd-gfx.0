Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE4A606A32D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 19:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bzZpA1Sf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D1F0810E997;
	Tue,  8 Dec 2026 19:11:57 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010051.outbound.protection.outlook.com [52.101.201.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 16A5B10EB28
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 19:11:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ra6N7PYFTio2FQQydF2sXTzCHZ5AOKIhjeAxbhML30KVk51SJMqCQXS/U1DzfkP/9DYLM2kL1yqstHTa4UIGEh+FwogWx+r8I8D6Iz1BbEYOG8cxebXSV+dyMMP6rtdbY8/3pGoOojEXw0o4upjG6XroN86V7pC3J2GoAN2JKAuKkbuZUQEpHvbJ0jv0ai5zu+1839LTp5vks55BNC6GVRrwiLTj/g8z3e9v038aZdle0WxY26wsqBgg/Alw5pSJA8Ol3hwZKXbUf88n4YEJRgRvYgIEtHCPxU1czAs//eKuwYsdppd0ja0F9owicGSu41wxysvJgX+eBcy3OsoHRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5KUifw1sNe/qr/tRa6fSFN8yc0APeDY4B9bwdGBU+3w=;
 b=dwqk7+KEEZ2/LA4bf0bks7ZyZsNC4Zh24MRdUgiMJ/SiC2o+1uWFO0NigisfBTKZgsEX4xKJ3QySFcXCL/g9yqiHjdF6PO5r+DhdLonv7Wt/hAj0d5w5tvaT88ycExEGitaiybwQGOfVcHUVyd63a1WvZmVdw2CRB4SQZCkz3KQckyKBVlIAeNe+JBoDlfGXQyqf+S8nJiuTOvV12/0KNbdI5q53yjRdt3OOeAF1VVBI2sWXtb2GA+ZzWjvsZ645qbIrkD/15/G9XeVtNteUTAk6aARP8yyot5Qq7Z+zD9ERhhLGd8RR8jGZz5LaZAt8MfcTxv4rJV6K/OE/QRRmIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5KUifw1sNe/qr/tRa6fSFN8yc0APeDY4B9bwdGBU+3w=;
 b=bzZpA1SfysLZql5kdQFkH6/z9vYovfnlIitUAs1ddhVzFdXh0JimpAGh/i6diB8bG6bojfVyrtS/c2fbHG874B6HnQOtrVicG1bVHtFHBoM67aKd5H44aJ7opJOnhPBddlq6GJYAW1sU8N7QM9CHON/b0t8YTZWYiT98BW1UizQ=
Received: from CH2PR08CA0003.namprd08.prod.outlook.com (2603:10b6:610:5a::13)
 by CY8PR12MB7266.namprd12.prod.outlook.com (2603:10b6:930:56::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 19:11:43 +0000
Received: from CH01EPF000BE944.namprd02.prod.outlook.com
 (2603:10b6:610:5a:cafe::97) by CH2PR08CA0003.outlook.office365.com
 (2603:10b6:610:5a::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 19:11:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH01EPF000BE944.mail.protection.outlook.com (10.167.244.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 19:11:43 +0000
Received: from 0yonsun-linux-dev.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 13:11:42 -0600
From: Yongqiang Sun <Yongqiang.Sun@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Yongqiang Sun <Yongqiang.Sun@amd.com>
Subject: [PATCH] drm/amdgpu: drain AMDGPU_CS when KFD drops a userptr mapping
Date: Tue, 8 Dec 2026 14:11:27 -0500
Message-ID: <20261208191127.1488382-1-Yongqiang.Sun@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE944:EE_|CY8PR12MB7266:EE_
X-MS-Office365-Filtering-Correlation-Id: 8da559bc-ce24-4f1c-662e-08df555f18b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|23010399003|36860700016|376014|11063799006|6133799003|261009223027099003|18002099003|56012099006|261102123227099003|10067099003|261026140227099003|261102130727099003|261028144727099003|261021121427099003|261021123027099003|261026121527099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: uAIMKV28BsOQTUu/4+Tz31koO5oo0uqEb787nRl18EfjcTfdPEOX8E2uxd2i5bt4vt2ISDdmjU7aClDMlrAcP+ayDtecser1+6kawr9AbKckA/8ubRrtYS8aFDe3u1VekAz0UHcxYL2pwt1boCDoOQXBAfUBQ5R1HPRfK8mEhm8aezZCRhGvpIllPNDVfK6yAz9AwQlboH246Dg3xSvQFDbP3RhNu8fBE+76H0rZb/jm1yMtBVlj4mm8eRLWwa08NFt5ror0W7OAudEKbIaiu/j6jbPq3oW9woZCQi0pOCsQzuJO2/uKym3MeczSNgVBhlekbtOmrVDjsBYJbJCMcwVgFZ8AZrE7cSkILwcibOZgq1tQ30YCPOIOg+n1UI85TwF7WTaoubY7O9q9VSQq+5Mpu0bJ4VqVav6STOAAPeMAWry66EqvRFvw+p9Wo0CuwT28sEzU94cpdq2O+5kV8HKBgHV+bVgtbqTA5ugJ/ig9alrgStvCQHjhy5kWJnyDH0aWBE/LNQs4TPxApmfkc3HOwuVZAIpuGubfwnmXnM0xe0g4zAlUmQwY0KQm3Jan1YYD2vg8aIhfNmVA2VzfDiDHC+iFHUweGFtewTzhuMZplsYQzS4jP55GHHYKwGBU7Q4zbYZUSZr1Yct8aCXvF+ZE7RWpQuSUZZmZv0bvwpgyoIdvRUMe/Jry6qpGhIpEmxeibNYmnqTP5LM+Hyj96w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(23010399003)(36860700016)(376014)(11063799006)(6133799003)(261009223027099003)(18002099003)(56012099006)(261102123227099003)(10067099003)(261026140227099003)(261102130727099003)(261028144727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261022105027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ducIWzhpuXVjpvwFB0HoJmHoZHOCurtrgqqQabUsgakTvOMqiLaXlfJg7mNUIro7dIb9slYpfFcpZvzBrVVB+rI5NrVt0gCBJnFNLxk0s1zaz9czpyeYE+D1rco870ZIZInYrq17RlvvDv7UdjIb5N6j72rAnDLkwMWnnYpFbmVKEmMJhDR1+RDyHPKb9ys94LafAL3NqHuI30YrGEPetOqiykxN6g4hSTL+5fc4uepRc4uPP4GnSPZljZs1Xy11mSZ8oXbDj1YQwkaVPS26fNkAwqP5Ewqo0us0a5kaijuwrAkX1/UI6vhXLUb2zbUj5BrYsTPh+cYJ64zU7Qs5EUMvgf5yAYS9k3JM/FQFb0WOVzaH79wj/EVevIRxN2wZ1fE8+SThW9sXX+XikEmeJP0xXBl/Rj13HXZ4iyg7OkZUiMtgIwe1Ug2WpWt+zhWd
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 19:11:43.4206 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8da559bc-ce24-4f1c-662e-08df555f18b6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE944.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7266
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KFD's userptr and SVM notifiers stop KFD queues but leave GPU page
tables valid, so a DRM_IOCTL_AMDGPU_CS job on the acquired VM can keep
writing through a translation after the memory is gone.

When the CPU mapping goes away, the notifier raises vm->cs_blocked
under adev->notifier_lock, waits for the fences on the root PD, clears
the PTEs, flushes the TLB, and drops the block. amdgpu_cs_submit()
checks cs_blocked under the same lock it holds while adding its fences,
so every job pushed before the block is waited for and none is pushed
during the clear. The notifier never waits for an ioctl.

The userptr notifier finds mapped attachments under
process_info->notifier_lock, which now guards the attachment list and
is_mapped. Map rechecks mem->invalid after writing PTEs and clears them
if the notifier ran in between. Restore moves valids to invalids under
the PD reservation, because amdgpu_vm_bo_update() rewrites only
invalids. SVM eviction keeps bitmap_mapped so restore maps the same GPUs.

The drain runs under memalloc_noreclaim. All hubs are flushed once the
VM has run an AMDGPU_CS job.

Signed-off-by: Yongqiang Sun <Yongqiang.Sun@amd.com>
---
 .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 179 ++++++++++++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c        |  16 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c        | 111 ++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h        |  15 ++
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c          | 160 +++++++++++++---
 5 files changed, 440 insertions(+), 41 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
index a6616447abc80..43428eba5d648 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -67,6 +67,7 @@ static const char * const domain_bit_to_string[] = {
 #define domain_string(domain) domain_bit_to_string[ffs(domain)-1]
 
 static void amdgpu_amdkfd_restore_userptr_worker(struct work_struct *work);
+static void amdgpu_amdkfd_drain_cs(struct kgd_mem *mem, struct amdgpu_vm *vm);
 static size_t __get_available_memory(struct amdgpu_device *adev,
 				     uint8_t xcp_id, int64_t vram_used);
 
@@ -998,7 +999,10 @@ static int kfd_mem_attach(struct amdgpu_device *adev, struct kgd_mem *mem,
 		attachment[i]->va = va;
 		attachment[i]->pte_flags = get_pte_flags(adev, vm, mem);
 		attachment[i]->adev = adev;
+		/* The userptr MMU notifier walks the list under notifier_lock */
+		mutex_lock(&mem->process_info->notifier_lock);
 		list_add(&attachment[i]->list, &mem->attachments);
+		mutex_unlock(&mem->process_info->notifier_lock);
 
 		va += bo_size;
 	}
@@ -1016,7 +1020,9 @@ static int kfd_mem_attach(struct amdgpu_device *adev, struct kgd_mem *mem,
 			if (--attachment[i]->bo_va->ref_count == 0)
 				amdgpu_vm_bo_del(adev, attachment[i]->bo_va);
 			amdgpu_bo_unreserve(bo[i]);
+			mutex_lock(&mem->process_info->notifier_lock);
 			list_del(&attachment[i]->list);
+			mutex_unlock(&mem->process_info->notifier_lock);
 		}
 		if (bo[i])
 			drm_gem_object_put(&bo[i]->tbo.base);
@@ -1025,16 +1031,19 @@ static int kfd_mem_attach(struct amdgpu_device *adev, struct kgd_mem *mem,
 	return ret;
 }
 
-static void kfd_mem_detach(struct kfd_mem_attachment *attachment)
+static void kfd_mem_detach(struct kgd_mem *mem,
+			   struct kfd_mem_attachment *attachment)
 {
 	struct amdgpu_bo *bo = attachment->bo_va->base.bo;
 
 	pr_debug("\t remove VA 0x%llx in entry %p\n",
 			attachment->va, attachment);
+	mutex_lock(&mem->process_info->notifier_lock);
+	list_del(&attachment->list);
+	mutex_unlock(&mem->process_info->notifier_lock);
 	if (--attachment->bo_va->ref_count == 0)
 		amdgpu_vm_bo_del(attachment->adev, attachment->bo_va);
 	drm_gem_object_put(&bo->tbo.base);
-	list_del(&attachment->list);
 	kfree(attachment);
 }
 
@@ -1997,7 +2006,7 @@ int amdgpu_amdkfd_gpuvm_free_memory_of_gpu(
 	/* Remove from VM internal data structures */
 	list_for_each_entry_safe(entry, tmp, &mem->attachments, list) {
 		kfd_mem_dmaunmap_attachment(mem, entry);
-		kfd_mem_detach(entry);
+		kfd_mem_detach(mem, entry);
 	}
 
 	ret = unreserve_bo_and_vms(&ctx, false, false);
@@ -2051,6 +2060,25 @@ int amdgpu_amdkfd_gpuvm_free_memory_of_gpu(
 	return ret;
 }
 
+/*
+ * The MMU notifier only clears attachments that are already mapped. If it
+ * ran while map wrote PTEs from the old page list, clear them once that
+ * update has landed. mem->invalid only grows here: restore, which resets it,
+ * needs process_info->lock, and map holds it.
+ */
+static void kfd_mem_recheck_userptr(struct kgd_mem *mem, struct amdgpu_vm *vm,
+				    struct amdgpu_sync *sync, uint32_t invalid)
+{
+	struct amdkfd_process_info *pi = mem->process_info;
+
+	amdgpu_sync_wait(sync, false);
+
+	mutex_lock(&pi->notifier_lock);
+	if (mem->invalid != invalid)
+		amdgpu_amdkfd_drain_cs(mem, vm);
+	mutex_unlock(&pi->notifier_lock);
+}
+
 int amdgpu_amdkfd_gpuvm_map_memory_to_gpu(
 		struct amdgpu_device *adev, struct kgd_mem *mem,
 		void *drm_priv)
@@ -2063,6 +2091,8 @@ int amdgpu_amdkfd_gpuvm_map_memory_to_gpu(
 	struct bo_vm_reservation_context ctx;
 	unsigned long bo_size;
 	bool is_invalid_userptr = false;
+	uint32_t invalid = 0;
+	int r;
 
 	bo = mem->bo;
 	if (!bo) {
@@ -2082,7 +2112,8 @@ int amdgpu_amdkfd_gpuvm_map_memory_to_gpu(
 	 */
 	if (amdgpu_ttm_tt_get_usermm(bo->tbo.ttm)) {
 		mutex_lock(&mem->process_info->notifier_lock);
-		is_invalid_userptr = !!mem->invalid;
+		invalid = mem->invalid;
+		is_invalid_userptr = !!invalid;
 		mutex_unlock(&mem->process_info->notifier_lock);
 	}
 
@@ -2139,18 +2170,20 @@ int amdgpu_amdkfd_gpuvm_map_memory_to_gpu(
 			goto out_unreserve;
 		}
 
+		mutex_lock(&mem->process_info->notifier_lock);
 		entry->is_mapped = true;
+		mutex_unlock(&mem->process_info->notifier_lock);
 		mem->mapped_to_gpu_memory++;
 		pr_debug("\t INC mapping count %d\n",
 			 mem->mapped_to_gpu_memory);
 	}
 
-	ret = unreserve_bo_and_vms(&ctx, false, false);
-
-	goto out;
-
 out_unreserve:
-	unreserve_bo_and_vms(&ctx, false, false);
+	if (amdgpu_ttm_tt_get_usermm(bo->tbo.ttm) && !is_invalid_userptr)
+		kfd_mem_recheck_userptr(mem, avm, ctx.sync, invalid);
+	r = unreserve_bo_and_vms(&ctx, false, false);
+	if (!ret)
+		ret = r;
 out:
 	mutex_unlock(&mem->process_info->lock);
 	mutex_unlock(&mem->lock);
@@ -2228,7 +2261,9 @@ int amdgpu_amdkfd_gpuvm_unmap_memory_from_gpu(
 		if (ret)
 			goto unreserve_out;
 
+		mutex_lock(&mem->process_info->notifier_lock);
 		entry->is_mapped = false;
+		mutex_unlock(&mem->process_info->notifier_lock);
 
 		mem->mapped_to_gpu_memory--;
 		pr_debug("\t DEC mapping count %d\n",
@@ -2538,20 +2573,114 @@ int amdgpu_amdkfd_gpuvm_export_dmabuf(struct kgd_mem *mem,
 	return ret;
 }
 
+/* GPU-page span of this allocation. An AQL queue maps the buffer twice. */
+static bool amdgpu_kfd_mem_span(struct kgd_mem *mem, u64 *start, u64 *last)
+{
+	u64 size = mem->bo->tbo.base.size;
+
+	if (mem->aql_queue)
+		size <<= 1;
+	if (!size)
+		return false;
+
+	*start = mem->va >> AMDGPU_GPU_PAGE_SHIFT;
+	*last = *start + (size >> AMDGPU_GPU_PAGE_SHIFT) - 1;
+	return true;
+}
+
+/*
+ * Clear @mem on @vm once the AMDGPU_CS jobs already pushed on @vm have
+ * finished. AMDGPU_CS cannot push a new job on @vm until the clear and the
+ * TLB flush are done. Called with process_info->notifier_lock held.
+ */
+static void amdgpu_amdkfd_drain_cs(struct kgd_mem *mem, struct amdgpu_vm *vm)
+{
+	struct amdgpu_device *adev = amdgpu_ttm_adev(vm->root.bo->tbo.bdev);
+	u32 xcc_mask = (1U << NUM_XCC(adev->gfx.xcc_mask)) - 1;
+	struct dma_fence *fence = NULL;
+	unsigned int noreclaim_flags;
+	u64 start, last;
+	int r;
+
+	lockdep_assert_held(&mem->process_info->notifier_lock);
+
+	if (!amdgpu_kfd_mem_span(mem, &start, &last))
+		return;
+
+	amdgpu_vm_block_cs(vm);
+	amdgpu_vm_wait_cs_fences(vm);
+
+	/*
+	 * amdgpu_vm_update_range() allocates with GFP_KERNEL, and direct
+	 * reclaim from an MMU notifier can recurse into MMU notifiers.
+	 */
+	noreclaim_flags = memalloc_noreclaim_save();
+	r = amdgpu_vm_update_range(adev, vm, false, true, true, false, NULL,
+				   start, last, adev->gmc.init_pte_flags, 0, 0,
+				   NULL, NULL, &fence);
+	if (r) {
+		/* The old translation may still be valid on this VM. */
+		pr_err("KFD: CS drain could not clear PTEs, pasid %u range 0x%llx-0x%llx: %d\n",
+		       vm->pasid, start, last, r);
+	} else {
+		if (fence) {
+			dma_fence_wait(fence, false);
+			dma_fence_put(fence);
+		}
+		amdgpu_vm_flush_compute_tlb(adev, vm, TLB_FLUSH_HEAVYWEIGHT,
+					    xcc_mask ? xcc_mask : 1);
+	}
+	memalloc_noreclaim_restore(noreclaim_flags);
+
+	amdgpu_vm_unblock_cs(vm);
+}
+
+/*
+ * An eviction leaves the GPU page tables valid, and KFD stops only its own
+ * queues. Clear this allocation on every VM it is mapped on, so an AMDGPU_CS
+ * job cannot write through the old translation once the CPU mapping is gone.
+ * is_mapped stays set: the restore worker writes the new pages back.
+ *
+ * notifier_lock keeps the attachment list and is_mapped stable without
+ * mem->lock, which map holds while it allocates.
+ */
+static void amdgpu_amdkfd_invalidate_cs_userptr(struct kgd_mem *mem)
+{
+	struct kfd_mem_attachment *entry;
+	struct amdgpu_vm *prev = NULL;
+
+	lockdep_assert_held(&mem->process_info->notifier_lock);
+
+	list_for_each_entry(entry, &mem->attachments, list) {
+		struct amdgpu_vm *vm;
+
+		if (!entry->is_mapped)
+			continue;
+		vm = entry->bo_va->base.vm;
+		/* An AQL allocation has two adjacent attachments per VM */
+		if (vm == prev || !vm->root.bo)
+			continue;
+		amdgpu_amdkfd_drain_cs(mem, vm);
+		prev = vm;
+	}
+}
+
 /* Evict a userptr BO by stopping the queues if necessary
  *
  * Runs in MMU notifier, may be in RECLAIM_FS context. This means it
- * cannot do any memory allocations, and cannot take any locks that
- * are held elsewhere while allocating memory.
+ * cannot do any memory allocations that can enter reclaim, and cannot
+ * take any locks that are held elsewhere while allocating memory.
  *
- * It doesn't do anything to the BO itself. The real work happens in
- * restore, where we get updated page addresses. This function only
- * ensures that GPU access to the BO is stopped.
+ * Stopping KFD queues does not stop a job submitted with AMDGPU_CS, and
+ * the page tables are left valid. Drain those jobs, clear the GPU
+ * translation, and flush the TLB before returning. Restore writes the
+ * pages back and resumes the queues.
  */
 int amdgpu_amdkfd_evict_userptr(struct mmu_interval_notifier *mni,
 				unsigned long cur_seq, struct kgd_mem *mem)
 {
 	struct amdkfd_process_info *process_info = mem->process_info;
+	bool queue_restore = false;
 	int r = 0;
 
 	/* Do not process MMU notifications during CRIU restore until
@@ -2572,13 +2701,20 @@ int amdgpu_amdkfd_evict_userptr(struct mmu_interval_notifier *mni,
 		if (r && r != -ESRCH)
 			pr_err("Failed to quiesce KFD\n");
 
+		/*
+		 * Queue only after the page tables have been cleared. The
+		 * worker rewrites them, so it must not run before that.
+		 */
 		if (r != -ESRCH)
-			queue_delayed_work(system_freezable_wq,
-				&process_info->restore_userptr_work,
-				msecs_to_jiffies(AMDGPU_USERPTR_RESTORE_DELAY_MS));
+			queue_restore = true;
 	}
+	amdgpu_amdkfd_invalidate_cs_userptr(mem);
 	mutex_unlock(&process_info->notifier_lock);
 
+	if (queue_restore)
+		queue_delayed_work(system_freezable_wq,
+			&process_info->restore_userptr_work,
+			msecs_to_jiffies(AMDGPU_USERPTR_RESTORE_DELAY_MS));
 	return r;
 }
 
@@ -2780,6 +2916,15 @@ static int validate_invalid_user_pages(struct amdkfd_process_info *process_info)
 			if (!attachment->is_mapped)
 				continue;
 
+			/*
+			 * The MMU notifier clears the PTEs but cannot take the
+			 * PD reservation that guards valids, so the mappings
+			 * stay there. amdgpu_vm_bo_update() rewrites only
+			 * invalids. The PD is reserved by this function.
+			 */
+			list_splice_init(&attachment->bo_va->valids,
+					 &attachment->bo_va->invalids);
+
 			kfd_mem_dmaunmap_attachment(mem, attachment);
 			ret = update_gpuvm_pte(mem, attachment, &sync);
 			if (ret) {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
index 71e2b83faa12b..f7ba9bb1c54e2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
@@ -1362,6 +1362,17 @@ static int amdgpu_cs_submit(struct amdgpu_cs_parser *p,
 		return r;
 	}
 
+	/*
+	 * A KFD notifier is clearing this VM's page tables and may already
+	 * have waited for the fences on the root PD. A job pushed now could
+	 * still run on the old translation.
+	 */
+	if (vm->cs_blocked) {
+		mutex_unlock(&p->adev->notifier_lock);
+		return -EAGAIN;
+	}
+	vm->cs_used = true;
+
 	p->fence = dma_fence_get(&leader->base.s_fence->finished);
 	drm_exec_for_each_locked_object(&p->exec, gobj) {
 
@@ -1457,6 +1468,7 @@ static void amdgpu_cs_parser_fini(struct amdgpu_cs_parser *parser)
 int amdgpu_cs_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 {
 	struct amdgpu_device *adev = drm_to_adev(dev);
+	struct amdgpu_fpriv *fpriv = filp->driver_priv;
 	struct amdgpu_bo_list_entry *e;
 	struct amdgpu_cs_parser parser;
 	int r;
@@ -1487,6 +1499,10 @@ int amdgpu_cs_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 	if (r)
 		goto error_fini;
 
+	r = amdgpu_vm_cs_wait_unblocked(&fpriv->vm);
+	if (r)
+		goto error_fini;
+
 	r = amdgpu_cs_parser_bos(&parser, data);
 	if (r) {
 		if (r == -ENOMEM)
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index 592a018598baa..bf9d6ca8e3f43 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -29,6 +29,7 @@
 #include <linux/dma-fence-array.h>
 #include <linux/dma-fence-chain.h>
 #include <linux/interval_tree_generic.h>
+#include <linux/wait.h>
 #include <linux/idr.h>
 #include <linux/dma-buf.h>
 
@@ -1757,6 +1758,104 @@ int amdgpu_vm_handle_moved(struct amdgpu_device *adev,
 	return 0;
 }
 
+/* KFD's eviction fence does not signal during normal operation. */
+static bool amdgpu_fence_is_kfd(struct dma_fence *f)
+{
+	struct drm_sched_fence *s_fence;
+
+	if (to_amdgpu_amdkfd_fence(f))
+		return true;
+
+	s_fence = to_drm_sched_fence(f);
+	return s_fence && s_fence->owner == AMDGPU_FENCE_OWNER_KFD;
+}
+
+/**
+ * amdgpu_vm_cs_wait_unblocked - wait until no KFD notifier is clearing @vm
+ *
+ * @vm: VM used by the AMDGPU_CS ioctl
+ *
+ * Called before the ioctl takes any lock. This only keeps the ioctl from
+ * spinning on -EAGAIN; amdgpu_cs_submit() makes the check that matters.
+ *
+ * Return: 0, or -ERESTARTSYS if a signal arrived.
+ */
+int amdgpu_vm_cs_wait_unblocked(struct amdgpu_vm *vm)
+{
+	return wait_event_interruptible(vm->cs_blocked_wq,
+					!READ_ONCE(vm->cs_blocked));
+}
+
+/**
+ * amdgpu_vm_block_cs - stop AMDGPU_CS from pushing new jobs on @vm
+ *
+ * @vm: VM whose page tables are about to change
+ *
+ * amdgpu_cs_submit() checks cs_blocked under adev->notifier_lock, which it
+ * holds until its fences are on the root PD. Every job pushed before this
+ * returns therefore has its fence on the root PD.
+ */
+void amdgpu_vm_block_cs(struct amdgpu_vm *vm)
+{
+	struct amdgpu_device *adev = amdgpu_ttm_adev(vm->root.bo->tbo.bdev);
+
+	mutex_lock(&adev->notifier_lock);
+	vm->cs_blocked++;
+	mutex_unlock(&adev->notifier_lock);
+}
+
+/**
+ * amdgpu_vm_unblock_cs - undo amdgpu_vm_block_cs()
+ *
+ * @vm: VM passed to amdgpu_vm_block_cs()
+ */
+void amdgpu_vm_unblock_cs(struct amdgpu_vm *vm)
+{
+	struct amdgpu_device *adev = amdgpu_ttm_adev(vm->root.bo->tbo.bdev);
+	bool wake;
+
+	mutex_lock(&adev->notifier_lock);
+	if (!WARN_ON(!vm->cs_blocked))
+		vm->cs_blocked--;
+	wake = !vm->cs_blocked;
+	mutex_unlock(&adev->notifier_lock);
+
+	if (wake)
+		wake_up_all(&vm->cs_blocked_wq);
+}
+
+/**
+ * amdgpu_vm_wait_cs_fences - wait for the jobs already pushed on @vm
+ *
+ * @vm: VM blocked with amdgpu_vm_block_cs()
+ *
+ * The KFD eviction fence is on the same reservation and does not signal
+ * during normal operation, so it is skipped. The reservation is not locked,
+ * because the caller can be an MMU notifier.
+ */
+void amdgpu_vm_wait_cs_fences(struct amdgpu_vm *vm)
+{
+	struct dma_resv_iter cursor;
+	struct dma_fence *fence;
+
+	if (!vm->root.bo)
+		return;
+
+	dma_resv_iter_begin(&cursor, vm->root.bo->tbo.base.resv,
+			    DMA_RESV_USAGE_READ);
+	dma_resv_for_each_fence_unlocked(&cursor, fence) {
+		struct dma_fence *iter;
+
+		dma_fence_chain_for_each(iter, fence) {
+			struct dma_fence *f = dma_fence_chain_contained(iter);
+
+			if (!amdgpu_fence_is_kfd(f))
+				dma_fence_wait(f, false);
+		}
+	}
+	dma_resv_iter_end(&cursor);
+}
+
 /**
  * amdgpu_vm_flush_compute_tlb - Flush TLB on compute VM
  *
@@ -1788,8 +1887,14 @@ int amdgpu_vm_flush_compute_tlb(struct amdgpu_device *adev,
 	if (atomic64_xchg(&vm->kfd_last_flushed_seq, tlb_seq) == tlb_seq)
 		return 0;
 
+	/*
+	 * A job pushed with AMDGPU_CS can run on a hub KFD does not use, such
+	 * as the one VCN/JPEG sit on. Once one has, every hub has to drop the
+	 * old translation.
+	 */
 	if (adev->family == AMDGPU_FAMILY_AI ||
-	    adev->family == AMDGPU_FAMILY_RV)
+	    adev->family == AMDGPU_FAMILY_RV ||
+	    READ_ONCE(vm->cs_used))
 		all_hub = true;
 
 	return amdgpu_gmc_flush_gpu_tlb_pasid_xccs(adev, vm->pasid, flush_type,
@@ -2675,6 +2780,10 @@ int amdgpu_vm_init(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 	for (i = 0; i < AMDGPU_MAX_VMHUBS; i++)
 		vm->reserved_vmid[i] = NULL;
 
+	init_waitqueue_head(&vm->cs_blocked_wq);
+	vm->cs_blocked = 0;
+	vm->cs_used = false;
+
 	vm->trap_obj = NULL;
 
 	amdgpu_vm_bo_status_init(&vm->kernel);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
index cad7f2ba7e6f9..69f28f4444256 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
@@ -27,6 +27,7 @@
 #include <linux/idr.h>
 #include <linux/kfifo.h>
 #include <linux/rbtree.h>
+#include <linux/wait.h>
 #include <drm/gpu_scheduler.h>
 #include <drm/drm_file.h>
 #include <drm/ttm/ttm_bo.h>
@@ -377,6 +378,16 @@ struct amdgpu_vm {
 	struct ttm_lru_bulk_move lru_bulk_move;
 	/* Flag to indicate if VM is used for compute */
 	bool			is_compute_context;
+
+	/*
+	 * Number of KFD notifiers clearing this VM's page tables. While it is
+	 * non-zero, amdgpu_cs_submit() returns -EAGAIN instead of pushing a
+	 * job. cs_used is set once an AMDGPU_CS job has been pushed. Both are
+	 * written under adev->notifier_lock.
+	 */
+	unsigned int		cs_blocked;
+	wait_queue_head_t	cs_blocked_wq;
+	bool			cs_used;
 	/* Flag to indicate that page tables are for NPA mappings */
 	bool			is_npa;
 	/* Flag to indicate if VM needs a TLB fence (KFD or KGD) */
@@ -474,6 +485,10 @@ int amdgpu_vm_flush_compute_tlb(struct amdgpu_device *adev,
 				struct amdgpu_vm *vm,
 				uint32_t flush_type,
 				uint32_t xcc_mask);
+int amdgpu_vm_cs_wait_unblocked(struct amdgpu_vm *vm);
+void amdgpu_vm_block_cs(struct amdgpu_vm *vm);
+void amdgpu_vm_wait_cs_fences(struct amdgpu_vm *vm);
+void amdgpu_vm_unblock_cs(struct amdgpu_vm *vm);
 void amdgpu_vm_bo_base_init(struct amdgpu_vm_bo_base *base,
 			    struct amdgpu_vm *vm, struct amdgpu_bo *bo);
 int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index fe4e33e06a6ac..0173e2a3dabf3 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -22,6 +22,7 @@
  */
 
 #include <linux/types.h>
+#include <linux/sched/mm.h>
 #include <linux/sched/task.h>
 #include <linux/dynamic_debug.h>
 #include <drm/ttm/ttm_tt.h>
@@ -2113,6 +2114,123 @@ static void svm_range_restore_work(struct work_struct *work)
 	mmput(mm);
 }
 
+static void svm_range_block_cs(struct kfd_process *p, unsigned long *bitmap)
+{
+	unsigned long gpuidx;
+
+	for_each_set_bit(gpuidx, bitmap, MAX_GPU_INSTANCE) {
+		struct kfd_process_device *pdd;
+		struct amdgpu_vm *vm;
+
+		pdd = kfd_process_device_from_gpuidx(p, gpuidx);
+		if (!pdd || !pdd->drm_priv)
+			continue;
+
+		vm = drm_priv_to_vm(pdd->drm_priv);
+		amdgpu_vm_block_cs(vm);
+	}
+}
+
+static void svm_range_wait_cs(struct kfd_process *p, unsigned long *bitmap)
+{
+	unsigned long gpuidx;
+
+	for_each_set_bit(gpuidx, bitmap, MAX_GPU_INSTANCE) {
+		struct kfd_process_device *pdd;
+
+		pdd = kfd_process_device_from_gpuidx(p, gpuidx);
+		if (!pdd || !pdd->drm_priv)
+			continue;
+
+		amdgpu_vm_wait_cs_fences(drm_priv_to_vm(pdd->drm_priv));
+	}
+}
+
+static void svm_range_unblock_cs(struct kfd_process *p, unsigned long *bitmap)
+{
+	unsigned long gpuidx;
+
+	for_each_set_bit(gpuidx, bitmap, MAX_GPU_INSTANCE) {
+		struct kfd_process_device *pdd;
+
+		pdd = kfd_process_device_from_gpuidx(p, gpuidx);
+		if (!pdd || !pdd->drm_priv)
+			continue;
+
+		amdgpu_vm_unblock_cs(drm_priv_to_vm(pdd->drm_priv));
+	}
+}
+
+/*
+ * Clear [start, last] of one range on the GPUs in @gpus it is mapped on.
+ * With @keep_mapped, bitmap_mapped is left as it was, so restore maps the
+ * range on the same GPUs again. Called with prange->lock held.
+ */
+static void svm_range_unmap_cs(struct svm_range *prange,
+			       unsigned long start, unsigned long last,
+			       unsigned long *gpus, bool keep_mapped,
+			       uint32_t trigger)
+{
+	DECLARE_BITMAP(mapped, MAX_GPU_INSTANCE);
+	DECLARE_BITMAP(unmap, MAX_GPU_INSTANCE);
+	unsigned long s = max(start, prange->start);
+	unsigned long l = min(last, prange->last);
+
+	if (l < s)
+		return;
+
+	bitmap_copy(mapped, prange->bitmap_mapped, MAX_GPU_INSTANCE);
+	if (!bitmap_and(unmap, mapped, gpus, MAX_GPU_INSTANCE))
+		return;
+
+	svm_range_unmap_from_gpus(prange, s, l, unmap, trigger);
+	if (keep_mapped)
+		bitmap_copy(prange->bitmap_mapped, mapped, MAX_GPU_INSTANCE);
+}
+
+/*
+ * Finish AMDGPU_CS jobs that still use this range, then drop the GPU
+ * translation before the notifier returns. A fence wait alone leaves the
+ * page tables valid on the eviction path. Called with prange->lock held.
+ */
+static void svm_range_invalidate_cs(struct svm_range *prange,
+				    struct kfd_process *p,
+				    unsigned long start, unsigned long last,
+				    bool keep_mapped, uint32_t trigger)
+{
+	DECLARE_BITMAP(gpus, MAX_GPU_INSTANCE);
+	struct svm_range *pchild;
+	unsigned int noreclaim_flags;
+
+	bitmap_copy(gpus, prange->bitmap_mapped, MAX_GPU_INSTANCE);
+	list_for_each_entry(pchild, &prange->child_list, child_list) {
+		mutex_lock_nested(&pchild->lock, 1);
+		bitmap_or(gpus, gpus, pchild->bitmap_mapped, MAX_GPU_INSTANCE);
+		mutex_unlock(&pchild->lock);
+	}
+	if (bitmap_empty(gpus, MAX_GPU_INSTANCE))
+		return;
+
+	svm_range_block_cs(p, gpus);
+	svm_range_wait_cs(p, gpus);
+
+	/*
+	 * amdgpu_vm_update_range() allocates with GFP_KERNEL, and direct
+	 * reclaim from an MMU notifier can recurse into MMU notifiers.
+	 */
+	noreclaim_flags = memalloc_noreclaim_save();
+	list_for_each_entry(pchild, &prange->child_list, child_list) {
+		mutex_lock_nested(&pchild->lock, 1);
+		svm_range_unmap_cs(pchild, start, last, gpus, keep_mapped,
+				   trigger);
+		mutex_unlock(&pchild->lock);
+	}
+	svm_range_unmap_cs(prange, start, last, gpus, keep_mapped, trigger);
+	memalloc_noreclaim_restore(noreclaim_flags);
+
+	svm_range_unblock_cs(p, gpus);
+}
+
 /**
  * svm_range_evict - evict svm range
  * @prange: svm range structure
@@ -2137,16 +2255,23 @@ svm_range_evict(struct svm_range *prange, struct mm_struct *mm,
 	struct svm_range_list *svms = prange->svms;
 	struct svm_range *pchild;
 	struct kfd_process *p;
+	uint32_t trigger;
 	int r = 0;
 
 	p = container_of(svms, struct kfd_process, svms);
 
+	if (event == MMU_NOTIFY_MIGRATE)
+		trigger = KFD_SVM_UNMAP_TRIGGER_MMU_NOTIFY_MIGRATE;
+	else
+		trigger = KFD_SVM_UNMAP_TRIGGER_MMU_NOTIFY;
+
 	pr_debug("invalidate svms 0x%p prange [0x%lx 0x%lx] [0x%lx 0x%lx]\n",
 		 svms, prange->start, prange->last, start, last);
 
 	if (!p->xnack_enabled ||
 	    (prange->flags & KFD_IOCTL_SVM_FLAG_GPU_ALWAYS_MAPPED)) {
 		int evicted_ranges;
+		bool queue_restore = false;
 		bool mapped = !bitmap_empty(prange->bitmap_mapped, MAX_GPU_INSTANCE);
 
 		list_for_each_entry(pchild, &prange->child_list, child_list) {
@@ -2188,34 +2313,23 @@ svm_range_evict(struct svm_range *prange, struct mm_struct *mm,
 				pr_debug("failed to quiesce KFD\n");
 
 			pr_debug("schedule to restore svm %p ranges\n", svms);
-			queue_delayed_work(system_freezable_wq, &svms->restore_work,
-					   msecs_to_jiffies(AMDGPU_SVM_RANGE_RESTORE_DELAY_MS));
+			queue_restore = true;
 		}
 		mutex_unlock(&svms->evict_lock);
+		/*
+		 * Restore rewrites the page tables, so it has to be queued
+		 * after they have been cleared. The range stays mapped for
+		 * restore.
+		 */
+		svm_range_invalidate_cs(prange, p, start, last, true, trigger);
+		if (queue_restore)
+			queue_delayed_work(system_freezable_wq,
+				&svms->restore_work,
+				msecs_to_jiffies(AMDGPU_SVM_RANGE_RESTORE_DELAY_MS));
 	} else {
-		unsigned long s, l;
-		uint32_t trigger;
-
-		if (event == MMU_NOTIFY_MIGRATE)
-			trigger = KFD_SVM_UNMAP_TRIGGER_MMU_NOTIFY_MIGRATE;
-		else
-			trigger = KFD_SVM_UNMAP_TRIGGER_MMU_NOTIFY;
-
 		pr_debug("invalidate unmap svms 0x%p [0x%lx 0x%lx] from GPUs\n",
 			 prange->svms, start, last);
-		list_for_each_entry(pchild, &prange->child_list, child_list) {
-			mutex_lock_nested(&pchild->lock, 1);
-			s = max(start, pchild->start);
-			l = min(last, pchild->last);
-			if (l >= s)
-				svm_range_unmap_from_gpus(pchild, s, l, prange->bitmap_mapped,
-							  trigger);
-			mutex_unlock(&pchild->lock);
-		}
-		s = max(start, prange->start);
-		l = min(last, prange->last);
-		if (l >= s)
-			svm_range_unmap_from_gpus(prange, s, l, prange->bitmap_mapped, trigger);
+		svm_range_invalidate_cs(prange, p, start, last, false, trigger);
 	}
 
 	return r;
-- 
2.43.0

