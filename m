Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B22606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 12:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KIaLbYWc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D509D10EE39;
	Mon, 28 Dec 2026 12:01:28 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010042.outbound.protection.outlook.com
 [40.93.198.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1021110EE3B
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 12:01:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uh+Nz1TII3Ca9hGGJk90wlMkKM33coNxrue6HBsj4mtnlprcR2pLGqgCRBDk6vXCWuDsbnf1TcAuf7ys/wK7EB6wW7B8qH+joqJxE2lKl1bFHARilRANwLBB5UKUfxZzLw1FphRNGubiHNaSaqAz2q+4baESLL61j0j9mDeNCAqIVZay5ZUnGMZmKflmdeVO+Xnw5IFm/H2GZoRYskGk8RHpUKFxhx0BKYBbf/0VAem1a+zzEcJRaVYlGGQY9OwrCtvHxc8YcKQAQRoyqJQsBErNujaUJvrdmw4FZjapZ4rBAByKSfIvvQL5tYvXkl/SUY+PAtYiP9fsDeF26tK0ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dOHYdcgJGNWIXlxu+c69t52dsOb4Pz/ZyWDDWam+9hs=;
 b=MQLkzHf2h0dTDOwLXFY29KWQR8NgI4kJLZW1lRVg4JnutFVICSoUa+Q8cO83LZw24APkrwccHg7tq70bnAI0qYK52UZr5+Bo0MthIzoW0SzulwAkyNvRttyCX6gg+Ug+BxBYwppX2QJZwnL5bh3ThOWYvW/Xm51ugCQC4zpFm2BsF1DKNrgIzSEox68+O0YTTuu8SEqsCwqdznGszc7sskv4lCQ4QuHql/X1u73DOJV3oyQGQoj96w+Ds6c1sGFdabYW+q0agkkGlxjKAEZ7/O4XK1XAg5k7gW601wbGvxPmm84w5axriMgaK/WV8C2rRtklq6YWMdcPqZsg3sjqPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dOHYdcgJGNWIXlxu+c69t52dsOb4Pz/ZyWDDWam+9hs=;
 b=KIaLbYWcg1Xagwq73XXR482VZoYhmNeZA1HHxXuTp4XImNjHFk73Xk3XHPa7k9K+H4brd7pKnqOfkgLnwym/6yaNUHx3sBrABbixyervRv/UPFl805C9qAw4cSQvqeWQWV04R0Zt3DYG9u0teuRMmUufXjNyJcP7Yix1M03ZXms=
Received: from CH0PR03CA0092.namprd03.prod.outlook.com (2603:10b6:610:cd::7)
 by SA5PPF7D510B798.namprd12.prod.outlook.com (2603:10b6:80f:fc04::8d0) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 12:01:20 +0000
Received: from DS4PEPF000001C1.namprd21.prod.outlook.com
 (2603:10b6:610:cd:cafe::13) by CH0PR03CA0092.outlook.office365.com
 (2603:10b6:610:cd::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 12:01:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS4PEPF000001C1.mail.protection.outlook.com (10.167.23.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 12:01:19 +0000
Received: from amberlin-dev.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 06:01:15 -0600
From: Amber Lin <amber.lin@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Gang.Ba@amd.com>, <Jay.Cornwall@amd.com>, Amber Lin <amber.lin@amd.com>
Subject: [PATCH 2/2] drm/amdkfd: Fix dqm deadlock in clean_process_queues_cpsch
Date: Mon, 28 Dec 2026 07:00:31 -0500
Message-ID: <20261228120032.3208755-2-amber.lin@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228120032.3208755-1-amber.lin@amd.com>
References: <20261228120032.3208755-1-amber.lin@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C1:EE_|SA5PPF7D510B798:EE_
X-MS-Office365-Filtering-Correlation-Id: a02ca5a6-9b5b-4820-4909-08df64da48f2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|261223233116899003|376014|23010399003|1800799024|36860700016|11063799006|56012099006|6133799003|18002099003|22082099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261009223027099003|261022105027099003|261022075727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: qiPH61bdK96D+lpJFxNs4ca24x0PdTtdbzD/uhd87Zxn3T+FiwH3S/gfkkQPyUOQr0yieftoT3zVCKtMv52ic+rTM1zjpOQG3g5WbxYavmiy3hLwLRI56ycbQgGBybyb6fU0mCSCTmtPhfV2E5F6PnXl1B+hy7sccC6ABO+UmQtpaOKAYLxzV+gv0803QpT+FWlxemF2NmRiHuL4PkzYHQIFt4IEFVfcXq+1KijxhMe0U0k+E1dtCI3W2ifFM+dM6EF4PTM/R8IPYG9EMVExx3yAj9N5ZXqnY2hYL2QNmEqIBoad4fEpSVd9cF3oLMj7kXycB0l5ebSeC6UvbFVEA0YSRlkcVf7EuECSD2O/nOpIuopsRPESVi59POQCinUxSe4j3aMYD2HQgbRN/irTjoGu4YvgtTTB7qq4qJHK6fLsz93stcYZzwR3QajQX+PT2UiW/DlcZhuzfccxXq6KxmFfjCaBTmAKIXyNf5UU9aa2kkHfr3QeiOlo0Yiy87ZImUf7EFKc+QqgG+YlO9x+LJgx3G7JCuQnoUzwteOqaJ8j6geVUAB2voPNPwSO2O67vlisolaaIciTWWgr0rFGa4Fp3Gy3tiAdeRtpBqHfLk4+Xp5cVS2rduksQIjfrexLR3/Pdjml+139t2a+XYJCxT9jpP6IsUrshUy9kUfZBFZPuDTPQSFObptpwqTJaJC9BVLN0k+mRSD4KqjHOMXTrg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(261223233116899003)(376014)(23010399003)(1800799024)(36860700016)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(261022075727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: AG2jHS2Ds5+oPFT3Y3uNuJBi6r2t/oKYoP9QnWJVFjXPx4C8r2OHVliQ3lqWulPyT+33zl4rVbiU0eVoOvkJk6H2U48OCyAiIyDrVOrH+D1wOxAMOMSl3F0uk+gW8YGbeWw4RIJ2duMY62uDOZyPnBO4PKYZAcwJALV9bpLs9RqcYL/gdQTpXAY1b3FN6lGRRekkXxb/cEpy3A20v8LXO5mTjwjAnnE4e4NQI8O9LZgk1D6AhvDV2Wm3uwZVbLPrue9RHPanBZIb6u/8AfEJLmHdiHSdjgOk5XIEAWtUSbZ4Uu93Mc6Z12V7EREGd9diTPsgh/BLsxuB67+qV4T28TcwOh0b9Yseu4UXigxnPympsLlhRyCFpq2cuOSiFtNmEuOk7/2iZWJTBUKuxJ3Uvbq8rYCmA+HrTsG574Ump9rTV0M+4hnc1Pttly9lEY6u
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 12:01:19.8680 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a02ca5a6-9b5b-4820-4909-08df64da48f2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS4PEPF000001C1.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPF7D510B798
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

clean_process_queues_cpsch() holds the KFD dqm lock while calling
hqd_gfx_clean_fault(). On GFX9 hqd_gfx_clean_fault() runs the cleaner
shader through amdgpu_job_submit_direct() on the GFX ring. With enforce
isolation enabled, this GFX process needs to stop KFD process via
kgd2kfd_stop_sched() -> halt_cpsch(), which takes the same KFD dqm lock.
The KFD IH interrupt_wq worker then blocks forever on its own lock shown
in following stack dump:

  mutex_lock
  halt_cpsch                    <- need to take dqm lock
  kgd2kfd_stop_sched
  amdgpu_amdkfd_stop_sched
  amdgpu_gfx_kfd_sch_ctrl
  amdgpu_gfx_enforce_isolation_ring_begin_use
  amdgpu_ring_alloc
  amdgpu_ib_schedule
  amdgpu_job_submit_direct
  gfx_v9_4_2_run_shader
  gfx_v9_fault_cleaner
  kgd_gfx_v9_clean_fault
  clean_process_queues_cpsch     <- already holds dqm lock
  event_interrupt_wq_v9

Drop the KFD dqm lock around hqd_gfx_clean_fault() when enforce isolation
is enabled. The dynamic queues have already been unmapped at that point,
the faulting process' queues are marked evicted/inactive, and
map_queues_cpsch() skips mapping if the scheduler was halted in the
meantime (sched_halt).

Fixes: a6332b847187 ("drm/amdkfd: Fix TCP XNACK scoreboard reset race")

Signed-off-by: Amber Lin <amber.lin@amd.com>
---
 .../drm/amd/amdkfd/kfd_device_queue_manager.c | 21 +++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
index 0c418b4bf28b..b23f00ea4ca9 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
@@ -1645,6 +1645,7 @@ static int clean_process_queues_cpsch(struct device_queue_manager *dqm,
 	struct queue *q;
 	struct kfd_process_device *pdd;
 	int retval = 0;
+	int xcp_id = dqm->dev->node_id;
 
 	dqm_lock(dqm);
 	if (qpd->fault_cleaned)
@@ -1693,8 +1694,24 @@ static int clean_process_queues_cpsch(struct device_queue_manager *dqm,
 			    false);
 
 	if (!retval) {
-		/* Only the XCCs of this node, other partitions have their own DQM */
-		dqm->dev->kfd2kgd->hqd_gfx_clean_fault(dqm->dev->adev, dqm->dev->xcc_mask);
+		if (!dqm->dev->adev->enforce_isolation[xcp_id])
+			/* Only the XCCs of this node, other partitions have their own DQM */
+			dqm->dev->kfd2kgd->hqd_gfx_clean_fault(dqm->dev->adev, dqm->dev->xcc_mask);
+		else {
+			/* When enforce_isolation is enabled, the fault cleaner
+			 * runs a shader through GFX ring where the GFX ring
+			 * ends up calling halt_cpsch(), which also needs to
+			 * take the dqm lock, so we need to unlock here to
+			 * avoid deadlock. enforce_isolation doesn't allow
+			 * concurrent processes running, so it's safe to
+			 * release the lock for hqd_gfx_clean_fault(gfx), and
+			 * take it back to kfd once hqd_gfx_clean_fault finishes.
+			 */
+			dqm_unlock(dqm);
+			dqm->dev->kfd2kgd->hqd_gfx_clean_fault(dqm->dev->adev,
+							       dqm->dev->xcc_mask);
+			dqm_lock(dqm);
+		}
 		retval = map_queues_cpsch(dqm);
 	}
 	up_read(&dqm->dev->adev->reset_domain->sem);
-- 
2.43.0

