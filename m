Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFF69606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 01:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JFzVQJ7W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6270810F191;
	Fri, 18 Dec 2026 01:22:57 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012030.outbound.protection.outlook.com [52.101.43.30])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BCB7610F191
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 01:22:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fPc1POIh0hwPD2mSI2ZVz154Q9NW/CuBj0GWRxqE3LJkIGOgn+Yarx7PUqDMF4cXdI1S07DTxSJak7q/ZhBdzJpHMfjv3LpxCbIWlSo1DJ07pl4X6R42oOhaqmQZBBiRZ4cQVdVIhH1ZAmc345KzShNyX4NUXAOeiIIdN21TjacFkXQJyAY52sMqlovvvd3M5ahrxOuh0dnwmRP1mBwrPZ502sD4OMezCxET2ByaFhYDmKjZS4Ij1ezjb3on6IVkGXGrPL6jJ5vJhd+58++KRyZ4JPr2wosc9r5nyXdMDhlyr9PEz+AavdZUu8nbqiI3XUoIdtwcsCHkri4jJ7dTeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=71Fss6TkGZnEZWCqKz7gos7DGPspAexbUMAeD5IZPFA=;
 b=xbsDBbQ6G425dmzDjqL1wrhuuzlWa3+VP7nM0R6XUsaKW+O60Z7v7bvKyz4+HifSWr/Yk3Ku9luqyEeSZ0bk+HENOixREKRDe8IWkuZL6C3wlHVU+DT+oiALXTZ0KavsR1L2w6ko4EFAKkh2YmCmDJZyhrda8kEww7NWTJuDIya4sN8N2ptLYwwOOFu4vCqhsmDP6yZSgTnkzhtk3IZWiTH2ltp3GAX+Ptz47qXsO/MJ13Cmn20c6W0bxYOsEhn+YVEN4GUJphJiepnSxFucaMDspXRu+zh1Ezv4eFqxzb1SHKHxjsoWIeGUKRAHBh5gXR4EeWy84i2S+8g1uSR2iQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=71Fss6TkGZnEZWCqKz7gos7DGPspAexbUMAeD5IZPFA=;
 b=JFzVQJ7WDxPkWJBsUyWnG2MusKLnCWvHADI46U6L+LOtpeC78fB/aTaajVndpLCmIBD0yHnQgfXPrRVdrIN8yqhi3Re+GdnDHF0112kQ1NbaUNdNsZ1qQmPr6bmq07YSeWHeUEa+POSqZNHzydx+pA7qZo+Dtu5z4xtdoYZcLDU=
Received: from CH0PR03CA0402.namprd03.prod.outlook.com (2603:10b6:610:11b::23)
 by DM6PR12MB4386.namprd12.prod.outlook.com (2603:10b6:5:28f::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 01:22:43 +0000
Received: from CH01EPF000BE941.namprd02.prod.outlook.com
 (2603:10b6:610:11b:cafe::27) by CH0PR03CA0402.outlook.office365.com
 (2603:10b6:610:11b::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 01:22:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH01EPF000BE941.mail.protection.outlook.com (10.167.244.133) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 01:22:43 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 19:22:40 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <Pratik.Vishwakarma@amd.com>
Subject: [PATCH v14 07/10] drm/amdgpu: add NVE v0.5 IP block
Date: Thu, 17 Dec 2026 20:21:55 -0500
Message-ID: <20261218012158.2695472-8-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261218012158.2695472-1-ruijing.dong@amd.com>
References: <20261218012158.2695472-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE941:EE_|DM6PR12MB4386:EE_
X-MS-Office365-Filtering-Correlation-Id: 07a45b2b-0056-4ae0-0b7e-08df5ca56a7e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|376014|1800799024|23010399003|11063799006|5023799004|56012099006|22082099003|18002099003|6133799003|3023799007|10067099003|261021123027099003|261009221227099003|261021121427099003|261026140227099003|261028144727099003|261009220027099003|261009223027099003|261102123227099003|261009223327099003|261022105027099003|261022115727099003|261026121527099003|261009221727099003|261022075727099003|261022113327099003;
X-Microsoft-Antispam-Message-Info: khkgGBX4rLMmSXtDN4oY9dIzJzgqZDjVp7RlQURUelk/kel/7Ll+hSYWQxf/PfA6aMzidaqNJsLWouQIQmf8p8PjQh0rZJPqYBpodmYZ/33T5nGwL4v3KxiuE8RAgOUfpbpaaZR3SjfaUn0+8MNXaY/P4oziUc+YhXOCEheja1DGIxrXi8flvIP+D9ta2C7uA6hcNl/ntLnqOsOAfNG+kSd3ehE+KBhibw8N9f5lBMRJOjTM+tEJBnbNgOau0O54dv37GFr9RLD50tFFc1k/5mK21jnszuNZFQ7uZNItdDsN+482AyvHbO/hSuw/9ikokbVaSVc04yKw/d5Ls/jt1CJYUwYORLGBFW1NX5bFN8aQ4a5H3WtfYHZHIdq3vj5N7PudlQwxN6trmL2D89W0LKEIJOBjYxxXppPlbnkayrSvmc2YlSvb2q71pJusfmKNeywxvBPJt8vFgo164SmGiMpUvHIQffrtmdGmGkkrqChrtQFmr1j3fVYo7ExghK8/dL+K9NI51ZWFeGaY3gqK9OE0j85Oizo/YKqszh0g/PfYnCFYx0Td5tXnsPqGAeJ6L78vBzGiNX0DK7fsWycgpnY2eA18m5wh14yjXsPnvyx9gAOTvv1SUB8oYMM534L8Mi8Pz7vfKqGn8V0Sg00ZESe4xeWHn4FdqZsskCWM95lj+/eKuLq4jBDb08epj1U6gkMPCokVDJTzsRwb51Dqog==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(376014)(1800799024)(23010399003)(11063799006)(5023799004)(56012099006)(22082099003)(18002099003)(6133799003)(3023799007)(10067099003)(261021123027099003)(261009221227099003)(261021121427099003)(261026140227099003)(261028144727099003)(261009220027099003)(261009223027099003)(261102123227099003)(261009223327099003)(261022105027099003)(261022115727099003)(261026121527099003)(261009221727099003)(261022075727099003)(261022113327099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: sdhUSAYuyLxbQnHbN39ZhRAN4MQ/5yvXG43UZYwFLs4nbB2sAsLMlX+H3GImUVqClNDT7T1tThQtkk1jGe7WxeWEbH2m8sNnWA4esMOgX/x0KwWUO83g2+dgYd31rWTyDGVLgVyHIuhaYozgk2k4pbjyBQcPQWnf3/r+79xD1Kx250H12Kon6+ygWmd0QAei87RKFw++mo1Zuxf8D09/hnOZG6V1xEA/+S89qdI8m0BOb9EZ2quV+JkVM0Rc94MqXS1aX5IDRNygZVIWIAATyIsbTo7N6NzqLtc4wc6+xDjrAkZHPPvAdDyJCmpYLz3Ht4bkf0JQA0124XRdsgvB9kmjJs+2ow1ayeh9BSAIsDAvEjtvL2Bvn7xFmnq9pMTjhkTg4a8CkzD302UUUaV+r6REMakyahWOhC8gT07EgnXyV4G+7GlMhMvTw6hJxQ9C
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 01:22:43.5299 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 07a45b2b-0056-4ae0-0b7e-08df5ca56a7e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE941.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4386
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the NVE v0.5 IP-version code: power-on/off and reset sequencing,
ring buffer setup and the per-engine ring functions, the firmware
queue helpers, and the decode/encode/JPEG/VPP IB tests, which use
their own kernel job ID.

Register the NVE IP block type and the NVE interrupt client id.

Signed-off-by: Yinjie Yao <yinjie.yao@amd.com>
Signed-off-by: Benjamin Cheng <benjamin.cheng@amd.com>
Signed-off-by: David (Ming Qiang) Wu <David.Wu3@amd.com>
Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
---
v14:
- a queue add or reset drops the commands left in its ring, and they
  can hold VM flushes: the VMIDs that the queue flushed since it was
  last idle are flushed again on their next use
v13:
- early_init: NVE is not supported on an SR-IOV VF yet, so it is
  disabled there; the check can be removed when VF support is added
- a wake from the clock-gated state adds only the requested queues,
  also after a failed reset, and turns all slices off when the start
  fails
v12:
- __le32/__le64 for the structs and the fence shared with the
  firmware
- use SOC_v2_1_IH_CLIENTID_NVE; soc15_ih_clientid.h does not change
- set up a ring context when its queue is added, not at cold init,
  so the add of one queue does not clear a peer ring; fail the
  unsignaled fences of the cleared ring with -ECANCELED
- stop: no register access and no commands with the base slice off;
  stop_all returns the clock-on error
- all-ones register reads return -ENODEV, and the start and the stop
  send no more commands after -ENODEV, as after -ETIMEDOUT
- hw_fini: clear sched.ready under reset_mutex and flush the run-job
  work of each ring
- resume: clear sched.ready of all rings when the cold init fails
- instance reset: force-complete the old fences before begin_use can
  take its fast path; queue reset: mark the queue down before the
  engine reset
v11:
- init pg.lock in sw_init, and destroy it on the sw_init error path
  and in sw_fini, as the other locks
- clock-only ungate: start the requested queues that are not up,
  also when NVE is already ungated
- DSS IB test: build the DESTROY message and its job before CREATE,
  so no allocation can fail after CREATE
v10:
- full gate: mark NVE gated under doorbell_lock before the power-off,
  as the instance reset does
- full gate: turn the slices off also when the queues are already
  down, so suspend and hw_fini retry a failed idle power-off
- hw_init and resume: take reset_mutex around the start and the cold
  init; nve_v0_5_start() and nve_v0_5_cold_init() assert it
- start: return the error of the SSS logging wait
v8:
- command header: drop the field masks and their defines (Ben)
- nve_submit_cmd() returns void; the command timeout message moves
  into nve_wait_cmd_completion() (Ben)
- nve_v0_5_start_subsystem() sets the failure string of a queue add
  (Ben)
- IB limit: no change; patch 8 already makes amdgpu_ring_max_ibs()
  return 1 for the NVE rings (Ben)
- move the firmware interface definitions to nve_v0_5_fw_if.h, which
  only nve_v0_5.c includes; nve_v0_5.h declares the IP blocks (Ben,
  on patch 7)
- early_fini: cancel the idle work synchronously, as VCN and JPEG do
v7:
- ring the doorbell under a mutex: the register access can sleep on
  an SR-IOV VF
- start: stop at the first sub-system that fails, and at a command
  timeout
- stop: no log disable for a sub-system whose slices are off
- doorbell: check the power state under doorbell_lock; the instance
  reset marks NVE gated under that lock before the power-off, so a late
  direct IB does not ring the doorbell
v6:
- drop the HDP invalidate and its barrier before the fence and rptr
  reads; the invalidate does nothing on the parts with NVE. The HDP
  flush after the CPU writes stays
v5:
- suspend: keep sched.ready, as VCN and JPEG do, so HW_IP_INFO still
  reports the rings; hw_fini and a failed resume clear it
- hw_init: drop the scheduler stop after a failed start; the jobs fail
  through sched.ready instead
- encode and VPP IB tests: cpu_to_le32() for the IB words
- DSS and encode IB tests: no extra page for the context buffers
v4:
- resume: clear the slice mask on a non-S0ix resume; the SMU resets its
  slice state then
- flush HDP after CPU writes to the context BO and before the command
  queue, log and doorbell writes; invalidate HDP before reading the
  fence and rptr; READ_ONCE()/WRITE_ONCE() for the ring context rptr/wptr
- reset: do not stop rings while holding reset_mutex
- sw_init: undo the setup on failure; early_fini releases the firmware
  when sw_init did not run
- hw_fini: clear sched.ready of the NVE rings
- MMIO waits: fail on an all-ones read
v2:
- disable NVE without PSP firmware loading
- check the firmware doorbell offset
- no CONFIG_DEBUG_FS: build cleanly, do not enable FW logging
- DSS IB test: free the session buffer with the fence on timeout
- boot wait: fail on a fatal error or an all-ones SYS_STATUS1
- suspend: continue when stop fails; tear down power gating last
- reset, hw_init: release ordering for ->gated; skip rings that failed
  the boot IB test
- cold init: take the fwlog lock
- IB tests: own kernel job ID
- kernel-doc fixes; drop the duplicate sub-system name helper

 drivers/gpu/drm/amd/amdgpu/Makefile         |    4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c  |    2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c      |    6 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c      |    1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.h     |    1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_nve.h     |    1 +
 drivers/gpu/drm/amd/amdgpu/nve_v0_5.c       | 2156 +++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/nve_v0_5.h       |   31 +
 drivers/gpu/drm/amd/amdgpu/nve_v0_5_fw_if.h |  219 ++
 drivers/gpu/drm/amd/include/amd_shared.h    |    2 +
 10 files changed, 2421 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/drm/amd/amdgpu/nve_v0_5.c
 create mode 100644 drivers/gpu/drm/amd/amdgpu/nve_v0_5.h
 create mode 100644 drivers/gpu/drm/amd/amdgpu/nve_v0_5_fw_if.h

diff --git a/drivers/gpu/drm/amd/amdgpu/Makefile b/drivers/gpu/drm/amd/amdgpu/Makefile
index cd191342098d..75d2fe3ecf98 100644
--- a/drivers/gpu/drm/amd/amdgpu/Makefile
+++ b/drivers/gpu/drm/amd/amdgpu/Makefile
@@ -300,7 +300,9 @@ amdgpu-y += amdgpu_userq.o
 amdgpu-y += amdgpu_ualink.o ualink_v1_0.o
 
 # add NVE block
-amdgpu-y += amdgpu_nve.o
+amdgpu-y += \
+	amdgpu_nve.o \
+	nve_v0_5.o
 
 ifneq ($(CONFIG_HSA_AMD),)
 AMDKFD_PATH := ../amdkfd
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 557292ea265f..ab743ce04344 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -2697,6 +2697,7 @@ int amdgpu_device_set_cg_state(struct amdgpu_device *adev,
 		    adev->ip_blocks[i].version->type != AMD_IP_BLOCK_TYPE_VCE &&
 		    adev->ip_blocks[i].version->type != AMD_IP_BLOCK_TYPE_VCN &&
 		    adev->ip_blocks[i].version->type != AMD_IP_BLOCK_TYPE_JPEG &&
+		    adev->ip_blocks[i].version->type != AMD_IP_BLOCK_TYPE_NVE &&
 		    adev->ip_blocks[i].version->funcs->set_clockgating_state) {
 			/* enable clockgating to save power */
 			r = adev->ip_blocks[i].version->funcs->set_clockgating_state(&adev->ip_blocks[i],
@@ -2738,6 +2739,7 @@ int amdgpu_device_set_pg_state(struct amdgpu_device *adev,
 		    adev->ip_blocks[i].version->type != AMD_IP_BLOCK_TYPE_VCE &&
 		    adev->ip_blocks[i].version->type != AMD_IP_BLOCK_TYPE_VCN &&
 		    adev->ip_blocks[i].version->type != AMD_IP_BLOCK_TYPE_JPEG &&
+		    adev->ip_blocks[i].version->type != AMD_IP_BLOCK_TYPE_NVE &&
 		    adev->ip_blocks[i].version->funcs->set_powergating_state) {
 			/* enable powergating to save power */
 			r = adev->ip_blocks[i].version->funcs->set_powergating_state(&adev->ip_blocks[i],
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c
index 5df89cbe7e21..381ddff0e442 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c
@@ -469,7 +469,11 @@ int amdgpu_ib_ring_tests(struct amdgpu_device *adev)
 			ring->funcs->type == AMDGPU_RING_TYPE_UVD_ENC ||
 			ring->funcs->type == AMDGPU_RING_TYPE_VCN_DEC ||
 			ring->funcs->type == AMDGPU_RING_TYPE_VCN_ENC ||
-			ring->funcs->type == AMDGPU_RING_TYPE_VCN_JPEG)
+			ring->funcs->type == AMDGPU_RING_TYPE_VCN_JPEG ||
+			ring->funcs->type == AMDGPU_RING_TYPE_NVE_DEC ||
+			ring->funcs->type == AMDGPU_RING_TYPE_NVE_JPEG ||
+			ring->funcs->type == AMDGPU_RING_TYPE_NVE_ENC ||
+			ring->funcs->type == AMDGPU_RING_TYPE_NVE_VPP)
 			tmo = tmo_mm;
 		else
 			tmo = tmo_gfx;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c
index 734f2a0bc79a..342a7fe6fe9d 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c
@@ -154,6 +154,7 @@ static const char *const ip_block_names[] = {
 	[AMD_IP_BLOCK_TYPE_VPE] = "vpe",
 	[AMD_IP_BLOCK_TYPE_UMSCH_MM] = "umsch_mm",
 	[AMD_IP_BLOCK_TYPE_ISP] = "isp",
+	[AMD_IP_BLOCK_TYPE_NVE] = "nve",
 	[AMD_IP_BLOCK_TYPE_RAS] = "ras",
 	[AMD_IP_BLOCK_TYPE_UALINK] = "ualink",
 };
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h
index 18e788f0e790..9670d451197e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h
@@ -63,6 +63,7 @@ enum amdgpu_ib_pool_type;
 #define AMDGPU_KERNEL_JOB_ID_SDMA_RING_TEST         (18446744073709551600ULL)
 #define AMDGPU_KERNEL_JOB_ID_VPE_RING_TEST          (18446744073709551599ULL)
 #define AMDGPU_KERNEL_JOB_ID_RUN_SHADER             (18446744073709551598ULL)
+#define AMDGPU_KERNEL_JOB_ID_NVE_RING_TEST          (18446744073709551597ULL)
 
 struct amdgpu_job {
 	struct drm_sched_job    base;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.h
index 5aff403e7769..bbb03807d916 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.h
@@ -267,6 +267,7 @@ struct amdgpu_nve_inst {
 	struct amdgpu_nve_cmd_ring		cmd_ring_ctrl;
 
 	uint64_t				rb_frame_start_wptr[NVE_QUEUE_TYPE__MAX];
+	unsigned long				vm_flush_vmids[NVE_QUEUE_TYPE__MAX];
 	struct amdgpu_nve_fw_log_ctl		fw_log;
 	struct amdgpu_nve_fwlog_file		fwlog_file[NVE_SUB_SYSTEM__MAX];
 
diff --git a/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c b/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c
new file mode 100644
index 000000000000..92689c825c2a
--- /dev/null
+++ b/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c
@@ -0,0 +1,2156 @@
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ * All Rights Reserved.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+
+#include <linux/firmware.h>
+#include "amdgpu.h"
+#include "amdgpu_nve.h"
+#include "amdgpu_pm.h"
+#include "amdgpu_cs.h"
+#include "vid.h"
+#include "soc15.h"
+#include "drm/amdgpu_drm.h"
+
+#include "soc15_common.h"
+#include "nve/nve_0_5_0_offset.h"
+#include "nve/nve_0_5_0_sh_mask.h"
+#include "nve_v0_5.h"
+#include "nve_v0_5_fw_if.h"
+#include "ivsrcid/nve/irqsrcs_nve_0_5.h"
+
+#include <drm/drm_drv.h>
+
+#define mmUVD_GPCOM_VCPU_CMD			0x3BC3
+#define mmUVD_GPCOM_VCPU_DATA0			0x3BC4
+#define mmUVD_GPCOM_VCPU_DATA1			0x3BC5
+#define mmUVD_ENGINE_CTRL			0x3BC6
+
+/* CMD field is bit 1+; callers shift by 1. */
+#define NVE_IB_MSG_BUFFER			0x00000000
+#define NVE_IB_SESSION_CONTEXT_BUFFER		0x0000000A
+
+/* Decode IB test. */
+#define NVE_MSG_CREATE				0x00000000
+#define NVE_MSG_DESTROY				0x00000002
+#define NVE_DSS_MSG_BYTES			4320
+
+#define NVE_CODEC_H264				0x00000000
+#define NVE_CODEC_MJPEG				0x00000008
+
+/* Encode IB test. */
+#define NVE_ENC_IB_PARAM__SESSION_PACKAGE	0x10000001
+#define NVE_ENC_IB_PARAM__TASK_INFO		0x10000002
+#define NVE_ENC_IB_PARAM__SESSION_INIT		0x10000003
+#define NVE_ENC_IB_INTERFACE_VERSION		((1 << 16) | 1)
+
+#define NVE_ENC__ENCODE_STANDARD__H264		1
+#define NVE_ENC__CHROMA_SUBSAMPLING__420	1
+#define NVE_ENC__BIT_DEPTH__8			8
+
+/* VPP IB test. */
+#define NVE_VPP_INVALID_IB_TYPE			0x000000FF
+
+/* Timeouts. */
+#define NVE_LOGGING_TIMEOUT			1000
+#define NVE_WAIT_COMPLETION			1000
+#define NVE_SSS_BOOT_TIMEOUT_MS			1000
+#define NVE_IB_TEST_TIMEOUT_MS			1000
+
+#define NVE_RB_START_DW				4
+#define NVE_RB_END_DW				2
+#define NVE_RB_IB_DW				5
+#define NVE_RB_FENCE_DW				5
+#define NVE_RB_TRAP_DW				2
+#define NVE_RB_TS_DW				4
+#define NVE_RB_HDP_FLUSH_DW			2
+#define NVE_RB_VM_INVALIDATE_DW			9
+#define NVE_RB_EMIT_IB_DW			(NVE_RB_IB_DW + \
+						 (NVE_SUPPORTS_TS ? NVE_RB_TS_DW : 0))
+#define NVE_RB_ALIGN_MASK			0x1f
+#define NVE_RB_ALIGN_DW				(NVE_RB_ALIGN_MASK + 1)
+#define NVE_RB_VM_FLUSH_FRAME_DW		ALIGN(NVE_RB_START_DW + \
+						      NVE_RB_VM_INVALIDATE_DW + \
+						      NVE_RB_FENCE_DW + \
+						      NVE_RB_TRAP_DW + \
+						      NVE_RB_END_DW, \
+						      NVE_RB_ALIGN_DW)
+#define NVE_RB_JOB_FRAME_DW			(NVE_RB_START_DW + \
+						 NVE_RB_FENCE_DW + \
+						 NVE_RB_TRAP_DW + \
+						 NVE_RB_HDP_FLUSH_DW + \
+						 NVE_RB_END_DW)
+#define NVE_RB_EMIT_FRAME_SIZE			(NVE_RB_VM_FLUSH_FRAME_DW + \
+						 NVE_RB_JOB_FRAME_DW)
+
+#define NVE_RB_WRITE_HDR(ring, op)					\
+	do {								\
+		amdgpu_ring_write((ring), NVE_RB_CMD_##op);		\
+		amdgpu_ring_write((ring), NVE_RB_##op##_DW);		\
+	} while (0)
+
+#define NVE_FW_DOORBELL_SET_BASE		0x48ee8
+
+/* The active queue types. */
+#define NVE_V0_5_ACTIVE_QUEUES	(BIT(NVE_QUEUE_TYPE__DEC) | BIT(NVE_QUEUE_TYPE__JPEG) | \
+				 BIT(NVE_QUEUE_TYPE__ENC) | BIT(NVE_QUEUE_TYPE__VPP_VIDEO))
+
+static bool nve_v0_5_queue_active(enum nve_queue_type q)
+{
+	return NVE_V0_5_ACTIVE_QUEUES & BIT(q);
+}
+
+static void nve_v0_5_set_ring_funcs(struct amdgpu_device *adev);
+static int nve_v0_5_ih_decode(struct amdgpu_device *adev, struct amdgpu_iv_entry *entry,
+			      int *inst, enum nve_queue_type *qtype);
+static int nve_v0_5_set_pg_state_full(struct amdgpu_nve_inst *vinst,
+				      enum amd_powergating_state state,
+				      uint32_t queues);
+static int nve_v0_5_set_pg_state_clk_only(struct amdgpu_nve_inst *vinst,
+					  enum amd_powergating_state state,
+					  uint32_t queues);
+static int nve_v0_5_set_power(struct amdgpu_device *adev, uint32_t slices, bool on);
+static int nve_v0_5_reset_queue(struct amdgpu_nve_inst *vinst,
+				enum nve_queue_type q,
+				struct amdgpu_fence *timedout_fence);
+static int nve_v0_5_reset_instance(struct amdgpu_nve_inst *vinst,
+				   struct amdgpu_fence *timedout_fence);
+
+static void nve_v0_5_check_queue_info(void)
+{
+	for (int q = 0; q < NVE_QUEUE_TYPE__MAX; q++) {
+		const struct nve_queue_info *qi = &amdgpu_nve_queue_info[q];
+
+		WARN(!qi->name || qi->subsys >= NVE_SUB_SYSTEM__MAX,
+		     "NVE: queue type %d has no name or sub-system\n", q);
+		WARN(!(qi->slices & AMD_NVE_SLICE_BASE) || (qi->slices & ~AMD_NVE_SLICE_ALL),
+		     "NVE: queue type %d has wrong slices\n", q);
+		WARN(amdgpu_nve_get_queue_type(qi->ring_type) != q ||
+		     amdgpu_nve_ih_to_queue_type(qi->ih_type) != q,
+		     "NVE: queue type %d shares its ring or interrupt type\n", q);
+
+		for (int p = 0; p < q; p++)
+			WARN(qi->name && amdgpu_nve_queue_info[p].name &&
+			     !strcmp(qi->name, amdgpu_nve_queue_info[p].name),
+			     "NVE: queue types %d and %d have the same name\n", p, q);
+	}
+}
+
+/*
+ * nve_v0_5_early_init - early init for NVE block
+ */
+static int nve_v0_5_early_init(struct amdgpu_ip_block *ip_block)
+{
+	struct amdgpu_device *adev = ip_block->adev;
+	int i, r;
+
+	if (amdgpu_sriov_vf(adev)) {
+		dev_info(adev->dev, "NVE is not supported on a VF, disabled\n");
+		adev->nve.num_inst = 0;
+		return -ENOENT;
+	}
+
+	if (adev->firmware.load_type != AMDGPU_FW_LOAD_PSP) {
+		dev_warn(adev->dev, "NVE needs PSP firmware loading, disabled\n");
+		adev->nve.num_inst = 0;
+		return -ENOENT;
+	}
+
+	nve_v0_5_check_queue_info();
+	adev->nve.set_power = nve_v0_5_set_power;
+
+	for (i = 0; i < adev->nve.num_inst; ++i) {
+		adev->nve.inst[i].num_rings = NVE_QUEUE_TYPE__MAX;
+		r = amdgpu_nve_early_init(adev, i);
+		if (r)
+			return r;
+	}
+
+	nve_v0_5_set_ring_funcs(adev);
+	adev->nve.ih_decode = nve_v0_5_ih_decode;
+
+	for (i = 0; i < adev->nve.num_inst; ++i) {
+		struct amdgpu_nve_inst *vinst = &adev->nve.inst[i];
+
+		if (amdgpu_ip_version(adev, NVE_HWIP, 0) == IP_VERSION(0, 5, 0))
+			vinst->set_pg_state = nve_v0_5_set_pg_state_clk_only;
+		else
+			vinst->set_pg_state = nve_v0_5_set_pg_state_full;
+
+		vinst->reset_queue = nve_v0_5_reset_queue;
+		vinst->reset = nve_v0_5_reset_instance;
+	}
+
+	return 0;
+}
+
+#if defined(CONFIG_DEBUG_FS)
+static uint32_t nve_logfw_level(int log_flag)
+{
+	uint32_t level = 0;
+
+	switch ((log_flag & 0xf0) >> 4) {
+	case 0x1:
+		level = NVE_FW_LOG_LEVEL__DEBUG;
+		break;
+	case 0x2:
+		level = NVE_FW_LOG_LEVEL__INFO;
+		break;
+	case 0x3:
+		level = NVE_FW_LOG_LEVEL__WARN;
+		break;
+	case 0x4:
+		level = NVE_FW_LOG_LEVEL__ERROR;
+		break;
+	default:
+		level = NVE_FW_LOG_LEVEL__DEBUG;
+		break;
+	}
+
+	return level;
+}
+#endif
+
+static void nve_v0_5_init_ring_ctx(struct amdgpu_nve_inst *nve,
+				   enum nve_queue_type q)
+{
+	struct amdgpu_ring *ring = &nve->ring[q];
+	struct nve_sched_cmd_ring_ctx *ring_ctx = nve->cmd_ring_ctrl.ring_ctx[q].cpu_addr;
+
+	nve->rb_frame_start_wptr[q] = 0;
+
+	ring_ctx->base_addr_lo = cpu_to_le32(lower_32_bits(ring->gpu_addr));
+	ring_ctx->base_addr_hi = cpu_to_le32(upper_32_bits(ring->gpu_addr));
+	ring_ctx->total_size_bytes = cpu_to_le32(ring->ring_size);
+	ring_ctx->block_size_bytes = cpu_to_le32(NVE_RB_ALIGN_DW * sizeof(uint32_t));
+	ring_ctx->wptr = 0;
+	ring_ctx->rptr = 0;
+	/* scheduler back-fills */
+	ring_ctx->enable_doorbell_offset = 0;
+	ring_ctx->enable_doorbell_mask = 0;
+
+	ring->wptr = 0;
+	ring->wptr_old = 0;
+	if (ring->wptr_cpu_addr)
+		*ring->wptr_cpu_addr = 0;
+	amdgpu_ring_clear_ring(ring);
+}
+
+/* Dropped commands can hold VM flushes: flush those VMIDs on next use. */
+static void nve_v0_5_drop_pending(struct amdgpu_nve_inst *vinst,
+				  enum nve_queue_type q)
+{
+	struct amdgpu_ring *ring = &vinst->ring[q];
+	struct amdgpu_device *adev = vinst->adev;
+	struct amdgpu_vmid *ids = adev->vm_manager.id_mgr[ring->vm_hub].ids;
+	uint32_t prev_count = atomic_read(&adev->gpu_reset_counter) - 1;
+	unsigned int i;
+
+	lockdep_assert_held(&vinst->reset_mutex);
+
+	if (amdgpu_fence_count_emitted(ring)) {
+		guard(mutex)(&adev->vm_manager.id_mgr[ring->vm_hub].lock);
+		for_each_set_bit(i, &vinst->vm_flush_vmids[q], AMDGPU_NUM_VMID)
+			ids[i].current_gpu_reset_count = prev_count;
+	}
+	amdgpu_fence_driver_set_error(ring, -ECANCELED);
+}
+
+static void nve_v0_5_init_fw_log(struct amdgpu_device *adev, int instance)
+{
+#if defined(CONFIG_DEBUG_FS)
+	struct amdgpu_nve_inst *nve = adev->nve.inst + instance;
+
+	for (int i = 0; i < NVE_SUB_SYSTEM__MAX; ++i) {
+		struct amdgpu_nve_subsys_log_offsets *off = &nve->offsets.subsys_log[i];
+		struct amdgpu_nve_fw_log_subsys *sub = &nve->fw_log.subsys[i];
+		struct amdgpu_nve_fw_log *hdr;
+
+		if (off->log_buf_off == 0)
+			continue;
+
+		hdr = (struct amdgpu_nve_fw_log *)
+			((void *)nve->context.cpu_addr + off->log_buf_off);
+		sub->hdr = hdr;
+		sub->ctl_gpu_addr = nve->context.gpu_addr + off->log_buf_off;
+		sub->rptr = 0;
+		sub->gen++;
+		hdr->wptr = 0;
+		hdr->depth = cpu_to_le32(AMDGPU_NVE_FW_LOG_DEPTH);
+		hdr->entry_size = cpu_to_le32(AMDGPU_NVE_FW_LOG_ENTRY_SIZE);
+		hdr->count_buf_off_from_log_ctrl = cpu_to_le32(off->count_buf_off_from_log_ctrl);
+		hdr->data_buf_off_from_log_ctrl = cpu_to_le32(off->data_buf_off_from_log_ctrl);
+		hdr->log_level = cpu_to_le32(nve_logfw_level(amdgpu_nvefw_log));
+	}
+#endif
+}
+
+/**
+ * nve_v0_5_sw_init - sw init for NVE block
+ *
+ * @ip_block: Pointer to the amdgpu_ip_block for this hw instance.
+ */
+static int nve_v0_5_sw_init(struct amdgpu_ip_block *ip_block)
+{
+	static const unsigned int ih_clients[] = { SOC_v2_1_IH_CLIENTID_NVE };
+	struct amdgpu_ring *ring;
+	struct amdgpu_device *adev = ip_block->adev;
+	int i, r;
+
+	r = amdgpu_nve_irq_init(adev, ih_clients, ARRAY_SIZE(ih_clients),
+				NVE_0_5__SRCID__TRAP);
+	if (r)
+		return r;
+
+	amdgpu_nve_pg_init(adev);
+
+	for (i = 0; i < adev->nve.num_inst; i++) {
+		adev->nve.inst[i].cmd_layout = (struct amdgpu_nve_sched_cmd_layout) {
+			.queue_size	= AMDGPU_NVE_SCHED_QUEUE_SIZE,
+			.cmd_entry_size	= sizeof(struct nve_sched_cmd),
+			.ring_ctx_size	= sizeof(struct nve_sched_cmd_ring_ctx),
+		};
+
+		r = amdgpu_nve_sw_init(adev, i);
+		if (r)
+			goto err_fini;
+
+		amdgpu_nve_setup_ucode(adev, i);
+
+		adev->nve.inst[i].internal.data0 = mmUVD_GPCOM_VCPU_DATA0;
+		adev->nve.inst[i].internal.data1 = mmUVD_GPCOM_VCPU_DATA1;
+		adev->nve.inst[i].internal.cmd = mmUVD_GPCOM_VCPU_CMD;
+
+		for (int q = 0; q < NVE_QUEUE_TYPE__MAX; q++) {
+			if (!nve_v0_5_queue_active(q))
+				continue;
+
+			ring = &adev->nve.inst[i].ring[q];
+			ring->use_doorbell = false;
+			ring->vm_hub = AMDGPU_MMHUB0(0);
+			snprintf(ring->name, sizeof(ring->name), "nve_%s_%u",
+				 amdgpu_nve_queue_info[q].name, i);
+			r = amdgpu_ring_init(adev, ring, 512, &adev->nve.irq, i,
+					     AMDGPU_RING_PRIO_DEFAULT,
+					     &adev->nve.inst[i].sched_score);
+			if (r) {
+				amdgpu_nve_sw_fini(adev, i);
+				goto err_fini;
+			}
+		}
+		nve_v0_5_init_fw_log(adev, i);
+	}
+
+	adev->nve.supported_reset =
+		amdgpu_get_soft_full_reset_mask(&adev->nve.inst[0].ring[0]);
+	adev->nve.supported_reset |= AMDGPU_RESET_TYPE_PER_QUEUE;
+
+	return 0;
+
+err_fini:
+	/* The core skips sw_fini after a failed sw_init. */
+	while (i--)
+		amdgpu_nve_sw_fini(adev, i);
+	amdgpu_nve_pg_fini(adev);
+	return r;
+}
+
+/*
+ * nve_v0_5_sw_fini - sw fini for NVE block
+ */
+static int nve_v0_5_sw_fini(struct amdgpu_ip_block *ip_block)
+{
+	struct amdgpu_device *adev = ip_block->adev;
+	int i, r;
+
+	for (i = 0; i < adev->nve.num_inst; i++) {
+		r = amdgpu_nve_suspend(adev, i);
+		if (r)
+			return r;
+	}
+	for (i = 0; i < adev->nve.num_inst; i++) {
+		r = amdgpu_nve_sw_fini(adev, i);
+		if (r)
+			return r;
+	}
+
+	/* Last: the idle work takes pg.lock. */
+	amdgpu_nve_pg_fini(adev);
+
+	return 0;
+}
+
+/**
+ * nve_v0_5_set_power - turn NVE slices on or off
+ *
+ * @adev: amdgpu device
+ * @slices: AMD_NVE_SLICE_* to change
+ * @on: true to power on, false to power off
+ * Return: 0 on success, negative errno on failure.
+ */
+static int nve_v0_5_set_power(struct amdgpu_device *adev, uint32_t slices, bool on)
+{
+	int r;
+
+	r = amdgpu_dpm_set_nve_slices(adev, slices, on);
+	if (r == -EOPNOTSUPP) {
+		dev_warn_once(adev->dev, "NVE: no SMU power control\n");
+	} else if (r) {
+		dev_err(adev->dev, "NVE: power %s failed (%d)\n",
+			on ? "on" : "off", r);
+		return r;
+	}
+
+	return 0;
+}
+
+static void nve_flush_ctx(struct amdgpu_device *adev)
+{
+	/* BO writes before the HDP flush */
+	mb();
+	amdgpu_device_flush_hdp(adev, NULL);
+}
+
+static int nve_init_cmd_queue(struct amdgpu_nve_inst *vinst)
+{
+	struct amdgpu_device *adev = vinst->adev;
+	struct amdgpu_nve_cmd_ring *ctrl = &vinst->cmd_ring_ctrl;
+	uint64_t addr = ctrl->buf_gpu_addr;
+	int timeout = NVE_LOGGING_TIMEOUT;
+	u32 status1;
+
+	WREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_CMDQ_BASE_ADDR_LOW,
+		     lower_32_bits(addr));
+	WREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_CMDQ_BASE_ADDR_HI,
+		     upper_32_bits(addr));
+	WREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_CMDQ_SIZE,
+		     AMDGPU_NVE_SCHED_QUEUE_SIZE * sizeof(struct nve_sched_cmd));
+	WREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_CMDQ_BLK_SIZE,
+		     sizeof(struct nve_sched_cmd));
+
+	ctrl->wptr = 0;
+	ctrl->fence_seq = 0;
+	WRITE_ONCE(*(__le64 *)ctrl->fence_cpu_addr, 0);
+	nve_flush_ctx(adev);
+
+	WREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_CMDQ_WPTR, 0);
+	WREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_CMDQ_RPTR, 0);
+	WREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_CMDQ_ENABLE, 0x1);
+
+	do {
+		status1 = RREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_CMDQ_STATUS1);
+		if (status1 == U32_MAX) {
+			dev_err(adev->dev, "NVE: CMDQ_STATUS1 reads all ones\n");
+			return -ENODEV;
+		}
+		if (status1 & NVE_SCHED_CMDQ_STATUS1_READY)
+			return 0;
+		usleep_range(1000, 2000);
+	} while (timeout--);
+
+	dev_err(adev->dev, "Command queue is not ready after enabling!\n");
+	return -ETIMEDOUT;
+}
+
+static struct nve_sched_cmd *
+nve_add_cmd_header(struct amdgpu_nve_inst *vinst, uint32_t command)
+{
+	struct amdgpu_nve_cmd_ring *ctrl = &vinst->cmd_ring_ctrl;
+	struct nve_sched_cmd *pcmd = (struct nve_sched_cmd *)ctrl->buf_cpu_addr +
+				     ctrl->wptr;
+
+	pcmd->header = cpu_to_le32((command << NVE_CMD_HDR_TYPE__SHIFT) |
+				   (NVE_FIRMWARE_VERSION_MAJOR << NVE_CMD_HDR_MAJOR__SHIFT) |
+				   (NVE_FIRMWARE_VERSION_MINOR << NVE_CMD_HDR_MINOR__SHIFT));
+
+	return pcmd;
+}
+
+static void nve_submit_cmd(struct amdgpu_nve_inst *vinst,
+			   struct nve_sched_cmd *pcmd)
+{
+	struct amdgpu_device *adev = vinst->adev;
+	struct amdgpu_nve_cmd_ring *ctrl = &vinst->cmd_ring_ctrl;
+	uint64_t fence_val;
+	uint32_t status1;
+
+	/* Scheduler commands need the base slice on. */
+	WARN_ON_ONCE(!(READ_ONCE(adev->nve.pg.slices) & AMD_NVE_SLICE_BASE));
+
+	status1 = RREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_CMDQ_STATUS1);
+	if (status1 != U32_MAX && (status1 & NVE_SCHED_CMDQ_STATUS1_ERROR_MASK))
+		WREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_CMDQ_STATUS1,
+			     status1 & ~NVE_SCHED_CMDQ_STATUS1_ERROR_MASK);
+
+	pcmd->completion.fence_addr_lo = cpu_to_le32(lower_32_bits(ctrl->fence_gpu_addr));
+	pcmd->completion.fence_addr_hi = cpu_to_le32(upper_32_bits(ctrl->fence_gpu_addr));
+
+	fence_val = ++ctrl->fence_seq;
+	pcmd->completion.fence_value_lo = cpu_to_le32(lower_32_bits(fence_val));
+	pcmd->completion.fence_value_hi = cpu_to_le32(upper_32_bits(fence_val));
+
+	ctrl->wptr = (ctrl->wptr + 1) % AMDGPU_NVE_SCHED_QUEUE_SIZE;
+	nve_flush_ctx(adev);
+	WREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_CMDQ_WPTR,
+		     ctrl->wptr * sizeof(struct nve_sched_cmd));
+}
+
+static int nve_decode_cmdq_error(struct amdgpu_device *adev, uint32_t status1)
+{
+	if (status1 & NVE_SCHED_CMDQ_STATUS1_ILLEGAL_CMD)
+		dev_err(adev->dev, "NVE: illegal command (STATUS1=0x%x)\n", status1);
+	if (status1 & NVE_SCHED_CMDQ_STATUS1_VERSION_MISMATCH)
+		dev_err(adev->dev, "NVE: command version mismatch (STATUS1=0x%x)\n", status1);
+	if (status1 & NVE_SCHED_CMDQ_STATUS1_EXECUTION_FAILED)
+		dev_err(adev->dev, "NVE: command execution failed (STATUS1=0x%x)\n", status1);
+
+	if (status1 & (NVE_SCHED_CMDQ_STATUS1_ILLEGAL_CMD |
+		       NVE_SCHED_CMDQ_STATUS1_VERSION_MISMATCH))
+		return -EINVAL;
+	return -EIO;
+}
+
+static int nve_check_cmdq_errors(struct amdgpu_nve_inst *vinst)
+{
+	struct amdgpu_device *adev = vinst->adev;
+	uint32_t status1 = RREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_CMDQ_STATUS1);
+
+	if (status1 == U32_MAX) {
+		dev_err(adev->dev, "NVE: CMDQ_STATUS1 reads all ones\n");
+		return -ENODEV;
+	}
+	if (status1 & NVE_SCHED_CMDQ_STATUS1_ERROR_MASK)
+		return nve_decode_cmdq_error(adev, status1);
+
+	return 0;
+}
+
+static int nve_wait_cmd_completion(struct amdgpu_nve_inst *vinst)
+{
+	struct amdgpu_device *adev = vinst->adev;
+	struct amdgpu_nve_cmd_ring *ctrl = &vinst->cmd_ring_ctrl;
+	__le64 *fence_addr = ctrl->fence_cpu_addr;
+	uint64_t fence_value = ctrl->fence_seq;
+	unsigned long deadline = jiffies + msecs_to_jiffies(NVE_WAIT_COMPLETION);
+	ktime_t t_start = ktime_get();
+	int r;
+
+	while (le64_to_cpu(READ_ONCE(*fence_addr)) < fence_value) {
+		r = nve_check_cmdq_errors(vinst);
+		if (r)
+			return r;
+
+		if (time_after(jiffies, deadline)) {
+			dev_err(adev->dev,
+				"NVE cmd timeout after %lld us: fence got 0x%llx, expected 0x%llx, STATUS1=0x%x STATUS2=0x%x\n",
+				ktime_us_delta(ktime_get(), t_start),
+				le64_to_cpu(READ_ONCE(*fence_addr)), fence_value,
+				RREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_CMDQ_STATUS1),
+				RREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_CMDQ_STATUS2));
+			return -ETIMEDOUT;
+		}
+
+		usleep_range(1000, 2000);
+	}
+
+	return nve_check_cmdq_errors(vinst);
+}
+
+static int nve_boot_subsystem(struct amdgpu_nve_inst *vinst,
+			      enum nve_subsystem_type type)
+{
+	struct nve_sched_cmd *pcmd = nve_add_cmd_header(vinst, NVE_SCHED_CMD__HW_INIT);
+
+	pcmd->hw_init.ss_type = type;
+
+	nve_submit_cmd(vinst, pcmd);
+	return nve_wait_cmd_completion(vinst);
+}
+
+static int nve_enable_logging(struct amdgpu_nve_inst *vinst,
+			      enum nve_subsystem_type type)
+{
+	struct amdgpu_device *adev = vinst->adev;
+	uint64_t address = vinst->fw_log.subsys[type].ctl_gpu_addr;
+
+	/* No log buffer without debugfs. */
+	if (!(amdgpu_nvefw_log & (1 << type)) || !address) {
+		dev_dbg(adev->dev, "NVE logging not enabled for subsystem %d\n", type);
+		return 0;
+	}
+
+	switch (type) {
+	case NVE_SUB_SYSTEM__SSS:
+		nve_flush_ctx(adev);
+		WREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_LOG_STRUCT_ADDR_LO,
+			     lower_32_bits(address));
+		WREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_LOG_STRUCT_ADDR_HI,
+			     upper_32_bits(address));
+		WREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_LOG_CONFIG, 0x1);
+		RREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_LOG_CONFIG); /* readback */
+		break;
+	case NVE_SUB_SYSTEM__DSS:
+	case NVE_SUB_SYSTEM__ESS:
+	case NVE_SUB_SYSTEM__VPP:
+	{
+		struct nve_sched_cmd *pcmd = nve_add_cmd_header(vinst, NVE_SCHED_CMD__ENABLE_LOG);
+
+		pcmd->enable_log.ss_type = type;
+		pcmd->enable_log.log_addr_lo = cpu_to_le32(lower_32_bits(address));
+		pcmd->enable_log.log_addr_hi = cpu_to_le32(upper_32_bits(address));
+		pcmd->enable_log.wait_for_completion = 0;
+
+		nve_submit_cmd(vinst, pcmd);
+		return nve_wait_cmd_completion(vinst);
+	}
+	default:
+		break;
+	}
+	return 0;
+}
+
+static int nve_wait_sss_log_status(struct amdgpu_nve_inst *vinst,
+				   uint32_t status_mask,
+				   const char *status_name)
+{
+	struct amdgpu_device *adev = vinst->adev;
+	uint32_t timeout = NVE_LOGGING_TIMEOUT;
+	u32 status;
+
+	do {
+		status = RREG32_SOC15(NVE, vinst->inst,
+				      mmNVE_SCHED_LOG_CONFIG_STATUS);
+		if (status == U32_MAX) {
+			dev_err(adev->dev, "NVE: LOG_CONFIG_STATUS reads all ones\n");
+			return -ENODEV;
+		}
+		if (status & status_mask)
+			return 0;
+		usleep_range(1000, 2000);
+	} while (timeout--);
+
+	dev_err(adev->dev, "NVE: timed out waiting for %s\n", status_name);
+	return -ETIMEDOUT;
+}
+
+static int nve_wait_sss_logging(struct amdgpu_nve_inst *vinst)
+{
+	return nve_wait_sss_log_status(vinst,
+				       NVE_LOG_CONFIG_DONE |
+				       NVE_LOG_CONFIG_READY,
+				       "SSS logging init");
+}
+
+static int nve_disable_sss_logging(struct amdgpu_nve_inst *vinst)
+{
+	struct amdgpu_device *adev = vinst->adev;
+	u32 status = RREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_LOG_CONFIG_STATUS);
+	int r;
+
+	if (status == U32_MAX) {
+		dev_err(adev->dev, "NVE: LOG_CONFIG_STATUS reads all ones\n");
+		return -ENODEV;
+	}
+	if (status & NVE_LOG_CONFIG_READY)
+		return 0;
+
+	r = nve_wait_sss_log_status(vinst, NVE_LOG_CONFIG_DONE,
+				    "LOG_CONFIG_DONE");
+	if (r)
+		return r;
+
+	WREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_LOG_CONFIG, 0x0);
+	return nve_wait_sss_log_status(vinst, NVE_LOG_CONFIG_READY,
+				       "LOG_CONFIG_READY");
+}
+
+static int nve_disable_subsystem_logging(struct amdgpu_nve_inst *vinst,
+					 enum nve_subsystem_type type)
+{
+	struct nve_sched_cmd *pcmd;
+
+	pcmd = nve_add_cmd_header(vinst, NVE_SCHED_CMD__DISABLE_LOG);
+	pcmd->disable_log.ss_type = type;
+
+	nve_submit_cmd(vinst, pcmd);
+	return nve_wait_cmd_completion(vinst);
+}
+
+static int nve_disable_logging(struct amdgpu_nve_inst *vinst,
+			       enum nve_subsystem_type type)
+{
+	if (!(amdgpu_nvefw_log & (1 << type)) || !vinst->fw_log.subsys[type].ctl_gpu_addr)
+		return 0;
+
+	switch (type) {
+	case NVE_SUB_SYSTEM__SSS:
+		return nve_disable_sss_logging(vinst);
+	case NVE_SUB_SYSTEM__DSS:
+	case NVE_SUB_SYSTEM__ESS:
+	case NVE_SUB_SYSTEM__VPP:
+		return nve_disable_subsystem_logging(vinst, type);
+	default:
+		break;
+	}
+	return 0;
+}
+
+static int nve_add_queue(struct amdgpu_nve_inst *vinst,
+			 enum nve_queue_type type, uint8_t priority)
+{
+	struct nve_sched_cmd *pcmd;
+	uint64_t ctx_addr;
+
+	if (type >= NVE_QUEUE_TYPE__MAX)
+		return -EINVAL;
+
+	pcmd = nve_add_cmd_header(vinst, NVE_SCHED_CMD__ADD_QUEUE);
+	ctx_addr = vinst->cmd_ring_ctrl.ring_ctx[type].gpu_addr;
+
+	pcmd->add_queue.ctx_addr_lo = cpu_to_le32(lower_32_bits(ctx_addr));
+	pcmd->add_queue.ctx_addr_hi = cpu_to_le32(upper_32_bits(ctx_addr));
+	pcmd->add_queue.queue_type = type;
+	pcmd->add_queue.priority = priority;
+
+	nve_submit_cmd(vinst, pcmd);
+	return nve_wait_cmd_completion(vinst);
+}
+
+static int nve_remove_queue_by_ctx(struct amdgpu_nve_inst *vinst,
+				   uint64_t ctx_addr)
+{
+	struct nve_sched_cmd *pcmd =
+		nve_add_cmd_header(vinst, NVE_SCHED_CMD__REMOVE_QUEUE);
+
+	pcmd->remove_queue.ctx_addr_lo = cpu_to_le32(lower_32_bits(ctx_addr));
+	pcmd->remove_queue.ctx_addr_hi = cpu_to_le32(upper_32_bits(ctx_addr));
+
+	nve_submit_cmd(vinst, pcmd);
+	return nve_wait_cmd_completion(vinst);
+}
+
+static int nve_remove_queue_by_type(struct amdgpu_nve_inst *vinst,
+				    enum nve_queue_type type)
+{
+	struct amdgpu_nve_cmd_ring *ctrl = &vinst->cmd_ring_ctrl;
+
+	if (type >= NVE_QUEUE_TYPE__MAX)
+		return -EINVAL;
+
+	return nve_remove_queue_by_ctx(vinst, ctrl->ring_ctx[type].gpu_addr);
+}
+
+static int nve_v0_5_remove_queue(struct amdgpu_nve_inst *vinst,
+				 enum nve_queue_type type)
+{
+	struct amdgpu_device *adev = vinst->adev;
+	int r;
+
+	r = nve_remove_queue_by_type(vinst, type);
+	if (r)
+		dev_err(adev->dev, "remove %s queue failed (%d)\n",
+			amdgpu_nve_queue_info[type].name, r);
+
+	return r;
+}
+
+static int nve_reset_engine(struct amdgpu_nve_inst *vinst, uint8_t target)
+{
+	struct amdgpu_device *adev = vinst->adev;
+	struct nve_sched_cmd *pcmd;
+	int r;
+
+	pcmd = nve_add_cmd_header(vinst, NVE_SCHED_CMD__RESET_ENGINE);
+	pcmd->reset_subsystem.ss_type = target;
+
+	nve_submit_cmd(vinst, pcmd);
+	r = nve_wait_cmd_completion(vinst);
+	if (r)
+		dev_err(adev->dev, "RESET_ENGINE 0x%x failed (%d), STATUS2=0x%x\n",
+			target, r,
+			RREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_CMDQ_STATUS2));
+
+	return r;
+}
+
+static void nve_v0_5_set_offline(struct amdgpu_nve_inst *vinst)
+{
+	vinst->subsys_up = 0;
+	WRITE_ONCE(vinst->queues_up, 0);
+}
+
+static void nve_v0_5_abort_start(struct amdgpu_nve_inst *vinst)
+{
+	amdgpu_nve_pg_power_switch_off(vinst, AMD_NVE_SLICE_ALL);
+	nve_v0_5_set_offline(vinst);
+}
+
+static bool nve_cmd_dead(int r)
+{
+	return r == -ETIMEDOUT || r == -ENODEV;
+}
+
+/**
+ * nve_v0_5_stop - NVE stop
+ *
+ * @vinst: NVE instance
+ */
+static int nve_v0_5_stop(struct amdgpu_nve_inst *vinst)
+{
+	struct amdgpu_device *adev = vinst->adev;
+	bool dead;
+	int ret, r;
+
+	/* No MMIO with the base slice off. */
+	if (!(READ_ONCE(adev->nve.pg.slices) & AMD_NVE_SLICE_BASE)) {
+		ret = vinst->subsys_up ? -EIO : 0;
+		nve_v0_5_set_offline(vinst);
+		return ret;
+	}
+
+	dead = RREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_SYS_STATUS1) &
+	       NVE_SYS_STATUS1_FATAL_ERROR;
+	ret = dead ? -EIO : 0;
+
+	for (int i = 0; i < NVE_SUB_SYSTEM__MAX; i++) {
+		uint32_t added = nve_subsys_queues(i, vinst->queues_up);
+		uint32_t need = nve_queues_to_slices(nve_subsys_queues(i, NVE_V0_5_ACTIVE_QUEUES));
+
+		if (!(vinst->subsys_up & BIT(i)))
+			continue;
+
+		if (!dead && !(need & ~READ_ONCE(adev->nve.pg.slices))) {
+			r = nve_disable_logging(vinst, i);
+			if (nve_cmd_dead(r)) {
+				dead = true;
+				ret = ret ?: r;
+			}
+		}
+
+		for (int q = 0; q < NVE_QUEUE_TYPE__MAX && !dead; q++) {
+			if (!(added & BIT(q)))
+				continue;
+
+			r = nve_v0_5_remove_queue(vinst, q);
+			if (r && !ret)
+				ret = r;
+			dead = nve_cmd_dead(r);
+		}
+	}
+
+	nve_v0_5_set_offline(vinst);
+
+	return ret;
+}
+
+static int nve_psp_post_load(struct amdgpu_nve_inst *vinst)
+{
+	struct nve_cmd_buffer *cmd = vinst->post_load_mem.cpu_addr;
+
+	struct amdgpu_firmware_info ucode = {
+		.ucode_id   = AMDGPU_UCODE_ID_NVE_POST_LOAD,
+		.mc_addr    = vinst->post_load_mem.gpu_addr,
+		.ucode_size = sizeof(*cmd),
+	};
+
+	*cmd = (struct nve_cmd_buffer){
+		.cookie         = cpu_to_le32(NVE_CMD_BUFFER_COOKIE),
+		.stack_at_index = cpu_to_le32(NVE_AT_INDEX_STACK),
+		.code_at_index  = cpu_to_le32(NVE_AT_INDEX_CODE),
+		.data_at_index  = cpu_to_le32(NVE_AT_INDEX_DATA),
+	};
+
+	return psp_execute_ip_fw_load(&vinst->adev->psp, &ucode);
+}
+
+static int nve_v0_5_add_queues(struct amdgpu_nve_inst *vinst, uint32_t to_add)
+{
+	struct amdgpu_device *adev = vinst->adev;
+
+	for (int q = 0; q < NVE_QUEUE_TYPE__MAX; q++) {
+		int r;
+
+		if (!(to_add & BIT(q)))
+			continue;
+
+		nve_v0_5_init_ring_ctx(vinst, q);
+		r = nve_add_queue(vinst, q, 0);
+		if (r) {
+			dev_err(adev->dev, "add %s queue failed (%d)\n",
+				amdgpu_nve_queue_info[q].name, r);
+			return r;
+		}
+		/* Jobs left in the ring are lost. */
+		nve_v0_5_drop_pending(vinst, q);
+		WRITE_ONCE(vinst->queues_up, vinst->queues_up | BIT(q));
+		dev_dbg(adev->dev, "NVE[%d]: queue %s added\n", vinst->inst,
+			amdgpu_nve_queue_info[q].name);
+	}
+
+	return 0;
+}
+
+static int nve_v0_5_start_subsystem(struct amdgpu_nve_inst *vinst,
+				    enum nve_subsystem_type type,
+				    uint32_t to_add,
+				    const char **failure)
+{
+	struct amdgpu_device *adev = vinst->adev;
+	int r;
+
+	*failure = "start";
+
+	if (!(vinst->subsys_up & BIT(type))) {
+		r = nve_enable_logging(vinst, type);
+		if (nve_cmd_dead(r)) {
+			*failure = "enable logging";
+			return r;
+		}
+		if (r)
+			dev_err(adev->dev, "Failed to enable logging for subsystem[%d]!\n",
+				type);
+
+		r = nve_boot_subsystem(vinst, type);
+		if (r) {
+			*failure = "boot";
+			return r;
+		}
+		vinst->subsys_up |= BIT(type);
+		dev_dbg(adev->dev, "NVE[%d]: %s booted\n", vinst->inst,
+			amdgpu_nve_get_subsys_name(type));
+	}
+
+	r = nve_v0_5_add_queues(vinst, to_add);
+	if (r)
+		*failure = "add queue";
+
+	return r;
+}
+
+/* The scheduler clears SYS_STATUS1 at start and sets BOOT_COMPLETE when boot is done. */
+static int nve_wait_sss_boot(struct amdgpu_nve_inst *vinst)
+{
+	struct amdgpu_device *adev = vinst->adev;
+	unsigned long deadline = jiffies + msecs_to_jiffies(NVE_SSS_BOOT_TIMEOUT_MS);
+	uint32_t status1;
+
+	do {
+		status1 = RREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_SYS_STATUS1);
+		if (status1 == U32_MAX) {
+			dev_err(adev->dev, "NVE: SYS_STATUS1 reads all ones during boot\n");
+			return -ENODEV;
+		}
+		if (status1 & NVE_SYS_STATUS1_FATAL_ERROR) {
+			dev_err(adev->dev, "NVE: SSS fatal error 0x%x during boot\n",
+				RREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_SYS_STATUS2));
+			return -EIO;
+		}
+		if (status1 & NVE_SYS_STATUS1_BOOT_COMPLETE)
+			return 0;
+		usleep_range(1000, 2000);
+	} while (time_before(jiffies, deadline));
+
+	dev_err(adev->dev, "NVE: timed out waiting for SSS boot, STATUS1=0x%x STATUS2=0x%x\n",
+		RREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_SYS_STATUS1),
+		RREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_SYS_STATUS2));
+	return -ETIMEDOUT;
+}
+
+static int nve_v0_5_start_sss(struct amdgpu_nve_inst *vinst)
+{
+	struct amdgpu_device *adev = vinst->adev;
+	int r;
+
+	if (vinst->subsys_up & BIT(NVE_SUB_SYSTEM__SSS))
+		return 0;
+
+	WREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_SYS_STATUS1, 0);
+	WREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_SYS_STATUS2, 0);
+	nve_enable_logging(vinst, NVE_SUB_SYSTEM__SSS);
+	r = nve_psp_post_load(vinst);
+	if (r) {
+		dev_err(adev->dev,
+			"PSP post-load failed (%d); aborting NVE start\n", r);
+		return r;
+	}
+
+	/* PSP boots the scheduler core; the driver only waits for it. */
+	r = nve_wait_sss_boot(vinst);
+	if (r)
+		return r;
+	r = nve_wait_sss_logging(vinst);
+	if (r)
+		return r;
+	r = nve_init_cmd_queue(vinst);
+	if (r) {
+		dev_err(adev->dev, "command queue init failed (%d)\n", r);
+		return r;
+	}
+	vinst->subsys_up |= BIT(NVE_SUB_SYSTEM__SSS);
+
+	return 0;
+}
+
+static int nve_v0_5_start_boot_sequence(struct amdgpu_nve_inst *vinst,
+					uint32_t queues)
+{
+	struct amdgpu_device *adev = vinst->adev;
+	int r;
+
+	r = nve_v0_5_start_sss(vinst);
+	if (r)
+		return r;
+
+	for (int i = 0; i < NVE_SUB_SYSTEM__MAX; i++) {
+		enum nve_subsystem_type type = i;
+		const char *failure;
+		uint32_t to_add = nve_subsys_queues(type, queues) & ~vinst->queues_up;
+
+		if (!to_add)
+			continue;
+
+		r = nve_v0_5_start_subsystem(vinst, type, to_add, &failure);
+		if (r) {
+			dev_err(adev->dev, "%s subsystem failed to %s (%d)\n",
+				amdgpu_nve_get_subsys_name(type), failure, r);
+			return r;
+		}
+	}
+
+	return 0;
+}
+
+/**
+ * nve_v0_5_start - boot the NVE subsystems and add queues
+ *
+ * @vinst: NVE instance to start
+ * @queues: mask of the queue types to add
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+static int nve_v0_5_start(struct amdgpu_nve_inst *vinst, uint32_t queues)
+{
+	struct amdgpu_device *adev = vinst->adev;
+	int r;
+
+	lockdep_assert_held(&vinst->reset_mutex);
+
+	r = amdgpu_nve_pg_power_switch_on(vinst, nve_queues_to_slices(queues));
+	if (r)
+		dev_err(adev->dev, "NVE: power on failed (%d)\n", r);
+	else
+		r = nve_v0_5_start_boot_sequence(vinst, queues);
+
+	return r;
+}
+
+static int nve_v0_5_cold_init(struct amdgpu_nve_inst *vinst)
+{
+	int r;
+
+	lockdep_assert_held(&vinst->reset_mutex);
+
+	/* Keep the log readers out while the context is rebuilt. */
+	guard(mutex)(&vinst->fw_log.lock);
+
+	r = amdgpu_nve_resume(vinst->adev, vinst->inst);
+	if (r)
+		return r;
+
+	nve_v0_5_init_fw_log(vinst->adev, vinst->inst);
+	nve_v0_5_set_offline(vinst);
+
+	return 0;
+}
+
+static int nve_v0_5_full_gate(struct amdgpu_nve_inst *vinst)
+{
+	int ret, r;
+
+	lockdep_assert_held(&vinst->reset_mutex);
+
+	/* A clock-only gate keeps the queues booted. */
+	if (vinst->cur_state == AMD_PG_STATE_GATE && !vinst->subsys_up)
+		return amdgpu_nve_pg_power_switch_off(vinst, AMD_NVE_SLICE_ALL);
+
+	ret = nve_v0_5_stop(vinst);
+	/* Queues are gone even if power-off fails: next power-on starts cold. */
+	scoped_guard(mutex, &vinst->doorbell_lock)
+		WRITE_ONCE(vinst->cur_state, AMD_PG_STATE_GATE);
+	r = amdgpu_nve_pg_power_switch_off(vinst, AMD_NVE_SLICE_ALL);
+
+	return ret ? ret : r;
+}
+
+static int nve_v0_5_set_pg_state_full(struct amdgpu_nve_inst *vinst,
+				      enum amd_powergating_state state,
+				      uint32_t queues)
+{
+	int ret;
+
+	lockdep_assert_held(&vinst->reset_mutex);
+
+	if (state == AMD_PG_STATE_GATE)
+		return nve_v0_5_full_gate(vinst);
+
+	if (vinst->cur_state == AMD_PG_STATE_UNGATE) {
+		if (!(queues & ~vinst->queues_up))
+			return 0;
+
+		/* On failure the idle release turns the slices off. */
+		return nve_v0_5_start(vinst, queues);
+	}
+
+	ret = nve_v0_5_cold_init(vinst);
+	if (ret)
+		return ret;
+
+	ret = nve_v0_5_start(vinst, queues);
+	if (ret) {
+		nve_v0_5_abort_start(vinst);
+		return ret;
+	}
+
+	WRITE_ONCE(vinst->cur_state, AMD_PG_STATE_UNGATE);
+
+	return 0;
+}
+
+static int nve_v0_5_set_pg_state_clk_only(struct amdgpu_nve_inst *vinst,
+					  enum amd_powergating_state state,
+					  uint32_t queues)
+{
+	int r;
+
+	lockdep_assert_held(&vinst->reset_mutex);
+
+	if (state == AMD_PG_STATE_GATE) {
+		if (vinst->cur_state == AMD_PG_STATE_GATE)
+			return 0;
+
+		r = amdgpu_nve_pg_power_switch_off(vinst, AMD_NVE_SLICE_ALL);
+		WRITE_ONCE(vinst->cur_state, AMD_PG_STATE_GATE);
+
+		return r;
+	}
+
+	if (vinst->cur_state == AMD_PG_STATE_UNGATE) {
+		if (!(queues & ~vinst->queues_up))
+			return 0;
+
+		return nve_v0_5_start(vinst, queues);
+	}
+
+	if (!vinst->subsys_up)
+		return nve_v0_5_set_pg_state_full(vinst, state, queues);
+
+	r = nve_v0_5_start(vinst, queues);
+	if (r) {
+		amdgpu_nve_pg_power_switch_off(vinst, AMD_NVE_SLICE_ALL);
+		return r;
+	}
+
+	WRITE_ONCE(vinst->cur_state, AMD_PG_STATE_UNGATE);
+
+	return 0;
+}
+
+static struct nve_sched_cmd_ring_ctx *nve_v0_5_get_ring_ctx(struct amdgpu_ring *ring)
+{
+	struct amdgpu_device *adev = ring->adev;
+	struct amdgpu_nve_cmd_ring *ring_ctl;
+	struct nve_sched_cmd_ring_ctx *ring_ctx;
+	enum nve_queue_type type;
+
+	ring_ctl = &adev->nve.inst[ring->me].cmd_ring_ctrl;
+	type = amdgpu_nve_get_queue_type(ring->funcs->type);
+
+	if (type == NVE_QUEUE_TYPE__MAX) {
+		dev_err(adev->dev, "wrong ring type %d identified\n", ring->funcs->type);
+		return NULL;
+	}
+
+	ring_ctx = (struct nve_sched_cmd_ring_ctx *)ring_ctl->ring_ctx[type].cpu_addr;
+
+	return ring_ctx;
+}
+
+/**
+ * nve_v0_5_ring_get_rptr - get ring read pointer
+ *
+ * @ring: amdgpu_ring pointer
+ *
+ * Returns the current hardware ring read pointer
+ * it will need check different ring type, so that
+ * it can get different context.
+ */
+static uint64_t nve_v0_5_ring_get_rptr(struct amdgpu_ring *ring)
+{
+	struct nve_sched_cmd_ring_ctx *ring_ctx;
+
+	ring_ctx = nve_v0_5_get_ring_ctx(ring);
+	if (!ring_ctx) {
+		dev_err(ring->adev->dev, "failed to get ring context\n");
+		return 0;
+	}
+
+	return le32_to_cpu(READ_ONCE(ring_ctx->rptr)) >> 2;
+}
+
+/**
+ * nve_v0_5_ring_get_wptr - get ring write pointer
+ *
+ * @ring: amdgpu_ring pointer
+ *
+ * Returns the current hardware ring write pointer
+ */
+static uint64_t nve_v0_5_ring_get_wptr(struct amdgpu_ring *ring)
+{
+	/* Ring wptr is 32-bit; set_wptr writes the low dword only. */
+	return READ_ONCE(*ring->wptr_cpu_addr);
+}
+
+static void nve_v0_5_ring_doorbell(struct amdgpu_device *adev, uint32_t inst,
+				   struct nve_sched_cmd_ring_ctx *ring_ctx)
+{
+	struct amdgpu_nve_inst *vinst = &adev->nve.inst[inst];
+	uint32_t fw_off = le32_to_cpu(READ_ONCE(ring_ctx->enable_doorbell_offset));
+	uint32_t mask = le32_to_cpu(READ_ONCE(ring_ctx->enable_doorbell_mask));
+	uint32_t off, val;
+
+	if (!fw_off || !mask)
+		return;
+
+	off = (fw_off - NVE_FW_DOORBELL_SET_BASE) >> 2;
+	if (off >= NVE_DOORBELL_REGISTERS) {
+		dev_err_once(adev->dev, "NVE: bad doorbell offset 0x%x\n", fw_off);
+		return;
+	}
+
+	guard(mutex)(&vinst->doorbell_lock);
+	/* No register access while NVE is off; the job times out and the reset retries. */
+	if (READ_ONCE(vinst->cur_state) != AMD_PG_STATE_UNGATE)
+		return;
+
+	val = RREG32_SOC15_OFFSET(NVE, inst, mmNVE_SCHED_DOORBELL_SET, off);
+	WREG32_SOC15_OFFSET(NVE, inst, mmNVE_SCHED_DOORBELL_SET, off,
+			    val | mask);
+}
+
+/**
+ * nve_v0_5_ring_set_wptr - set ring write pointer
+ *
+ * @ring: amdgpu_ring pointer
+ *
+ * Commits the ring write pointer to the hardware
+ */
+static void nve_v0_5_ring_set_wptr(struct amdgpu_ring *ring)
+{
+	struct nve_sched_cmd_ring_ctx *ring_ctx;
+
+	ring_ctx = nve_v0_5_get_ring_ctx(ring);
+	if (!ring_ctx) {
+		dev_err(ring->adev->dev, "failed to get ring context\n");
+		return;
+	}
+
+	*ring->wptr_cpu_addr = lower_32_bits(ring->wptr);
+	WRITE_ONCE(ring_ctx->wptr, cpu_to_le32(lower_32_bits(ring->wptr << 2)));
+
+	nve_flush_ctx(ring->adev);
+	nve_v0_5_ring_doorbell(ring->adev, ring->me, ring_ctx);
+}
+
+static void nve_v0_5_close_frame(struct amdgpu_ring *ring)
+{
+	struct amdgpu_nve_inst *vinst = &ring->adev->nve.inst[ring->me];
+	enum nve_queue_type qtype = amdgpu_nve_get_queue_type(ring->funcs->type);
+	uint32_t mask = ring->funcs->align_mask;
+	uint64_t start_wptr;
+	uint32_t total_dw;
+
+	NVE_RB_WRITE_HDR(ring, END);
+
+	if (qtype == NVE_QUEUE_TYPE__MAX)
+		return;
+
+	start_wptr = vinst->rb_frame_start_wptr[qtype];
+	total_dw = amdgpu_ring_get_dw_distance(ring, start_wptr, ring->wptr);
+	WARN_ON_ONCE(total_dw > NVE_RB_ALIGN_DW);
+	total_dw = ALIGN(total_dw, mask + 1);
+	ring->ring[(start_wptr + 3) & ring->buf_mask] = total_dw;
+}
+
+static void nve_v0_5_pad_frame(struct amdgpu_ring *ring)
+{
+	uint32_t mask = ring->funcs->align_mask;
+	uint32_t count;
+
+	count = (mask + 1 - (ring->wptr & mask)) & mask;
+	if (count)
+		amdgpu_ring_insert_nop(ring, count);
+}
+
+static void nve_v0_5_ring_ib_begin(struct amdgpu_ring *ring,
+				   unsigned int vmid)
+{
+	struct amdgpu_nve_inst *vinst = &ring->adev->nve.inst[ring->me];
+	enum nve_queue_type qtype = amdgpu_nve_get_queue_type(ring->funcs->type);
+	uint32_t config;
+
+	config = (vmid & NVE_RB_CFG_IB_VMID__MASK) <<
+		 NVE_RB_CFG_IB_VMID__SHIFT;
+
+	if (qtype != NVE_QUEUE_TYPE__MAX)
+		vinst->rb_frame_start_wptr[qtype] = ring->wptr;
+
+	NVE_RB_WRITE_HDR(ring, START);
+	amdgpu_ring_write(ring, config);
+	amdgpu_ring_write(ring, 0);
+}
+
+/**
+ * nve_v0_5_ring_emit_ib - emit an indirect buffer packet
+ *
+ * @ring: amdgpu_ring pointer
+ * @job: job to retrieve vmid from
+ * @ib: indirect buffer to execute
+ * @flags: unused
+ *
+ * Write ring commands to execute the indirect buffer
+ */
+static void nve_v0_5_ring_emit_ib(struct amdgpu_ring *ring,
+				  struct amdgpu_job *job,
+				  struct amdgpu_ib *ib,
+				  uint32_t flags)
+{
+#if NVE_SUPPORTS_TS
+	uint64_t ts = ktime_get_raw_ns();
+
+	NVE_RB_WRITE_HDR(ring, TS);
+	amdgpu_ring_write(ring, upper_32_bits(ts));
+	amdgpu_ring_write(ring, lower_32_bits(ts));
+#endif
+
+	NVE_RB_WRITE_HDR(ring, IB);
+	amdgpu_ring_write(ring, lower_32_bits(ib->gpu_addr));
+	amdgpu_ring_write(ring, upper_32_bits(ib->gpu_addr));
+	amdgpu_ring_write(ring, ib->length_dw);
+}
+
+static void nve_v0_5_ring_emit_vm_flush(struct amdgpu_ring *ring,
+					unsigned int vmid, uint64_t pd_addr)
+{
+	struct amdgpu_nve_inst *vinst = &ring->adev->nve.inst[ring->me];
+	enum nve_queue_type q = ring - vinst->ring;
+
+	if (!amdgpu_fence_count_emitted(ring))
+		vinst->vm_flush_vmids[q] = 0;
+	vinst->vm_flush_vmids[q] |= BIT(vmid);
+
+	NVE_RB_WRITE_HDR(ring, VM_INVALIDATE);
+	amdgpu_ring_write(ring, vmid);
+	amdgpu_ring_write(ring, lower_32_bits(pd_addr));
+	amdgpu_ring_write(ring, upper_32_bits(pd_addr));
+	amdgpu_ring_write(ring, 0);
+	amdgpu_ring_write(ring, 0);
+	amdgpu_ring_write(ring, 0xFFFFFFFF);
+	amdgpu_ring_write(ring, 0xFFFFFFFF);
+}
+
+static void nve_v0_5_ring_emit_hdp_flush(struct amdgpu_ring *ring)
+{
+	NVE_RB_WRITE_HDR(ring, HDP_FLUSH);
+}
+
+static void nve_v0_5_ring_ib_end(struct amdgpu_ring *ring)
+{
+	nve_v0_5_close_frame(ring);
+	nve_v0_5_pad_frame(ring);
+}
+
+/**
+ * nve_v0_5_ring_emit_fence - emit a fence write and a trap interrupt
+ *
+ * @ring: amdgpu_ring pointer
+ * @addr: address
+ * @seq: sequence number
+ * @flags: fence related flags
+ */
+static void nve_v0_5_ring_emit_fence(struct amdgpu_ring *ring, uint64_t addr,
+				     uint64_t seq, unsigned int flags)
+{
+	NVE_RB_WRITE_HDR(ring, FENCE);
+	amdgpu_ring_write(ring, lower_32_bits(addr));
+	amdgpu_ring_write(ring, upper_32_bits(addr));
+	amdgpu_ring_write(ring, lower_32_bits(seq));
+	NVE_RB_WRITE_HDR(ring, TRAP);
+}
+
+/* One instance; the queue type is in src_data[0][31:28]. */
+static int nve_v0_5_ih_decode(struct amdgpu_device *adev, struct amdgpu_iv_entry *entry,
+			      int *inst, enum nve_queue_type *qtype)
+{
+	uint32_t raw = (entry->src_data[0] >> 28) & 0xf;
+
+	*inst = 0;
+	*qtype = amdgpu_nve_ih_to_queue_type(raw);
+	if (*qtype >= NVE_QUEUE_TYPE__MAX) {
+		drm_err_ratelimited(adev_to_drm(adev),
+				    "IH: NVE TRAP unknown queue_type=%u\n", raw);
+		return -EINVAL;
+	}
+
+	return nve_v0_5_queue_active(*qtype) ? 0 : -ENOENT;
+}
+
+static int nve_v0_5_validate_queue(struct amdgpu_ring *ring)
+{
+	if (!ring->funcs->test_ib)
+		return 0;
+
+	return ring->funcs->test_ib(ring,
+				    msecs_to_jiffies(NVE_IB_TEST_TIMEOUT_MS));
+}
+
+static int nve_v0_5_reset_instance(struct amdgpu_nve_inst *vinst,
+				   struct amdgpu_fence *timedout_fence)
+{
+	struct dma_fence *guilty = timedout_fence ? &timedout_fence->base : NULL;
+	struct amdgpu_device *adev = vinst->adev;
+	int r, j;
+
+	/* Before reset_mutex: a run-job worker can wait for it in begin_use. */
+	for (j = 0; j < NVE_QUEUE_TYPE__MAX; j++) {
+		if (nve_v0_5_queue_active(j))
+			drm_sched_wqueue_stop(&vinst->ring[j].sched);
+	}
+
+	mutex_lock(&vinst->reset_mutex);
+
+	/* Jobs that bypass the schedulers wait on reset_mutex until the queues are back. */
+	WRITE_ONCE(vinst->gated, true);
+	scoped_guard(mutex, &vinst->doorbell_lock)
+		WRITE_ONCE(vinst->cur_state, AMD_PG_STATE_GATE);
+
+	r = amdgpu_nve_pg_power_switch_off(vinst, AMD_NVE_SLICE_ALL);
+	if (r) {
+		dev_err(adev->dev, "reset: power off failed (%d)\n", r);
+		goto unlock;
+	}
+
+	r = nve_v0_5_cold_init(vinst);
+	if (r) {
+		dev_err(adev->dev, "reset: image reload failed (%d)\n", r);
+		goto unlock;
+	}
+
+	r = nve_v0_5_start(vinst, NVE_V0_5_ACTIVE_QUEUES);
+	if (r) {
+		dev_err(adev->dev, "reset: cold init failed (%d)\n", r);
+		goto unlock;
+	}
+
+	/* Queues are wiped: fail stale fences before the fast path opens. */
+	for (j = 0; j < NVE_QUEUE_TYPE__MAX; j++) {
+		if (nve_v0_5_queue_active(j))
+			amdgpu_fence_driver_force_completion(&vinst->ring[j], guilty);
+	}
+
+	/* The queue tests below go through begin_use: take its fast path. */
+	WRITE_ONCE(vinst->cur_state, AMD_PG_STATE_UNGATE);
+	/* Pairs with smp_load_acquire() of ->gated. */
+	smp_store_release(&vinst->gated, false);
+
+	for (j = 0; j < NVE_QUEUE_TYPE__MAX; j++) {
+		/* Skip rings that failed their boot IB test. */
+		if (!nve_v0_5_queue_active(j) || !vinst->ring[j].sched.ready)
+			continue;
+		r = nve_v0_5_validate_queue(&vinst->ring[j]);
+		if (r) {
+			dev_err(adev->dev, "reset: queue %d validation failed (%d)\n",
+				j, r);
+			goto unlock;
+		}
+	}
+
+unlock:
+	if (!r) {
+		for (j = 0; j < NVE_QUEUE_TYPE__MAX; j++) {
+			if (nve_v0_5_queue_active(j))
+				drm_sched_wqueue_start(&vinst->ring[j].sched);
+		}
+	} else {
+		dev_err(adev->dev,
+			"instance[%d] reset failed (%d); leaving rings stopped for upper-layer escalation\n",
+			vinst->inst, r);
+		WRITE_ONCE(vinst->gated, true);
+		scoped_guard(mutex, &vinst->doorbell_lock)
+			WRITE_ONCE(vinst->cur_state, AMD_PG_STATE_GATE);
+		/* Force power off so cur_state is truthful after a failed start. */
+		nve_v0_5_abort_start(vinst);
+	}
+
+	mutex_unlock(&vinst->reset_mutex);
+	return r;
+}
+
+static int nve_v0_5_reset_queue(struct amdgpu_nve_inst *vinst,
+				enum nve_queue_type q,
+				struct amdgpu_fence *timedout_fence)
+{
+	struct dma_fence *guilty = timedout_fence ? &timedout_fence->base : NULL;
+	struct amdgpu_ring *ring = &vinst->ring[q];
+	int r;
+
+	guard(mutex)(&vinst->reset_mutex);
+
+	if (READ_ONCE(vinst->gated) || vinst->cur_state != AMD_PG_STATE_UNGATE ||
+	    !(vinst->queues_up & BIT(q)) ||
+	    (nve_queue_to_slices(q) & ~READ_ONCE(vinst->adev->nve.pg.slices)))
+		return -ENODEV;
+
+	/* New jobs on @q wait in begin_use until the queue is back. */
+	WRITE_ONCE(vinst->queues_up, vinst->queues_up & ~BIT(q));
+	r = nve_reset_engine(vinst, amdgpu_nve_queue_info[q].reset_target);
+	if (r)
+		return r;
+
+	r = nve_v0_5_remove_queue(vinst, q);
+	if (r)
+		return r;
+
+	nve_v0_5_init_ring_ctx(vinst, q);
+	r = nve_add_queue(vinst, q, 0);
+	if (r)
+		return r;
+
+	nve_v0_5_drop_pending(vinst, q);
+	amdgpu_fence_driver_force_completion(ring, guilty);
+	WRITE_ONCE(vinst->queues_up, vinst->queues_up | BIT(q));
+
+	return nve_v0_5_validate_queue(ring);
+}
+
+/* Set sched.ready to @ready on the active rings of @vinst. */
+static void nve_v0_5_set_rings_ready(struct amdgpu_nve_inst *vinst, bool ready)
+{
+	for (int j = 0; j < NVE_QUEUE_TYPE__MAX; ++j) {
+		if (nve_v0_5_queue_active(j))
+			vinst->ring[j].sched.ready = ready;
+	}
+}
+
+/**
+ * nve_v0_5_hw_init - start NVE block
+ *
+ * @ip_block: Pointer to the amdgpu_ip_block for this hw instance.
+ *
+ * Initialize the hardware and mark the active rings ready
+ */
+static int nve_v0_5_hw_init(struct amdgpu_ip_block *ip_block)
+{
+	struct amdgpu_device *adev = ip_block->adev;
+	int i, r;
+
+	for (i = 0; i < adev->nve.num_inst; ++i) {
+		struct amdgpu_nve_inst *vinst = &adev->nve.inst[i];
+
+		guard(mutex)(&vinst->reset_mutex);
+		r = nve_v0_5_start(vinst, NVE_V0_5_ACTIVE_QUEUES);
+		if (r) {
+			dev_err(adev->dev, "nve_v0_5_start failed for inst[%d] (%d)\n", i, r);
+			nve_v0_5_abort_start(vinst);
+			/* Start failed: report no rings and fail new jobs. */
+			for (int k = i; k < adev->nve.num_inst; k++)
+				nve_v0_5_set_rings_ready(&adev->nve.inst[k],
+							 false);
+			return r;
+		}
+
+		WRITE_ONCE(vinst->cur_state, AMD_PG_STATE_UNGATE);
+		/* Pairs with smp_load_acquire() of ->gated. */
+		smp_store_release(&vinst->gated, false);
+		/* No ring test: the IB tests cover the queues. */
+		nve_v0_5_set_rings_ready(vinst, true);
+
+		for (int j = 0; j < NVE_QUEUE_TYPE__MAX; ++j)
+			WRITE_ONCE(vinst->last_used[j], jiffies - AMDGPU_NVE_GATE_DELAY);
+	}
+
+	return 0;
+}
+
+static int nve_v0_5_late_init(struct amdgpu_ip_block *ip_block)
+{
+	struct amdgpu_device *adev = ip_block->adev;
+
+	for (int i = 0; i < adev->nve.num_inst; ++i)
+		mod_delayed_work(system_percpu_wq, &adev->nve.inst[i].idle_work,
+				 AMDGPU_NVE_GATE_DELAY);
+
+	return 0;
+}
+
+/* Stop and gate every instance; sched.ready is not changed. */
+static int nve_v0_5_stop_all(struct amdgpu_device *adev)
+{
+	int i, r, ret = 0;
+
+	for (i = 0; i < adev->nve.num_inst; ++i) {
+		struct amdgpu_nve_inst *vinst = &adev->nve.inst[i];
+
+		amdgpu_nve_cancel_idle_work(vinst);
+		guard(mutex)(&vinst->reset_mutex);
+
+		/* The stop commands run with every clock on. */
+		if (vinst->subsys_up) {
+			r = amdgpu_nve_pg_power_switch_on(vinst, AMD_NVE_SLICE_ALL);
+			if (r) {
+				dev_err(adev->dev, "NVE[%d]: clock on before stop failed (%d)\n",
+					vinst->inst, r);
+				ret = ret ?: r;
+			}
+		}
+
+		r = nve_v0_5_full_gate(vinst);
+		if (r && !ret)
+			ret = r;
+		/* A late idle work then has nothing to do; hw_init sets it again. */
+		WRITE_ONCE(vinst->gated, true);
+	}
+
+	return ret;
+}
+
+/**
+ * nve_v0_5_hw_fini - stop the NVE block
+ *
+ * @ip_block: Pointer to the amdgpu_ip_block for this hw instance.
+ *
+ * Fail late jobs, then stop the NVE block and leave it gated.
+ */
+static int nve_v0_5_hw_fini(struct amdgpu_ip_block *ip_block)
+{
+	struct amdgpu_device *adev = ip_block->adev;
+
+	for (int i = 0; i < adev->nve.num_inst; ++i) {
+		struct amdgpu_nve_inst *vinst = &adev->nve.inst[i];
+
+		/* Before the stop: a late job must fail, not wake NVE. */
+		scoped_guard(mutex, &vinst->reset_mutex)
+			nve_v0_5_set_rings_ready(vinst, false);
+
+		/* Flush a run_job that saw the ring ready. */
+		for (int j = 0; j < NVE_QUEUE_TYPE__MAX; ++j) {
+			struct drm_gpu_scheduler *sched = &vinst->ring[j].sched;
+
+			if (!nve_v0_5_queue_active(j) || !sched->ops)
+				continue;
+			drm_sched_wqueue_stop(sched);
+			drm_sched_wqueue_start(sched);
+		}
+	}
+
+	return nve_v0_5_stop_all(adev);
+}
+
+/**
+ * nve_v0_5_suspend - suspend NVE block
+ *
+ * @ip_block: Pointer to the amdgpu_ip_block for this hw instance.
+ *
+ * Stop and suspend the NVE block. sched.ready is kept, so HW_IP_INFO
+ * still reports the rings during a GPU reset or a suspend.
+ */
+static int nve_v0_5_suspend(struct amdgpu_ip_block *ip_block)
+{
+	struct amdgpu_device *adev = ip_block->adev;
+	int r, i;
+
+	/* Do not fail suspend or a GPU reset on a stop error. */
+	r = nve_v0_5_stop_all(adev);
+	if (r)
+		dev_warn(adev->dev, "NVE: stop failed (%d), left gated\n", r);
+
+	for (i = 0; i < adev->nve.num_inst; i++) {
+		r = amdgpu_nve_suspend(ip_block->adev, i);
+		if (r)
+			return r;
+	}
+
+	return 0;
+}
+
+/**
+ * nve_v0_5_resume - resume NVE block
+ *
+ * @ip_block: Pointer to the amdgpu_ip_block for this hw instance.
+ *
+ * Resume firmware and hw init NVE block
+ */
+static int nve_v0_5_resume(struct amdgpu_ip_block *ip_block)
+{
+	struct amdgpu_device *adev = ip_block->adev;
+	int r, i;
+
+	/* The SMU resets the slice state on a non-S0ix resume. */
+	if (!adev->in_s0ix) {
+		guard(mutex)(&adev->nve.pg.lock);
+
+		WRITE_ONCE(adev->nve.pg.slices, 0);
+	}
+
+	for (i = 0; i < adev->nve.num_inst; i++) {
+		scoped_guard(mutex, &adev->nve.inst[i].reset_mutex)
+			r = nve_v0_5_cold_init(&adev->nve.inst[i]);
+		if (r) {
+			for (int k = 0; k < adev->nve.num_inst; k++)
+				nve_v0_5_set_rings_ready(&adev->nve.inst[k],
+							 false);
+			return r;
+		}
+	}
+
+	return nve_v0_5_hw_init(ip_block);
+}
+
+static int nve_v0_5_dss_build_msg(struct amdgpu_ring *ring,
+				   struct amdgpu_ib *ib,
+				   struct amdgpu_job **job,
+				   uint64_t ctx_gpu_addr,
+				   uint32_t msg_type, uint32_t codec,
+				   uint32_t handle,
+				   uint32_t width, uint32_t height)
+{
+	struct amdgpu_device *adev = ring->adev;
+	struct amdgpu_nve_reg *internal = &adev->nve.inst[ring->me].internal;
+	struct amdgpu_job *msg_job;
+	uint64_t addr;
+	__le32 *msg, *ptr;
+	uint32_t pad_dw;
+	int r;
+
+	memset(ib, 0, sizeof(*ib));
+	r = amdgpu_ib_get(adev, NULL, AMDGPU_GPU_PAGE_SIZE * 3,
+			  AMDGPU_IB_POOL_DIRECT, ib);
+	if (r)
+		return r;
+
+	r = amdgpu_job_alloc_with_ib(adev, NULL, NULL,
+				     256, AMDGPU_IB_POOL_DIRECT,
+				     AMDGPU_KERNEL_JOB_ID_NVE_RING_TEST, &msg_job);
+	if (r) {
+		amdgpu_ib_free(ib, NULL);
+		return r;
+	}
+
+	BUILD_BUG_ON(AMDGPU_GPU_PAGE_SIZE * 3 <
+		     AMDGPU_GPU_PAGE_SIZE + NVE_DSS_MSG_BYTES);
+
+	/* DSS contract: msg buffer must sit at a page-aligned VA. */
+	addr = AMDGPU_GPU_PAGE_ALIGN(ib->gpu_addr);
+	pad_dw = (addr - ib->gpu_addr) >> 2;
+	msg = (__le32 *)ib->ptr + pad_dw;
+	memset(msg, 0, NVE_DSS_MSG_BYTES);
+	msg[0] = cpu_to_le32(NVE_DSS_MSG_BYTES);
+	msg[1] = cpu_to_le32(msg_type);		/* MSG_CREATE or MSG_DESTROY */
+	msg[2] = cpu_to_le32(handle);		/* stream_handle */
+	msg[4] = cpu_to_le32(codec);		/* stream_type */
+	msg[7] = cpu_to_le32(width);		/* width_in_samples */
+	msg[8] = cpu_to_le32(height);		/* height_in_samples */
+
+	ptr = (__le32 *)msg_job->ibs[0].ptr;
+
+	/* Bit 0 of CMD is CMD_SEND, so the buffer type starts at bit 1. */
+	/* session context buffer: {DATA0=addr_lo, DATA1=addr_hi, CMD=type} */
+	*ptr++ = cpu_to_le32(internal->data0);
+	*ptr++ = cpu_to_le32(lower_32_bits(ctx_gpu_addr));
+	*ptr++ = cpu_to_le32(internal->data1);
+	*ptr++ = cpu_to_le32(upper_32_bits(ctx_gpu_addr));
+	*ptr++ = cpu_to_le32(internal->cmd);
+	*ptr++ = cpu_to_le32(NVE_IB_SESSION_CONTEXT_BUFFER << 1);
+
+	/* message buffer: {DATA0=addr_lo, DATA1=addr_hi, CMD=type} */
+	*ptr++ = cpu_to_le32(internal->data0);
+	*ptr++ = cpu_to_le32(lower_32_bits(addr));
+	*ptr++ = cpu_to_le32(internal->data1);
+	*ptr++ = cpu_to_le32(upper_32_bits(addr));
+	*ptr++ = cpu_to_le32(internal->cmd);
+	*ptr++ = cpu_to_le32(NVE_IB_MSG_BUFFER << 1);
+
+	msg_job->ibs[0].length_dw = ptr - (__le32 *)msg_job->ibs[0].ptr;
+	*job = msg_job;
+
+	return 0;
+}
+
+static int nve_v0_5_dss_submit_msg(struct amdgpu_ring *ring,
+				    struct amdgpu_ib *ib_msg,
+				    struct amdgpu_job *job,
+				    struct dma_fence **fence)
+{
+	struct dma_fence *f = NULL;
+	int r;
+
+	r = amdgpu_job_submit_direct(job, ring, &f);
+	if (r)
+		amdgpu_job_free(job);
+
+	amdgpu_ib_free(ib_msg, f);
+	*fence = f;
+
+	return r;
+}
+
+/**
+ * nve_v0_5_dss_ring_test_ib - IB test for DSS queues (decode and JPEG)
+ *
+ * @ring: ring to test
+ * @timeout: timeout in jiffies
+ * @codec: codec type (NVE_CODEC_H264, NVE_CODEC_MJPEG, etc.)
+ */
+static int nve_v0_5_dss_ring_test_ib(struct amdgpu_ring *ring, long timeout,
+				      uint32_t codec)
+{
+	struct amdgpu_job *job, *destroy_job = NULL;
+	struct dma_fence *fence = NULL;
+	struct amdgpu_ib ib, destroy_ib, session_buf;
+	uint64_t ctx_gpu_addr;
+	int r;
+
+	memset(&session_buf, 0, sizeof(session_buf));
+	r = amdgpu_ib_get(ring->adev, NULL,
+			  AMDGPU_NVE_DEC_CONTEXT_BUF_SIZE,
+			  AMDGPU_IB_POOL_DIRECT, &session_buf);
+	if (r)
+		return r;
+
+	ctx_gpu_addr = session_buf.gpu_addr;
+
+	/* Build DESTROY first: no allocation may fail after CREATE. */
+	r = nve_v0_5_dss_build_msg(ring, &destroy_ib, &destroy_job,
+				   ctx_gpu_addr, NVE_MSG_DESTROY,
+				   codec, 0, 1920, 1080);
+	if (r)
+		goto error;
+
+	/* CREATE session */
+	r = nve_v0_5_dss_build_msg(ring, &ib, &job, ctx_gpu_addr,
+				   NVE_MSG_CREATE, codec, 0, 1920, 1080);
+	if (r)
+		goto error;
+
+	r = nve_v0_5_dss_submit_msg(ring, &ib, job, &fence);
+	if (r)
+		goto error;
+
+	r = dma_fence_wait_timeout(fence, false, timeout);
+	if (r == 0)
+		r = -ETIMEDOUT;
+	else if (r > 0)
+		r = 0;
+	/* On a timeout the DSS may still use session_buf. */
+	if (r)
+		goto error;
+	dma_fence_put(fence);
+	fence = NULL;
+
+	/* DESTROY session */
+	r = nve_v0_5_dss_submit_msg(ring, &destroy_ib, destroy_job, &fence);
+	destroy_job = NULL;
+	if (r)
+		goto error;
+
+	r = dma_fence_wait_timeout(fence, false, timeout);
+	if (r == 0)
+		r = -ETIMEDOUT;
+	else if (r > 0)
+		r = 0;
+
+error:
+	if (destroy_job) {
+		amdgpu_job_free(destroy_job);
+		amdgpu_ib_free(&destroy_ib, NULL);
+	}
+	amdgpu_ib_free(&session_buf, fence);
+	dma_fence_put(fence);
+	return r;
+}
+
+static int nve_v0_5_dec_ring_test_ib(struct amdgpu_ring *ring, long timeout)
+{
+	return nve_v0_5_dss_ring_test_ib(ring, timeout, NVE_CODEC_H264);
+}
+
+static int nve_v0_5_jpeg_ring_test_ib(struct amdgpu_ring *ring, long timeout)
+{
+	return nve_v0_5_dss_ring_test_ib(ring, timeout, NVE_CODEC_MJPEG);
+}
+
+/**
+ * nve_v0_5_enc_ring_test_ib - encoder ring IB test
+ *
+ * @ring: encoder ring to test
+ * @timeout: timeout in jiffies
+ */
+static int nve_v0_5_enc_ring_test_ib(struct amdgpu_ring *ring, long timeout)
+{
+	struct amdgpu_device *adev = ring->adev;
+	struct dma_fence *fence = NULL;
+	struct amdgpu_ib *ib;
+	struct amdgpu_ib sw_ctx_buf;
+	struct amdgpu_job *job;
+	uint64_t sw_ctx_addr;
+	__le32 *ptr;
+	int r;
+
+	/* Allocate SW context buffer (128KB, required by encoder FW) */
+	memset(&sw_ctx_buf, 0, sizeof(sw_ctx_buf));
+	r = amdgpu_ib_get(adev, NULL,
+			  AMDGPU_NVE_ENC_CONTEXT_BUF_SIZE,
+			  AMDGPU_IB_POOL_DIRECT, &sw_ctx_buf);
+	if (r)
+		return r;
+
+	sw_ctx_addr = sw_ctx_buf.gpu_addr;
+
+	r = amdgpu_job_alloc_with_ib(adev, NULL, NULL,
+				     256, AMDGPU_IB_POOL_DIRECT,
+				     AMDGPU_KERNEL_JOB_ID_NVE_RING_TEST, &job);
+	if (r)
+		goto err_free_ctx;
+
+	ib = &job->ibs[0];
+	ptr = (__le32 *)ib->ptr;
+
+	/* SESSION_PACKAGE: {size, type, sw_ctx_hi, sw_ctx_lo, version, fresh} */
+	*ptr++ = cpu_to_le32(24);
+	*ptr++ = cpu_to_le32(NVE_ENC_IB_PARAM__SESSION_PACKAGE);
+	*ptr++ = cpu_to_le32(upper_32_bits(sw_ctx_addr));
+	*ptr++ = cpu_to_le32(lower_32_bits(sw_ctx_addr));
+	*ptr++ = cpu_to_le32(NVE_ENC_IB_INTERFACE_VERSION);
+	*ptr++ = cpu_to_le32(1);	/* is_fresh_session */
+
+	/* TASK_INFO: {size, type, total_size, task_id, max_feedbacks} */
+	*ptr++ = cpu_to_le32(20);
+	*ptr++ = cpu_to_le32(NVE_ENC_IB_PARAM__TASK_INFO);
+	/* total_size: task_info(20) + session_init(36) */
+	*ptr++ = cpu_to_le32(20 + 36);
+	*ptr++ = cpu_to_le32(0);	/* task_id */
+	*ptr++ = cpu_to_le32(0);	/* allowed_max_num_feedbacks */
+
+	/* SESSION_INIT: {size, type, standard, w, h, chroma, depth, slice_out, slice_info} */
+	*ptr++ = cpu_to_le32(36);
+	*ptr++ = cpu_to_le32(NVE_ENC_IB_PARAM__SESSION_INIT);
+	*ptr++ = cpu_to_le32(NVE_ENC__ENCODE_STANDARD__H264);
+	*ptr++ = cpu_to_le32(128);	/* input_width */
+	*ptr++ = cpu_to_le32(128);	/* input_height */
+	*ptr++ = cpu_to_le32(NVE_ENC__CHROMA_SUBSAMPLING__420);
+	*ptr++ = cpu_to_le32(NVE_ENC__BIT_DEPTH__8);
+	*ptr++ = cpu_to_le32(0);	/* slice_output_enabled */
+	*ptr++ = cpu_to_le32(0);	/* slice_info_enabled */
+
+	ib->length_dw = ptr - (__le32 *)ib->ptr;
+
+	r = amdgpu_job_submit_direct(job, ring, &fence);
+	if (r)
+		goto err_free_job;
+
+	r = dma_fence_wait_timeout(fence, false, timeout);
+	if (r == 0)
+		r = -ETIMEDOUT;
+	else if (r > 0)
+		r = 0;
+
+	amdgpu_ib_free(&sw_ctx_buf, fence);
+	dma_fence_put(fence);
+	return r;
+
+err_free_job:
+	amdgpu_job_free(job);
+err_free_ctx:
+	amdgpu_ib_free(&sw_ctx_buf, NULL);
+	return r;
+}
+
+/**
+ * nve_v0_5_vpp_video_ring_test_ib - vpp ring test ib
+ * @ring: the specific amdgpu_ring of nve instance.
+ * @timeout: timeout value
+ * 0 on success, otherwise -ETIMEDOUT if it failed.
+ */
+static int nve_v0_5_vpp_video_ring_test_ib(struct amdgpu_ring *ring, long timeout)
+{
+	struct amdgpu_device *adev = ring->adev;
+	struct dma_fence *fence = NULL;
+	struct amdgpu_ib *ib;
+	struct amdgpu_job *job;
+	__le32 *ptr;
+	int r;
+
+	r = amdgpu_job_alloc_with_ib(adev, NULL, NULL,
+			      16, AMDGPU_IB_POOL_DIRECT,
+			      AMDGPU_KERNEL_JOB_ID_NVE_RING_TEST, &job);
+	if (r)
+		return r;
+
+	ib = &job->ibs[0];
+	ptr = (__le32 *)ib->ptr;
+
+	/*
+	 * Use an invalid VPP type to test the IB handling; VPP is
+	 * working if it still signals the fence.
+	 */
+	*ptr++ = cpu_to_le32(2 * 4); /* 2 dw */
+	*ptr++ = cpu_to_le32(NVE_VPP_INVALID_IB_TYPE);
+	ib->length_dw = ptr - (__le32 *)ib->ptr;
+
+	r = amdgpu_job_submit_direct(job, ring, &fence);
+	if (r)
+		goto error;
+
+	r = dma_fence_wait_timeout(fence, false, timeout);
+	if (r == 0)
+		r = -ETIMEDOUT;
+	else if (r > 0)
+		r = 0;
+	dma_fence_put(fence);
+
+	return r;
+error:
+	amdgpu_job_free(job);
+
+	return r;
+}
+
+#define NVE_V0_5_RING_FUNCS(_type, _test_ib) {				\
+	.type = (_type),						\
+	.align_mask = NVE_RB_ALIGN_MASK,				\
+	.nop = NVE_RB_CMD_NOP,						\
+	.no_user_fence = true,						\
+	.emit_frame_size = NVE_RB_EMIT_FRAME_SIZE,			\
+	.emit_ib_size = NVE_RB_EMIT_IB_DW,				\
+	.get_rptr = nve_v0_5_ring_get_rptr,				\
+	.get_wptr = nve_v0_5_ring_get_wptr,				\
+	.set_wptr = nve_v0_5_ring_set_wptr,				\
+	.emit_ib = nve_v0_5_ring_emit_ib,				\
+	.emit_fence = nve_v0_5_ring_emit_fence,				\
+	.emit_vm_flush = nve_v0_5_ring_emit_vm_flush,			\
+	.emit_hdp_flush = nve_v0_5_ring_emit_hdp_flush,			\
+	.test_ib = (_test_ib),						\
+	.insert_nop = amdgpu_ring_insert_nop,				\
+	.ib_begin = nve_v0_5_ring_ib_begin,				\
+	.ib_end = nve_v0_5_ring_ib_end,					\
+	.pad_ib = amdgpu_ring_generic_pad_ib,				\
+	.begin_use = amdgpu_nve_ring_begin_use,				\
+	.end_use = amdgpu_nve_ring_end_use,				\
+	.reset = amdgpu_nve_ring_reset,					\
+}
+
+static const struct amdgpu_ring_funcs nve_v0_5_ring_vm_funcs[NVE_QUEUE_TYPE__MAX] = {
+	[NVE_QUEUE_TYPE__DEC] =
+		NVE_V0_5_RING_FUNCS(AMDGPU_RING_TYPE_NVE_DEC, nve_v0_5_dec_ring_test_ib),
+	[NVE_QUEUE_TYPE__JPEG] =
+		NVE_V0_5_RING_FUNCS(AMDGPU_RING_TYPE_NVE_JPEG, nve_v0_5_jpeg_ring_test_ib),
+	[NVE_QUEUE_TYPE__ENC] =
+		NVE_V0_5_RING_FUNCS(AMDGPU_RING_TYPE_NVE_ENC, nve_v0_5_enc_ring_test_ib),
+	[NVE_QUEUE_TYPE__VPP_VIDEO] =
+		NVE_V0_5_RING_FUNCS(AMDGPU_RING_TYPE_NVE_VPP, nve_v0_5_vpp_video_ring_test_ib),
+	[NVE_QUEUE_TYPE__VPP_ML] = NVE_V0_5_RING_FUNCS(AMDGPU_RING_TYPE_NVE_VPP_ML, NULL),
+	[NVE_QUEUE_TYPE__AES_0] = NVE_V0_5_RING_FUNCS(AMDGPU_RING_TYPE_NVE_AES_0, NULL),
+	[NVE_QUEUE_TYPE__AES_1] = NVE_V0_5_RING_FUNCS(AMDGPU_RING_TYPE_NVE_AES_1, NULL),
+};
+
+/**
+ * nve_v0_5_set_ring_funcs - set ring functions
+ *
+ * @adev: amdgpu_device pointer
+ *
+ */
+static void nve_v0_5_set_ring_funcs(struct amdgpu_device *adev)
+{
+	unsigned int i, q;
+
+	for (q = 0; q < NVE_QUEUE_TYPE__MAX; ++q)
+		WARN_ON(nve_v0_5_ring_vm_funcs[q].type != amdgpu_nve_queue_info[q].ring_type);
+
+	for (i = 0; i < adev->nve.num_inst; ++i) {
+		for (q = 0; q < NVE_QUEUE_TYPE__MAX; ++q) {
+			struct amdgpu_ring *ring;
+
+			if (!nve_v0_5_queue_active(q))
+				continue;
+
+			ring = &adev->nve.inst[i].ring[q];
+			ring->funcs = &nve_v0_5_ring_vm_funcs[q];
+			ring->me = i;
+		}
+	}
+}
+
+static int nve_v0_5_early_fini(struct amdgpu_ip_block *ip_block)
+{
+	struct amdgpu_device *adev = ip_block->adev;
+	int i;
+
+	/* sw_fini releases it once sw_init has run. */
+	if (!ip_block->status.sw) {
+		amdgpu_ucode_release(&adev->nve.fw);
+		return 0;
+	}
+
+	/* hw_fini may not wait while a peer in the reset domain resets. */
+	for (i = 0; i < adev->nve.num_inst; i++)
+		cancel_delayed_work_sync(&adev->nve.inst[i].idle_work);
+
+	return 0;
+}
+
+static const struct amd_ip_funcs nve_v0_5_ip_funcs = {
+	.name = "nve_v0_5",
+	.early_init = nve_v0_5_early_init,
+	.early_fini = nve_v0_5_early_fini,
+	.sw_init = nve_v0_5_sw_init,
+	.sw_fini = nve_v0_5_sw_fini,
+	.hw_init = nve_v0_5_hw_init,
+	.late_init = nve_v0_5_late_init,
+	.hw_fini = nve_v0_5_hw_fini,
+	.suspend = nve_v0_5_suspend,
+	.resume = nve_v0_5_resume,
+};
+
+const struct amdgpu_ip_block_version nve_v0_5_0_ip_block = {
+	.type = AMD_IP_BLOCK_TYPE_NVE,
+	.major = 0,
+	.minor = 5,
+	.rev = 0,
+	.funcs = &nve_v0_5_ip_funcs,
+};
+
+const struct amdgpu_ip_block_version nve_v0_5_1_ip_block = {
+	.type = AMD_IP_BLOCK_TYPE_NVE,
+	.major = 0,
+	.minor = 5,
+	.rev = 1,
+	.funcs = &nve_v0_5_ip_funcs,
+};
diff --git a/drivers/gpu/drm/amd/amdgpu/nve_v0_5.h b/drivers/gpu/drm/amd/amdgpu/nve_v0_5.h
new file mode 100644
index 000000000000..af834a2b2b42
--- /dev/null
+++ b/drivers/gpu/drm/amd/amdgpu/nve_v0_5.h
@@ -0,0 +1,31 @@
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ * All Rights Reserved.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+
+#ifndef __NVE_V0_5_H__
+#define __NVE_V0_5_H__
+
+extern const struct amdgpu_ip_block_version nve_v0_5_0_ip_block;
+extern const struct amdgpu_ip_block_version nve_v0_5_1_ip_block;
+
+#endif /* __NVE_V0_5_H__ */
diff --git a/drivers/gpu/drm/amd/amdgpu/nve_v0_5_fw_if.h b/drivers/gpu/drm/amd/amdgpu/nve_v0_5_fw_if.h
new file mode 100644
index 000000000000..454de89e5599
--- /dev/null
+++ b/drivers/gpu/drm/amd/amdgpu/nve_v0_5_fw_if.h
@@ -0,0 +1,219 @@
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ * All Rights Reserved.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+
+#ifndef __NVE_V0_5_FW_IF_H__
+#define __NVE_V0_5_FW_IF_H__
+
+#define NVE_RB_CMD_NOP			0x00
+#define NVE_RB_CMD_START		0x01
+#define NVE_RB_CMD_END			0x02
+#define NVE_RB_CMD_IB			0x03
+#define NVE_RB_CMD_FENCE		0x04
+#define NVE_RB_CMD_TRAP			0x05
+#define NVE_RB_CMD_PREEMPT_FENCE	0x06
+#define NVE_RB_CMD_WAIT_FOR_FENCE	0x07
+#define NVE_RB_CMD_SIGNAL_FENCE		0x08
+#define NVE_RB_CMD_UMD_FENCE		0x09
+#define NVE_RB_CMD_TS			0x0A
+#define NVE_RB_CMD_HDP_FLUSH		0x0B
+#define NVE_RB_CMD_VM_INVALIDATE	0x0C
+
+/* Scheduler command queue depth. */
+#define AMDGPU_NVE_SCHED_QUEUE_SIZE	8
+
+/* Scheduler command header bitfields. */
+#define NVE_CMD_HDR_TYPE__SHIFT		0
+#define NVE_CMD_HDR_MAJOR__SHIFT	8
+#define NVE_CMD_HDR_MINOR__SHIFT	16
+
+#define NVE_RB_CFG_HW_SCHEDULING__SHIFT		0
+#define NVE_RB_CFG_IB_VMID__SHIFT		1
+#define NVE_RB_CFG_IB_VMID__MASK		0xf
+#define NVE_RB_CFG_DRM_KEY_IDX__SHIFT		5
+#define NVE_RB_CFG_DRM_KEY_IDX__MASK		0xf
+#define NVE_RB_CFG_TMZ__SHIFT			9
+
+struct nve_cmd_buffer {
+	__le32 cookie;
+	__le32 stack_at_index;
+	__le32 code_at_index;
+	__le32 data_at_index;
+};
+
+struct nve_sched_cmd_hw_init {
+	uint8_t		ss_type;
+};
+
+struct nve_sched_cmd_enable_log {
+	__le32		log_addr_lo;
+	__le32		log_addr_hi;
+	uint8_t		ss_type;
+	uint8_t		wait_for_completion;
+};
+
+struct nve_sched_cmd_disable_log {
+	uint8_t		ss_type;
+};
+
+struct nve_sched_cmd_add_queue {
+	__le32		ctx_addr_lo;
+	__le32		ctx_addr_hi;
+	uint8_t		queue_type;
+	uint8_t		priority;
+};
+
+struct nve_sched_cmd_remove_queue {
+	__le32		ctx_addr_lo;
+	__le32		ctx_addr_hi;
+};
+
+struct nve_sched_cmd_reset_subsystem {
+	uint8_t		ss_type;
+};
+
+struct nve_sched_cmd_completion {
+	__le32		fence_addr_lo;
+	__le32		fence_addr_hi;
+	__le32		fence_value_lo;
+	__le32		fence_value_hi;
+};
+
+struct nve_sched_cmd_ring_ctx {
+	__le32		rptr;
+	__le32		wptr;
+	__le32		enable_doorbell_offset;	/* back-filled by scheduler */
+	__le32		enable_doorbell_mask;	/* back-filled by scheduler */
+	__le32		base_addr_lo;
+	__le32		base_addr_hi;
+	__le32		total_size_bytes;
+	__le32		block_size_bytes;	/* one frame slot */
+} __packed;
+
+struct nve_sched_cmd {
+	__le32				header;
+	union {
+		struct nve_sched_cmd_hw_init		hw_init;
+		struct nve_sched_cmd_enable_log		enable_log;
+		struct nve_sched_cmd_disable_log	disable_log;
+		struct nve_sched_cmd_add_queue		add_queue;
+		struct nve_sched_cmd_remove_queue	remove_queue;
+		struct nve_sched_cmd_reset_subsystem	reset_subsystem;
+	};
+	struct nve_sched_cmd_completion	completion;
+};
+
+/* Scheduler core registers. */
+#define mmNVE_SCHED_ERRINFO0			regsch0_misc_bcp_regs_errinfo0
+#define mmNVE_SCHED_ERRINFO0_BASE_IDX		regsch0_misc_bcp_regs_errinfo0_BASE_IDX
+#define mmNVE_SCHED_ERRINFO1			regsch0_misc_bcp_regs_errinfo1
+#define mmNVE_SCHED_ERRINFO1_BASE_IDX		regsch0_misc_bcp_regs_errinfo1_BASE_IDX
+
+/* Scheduler command queue mailbox registers. */
+#define mmNVE_SCHED_CMDQ_ENABLE			regsch0_misc_mb_regs_0_sw0
+#define mmNVE_SCHED_CMDQ_ENABLE_BASE_IDX	regsch0_misc_mb_regs_0_sw0_BASE_IDX
+#define mmNVE_SCHED_CMDQ_WPTR			regsch0_misc_mb_regs_0_sw1
+#define mmNVE_SCHED_CMDQ_WPTR_BASE_IDX		regsch0_misc_mb_regs_0_sw1_BASE_IDX
+#define mmNVE_SCHED_CMDQ_RPTR			regsch0_misc_mb_regs_0_sw2
+#define mmNVE_SCHED_CMDQ_RPTR_BASE_IDX		regsch0_misc_mb_regs_0_sw2_BASE_IDX
+#define mmNVE_SCHED_CMDQ_BASE_ADDR_LOW		regsch0_misc_mb_regs_0_sw3
+#define mmNVE_SCHED_CMDQ_BASE_ADDR_LOW_BASE_IDX	regsch0_misc_mb_regs_0_sw3_BASE_IDX
+#define mmNVE_SCHED_CMDQ_BASE_ADDR_HI		regsch0_misc_mb_regs_0_sw4
+#define mmNVE_SCHED_CMDQ_BASE_ADDR_HI_BASE_IDX	regsch0_misc_mb_regs_0_sw4_BASE_IDX
+#define mmNVE_SCHED_CMDQ_SIZE			regsch0_misc_mb_regs_0_sw5
+#define mmNVE_SCHED_CMDQ_SIZE_BASE_IDX		regsch0_misc_mb_regs_0_sw5_BASE_IDX
+#define mmNVE_SCHED_CMDQ_BLK_SIZE		regsch0_misc_mb_regs_0_sw6
+#define mmNVE_SCHED_CMDQ_BLK_SIZE_BASE_IDX	regsch0_misc_mb_regs_0_sw6_BASE_IDX
+#define mmNVE_SCHED_CMDQ_STATUS1		regsch0_misc_mb_regs_0_sw8
+#define mmNVE_SCHED_CMDQ_STATUS1_BASE_IDX	regsch0_misc_mb_regs_0_sw8_BASE_IDX
+#define mmNVE_SCHED_CMDQ_STATUS2		regsch0_misc_mb_regs_0_sw9
+#define mmNVE_SCHED_CMDQ_STATUS2_BASE_IDX	regsch0_misc_mb_regs_0_sw9_BASE_IDX
+
+/* Scheduler logging and status mailbox registers. */
+#define mmNVE_SCHED_LOG_CONFIG			regsch0_misc_mb_regs_1_sw0
+#define mmNVE_SCHED_LOG_CONFIG_BASE_IDX		regsch0_misc_mb_regs_1_sw0_BASE_IDX
+#define mmNVE_SCHED_LOG_LEVEL			regsch0_misc_mb_regs_1_sw1
+#define mmNVE_SCHED_LOG_LEVEL_BASE_IDX		regsch0_misc_mb_regs_1_sw1_BASE_IDX
+#define mmNVE_SCHED_LOG_STRUCT_ADDR_LO		regsch0_misc_mb_regs_1_sw2
+#define mmNVE_SCHED_LOG_STRUCT_ADDR_LO_BASE_IDX	regsch0_misc_mb_regs_1_sw2_BASE_IDX
+#define mmNVE_SCHED_LOG_STRUCT_ADDR_HI		regsch0_misc_mb_regs_1_sw3
+#define mmNVE_SCHED_LOG_STRUCT_ADDR_HI_BASE_IDX	regsch0_misc_mb_regs_1_sw3_BASE_IDX
+#define mmNVE_SCHED_LOG_CONFIG_STATUS		regsch0_misc_mb_regs_1_sw4
+#define mmNVE_SCHED_LOG_CONFIG_STATUS_BASE_IDX	regsch0_misc_mb_regs_1_sw4_BASE_IDX
+#define mmNVE_SCHED_SYS_STATUS1			regsch0_misc_mb_regs_1_sw8
+#define mmNVE_SCHED_SYS_STATUS1_BASE_IDX	regsch0_misc_mb_regs_1_sw8_BASE_IDX
+#define mmNVE_SCHED_SYS_STATUS2			regsch0_misc_mb_regs_1_sw9
+#define mmNVE_SCHED_SYS_STATUS2_BASE_IDX	regsch0_misc_mb_regs_1_sw9_BASE_IDX
+
+/* Scheduler doorbell registers. */
+#define mmNVE_SCHED_DOORBELL_SET		regsch0_misc_mb_regs_3_sw0
+#define mmNVE_SCHED_DOORBELL_SET_BASE_IDX	regsch0_misc_mb_regs_3_sw0_BASE_IDX
+
+/* Indirect register access helpers. */
+#define WREG32_NVE_SOC_INDIRECT_BYTE(byte_addr, val) \
+	amdgpu_device_indirect_wreg(adev, (byte_addr), (val))
+#define RREG32_NVE_SOC_INDIRECT_BYTE(byte_addr) \
+	amdgpu_device_indirect_rreg(adev, (byte_addr))
+
+/* Firmware post-load command buffer. */
+#define NVE_CMD_BUFFER_COOKIE			0x41545442 /* "ATTB" */
+#define NVE_AT_INDEX_STACK			11
+#define NVE_AT_INDEX_CODE			10
+#define NVE_AT_INDEX_DATA			9
+
+/* Doorbell layout. */
+#define NVE_DOORBELL_REGISTERS			4
+#define NVE_DOORBELL_REGISTER_STRIDE		4 /* bytes */
+#define NVE_MAX_DOORBELLS			128 /* 4 mailbox sets */
+#define NVE_DOORBELL_ADDED_OFFSET		0x33d88 /* host vs FW */
+
+/* Scheduler status bits. */
+#define NVE_LOG_CONFIG_READY			0x01
+#define NVE_LOG_CONFIG_DONE			0x02
+
+#define NVE_SYS_STATUS1_BOOT_COMPLETE		0x00000001
+#define NVE_SYS_STATUS1_FATAL_ERROR		0x80000000
+
+#define NVE_SCHED_CMDQ_STATUS1_READY		0x1
+#define NVE_SCHED_CMDQ_STATUS1_ILLEGAL_CMD	0x2
+#define NVE_SCHED_CMDQ_STATUS1_VERSION_MISMATCH	0x4
+#define NVE_SCHED_CMDQ_STATUS1_EXECUTION_FAILED	0x8
+
+#define NVE_SCHED_CMDQ_STATUS1_ERROR_MASK \
+	(NVE_SCHED_CMDQ_STATUS1_ILLEGAL_CMD | \
+	 NVE_SCHED_CMDQ_STATUS1_VERSION_MISMATCH | \
+	 NVE_SCHED_CMDQ_STATUS1_EXECUTION_FAILED)
+
+#define NVE_SCHED_CMDQ_STATUS2_BOOT_FAILED_OR_TIMEOUT	0x1
+#define NVE_SCHED_CMDQ_STATUS2_BOOT_CONFIG_FAILED	0x2
+#define NVE_SCHED_CMDQ_STATUS2_LOG_BUF_INIT_FAILED	0x4
+#define NVE_SCHED_CMDQ_STATUS2_INVALID_SUBSYSTEM	0x8
+#define NVE_SCHED_CMDQ_STATUS2_RESET_FAILED		0x10
+
+#define NVE_FATAL_ERR_CPU_ADDR_NOT_ALIGNED	0x1
+
+/* Firmware ABI version. */
+#define NVE_FIRMWARE_VERSION_MAJOR		3
+#define NVE_FIRMWARE_VERSION_MINOR		1
+
+#endif /* __NVE_V0_5_FW_IF_H__ */
diff --git a/drivers/gpu/drm/amd/include/amd_shared.h b/drivers/gpu/drm/amd/include/amd_shared.h
index db24bacb8e0e..617b1c12a9fc 100644
--- a/drivers/gpu/drm/amd/include/amd_shared.h
+++ b/drivers/gpu/drm/amd/include/amd_shared.h
@@ -91,6 +91,7 @@ enum amd_apu_flags {
 * @AMD_IP_BLOCK_TYPE_ISP: Image Signal Processor
 * @AMD_IP_BLOCK_TYPE_RAS: Reliability, Availability, Serviceability
 * @AMD_IP_BLOCK_TYPE_UALINK: Ultra Accelerator Link
+* @AMD_IP_BLOCK_TYPE_NVE: Neural Video Engine
 * @AMD_IP_BLOCK_TYPE_NUM: Total number of IP block types
 */
 enum amd_ip_block_type {
@@ -113,6 +114,7 @@ enum amd_ip_block_type {
 	AMD_IP_BLOCK_TYPE_ISP,
 	AMD_IP_BLOCK_TYPE_RAS,
 	AMD_IP_BLOCK_TYPE_UALINK,
+	AMD_IP_BLOCK_TYPE_NVE,
 	AMD_IP_BLOCK_TYPE_NUM,
 };
 
-- 
2.55.0.193.g27ea71069a

