Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C0C606A31C
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 21:20:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1l1RHZzH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D7A7410F6A1;
	Mon,  7 Dec 2026 21:20:43 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011002.outbound.protection.outlook.com [52.101.57.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8120210F693
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 21:20:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eKiKByuT+w/76FMgr0zJajk/cl79xUqKSS47y8acb954N/t/Eqc+cZGm4a6tkrhMsEwmPV/egc01cv0EZAV4ereAxVCD5mn1kfHsfxbNKWCzjfUkeDZD9sQE+5SUtKE2Me8VACRxWMsOfBMpfwL/SDbwnYTTO5HoGvUJvS4K3b0WuaqEazu79vFqjWWTBYYGn1iagim33r/M+DyHEla2K033c8YStHryCt8ctpct1OCyoH83mpaN0oX5qgOxJ58Fe87yEkPiqCTDA6LrEHSX/PHXwRzAS+R+2/Gapy/z0p4XW/aY9IYdrF8WYRycgTAEcYpeR8uPqcnBvNBXBdA8mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u2Ul2A8CYCZHTvCrOCVasY84c/XfLbZbLiFt/rGppo0=;
 b=ij3gpc1CU5GiB08P+ydLIvIgJmIr6Wt50ytBlppGZ5vnGlRwraWS6qUhRaJ1vJOmzpoCimONL4TTzDrPFuQMqDcCFxvX8Ge3Kr+ey28rUo0MkLdvegqGoeC0YPQA44UbF+nQYk2L7OA6tJFlP5r8yfG2NN9TKFfBy2XdFnxPOWcemU0URczaESkl+tTirbEfYFajr6jmO0I8SXWV/U76g6LwN5iwITZQf2KOL11xU2/Vc+uiL/yUoWV1ipGrrohzpvRC9Rkn1xARyfHArh29iR4MX7A5RywgIIOv7x3dgxN5MPxr8bTMfogQBGmVtB3ApJMhJukrdMPVmPbGvtPC1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u2Ul2A8CYCZHTvCrOCVasY84c/XfLbZbLiFt/rGppo0=;
 b=1l1RHZzH/cpw2tREm218r8DiyDR1/+beDPMqOzH/BeEmPeIuL13h6160znQTVumU2Fh1HgaKidrXyo7nQbvv64/94yfxWdTjvm+iEuCq/M9plMbNf2wEggMh9uePrtOGrYgMn5Sb7qLDKeMiF9wLzZkYIkKEuT9DCZH4OKn6s9M=
Received: from PH8P220CA0025.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:348::9)
 by LV1PR12MB123218.namprd12.prod.outlook.com (2603:10b6:408:516::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 21:20:31 +0000
Received: from PH7PEPF00000007.namprd04.prod.outlook.com
 (2603:10b6:510:348:cafe::1c) by PH8P220CA0025.outlook.office365.com
 (2603:10b6:510:348::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 21:20:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH7PEPF00000007.mail.protection.outlook.com (10.167.243.38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 21:20:30 +0000
Received: from 0yonsun-linux-dev.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 15:20:29 -0600
From: Yongqiang Sun <Yongqiang.Sun@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Yongqiang Sun <Yongqiang.Sun@amd.com>
Subject: [PATCH] drm/amdgpu: drain AMDGPU_CS when KFD drops a userptr mapping
Date: Mon, 7 Dec 2026 16:19:54 -0500
Message-ID: <20261207211955.1214731-1-Yongqiang.Sun@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF00000007:EE_|LV1PR12MB123218:EE_
X-MS-Office365-Filtering-Correlation-Id: 39577c0a-3e4a-4f57-c08e-08df54a7ebfd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|18002099003|261102123227099003|10067099003|56012099006|261022075727099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261102130727099003|261021123027099003|261021121427099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: 0us97V8V6bUAX2fHLdTe89mh0czkfvJEgAQ40Lf+LWeod4J6FbTjSOk4xaYqn9/DoxjLzK0mofTyYGKTCwUTTEW6kBLu8xhxpZ1UTKxsgkrlxPFwY7p1t6FOf6Ay42exuhN/0m5Y5cU5ylX4ubQaqa3ZiVdu50QxHJuNe7IHpt3+PmXGHeM4D1QMllB+J/3HuX1bumzG+8Cg/OtSnRMwebw0X9UqwKf5BawxWGECGoQDkGn9+l5uQvlBhldpTKpICRv/JhI75KPp50Y3zdFlFDC0ACNCVYL2lao6g4P9l2UetVB6GU70cxeCYzksp08522b5cYu8/8lwZkWNpITjxh5nRGGttihmnC9cDP6nu7I9n09wPk96GzzNRFnIux3oploDKbFmBf8cbp7J2mpxBANIJ+OQC/cOXQ11kV1Jlgkk0DxpkwZc38xE0JtubK6FlHC7oJEk4yVnxI2VTHgZOrTn3FQsBdj9SyLVbsRI/3FZSm+xI6EdSEGp94KqGWoqve4+yi3rX84BgofqrnXGVaNi+vIjKccf3Cwutw1E+iNAW21AxtR8hbRkpRK2DGw9+xkAu995SNvCF43SnV5YlaJP9WL0Ew1ugSUQsnNYxA9NvZX3okwgfVYzSAwW+QeC3yoGfBT3eNN33uw3Dv6KlbX11IxMQ7KdxPi2F1+mvQ9+Wg3n6KRbSv6zOu79RROZIVCQeMu3eQZRHIDnwBITLA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261022075727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261102130727099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: kvcB4xfLRs3UiXVGwLseU2ju3Ky+jKfaC5kMyfgeJ/aV4xT5jHNYRLx8XTXeHVfZlLzRhhVwq0YqMcSHjHEhXRiTbYAhB2mdj3VepIIFm7VdBhoma7k1bRKJ4/4r1NXN0Tuob5387N1Rsx3l68CqhevPCR87ZpZKt+DCBlXbTRfKrz0hD+70+3s3+dqNLbJWDjfjvjjeuRYHv+ufjp4gUCSsPf/HHDjlvdgo8M++rI+Bj1ZOec0qlo39nuqLuFL5fbZCuaaw1IfJhi0AOx2TfThNJK/5R/5CZt6rChsVAPSjx6U/SjZKLrnq2MHwmLL4NTfYIxSUIuAt6aYLPRzmOQHbNIxoNBn21k2iOT2VVku/t5MKxqjFyMZI91G31ht3uzpwxkyfTA4m32wmxBKXjUAcJWR50W4Lc5Jc8ylk4fx6lSazrTn4vo5QO7VpBGTV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:20:30.4203 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 39577c0a-3e4a-4f57-c08e-08df54a7ebfd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH7PEPF00000007.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB123218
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

KFD's userptr and SVM notifiers stop KFD queues but leave GPU page
tables valid, so a DRM_IOCTL_AMDGPU_CS job on the acquired VM can keep
writing through a translation after the memory is gone.

When the CPU mapping goes away, the notifier blocks new AMDGPU_CS on
the VM, waits for CS fences already on the page directory, clears the
PTEs, flushes the TLB on every hub, and then unblocks. The KFD eviction
fence does not signal in normal operation, so the drain skips it.

If map_memory_to_gpu() holds the locks and the notifier cannot drain
inline, it takes a BO reference and queues cs_drain_work. The work runs
the same drain under process_info->lock, which excludes map and restore.
Free does not cancel the work, because it holds the PD reservation and
could deadlock with the drain. A CS submitted during the map can still
use the old translation until the drain runs, so this narrows the
window but does not close it.

Restore rewrites only bo_va->invalids, so the trylock fallback moves
valids to invalids before the PTE rewrite. The drain runs under
memalloc_nofs because amdgpu_vm_update_range() allocates with GFP_KERNEL.

Signed-off-by: Yongqiang Sun <Yongqiang.Sun@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h    |   3 +
 .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 257 +++++++++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c        |  32 +++
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.h        |   4 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c        | 173 +++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h        |  26 ++
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c          | 130 +++++++--
 7 files changed, 587 insertions(+), 38 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
index 74dc307e5140a..ec5364084f630 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
@@ -97,6 +97,9 @@ struct kgd_mem {
 	uint32_t gem_handle;
 	bool aql_queue;
 	bool is_imported;
+
+	/* Deferred CS drain, used when the MMU notifier cannot take the locks */
+	struct work_struct cs_drain_work;
 };
 
 /* KFD Memory Eviction */
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
index a6616447abc80..c6838ee36f298 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -67,6 +67,9 @@ static const char * const domain_bit_to_string[] = {
 #define domain_string(domain) domain_bit_to_string[ffs(domain)-1]
 
 static void amdgpu_amdkfd_restore_userptr_worker(struct work_struct *work);
+static void amdgpu_amdkfd_cs_drain_workfn(struct work_struct *work);
+static void amdgpu_amdkfd_cs_drain(struct amdgpu_kfd_cs_inval *invals,
+				   unsigned int n);
 static size_t __get_available_memory(struct amdgpu_device *adev,
 				     uint8_t xcp_id, int64_t vram_used);
 
@@ -1814,6 +1817,7 @@ int amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu(
 	}
 	INIT_LIST_HEAD(&(*mem)->attachments);
 	mutex_init(&(*mem)->lock);
+	INIT_WORK(&(*mem)->cs_drain_work, amdgpu_amdkfd_cs_drain_workfn);
 	(*mem)->aql_queue = !!(flags & KFD_IOC_ALLOC_MEM_FLAGS_AQL_QUEUE_MEM);
 
 	/* Workaround for AQL queue wraparound bug. Map the same
@@ -2443,6 +2447,7 @@ static int import_obj_create(struct amdgpu_device *adev,
 
 	INIT_LIST_HEAD(&(*mem)->attachments);
 	mutex_init(&(*mem)->lock);
+	INIT_WORK(&(*mem)->cs_drain_work, amdgpu_amdkfd_cs_drain_workfn);
 
 	(*mem)->alloc_flags =
 		((bo->preferred_domains & AMDGPU_GEM_DOMAIN_VRAM) ?
@@ -2538,20 +2543,237 @@ int amdgpu_amdkfd_gpuvm_export_dmabuf(struct kgd_mem *mem,
 	return ret;
 }
 
+/*
+ * One slot per VM. A process does not have more VMs than GPUs it has
+ * opened; 16 covers that. Ranges on the same VM are merged.
+ */
+#define AMDGPU_KFD_CS_INVAL_MAX 16
+
+struct amdgpu_kfd_cs_inval {
+	struct amdgpu_vm *vm;
+	u64 start;
+	u64 last;
+};
+
+static bool amdgpu_kfd_cs_inval_add(struct amdgpu_kfd_cs_inval *invals,
+				    unsigned int *n, struct amdgpu_vm *vm,
+				    u64 start, u64 last)
+{
+	unsigned int i;
+
+	if (!vm || !vm->root.bo || start > last)
+		return true;
+
+	for (i = 0; i < *n; i++) {
+		if (invals[i].vm != vm)
+			continue;
+		invals[i].start = min(invals[i].start, start);
+		invals[i].last = max(invals[i].last, last);
+		return true;
+	}
+
+	if (*n == AMDGPU_KFD_CS_INVAL_MAX) {
+		pr_warn_once("KFD: CS invalidation ran out of VM slots\n");
+		return false;
+	}
+
+	invals[*n].vm = vm;
+	invals[*n].start = start;
+	invals[*n].last = last;
+	(*n)++;
+	return true;
+}
+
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
+ * Stop kernel-queue jobs from using this userptr after its CPU mapping is
+ * gone. Waiting for the fences already on the page directory is not enough:
+ * an eviction leaves the page tables valid, so a submission that runs after
+ * the wait still writes through the old translation.
+ *
+ * is_mapped is left set. The restore worker writes the new pages back.
+ */
+static void amdgpu_amdkfd_invalidate_cs_userptr(struct kgd_mem *mem)
+{
+	struct amdgpu_kfd_cs_inval invals[AMDGPU_KFD_CS_INVAL_MAX];
+	struct amdkfd_process_info *pi = mem->process_info;
+	struct kfd_mem_attachment *entry;
+	unsigned int n = 0;
+	u64 start, last;
+
+	if (!pi || !amdgpu_kfd_mem_span(mem, &start, &last))
+		return;
+
+	if (mutex_trylock(&mem->lock)) {
+		list_for_each_entry(entry, &mem->attachments, list) {
+			if (!entry->is_mapped || !entry->bo_va)
+				continue;
+			/*
+			 * The mapping stays on the bo_va, but not on valids.
+			 * Restore's amdgpu_vm_bo_update rewrites it. A later
+			 * AMDGPU_CS does not, because the BO is not moved.
+			 */
+			list_splice_init(&entry->bo_va->valids,
+					 &entry->bo_va->invalids);
+			if (!amdgpu_kfd_cs_inval_add(invals, &n,
+						    entry->bo_va->base.vm,
+						    start, last))
+				break;
+		}
+		mutex_unlock(&mem->lock);
+	} else if (mutex_trylock(&pi->lock)) {
+		struct amdgpu_vm *vm;
+
+		/* Attachments are busy. Record the same span on every VM. */
+		list_for_each_entry(vm, &pi->vm_list_head, vm_list_node) {
+			if (!amdgpu_kfd_cs_inval_add(invals, &n, vm,
+						    start, last))
+				break;
+		}
+		mutex_unlock(&pi->lock);
+	} else {
+		/*
+		 * map_memory_to_gpu() holds both locks, so this notifier cannot
+		 * drain here. Keep the BO alive and drain from a worker that can
+		 * sleep. schedule_work() returns false when it is already queued.
+		 */
+		drm_gem_object_get(&mem->bo->tbo.base);
+		if (!schedule_work(&mem->cs_drain_work))
+			drm_gem_object_put(&mem->bo->tbo.base);
+		return;
+	}
+
+	amdgpu_amdkfd_cs_drain(invals, n);
+}
+
+/*
+ * Block new AMDGPU_CS on each VM, drain the jobs already in flight, clear the
+ * span, flush, and reopen the VM. The caller must not hold a lock that a CS
+ * job or the drain itself needs.
+ */
+static void amdgpu_amdkfd_cs_drain(struct amdgpu_kfd_cs_inval *invals,
+				   unsigned int n)
+{
+	unsigned int i, nofs_flags;
+
+	for (i = 0; i < n; i++)
+		amdgpu_vm_block_cs(invals[i].vm);
+	for (i = 0; i < n; i++)
+		amdgpu_vm_wait_cs_fences(invals[i].vm);
+
+	/*
+	 * amdgpu_vm_update_range() allocates with GFP_KERNEL, and this runs
+	 * in MMU notifier context. Keep reclaim from recursing into FS code.
+	 */
+	nofs_flags = memalloc_nofs_save();
+	for (i = 0; i < n; i++) {
+		struct amdgpu_vm *vm = invals[i].vm;
+		struct amdgpu_device *adev =
+			amdgpu_ttm_adev(vm->root.bo->tbo.bdev);
+		struct dma_fence *fence = NULL;
+		u32 xcc_mask = adev->gfx.xcc_mask ? adev->gfx.xcc_mask : 1;
+		int r;
+
+		r = amdgpu_vm_update_range(adev, vm, false, true, true, false,
+					   NULL, invals[i].start, invals[i].last,
+					   adev->gmc.init_pte_flags, 0, 0, NULL,
+					   NULL, &fence);
+		if (r) {
+			/* The old translation may still be valid on this VM. */
+			pr_err("KFD: CS drain could not clear PTEs, pasid %u range 0x%llx-0x%llx: %d\n",
+			       vm->pasid, invals[i].start, invals[i].last, r);
+			continue;
+		}
+		if (fence) {
+			dma_fence_wait(fence, false);
+			dma_fence_put(fence);
+		}
+		amdgpu_vm_flush_compute_tlb(adev, vm, TLB_FLUSH_HEAVYWEIGHT,
+					    xcc_mask);
+	}
+	memalloc_nofs_restore(nofs_flags);
+
+	for (i = 0; i < n; i++)
+		amdgpu_vm_unblock_cs(invals[i].vm);
+}
+
+/*
+ * Deferred drain for amdgpu_amdkfd_invalidate_cs_userptr(). Runs with no
+ * locks held, so it can sleep on pi->lock and mem->lock.
+ */
+static void amdgpu_amdkfd_cs_drain_workfn(struct work_struct *work)
+{
+	struct kgd_mem *mem = container_of(work, struct kgd_mem, cs_drain_work);
+	struct amdkfd_process_info *pi = mem->process_info;
+	struct amdgpu_bo *bo = mem->bo;
+	struct amdgpu_kfd_cs_inval invals[AMDGPU_KFD_CS_INVAL_MAX];
+	struct kfd_mem_attachment *entry;
+	unsigned int n = 0;
+	u64 start, last;
+	bool invalid;
+
+	/*
+	 * pi->lock excludes map and restore. Restore clears mem->invalid before
+	 * it rewrites the PTEs, so the clear here cannot land after that rewrite.
+	 */
+	mutex_lock(&pi->lock);
+
+	/* Free removes mem from validate_list under pi->lock. mem may be gone. */
+	if (list_empty(&mem->validate_list))
+		goto out;
+
+	mutex_lock(&pi->notifier_lock);
+	invalid = !!mem->invalid;
+	mutex_unlock(&pi->notifier_lock);
+	if (!invalid || !amdgpu_kfd_mem_span(mem, &start, &last))
+		goto out;
+
+	mutex_lock(&mem->lock);
+	list_for_each_entry(entry, &mem->attachments, list) {
+		if (!entry->is_mapped || !entry->bo_va)
+			continue;
+		list_splice_init(&entry->bo_va->valids, &entry->bo_va->invalids);
+		if (!amdgpu_kfd_cs_inval_add(invals, &n,
+					    entry->bo_va->base.vm,
+					    start, last))
+			break;
+	}
+	mutex_unlock(&mem->lock);
+
+	amdgpu_amdkfd_cs_drain(invals, n);
+out:
+	mutex_unlock(&pi->lock);
+	drm_gem_object_put(&bo->tbo.base);
+}
+
 /* Evict a userptr BO by stopping the queues if necessary
  *
- * Runs in MMU notifier, may be in RECLAIM_FS context. This means it
- * cannot do any memory allocations, and cannot take any locks that
- * are held elsewhere while allocating memory.
+ * Runs in MMU notifier, may be in RECLAIM_FS context.
  *
- * It doesn't do anything to the BO itself. The real work happens in
- * restore, where we get updated page addresses. This function only
- * ensures that GPU access to the BO is stopped.
+ * Stopping KFD queues does not stop a job submitted with AMDGPU_CS, and
+ * the page tables are left valid. Drain those jobs, clear the GPU
+ * translation, and flush every hub before returning. Restore writes the
+ * pages back and resumes the queues.
  */
 int amdgpu_amdkfd_evict_userptr(struct mmu_interval_notifier *mni,
 				unsigned long cur_seq, struct kgd_mem *mem)
 {
 	struct amdkfd_process_info *process_info = mem->process_info;
+	bool queue_restore = false;
 	int r = 0;
 
 	/* Do not process MMU notifications during CRIU restore until
@@ -2572,13 +2794,20 @@ int amdgpu_amdkfd_evict_userptr(struct mmu_interval_notifier *mni,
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
 	mutex_unlock(&process_info->notifier_lock);
 
+	amdgpu_amdkfd_invalidate_cs_userptr(mem);
+	if (queue_restore)
+		queue_delayed_work(system_freezable_wq,
+			&process_info->restore_userptr_work,
+			msecs_to_jiffies(AMDGPU_USERPTR_RESTORE_DELAY_MS));
 	return r;
 }
 
@@ -2780,6 +3009,15 @@ static int validate_invalid_user_pages(struct amdkfd_process_info *process_info)
 			if (!attachment->is_mapped)
 				continue;
 
+			/*
+			 * The notifier's trylock fallback clears the PTEs but
+			 * leaves valids in place. amdgpu_vm_bo_update() only
+			 * rewrites invalids, so move any remaining valids over
+			 * here. The PD is reserved by this function.
+			 */
+			list_splice_init(&attachment->bo_va->valids,
+					 &attachment->bo_va->invalids);
+
 			kfd_mem_dmaunmap_attachment(mem, attachment);
 			ret = update_gpuvm_pte(mem, attachment, &sync);
 			if (ret) {
@@ -3199,6 +3437,7 @@ int amdgpu_amdkfd_add_gws_to_process(void *info, void *gws, struct kgd_mem **mem
 		return -ENOMEM;
 
 	mutex_init(&(*mem)->lock);
+	INIT_WORK(&(*mem)->cs_drain_work, amdgpu_amdkfd_cs_drain_workfn);
 	INIT_LIST_HEAD(&(*mem)->attachments);
 	(*mem)->bo = amdgpu_bo_ref(gws_bo);
 	(*mem)->domain = AMDGPU_GEM_DOMAIN_GWS;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
index 71e2b83faa12b..153f3c110df4d 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
@@ -1319,6 +1319,21 @@ static int amdgpu_cs_submit(struct amdgpu_cs_parser *p,
 	uint64_t seq;
 	int r;
 
+	/*
+	 * A KFD notifier already started for this VM. Do not push the job:
+	 * the page tables are being cleared and this thread is the one the
+	 * notifier cannot wait for.
+	 */
+	if (p->cs_ticket) {
+		bool abort;
+
+		spin_lock(&vm->cs_lock);
+		abort = p->cs_ticket->invalidated;
+		spin_unlock(&vm->cs_lock);
+		if (abort)
+			return -EAGAIN;
+	}
+
 	for (i = 0; i < p->gang_size; ++i)
 		drm_sched_job_arm(&p->jobs[i]->base);
 
@@ -1457,8 +1472,11 @@ static void amdgpu_cs_parser_fini(struct amdgpu_cs_parser *parser)
 int amdgpu_cs_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 {
 	struct amdgpu_device *adev = drm_to_adev(dev);
+	struct amdgpu_fpriv *fpriv = filp->driver_priv;
 	struct amdgpu_bo_list_entry *e;
 	struct amdgpu_cs_parser parser;
+	struct amdgpu_vm_cs_ticket ticket;
+	bool cs_entered = false;
 	int r;
 
 	if (amdgpu_ras_intr_triggered())
@@ -1487,6 +1505,17 @@ int amdgpu_cs_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 	if (r)
 		goto error_fini;
 
+	/*
+	 * Taken before the page directory is reserved and dropped only after
+	 * that reservation is released. A KFD notifier waits for it so the
+	 * fences are on the page directory before the page tables change.
+	 */
+	r = amdgpu_vm_cs_begin(&fpriv->vm, &ticket);
+	if (r)
+		goto error_fini;
+	cs_entered = true;
+	parser.cs_ticket = &ticket;
+
 	r = amdgpu_cs_parser_bos(&parser, data);
 	if (r) {
 		if (r == -ENOMEM)
@@ -1515,6 +1544,7 @@ int amdgpu_cs_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 		goto error_free_user_pages;
 
 	amdgpu_cs_parser_fini(&parser);
+	amdgpu_vm_cs_end(&fpriv->vm, &ticket);
 	return 0;
 
 error_free_user_pages:
@@ -1525,6 +1555,8 @@ int amdgpu_cs_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 	}
 error_fini:
 	amdgpu_cs_parser_fini(&parser);
+	if (cs_entered)
+		amdgpu_vm_cs_end(&fpriv->vm, &ticket);
 	return r;
 }
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.h
index 39c33ad100cb7..6af0245dbabc6 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.h
@@ -33,6 +33,7 @@
 #define AMDGPU_CS_GANG_SIZE	4
 
 struct amdgpu_bo_va_mapping;
+struct amdgpu_vm_cs_ticket;
 
 struct amdgpu_cs_chunk {
 	uint32_t		chunk_id;
@@ -79,6 +80,9 @@ struct amdgpu_cs_parser {
 	struct amdgpu_cs_post_dep	*post_deps;
 
 	struct amdgpu_sync		sync;
+
+	/* Set while this ioctl holds a KFD invalidation ticket. */
+	struct amdgpu_vm_cs_ticket	*cs_ticket;
 };
 
 int amdgpu_cs_find_mapping(struct amdgpu_cs_parser *parser,
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index 7803fed422473..d0ee036fa8cfd 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -27,7 +27,9 @@
  */
 
 #include <linux/dma-fence-array.h>
+#include <linux/dma-fence-chain.h>
 #include <linux/interval_tree_generic.h>
+#include <linux/wait.h>
 #include <linux/idr.h>
 #include <linux/dma-buf.h>
 
@@ -1742,6 +1744,159 @@ int amdgpu_vm_handle_moved(struct amdgpu_device *adev,
 	return 0;
 }
 
+static bool amdgpu_vm_cs_try_enter(struct amdgpu_vm *vm,
+				   struct amdgpu_vm_cs_ticket *ticket)
+{
+	bool entered = false;
+
+	spin_lock(&vm->cs_lock);
+	if (!vm->cs_blocked) {
+		ticket->task = current;
+		list_add(&ticket->node, &vm->cs_tickets);
+		entered = true;
+	}
+	spin_unlock(&vm->cs_lock);
+	return entered;
+}
+
+static bool amdgpu_vm_no_other_cs(struct amdgpu_vm *vm)
+{
+	struct amdgpu_vm_cs_ticket *ticket;
+	bool idle = true;
+
+	spin_lock(&vm->cs_lock);
+	list_for_each_entry(ticket, &vm->cs_tickets, node) {
+		if (ticket->task != current) {
+			idle = false;
+			break;
+		}
+	}
+	spin_unlock(&vm->cs_lock);
+	return idle;
+}
+
+/* KFD's eviction fence stays unsignaled for the life of the process. */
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
+ * amdgpu_vm_cs_begin - note that this thread is inside AMDGPU_CS
+ *
+ * @vm: VM used by the ioctl
+ * @ticket: caller-owned ticket, kept until amdgpu_vm_cs_end()
+ *
+ * Blocks while a KFD notifier is clearing this VM's page tables. The ticket
+ * stays on the VM until the ioctl has dropped the page-directory reservation,
+ * so the notifier can wait for the fences that ioctl attached.
+ */
+int amdgpu_vm_cs_begin(struct amdgpu_vm *vm, struct amdgpu_vm_cs_ticket *ticket)
+{
+	memset(ticket, 0, sizeof(*ticket));
+	INIT_LIST_HEAD(&ticket->node);
+
+	return wait_event_interruptible(vm->cs_blocked_wq,
+					amdgpu_vm_cs_try_enter(vm, ticket));
+}
+
+/**
+ * amdgpu_vm_cs_end - drop the ticket taken by amdgpu_vm_cs_begin()
+ *
+ * Call this only after the page-directory reservation has been dropped, so a
+ * waiter can lock that reservation itself.
+ */
+void amdgpu_vm_cs_end(struct amdgpu_vm *vm, struct amdgpu_vm_cs_ticket *ticket)
+{
+	if (!ticket->task)
+		return;
+
+	spin_lock(&vm->cs_lock);
+	list_del(&ticket->node);
+	ticket->task = NULL;
+	spin_unlock(&vm->cs_lock);
+	wake_up_all(&vm->cs_idle_wq);
+}
+
+/**
+ * amdgpu_vm_block_cs - hold off a new AMDGPU_CS and mark in-flight ones
+ *
+ * In-flight ioctls on other threads are left to finish and attach their
+ * fences. An ioctl on this thread is marked so it returns before pushing a
+ * job: waiting for it here would deadlock when the notifier runs inside it.
+ */
+void amdgpu_vm_block_cs(struct amdgpu_vm *vm)
+{
+	struct amdgpu_vm_cs_ticket *ticket;
+
+	spin_lock(&vm->cs_lock);
+	vm->cs_blocked++;
+	list_for_each_entry(ticket, &vm->cs_tickets, node)
+		ticket->invalidated = true;
+	spin_unlock(&vm->cs_lock);
+
+	wait_event(vm->cs_idle_wq, amdgpu_vm_no_other_cs(vm));
+}
+
+void amdgpu_vm_unblock_cs(struct amdgpu_vm *vm)
+{
+	spin_lock(&vm->cs_lock);
+	if (vm->cs_blocked && !--vm->cs_blocked)
+		wake_up_all(&vm->cs_blocked_wq);
+	spin_unlock(&vm->cs_lock);
+}
+
+/**
+ * amdgpu_vm_wait_cs_fences - wait for command-submission fences on the root PD
+ *
+ * The KFD eviction fence is attached to the same reservation and never
+ * signals during normal operation, so it is skipped. Call with CS blocked:
+ * a new fence cannot be attached until the submitting thread drops its ticket.
+ */
+void amdgpu_vm_wait_cs_fences(struct amdgpu_vm *vm)
+{
+	struct dma_resv *resv;
+
+	if (!vm->root.bo)
+		return;
+
+	resv = vm->root.bo->tbo.base.resv;
+	for (;;) {
+		struct dma_resv_iter cursor;
+		struct dma_fence *f, *found = NULL;
+
+		rcu_read_lock();
+		dma_resv_for_each_fence(&cursor, resv, DMA_RESV_USAGE_READ, f) {
+			dma_fence_chain_for_each(f, f) {
+				struct dma_fence *tmp = dma_fence_chain_contained(f);
+
+				if (amdgpu_fence_is_kfd(tmp) ||
+				    dma_fence_is_signaled(tmp))
+					continue;
+
+				found = dma_fence_get(tmp);
+				dma_fence_put(f);
+				goto unlock;
+			}
+		}
+unlock:
+		rcu_read_unlock();
+		if (!found)
+			return;
+		if (dma_fence_wait(found, false)) {
+			dma_fence_put(found);
+			return;
+		}
+		dma_fence_put(found);
+	}
+}
+
 /**
  * amdgpu_vm_flush_compute_tlb - Flush TLB on compute VM
  *
@@ -1761,7 +1916,6 @@ int amdgpu_vm_flush_compute_tlb(struct amdgpu_device *adev,
 				uint32_t xcc_mask)
 {
 	uint64_t tlb_seq = amdgpu_vm_tlb_seq(vm);
-	bool all_hub = false;
 
 	WARN_ON_ONCE(!vm->is_compute_context);
 
@@ -1773,12 +1927,13 @@ int amdgpu_vm_flush_compute_tlb(struct amdgpu_device *adev,
 	if (atomic64_xchg(&vm->kfd_last_flushed_seq, tlb_seq) == tlb_seq)
 		return 0;
 
-	if (adev->family == AMDGPU_FAMILY_AI ||
-	    adev->family == AMDGPU_FAMILY_RV)
-		all_hub = true;
-
+	/*
+	 * SDMA and VCN/JPEG do not share a TLB. A command submitted with
+	 * AMDGPU_CS can run on either, so every hub has to drop the old
+	 * translation. Flushing a hub that was already clean is harmless.
+	 */
 	return amdgpu_gmc_flush_gpu_tlb_pasid_xccs(adev, vm->pasid, flush_type,
-						   all_hub, xcc_mask);
+						   true, xcc_mask);
 }
 
 /**
@@ -2660,6 +2815,12 @@ int amdgpu_vm_init(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 	for (i = 0; i < AMDGPU_MAX_VMHUBS; i++)
 		vm->reserved_vmid[i] = NULL;
 
+	spin_lock_init(&vm->cs_lock);
+	INIT_LIST_HEAD(&vm->cs_tickets);
+	init_waitqueue_head(&vm->cs_blocked_wq);
+	init_waitqueue_head(&vm->cs_idle_wq);
+	vm->cs_blocked = 0;
+
 	vm->trap_obj = NULL;
 
 	amdgpu_vm_bo_status_init(&vm->kernel);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
index df889e4d0d884..4f9e8e7f00a60 100644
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
@@ -377,6 +378,19 @@ struct amdgpu_vm {
 	struct ttm_lru_bulk_move lru_bulk_move;
 	/* Flag to indicate if VM is used for compute */
 	bool			is_compute_context;
+
+	/*
+	 * Command submissions that have passed the KFD invalidation gate and
+	 * have not yet finished attaching their fences to the root page
+	 * directory. The notifier blocks new entries, waits until every other
+	 * thread has dropped its ticket, then updates page tables.
+	 * Protected by cs_lock.
+	 */
+	spinlock_t		cs_lock;
+	struct list_head	cs_tickets;
+	unsigned int		cs_blocked;
+	wait_queue_head_t	cs_blocked_wq;
+	wait_queue_head_t	cs_idle_wq;
 	/* Flag to indicate that page tables are for NPA mappings */
 	bool			is_npa;
 	/* Flag to indicate if VM needs a TLB fence (KFD or KGD) */
@@ -392,6 +406,13 @@ struct amdgpu_vm {
 	struct amdgpu_trap_obj *trap_obj;
 };
 
+/* One ioctl. Lives on the submitter's stack. */
+struct amdgpu_vm_cs_ticket {
+	struct task_struct	*task;
+	struct list_head	node;
+	bool			invalidated;
+};
+
 struct amdgpu_vm_manager {
 	/* Handling of VMIDs */
 	struct amdgpu_kq_vmid_mgr		id_mgr[AMDGPU_MAX_VMHUBS];
@@ -474,6 +495,11 @@ int amdgpu_vm_flush_compute_tlb(struct amdgpu_device *adev,
 				struct amdgpu_vm *vm,
 				uint32_t flush_type,
 				uint32_t xcc_mask);
+int amdgpu_vm_cs_begin(struct amdgpu_vm *vm, struct amdgpu_vm_cs_ticket *ticket);
+void amdgpu_vm_cs_end(struct amdgpu_vm *vm, struct amdgpu_vm_cs_ticket *ticket);
+void amdgpu_vm_block_cs(struct amdgpu_vm *vm);
+void amdgpu_vm_wait_cs_fences(struct amdgpu_vm *vm);
+void amdgpu_vm_unblock_cs(struct amdgpu_vm *vm);
 void amdgpu_vm_bo_base_init(struct amdgpu_vm_bo_base *base,
 			    struct amdgpu_vm *vm, struct amdgpu_bo *bo);
 int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index 3356894ded960..fdf3286e12523 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -2108,6 +2108,93 @@ static void svm_range_restore_work(struct work_struct *work)
  * restart to ensure to get the latest CPU pages mapping to GPU, then start
  * the queues.
  */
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
+ * Finish kernel-queue jobs that still use this range, then drop the GPU
+ * translation before the notifier returns. A fence wait alone leaves the
+ * page tables valid on the eviction path.
+ */
+static void svm_range_invalidate_cs(struct svm_range *prange,
+				    struct kfd_process *p,
+				    unsigned long start, unsigned long last,
+				    uint32_t trigger)
+{
+	DECLARE_BITMAP(gpus, MAX_GPU_INSTANCE);
+	struct svm_range *pchild;
+	unsigned long s, l;
+
+	bitmap_copy(gpus, prange->bitmap_mapped, MAX_GPU_INSTANCE);
+	list_for_each_entry(pchild, &prange->child_list, child_list)
+		bitmap_or(gpus, gpus, pchild->bitmap_mapped, MAX_GPU_INSTANCE);
+	if (bitmap_empty(gpus, MAX_GPU_INSTANCE))
+		return;
+
+	svm_range_block_cs(p, gpus);
+	svm_range_wait_cs(p, gpus);
+
+	list_for_each_entry(pchild, &prange->child_list, child_list) {
+		mutex_lock_nested(&pchild->lock, 1);
+		s = max(start, pchild->start);
+		l = min(last, pchild->last);
+		if (l >= s)
+			svm_range_unmap_from_gpus(pchild, s, l, gpus, trigger);
+		mutex_unlock(&pchild->lock);
+	}
+
+	s = max(start, prange->start);
+	l = min(last, prange->last);
+	if (l >= s)
+		svm_range_unmap_from_gpus(prange, s, l, gpus, trigger);
+
+	svm_range_unblock_cs(p, gpus);
+}
+
 static int
 svm_range_evict(struct svm_range *prange, struct mm_struct *mm,
 		unsigned long start, unsigned long last,
@@ -2116,16 +2203,23 @@ svm_range_evict(struct svm_range *prange, struct mm_struct *mm,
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
@@ -2167,34 +2261,24 @@ svm_range_evict(struct svm_range *prange, struct mm_struct *mm,
 				pr_debug("failed to quiesce KFD\n");
 
 			pr_debug("schedule to restore svm %p ranges\n", svms);
-			queue_delayed_work(system_freezable_wq, &svms->restore_work,
-					   msecs_to_jiffies(AMDGPU_SVM_RANGE_RESTORE_DELAY_MS));
+			queue_restore = true;
 		}
 		mutex_unlock(&svms->evict_lock);
+		/*
+		 * The drain waits for an ioctl to finish. That ioctl can be
+		 * the thread that takes evict_lock next, so drop the lock
+		 * before waiting. Restore rewrites the page tables, so it
+		 * has to be queued after they have been cleared.
+		 */
+		svm_range_invalidate_cs(prange, p, start, last, trigger);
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
+		svm_range_invalidate_cs(prange, p, start, last, trigger);
 	}
 
 	return r;
-- 
2.43.0

