Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A16606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 20:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JI6AQAkM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4092C10EDB7;
	Tue, 15 Dec 2026 20:20:09 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011050.outbound.protection.outlook.com [52.101.57.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 60F8310EDB7
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 20:20:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g5rmmg8mIEnzESEz83CeE0SQyhaEZG7WtSAzgTHBHogWkeddBmwhXqBOfrL3o2L+BvpQ/9rvLrmCFEjD8Yct49LjxWNjPT3rLNE8mkUmv7V3rnbGiKY/4Rm2DfdIqQMMkZPOxTFpyQQR/kwA/X86UOsXAn2aLRKxyrUPSsWPV5ABl2SpJ7QMwDj/z6pMxpcA8A4f/T3Kql/xAdeDC+zZGeVrlL7ttksyBzgBT59uSlFZsUyiU9JE/FUz7TcPKYghci08gvT9pv3hRvi3Fj/mW6gzw761OB+/mu5JBohDEeG5wy/sAqyQnGTwMxwcREGysolVck/l/KC5FW2tEcLN1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k6T3aFtuWstmbn122cjDQMaLX6iPel9UPWIFGrUDlkg=;
 b=s1PZ7Oo/HKIf1x7NIq7iz9mSAYpz/+VnkNTWDPuiYo3Q+6gFiWNRscyy177H/dKRq7WMC7GHc6QgJmB5I25tjmGB9504xq4BWjjAN2Q4wD9OXDkFgmB2/5zBlmmQJ1FV7l7HU9Vgctek4FhEF/8Ab4VpipVyv8AbSdwTQHp2zYxzjm/Rb0o6tCCOPY48BxN6G/tt2bCI9xvtnG5h0Kx4BdjsdPXPnD6JBjMVDrDH2Cl8t6W31Pvc7QaLXssgAT4qsf+CqZ5XUIVSHuF8tOnAujUmmjcP4GASFbZmoQtcnd+vzmXWP3HjfJrt4VOMLpg2vXW/3MoX8ZXR09sg5U/aCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k6T3aFtuWstmbn122cjDQMaLX6iPel9UPWIFGrUDlkg=;
 b=JI6AQAkMVEgGLUtT7BqsWSVDJsm7YtIB998Hl9FDFPo4h/VqpA5hC6peMySst2ongCz3a/IL6nu0aRaAdeFq2LcxiFfIFo1UONeLlWeWr6z+bIclLx/0zy83b8r4p+7pK89GRbaBeSswGOr7QmfysI7ArZmt83zFo3egswYlU40=
Received: from PH7PR03CA0026.namprd03.prod.outlook.com (2603:10b6:510:339::11)
 by CY8PR12MB7364.namprd12.prod.outlook.com (2603:10b6:930:50::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Tue, 15 Dec
 2026 20:19:25 +0000
Received: from SJ1PEPF000026C8.namprd04.prod.outlook.com
 (2603:10b6:510:339:cafe::90) by PH7PR03CA0026.outlook.office365.com
 (2603:10b6:510:339::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 20:19:23 +0000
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
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 20:19:23 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 14:19:20 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Tue, 15 Dec
 2026 12:19:20 -0800
Received: from Xiaogang-ROCM-Dev.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Tue, 15 Dec 2026 14:19:20 -0600
From: Xiaogang.Chen <xiaogang.chen@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Xiaogang Chen <xiaogang.chen@amd.com>
Subject: [PATCH v6 2/3] drm/amdkfd: Do not migrate partial THP memory at
 CPU/GPU page fault handler
Date: Tue, 15 Dec 2026 14:20:46 -0600
Message-ID: <20261215202047.292294-3-xiaogang.chen@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215202047.292294-1-xiaogang.chen@amd.com>
References: <20261215202047.292294-1-xiaogang.chen@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C8:EE_|CY8PR12MB7364:EE_
X-MS-Office365-Filtering-Correlation-Id: 1e0b5ddb-6926-44ba-ff2b-08df5ae8b58f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|22082099003|18002099003|261022075727099003|10067099003|261022105027099003|261021123027099003|261026140227099003|261026121527099003|261021121427099003|261028144727099003|261102130727099003|261102123227099003|11063799006|56012099006|261009223027099003;
X-Microsoft-Antispam-Message-Info: AFuVopaKIYqAmimqX1l+kVXATcXkKF9rg+3M2vj6VH3Syi5rEE9N4p3EjZEgS1zrugZpYY87cRkqHJUN1uPemMIanXKW8luPjow66SvCGAb7XU3ibxTlUPl5N3PnQNchmnFN9cadk+fiV4siBc0Ck1AkwoXD43nefl/IUkEhFkAKk4mTL/Y5sjiD7niSVYcl8XGNIAXujCG/N1mkMlkl5qKBgCev2v5f/8XekCs1yAHBSpTnfaensccXyv9Js9kE1ND29NpRrt8pu5/VD+U63L263R9bVvyzqAZ83DIpt7mNaQe2BiOeYiOo5VSo5d5GinSK71BOcciIBao+QEclyui+C/eOqqYd7iNxXqR4mNul5r8xp1ShqgMxv2yMm85WH9M/fDcjR0bSr3j1rnfIm0aaVQu0aI0FVZLlHExMi/DvapG+oJPXb5YbaQ/IjsWwheFe7AONB/qsNk9mA1KBElNT9wTj3nAaBEA5YWcTCp6OrTMtCZNFhvMCynLW+BLvbN1xHKtfoRxTECDmJheCoWr1m19yY0e/NKEp7gyia3Z/B0+TrUTaas91DWCKBrnHnI3wDP3bhYt0tQ/1eU8oSJRJTYpwSh4WFXLXaNljmFLFfBHCgttLNlVjHRTmD6xjiRnq7pLjCOXA209qw7XpggVexDBpIaJuY3B9NO68S7K62OxYOL6eBBoLpc5xACqxI2jxgYehQJrHPHQGeGFaHA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(22082099003)(18002099003)(261022075727099003)(10067099003)(261022105027099003)(261021123027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(261102130727099003)(261102123227099003)(11063799006)(56012099006)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: W4OG3sEfcm/6AmJNdU8EVcAqWIx9nkX7axDPNpqOrCW0+78ckEk0GLM77Aag/SaZzzNYqPvN8OSaGB5iMvMHlqWgyR4DotArGLYDSgsm+gQ80/WHnfHQoQlXrwZVDdNB+YrW9I+fS+ZBKCqe9AaL02cRKmNjtFnIMV161hL8VkXPVKoQm15ZNY9I8msyIjqZElbsfXZZW7B0DlYlRZhXazR4bZ0B3gYO4ZTfBHK9D30PeH4HmcMkYkHyOsNZl0tNiV4geefuDaKG0aNjp84982Pcx7FRvcLE1GRNU4lAbmlM7z5nNxgF/oEp5gzpW8Rj+Gml5HvMFLy+eXuH8w60pEsTcjU0QFD8QDsrbljlYuMi3pIbzDLqbhLvaIfNMwgPfjhFCOLeB82jHNR0XoYyf15y1xzIYVmyOaowu1Iq4VjU6tIFVyLwAY0S6HoqKLAe
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:19:23.3656 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e0b5ddb-6926-44ba-ff2b-08df5ae8b58f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C8.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7364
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
index c2d62057a7f9..b204f10c0231 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
@@ -1072,9 +1072,12 @@ static vm_fault_t svm_migrate_to_ram(struct vm_fault *vmf)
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
@@ -1117,8 +1120,40 @@ static vm_fault_t svm_migrate_to_ram(struct vm_fault *vmf)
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
index 0110d7584919..678255fcf37f 100644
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
@@ -3152,6 +3154,57 @@ svm_fault_allowed(struct vm_area_struct *vma, bool write_fault)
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
@@ -3321,8 +3374,39 @@ svm_range_restore_pages(struct amdgpu_device *adev, unsigned int pasid,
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

