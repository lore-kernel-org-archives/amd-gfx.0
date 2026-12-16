Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B94D606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 07:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1LwPN332
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2D6E910E8BA;
	Wed, 16 Dec 2026 07:33:43 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010014.outbound.protection.outlook.com [52.101.201.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A53410E8BA
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 07:33:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jXroi0Ly7gGr/ebaAiyqTXvWOyi1R3SjIbeO7Td71amn+gJzmgMCqxJLuo20M+jzIowdeR1VWV9OOrtyBuc8nrq8acqvV69V6kwoE9qp/bj0l2A19x2ZwfBBkUFNKWQLpYxq1QIJerW6Kov6c2cdArQ9Z5wifYhyswd2X5OEH0sfr6l2KN0IJNX+t3LUzRY13/040cDwVoE4+GSFZNq1bTRSPw6X8iek7mkZSTU+zfRAsB/vic4T05ShVB0txFz+Ce5BqbplnxynG+tRBkv3055MCYr5PHwJWyYhxxg69p44obPx2cXUSavp/+SVU+ebxDhYV9wQmyaSv6vgZoC/vQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eeMsW9UBLaZvpihuuNsFTQovnIXjzO1WOpYAOh6DHtc=;
 b=JyRkMZPTu/amAEu78AY8DEFg2OUWg2H7j8jr+w1jYhFvZhPM0pxpFejICSlW0JrFKV9ywTDFDpsJ6syZMKTfFAmSfTtORpdnT1bo+65PgjC4OQxjIcsVdkFFuJ+U3gD1eHgta7iIeil4ef1T602/ntSlkja20Yksax8sBsplVVLGsdIM2pMvbU5r9n5gVUJL2uPc/TqbhIlQYZ34oH0hDV6Oj1yHey7x+LBhR78S5RXyrZnHsWQXXD7d9U99RMWA2NNU/Ccn5eabz9ALnL36Kl3/R42dzyuGobM/69ZXIsVHe8WKE3YY4MoSEmolAv2sTl69uJrVLKUQe9VgibEuWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eeMsW9UBLaZvpihuuNsFTQovnIXjzO1WOpYAOh6DHtc=;
 b=1LwPN332gqug5BEvTQL9vXdF/W2/ewX1PxoablONIVj37mtlZFP+XGRfjAesUld60FV1jakv+o1S795VmW3rhcOzZdD7oObNi6/CV8i+NgmhL5K+9a3Nd13yPBAAoHCy3kK3hQF473F3+BOGyH4KDaoEd/g1ziaVcBe11qhvoWo=
Received: from SJ0PR13CA0223.namprd13.prod.outlook.com (2603:10b6:a03:2c1::18)
 by BL3PR12MB6379.namprd12.prod.outlook.com (2603:10b6:208:3b2::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 07:33:33 +0000
Received: from BY1PEPF0001AE1B.namprd04.prod.outlook.com
 (2603:10b6:a03:2c1:cafe::32) by SJ0PR13CA0223.outlook.office365.com
 (2603:10b6:a03:2c1::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Wed, 16
 Dec 2026 07:33:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BY1PEPF0001AE1B.mail.protection.outlook.com (10.167.242.103) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 07:33:32 +0000
Received: from pyuan-Chachani-VN.amd.com (10.180.168.240) by
 satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 16 Dec 2026 01:33:30 -0600
From: Perry Yuan <perry.yuan@amd.com>
To: <Alexander.Deucher@amd.com>, <Christian.Koenig@amd.com>,
 <Yifan1.Zhang@amd.com>, <amd-gfx@lists.freedesktop.org>
CC: <perry.yuan@amd.com>
Subject: [PATCH] drm/amdkfd: restore SVM ranges on an unbound high priority
 workqueue
Date: Wed, 16 Dec 2026 15:33:19 +0800
Message-ID: <20261216073319.1228024-1-perry.yuan@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE1B:EE_|BL3PR12MB6379:EE_
X-MS-Office365-Filtering-Correlation-Id: f02d81cf-8e05-4b39-2bb4-08df5b46e30d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|261022105027099003|10067099003|261021121427099003|261021135927099003|261021123027099003|261026121527099003|261009223027099003|261102123227099003|261022075727099003|261026140227099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: kUrxzFYwWPh1JSBc/n2p/6Fw+kUDXkuwD3T4Qo54btNeqBQyp/opQAmDAQRpiV2BpIeOZE9qhNphUjh5hU65E54n35xsfj0Xr52F7BXnt62vnJJjvMpgu+/AXgzxdWWoipBJYCETxSWuOVUUCeHN/FyZBNajC9xWSFDnPl7RFn/Nty9dw9XyHjwsbtKwvvHJNhg0t3RNPoa4Xtdl9lL76fvWykpd7zWhYdRDZXjpFEENPyvOwwPTCN5dVH+NBN/qzOV3x9AJUtW/22rWWpUVavjSC1gOhFPos48TUpWKJhAoq5ca2nTA9P5bd67JBS/E6ykpRcb8EeCh+YqsySYVQWFI5HotqOova9nw62IhFyeQjh4wYuXqGjubQr3MevYYIwZyMV1We4PgMYWhwdix5xoanMBOzHjat+RICo89fMdvfBXD7syhCy3e9qGN4UZcvRoJsj9RkiPIYYDhzgTt2XEQEd7R+qZCV5YjNK9VbqxczOyJk/B0e6WINjxmSGdHSPzzlpjra8pXZ9IU/ugA8PqEjY6JFhf0X2tJO26/QnQOwRHiHYqnO9UPBGeEns3qZEe79Ty5m4gcs0WSljL8X/2nZ6Wi1IwTnJonTx57DBMdJiDQIT+Aoh0XkySwp6MEnur9TaoCcOJAM3ZOJI727aLmxOKjg0n4FbUOWuYGDeBaw0Q2HV1XXY47gV2qcSR/BHdEKmamzRFAjCcHB2hoOg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(261022105027099003)(10067099003)(261021121427099003)(261021135927099003)(261021123027099003)(261026121527099003)(261009223027099003)(261102123227099003)(261022075727099003)(261026140227099003)(261028144727099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: J7Ko4WuUFq+bRvfb5N3l0EN4X/7NcjRiqT2fPAOuWb575kY52EVmgLq77mZMpJy8tyk0Wdiw/9RcUBLurA17x4oBsrSulHx5A9Web4Xga8INSB4pRZd/hZViivAUZqHT2gQKSulW7y2Ht7ampJ1S3oG26c/HiurAgAKoUjYaub8lNCCyfA6vFzDgteoQdFZvLPccTcZMVXMmja7DnmF7LOrV1HNs+K8NtmnHHZp13Z38cHU560BmO4jmkjb+vo9DK/F6Bf/YpkrsU2WzLQ83gslUWLcUxssEtOu7Khan1Wkrgm8fwi/LhLH2++E5jVQqS29GPVwI3b/JHziLa/QkvB+Ng2dlDfXnSS0//21FAhcJxB9eDzyFsiriqZfbTZp8c+xERwdwn3xcWDJ9x/0ryfXeVDWaDgu1rxSw/yVmOHI+osFDQIabRuyR3PatiI5W
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:33:32.4267 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f02d81cf-8e05-4b39-2bb4-08df5b46e30d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF0001AE1B.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6379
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

With XNACK off, an MMU notifier that invalidates a mapped SVM range
evicts the queues of the process and schedules svm_range_restore_work()
to map the ranges again and restore the queues.

The work is queued on system_freezable_wq, which is a per-CPU workqueue.
It runs with normal priority on the CPU where its timer expires, which
is normally the CPU on which the MMU notifier ran, and competes with the
tasks running there while the queues of the process stay stopped.

Queue it on a dedicated workqueue that is unbound and high priority. The
workqueue is still freezable. It is visible in sysfs, so that its nice
value, CPU mask and affinity scope can be changed while testing.

Tested on one AMD Instinct MI308X with XNACK disabled, using

The benchmark repeatedly migrates GPU-mapped SVM ranges between
two NUMA nodes using move_pages(), while a GPU kernel reads one
DWORD per 4 KiB page.

The migration thread and GPU submission thread are pinned to
CPU 16 and CPU 18, respectively. Gap is the sleep interval after
each migration. Busy indicates an additional CPU-bound thread
running on the migration CPU.

Before: system_freezable_wq
After:  WQ_UNBOUND | WQ_HIGHPRI | WQ_FREEZABLE | WQ_SYSFS

GPU kernel completion rate (kernels/s, higher is better)
     Size    Gap  Busy      Before       After       Gain
   16 MiB   5 ms    no    20266.74    17977.35    -11.30%
   64 MiB   5 ms    no      779.33     1819.86   +133.51%
   64 MiB   5 ms   yes      349.53     2993.98   +756.57%
  256 MiB   5 ms    no       33.10      254.45   +668.70%
   64 MiB  20 ms    no     4223.57     5254.64    +24.41%
   64 MiB    off    no    16420.78    16474.99     +0.33%

NUMA page migration throughput (GiB/s, higher is better)
     Size    Gap  Busy      Before       After       Gain
   16 MiB   5 ms    no       0.967       1.172    +21.25%
   64 MiB   5 ms    no       1.144       1.379    +20.60%
   64 MiB   5 ms   yes       0.682       0.796    +16.83%
  256 MiB   5 ms    no       0.758       1.007    +32.93%
   64 MiB  20 ms    no       1.007       1.051     +4.31%

Queue suspension time (us, lower is better)
     Size    Gap  Busy      Before       After      Saved
   16 MiB   5 ms    no        6647        7907    -18.96%
   64 MiB   5 ms    no       35945       35626     +0.89%
   64 MiB   5 ms   yes       95103       60806    +36.06%
  256 MiB   5 ms    no      388929      229322    +41.04%
   64 MiB  20 ms    no       35975       35684     +0.81%

Dispatch latency is measured from the first workqueue enqueue
to svm_range_restore_work() entry, excluding the delayed-work
timer.

Queue suspension time is measured from kgd2kfd_quiesce_mm()
entry to kgd2kfd_resume_mm() return, including scheduling delays,
mapping validation and retries.

Throughput values are medians of four untraced runs. Latencies
are medians collected from separate ftrace runs.

The dedicated workqueue reduces median restore worker dispatch
latency from 5-9 ms to 4 us. Queue suspension time decreases by
36.06% under CPU contention at 64 MiB and by 41.04% at 256 MiB.

The 16 MiB workload shows an 11.30% reduction in GPU kernel
completion rate. Earlier worker execution also increases restore
retries during ongoing page migration.

Signed-off-by: Perry Yuan <perry.yuan@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |  1 +
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 17 ++++++++++++++++-
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c     |  4 ++--
 3 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 10bb14b08824..38d4ab17a10d 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -1114,6 +1114,7 @@ struct amdkfd_ioctl_desc {
 bool kfd_dev_is_large_bar(struct kfd_node *dev);
 
 struct kfd_process *create_process(const struct task_struct *thread, bool primary);
+extern struct workqueue_struct *kfd_svm_restore_wq;
 int kfd_process_create_wq(void);
 void kfd_process_destroy_wq(void);
 void kfd_cleanup_processes(void);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 7fc09674a3bd..c71f5fc360e0 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -66,6 +66,12 @@ static struct workqueue_struct *kfd_process_wq;
  */
 static struct workqueue_struct *kfd_restore_wq;
 
+/* Restoring evicted SVM ranges takes CPU time while the queues of the
+ * process are stopped. Unbound and high priority, so that it does not
+ * compete for the CPU on which the MMU notifier ran.
+ */
+struct workqueue_struct *kfd_svm_restore_wq;
+
 static struct kfd_process *find_process(const struct task_struct *thread,
 					bool ref);
 static void kfd_process_ref_release(struct kref *ref);
@@ -713,7 +719,12 @@ int kfd_process_create_wq(void)
 		kfd_restore_wq = alloc_ordered_workqueue("kfd_restore_wq",
 							 WQ_FREEZABLE);
 
-	if (!kfd_process_wq || !kfd_restore_wq) {
+	if (!kfd_svm_restore_wq)
+		kfd_svm_restore_wq = alloc_workqueue("kfd_svm_restore_wq",
+						     WQ_UNBOUND | WQ_HIGHPRI |
+						     WQ_FREEZABLE | WQ_SYSFS, 0);
+
+	if (!kfd_process_wq || !kfd_restore_wq || !kfd_svm_restore_wq) {
 		kfd_process_destroy_wq();
 		return -ENOMEM;
 	}
@@ -731,6 +742,10 @@ void kfd_process_destroy_wq(void)
 		destroy_workqueue(kfd_restore_wq);
 		kfd_restore_wq = NULL;
 	}
+	if (kfd_svm_restore_wq) {
+		destroy_workqueue(kfd_svm_restore_wq);
+		kfd_svm_restore_wq = NULL;
+	}
 }
 
 static void kfd_process_free_gpuvm(struct kgd_mem *mem,
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index e76a60e2ecaa..21d1f73bf5b7 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -2167,7 +2167,7 @@ static void svm_range_restore_work(struct work_struct *work)
 	 */
 	if (evicted_ranges && r != -ENODEV) {
 		pr_debug("reschedule to restore svm range\n");
-		queue_delayed_work(system_freezable_wq, &svms->restore_work,
+		queue_delayed_work(kfd_svm_restore_wq, &svms->restore_work,
 			msecs_to_jiffies(AMDGPU_SVM_RANGE_RESTORE_DELAY_MS));
 
 		kfd_smi_event_queue_restore_rescheduled(mm);
@@ -2250,7 +2250,7 @@ svm_range_evict(struct svm_range *prange, struct mm_struct *mm,
 				pr_debug("failed to quiesce KFD\n");
 
 			pr_debug("schedule to restore svm %p ranges\n", svms);
-			queue_delayed_work(system_freezable_wq, &svms->restore_work,
+			queue_delayed_work(kfd_svm_restore_wq, &svms->restore_work,
 					   msecs_to_jiffies(AMDGPU_SVM_RANGE_RESTORE_DELAY_MS));
 		}
 		mutex_unlock(&svms->evict_lock);
-- 
2.34.1

