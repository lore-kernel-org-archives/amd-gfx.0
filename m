Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D66606A33A
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 21:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2Hh8SarG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD41010E9DE;
	Wed, 16 Dec 2026 21:50:58 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010009.outbound.protection.outlook.com
 [40.93.198.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7421710EF04
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 21:50:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NdbAkYl7mZo/A1v38pQ/tz04krxG4LmIrFY6VQG8wMAPGk7U1yrqAQYG5psyBajBbIF6LzTmafN5uQTTzrZbsTUeJCgAjsjyUjR59zq3tk72fTXgNtehOTHh5eBwrGz42efhek765HtdgyrYvNW1nbXlsVTzUpAEkf/6wTdxbfJnzZAtPeu/33SwLpIf3nStrenu10sG8fGY8lKDTrtQjrqhPl+iz74Z/TAJXmeGEzueg3cm4WGSzKedZWbwhRtxHmT5HUPzFvEnMcbEi6ERUA7mjxy/pPVUD1oWNCoyQk7N/FRKLxpmaIzpjogN8Talj/aMLZaLXmW8R9biLst2CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dLHWIMhP7T59k2qm29kK+mwzeWTpASNYUdtSVvd/B7A=;
 b=g3KDhRkJYg5s7Du6Fr+97BK/YG5FyIjrA3P0TgJsSJbUCOvd+bZetqKejw5uWukgTozpaualqn/ob3yJk15I512LlGpTfKvttI4aiIB2xOc02p83WFg7amOBzeMgVZp9a3epJJeQARQLPQQOKdGjmyHAgfSn3mUicxveALC8SR0QTEXP5nWfxIioV+zTzVcZGl7y6bRyHvCjVjeaV4JEoZ2elZBVWIevUu4W9/fdjpfX5CKDyoD26V6/SgdUErEG7xRaq8oRVI3bjkToiscsSscn8wwRyYMPNtDcVaPI/mlNk1dhTuchPO93zkp4K8ZFPa5WP4k+Fd9pQJpglstCnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dLHWIMhP7T59k2qm29kK+mwzeWTpASNYUdtSVvd/B7A=;
 b=2Hh8SarG5G2zCoysoYFESSTuVK9d3KFJGDA3BaYX9BHbTxEfbl2Bg+arV3WwBSxQwqOUPJEhjLj5edU8csEjcjkSEKtYGpnP6igtTYtZe2SyS5YFcrawR9CsBuhtOYVsoyyYxpdPciTtKiH3VXiZiU78jVm2Oa7ltUWulR+FidA=
Received: from DS7P220CA0073.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:259::7) by
 MW4PR12MB7383.namprd12.prod.outlook.com (2603:10b6:303:219::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.16; Wed, 16 Dec 2026 21:50:45 +0000
Received: from DSM2EPF0000000B.namprd02.prod.outlook.com
 (2603:10b6:8:259:cafe::30) by DS7P220CA0073.outlook.office365.com
 (2603:10b6:8:259::7) with Microsoft SMTP Server (version=TLS1_3,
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
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 21:50:44 +0000
Received: from eric-hp-elitebook-845-g7.amd.com (10.180.168.240) by
 satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 16 Dec 2026 15:50:42 -0600
From: Eric Huang <jinhuieric.huang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Eric Huang <jinhuieric.huang@amd.com>
Subject: [PATCH 3/4] drm/amdkfd: don't let a failed queue eviction leave
 queues live on GPU
Date: Wed, 16 Dec 2026 16:50:23 -0500
Message-ID: <20261216215024.63356-3-jinhuieric.huang@amd.com>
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
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000B:EE_|MW4PR12MB7383:EE_
X-MS-Office365-Filtering-Correlation-Id: 66828ea5-7259-463a-ba51-08df5bbea300
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|56012099006|5023799004|11063799006|261009223027099003|6133799003|22082099003|18002099003|261102123227099003|261026121527099003|261022105027099003|261022075727099003|261021123027099003|261026140227099003|261021121427099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 0dPkNTETYJp7+W/h4VOeMbVZcTYzKIwp0Uf945XQ48QwHMJxmf72Blbeeh1+1PBmskzbe/OA660UTVx3RtJUTS0mk5IjvlVS+89qFMR0o51U/TFjiG5v1TdklbeNl4rSEpRPV1F228ZgRrh1wtWBNxzqdDxzXSpll4pJlk1+KWkuy8p70rtTPROcR1RbecUdO8ZzRNPIa0WPhMD+NFcyyroF8GAuhYiZsXyLbfLYfOYM4meK/t7xz+evsIZ7k7H6/tVpKmtCUG5nZSgj15yKRzF3TJK1spnAGOjwcxiS+582Bqk8XSYurX3nD4zjbyVeUvyjCnOzT99n0skx5Db5c2uyVvix3plJkLhH+4nH8mlT2Wms0nGvdLQhlOYICTdzMmsuC+rfkiDoUZ1Oa1w0bxMox1rfcgreNzEn5kccUM26A8zGUAas0doxpxNbjKHpeq127n5hzadhIo7mS9a651c0cCSePzUa+ngJjWOBbj6Jo2zaRlHIb/gF/7zOdWH1kznik8wCCo77mxiks1Ke2F13GNo7WlCv7TT/e3Tb5F/0izjJlwKtF5ehOfD3eHatXqcKAuJTs/KkTVIqUI72eHIgQt6Rkd932E7QyTbFPCwDe3kpLde3VDKaFsmkwIlCY+xfKvJXjNSrjicx6/vU7xCURX719OHvniNB65A7+RIvIYeJC28ntrFd6K7rboOZKorhLEHCCprnCyfHi/ASmw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(56012099006)(5023799004)(11063799006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261102123227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021123027099003)(261026140227099003)(261021121427099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: qgTseRLjH/fEzMnFhf5adW45e8HTPOndLxC3TMDjkDTGJiHxL6In1h041uLfNEL3d5sOPfQOgBjVdL5jLVk/LHNhCOefyk5U760+wz7xundYMvR5+r4dJmCM+5AU1Z+R8+jePchATeC0s6u+F47wX2OVZHW0qOHkelUV/r3ps06PeohfIcoZS2UjxN1vcHf4Q6t2/jdSGT7rJx+WQqpR68q0PmaY2qsivP9VNkhYRpv74bdfJ5h9dR4nYghZgOMr2FupxXTt2FW8JTAA2/32TKcM/S55RENtwqAj1v/UlY5UMG4N5A1a2uK2hmwgWAzIRFjacxogDjVojRJDYurkR/onSaVrF1OUKiLYqE8rc4nM91J8iaT6yXAZCBdTCAm2hQGsaNhm7LrlRCkcb/ioGuClMvOqyfGzGK+wxflRcFJ3xlgvSo8sgBDi54Qq5Ulp
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 21:50:44.5742 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 66828ea5-7259-463a-ba51-08df5bbea300
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7383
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

Before invalidating userptr/SVM pages, amdkfd must stop a process's
GPU queues first. Three spots let that step fail silently while the
memory operation proceeded anyway:

- amdgpu_hmm_invalidate_hsa() and svm_range_cpu_invalidate_pagetables()
  ignored eviction failures and always returned true; now they return
  false so the mm core retries instead of continuing.
- evict_process_queues_cpsch() bailed out on the first MES queue
  removal failure, leaving later queues un-evicted; it now keeps
  evicting the rest and reports the first error.
- kfd_process_evict_queues() rolled back already-evicted queues on
  any failure; USERPTR/SVM/SUSPEND triggers now skip that unsafe or
  redundant rollback, while TTM keeps it since it's the only path
  that ever restores queues after a failure.

Signed-off-by: Eric Huang <jinhuieric.huang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c       | 10 +++++--
 .../drm/amd/amdkfd/kfd_device_queue_manager.c | 22 ++++++++++----
 drivers/gpu/drm/amd/amdkfd/kfd_process.c      | 30 +++++++++++++++++--
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c          | 12 ++++++--
 4 files changed, 62 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
index a7d13e337d846..9b3ef0684ceae 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
@@ -105,13 +105,19 @@ static bool amdgpu_hmm_invalidate_hsa(struct mmu_interval_notifier *mni,
 				      unsigned long cur_seq)
 {
 	struct amdgpu_bo *bo = container_of(mni, struct amdgpu_bo, notifier);
+	int r;
 
 	if (!mmu_notifier_range_blockable(range))
 		return false;
 
-	amdgpu_amdkfd_evict_userptr(mni, cur_seq, bo->kfd_bo);
+	r = amdgpu_amdkfd_evict_userptr(mni, cur_seq, bo->kfd_bo);
 
-	return true;
+	/*
+	 * If queue eviction failed, the GPU may still be able to access
+	 * these pages. Ask the core mm to retry rather than letting the
+	 * invalidation proceed while queues could still be live.
+	 */
+	return r == 0;
 }
 
 static const struct mmu_interval_notifier_ops amdgpu_hmm_hsa_ops = {
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
index b1c1a806deac9..06b6f9cb8f8c1 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
@@ -1556,7 +1556,7 @@ static int evict_process_queues_cpsch(struct device_queue_manager *dqm,
 	struct kfd_process_device *pdd;
 	bool remove_all;
 	bool runlist_changed = false;
-	int retval = 0;
+	int retval = 0, r;
 
 	dqm_lock(dqm);
 	if (qpd->evicted++ > 0) /* already evicted, do nothing */
@@ -1601,11 +1601,22 @@ static int evict_process_queues_cpsch(struct device_queue_manager *dqm,
 		runlist_changed = true;
 
 		if (dqm->dev->kfd->shared_resources.enable_mes && !remove_all) {
-			retval = remove_queue_mes(dqm, q, qpd);
-			if (retval) {
+			r = remove_queue_mes(dqm, q, qpd);
+			if (r) {
 				dev_err(dev, "Failed to evict queue %d\n",
 					q->properties.queue_id);
-				goto out;
+				/*
+				 * Keep evicting the remaining queues instead of
+				 * bailing out here. Leaving queues behind this
+				 * one still marked active/not-evicted would let
+				 * them keep accessing memory the eviction was
+				 * meant to protect. Remember the first failure
+				 * and report it once all queues have been
+				 * processed.
+				 */
+				if (!retval)
+					retval = r;
+				continue;
 			}
 		}
 
@@ -1615,7 +1626,8 @@ static int evict_process_queues_cpsch(struct device_queue_manager *dqm,
 	/*
 	 * Heavy-weight TLB flush after MES removes queues to ensure
 	 * in-flight memory accesses complete before memory is freed/migrated.
-	 * HWS does this automatically, MES does not.
+	 * HWS does this automatically, MES does not. Flush even if some
+	 * queues above failed to evict, to catch up whatever we could.
 	 */
 	if (dqm->dev->kfd->shared_resources.enable_mes)
 		kfd_flush_tlb(pdd);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 7c60dc20a10f1..b1173bfa13582 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -2246,9 +2246,35 @@ int kfd_process_evict_queues(struct kfd_process *p, uint32_t trigger)
 	return r;
 
 fail:
-	/* To keep state consistent, roll back partial eviction by
-	 * restoring queues
+	/*
+	 * Eviction triggered by a userptr or SVM MMU notifier means host
+	 * pages this process's queues were accessing are being unmapped or
+	 * moved. Queues already evicted on other devices must stay evicted
+	 * here: restoring them would put them back on the GPU while those
+	 * pages are in flux, which is unsafe regardless of whether this
+	 * device's eviction succeeded. They get restored normally later by
+	 * restore_userptr_work / svms->restore_work once the pages are
+	 * revalidated.
+	 *
+	 * kfd_suspend_all_processes() signals the eviction fence and later
+	 * kfd_resume_all_processes() unconditionally restores every pdd of
+	 * every process regardless of whether suspend's eviction succeeded.
+	 * Rolling back here too would leave those pdds already restored
+	 * (qpd->evicted == 0), so the unconditional resume-time restore
+	 * would hit restore_process_queues_cpsch()'s
+	 * WARN_ON_ONCE(!qpd->evicted). So this trigger must not roll back
+	 * either, purely to avoid double-restoring, not for a page-lifetime
+	 * reason like userptr/SVM.
+	 *
+	 * TTM eviction (evict_process_worker()) has no such unconditional
+	 * restore on failure, so it still needs the rollback below to avoid
+	 * leaving queues evicted forever.
 	 */
+	if (trigger == KFD_QUEUE_EVICTION_TRIGGER_USERPTR ||
+	    trigger == KFD_QUEUE_EVICTION_TRIGGER_SVM ||
+	    trigger == KFD_QUEUE_EVICTION_TRIGGER_SUSPEND)
+		return r;
+
 	for (i = 0; i < p->n_pdds; i++) {
 		struct kfd_process_device *pdd = p->pdds[i];
 
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index b23ec4f1da5bd..ce1b12a2160b5 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -2838,6 +2838,7 @@ svm_range_cpu_invalidate_pagetables(struct mmu_interval_notifier *mni,
 	struct svm_range *prange;
 	unsigned long start;
 	unsigned long last;
+	int r;
 
 	if (range->event == MMU_NOTIFY_RELEASE)
 		return true;
@@ -2859,7 +2860,7 @@ svm_range_cpu_invalidate_pagetables(struct mmu_interval_notifier *mni,
 
 	switch (range->event) {
 	case MMU_NOTIFY_UNMAP: {
-		int r = svm_range_unmap_from_cpu(mni->mm, prange, start, last);
+		r = svm_range_unmap_from_cpu(mni->mm, prange, start, last);
 
 		/* -ESRCH means the process is already gone, e.g. normal
 		 * exit_mmap() teardown removes it from kfd_processes_table
@@ -2873,13 +2874,18 @@ svm_range_cpu_invalidate_pagetables(struct mmu_interval_notifier *mni,
 		break;
 	}
 	default:
-		svm_range_evict(prange, mni->mm, start, last, range->event);
+		r = svm_range_evict(prange, mni->mm, start, last, range->event);
 		break;
 	}
 
 	svm_range_unlock(prange);
 
-	return true;
+	/*
+	 * If queue eviction failed, the GPU may still be accessing the
+	 * range this notifier is about to invalidate. Ask the core mm to
+	 * retry instead of letting the invalidation proceed regardless.
+	 */
+	return r == 0;
 }
 
 /**
-- 
2.43.0

