Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89324606A336
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 12:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ernSr3TQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3114F10F592;
	Wed, 23 Dec 2026 12:23:22 +0000 (UTC)
Received: from DM5PR21CU001.outbound.protection.outlook.com
 (mail-centralusazon11011070.outbound.protection.outlook.com [52.101.62.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D9B810F592
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 12:23:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oRnqVdFln40GmPlXr6Et/cP1/Nt7OW2WEJkV7jVsSsTo0vyBSC+1OgcB5gyGLOkRPGu8Kk7iV6UMPmm9ZYCAIRn7N4D2Nab2fLni0Ef5dj5t8mSao9jshOAa9IowFEHeF0XF4Ju9UsNd4Sy8oEX2asLn5Rts/bqExsb05p3cHmTKXko7i16qAqjVRWQlJ5/AlNt4aofcYutWhFR2uBuZqO0QCdieNUIO/A5awvAwS6L6KyHypyIihGPsDqr4MbXC6dKcPMHMB6qzEp+9Wdh0GSVIfSSC/tCZkDrX9g8g9LP91ul/oweuJH4yUOtBM2IaZKZnOhHT4DOOCN1RziHa6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Sz0xLx3OQayUa/TpbRJt50OZGdny7chRcGEjHKg3LMw=;
 b=nWwn4qY3o7WQS8fqBvgNwIlvvdWo0u9WfvHWz5HDlmggq4GcBi6zw67x2ZAYjTw7u+/0zKRlsdyFx44/PumpA1/XWQ02MxUTTmSTafkXGoIJzPPCiGmhW4jk3f3HGaBuBfIiCHWQ502BTuFOw6viQtvGyxMEkEuLkoLD8isGRGB837jAgCVckPGRWlHTICqgj0b5SuOxa7BP/uTTmPNPhTC6ki5d1RnIQOf1YgR3I17iQscN4m16MMon4shuvzZ1imw9Go09NaqAqnnFFuL3jPaZzu3VE3Tv3EmB4/P1Vz0Sgx8F6oBKnXd0sQSTIAZ3d0iyyMEC6iElFQCB7WHM6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Sz0xLx3OQayUa/TpbRJt50OZGdny7chRcGEjHKg3LMw=;
 b=ernSr3TQgaRBoiLJKVFlYyHEEx8/hiRoz3QlU9y//zU8ObNcnymI/M89iA2g1vheTrEdqnEY11W2U+UQqHCF4lLH8DBPYSnFr2AXXR3kZHzYYNVwhfYggUkY2Dm3o1Sk259Ft8otU6tMKmR5xyOjDJ2tRz8dQm4xg7MWrEtl3YI=
Received: from BL6PEPF0006F22E.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:20f:fc02::714) by DS0PR12MB8413.namprd12.prod.outlook.com
 (2603:10b6:8:f9::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 12:23:10 +0000
Received: from BN3PEPF00022BBA.namprd04.prod.outlook.com
 (2603:10b6:40f:fc02::a54) by BL6PEPF0006F22E.outlook.office365.com
 (2603:10b6:20f:fc02::714) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Wed,
 23 Dec 2026 12:23:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN3PEPF00022BBA.mail.protection.outlook.com (10.167.248.116) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 12:23:09 +0000
Received: from amberlin-dev.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 06:23:06 -0600
From: Amber Lin <amber.lin@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Amber Lin <amber.lin@amd.com>
Subject: [PATCH v2] drm/amdkfd: Fix DQM lock self-deadlock in
 clean_process_queues_cpsch
Date: Wed, 23 Dec 2026 07:21:55 -0500
Message-ID: <20261223122155.1797276-1-amber.lin@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BBA:EE_|DS0PR12MB8413:EE_
X-MS-Office365-Filtering-Correlation-Id: 37d5e593-0be9-4d06-2dec-08df60ef81c0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|82310400026|36860700016|18002099003|10067099003|261026140227099003|261022075727099003|261021121427099003|261009223027099003|261022105027099003|261102123227099003|261021123027099003|261028144727099003|261026121527099003|6133799003|5023799004|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: jKS1HY6mXI5XD8DzeNZ9C4FvOfd3JlkubJ/tI4CD2oll4uVNw7uqtWnGQ8/3JNPYbAxm5sgNHqCtnGz4X4lu11XqnBK3PpdbBbAOOvHBz2MxLNAvi7iVjw9lbyJLRNc247TYiZrs0b+xF/hg35Wg+IPNHZB7G4nGWXPHz7E+eJaRUiDs4sd40fKUuLGiKgJnHB4GC6H0sSyfR0QAchUbY8HTDimjz0KzDa90//swxtEW+EVPDMGNHHyzneQi3Z8/Z7ukdIkLHhp8v8xB/cRXnQSfiVYSCE1My0pD93624nD498irVxJ50nnp14XCRHf4yamHhrgwTo3hW6fIlU00a8nUcPwnIg9Ogeu87MCbGJkXtWnMh3MdWUYuO3yubQCYhfixwVKSVM7XHhwOL25pJSWEgPUWhDmyd9weqjVwwHaBKIhMGRPJnsm0Gs6hPVOZSOA9dxDKtMJC8HWEgFJw1lSYjkBPnjaojrMmkSoEAaid/96WZq/fcVr1s/S9Xopm64ufi6+nEmKGwfDYhRsLPL8LNkfzLGPunX8HSQE8os2/7TGnc1y8100THiQ1S/H8QIus9gblgk5qXjOeWVCNl/jOb1ep21pXQ4YvYDxazsty+0D62I//d0CQLx2gPXPIPTrzFuz32KIYYJTOGo0ekWA1B23ouwTsrGMi7rNPdnoerPlRKv2DhUN3WGDJ5zUfGJ1SbZ3iFDVSIpfH8Sg7UA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(82310400026)(36860700016)(18002099003)(10067099003)(261026140227099003)(261022075727099003)(261021121427099003)(261009223027099003)(261022105027099003)(261102123227099003)(261021123027099003)(261028144727099003)(261026121527099003)(6133799003)(5023799004)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: J+qDkY0XcFfAyTC3glZDNEaa0RSLCNoJzryQrjnSQC+12FFQ7yc9t50aYtWNPA1ys4kOZyR6j541u7zFmDN9KljUQnK+Qk4jeroDMdn8l+80ir8aXAXGBCZdL4BQmhwOGp6nx1ohGksuettYtLdm7cPSdvojlEQZOqmcr8hNcAtrzD3GJzTnNDrYmZ7aK7gRxJGl00EVy5nB9v1vdPUiM3XrMsOQdElf4K5dyDkCsRuP0TZ/sPnF7jkUbRR9TDhYm0w19mAlJzEKOAajE6m4iZsCw0yYCgw94wFhNpr+H9kSr7X81oIVzhLdIvABGrOGCxPVtDixz8jTLi3fgrI/+ayVyvxpEJFmMeiufPn7PyxKnzKDYzJj3dTx16m9UTEdvWNLEROzubHwG/MSXzsllo5zzLcD2iNZATU8n4bpAatRpCBZ3QNLXq8t/bfoEg1+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 12:23:09.9965 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 37d5e593-0be9-4d06-2dec-08df60ef81c0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BBA.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8413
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

clean_process_queues_cpsch() holds the DQM lock while calling
hqd_gfx_clean_fault(). On gfx9 this runs the cleaner shader through
amdgpu_job_submit_direct() on a compute ring. With enforce isolation
enabled, amdgpu_ring_alloc() ->
amdgpu_gfx_enforce_isolation_ring_begin_use() -> amdgpu_gfx_kfd_sch_ctrl()
stops the KFD scheduler via kgd2kfd_stop_sched() -> halt_cpsch(), which
takes the same non-recursive DQM lock. The KFD IH interrupt_wq worker
then blocks forever on its own lock.

Drop the DQM lock while the cleaner shader runs. To keep the dynamic
queues from being remapped meanwhile, add dqm->fault_clean_in_progress:

- map_queues_cpsch() does nothing while it is set, so queue creation,
  restore and unhalt cannot put queues back on the runlist. The queues
  are mapped once the shader has finished.
- stop_cpsch() waits for the cleaner to finish, so the scheduler cannot
  be torn down (e.g. on suspend) under a running shader. halt_cpsch()
  deliberately does not wait, as the cleaner itself triggers it.
- The cleaner is skipped if the scheduler is no longer running.

The reset domain semaphore is released before the DQM lock is retaken,
so the DQM lock is never waited for while holding it, and it is
reacquired (trylock) around the final map_queues_cpsch().

Concurrent cleaners on one DQM cannot happen: they only run from the
per-node interrupt work item, which does not run concurrently with
itself.

Fixes: a6332b847187 ("drm/amdkfd: Fix TCP XNACK scoreboard reset race")
Fixes: 923d09ab1f9a ("drm/amdkfd: Fix TCP XNACK scoreboard reset race on MI300")

Signed-off-by: Amber Lin <amber.lin@amd.com>
---
 .../drm/amd/amdkfd/kfd_device_queue_manager.c | 49 +++++++++++++++++--
 .../drm/amd/amdkfd/kfd_device_queue_manager.h |  6 +++
 2 files changed, 51 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
index b1c1a806deac..ad8c75d3cd7c 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
@@ -1691,12 +1691,42 @@ static int clean_process_queues_cpsch(struct device_queue_manager *dqm,
 			    0,
 			    USE_DEFAULT_GRACE_PERIOD,
 			    false);
+	if (retval || !dqm->sched_running) {
+		up_read(&dqm->dev->adev->reset_domain->sem);
+		goto out;
+	}
+
+	/* The cleaner shader is submitted directly to a compute ring. With
+	 * enforce isolation enabled, the ring's begin_use handler stops the
+	 * KFD scheduler, which ends up in halt_cpsch() and takes the DQM lock.
+	 * Holding the lock here would therefore deadlock, so drop it while the
+	 * shader runs.
+	 *
+	 * All dynamic queues are unmapped at this point. Keep them unmapped
+	 * until the shader is done: fault_clean_in_progress makes
+	 * map_queues_cpsch() a no-op, and stop_cpsch() waits for us. Do not
+	 * wait for it in halt_cpsch(), since the cleaner itself triggers that.
+	 */
+	WRITE_ONCE(dqm->fault_clean_in_progress, true);
+	dqm_unlock(dqm);
+
+	dqm->dev->kfd2kgd->hqd_gfx_clean_fault(dqm->dev->adev);
+
+	/* Release the reset semaphore before retaking the DQM lock, so we
+	 * never wait for the DQM lock while holding it.
+	 */
+	up_read(&dqm->dev->adev->reset_domain->sem);
 
-	if (!retval) {
-		dqm->dev->kfd2kgd->hqd_gfx_clean_fault(dqm->dev->adev);
+	dqm_lock(dqm);
+	WRITE_ONCE(dqm->fault_clean_in_progress, false);
+	wake_up_all(&dqm->fault_clean_wait);
+
+	if (down_read_trylock(&dqm->dev->adev->reset_domain->sem)) {
 		retval = map_queues_cpsch(dqm);
+		up_read(&dqm->dev->adev->reset_domain->sem);
+	} else {
+		retval = -EIO;
 	}
-	up_read(&dqm->dev->adev->reset_domain->sem);
 
 out:
 	dqm_unlock(dqm);
@@ -2552,6 +2582,15 @@ static int stop_cpsch(struct device_queue_manager *dqm)
 	int ret = 0;
 
 	dqm_lock(dqm);
+	/* The fault cleaner shader runs without the DQM lock. Wait for it to
+	 * finish before tearing the scheduler down.
+	 */
+	while (READ_ONCE(dqm->fault_clean_in_progress)) {
+		dqm_unlock(dqm);
+		wait_event(dqm->fault_clean_wait,
+			   !READ_ONCE(dqm->fault_clean_in_progress));
+		dqm_lock(dqm);
+	}
 	if (!dqm->sched_running) {
 		dqm_unlock(dqm);
 		return 0;
@@ -2781,7 +2820,8 @@ static int map_queues_cpsch(struct device_queue_manager *dqm)
 	struct device *dev = dqm->dev->adev->dev;
 	int retval;
 
-	if (!dqm->sched_running || dqm->sched_halt)
+	if (!dqm->sched_running || dqm->sched_halt ||
+	    dqm->fault_clean_in_progress)
 		return 0;
 	if (dqm->active_queue_count <= 0 || dqm->processes_count <= 0)
 		return 0;
@@ -3800,6 +3840,7 @@ struct device_queue_manager *device_queue_manager_init(struct kfd_node *dev)
 
 	if (!dqm->ops.initialize(dqm)) {
 		init_waitqueue_head(&dqm->destroy_wait);
+		init_waitqueue_head(&dqm->fault_clean_wait);
 		INIT_DELAYED_WORK(&dqm->notify_unmap_work,
 				  mes_notify_unmap_work_handler);
 		return dqm;
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.h b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.h
index 2e4f1c467b00..1fec3be8444c 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.h
@@ -277,6 +277,12 @@ struct device_queue_manager {
 	bool			sched_running;
 	bool			sched_halt;
 
+	/* The GFX9 fault cleaner shader is running with the DQM lock dropped.
+	 * Written under the DQM lock. While set, queues must not be mapped.
+	 */
+	bool			fault_clean_in_progress;
+	wait_queue_head_t	fault_clean_wait;
+
 	/* used for GFX 9.4.3 only */
 	uint32_t		current_logical_xcc_start;
 
-- 
2.43.0

