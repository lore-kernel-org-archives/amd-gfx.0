Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE2F6606A683
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 06:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TsjIvCQA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6952D10E688;
	Mon, 28 Dec 2026 06:46:52 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011044.outbound.protection.outlook.com [52.101.52.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A50710EA6F
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 06:46:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QYwxc2+mcEpwplv8kTdplsZOQ1M9jfy5tGbXIV+epp4393RD47IuY74OSvCbE0IlkZB+NfFqNGVxa1NYNpT0iH681ZiknFkgmlE2CO6DDzaw+KP+UVsZzHeQPpg83nO549Rmjlfg3/620/7ThqlcwPQuIBXQWk9UtQ4OWBqbOH29qogqQ2c8x5GkN3U3lDlzCkZLTkXgHpms/mez7CMj6p7I+uQTWb6hsxNN38lGQ3mXfT7xvocTVhO02+lB+YvGnI9nr397p9/4+vqsIcqk8+Fltn8FM0r0xnObxaoq2gzoD079Tu7soH/uRw/ShfXOZ+Slzdj+WsPrALYLjPsqwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y4KUCPEJ4a5nHwQTN+uhKHFXIOpRYKKE8+Ab8f52UZU=;
 b=eheuSs3NQz4jUPZAFQpxR0lNbuH6n8USbHjOvrXukrjq0lr7FSiq0zj+wfGlupQBF4j1D0hMR3MECZqdahAxQXKcQK9i7GWUxy+W9HFZQBy/3ymfC6Jw9ftv/XMeYyJPqJN/YTlsphfdlg+WyG8kMdhFpbQzcLO45EFhg0fb5iNaxPUdLgEa98+OOwsK1ypePuBjg+3rkSuCuz+Vng4Eaa+xCwjqs8qYI83VMieUCYjM1MJod2JnvMTM2SJEuGN6ie243P1Nk5eivuj8ra2fwqgypJTsxKc2UkUh7OwK0r9Ey21WmcnJQLu//KpI7VjqYEKeu/L2ovlfOMLyApjIbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y4KUCPEJ4a5nHwQTN+uhKHFXIOpRYKKE8+Ab8f52UZU=;
 b=TsjIvCQAHWkO79cKBC7jGITWzafdr5Sv03IHVMRkggABZHCdYI1TYw2Gbr9264TB83MZxlsBgZy7BeynyZwyU6hOHNdVnSAT0o7lT/ITwfFL6QvH0xkdHwSP2kJlhFBDW66gG32jZSj3bzwVWL7D1ZFXyzjykugFJI4LsHL1ko4=
Received: from IA4P221CA0004.NAMP221.PROD.OUTLOOK.COM (2603:10b6:208:559::12)
 by DS0PR12MB9323.namprd12.prod.outlook.com (2603:10b6:8:1b3::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 06:46:42 +0000
Received: from BN2PEPF0000A990.namprd04.prod.outlook.com
 (2603:10b6:208:559:cafe::a9) by IA4P221CA0004.outlook.office365.com
 (2603:10b6:208:559::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 06:46:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN2PEPF0000A990.mail.protection.outlook.com (10.167.248.137) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 06:46:41 +0000
Received: from amberlin-dev.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 00:46:41 -0600
From: Amber Lin <amber.lin@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Gang.Ba@amd.com>, <jay.cornwall@amd.com>, Amber Lin <amber.lin@amd.com>
Subject: [PATCH] drm/amdkfd: Fix dqm deadlock in clean_process_queues_cpsch
Date: Mon, 28 Dec 2026 01:45:50 -0500
Message-ID: <20261228064550.3078996-1-amber.lin@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A990:EE_|DS0PR12MB9323:EE_
X-MS-Office365-Filtering-Correlation-Id: b0a19bdb-5fbd-4e63-9f9a-08df64ae54c0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|261223233116899003|376014|23010399003|1800799024|36860700016|11063799006|56012099006|6133799003|18002099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261009223027099003|261022105027099003|261022075727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: Znb/YY8Z0AMBbkJF8/bYzmCVSdf9ZxVEbvs+CHRbBJedkk78zTP/Aiy/W4i6Lm5L0Lezsd4L8K0PQ+SwNqtwrW2Mc3jfL8BKOFAmgNZUPMCKbhFjdhVkpOSEQZRl6jQov3cY8sGC+yru8+A4EsBnldE/Uq7yHJzJYrzgHGMdqNx4vGKfB08xS139MOYfgzKKxALoT1ZHJRmCmkOqP5ImSynnRc+vMEVlmlVKv0UoBEhfVzQkLMCC1Jy/TZUxBniYpcl4TPDlXncQZ1RbhMQ5U488paI12qR1AF39WiUGJGw42OtwaLR3RWXiDRZgLv6X/tpKIlOZvBrwJlySv4BxTBm0l7fvC7H33RM4DP1TlN9uRnOoITQBitHa2oaIoyaWB3Txa/3vbV2IfiI5FZrRZzLTIU2gxlsoX/5URHuj6wKQ9yOD7MjewnuElqMPToaK4vOK7mLl6btnQb8ZS3Ga1ctTt5BimneAn20YdrZzhLjVCWW58q6V08DbEDLKCBW9/OwtAcQUdbUW3iyrkEHRuZarPxikDCjIyD59A/Y2u8yMDWAnVpCLt0sT0bSY1mUpgVY/O8B7okyEdY/MEpvt5IbYodIHPBVz3zw7ZjlDwaaeuTVPhuRJmbLBTajiHAiTL9bE4blRPLYaDlj0NVyC7FUXFHaZ3CHr4RovF1HY4gRzNoNQbKglL0H9n0X2rqJLJOWzTdBLhjg+xpEAJUvWeg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(261223233116899003)(376014)(23010399003)(1800799024)(36860700016)(11063799006)(56012099006)(6133799003)(18002099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(261022075727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ohGI9hxGHoUmZLEPSlX6UBjnW+MvDOFIJaO3zL0dttaflsc1cX+E48wcjjSFe5oxKKZfM5chkT1mlPzOfLy9t8gYiD7EtCN4Fi1QkWHvuwzF7d+s9V78Rr+yqF/ThZ7t7CmfgLVAcehN/7JN2r95WFgtSpxjdbPPuoIoqEIq8nlyGZSWitXdZY+HtIBUZTMtHdApkKC+I03cHs+GI8Jt1RkjUHbuzzcGervHk+MSlIZNfEtzH9/+t6sQ/DppzyCk8HacfqrEY5S37hR7YnTEgNwF12uBgKZtwlS4D4Ldq5v8EcMPE+xmC15gDNV2LqpF7pyIP2H2fZP3e4XVDJ14X0dX+pDrxl0QfpwwPErjec5a0+7anifMh66yruPYDswiEJA0XAxvb4tIdyDVvJg6nayM4DhPafKVBSpxxAG9+MYIGNgChGoge1H5wCCONfh4
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 06:46:41.8455 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b0a19bdb-5fbd-4e63-9f9a-08df64ae54c0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A990.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB9323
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
 .../drm/amd/amdkfd/kfd_device_queue_manager.c   | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
index b1c1a806deac..d01cefc8012e 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
@@ -1693,7 +1693,22 @@ static int clean_process_queues_cpsch(struct device_queue_manager *dqm,
 			    false);
 
 	if (!retval) {
-		dqm->dev->kfd2kgd->hqd_gfx_clean_fault(dqm->dev->adev);
+		/* The fault cleaner runs a shader through a direct IB submission
+		 * on the GFX ring. With enforce isolation enabled (
+		 * adev->gfx.enable_cleaner_shader = true), the ring's begin_use
+		 * handler stops the KFD scheduler, which ends up in halt_cpsch()
+		 * and takes the (non-recursive) DQM lock. Holding the lock here
+		 * would deadlock against ourselves, so drop it while the shader
+		 * runs. Meanwhile, with enforce isolation enabled, only one process
+		 * can run, which is gfx, so it's safe to drop the dqm lock until
+		 * hqd_gfx_clean_fault finishes.
+		 */
+		if (dqm->dev->adev->gfx.enable_cleaner_shader) {
+			dqm_unlock(dqm);
+			dqm->dev->kfd2kgd->hqd_gfx_clean_fault(dqm->dev->adev);
+			dqm_lock(dqm);
+		} else
+			dqm->dev->kfd2kgd->hqd_gfx_clean_fault(dqm->dev->adev);
 		retval = map_queues_cpsch(dqm);
 	}
 	up_read(&dqm->dev->adev->reset_domain->sem);
-- 
2.43.0

