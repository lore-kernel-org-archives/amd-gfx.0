Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADD3606A688
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 16:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FAMGJmEF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E4A621138B3;
	Fri, 18 Dec 2026 16:41:51 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010069.outbound.protection.outlook.com [52.101.61.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F3D591138B1
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 16:41:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mMIYvCP7L742K0bOVgYPXands2illv6dNbENj753qDhiOL6jP8VPH1bCt/PPqaY/UDn3p0xD4YzDgQUhKRWf478O/AvsKktbaiwKErG/1Js++69AUmDAPPW8ppQwjPfMAjSQQUdO6oFQTbyuYoSGbtcWDMh3hY71fGVUrPvszLbCrdvn6AxBTrlQuyrxPFGRmvZY/XhuwNAiTS4hlKYIEHnthvHPk/f3h1jGw1JaLqP2KUsidiJZnScQLsh9NSOV//p3i9FkHMijCjaqh2xUNC3Ctx2oFCCAgwN+SGOEu2FMkiIZYKrpKP5C2TF6uLuFbVMlBjIG1kOzhs8JEGNEKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xIqTFDzskHVSAqeOaGBtGyPAlcgvzPlACyDCG6tZW7M=;
 b=hvc0cM/ft0UVrOR9tNVlNbIux6VMhAxomsMFJxd9lHr1ERBBHU1/ga+srDMVcvlYQIEuT0MrHG8GyUeN6PdM8W0DV4jiNYahF8OBb/zNJqo6IxBS9ZD2/zUEKww31wrf5oBIZqOtHEf6xtObr2Hygslrb6k3PtOg4s7Ik6GRA+Qh3py/oJ6fUe7tJ6C+YVRFbL57z3xpUdyR+Nkdwkdhv/t0mms3Cnk7JT0De87g1RLcaPU0Gdi5dXtyYrDloECzdIPBKKw8MhzoDsTtyUECDa1lMf7dWwz/cLfamnZ/yUsN4ytjQ/AkljyoUlk2uV+sLWyXUjXm18zSnUavBLTrxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xIqTFDzskHVSAqeOaGBtGyPAlcgvzPlACyDCG6tZW7M=;
 b=FAMGJmEF5EBKTHZpCQpnfwiWPbBMYk+tLBPSMUcudD1F+dH+wPAuS8E0N0S0mp40+S7RK2M15si9f45HKLigA/rw+pxsrtiabNoRAzMGBSagL68GHjSu8tkt8GEzyNpC45brMv2eSvLCr27ixww7/EuFPlK7Zc8lF46K0cKG3zA=
Received: from BL1P223CA0037.NAMP223.PROD.OUTLOOK.COM (2603:10b6:208:5b6::14)
 by SJ5PPF4C62B9E70.namprd12.prod.outlook.com
 (2603:10b6:a0f:fc02::991) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 16:41:40 +0000
Received: from BN3PEPF00022BC1.namprd04.prod.outlook.com
 (2603:10b6:208:5b6:cafe::9e) by BL1P223CA0037.outlook.office365.com
 (2603:10b6:208:5b6::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 16:41:39 +0000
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
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 16:41:39 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 10:41:39 -0600
Received: from Xiaogang-ROCM-Dev.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Fri, 18 Dec 2026 10:41:38 -0600
From: Xiaogang.Chen <xiaogang.chen@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Xiaogang Chen <xiaogang.chen@amd.com>
Subject: [PATCH v7 2/3] drm/amdkfd: Do not migrate partial THP memory at
 CPU/GPU page fault handler
Date: Fri, 18 Dec 2026 10:42:54 -0600
Message-ID: <20261218164255.234115-3-xiaogang.chen@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218164255.234115-1-xiaogang.chen@amd.com>
References: <20261218164255.234115-1-xiaogang.chen@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC1:EE_|SJ5PPF4C62B9E70:EE_
X-MS-Office365-Filtering-Correlation-Id: d0aac947-a0e9-42ed-2f1d-08df5d25ca3b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261102130727099003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: QV+lPy2KXYu7hFuS6Z6D15/jAVAJyeHffUqsuxm5H84CtOI9e4xCkgeJxW+JLy8mUtPQMTfMd1Pnf+PvAN4FwqqrShi57EiEm7yu6P2mnI/382jPmDuRm9gTVvDoaN2BrSoQpr+Ob9MLx67clzT3caJuemh4AMetVFRbTYyXWF4SfCaHF3iFixh1Rmj61DKR66IgN57QulYfgZlN8HrQlSHXzBToO8kzWOgEd7wjiI2lUL4sgdzOkwlfYCFGsGHrG2vFBbPzwSTCcBaXfzrVMqa+x9VyTCVHCKJybqs8U3/g4jdyHqjf/OzFZhgHgi1MixZGO+k9L3rRyCc80g0GdoQFfAiwNDJZ2WOt8WodClcPRIfYjnzECMPcXMVUkrAUNjJjhveBSzEMUaFpoRFLwVThMKMFYvghwqp1UPb10tR2ucxX2PKQXhj0sv+vlTiP/e20Eyn1Gdpc+g9OcutypYNvIqML/qQACFl0yJLG54PbE+TJY5XxUgoTuDvMJl1qFEjYEqAUGs3wSNnI8VS8EXOGanvxRWkPJgWvJDqR5w7nj3rd8XrwOgHoYQlYLxJt47axBwD8WwE8THrg6DSlAGaoG1NgYNx2vVr+IYvRJ+xeiUF6JzNdS6n4Mvilwq7f+OIBCA4fFdV3cuFMAY6ka0KbsVvxB4XnwVmkFNyY9vfwZlEfciLc7tP3XiSMv5vO
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102130727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: NuqFVlsm/+F03Mhv5H64MO8lAbuMziAZSEP3DeEPnZjvLvwYye8zqdVnHKXmIyMNSW0UnHb5FjkSJWlnoM0F50XO7VrVjrPG9J2JVYGGREZ7CjLB+ekmhB4YzhmZ6LYIJHG42dMhjzTTO17zIByqs+06FyPPVnvp0nfmSu5lj7xn2Nznsakfj3lwNHK8HzS0Sk1AcYiiyv+Q982wAL2dEtnkD/JpMq4y/jnlsH16gc+7YJLRSz1lpTKbDppRA9tAXyUBJj48MCbXZaPB4zVqVgXx1OVUyipg6EKYDpgfb1hq31Fn95ITdguPdST9jG/BMQ8fntnucD4Wi6rbEjPQT8/LpxAhJSQO2StTOM/QKUFKCFS1yHMLI9W4RDSEidm8LuO8wuh0EKE/iWzf1IvuLNqVAZxm/uJ0l+yabGJfpds/nTxAZrMBV8STeIxR81Ra
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:41:39.7510 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d0aac947-a0e9-42ed-2f1d-08df5d25ca3b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BC1.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF4C62B9E70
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

After support device THP the page fault(either CPU or GPU) address can point
to THP(device or anonymous THP).

If the correspondent svm prange covers the whole compound folio migrate at
folio order so HMM can collect MIGRATE_PFN_COMPOUND.

Do not migrate partial THP memory. If do HMM will split THP folio. If the
compound folio has extra ref/pin the split will fail, then skip migration,
leave without page restore, then cpu/gpu keep retrying.

If the prange was split and no longer covers the PMD, do not call
split_folio(): it is not exported to modules. Walk only this prange and let
migrate_vma_setup() split the PMD inside mm.

If the fault address has PTE mapping memory use prange->granularity to decide
migration size.

Signed-off-by: Xiaogang Chen <xiaogang.chen@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c | 41 ++++++++++-
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c     | 86 +++++++++++++++++++++++-
 drivers/gpu/drm/amd/amdkfd/kfd_svm.h     | 12 ++++
 3 files changed, 135 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
index 09e5eba94ed2..bc4c74651129 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
@@ -1083,9 +1083,12 @@ static vm_fault_t svm_migrate_to_ram(struct vm_fault *vmf)
 	struct svm_range *prange;
 	struct kfd_process *p;
 	struct mm_struct *mm;
+	struct folio *folio;
+	unsigned int order;
 	int r = 0;
 
-	svm_bo = vmf->page->zone_device_data;
+	folio = page_folio(vmf->page);
+	svm_bo = folio_zone_device_data(folio);
 	if (!svm_bo) {
 		pr_debug("failed get device page at addr 0x%lx\n", addr);
 		return VM_FAULT_SIGBUS;
@@ -1128,8 +1131,40 @@ static vm_fault_t svm_migrate_to_ram(struct vm_fault *vmf)
 	if (!prange->actual_loc)
 		goto out_unlock_prange;
 
-	/* Align migration range start and size to granularity size */
-	size = 1UL << prange->granularity;
+	order = folio_order(folio);
+
+	/*
+	 * A PMD device-private fault always passes the folio head in
+	 * vmf->page. If this prange still covers the whole folio, migrate
+	 * at folio order so HMM can collect MIGRATE_PFN_COMPOUND.
+	 *
+	 * Do not want migrate partial THP device memory. If do HMM will split
+	 * THP folio. If the compound folio has extra ref/pin the split will fail,
+	 * then skip migration, leave without page restore, then cpu keep retry.
+	 *
+	 * If the prange was split and no longer covers the PMD, do not call
+	 * split_folio() here: it is not exported to modules. Walk only this
+	 * prange and let migrate_vma_setup() split the PMD inside mm.
+	 *
+	 * If the fault address has PTE mapping device-private memory use
+	 * prange->granularity to decide migration size.
+	 */
+	if (order && !vmf->pte) {
+		unsigned long folio_start = ALIGN_DOWN(addr, 1UL << order);
+		unsigned long folio_last = folio_start + (1UL << order) - 1;
+
+		if (prange->start > folio_start || prange->last < folio_last) {
+			pr_debug("partial prange on device THP svms 0x%p prange [0x%lx 0x%lx] folio [0x%lx 0x%lx]\n",
+				 prange->svms, prange->start, prange->last,
+				 folio_start, folio_last);
+			size = 1UL << prange->granularity;
+		} else {
+			size = 1UL << max(prange->granularity, order);
+		}
+	} else {
+		size = 1UL << prange->granularity;
+	}
+
 	start = max(ALIGN_DOWN(addr, size), prange->start);
 	last = min(ALIGN(addr + 1, size) - 1, prange->last);
 
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index fc1ac33d6c4e..9f29df19299b 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -39,6 +39,8 @@
 #include "kfd_svm.h"
 #include "kfd_migrate.h"
 #include "kfd_smi_events.h"
+#include <linux/mm.h>
+#include <linux/leafops.h>
 
 #ifdef dev_fmt
 #undef dev_fmt
@@ -3185,6 +3187,57 @@ svm_fault_allowed(struct vm_area_struct *vma, bool write_fault)
 	return (vma->vm_flags & requested) == requested;
 }
 
+/*
+ * svm_range_cpu_huge_folio_order - folio order of a PMD-mapped CPU mapping
+ * @vma: VMA covering @va
+ * @va: CPU virtual address of the GPU retry fault
+ *
+ * GPU retry faults have no vmf->page. Walk to the PMD (mmap read lock is
+ * already held) and report whether that mapping is a huge PMD: anonymous
+ * THP or a device-private huge PMD. PTE-mapped pages return 0 so the caller
+ * keeps prange->granularity, matching svm_migrate_to_ram() which only
+ * expands on !vmf->pte.
+ *
+ * The PMD is read without the PMD lock and without a folio reference, so
+ * the folio behind it may be split, freed or reused concurrently (e.g. by
+ * MADV_DONTNEED, deferred split or migration, none of which need the mmap
+ * write lock). Do not dereference it: a huge PMD maps exactly one
+ * PMD_ORDER folio, so return that order directly. The result is only
+ * a sizing hint; migrate_vma_setup() re-checks the PMD under its lock.
+ *
+ * Return: PMD_ORDER, or 0 if the PMD is not a huge mapping
+ */
+static unsigned int
+svm_range_cpu_huge_folio_order(struct vm_area_struct *vma, unsigned long va)
+{
+	struct mm_struct *mm = vma->vm_mm;
+	pgd_t *pgd;
+	p4d_t *p4d;
+	pud_t *pud;
+	pmd_t *pmdp;
+	pmd_t pmd;
+
+	pgd = pgd_offset(mm, va);
+	if (pgd_none(*pgd) || unlikely(pgd_bad(*pgd)))
+		return 0;
+
+	p4d = p4d_offset(pgd, va);
+	if (p4d_none(*p4d) || unlikely(p4d_bad(*p4d)))
+		return 0;
+
+	pud = pud_offset(p4d, va);
+	if (pud_none(*pud) || unlikely(pud_bad(*pud)))
+		return 0;
+
+	pmdp = pmd_offset(pud, va);
+	pmd = pmdp_get_lockless(pmdp);
+
+	if (pmd_trans_huge(pmd) || pmd_is_device_private_entry(pmd))
+		return PMD_ORDER;
+
+	return 0;
+}
+
 int
 svm_range_restore_pages(struct amdgpu_device *adev, unsigned int pasid,
 			uint32_t vmid, uint32_t node_id,
@@ -3354,8 +3407,39 @@ svm_range_restore_pages(struct amdgpu_device *adev, unsigned int pasid,
 	kfd_smi_event_page_fault_start(node, p->lead_thread, addr,
 				       write_fault, timestamp);
 
-	/* Align migration range start and size to granularity size */
+	/*
+	 * Same policy as svm_migrate_to_ram(): if the CPU maps a device or
+	 * anonymous THP at this address and this prange still covers the
+	 * whole folio, migrate at folio order so HMM can collect
+	 * MIGRATE_PFN_COMPOUND. A split prange that not convers the THP keeps
+	 * using granularity. migrate_vma_setup() splits the PMD inside mm.
+	 *
+	 * GPU faults have no vmf->page, so inspect the PMD.
+	 *
+	 * If the fault address has PTE mapping use prange->granularity to decide
+	 * migration size.
+	 *
+	 */
 	size = 1UL << prange->granularity;
+	if (thp_migration_supported() && svm_is_private_zone(adev)) {
+		unsigned int order;
+
+		order = svm_range_cpu_huge_folio_order(vma, addr << PAGE_SHIFT);
+		if (order) {
+			unsigned long folio_start = ALIGN_DOWN(addr, 1UL << order);
+			unsigned long folio_last = folio_start + (1UL << order) - 1;
+
+			if (prange->start > folio_start ||
+			    prange->last < folio_last) {
+				pr_debug("partial prange on CPU THP svms 0x%p prange [0x%lx 0x%lx] folio [0x%lx 0x%lx]\n",
+					 svms, prange->start, prange->last,
+					 folio_start, folio_last);
+			} else {
+				size = 1UL << max_t(unsigned int,
+						    prange->granularity, order);
+			}
+		}
+	}
 	start = max_t(unsigned long, ALIGN_DOWN(addr, size), prange->start);
 	last = min_t(unsigned long, ALIGN(addr + 1, size) - 1, prange->last);
 	if (prange->actual_loc != 0 || best_loc != 0) {
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.h b/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
index bc0edf1bb819..90d694f86ba1 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
@@ -218,6 +218,13 @@ void svm_range_bo_unref_async(struct svm_range_bo *svm_bo);
 
 void svm_range_set_max_pages(struct amdgpu_device *adev);
 int svm_range_switch_xnack_reserve_mem(struct kfd_process *p, bool xnack_enabled);
+/* check adev has device private zone memory */
+static inline bool svm_is_private_zone(struct amdgpu_device *adev)
+{
+	struct amdgpu_kfd_dev *kfddev = &adev->kfd;
+
+	return (kfddev->pgmap.type == MEMORY_DEVICE_PRIVATE);
+}
 
 #else
 
@@ -281,6 +288,11 @@ static inline void svm_range_set_max_pages(struct amdgpu_device *adev)
 {
 }
 
+static inline bool svm_is_private_zone(struct amdgpu_device *adev)
+{
+	return false;
+}
+
 #define KFD_IS_SVM_API_SUPPORTED(dev) false
 
 #endif /* IS_ENABLED(CONFIG_HSA_AMD_SVM) */
-- 
2.34.1

