Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 631F8606A325
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 13:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EPwAwP+T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED59E112AC4;
	Thu, 10 Dec 2026 13:45:53 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012017.outbound.protection.outlook.com
 [40.107.200.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A47C4112AC4
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 13:45:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LeeqootEIZWkBxjbduVMTaim9Bhj3gv2nIu0ZUbKpjuxTqh7ReuR25lKgPxr612zVxIFBpUd2Sy4y2Ks9tcnZpQ0m/2H95jaxJTlxk58LHlyrXtbG+trrPO300Y7KEdR+PAYAdawrAcKD26Zw7PinMFyq85faw7CWkU5XnvtjkRkUU2vjQLnCNcKneTaNb8IgscbgL3K0cUN9xRKrIuiRHBpNOpfLzjvb3V77jrX/LxBwyQGjy9f+UOzsMCU4+VgRwGPhv8PnrWB9/MRuc+r4id5DuSSrsg/b7/epOxw2V6qaGXtPgY68qikQZUHXFp4pe30To3irYSz2NO/L1pOsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j8BE8VbPPMJZDyfqdCKJRnfFL9bpKCwAnKWwuvx9LmA=;
 b=X8EtFPMV7RnZ1Cjl3y3AkI1T6qNkI1RIPeOWa3IkF0h1P0q1eTHlC4C+stLQubQztKWdby8qQmPUMA7LiqfGbLZBdjN6z78GxOE9eCGzvEAPJgQBrkXG+ezdPsxeD+/3kN7LcMJ0X1/9W6MQoy/b1MnzKmHJFxe2qjnpqF3sVcFqRC6phtbPUJG8rkqVJoQIexzGmF/bnz1eqmBDNMsOm8ARnFLRINzDuVxDTd6SPjUkuTZ6FO7//xfjjlU0CXG9Xs6xVe+IsGz4aMmL09qzqWDuzyXmmirVvBOeCxB9FGtZWvT+CG8WGmhnGck6xlBN3T+WFPFc1WczxInm0kSh/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j8BE8VbPPMJZDyfqdCKJRnfFL9bpKCwAnKWwuvx9LmA=;
 b=EPwAwP+T+8SdQ3/QuZhPS6R6C6TTRcZIh6GFtxSIEvFN2cVE6Z4qEft3nWVUFFNyeMctpMUZmzI5o/yaCKQvILm+J78SJCWVfuX6U2avkTd7q3wJk+PEYZIN9ZevSEKlP2ALoSYp4mua6SpCFFC3N25CNyMvD4AJrdIDPqrkBpU=
Received: from CY8PR11CA0044.namprd11.prod.outlook.com (2603:10b6:930:4a::9)
 by CH1PPFB21296325.namprd12.prod.outlook.com (2603:10b6:61f:fc00::620) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 13:45:40 +0000
Received: from CY5PEPF00000E88.namprd05.prod.outlook.com
 (2603:10b6:930:4a:cafe::46) by CY8PR11CA0044.outlook.office365.com
 (2603:10b6:930:4a::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 13:45:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY5PEPF00000E88.mail.protection.outlook.com (10.167.247.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 13:45:39 +0000
Received: from amberlin-dev.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 07:45:38 -0600
From: Amber Lin <amber.lin@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Amber Lin <amber.lin@amd.com>
Subject: [PATCH] drm/amdkfd: Fix DQM lock self-deadlock in
 clean_process_queues_cpsch
Date: Thu, 10 Dec 2026 08:45:20 -0500
Message-ID: <20261210134520.2459421-1-amber.lin@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E88:EE_|CH1PPFB21296325:EE_
X-MS-Office365-Filtering-Correlation-Id: 36db7a83-cbd3-4eb4-1245-08df56c3e08f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|376014|82310400026|1800799024|261026121527099003|261021121427099003|56012099006|261102123227099003|10067099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|261028144727099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: 2p1hnMORmI3J+lL5gwIMgzpuxd38fzoUdyUfLHrUxN3i6TkQTUJlfzB+IBVBkHoQDhPP5bYxywjTuutnKGoNFDrR/NKGLGl2B5YmBjJHhekMn2to1oUY+aA2kwmdcXY/0A0NN18QoXoOKuyEGBehef1Sz8PihnK0ymxjdEWD/CwPJqMF8/9y9hRFJToISnfjKDnRUrO3RY9b2dINjcet4aR3L/+/ISTbWu3dMu6Dl5ZdsjyperRUwtalV55FbrG2kat4bAj/EKLhcAiWw54SKSbgFEJjFcq0X0V11JQ/0KWCcCJEsdn75VEzeiVJFOB6lCQwULuT4MdRAmuUVpSzQ+A3M9BRyPKwpHGSp+69bmvq/lQ8/VHJCGfswbBQzCO8hyj+kfWtZrnLJhi336LWTwQMPc4M53bqH7iO71wZekCzZlvtDN3nSsvgVFH89KmH0ovUubcKKC6vjhhLsPOHo2yw3zKtLZzI47PEjMFOPEX+AC93OgqDpHDbG+Q4QD6CwNBNhjMSUqmoCKONkpa0y63z2122G2KL/fl8g0qQ6pEh5uQDxKshsGXvjmd3AZRX0bSCbgwO0cIG8USKllGoCJY0LjsPAvtaTchYdnmKIgqelP2fgmkFfEtNxHsHMKMdf+Ioyb+u6hPrQrUeZ6lt4ME64lCOpUILKKjGFY1bmUinkjXtesfiVU6dnoNBNBA3zW2bko7DTUucgZ8LEt24zg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(376014)(82310400026)(1800799024)(261026121527099003)(261021121427099003)(56012099006)(261102123227099003)(10067099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: shnE3a9dWOiF/jF2uNOQLRjz0itA7+cnFK4yPPtfsfcvEMBgWxq/f7gZZLsUWFqs8ruQdTva8d9V+THfo2UN/muZKACF/XNfhU4RMbosnhhlMMMr30pIjN4ghc5FhGJZfsEnEiHIvEYEYl0NDZ2K8jel0mL4d8/qjvcQfhp+j4I7R682Tqr6h0f29hY7KUK1i7fC7LyQtkJtg5zy6MFfYRdgJqc9MeR4VmzS/BBv2OoelPcyFZ5leA3GGBS+yO2OhmxdXecECkKAVygk/VBWHQiIjVIev8qdd597Km7Ja8S9bpK2JHK9Z+Lp0+rgR2Nfpc/6dwaVM6BAKjMU3LkcnUUsN4sU5tGR0RXzVQCjT3BzGrpG/kfSBmEkX6VBppO++pstvp2cxCXsB/EBANHTiB14Ti3OisgIlVv2DwRAI6IFfHD8agEiWb2WkFqEd90R
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 13:45:39.5105 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 36db7a83-cbd3-4eb4-1245-08df56c3e08f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E88.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPFB21296325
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

clean_process_queues_cpsch() holds the DQM lock while calling
hqd_gfx_clean_fault(). On GFX9 this runs the cleaner shader through
amdgpu_job_submit_direct() on the GFX ring. With enforce isolation
enabled, amdgpu_ring_alloc() -> amdgpu_gfx_enforce_isolation_ring_begin_use()
-> amdgpu_gfx_kfd_sch_ctrl() stops the KFD scheduler via
kgd2kfd_stop_sched() -> halt_cpsch(), which takes the same non-recursive
DQM lock. The KFD IH interrupt_wq worker then blocks forever on its own
lock:

  mutex_lock
  halt_cpsch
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
  clean_process_queues_cpsch      <- already holds dqm lock
  event_interrupt_wq_v9

Drop the DQM lock around hqd_gfx_clean_fault(). The dynamic queues have
already been unmapped at that point, the faulting process' queues are
marked evicted/inactive, and map_queues_cpsch() skips mapping if the
scheduler was halted in the meantime (sched_halt).

Signed-off-by: Amber Lin <amber.lin@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
index f79d678760af..91d5e6ca71be 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
@@ -1681,7 +1681,18 @@ static int clean_process_queues_cpsch(struct device_queue_manager *dqm,
 			    false);
 
 	if (!retval) {
+		/* The fault cleaner runs a shader through a direct IB submission
+		 * on the GFX ring. With enforce isolation enabled, the ring's
+		 * begin_use handler stops the KFD scheduler, which ends up in
+		 * halt_cpsch() and takes the (non-recursive) DQM lock. Holding
+		 * the lock here would deadlock against ourselves, so drop it
+		 * while the shader runs. All dynamic queues are already
+		 * unmapped at this point. If the scheduler gets halted in the
+		 * meantime, map_queues_cpsch() will skip mapping.
+		 */
+		dqm_unlock(dqm);
 		dqm->dev->kfd2kgd->hqd_gfx_clean_fault(dqm->dev->adev);
+		dqm_lock(dqm);
 		retval = map_queues_cpsch(dqm);
 	}
 	up_read(&dqm->dev->adev->reset_domain->sem);
-- 
2.43.0

