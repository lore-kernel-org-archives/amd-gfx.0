Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA731606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 07:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lWMC2Upo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 69F1A10E544;
	Wed,  9 Dec 2026 07:04:23 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012051.outbound.protection.outlook.com [52.101.48.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F7F910E544
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 07:04:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TPRdh4E0GRYtGPukdMGfHcWnaggovm+SOgUFKzTzmGlUYZWBcF41RpRH+e7o3zpFfMFQ14OXAOhm9CE3wwyczzVGL6MhAyhkcX8PbPDslv/vLwq+5JtCVuhOLBYNDTWIMrC9P9hAP7/cJjkM/D9+IKUhy0f9y+GeDZXWgoFLkwsQjmZ2P9evO3s4MUvavFSApcumgLlR0ISpGmolzyt0TNnQAvx7xOR5wH++7fhbf3CuD79cGW8c0ViZ9Pj5Lkj/npC9a/rAtEUcWYxOQlEuL5sIED1JwpquGBNiHknXJiCMQYiuRrCfIaEX6EEAfkb+pIwN//7u6Rq7TP1J7xqD3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QCfSB51lrjeFP5K4rvdOOvTtBqhLPc0cKQBi41hxb1E=;
 b=H95HUynN+XxzQ1UvDlf+gZhjSjkAcAPNwh/KNkw+ig8/HQftE+0IJo8K1YHzsrITW51reZ5DEv1UvnlFO0DjbFvzpcio+w48mNnwj3aIC5zP8Cdc9t5GsedvvOQAZfyXK3eDm7YhOP/N5x36E09UTTlX+NNpToRlr58xYhMpcCWGxHqW+mZckZXCYptLq+VxazLKjk09I2RLyEigiAF7u5A9kpnuWZa7WF7646KepBnf0fKsTIEQEyeTI8Vu52ZJZc1jfsIKKRpBMCUzOFx3WWTr2Dd1TVuEYNTRuNdnNiuO/bC1asAF9tuM0UuVZW05JFBxDGDM0dA6BeZNolpDfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QCfSB51lrjeFP5K4rvdOOvTtBqhLPc0cKQBi41hxb1E=;
 b=lWMC2UpoAmIsFof0/EwAx9A1+J1X0wjFjbSgSG3eh9Vd5vJUL7ncYBZ45renhcJ3dUfowQ3TzzRliYLtfiu3i+inyUvVy04GWQK9sC/5eiGjM0dQbiOLBtjzTe3Lo74Yt6VA+Cnb/+e5Y2VRPN79GnFr43oqMNxdJKdlJ1341TU=
Received: from PH7P220CA0076.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:32c::16)
 by SA1PR12MB6824.namprd12.prod.outlook.com (2603:10b6:806:25f::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 07:04:13 +0000
Received: from MW2PEPF00014677.namprd04.prod.outlook.com
 (2603:10b6:510:32c:cafe::78) by PH7P220CA0076.outlook.office365.com
 (2603:10b6:510:32c::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 07:04:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MW2PEPF00014677.mail.protection.outlook.com (10.167.249.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 07:04:13 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 01:04:12 -0600
Received: from pyuan-Chachani-VN.amd.com (10.180.168.240) by
 satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 01:04:11 -0600
From: Perry Yuan <perry.yuan@amd.com>
To: <Alexander.Deucher@amd.com>, <Christian.Koenig@amd.com>,
 <amd-gfx@lists.freedesktop.org>
CC: <Yifan1.Zhang@amd.com>, <perry.yuan@amd.com>
Subject: [PATCH] drm/amdkfd: optimize runlist updates when eviction leaves
 queues unchanged
Date: Wed, 9 Dec 2026 15:03:18 +0800
Message-ID: <20261209070318.231348-1-perry.yuan@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW2PEPF00014677:EE_|SA1PR12MB6824:EE_
X-MS-Office365-Filtering-Correlation-Id: 8f136041-3161-4d8d-1dd0-08df55c2a18b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|376014|1800799024|11063799006|6133799003|18002099003|261026121527099003|56012099006|261028144727099003|10067099003|261021123027099003|261022075727099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 8uqW492IP1VZFDe3G2peeEbHGIx9WjaORRDvVVY3laGMvjYjvGi4BDaJ7ZbqookJx5tq3+YCkkABayQOQATpMu9wE9nQk1Z5WSwtPAtwJd10MiCGQ7g5Gd4JUY+tjUVUoADaCW3RcHVimXv003FXy0MqE50XdhemNZ+q40K/gSVHGO2EHQeclKoimhMHiitczT/tK6sVqyVJBqIme/Id2RCSUc8CIinMC6hJi4j+IVoMNj5T6BUc7q9i382o+0QbJBx/cw1Xgn2HwVlGdmSKNdO7b5poXFKe63Ok/E6wkb+GI7UduVw3rNqU521P5a7o2GxmbZ7s9z7qBRTCB7TZiyjLW4GHmty7oxgwzRkgpSXfZTOKDrqBSeAlQX/9RFfmyfSq1d0l/TImapd4gYxl7LYmQTueDNA5BDuhrMjXXlcq7qeKknzFaBJYWruI6+tQWnDUuK2mGb8TRcgiIVRFGMLYHslSqYwYNv95SCvIfwUHpnkNgYBmW/NFGbATUwxoOs1Ni5LcactS/EJkJmw6VYP8vjdokgU5NRF6YF64uHkUgnN+4C668XhAL+PFutpwjuR7Ts9rwQhsdydmgjLMvLhP9jyR2kd0E6MgKs9yC6zZ4eXlC9IAObzlyxPLHy1Xe9XtgaGL5oFQomiYKqftZ6EX7qTBdXDuBxrBBbW+N9NsxyL6TXnzvN0ExXtl5+ygPmDT+UJlDBUBXTN7lXqYVg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(11063799006)(6133799003)(18002099003)(261026121527099003)(56012099006)(261028144727099003)(10067099003)(261021123027099003)(261022075727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hCJhqC4DFW+uA4Y1wkEYr+CYJQaBgUaFQXoKXlwcm6lzjFdxN4Or+4PGg35uYdkGbZJmCcEUv+TvsMZ5p+/V3+s2KLC/70e4AA+rq8gytkhbJoP9NuXeFYxAZyJiNNKwWI7vORqsq1vA/Dv5CDiQDTMUHfLEqvWWUJksMLEjxXJu/K3nG08X6QOO8sNmYjnuG71coeNPdvwMO32Rd1cdkXJ6vAF8fYcr1kXww9CsWWwXVbBwmMTTr28EkrbZnpmzgD32hE6eEEdxmdnJpiDFp8uBCkGjyVFcO0tRhwuMMgN4yxadRh0Lj6mD/1uvzmZauy/6IVsHYmxELCqAGuokfEiz9Pe0rD6gNbaKctSJIy0k65JW4YXKrNcI51efAwtqbmMnt5cZ3ii2Ro3Mpygo5LKA/84Vp5JZPiAO7rjgoZUUEqhM1NYNNhyW+Y+WAjOj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:04:13.1348 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f136041-3161-4d8d-1dd0-08df55c2a18b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW2PEPF00014677.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6824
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

A KFD process has a process-device (pdd) for every GPU it has opened, but
it usually has active queues on only some of them.
kfd_process_evict_queues() and kfd_process_restore_queues() walk all pdds.
With HWS (non-MES), evict_process_queues_cpsch() and
restore_process_queues_cpsch() always call execute_queues_cpsch(), which
unmaps every dynamic queue on the device and resubmits the runlist. This
also happens when the process has no active queue on that device, where
the runlist content does not change.

On a multi-GPU node, evicting one process (userptr or SVM MMU notifier,
TTM eviction) therefore preempts the queues of unrelated processes on all
the other GPUs, once on eviction and once on restore, and the evicting
context waits for one HWS round trip per GPU.

Only execute the queues when the eviction deactivated a queue or the
restore activated one. The debugger case keeps the unconditional update.
qpd->page_table_base is still refreshed on restore and is used by the
next runlist that is built for the device.

Benchmark: cross-GPU USERPTR invalidation interference
The aggressor opens all 8 GPUs, with an active queue only on GPU 0.
It invalidates a registered 4 KiB USERPTR page using MADV_DONTNEED
at a requested 200 Hz; restoration can coalesce requests. Independent
victims on GPU 1 or GPUs 1-7 run synchronous rocBLAS FP32 SGEMM in
private VRAM. Control retains GPU setup, hipHostRegister and the
CPU write schedule, but omits MADV_DONTNEED.

B = original driver without the optimization; P = patched driver.
Each trial measures 60 s after warmup, with tracing disabled.
Medians of 5 repeats per condition for 1 GPU, N=1024; 3 otherwise.

Throughput (GEMM/s; higher is better):
Workload         B control    B evict  P control    P evict    Gain
-------------------------------------------------------------------
1 GPU, N=1024       7840.1     6439.1     7843.1     7851.5   21.9%
7 GPUs, N=1024     55384.5    50199.4    55000.3    54584.2    8.7%
1 GPU, N=4096        157.0      123.3      157.1      157.1   27.3%

P99 host latency (us; lower is better):
Workload         B control    B evict  P control    P evict    Drop
-------------------------------------------------------------------
1 GPU, N=1024       190.97     589.83     191.54     191.30   67.6%
7 GPUs, N=1024      157.28     594.17     177.65     190.01   68.0%
1 GPU, N=4096      6460.18    8807.98    6376.16    6376.87   27.6%

Signed-off-by: Perry Yuan <perry.yuan@amd.com>
---
 .../drm/amd/amdkfd/kfd_device_queue_manager.c | 27 ++++++++++++++-----
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
index cf2cd4b6a7774..0ea70f02cde57 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
@@ -1465,6 +1465,7 @@ static int evict_process_queues_cpsch(struct device_queue_manager *dqm,
 	struct queue *q;
 	struct device *dev = dqm->dev->adev->dev;
 	struct kfd_process_device *pdd;
+	bool runlist_changed = false;
 	int retval = 0;
 
 	dqm_lock(dqm);
@@ -1496,6 +1497,7 @@ static int evict_process_queues_cpsch(struct device_queue_manager *dqm,
 
 		q->properties.is_active = false;
 		decrement_queue_count(dqm, qpd, q);
+		runlist_changed = true;
 
 		if (dqm->dev->kfd->shared_resources.enable_mes) {
 			retval = remove_queue_mes(dqm, q, qpd);
@@ -1519,11 +1521,16 @@ static int evict_process_queues_cpsch(struct device_queue_manager *dqm,
 
 	if (!dqm->dev->kfd->shared_resources.enable_mes) {
 		pdd->last_evict_timestamp = get_jiffies_64();
-		retval = execute_queues_cpsch(dqm,
-					      qpd->is_debug ?
-					      KFD_UNMAP_QUEUES_FILTER_ALL_QUEUES :
-					      KFD_UNMAP_QUEUES_FILTER_DYNAMIC_QUEUES, 0,
-					      USE_DEFAULT_GRACE_PERIOD);
+		/* Resubmitting the runlist preempts the queues of every
+		 * process on this device. Skip it if this process had no
+		 * active queue here, because the runlist is unchanged then.
+		 */
+		if (runlist_changed || qpd->is_debug)
+			retval = execute_queues_cpsch(dqm,
+					qpd->is_debug ?
+					KFD_UNMAP_QUEUES_FILTER_ALL_QUEUES :
+					KFD_UNMAP_QUEUES_FILTER_DYNAMIC_QUEUES, 0,
+					USE_DEFAULT_GRACE_PERIOD);
 	}
 
 out:
@@ -1680,6 +1687,7 @@ static int restore_process_queues_cpsch(struct device_queue_manager *dqm,
 	struct device *dev = dqm->dev->adev->dev;
 	struct kfd_process_device *pdd;
 	uint64_t eviction_duration;
+	bool runlist_changed = false;
 	int retval = 0;
 
 	pdd = qpd_to_pdd(qpd);
@@ -1714,6 +1722,7 @@ static int restore_process_queues_cpsch(struct device_queue_manager *dqm,
 
 		q->properties.is_active = true;
 		increment_queue_count(dqm, &pdd->qpd, q);
+		runlist_changed = true;
 
 		retval = dqm_repin_mqd_bo(dqm, q);
 		if (retval) {
@@ -1731,7 +1740,13 @@ static int restore_process_queues_cpsch(struct device_queue_manager *dqm,
 			}
 		}
 	}
-	if (!dqm->dev->kfd->shared_resources.enable_mes)
+	/*
+	 * Keep the unconditional runlist update for debug processes. Otherwise,
+	 * if no queue became active, defer the updated PD base to the next
+	 * runlist submission.
+	 */
+	if (!dqm->dev->kfd->shared_resources.enable_mes &&
+	    (runlist_changed || qpd->is_debug))
 		retval = execute_queues_cpsch(dqm,
 					      KFD_UNMAP_QUEUES_FILTER_DYNAMIC_QUEUES, 0, USE_DEFAULT_GRACE_PERIOD);
 	eviction_duration = get_jiffies_64() - pdd->last_evict_timestamp;
-- 
2.34.1

