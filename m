Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F67A606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 20:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HLfso8/O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D574D10ED9F;
	Tue, 15 Dec 2026 20:19:34 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012010.outbound.protection.outlook.com
 [40.107.200.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D510F10E90F
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 20:19:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ovkjkx19wjhQLvWKIQoDrIrdkr4XLKQCJdzlwo68tHPZW+BvozE9zf8eaksCPQch6rPuTZM9zzhVs9gD8qcfF99yTmZg+ckmc6784cQ2besuJJNQP7yYM7Q3esBQs8F/ohgmJcUqE4Eb3+FSBbovgMDsDLMtqzpHUTCuSRkjnHKa90eIgmIjcMjyLTo39Hw/+YiGhk7crUYqYEtU1Xvj+3c/PAEsxLQ+HqVQBCO3LI/FQHiqCJJ1RhMwM+ZGa8jFXtqo04T+X6qDN+wvwhP09N8bdcaKxpmEqURhhlXAE92WYZ8v3eyXvAgK//lAVrH3LQU2nZuf0KgjCRcWcq/dPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xLsTDPhRO015zAxT1NLw5EtltX/0+pDFV0wVQwLpoqc=;
 b=bkggpNl6UU8+5aqL5+AUGTvoL7tX23bUvPbSCT0ZjVQXx1VEsE2FguYEVxwc6993KxWe4D9667aT2+q5Bu61FY4I9pMnkzghpxQVaRjlalKEoRH4b7iZYQbnB9kZIgVegP2pCMQqzqU22oPbp6OJyZGrphGY0LNy0zfUtE+IquvfxwRWbuDRPxxwYNhBweBS/kpL5ooH9ELhLOC92uqYL8QNtbSSF/crPJXi8f9BaxbpqA2Jz0pw7KjqZhPHcg8ALQwsfOxhEwOsAAiRDISrFon97P+T17pKpcovMq6aR3zJdZwRnwdVv8o5VaCEFhRXmeTVk+Nitl9xSw9+imIKig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xLsTDPhRO015zAxT1NLw5EtltX/0+pDFV0wVQwLpoqc=;
 b=HLfso8/OJ0WqajUZnBb4OhGwQncpO0iqfMpyTv1QDHiGg99F3NKCee3KHhCKt8YfVLuNRCjbZdL9owShm+cSQ0BA5OmDn233U8/WutC1WuTOEKEDUPCEW1+kswwuL+aB5m1PbimJoD23YnuUr7l+fpoHiK3xWrtPm7JjmkC9kDs=
Received: from PH7PR03CA0003.namprd03.prod.outlook.com (2603:10b6:510:339::8)
 by CY5PR12MB6321.namprd12.prod.outlook.com (2603:10b6:930:22::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 20:19:23 +0000
Received: from SJ1PEPF000026C8.namprd04.prod.outlook.com
 (2603:10b6:510:339:cafe::2c) by PH7PR03CA0003.outlook.office365.com
 (2603:10b6:510:339::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 20:19:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000026C8.mail.protection.outlook.com (10.167.244.105) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 20:19:22 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 14:19:20 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Tue, 15 Dec
 2026 12:19:19 -0800
Received: from Xiaogang-ROCM-Dev.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Tue, 15 Dec 2026 14:19:19 -0600
From: Xiaogang.Chen <xiaogang.chen@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Xiaogang Chen <xiaogang.chen@amd.com>
Subject: [PATCH v6 1/3] drm/amdkfd: Add awareness of THP of device and system
 RAM in kfd svm driver
Date: Tue, 15 Dec 2026 14:20:45 -0600
Message-ID: <20261215202047.292294-2-xiaogang.chen@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215202047.292294-1-xiaogang.chen@amd.com>
References: <20261215202047.292294-1-xiaogang.chen@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C8:EE_|CY5PR12MB6321:EE_
X-MS-Office365-Filtering-Correlation-Id: 9dbb2a0c-b567-41bb-8629-08df5ae8b4dc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|18002099003|22082099003|10067099003|261026121527099003|261021123027099003|261026140227099003|261022105027099003|261022113327099003|261028144727099003|261021121427099003|261022075727099003|261102130727099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: DL1h1eoMEuEaTNas9O/l7+6ODRulkwU7sQUB9168xlxpGu3INGvzT1n6NYbRnq8a8fbqtQFxN5KUCxHhZrZPvqL9738WMsQ/lLXbc3sxaD9arXFKAIRbENw9VkV2b5wi5XhSdr5W4UFSHd4GHmAsZZaEQGXksqsSjDIU1zqftKvuhPTELxqY12AUXqTeqXHTNdTxBq1tFkKEXGKHbWD4avFB45f+6bvAK+ViQFFiulGBdqE8fhKtLSi++wRi5RhCJE0Ld0DMwRVQFe+e2GCCQy+FMXFNJYlgQBbIKwhFR79mgyqwr87uKOugCsEF4rT+p2ZCY7pudnpyRIB7g2Cp4PsRn1ku2eXg/pPGV6ShIH5WUx2XGw/gJ8E9rRp2C66fetxySoh4LP6MSf5tkEfQPs/+7a6CxhKIbd0nkhTFFxzTvebS8hUqbxdYOBkpJlodlsD5AnZAwivX9JPtoinxHDOF9FaJCPxtwAZ0mKugrywNJY3WYVLbas2Pz7iRAHLiN0MGlb0GKJcWerk7bz9pw62CsAIgtRLcHsZ6GTMGHBb56t9opKptQLB/XyLioIFU5IVA5pESaw2OgYr2INo91dXDjRUESjEOCbRfXYOZBHIECwg2K73CNgQNPJmI0S6hSqHR9SwFmhyGnHcUFcNmOq4mh9ySA4haBUYat5cdbJ7By1aX/EHbBz0CwrWihXI1SO6uSyb6qO5qvbsBaiLkzA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261026121527099003)(261021123027099003)(261026140227099003)(261022105027099003)(261022113327099003)(261028144727099003)(261021121427099003)(261022075727099003)(261102130727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ziwOkfsncXhRQxJGzoEEH7YfmgJsT66PsPKRBhN8Ldhrx9RYjrtk/m7WKWlV7JGnvmSTcp8MjJl+z2PmyHif2S/tSq2NH4fWlF07lqTn7dE88oKgZyA/MLeHQKgFilhU2jOUYRaabIhDOkoU5HFD/HFIAqJyIaUrVX8Q2ApxJuywpoks0OFLSxs8vNXKBdmWIbq5gfHsbSwsE2Ti0p/jC8AdrhEaXG3tnpY6/OSa4/Sfi30APT6aGxUhAEG3iW7+RsZF0CcPxHzpygZ56OSLAOabYtKKS/Kd06Uef6RvcvqUcvqrwoiHOYkMlyUUnZNJiKbiF7LVFhq8eWDxSC5+fYCmgZ8ISGTkc2cX1YgTQTQV1gk1ETd21H8XZSQe2ZYEHPNADqP2vPcq1GKMxKC7IL9aHPBkPu36hgOG8sN+wONEt9dSIW4uBCLiTTUQDyHS
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:19:22.2160 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9dbb2a0c-b567-41bb-8629-08df5ae8b4dc
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C8.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6321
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xiaogang Chen <xiaogang.chen@amd.com>

Extend kfd/svm functions to allocate HPAGE_PMD_SIZE based device memory by
buddy allocator, each drm_buddy_block is HPAGE_PMD_SIZE aligned; and to
allocate THP system ram by vma_alloc_folio.

Introduce SVM_RANGE_DMA_THP flag that indicates dma map of THP. THP dma
addresss will use this flag.

Add dev_pagemap_ops->folio_split callback that is called by folio_split when
core MM splits device memory folio.

Reset compound folio of device memory after it got released from core HMM.
So, TTM can reuse this VRAM as 4K pages on next range.

These are preparations for following support for (THP) migration of zone
device-private memory, no function change.

Signed-off-by: Xiaogang Chen <xiaogang.chen@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c | 90 +++++++++++++++++++++---
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c     | 39 ++++++++--
 drivers/gpu/drm/amd/amdkfd/kfd_svm.h     |  5 ++
 3 files changed, 117 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
index 1eb92ac6eb05..c2d62057a7f9 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
@@ -219,16 +219,23 @@ svm_migrate_addr_to_pfn(struct amdgpu_device *adev, unsigned long addr)
 }
 
 static void
-svm_migrate_get_vram_page(struct svm_range *prange, unsigned long pfn)
+svm_migrate_get_vram_page(struct svm_range *prange, unsigned long pfn,
+			   int order, struct dev_pagemap *pgmap)
 {
-	struct page *page;
+	struct page *page = pfn_to_page(pfn);
 
-	page = pfn_to_page(pfn);
-	svm_range_bo_ref(prange->svm_bo);
+	/* Init this pfn, not page_folio() — that follows
+	 * a leftover tail to the old head.
+	 */
+	zone_device_folio_init((struct folio *)page, pgmap, order);
+	/* folio_set_zone_device_data restricts to device private folio
+	 * set page->zone_device_data directly
+	 */
 	page->zone_device_data = prange->svm_bo;
-	zone_device_page_init(page, page_pgmap(page), 0);
+	svm_range_bo_ref(prange->svm_bo);
 }
 
+
 static void
 svm_migrate_put_vram_page(struct amdgpu_device *adev, unsigned long addr)
 {
@@ -249,11 +256,45 @@ svm_migrate_addr(struct amdgpu_device *adev, struct page *page)
 }
 
 static struct page *
-svm_migrate_get_sys_page(struct vm_area_struct *vma, unsigned long addr)
+svm_migrate_get_sys_page(struct vm_area_struct *vma, unsigned long addr,
+			  unsigned long order)
 {
 	struct page *page;
 
-	page = alloc_page_vma(GFP_HIGHUSER, vma, addr);
+	if (order) {
+#ifdef CONFIG_TRANSPARENT_HUGEPAGE
+		struct folio *folio;
+		gfp_t gfp;
+
+		/*
+		 * Honour MADV_NOHUGEPAGE and prctl(PR_SET_THP_DISABLE). The
+		 * sysfs THP policy (thp_vma_allowable_orders()) and
+		 * vma_thp_gfp_mask() are not exported to modules.
+		 */
+		if (vma_thp_disabled(vma, vma->vm_flags, false))
+			return NULL;
+
+		/*
+		 * Used by every VRAM to RAM migration (CPU/GPU fault,
+		 * prefetch, TTM eviction), and the caller falls back to 4K
+		 * pages on failure. Fail fast like the default "madvise"
+		 * defrag policy: no direct reclaim or compaction unless the
+		 * VMA asked for huge pages. Eviction in particular runs under
+		 * memory pressure, where compaction stalls are most costly.
+		 */
+		gfp = GFP_TRANSHUGE_LIGHT;
+		if (vma->vm_flags & VM_HUGEPAGE)
+			gfp |= __GFP_DIRECT_RECLAIM;
+
+		folio = vma_alloc_folio(gfp, order, vma, addr);
+		page = folio ? folio_page(folio, 0) : NULL;
+#else
+		return NULL;
+#endif
+	} else {
+		page = alloc_page_vma(GFP_HIGHUSER, vma, addr);
+	}
+
 	if (page)
 		lock_page(page);
 
@@ -267,8 +308,14 @@ static unsigned long svm_migrate_successful_pages(struct migrate_vma *migrate)
 
 	for (i = 0; i < migrate->npages; i++) {
 		if (migrate->dst[i] & MIGRATE_PFN_VALID &&
-		    migrate->src[i] & MIGRATE_PFN_MIGRATE)
-			mpages++;
+			migrate->src[i] & MIGRATE_PFN_MIGRATE) {
+
+			if (thp_migration_supported() &&
+				migrate->dst[i] & MIGRATE_PFN_COMPOUND)
+				mpages += SVM_PMD_NR;
+			else
+				mpages++;
+		}
 	}
 	return mpages;
 }
@@ -280,6 +327,7 @@ svm_migrate_copy_to_vram(struct kfd_node *node, struct svm_range *prange,
 {
 	u64 npages = migrate->npages;
 	struct amdgpu_device *adev = node->adev;
+	struct dev_pagemap *pgmap = &adev->kfd.pgmap;
 	struct device *dev = adev->dev;
 	struct amdgpu_res_cursor cursor;
 	u64 mpages = 0;
@@ -312,7 +360,7 @@ svm_migrate_copy_to_vram(struct kfd_node *node, struct svm_range *prange,
 				migrate->dst[i] = 0;
 				spage = NULL;
 			} else {
-				svm_migrate_get_vram_page(prange, migrate->dst[i]);
+				svm_migrate_get_vram_page(prange, migrate->dst[i], 0, pgmap);
 				migrate->dst[i] = migrate_pfn(migrate->dst[i]);
 				mpages++;
 			}
@@ -626,6 +674,7 @@ svm_migrate_ram_to_vram(struct svm_range *prange, uint32_t best_loc,
 	return r < 0 ? r : 0;
 }
 
+/* folio can be compound folio or single page */
 static void svm_migrate_folio_free(struct folio *folio)
 {
 	struct page *page = &folio->page;
@@ -688,7 +737,7 @@ svm_migrate_copy_to_ram(struct amdgpu_device *adev, struct svm_range *prange,
 			j = 0;
 		}
 
-		dpage = svm_migrate_get_sys_page(migrate->vma, addr);
+		dpage = svm_migrate_get_sys_page(migrate->vma, addr, 0);
 		if (!dpage) {
 			pr_debug("failed get page svms 0x%p [0x%lx 0x%lx]\n",
 				 prange->svms, prange->start, prange->last);
@@ -1091,9 +1140,28 @@ static vm_fault_t svm_migrate_to_ram(struct vm_fault *vmf)
 	return r ? VM_FAULT_SIGBUS : 0;
 }
 
+static void svm_migrate_folio_split(struct folio *head, struct folio *tail)
+{
+	struct svm_range_bo *svm_bo;
+
+	if (tail == NULL)
+		return;
+
+	tail->pgmap = head->pgmap;
+	tail->mapping = head->mapping;
+
+	/* folio_zone_device_data and folio_set_zone_device_data restrict
+	 * to device private folio, set values directly
+	 */
+	svm_bo = head->page.zone_device_data;
+	tail->page.zone_device_data = svm_bo;
+	svm_range_bo_ref(svm_bo);
+}
+
 static const struct dev_pagemap_ops svm_migrate_pgmap_ops = {
 	.folio_free		= svm_migrate_folio_free,
 	.migrate_to_ram		= svm_migrate_to_ram,
+	.folio_split		= svm_migrate_folio_split,
 };
 
 /* Each VRAM page uses sizeof(struct page) on system memory */
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index 421d3f65fcf1..0110d7584919 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -246,7 +246,16 @@ void svm_range_dma_unmap_dev(struct device *dev, dma_addr_t *dma_addr,
 		if (!svm_is_valid_dma_mapping_addr(dev, dma_addr[i]))
 			continue;
 		pr_debug_ratelimited("unmap 0x%llx\n", dma_addr[i] >> PAGE_SHIFT);
-		dma_unmap_page(dev, dma_addr[i], PAGE_SIZE, dir);
+
+		/* dma unmap of THP */
+		if (thp_migration_supported() && dma_addr[i] & SVM_RANGE_DMA_THP) {
+			dma_addr[i] &= ~SVM_RANGE_DMA_THP;
+			dma_unmap_page(dev, dma_addr[i], PAGE_SIZE*SVM_PMD_NR,
+				       DMA_BIDIRECTIONAL);
+		} else {
+			dma_unmap_page(dev, dma_addr[i], PAGE_SIZE, dir);
+		}
+
 		dma_addr[i] = 0;
 	}
 }
@@ -579,10 +588,20 @@ svm_range_vram_node_new(struct kfd_node *node, struct svm_range *prange,
 	}
 
 	memset(&bp, 0, sizeof(bp));
+	/*
+	 * Keep bp.size equal to the prange size so it matches the
+	 * amdgpu_amdkfd_reserve_mem_limit() reservation made by the caller.
+	 * A 2MB byte_align makes the VRAM manager allocate 2MB-aligned 2MB
+	 * buddy blocks and trim only the last one to the requested size, so
+	 * every full 2MB chunk can still back a device THP.
+	 */
 	bp.size = prange->npages * PAGE_SIZE;
+	if (thp_migration_supported() && prange->npages >= SVM_PMD_NR)
+		bp.byte_align = PMD_SIZE;
+	else
+		bp.byte_align = PAGE_SIZE;
 	bp.bo_ptr_size = sizeof(struct svm_range_bo);
 	bp.destroy = svm_range_bo_destroy;
-	bp.byte_align = PAGE_SIZE;
 	bp.domain = AMDGPU_GEM_DOMAIN_VRAM;
 	bp.flags = AMDGPU_GEM_CREATE_NO_CPU_ACCESS;
 	bp.flags |= clear ? AMDGPU_GEM_CREATE_VRAM_CLEARED : 0;
@@ -594,9 +613,16 @@ svm_range_vram_node_new(struct kfd_node *node, struct svm_range *prange,
 
 	r = amdgpu_bo_create(node->adev, &bp, &bo);
 	if (r) {
-		pr_debug("failed %d to create bo\n", r);
-		mmput(mm);
-		goto create_bo_failed;
+		if (thp_migration_supported() && bp.byte_align == PMD_SIZE) {
+			/* fall back PAGE_SIZE granularity */
+			bp.byte_align = PAGE_SIZE;
+			r = amdgpu_bo_create(node->adev, &bp, &bo);
+		}
+		if (r) {
+			pr_debug("failed %d to create bo\n", r);
+			mmput(mm);
+			goto create_bo_failed;
+		}
 	}
 
 	svm_bo = to_svm_range_bo(bo);
@@ -957,6 +983,7 @@ svm_range_copy_array(void *psrc, size_t size, uint64_t num_elements,
 	*vram_pages = 0;
 	for (i = 0; i < num_elements; i++) {
 		dma_addr_t *temp;
+
 		temp = (dma_addr_t *)dst + i;
 		*temp = *((dma_addr_t *)src + i);
 		if (*temp&SVM_RANGE_VRAM_DOMAIN)
@@ -1675,7 +1702,7 @@ static int svm_range_reserve_bos(struct svm_validate_context *ctx, bool intr)
 	uint32_t gpuidx;
 	int r;
 
-	drm_exec_init(&ctx->exec, intr ? DRM_EXEC_INTERRUPTIBLE_WAIT: 0, 0);
+	drm_exec_init(&ctx->exec, intr ? DRM_EXEC_INTERRUPTIBLE_WAIT : 0, 0);
 	drm_exec_until_all_locked(&ctx->exec) {
 		for_each_set_bit(gpuidx, ctx->bitmap, MAX_GPU_INSTANCE) {
 			pdd = kfd_process_device_from_gpuidx(ctx->process, gpuidx);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.h b/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
index 38744e716f74..bc0edf1bb819 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
@@ -34,7 +34,12 @@
 #include "amdgpu.h"
 #include "kfd_priv.h"
 
+/* Pages in a PMD-mapped folio; valid with or without THP */
+#define SVM_PMD_NR      (1UL << PMD_ORDER)
+
 #define SVM_RANGE_VRAM_DOMAIN (1UL << 0)
+#define SVM_RANGE_DMA_THP (1UL << 1)
+
 #define SVM_ADEV_PGMAP_OWNER(adev)\
 			((adev)->hive ? (void *)(adev)->hive : (void *)(adev))
 
-- 
2.34.1

