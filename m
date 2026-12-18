Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF32606A689
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 16:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uQ7hEPqW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B33C1138AF;
	Fri, 18 Dec 2026 16:41:57 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013065.outbound.protection.outlook.com
 [40.107.201.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 947C11138B2
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 16:41:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=chZuwFmtpHkYT6HDwCxqGKBlCuKMGhwH9GcwbBzu1mU/1yklAMwcCi1LTgZxgQvWeixSGO0yJxLNjRxUx/gi/0W7MLd7jXwkOZhXC3BOpCPkzipDcHa8THksacQGSBX1KDY37zH/JyqEOMiVUfT5CWW7SYHu4NBPtHttuxU+bslLqsxIf7eu4m3S4u1ofnyLynxG7ioZnDo1Vue9i6s3PaZlKz1VSzClpgwa6D3D93Df+iGRT6BwAVr9DtsJSD8yyBDsC1w6klJlCM9PuMT2jqHdWBiv92nuT3uuktQeRYmLj7Y31IY14dcyn1J+YPDx/+okrxYHkJD1pPg7LsHk8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3s2W40+V+vi689XPCR+CLnreAPJSCtMFaTdN/0VBobY=;
 b=mernwoJFj9mhQIRPFZ8LTijOhbbGODd8MNCOlMmhnJTDX+Ik/k0PbQX4iPuEemF7vi8eHbO+nYNBgeNJUb5XAdeTudH/8EASVenGmIzmuvOfQ6UXZqP/dxXo0853nIF2IdBy9R/iJ9b5z4mBl0BWrv8OR49HKAo7fCVhPxZ2SvAerS3LgC5ucaiwiGVvrkEcWVJMc2IdAhdwQck408yqhI80GMbgqgsh8cDGLcalVNUA5g8xE0Z3LoTlsMbamumGQSAQEUrlPTnVXpVDI/YqDwnrhWdcYmCK13TD/uj+xCVIuOckeRktvIo0QACUqn/olt4ONPi9sIz4wxGOz6JQAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3s2W40+V+vi689XPCR+CLnreAPJSCtMFaTdN/0VBobY=;
 b=uQ7hEPqW4sSpn2e9FkxP3FtM4z8VvzHzcnGfP4Vu25n1hr/XssCt+WV8mP+LafdgRxrx7S4/HIudu/gULYlaz9i/aAax+EMcMMSLDL0pJMMC/p5qB+1JERPzZmx4Onh2z0MCoyozw5WnU6IW13FrGYZaBf9iUccfolcm/GeTfpQ=
Received: from BL1P223CA0035.NAMP223.PROD.OUTLOOK.COM (2603:10b6:208:5b6::19)
 by SA3PR12MB7973.namprd12.prod.outlook.com (2603:10b6:806:305::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 16:41:41 +0000
Received: from BN3PEPF00022BC1.namprd04.prod.outlook.com
 (2603:10b6:208:5b6:cafe::2a) by BL1P223CA0035.outlook.office365.com
 (2603:10b6:208:5b6::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 16:41:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN3PEPF00022BC1.mail.protection.outlook.com (10.167.248.120) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 16:41:40 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 10:41:40 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Fri, 18 Dec
 2026 08:41:39 -0800
Received: from Xiaogang-ROCM-Dev.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Fri, 18 Dec 2026 10:41:39 -0600
From: Xiaogang.Chen <xiaogang.chen@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Xiaogang Chen <xiaogang.chen@amd.com>
Subject: [PATCH v7 3/3] drm/amdkfd: Enable HMM device-private THP migration in
 wqKFD SVM driver
Date: Fri, 18 Dec 2026 10:42:55 -0600
Message-ID: <20261218164255.234115-4-xiaogang.chen@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218164255.234115-1-xiaogang.chen@amd.com>
References: <20261218164255.234115-1-xiaogang.chen@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC1:EE_|SA3PR12MB7973:EE_
X-MS-Office365-Filtering-Correlation-Id: 39a62851-2898-4d60-721d-08df5d25cab8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261022113327099003|261021123027099003|261026121527099003|261102123227099003|261026140227099003|261028144727099003|261022075727099003|261021121427099003|261022105027099003|261009223027099003|11063799006|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info: F5wRHPUVEOaqEcWfh7NVL0zyXEy7a5mJKH1s0ptFa9HviVzTP6r4XsNbVHQXRV8foDa5Ko90oJIRTaDLIJID8m8nWYp6+6+V/hIfa1MK0KtV8nSDglI1a1dTFkiiLFtxIkzIlcfVy9/0l66wVF1ATM0jFoQB9uCaLqU9Gvl5rEwFSDRxec+qlUTLuMOcYNQNpm8BLsYmJ9c5bkbyb6c7AFaIvFWr/f/bXRWTIOpAw2E9dCdWpmrt3x5XQkttQWy0xM+JQzW+DFwqEDsZlkHqWcYwRPVYshycqucr8KaN0WniBWpv9PmkhnZe9SBGpBX82lOeb7ldpJiX/qHuUJBgvqtmwt29Ts3UMLEqKheg0O6UFxGgYUaS9KAy0Zwkw6Dqrcl5o/jhwuLivecA0o3RQocQBIwCcwY+Kcg6Egn2pnd6LVWUDO6wW6NDC/wxZFTq4FZobnDIRo0RC7ZoXl3koCSOKvUBqQSNw0PC0Atx9SA2Lx5DR4ylmw9aDvHiQZsP7IvTZuqFSRvKe0UQbV0fDkJLlUoebh5L2pWj1RK7XvSvPed46Y6YyeXYm5U7S07toC22Rt4+EW/pjKge5V9T/W/O0cpR11Z87aSdzfgr8X3Vuy2KjJ3YyRuwJjbLlbUt/4fNgcQ8e0HNwjbsOlqNoSJpj3y5C260LpOyHIGB2UQAJH3BIsQMQAPk9PZu4KDN07F0B81pMZghVEd6tDXkyQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261022113327099003)(261021123027099003)(261026121527099003)(261102123227099003)(261026140227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261009223027099003)(11063799006)(56012099006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: sCDHz0986WdenrHX6PFITbLUiTdMhCK5upRsynjbRF4AvoNo/TqAsOWaSR9VNv/NPTsXhisnj44fjDBezVcOQnmOrULuXATTn6x8rwMslihVMuQDqNvPjnbyFxz5ogCRz1HpBFzZfhNPio2R9XFnor0zlcAif7maJYdIXHWWIXy9rKirhavUz/7XJP7lo9gSkSJa8DHnskFQVw0dNw6L4FAdjBh20t64whnaQLC+HuM/4CLuvZHVstaJSyadQ7ZiqQ1Ojjza8grkzxLs6kBw0JHJRp51PmN1TP0tgjc3NHveGachqEssucZ5yQwc87PPSo2qQ9CpDVwAkray06fn/pS86AoyUn8f+HFH/V600xPlxauw0ZX8LzPZMFC1bSGWjlmtNe2SS9UqVOaVQXoGVivtxpuzcgSrZDEzpOFJvDp1bzzu8TAKdTFeOCrQsW51
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:41:40.5720 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 39a62851-2898-4d60-721d-08df5d25cab8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BC1.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7973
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

HMM migrates a PMD-mapped THP as one compound folio when migrate_vma_setup()
is passed MIGRATE_VMA_SELECT_COMPOUND.

Without that flag at dst the collect path splits the source THP to 4K
pages. If split_folio() fails because of extra refs or pins, those pages
are skipped.

Set SELECT_COMPOUND for device-private ranges whose migrate window is
at least HPAGE_PMD_NR pages. RAM<->VRAM copy path follows
MIGRATE_PFN_COMPOUND in src[](HPAGE_PMD_ORDER folio, THP DMA) and use
regular page size path otherwise.

Coherent zone-device memory still uses regular page size during migration.

Signed-off-by: Xiaogang Chen <xiaogang.chen@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c | 502 +++++++++++++++--------
 1 file changed, 329 insertions(+), 173 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
index bc4c74651129..6b2ee46dc6e3 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
@@ -235,17 +235,6 @@ svm_migrate_get_vram_page(struct svm_range *prange, unsigned long pfn,
 	svm_range_bo_ref(prange->svm_bo);
 }
 
-
-static void
-svm_migrate_put_vram_page(struct amdgpu_device *adev, unsigned long addr)
-{
-	struct page *page;
-
-	page = pfn_to_page(svm_migrate_addr_to_pfn(adev, addr));
-	unlock_page(page);
-	put_page(page);
-}
-
 static unsigned long
 svm_migrate_addr(struct amdgpu_device *adev, struct page *page)
 {
@@ -320,6 +309,117 @@ static unsigned long svm_migrate_successful_pages(struct migrate_vma *migrate)
 	return mpages;
 }
 
+/* Unlock and release the destination pages published in slots [start, end). */
+static void
+svm_migrate_put_dst_pages(struct migrate_vma *migrate, u64 start, u64 end)
+{
+	u64 i;
+
+	for (i = start; i < end; i++) {
+		struct page *page = migrate_pfn_to_page(migrate->dst[i]);
+
+		if (!page)
+			continue;
+
+		unlock_page(page);
+		put_page(page);
+		migrate->dst[i] = 0;
+	}
+}
+
+/*
+ * DMA map @nr physically contiguous system pages starting at @page, and fill
+ * one address per page in @addr as svm_migrate_copy_pages() needs. After the
+ * copy of a THP, call svm_migrate_dma_mark_thp().
+ */
+static int
+svm_migrate_dma_map(struct device *dev, struct page *page, dma_addr_t *addr,
+		    u64 nr)
+{
+	u64 l;
+	int r;
+
+	addr[0] = dma_map_page(dev, page, 0, nr << PAGE_SHIFT, DMA_BIDIRECTIONAL);
+	r = dma_mapping_error(dev, addr[0]);
+	if (r) {
+		dev_err(dev, "%s: fail %d dma_map_page\n", __func__, r);
+		addr[0] = 0;
+		return r;
+	}
+
+	for (l = 1; l < nr; l++)
+		addr[l] = addr[0] + (l << PAGE_SHIFT);
+
+	return 0;
+}
+
+/*
+ * A THP has a single DMA mapping. Mark the head address and clear the tails,
+ * so svm_range_dma_unmap_dev() unmaps it once with the right size.
+ */
+static void svm_migrate_dma_mark_thp(dma_addr_t *addr)
+{
+	addr[0] |= SVM_RANGE_DMA_THP;
+	memset(addr + 1, 0, (SVM_PMD_NR - 1) * sizeof(*addr));
+}
+
+/*
+ * Copy slots [start, end) between system pages @sys and VRAM pages @vram.
+ * Slots without a system DMA address have nothing to copy. SDMA needs
+ * contiguous VRAM, so each contiguous VRAM run is copied separately.
+ */
+static int
+svm_migrate_copy_pages(struct amdgpu_device *adev, dma_addr_t *sys, u64 *vram,
+		       u64 start, u64 end, enum MIGRATION_COPY_DIR direction,
+		       struct dma_fence **mfence)
+{
+	u64 i, nr;
+	int r;
+
+	for (i = start; i < end; i += nr) {
+		nr = 1;
+		if (!sys[i])
+			continue;
+
+		while (i + nr < end && sys[i + nr] &&
+		       vram[i + nr] == vram[i + nr - 1] + PAGE_SIZE)
+			nr++;
+
+		r = svm_migrate_copy_memory_gart(adev, sys + i, vram + i, nr,
+						 direction, mfence);
+		if (r)
+			return r;
+	}
+
+	return 0;
+}
+
+/*
+ * A reused svm_bo VRAM page may still be held by someone else, ex:
+ * (do_swap_page -> svm_migrate_to_ram). Migrating to VRAM re-initializes
+ * the page and resets its refcount, so the other's put_page() would
+ * free it mid-migration. Report whether any of the @nr VRAM pages in @vram
+ * is still referenced.
+ *
+ * Check the folio, not the page: a tail page of a live device THP always
+ * has a zero refcount while its folio is held.
+ */
+static bool
+svm_migrate_vram_busy(struct amdgpu_device *adev, const u64 *vram, u64 nr)
+{
+	u64 l;
+
+	for (l = 0; l < nr; l++) {
+		struct page *page;
+
+		page = pfn_to_page(svm_migrate_addr_to_pfn(adev, vram[l]));
+		if (folio_ref_count(page_folio(page)))
+			return true;
+	}
+
+	return false;
+}
+
 static int
 svm_migrate_copy_to_vram(struct kfd_node *node, struct svm_range *prange,
 			 struct migrate_vma *migrate, struct dma_fence **mfence,
@@ -328,117 +428,137 @@ svm_migrate_copy_to_vram(struct kfd_node *node, struct svm_range *prange,
 	u64 npages = migrate->npages;
 	struct amdgpu_device *adev = node->adev;
 	struct dev_pagemap *pgmap = &adev->kfd.pgmap;
-	struct device *dev = adev->dev;
 	struct amdgpu_res_cursor cursor;
+	dma_addr_t *src = scratch;
+	u64 *dst = (u64 *)(scratch + npages);
 	u64 mpages = 0;
-	dma_addr_t *src;
-	u64 *dst;
-	u64 i, j;
+	u64 i, l, nr;
+	u64 copied = 0;		/* slots below this are already copied */
 	int r = 0;
 
 	pr_debug("svms 0x%p [0x%lx 0x%lx 0x%llx]\n", prange->svms, prange->start,
 		 prange->last, ttm_res_offset);
 
-	src = scratch;
-	dst = (u64 *)(scratch + npages);
-
 	amdgpu_res_first(prange->ttm_res, ttm_res_offset,
 			 npages << PAGE_SHIFT, &cursor);
-	for (i = j = 0; (i < npages) && (mpages < migrate->cpages); i++) {
+
+	/* cpages counts a compound entry once, and so does mpages */
+	for (i = 0; i < npages && mpages < migrate->cpages; i += nr) {
 		struct page *spage = migrate_pfn_to_page(migrate->src[i]);
+		unsigned long pfn = svm_migrate_addr_to_pfn(adev, cursor.start);
+		bool thp_dst;
+
+		/*
+		 * Each iteration handles one entry of nr pages. An entry with
+		 * MIGRATE_PFN_COMPOUND is a 2MB system THP, or an empty 2MB
+		 * aligned range (no source page), and covers
+		 * SVM_PMD_NR slots. Any other entry is one page.
+		 */
+		nr = (thp_migration_supported() &&
+		     (migrate->src[i] & MIGRATE_PFN_COMPOUND)) ?
+		     SVM_PMD_NR : 1;
+
+		/* HMM collects a compound entry only for a PMD inside the window */
+		if (WARN_ON_ONCE(i + nr > npages)) {
+			r = -EINVAL;
+			goto out;
+		}
+
+		/*
+		 * A device THP needs a PMD aligned pfn and SVM_PMD_NR
+		 * pages inside the current VRAM block. Otherwise the driver
+		 * fills every dst slot with a 4K page, and HMM splits the
+		 * compound source.
+		 */
+		thp_dst = nr > 1 &&
+			  cursor.size >= PMD_SIZE &&
+			  IS_ALIGNED(pfn, SVM_PMD_NR);
+
+		/*
+		 * Every slot gets its own VRAM page, even if it is not
+		 * migrated. amdgpu_res_next() moves to the next VRAM block
+		 * when needed, so nr pages may cross blocks without extra
+		 * checks.
+		 */
+		for (l = 0; l < nr; l++) {
+			dst[i + l] = cursor.start;
+			amdgpu_res_next(&cursor, PAGE_SIZE);
+		}
+
+		/*
+		 * Skip the entry, leaving migrate->dst[i] empty so that
+		 * migrate_vma_pages() leaves it where it is, if HMM cannot
+		 * migrate it (e.g. the page is pinned or already in device
+		 * memory) or if any of its VRAM pages is busy. A compound
+		 * entry is all or nothing, see below.
+		 */
+		if (!(migrate->src[i] & MIGRATE_PFN_MIGRATE) ||
+		    svm_migrate_vram_busy(adev, dst + i, nr))
+			continue;
 
-		if (migrate->src[i] & MIGRATE_PFN_MIGRATE) {
-			dst[i] = cursor.start + (j << PAGE_SHIFT);
-			migrate->dst[i] = svm_migrate_addr_to_pfn(adev, dst[i]);
+		if (thp_dst) {
+			/* All SVM_PMD_NR pages are in the current VRAM block */
+			svm_migrate_get_vram_page(prange, pfn, PMD_ORDER, pgmap);
+			migrate->dst[i] = migrate_pfn(pfn) | MIGRATE_PFN_COMPOUND;
+		} else {
 			/*
-			 * A reused svm_bo page may still be held by a CPU fault.
-			 * Reinitializing it would free it under this migration,
-			 * so leave this page in system memory.
+			 * No device THP: fall back to 4K pages. If the source
+			 * is compound, migrate_vma_pages() splits it and then
+			 * reads every tail dst slot without a NULL check, so
+			 * fill all of them.
 			 */
-			if (page_ref_count(pfn_to_page(migrate->dst[i]))) {
-				dst[i] = 0;
-				migrate->dst[i] = 0;
-				spage = NULL;
-			} else {
-				svm_migrate_get_vram_page(prange, migrate->dst[i], 0, pgmap);
-				migrate->dst[i] = migrate_pfn(migrate->dst[i]);
-				mpages++;
+			for (l = 0; l < nr; l++) {
+				pfn = svm_migrate_addr_to_pfn(adev, dst[i + l]);
+				svm_migrate_get_vram_page(prange, pfn, 0, pgmap);
+				migrate->dst[i + l] = migrate_pfn(pfn);
 			}
 		}
-		if (spage && !is_zone_device_page(spage)) {
-			src[i] = dma_map_page(dev, spage, 0, PAGE_SIZE,
-					      DMA_BIDIRECTIONAL);
-			r = dma_mapping_error(dev, src[i]);
-			if (r) {
-				src[i] = 0;
-				dev_err(dev, "%s: fail %d dma_map_page\n",
-					__func__, r);
-				goto out_free_vram_pages;
-			}
-		} else {
-			if (j) {
-				r = svm_migrate_copy_memory_gart(
-						adev, src + i - j,
-						dst + i - j, j,
-						FROM_RAM_TO_VRAM,
-						mfence);
-				if (r)
-					goto out_free_vram_pages;
-				amdgpu_res_next(&cursor, (j + 1) << PAGE_SHIFT);
-				j = 0;
-			} else {
-				amdgpu_res_next(&cursor, PAGE_SIZE);
-			}
+
+		/*
+		 * mpages counts entries, like cpages: a compound entry counts
+		 * once, whether it becomes a device THP or 4K pages.
+		 */
+		mpages++;
+
+		/*
+		 * A hole has no data to copy, but its VRAM page in
+		 * migrate->dst is still mapped by migrate_vma_pages().
+		 */
+		if (!spage)
 			continue;
-		}
 
-		pr_debug_ratelimited("dma mapping src to 0x%llx, pfn 0x%lx\n",
-				     src[i] >> PAGE_SHIFT, page_to_pfn(spage));
+		r = svm_migrate_dma_map(adev->dev, spage, src + i, nr);
+		if (r)
+			goto out;
+
+		pr_debug_ratelimited("dma mapping %lld pages, src to 0x%llx, pfn 0x%lx\n",
+				     nr, src[i] >> PAGE_SHIFT, page_to_pfn(spage));
 
-		/* accumulated j + 1 pages reach end of current drm_buddy_block */
-		if (j + 1 >= (cursor.size >> PAGE_SHIFT)) {
-			r = svm_migrate_copy_memory_gart(adev, src + i - j,
-							 dst + i - j, j + 1,
-							 FROM_RAM_TO_VRAM,
-							 mfence);
+		/* Copy 4K pages in batches, and a THP right away */
+		if (i + nr - copied >= SVM_PMD_NR) {
+			r = svm_migrate_copy_pages(adev, src, dst, copied, i + nr,
+						   FROM_RAM_TO_VRAM, mfence);
+			if (thp_migration_supported() && nr > 1)
+				svm_migrate_dma_mark_thp(src + i);
 			if (r)
-				goto out_free_vram_pages;
-			amdgpu_res_next(&cursor, (j + 1) * PAGE_SIZE);
-			j = 0;
-		} else {
-			j++;
+				goto out;
+			copied = i + nr;
 		}
 	}
 
-	if (j > 0)
-		r = svm_migrate_copy_memory_gart(adev, src + i - j, dst + i - j, j,
-					 FROM_RAM_TO_VRAM, mfence);
+	/* Only 4K pages can be left here; a THP is copied in the loop */
+	r = svm_migrate_copy_pages(adev, src, dst, copied, i, FROM_RAM_TO_VRAM,
+				   mfence);
 
-out_free_vram_pages:
+out:
 	if (r) {
 		pr_debug("failed %d to copy memory to vram\n", r);
-		for (i = 0; i < npages && mpages; i++) {
-			if (!dst[i])
-				continue;
-			svm_migrate_put_vram_page(adev, dst[i]);
-			migrate->dst[i] = 0;
-			mpages--;
-		}
+		svm_migrate_put_dst_pages(migrate, 0, npages);
 	}
 
 #ifdef DEBUG_FORCE_MIXED_DOMAINS
-	for (i = 0, j = 0; i < npages; i += 4, j++) {
-		if (j & 1)
-			continue;
-		svm_migrate_put_vram_page(adev, dst[i]);
-		migrate->dst[i] = 0;
-		svm_migrate_put_vram_page(adev, dst[i + 1]);
-		migrate->dst[i + 1] = 0;
-		svm_migrate_put_vram_page(adev, dst[i + 2]);
-		migrate->dst[i + 2] = 0;
-		svm_migrate_put_vram_page(adev, dst[i + 3]);
-		migrate->dst[i + 3] = 0;
-	}
+	for (i = 0; i < npages; i += 8)
+		svm_migrate_put_dst_pages(migrate, i, min(i + 4, npages));
 #endif
 
 	return r;
@@ -495,6 +615,7 @@ svm_migrate_vma_to_vram(struct kfd_node *node, struct svm_range *prange,
 	struct kfd_process_device *pdd;
 	struct dma_fence *mfence = NULL;
 	struct migrate_vma migrate = { 0 };
+	bool is_private_device = false;
 	unsigned long cpages = 0;
 	unsigned long mpages = 0;
 	dma_addr_t *scratch;
@@ -507,11 +628,18 @@ svm_migrate_vma_to_vram(struct kfd_node *node, struct svm_range *prange,
 	if (svm_range_window_resident(node, prange, start, end))
 		return 0;
 
+	is_private_device = svm_is_private_zone(adev);
+
 	memset(&migrate, 0, sizeof(migrate));
 	migrate.vma = vma;
 	migrate.start = start;
 	migrate.end = end;
 	migrate.flags = MIGRATE_VMA_SELECT_SYSTEM;
+
+	if (thp_migration_supported() && is_private_device &&
+	    ((end - start) >> PAGE_SHIFT) >= SVM_PMD_NR)
+		migrate.flags = migrate.flags | MIGRATE_VMA_SELECT_COMPOUND;
+
 	migrate.pgmap_owner = SVM_ADEV_PGMAP_OWNER(adev);
 
 	buf = kvcalloc(npages,
@@ -685,95 +813,130 @@ static void svm_migrate_folio_free(struct folio *folio)
 	}
 }
 
+/*
+ * Allocate, DMA map and publish one system page of @order as the destination
+ * of slot @idx. On error nothing is left behind for this slot.
+ */
+static int
+svm_migrate_add_sys_page(struct device *dev, struct migrate_vma *migrate,
+			 dma_addr_t *dst, u64 idx, unsigned int order)
+{
+	struct page *dpage;
+	int r;
+
+	dpage = svm_migrate_get_sys_page(migrate->vma,
+					 migrate->start + (idx << PAGE_SHIFT),
+					 order);
+	if (!dpage)
+		return -ENOMEM;
+
+	r = svm_migrate_dma_map(dev, dpage, dst + idx, 1ULL << order);
+	if (r) {
+		unlock_page(dpage);
+		put_page(dpage);
+		return r;
+	}
+
+	migrate->dst[idx] = migrate_pfn(page_to_pfn(dpage));
+	if (order)
+		migrate->dst[idx] |= MIGRATE_PFN_COMPOUND;
+
+	return 0;
+}
+
 static int
 svm_migrate_copy_to_ram(struct amdgpu_device *adev, struct svm_range *prange,
 			struct migrate_vma *migrate, struct dma_fence **mfence,
 			dma_addr_t *scratch, u64 npages)
 {
 	struct device *dev = adev->dev;
-	struct page *dpage = NULL;
-	dma_addr_t *dst;
-	u64 *src;
-
-	u64 i = 0, j;
-	u64 addr;
+	dma_addr_t *dst = scratch;
+	u64 *src = (u64 *)(scratch + npages);
+	u64 i, l, nr;
+	u64 copied = 0;		/* slots below this are already copied */
 	int r = 0;
 
 	pr_debug("svms 0x%p [0x%lx 0x%lx]\n", prange->svms, prange->start,
 		 prange->last);
 
-	addr = migrate->start;
-
-	src = (u64 *)(scratch + npages);
-	dst = scratch;
+	for (i = 0; i < npages; i += nr) {
+		struct page *spage = migrate_pfn_to_page(migrate->src[i]);
+		bool thp_dst;
 
-	for (i = 0, j = 0; i < npages; i++, addr += PAGE_SIZE) {
-		struct page *spage;
+		/*
+		 * Each iteration handles one entry of nr pages. An entry with
+		 * MIGRATE_PFN_COMPOUND is a 2MB device THP, or an empty 2MB
+		 * aligned range (no source page), and covers
+		 * SVM_PMD_NR slots. Any other entry is one page.
+		 */
+		nr = (thp_migration_supported() &&
+		     (migrate->src[i] & MIGRATE_PFN_COMPOUND))
+		     ? SVM_PMD_NR : 1;
+
+		/* HMM collects a compound entry only for a PMD inside the window */
+		if (WARN_ON_ONCE(i + nr > npages)) {
+			r = -EINVAL;
+			goto out;
+		}
 
-		spage = migrate_pfn_to_page(migrate->src[i]);
+		/*
+		 * No device page here (not collected by HMM, or a hole):
+		 * leave migrate->dst[i] empty so the address stays as it is.
+		 */
 		if (!spage || !is_zone_device_page(spage)) {
 			pr_debug("invalid page. Could be in CPU already svms 0x%p [0x%lx 0x%lx]\n",
 				 prange->svms, prange->start, prange->last);
-			if (j) {
-				r = svm_migrate_copy_memory_gart(adev, dst + i - j,
-								 src + i - j, j,
-								 FROM_VRAM_TO_RAM,
-								 mfence);
-				if (r)
-					goto out_oom;
-				j = 0;
-			}
 			continue;
 		}
-		src[i] = svm_migrate_addr(adev, spage);
-		if (j > 0 && src[i] != src[i - 1] + PAGE_SIZE) {
-			r = svm_migrate_copy_memory_gart(adev, dst + i - j,
-							 src + i - j, j,
-							 FROM_VRAM_TO_RAM,
-							 mfence);
-			if (r)
-				goto out_oom;
-			j = 0;
-		}
-
-		dpage = svm_migrate_get_sys_page(migrate->vma, addr, 0);
-		if (!dpage) {
-			pr_debug("failed get page svms 0x%p [0x%lx 0x%lx]\n",
-				 prange->svms, prange->start, prange->last);
-			r = -ENOMEM;
-			goto out_oom;
-		}
 
-		dst[i] = dma_map_page(dev, dpage, 0, PAGE_SIZE, DMA_BIDIRECTIONAL);
-		r = dma_mapping_error(dev, dst[i]);
-		if (r) {
-			dev_err(adev->dev, "%s: fail %d dma_map_page\n", __func__, r);
-			dst[i] = 0;
-			goto out_oom;
-		}
+		/*
+		 * A device folio is contiguous in VRAM: all SVM_PMD_NR
+		 * pages of a compound entry are in the same VRAM block.
+		 */
+		for (l = 0; l < nr; l++)
+			src[i + l] = svm_migrate_addr(adev, spage) + (l << PAGE_SHIFT);
 
-		pr_debug_ratelimited("dma mapping dst to 0x%llx, pfn 0x%lx\n",
-				     dst[i] >> PAGE_SHIFT, page_to_pfn(dpage));
+		thp_dst = thp_migration_supported() && nr > 1 &&
+			  IS_ALIGNED(page_to_pfn(spage), SVM_PMD_NR) &&
+			  IS_ALIGNED(migrate->start + (i << PAGE_SHIFT),
+				     PMD_SIZE) &&
+			  !svm_migrate_add_sys_page(dev, migrate, dst, i,
+						    PMD_ORDER);
 
-		migrate->dst[i] = migrate_pfn(page_to_pfn(dpage));
+		/*
+		 * Without a THP destination, use 4K pages. If the source is
+		 * compound, migrate_vma_pages() splits it and then reads every
+		 * tail dst slot without a NULL check, so fill all of them.
+		 */
+		for (l = 0; !thp_dst && l < nr; l++) {
+			r = svm_migrate_add_sys_page(dev, migrate, dst, i + l, 0);
+			if (r) {
+				pr_debug("failed %d get page svms 0x%p [0x%lx 0x%lx]\n",
+					 r, prange->svms, prange->start, prange->last);
+				goto out;
+			}
+		}
 
-		dpage = NULL;
-		j++;
+		/* Copy 4K pages in batches, and a THP right away */
+		if (i + nr - copied >= SVM_PMD_NR) {
+			r = svm_migrate_copy_pages(adev, dst, src, copied, i + nr,
+						   FROM_VRAM_TO_RAM, mfence);
+			if (thp_dst)
+				svm_migrate_dma_mark_thp(dst + i);
+			if (r)
+				goto out;
+			copied = i + nr;
+		}
 	}
 
-	if (j > 0)
-		r = svm_migrate_copy_memory_gart(adev, dst + i - j, src + i - j, j,
-						 FROM_VRAM_TO_RAM, mfence);
-out_oom:
+	/* Only 4K pages can be left here; a THP is copied in the loop */
+	r = svm_migrate_copy_pages(adev, dst, src, copied, npages,
+				   FROM_VRAM_TO_RAM, mfence);
+
+out:
 	if (r) {
 		pr_debug("failed %d copy to ram\n", r);
 
-		/* first release current dpage when dma_map_page fail */
-		if (dpage) {
-			unlock_page(dpage);
-			put_page(dpage);
-		}
-
 		/*
 		 * Copies queued before the failure may still be writing into
 		 * the destination pages. Wait for the last SDMA fence (copies
@@ -785,23 +948,9 @@ svm_migrate_copy_to_ram(struct amdgpu_device *adev, struct svm_range *prange,
 			dma_fence_put(*mfence);
 		}
 
-		/* release previous allocated sys pages and unmap dma address */
-		while (i--) {
-
-			if (dst[i]) {
-				dma_unmap_page(dev, dst[i], PAGE_SIZE,
-					       DMA_BIDIRECTIONAL);
-				dst[i] = 0;
-			}
-
-			dpage = migrate_pfn_to_page(migrate->dst[i]);
-			if (!dpage)
-				continue;
-
-			unlock_page(dpage);
-			put_page(dpage);
-			migrate->dst[i] = 0;
-		}
+		/* unmap dma address and release the allocated sys pages */
+		svm_range_dma_unmap_dev(dev, dst, 0, npages);
+		svm_migrate_put_dst_pages(migrate, 0, npages);
 	}
 
 	return r;
@@ -834,6 +983,7 @@ svm_migrate_vma_to_ram(struct kfd_node *node, struct svm_range *prange,
 	unsigned long cpages = 0;
 	unsigned long mpages = 0;
 	struct amdgpu_device *adev = node->adev;
+	bool is_private_device = false;
 	struct kfd_process_device *pdd;
 	struct dma_fence *mfence = NULL;
 	struct migrate_vma migrate = { 0 };
@@ -841,6 +991,8 @@ svm_migrate_vma_to_ram(struct kfd_node *node, struct svm_range *prange,
 	void *buf;
 	int r = -ENOMEM;
 
+	is_private_device = svm_is_private_zone(adev);
+
 	memset(&migrate, 0, sizeof(migrate));
 	migrate.vma = vma;
 	migrate.start = start;
@@ -851,6 +1003,10 @@ svm_migrate_vma_to_ram(struct kfd_node *node, struct svm_range *prange,
 	else
 		migrate.flags = MIGRATE_VMA_SELECT_DEVICE_PRIVATE;
 
+	if (thp_migration_supported() && is_private_device &&
+	    ((end - start) >> PAGE_SHIFT) >= SVM_PMD_NR)
+		migrate.flags = migrate.flags | MIGRATE_VMA_SELECT_COMPOUND;
+
 	buf = kvcalloc(npages,
 		       2 * sizeof(*migrate.src) + sizeof(u64) + sizeof(dma_addr_t),
 		       GFP_KERNEL);
-- 
2.34.1

