Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48158606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 20:02:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IsP9S+p1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D04BC10E421;
	Tue,  1 Dec 2026 20:02:26 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013024.outbound.protection.outlook.com
 [40.93.201.24])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B43110E421
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 20:02:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jvTmD8Ep055KzU47+ajG+IV/BRto8Q3MdJCrRUx8lv1DtAQjoEIUe/P2HMRYzdOG4/8lYw6NmFRMVnHB2B4WWAxhsAHMbPOtJ6mlesNFbd4aRiVkKt8npfkjT4AHoHOk1Pof08BVwQkKzFYL7xNjTx5pOm8wCbBibdOOaVFz/KJasLRAKLA7yXHQ/YRi3kuhMHOQ8rRyzQXh1Yo/kF+NmnXbCp7HejX/aQg2QyeR/5nt/OnphSsku30WnTcTc1irfJxKL15XyHnrlC9PFUp6EyhrMJ7s81cSDJgIQxwLgfR6/e4woY5Y95NWTpeTLtYp6WrSmLT6tvkHUVvBoyTbuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AVcuNBoAjBsLuhGVkNrVUDUXI5ioxNlO3eEUlj2JXUs=;
 b=K14u4ymF3/FWNKbvttyfuMgT75yHnFIBezWvqyG230f6a99tyNT1ndl1Ssgn0boX+JZDO6zOEGv27ImfSkDyS9I21WCbRH1etC7AgClMUuBIb1TPbkyLVXRU16uH21f19ehFVtNL60eyw3ZL2nGkssNtjoXmEi2yLV8+z78YnxVfhxGML/tYalOZkBXoq40Lf6ZsboqsW9tXhYiWZLYRO1719KLvHuBsZw7AtKXvCBbWClsG4WLZmbitcH3VzCvZuCvvMUVhCyTClwB2moi55lW/K03dMq/xLNv8GJ/jBTSy16A7wbpFEn6oDuJSQ/vx5LEH44EAOsSxvTh4h0LT5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AVcuNBoAjBsLuhGVkNrVUDUXI5ioxNlO3eEUlj2JXUs=;
 b=IsP9S+p1xD0ddIFyHmsbEs77zGYVZyus862sIcFHZ9SDCrXFOY646qPQGBuBizIONYEoyy1stYfCjPHTgNRyi5sMJuAwS37GcNDi6nmCdHU0lXyj6kzJ6COmrY2b+YCTBvmCCF5CjHCT4zAvabXkb1KjD0ObCadiGbLJ64dT6gk=
Received: from SJ0PR03CA0378.namprd03.prod.outlook.com (2603:10b6:a03:3a1::23)
 by SA1PR12MB7294.namprd12.prod.outlook.com (2603:10b6:806:2b8::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 20:02:11 +0000
Received: from BY1PEPF0002695C.namprd05.prod.outlook.com
 (2603:10b6:a03:3a1:cafe::8f) by SJ0PR03CA0378.outlook.office365.com
 (2603:10b6:a03:3a1::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 20:02:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BY1PEPF0002695C.mail.protection.outlook.com (10.167.244.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 20:02:10 +0000
Received: from eric-hp-elitebook-845-g7.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 14:01:59 -0600
From: Eric Huang <jinhuieric.huang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Philip.Yang@amd.com>, Eric Huang <jinhuieric.huang@amd.com>
Subject: [PATCH] drm/amdkfd: fix SVM GPU unmap bookkeeping on failed PTE
 invalidation
Date: Tue, 1 Dec 2026 15:01:36 -0500
Message-ID: <20261201200136.46039-1-jinhuieric.huang@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0002695C:EE_|SA1PR12MB7294:EE_
X-MS-Office365-Filtering-Correlation-Id: ac3e06bc-8f11-44e5-5707-08df4fe5fbfb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|18002099003|6133799003|261009223027099003|261022075727099003|56012099006|10067099003|261102123227099003|261028144727099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: VUQcIr0LpZGMgyzRNFdCRv6UUhUR/k7I/v8xusOff3+ltyARronhU2ERLqAEaTnsbH6SeR6atSrMFQyTLxiMv9a8yoNML19vOQXjdKnGLuVxF2SjUHR+xhpGsrusqXT3GDivzupGoY/Xx/l9sWuwu0/AmI2C6L5TVupTUbgKPbsX6EaqZmBgb1EL+cOyF8bH2dlgJFtPI4emWrHva+D+ZEmJ7zzVtZPlpQMCj0nidfJQuCUzBYNI6MDuYJ4k0HI/waD1yH/rImNsizgt+JBeJ2cr7/wEXVfnVDoAqw5LM9RENBfwdEn0A0ip6auKVZJ2+nPb7cOattIUk8tb5f3kqrLY/BQfTJRk/YPE36X8bdWAak7JYzlN3JeHMH1c0YhrnKHL+yZMlXnJu43Hoxhpkd1y5Q/YTrXBuUTQ8yLiz9opb4hOHFSHWyROpv0tkd/WAWUEHVJ+7LZvHQtqKHl2tcR+IJOWI7p45aidsbQ8RFakpv93aYDvvDlekDy0dAq3iUGC6RFytaRiRvQIqhkb7rvummHxvCqORxO6SA5k9hFrsIB4/FNYGq/CKuDBx2MA7EG6vj1i+KgRQrqgSCEFJ20qaAndZ27mOu7xL3NJPMkIeTUUPsnVZbuF/K4MXH0/BJNsi83d3Ca08isfibCqDub+2wCfPPbT5SWdr9JAICjfgeJB0HkMo/FdQCLpURe7xauchjArufWgGthsZt0+Ig==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(18002099003)(6133799003)(261009223027099003)(261022075727099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: dTnMF11ArmDU+fCiwOBLRB/H4qSmjTQqWPdCuL8VWPonE8hpnkFiIvvM557hmJgsHIERTaD9z+qmHNvVEZQtRwgz/7XApWLHEMX4thkpCNwJIGfHStN+XfRaFOR8ZrwJrIbYGgnS/rO9dx9DDh7IkFFb2fMw+TojN3lrIxWOIj5QV7AwnYyCRL343HvXyN1Je2px8m3TsJdILLXZ/TDpb13n8wLshJCy9Gg5XeAYhQ+QEZJpwatkRxVlpCzippKAMJo/89DqhS+mPdXCjdZdLbsFxMSja807A/WcKH8ibCJfSxuOSY/DEUr7MG32dwb3ofZIJwVQ3A7l6j/C+MVr5Txin8tvfpFKyguyJbuVkBah6iAXUWKIp387hIxT+TMVrMwvYVC6e0DLplOdwV6LS1bBDqdtYcZA8oPywFLlmBrIKEZxV3rraTWqZz/j8VEt
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:02:10.2550 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ac3e06bc-8f11-44e5-5707-08df4fe5fbfb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF0002695C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7294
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

svm_range_unmap_from_gpus() cleared bitmap_mapped for a GPU before
checking whether svm_range_unmap_from_gpu() actually succeeded. When
the GPU unmap failed (e.g. amdgpu_vm_ready() false because the VM was
being evicted), the bit was cleared anyway, so every later consumer of
bitmap_mapped (TLB flush decisions, svm_range_needs_unmap(), restore
and validate/map logic) believed this GPU had no mapping left, even
though its page table entries were still valid. The CPU pages behind
that SVM range can then be freed or reused while the GPU retains a
valid translation to them.

The failure was also invisible: svm_range_unmap_from_cpu(), called
from the MMU_NOTIFY_UNMAP path of the mmu_interval_notifier callback,
is void and discarded the int returned by svm_range_unmap_from_gpus().

Fix this by:
- Only clearing bitmap_mapped after svm_range_unmap_from_gpu()
  succeeds, so the bitmap keeps reflecting an unmap that didn't
  actually happen.
- Making svm_range_unmap_from_cpu() return the first failure from its
  svm_range_unmap_from_gpus() calls, and quiescing the process's
  queues on failure (the same fallback already used a few lines above
  for the "vital queue buffer" case), so GPU work can't run against
  the known-stale mapping before the next validate/restore cycle
  retries the unmap.
- Logging the failure from the notifier callback instead of silently
  dropping it.

Signed-off-by: Eric Huang <jinhuieric.huang@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c | 63 ++++++++++++++++++++--------
 1 file changed, 46 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index 32f2ca5b1fdfd..62e54153acab2 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -1477,12 +1477,6 @@ svm_range_unmap_from_gpus(struct svm_range *prange, unsigned long start,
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
@@ -1498,6 +1492,17 @@ svm_range_unmap_from_gpus(struct svm_range *prange, unsigned long start,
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
@@ -2660,7 +2665,7 @@ svm_range_unmap_split(struct svm_range *parent, struct svm_range *prange, unsign
 	}
 }
 
-static void
+static int
 svm_range_unmap_from_cpu(struct mm_struct *mm, struct svm_range *prange,
 			 unsigned long start, unsigned long last)
 {
@@ -2670,20 +2675,21 @@ svm_range_unmap_from_cpu(struct mm_struct *mm, struct svm_range *prange,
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
@@ -2697,17 +2703,37 @@ svm_range_unmap_from_cpu(struct mm_struct *mm, struct svm_range *prange,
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
+		/* GPU PTEs for this range could not be invalidated. Quiesce
+		 * the process's queues so GPU work can't run against the
+		 * stale mapping until the next validate/restore cycle
+		 * retries the unmap (bitmap_mapped is left set for any GPU
+		 * that failed above).
+		 */
+		pr_debug("failed %d to unmap svms 0x%p prange 0x%p [0x%lx 0x%lx] from gpu, quiescing queues\n",
+			r, svms, prange, start, last);
+		ret = kgd2kfd_quiesce_mm(mm, KFD_QUEUE_EVICTION_TRIGGER_SVM);
+		if (ret)
+			pr_debug("failed %d to quiesce KFD queues\n", ret);
+	}
+
 	if (unmap_parent)
 		svm_range_add_list_work(svms, prange, mm, SVM_OP_UNMAP_RANGE);
 	else
@@ -2716,6 +2742,7 @@ svm_range_unmap_from_cpu(struct mm_struct *mm, struct svm_range *prange,
 	schedule_deferred_list_work(svms);
 
 	kfd_unref_process(p);
+	return r;
 }
 
 /**
@@ -2767,7 +2794,9 @@ svm_range_cpu_invalidate_pagetables(struct mmu_interval_notifier *mni,
 
 	switch (range->event) {
 	case MMU_NOTIFY_UNMAP:
-		svm_range_unmap_from_cpu(mni->mm, prange, start, last);
+		if (svm_range_unmap_from_cpu(mni->mm, prange, start, last))
+			pr_warn("SVM failed to fully unmap svms 0x%p prange 0x%p [0x%lx 0x%lx] from GPU\n",
+				prange->svms, prange, start, last);
 		break;
 	default:
 		svm_range_evict(prange, mni->mm, start, last, range->event);
-- 
2.43.0

