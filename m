Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB54F606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QFbeN2o/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 66FE910F14A;
	Mon,  7 Dec 2026 10:18:29 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010007.outbound.protection.outlook.com
 [40.93.198.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF20A10F14A
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:18:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h/DXpxpSk0A1EDLsoJ9i5x1yAL7Tydbv5R7ikHuaIk7akdcJNXCWUSfILy4hxEsoS2B8Bao03gp+zXPUe0a0rhFBoDsnnOHWPqLpqQKwer8D7AIbZOVcZ286ZXWD1f++wYMTXnZiJxWKmaomT+vZE4e0JYFoHvnDr+inyODgc+RXGKi5hFH0kX2VrVCGRGlnvGhwNigfsVBlZEEwVl4oucAuB/C46oYXlTqa87EOoCj5Jngdx+STUumkCmoDafh0N4x9XS7T8bWERh+2Vydr+Zkj4Lu2893BwxxQuDRPJXvlv5wakcp/Kz1xTYH2uoWG1VoBJwlyPlMfxDY2bRmRpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Oi0ZD3I6cQC8xU+GMTkp0pydm2rABYUr6b3B295UK2w=;
 b=RdAqmyw9IKSB25GxrC7EWLGtEfZl2tEg4ZuP472Yyz1MVvJk3/FoWpjm+/UT+wLmYe2NqHEmLUvTXyeinlwiNoNSGCPRAd2JTufgp0vEBHdq5Nbgfi48GDBi6L7OVbRr0QP27ZknUTlPlc/wYXwkCxcvcD4LvHdd83+Lm5ewlTGTW9jsJ17YD9roU7UiRwEiWPj3jsGyRdABVFPgVWndd2Ql7h+Tj6SrxOpLxdpE7H5O2imeEVVaLohmWkurhHNiVeGycm+2b3IoUobXwYH/XRLSdGvjkl3HTTKaHqx3qV7QO1F7AwusIHpSHzW5sfFesZi9UoxRkVL96R1UClR+Ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Oi0ZD3I6cQC8xU+GMTkp0pydm2rABYUr6b3B295UK2w=;
 b=QFbeN2o/1Dfw+SqZW3wHvaNY2fbacTWYeYXSDieJYAQNDUdpfNIjUnYwN+lvhpTj0m7MRt9cw7uxv+3XKvqinJSyZaY8vKaaQCgSftjeqD8Gi2snU3S6hLzoNyHqFpzembPuGCPDCN7zAu8TjCe6NjgCIusbD4PMhKya/ZT11ww=
Received: from PH7P220CA0044.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:32b::22)
 by SJ0PR12MB6735.namprd12.prod.outlook.com (2603:10b6:a03:479::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:18:19 +0000
Received: from PH5PEPF00000031.namprd04.prod.outlook.com
 (2603:10b6:510:32b:cafe::65) by PH7P220CA0044.outlook.office365.com
 (2603:10b6:510:32b::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:18:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 PH5PEPF00000031.mail.protection.outlook.com (10.167.243.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:18:19 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:18:18 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:18:17 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 14/69] drm/amd/sriov: document scheduler
 workqueues
Date: Mon, 7 Dec 2026 18:18:11 +0800
Message-ID: <c5942535fed2207ea2b9bd4f7e558dfa6932ccb0.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF00000031:EE_|SJ0PR12MB6735:EE_
X-MS-Office365-Filtering-Correlation-Id: 47448fd4-acf2-4ac1-385c-08df544b6a6a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|18002099003|22082099003|10067099003|56012099006|261022075727099003|261022105027099003|261022113327099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261102130727099003|261102123227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: uftduxx1I1GZ/scig+CvME3Ym+XRbbB+e0gveaUWsw3OdjvUFHuFQP/+DqfvDsp78HR2K+7CSembu6m1maDVgZhJEimYCbf6ewebwzVX1kXfDsYXmFcoUl2LRN2elomUVDQypdAYT4FY9D2lo886KWOBiAZ936KifYpuyvRp0+mjJ7wrn0ozc2tGVjsefv2ZJ4NATmE0mllR/jUNVIn5x0TpL9ToIYGgA2ke9BtXATZ/tL3DDgW0xK/wtDaumD8mN1pRlDkFO/VC5jP1K/ms2IZI0eLnfzFSPCU2Mlls+e7FABEelltJEwvMzxCHFOkCgNsUOkTwmc80im2asd3IWqdTrpgZrUTGTDaLdI4tMJgzPVJe7Nktn8IhdASCKIWaUQyA/pa3u2x8U9XaWBCKsCfp8iBHPiaxJJGxqJRdmNFI7jEbQBjNAiYz1Mj9TaqFVyksgYzxZ/HGxs0TQfuEzcARPkPwSBU45XbsNkvv8yQGI8ZKIij252fVpkQOHjDrwWX6+Gq1L7PTXuEGJZdcRNawZONaUoYHjDwnqzp67P1LawFAHau8p9mkzpdfJJ3khh7CQL+ISH05/6HvUMTOeW2UzOdkrMZnyUywNAKcDXHzlu0AuxArj2NWmQgLk0nLRfQmOEfFl06+D8yyvzl78h0ykgGq1r0Z/NFkZDw7a3XMHi4Nf+oidIrsEEz77MWFWgVXvXXgxDA486Hs8txXlQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261022113327099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102130727099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: FfotrP953H2ge+uVL6DTMuNz876GacTLljY9ojsrTbzX5HlYERKQDgo6G7SK6aJNJZMb3kRbAd9qVVaJz1qMMPWSWi2Jg2vSIl52hSaCuoFwsd/V0OIOuTqh/UwxV5RblXJCxzjb2ot6oVamNsF/L0bDY9sgsXsxnTKcuDQSZc1omAssnSrAjb3YXeKFlhV1X6qPaxVdhmP7IbGVeUrH3q8bek4ylYWZ/QLD2SuYXUoKyNewP/hk30bZAXt8K3w/IXpvmHX7quxV5iSfWJXWDdoSM2TaeROR8EL2J/uJakn/YRrihxG2Ku2NkBGiclslOUDpk5COstue2gAvVT5BR7i29AAVLtaGYac26HxWXoZUL057iyZsrtm6AmniTuZxdyVkhkOt3AtVlZDDPFyEPViIonGHs7wh03W+uvi1cz+yh3vk4MC6PwIQBAyyAumD
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:18:19.3327 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 47448fd4-acf2-4ac1-385c-08df544b6a6a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH5PEPF00000031.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6735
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

The event worker, the full-access timeout, and each manual world switch
use their own ordered workqueue. Record those names.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 Documentation/gpu/amdgpu/sriov-scheduler.rst | 26 ++++++++++++--------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/Documentation/gpu/amdgpu/sriov-scheduler.rst b/Documentation/gpu/amdgpu/sriov-scheduler.rst
index e1deb7597ffb..1400d0ad6528 100644
--- a/Documentation/gpu/amdgpu/sriov-scheduler.rst
+++ b/Documentation/gpu/amdgpu/sriov-scheduler.rst
@@ -45,13 +45,16 @@ At a high level, a lifecycle request flows through four layers:
    ``REQ_GPU_INIT``). The PF mailbox service decodes the message and calls
    into the scheduler to queue a matching software event.
 2. Event queue — new events append to an incoming ``event_queue`` (depth limited
-   to 256). The worker drains that queue through
-   ``sriov_sched_event_dispatch.c``: each event id maps to a handler in
+   to 256). The ordered ``sriov_sched_event`` workqueue drains that queue
+   through ``sriov_sched_event_dispatch.c``: each event id maps to a handler in
    ``sriov_sched_event_handlers.c`` and one of six fixed priority bands
    (``event_list[0..5]``; lower index drains first). Lifecycle release ids
    (``REL_*``) sit in a higher-priority band than request ids (``REQ_*``), so
-   release still runs before request when both are pending. One worker handles
+   release still runs before request when both are pending. That worker handles
    one event at a time so conflicting VF operations never run in parallel.
+   Full-access timeout runs on a separate ``sriov_sched_timeout`` workqueue.
+   Manual world-switch timers do not share either queue; each ``ws[]`` object
+   has its own ``sriov_wsN`` workqueue.
 3. Full-access window — request events (``REQ_*``) open a full-access period
    for one VF: ``sriov_sched_stop()`` pauses world switch on that VF's
    ``ws_mask``, the PF opens VFMGR ALL access, enters RLC safe mode, runs the
@@ -96,7 +99,7 @@ and how a VF operation reaches hardware.
                                 v
     +-------------------------------------------------------------+
     | sriov_sched.c + sriov_sched_event*.c                         |
-    |   event_queue / worker, full-access, dispatch + handlers     |
+    |   event_queue, sriov_sched_event workqueue, full-access      |
     +---------------------------+---------------------------------+
                                 |
               full-access         |         time-sliced (NFA)
@@ -109,7 +112,7 @@ and how a VF operation reaches hardware.
                                 |
                                 v
     +-------------------------------------------------------------+
-    | sriov_sched_ws_manual.c — delayed_work, round-robin          |
+    | sriov_sched_ws_manual.c — per-ws workqueue, round-robin      |
     +---------------------------+---------------------------------+
                                 |
                                 v
@@ -157,7 +160,7 @@ Each logical world switch is ``struct sriov_sched_ws`` in
 
 switch_running / active_vfs / allowed_vf_assignment
     Whether manual rotation is armed and which VFs participate on this
-    ``sched_block`` (``delayed_work`` timer).
+    ``sched_block`` (``delayed_work`` on that ws workqueue).
 
 curr_idx_vf / curr_vf_state
     Coarse ws-level GPUIOV state for the VF currently loaded.
@@ -199,7 +202,8 @@ sriov_sched_switch.c
     ``ws_load``, context helpers exported to handlers.
 
 sriov_sched_ws_manual.c
-    Manual (timer) world-switch policy.
+    Manual (timer) world-switch policy. Each ``ws[]`` object owns an ordered
+    workqueue so a timer step does not run on the event worker.
 
 sriov_hwsm.c / sriov_hwsm.h
     Per-``hw_sched_id`` manual GPUIOV command FSM (``sriov_goto_state_manual``).
@@ -241,9 +245,11 @@ Initialization
 ``sriov_sched_event_queue_init()`` prepares empty lists and
 ``timeout_work`` during scheduler **software** init
 (``sriov_sched_sw_init()``). In the same ``sw_init`` path,
-``sriov_sched_event_queue_process_init()`` allocates the ordered workqueue
-and clears queue statistics. Scheduler **hardware** init builds spatial
-partitions and ``ws[]`` objects; it does not start the event worker.
+``sriov_sched_event_queue_process_init()`` allocates two ordered workqueues,
+``sriov_sched_event`` and ``sriov_sched_timeout``, and clears queue
+statistics. Scheduler **hardware** init builds spatial partitions and
+``ws[]`` objects and the per-``ws`` manual workqueues; it does not start
+the event worker.
 
 After scheduler **late** init, ``sriov_sched_event_queue_process_start()``
 sets ``event_enabled`` and schedules the worker if events are already
-- 
2.34.1

