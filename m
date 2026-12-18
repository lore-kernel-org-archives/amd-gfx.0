Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E1B606A68D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 16:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Yn+bel8b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 93FF61138B6;
	Fri, 18 Dec 2026 16:41:57 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013013.outbound.protection.outlook.com
 [40.107.201.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E62CB1138AF
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 16:41:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=suI4jYTRzr47xiCyD6anJFSAeWVropZ6tIpM/S3cPdsWNLwvWN+J2Ud9LKM4kSsNnRGpB5dE8kM/6Xd98G46+J0LtdK4pjFtT7KEGNuPrXSIGs7KIkfCML8r2OIvl8LgVA5316x/5DP7ppHgFBTzSNZbwxcONhve2Ewzs8D5ykxkbYE9HQ7Cj6BYBacg2xsZoteC7BO5AiKfzl9D44iEI5OmbYE0yG2YRmbglPPfzYIjI/tpV4pS+LssYIFQvgW9SULsNpiSBSkEcCFZiLX2jHTIWLUeZw2Q2iZUxx/Q5OTeSW7mTpdvYUdK6QIdkmSUU4mXrzH3Yy9X0QlAQi0nVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8NN2+hcK+4MIxDmMWb7o8VE1+F3B7ZATyMlt1XkNv7Y=;
 b=AJcUb5YhYIhyH8IdLhCWcLmwgCObPrWQcaIcuqRDnY9+SRZTnw+X5nKHmpPvmimKdDn3f1qQXflBUzR0wDfrgyrxDyiWVNVwkcyssvD/PIFzu765CjA5zG/cJkTO3cC1bROYrabWaycuHvVeFFjXySwgNJblKiKNYNwnysfGusHk1BfkJU9R9LADUo+sTwYSRCRsa4/LtByxm2FTDNqcUHTDHRFtY2oeiRUIGDoU3SU5fvu0c7v4vNV0v1Is2n/LevnSZQehvQ41BUr0tY+HcTQtjjgDEeLFpmlfzA1f+IBVvxLB1Igsb4/akpphpwAmWgr5M0EHVB6JR+odkrBULg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8NN2+hcK+4MIxDmMWb7o8VE1+F3B7ZATyMlt1XkNv7Y=;
 b=Yn+bel8b/tAlyRZPsogPL7cNXkdXpEmLAsUSKMgmQFuMJbwhMplLfxPkDAAadKyxvUQqGMfjXhEqJdhG6zOE+0UdJfuJgvQH1f9cKQg/+rLzbL2U8EP8+5ho/l0nHXR1S1/QjdIZunFJg0pnRchIggTT/cCe1/LKyigJXRIGCY4=
Received: from BYAPR02CA0037.namprd02.prod.outlook.com (2603:10b6:a03:54::38)
 by MN0PR12MB6151.namprd12.prod.outlook.com (2603:10b6:208:3c5::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 16:41:45 +0000
Received: from SJ1PEPF000026C7.namprd04.prod.outlook.com
 (2603:10b6:a03:54:cafe::25) by BYAPR02CA0037.outlook.office365.com
 (2603:10b6:a03:54::38) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 16:41:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000026C7.mail.protection.outlook.com (10.167.244.104) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 16:41:39 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 10:41:38 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Fri, 18 Dec
 2026 08:41:38 -0800
Received: from Xiaogang-ROCM-Dev.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Fri, 18 Dec 2026 10:41:38 -0600
From: Xiaogang.Chen <xiaogang.chen@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Xiaogang Chen <xiaogang.chen@amd.com>
Subject: [PATCH v7 1/3] drm/amdkfd: Add awareness of THP of device and system
 RAM in kfd svm driver
Date: Fri, 18 Dec 2026 10:42:53 -0600
Message-ID: <20261218164255.234115-2-xiaogang.chen@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218164255.234115-1-xiaogang.chen@amd.com>
References: <20261218164255.234115-1-xiaogang.chen@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C7:EE_|MN0PR12MB6151:EE_
X-MS-Office365-Filtering-Correlation-Id: d00228a7-83fd-4633-1826-08df5d25ca34
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|36860700016|1800799024|82310400026|22082099003|18002099003|261022105027099003|261102123227099003|10067099003|261102130727099003|261022113327099003|261009223027099003|261028144727099003|261021123027099003|261021121427099003|261022075727099003|261026121527099003|261026140227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: YNPAZzdN9EI260NPNuj0ZVdU0dMX+fO4NMkPsaUseC5rkOb8pM5lEY7re6KQb60antbGuI2ahZdUmbKc7MU+EwbNeBDlu2aq8dtWVq4+FaLBVnQuLo581YztIw9/7iwCFNQpmBrj6Jh8vs3ebFjWyk8NnmvM9NsFvGR0uMIl+Q6EivgcDAUqVakbuP1ZQ6BQkF/c9hBBlxbuRHEGEO1H2pHN7SCMp8YAmwp6wJ+cjq/gPORKDWpEoWgVdQtfp4hvYlayxTwUxsEnwDUscJLYc8RAKxcGME4dd+frhRTDyyNOGxvXRfcTL5aT3sdXsEGB83XnaPC9C6kKAqysaVvFw/JF2+tLPW3teTbiGp8JKxwFEUBx1fp54aFunbzWb0Yhlrq4x9qfTe9UCAvbWoGdHNRoT3uUtyO+Pew9QFNKZMUBqYYwijCYAUh+d2c6LQMtFRSMhMyu+L4/iosEghvVl0IbDcccNIrEUbrR9OJzVrC2y/k6KarYsLymAirFWGlB1vnjS3jR7qsqQTH+oCgc6RBf+Z12b+SnI8YodQUNoJFkwE0stCizXNRs5Lyke1QfXv38eIgMlkdcI/MRMrPb2289pRKItWvskxLXwsQJ9MUDXnnpsJgbyNo60e9LeAGoQfIjRznkBfTGmT+WWXrK/p3Bsk1CPELVmbwu8I6pyXlha08kxchihY4ufbZFnFApRdm2MD4yk1YtwHmqLEUrNw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(36860700016)(1800799024)(82310400026)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(10067099003)(261102130727099003)(261022113327099003)(261009223027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261026140227099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: jSpaUr7+dz/ZFcL+hztQQpm9aUCbufMTHySIsilH/m1y5QVK229jooCoVFqMBt57/5t05MvWLy57bExtJGNSp/MyuB6FR2IFgzOtOAo67LheIXUTB6VqUhHRJFToZ3MhunV6/qy6K8YkPino54YWLpQuPJvv09Hl48UXcNiq6L+GFTGeamCQRG0x6mqOoqEdLuMVsDpHNfmfGJ7X+JKgCPVitxGfBT16VVWQ8uqeeIFa/EetO4O4+wqfYVPWv6vZUAuFXO12kTgb8HeU+lPRs3vyXav0hxzI6oRegW0M2vVwF0IKNra7ybkV7fScnY/CgneQ8AYw5yIr2IkBXuGgzcmIobwia2HEnoxpzL88/sYZ+SdNHYOg8zPxFszP8cySe+VPsjqJCuBWQqiptO2ciGPuy4qmdC9K7FvbqYLa/Pn8YjtSbSc7mFntSNk9Uz5t
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:41:39.6215 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d00228a7-83fd-4633-1826-08df5d25ca34
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C7.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6151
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
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c     | 43 +++++++++--
 drivers/gpu/drm/amd/amdkfd/kfd_svm.h     |  5 ++
 3 files changed, 120 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
index 18652ecc0eb9..09e5eba94ed2 100644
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
+		    migrate->src[i] & MIGRATE_PFN_MIGRATE) {
+
+			if (thp_migration_supported() &&
+			    migrate->dst[i] & MIGRATE_PFN_COMPOUND)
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
@@ -625,6 +673,7 @@ svm_migrate_ram_to_vram(struct svm_range *prange, uint32_t best_loc,
 	return r < 0 ? r : 0;
 }
 
+/* folio can be compound folio or single page */
 static void svm_migrate_folio_free(struct folio *folio)
 {
 	struct page *page = &folio->page;
@@ -687,7 +736,7 @@ svm_migrate_copy_to_ram(struct amdgpu_device *adev, struct svm_range *prange,
 			j = 0;
 		}
 
-		dpage = svm_migrate_get_sys_page(migrate->vma, addr);
+		dpage = svm_migrate_get_sys_page(migrate->vma, addr, 0);
 		if (!dpage) {
 			pr_debug("failed get page svms 0x%p [0x%lx 0x%lx]\n",
 				 prange->svms, prange->start, prange->last);
@@ -1102,9 +1151,28 @@ static vm_fault_t svm_migrate_to_ram(struct vm_fault *vmf)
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
index fe4e33e06a6a..fc1ac33d6c4e 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -165,6 +165,7 @@ svm_range_dma_map_dev(struct amdgpu_device *adev, struct svm_range *prange,
 	dma_addr_t *addr = prange->dma_addr[gpuidx];
 	struct device *dev = adev->dev;
 	void *zone_device_data;
+	struct folio *folio;
 	struct page *page;
 	int i, r;
 
@@ -190,8 +191,9 @@ svm_range_dma_map_dev(struct amdgpu_device *adev, struct svm_range *prange,
 			dma_unmap_page(dev, addr[i], PAGE_SIZE, dir);
 
 		page = hmm_pfn_to_page(hmm_pfns[i]);
+		folio = page_folio(page);
 		if (zone_device_data && is_zone_device_page(page) &&
-		    page->zone_device_data == zone_device_data) {
+		    folio->page.zone_device_data == zone_device_data) {
 			struct amdgpu_device *bo_adev = prange->svm_bo->node->adev;
 
 			addr[i] = (hmm_pfns[i] << PAGE_SHIFT) +
@@ -267,7 +269,16 @@ void svm_range_dma_unmap_dev(struct device *dev, dma_addr_t *dma_addr,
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
@@ -609,10 +620,20 @@ svm_range_vram_node_new(struct kfd_node *node, struct svm_range *prange,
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
@@ -624,9 +645,16 @@ svm_range_vram_node_new(struct kfd_node *node, struct svm_range *prange,
 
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
@@ -994,6 +1022,7 @@ svm_range_copy_array(void *psrc, size_t size, uint64_t num_elements,
 	*vram_pages = 0;
 	for (i = 0; i < num_elements; i++) {
 		dma_addr_t *temp;
+
 		temp = (dma_addr_t *)dst + i;
 		*temp = *((dma_addr_t *)src + i);
 		if (*temp&SVM_RANGE_VRAM_DOMAIN)
@@ -1706,7 +1735,7 @@ static int svm_range_reserve_bos(struct svm_validate_context *ctx, bool intr)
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

