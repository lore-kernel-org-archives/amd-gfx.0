Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20745606A329
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 18:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=p9frigG0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B1ECB10F02C;
	Thu, 17 Dec 2026 18:46:41 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010061.outbound.protection.outlook.com [52.101.61.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0497A1132FE;
 Thu, 17 Dec 2026 18:46:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=agihg5WMm0S7UPcxyXDwZkJYMFUeXeSUDehH9fTw1pZ3fOJMk7FRxvukejnoZCgfAHtVqsHDwdl7p0CE4VqNkGZuqwuCOKt50crUZBe/0exUmdMb/oLg83zG/xqlHOl33zTazRqoMZOjFgA4AR8DSmcxplBUYUbW5Cri24F9sbs4rVyP36lfzpdjzFiCA1vrvDVK/AuooTopzTSgutnu1WhS5ElN/bJFghV8Z1d7TsTcJSqaWE3VfFm5tRz16HdZROl2d5zI160IqkyT6/8slNb+Y4cBl/mzK1bgPGRYp3GghtJENd081dtqz2fHuSn+Hy4CkR2joOcBzdhxD8waag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZnZvzWwUnJOlEbRDJXgp565lQ2mBJOmolNY/UvyIDjc=;
 b=q7D91yeG3lGN6DNcFrW1pt0xtF6NE2eqFc6/UAFt2xiOtgcoFLUGEgUmmfVLYRLJZqZVCclItdfJK49SNJMh+8aG9ld8eMj4PTGXvkPYIJg5XmQodf5QLIjxnKrnAvoFWOAIOFyVFCfMlOZRWQVivQ9Q3NuqgZsZWAEifNLzWMrvt67svlOW8lZ4NK57FwzJRRZ1w6vi8WQIeYLCcirpbGtpMjl4Se+2dkMmUg3uq+o0Z9V/NI2LZx428rUxP82i9zPsyvl83lOvjRQ6WFvmNUEPvc+gmWOoomXCVBknmkzT9E63G1NxY9c2v4HkcP7Bx5JtwwMnZMM2mKYwlvX2kQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZnZvzWwUnJOlEbRDJXgp565lQ2mBJOmolNY/UvyIDjc=;
 b=p9frigG0V9T+ULM/EYZiNgBqsIPbZ3y3ezL7Ejg3dVlcEI2O5a/8UyVUbVMdW18FeXr90U5LSd9+CEKDu32gW/YFfSjtlXPTQN9bfgv007K0rakU8JuhsXTFzv/YpDRjVtb3swmxpVxFlh5FtdFYVSGUCyTqRzNFZFHGrHFH0Jw=
Received: from BYAPR08CA0012.namprd08.prod.outlook.com (2603:10b6:a03:117::31)
 by MN2PR12MB4240.namprd12.prod.outlook.com (2603:10b6:208:1d3::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 18:46:31 +0000
Received: from CO1PEPF00018865.namprd03.prod.outlook.com
 (2603:10b6:a03:117:cafe::67) by BYAPR08CA0012.outlook.office365.com
 (2603:10b6:a03:117::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 18:46:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CO1PEPF00018865.mail.protection.outlook.com (10.167.249.149) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:46:30 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 12:46:18 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Thu, 17 Dec
 2026 10:46:17 -0800
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 12:46:17 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <airlied@gmail.com>, <simona.vetter@ffwll.ch>
CC: Alex Deucher <alexander.deucher@amd.com>
Subject: [pull] amdgpu, amdkfd drm-fixes-7.4
Date: Thu, 17 Dec 2026 13:46:02 -0500
Message-ID: <20261217184602.771628-1-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018865:EE_|MN2PR12MB4240:EE_
X-MS-Office365-Filtering-Correlation-Id: 2f61a34d-fb95-49ff-e7e7-08df5c6e10c8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|1800799024|36860700016|23010399003|56012099006|11063799006|261009223027099003|13003099007|18002099003|261022105027099003|261102123227099003|261021123027099003|261026121527099003|261021121427099003|261026140227099003|261028144727099003|10067099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: SNHInhYkXn76Cql3DQmQZeWlNwayui3NpBxvoZM/6dAT1TCV9sOcOqWWZs1EY1ChDsxWvFAbMf/rmW9UAyUZmvezz5wP0r2TRayGozVLGflbUQ+UOb8cJ739VkdQTBhG59EBahzfEKmQU+vUaH5MTKRKrOnZqc3QJ27Fz9BzF06CTmoAd0QKr1YtoCjkKun0qQR8H3kUoWIWsQGqJG0fLovuTSXVUX2BmPiIH8xWBM3yCyvj3afE1BQ3Nxz/TCR+s+FEvLQzZ//GsE9Ki8/xasuWo/EqBuU0DyBAbO2uslHmlIBc0b/lp6vHC8oqQHoJvwSubSIDsMBbVNHRSoWXlkuHPYn65OxpaMvZDUHQPZl0i9hpAcOJ4oJH/+i7ASHBiCa23JecKknyme7fL0Wd6xKGrD47e5xwqxRvOQa/ESbizoIroFMyw3cdjuaVyvU4kfD3Ra43Lom+DOQDHY61arXTjf6fCs+fWQkjJcxo5OWRIKGdzHSxObhgd8mb4h+kZV8aPcBQuvv6ZYYGh0PdHPduaNZ7Qh9/HRxQ54MEETU5uPBSTNULMKpM6XiTTwjMoPwCWPquH+lgeAsM9jTQJ4o09ChAROAAcnZ2yIU/1jK1a8qyEBJHz2tboObHUYD/pju40eoToixHZ9bTlmEh4Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(1800799024)(36860700016)(23010399003)(56012099006)(11063799006)(261009223027099003)(13003099007)(18002099003)(261022105027099003)(261102123227099003)(261021123027099003)(261026121527099003)(261021121427099003)(261026140227099003)(261028144727099003)(10067099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: iVb4z2dPQH81JYRZDAVzLLV1crtWrHSUaZDnwDyGxjFRnpSQSpFfYZGpr81axTu6qKzxtUxxnM7czkbgNpeTeGF4ZBiyHrGqd086deDrg+uNxmtQ/tYceOmekbKJMb3B9OxCKr+pW9aJF4iwAwR36eXLtURj6K8RTnVmAonXLctu4rPKxjM+u8WCRzem8TRuiioMh5w6VV8Uq+VOywzypx5LaosRFsy5Y/Vr9phPgiGTegHbTyvvDwAhsVysJzXsl4n6G4JW3bCsfAnM7CA7RN9G/E4jMzJ6cGwWADEPMh8x1j+Mf7Jc+nm38RdNYz7wMrMe2mW70t1BCHJBiHSlJhyp/O8FFCtqfFs9Q+nr/+dKfGwKMvTcdYEcrsjjdG7Kymv+QhtOJBXinolSfFW53v9uoJM60WvDF2d8GjilhkBb8vs2WkqJsfmWjx+xm+zE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:46:30.6909 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f61a34d-fb95-49ff-e7e7-08df5c6e10c8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CO1PEPF00018865.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4240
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
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave, Simona,

Final fixes for 7.4.

The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/amdgpu/kernel.git tags/amd-drm-fixes-7.4-2026-12-17

for you to fetch changes up to ae2f68e630bd66053222e7b3400ceed79586b381:

  drm/amdgpu: clear ring backup pointer on init failure (2026-12-16 15:20:09 -0500)

----------------------------------------------------------------
amd-drm-fixes-7.4-2026-12-17:

amdgpu:
- UALink fixes
- Reset fixes
- hwmon power reporting fix
- Ctx stable pstate fix
- usrptr fix
- DP MST fixes
- DMCUB fix
- DCN 3.1.5 fix
- Mutex ordering fixes
- GC 11 pipe 1 fix
- GART cleanuo fix
- GC 12.1 fix
- MacbookPro16,1 fix
- RAS fix

amdkfd:
- Profiler fixes
- Fix firmware version reporting
- Fix MQD update flags
- execve() fixes
- APU memory reporting fixes
- GC 12 fixes

----------------------------------------------------------------
Alex Deucher (1):
      drm/amdgpu/gfx11: disable gfx pipe1 support

Andre Eikmeyer (1):
      drm/amd/pm: use the VBIOS trained UCLK levels on the MacBookPro16,1

Asad Kamal (1):
      drm/amd/pm: fix hwmon power1_input above 2147 W

Ce Sun (1):
      drm/amdgpu: skip ras error reset in gpu reset only when uniras is enabled

Deshui Guo (1):
      drm/amd/display: Add set_low_power_state for DCN315 clk_mgr

Frank Min (3):
      drm/amdgpu/gfx11: fix mutex unlock position for ucode loading
      drm/amdgpu/gfx12: fix mutex unlock position for ucode loading
      drm/amdgpu/gfx12.1: fix mutex unlock position for ucode loading

Jesse Zhang (3):
      drm/amdkfd: Report the full SDMA firmware version
      drm/amdkfd: Fix overlapping MQD update flags
      drm/amdkfd: Update the perfcount bit on existing GFX12 queues

Michael Chen (1):
      drm/amdgpu: send MES limit_single_process change on the scheduler pipe

Mukul Joshi (1):
      drm/amdgpu: reject UALink imports from peers outside the vPod

Pierre-Eric Pelloux-Prayer (3):
      drm/amdkfd: avoid NULL kfd_process_device in kfd_profiler_pmc
      drm/amdgpu: use pci_set_master in amdgpu_device_mode1_reset
      drm/amdgpu: always clear stable_pstate_ctx in amdgpu_ctx_fini

Priya Hosur (2):
      drm/amdkfd: bound APU available memory by host available memory
      drm/amdkfd: bound the APU GTT pool size by KFD's system memory limit

Suyuan Wang (1):
      drm/amdgpu: Unreserve the GART BO before freeing it on bind failure

Tom Chung (6):
      drm/amd/display: Count free MST time slots like DRM in increase_dsc_bpp()
      drm/amd/display: Offset the DSC fairness vars by link in the MST loops
      drm/amd/display: Bound the DMCUB tracebuffer debugfs by its window
      drm/amd/display: Compute FRL MST DSC bandwidth in 64 bits
      drm/amd/display: Give an unallocated MST payload no old time slots
      drm/amd/display: Take the bandwidth as u32 in kbps_to_peak_pbn

Tvrtko Ursulin (1):
      drm/amdgpu: Check correct field in amdgpu_ttm_tt_is_userptr()

William Palacek (1):
      drm/amdkfd: fix eviction of a secondary context used after execve()

Yinjie Yao (1):
      drm/amdgpu: clear ring backup pointer on init failure

Yongqiang Sun (1):
      drm/amdkfd: reject KFD fd inherited across execve

 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c         | 15 ++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h         | 10 ++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_fence.c   |  8 ++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c   | 24 ++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c            | 12 ++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c         |  4 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c           |  4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c            |  3 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c           |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c            |  2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c         | 21 +++++++
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c             | 23 ++------
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c             |  2 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c             |  2 +-
 drivers/gpu/drm/amd/amdgpu/mes_v12_1.c             |  2 +
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c           | 19 +++++--
 drivers/gpu/drm/amd/amdkfd/kfd_device.c            |  2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c   |  4 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c   |  4 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c   |  7 +++
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c    |  8 +--
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_vi.c    |  4 +-
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h              | 17 +++---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c           |  8 +++
 .../gpu/drm/amd/amdkfd/kfd_process_queue_manager.c |  2 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c  |  9 ++-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c  |  6 ++
 .../amd/display/amdgpu_dm/amdgpu_dm_mst_types.c    | 64 +++++++++++++---------
 .../amd/display/dc/clk_mgr/dcn315/dcn315_clk_mgr.c | 26 ++++++++-
 drivers/gpu/drm/amd/pm/amdgpu_pm.c                 | 31 +++++++----
 drivers/gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c    | 56 +++++++++++++++++++
 31 files changed, 300 insertions(+), 100 deletions(-)
