Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C8A1606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 05:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ltpbTpwe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E90AE10F107;
	Fri, 18 Dec 2026 05:16:36 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012039.outbound.protection.outlook.com [52.101.53.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C92E110F00C
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 05:16:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RGatuScI6nMDOCZlgBQztX9QIwOLnhfZCT5oSHPCDKueYLAgpZyMikARWFhr+wMI/mBHVV6y8MJJp2C5q1e48EKgvAnmawhJgVeO9Rm9KK7hOj8G+tg2gTbaMzvbrnSzOckM2kMNo6u4bi7wHpeqUPkrMC/OkJzYzDBw0HQhUlq2yVxCdF/MkqIdXMeB4sZXNNXmLwAC5uP0CI044W7wCA4m4tyEw2k3ue2+R8w0z21W46ybSv51Jso/FUs0Ae24IySZxFClqy3camQxSQr6h1IKZlBPqQwBXEgSk1pVjRFw6fCv3+tPF8GXqlp2kFM00mUPKbtySgSiD+SknJ3fTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nAessCXEylkeJJ5T49OkpiCcUb1qUC+4FBYk34JodPo=;
 b=jJ2MDysL8+UaDJzciqy6Ph10I4JF0aVbgBSSyg3UOesXRhLPbqBctgn4a0qHg/nwpjheznckxUU+J9qAMjgWxft89KzNqBhHdqSRJmgE1a02y9Wv5y9hjz+/lg/rRNbWB5I2bERfWAMABtKTO2XUknhI21dXSToD40dBhYj4yhipRcLYYPXSeU7cwzHwLVf8LcgdkIpdiuAvH8CgfXAL7MKSwkZUpAbsECg5sYYbI3oc7BKXobNyjeIsSoh4xZhr6K0yg3h/7K44mMoaqD61q+ARH27/QJoi3rLE4sDdZGBeuC8wxUWnzs/XpCL1o7XUmCwWOm/Npl+iGn97WNnzPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nAessCXEylkeJJ5T49OkpiCcUb1qUC+4FBYk34JodPo=;
 b=ltpbTpwetBbZzlAqF9Oz8mD/NjZL5Pj4mf+EmqEp3suF+5Bqr/mdUWgtKxbG36Jz6ZJK7fHRZ2gEr9JinO+xw3e1Ppfy5jwNalhrRQl2VJ2eqhBOm4kYMW7m9rpyA7nxbdK3QIXLKjC9rZx1CJq6RLbFTeumgjdbPSQSCZRmWhE=
Received: from BN9PR03CA0084.namprd03.prod.outlook.com (2603:10b6:408:fc::29)
 by MW4PR12MB7467.namprd12.prod.outlook.com (2603:10b6:303:212::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 05:16:23 +0000
Received: from BN2PEPF0000A98D.namprd04.prod.outlook.com
 (2603:10b6:408:fc:cafe::a4) by BN9PR03CA0084.outlook.office365.com
 (2603:10b6:408:fc::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 05:16:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN2PEPF0000A98D.mail.protection.outlook.com (10.167.248.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 05:16:22 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 23:16:21 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <Pratik.Vishwakarma@amd.com>, 
 <Lijo.Lazar@amd.com>
Subject: [PATCH v15 0/9] drm/amdgpu: add NVE v0.5 video engine support
Date: Fri, 18 Dec 2026 00:16:00 -0500
Message-ID: <20261218051609.2976483-1-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A98D:EE_|MW4PR12MB7467:EE_
X-MS-Office365-Filtering-Correlation-Id: 75e2422c-9af8-4def-2061-08df5cc60e45
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|376014|23010399003|36860700016|5023799004|11063799006|56012099006|7136999003|6133799003|261009223027099003|3023799007|13003099007|11062099010|18002099003|261026121527099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261022075727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: FL8uQbAORu3xexLfXNlqRKt8Bes5H2Qw9Tcnw1v70NGmEdsw7CHEtd+cZJ0ovXkPgRAxP7pl6mhf/80JRti5Xe6+wvCN8mbYVfvea1qyaiM2GsVYMIykdYQqif7gaVj22ifVCfPjpaDmtVjr0p7GC3ttJsw+XfuPVIc3+vBYcfAxC2FE077Xj89NxF7S518vnk9jG7abK0art+d1937y2ZfIQJ3COG9aPI85R5C15dDVKEXb60G5ckl5fjUBokGYV05cQlw+lCQzwfMVGYHT7ZcIw0K7MY2G/rH/xo0lLj3SLyG8SxZ72w9KvB/laok5EaHlmhfbKNN2kS/ETSm5iMf3kyAJ0CUDPY6P2RxNONKMAL02ub7AZG4ZzC7+M6tdM7tTKalMR1U3gddhB/Z2JJbV+TdEyqI1zRWtXSXjsfma0dcMCSARFiMvfUHg9bw2qhpqsj0NhrnCkIL2SdXBCTZXPjtD7R0jqc06mBumvvtT7cfmd3iy6wtN29cgrZPYsoURWJWxS/3uS/U9duW5Q+ToTpHhHZE1pwT8YLDNwrvro9xp7wLJt7pMfpiUn47kw0u7oABFcKV87TwAGfUyJX3zeAgrHCbiq2puPF9huBeDAfUBCy8lP9iQiQ/aH/mKMqHNLzOECbG7oCvR/a0Yhg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(376014)(23010399003)(36860700016)(5023799004)(11063799006)(56012099006)(7136999003)(6133799003)(261009223027099003)(3023799007)(13003099007)(11062099010)(18002099003)(261026121527099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261022075727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DeYLyJ5/ldTqIDj6vSp0v/1EPlTo9F6Q/rKQyJd1fOw8TF94rHe67Jp9TLD6KUVI6GGVeTaJ0xBpjL3vK0k0vfRQyPP4XW1uHJOJsowigYeeVBXemLKUV8pRygOeBM/c9yypyxxuVD7LaiZifhpiIsYTjE+K0T+hrFo8Ma0DNqrh7pgGSC8x1gn4pQKLjxYCYCHlp1CQGBtn/x1Z6E2tMveGA5szvNsoxvBmGvJvTlbzSM3yNBjlOU4HHJOwIArVeueeOVx2Leq7T3lewSk4Tl0SfCyAMlsgcQ4v6AQfdvn+up7JOQ4SYgeEBKHEp3ujgAa8ddSbSp5TbfcUuK2jzdX1QUDKvCIvLLRdOzKkSSMxjfHTCdtC228DmeznU9ayYnX7ApD8mX6DlBsksfuwHrf8cpVtNk56gL+TBmHHax15kb2Rd/eJgjxKB/tEHiyL
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 05:16:22.2161 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 75e2422c-9af8-4def-2061-08df5cc60e45
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A98D.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7467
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds driver support for the NVE v0.5 multimedia engine. It
covers IP discovery, the IP block with its decode, encode, JPEG and VPP
rings, firmware loading through PSP, the slice power and clock control
through SMU 15.0.5, and the INFO ioctl additions that report the NVE
firmware and hardware information to user mode.

The scheduler firmware runs on its own core. The driver sends commands
to it through a command queue, and the firmware picks up work from one
ring buffer per queue type. It signals completion with an interrupt that
carries the queue type. A hung queue is reset on its own first, and the
whole instance is reset if that fails.

The driver supports NVE 0.5.0 and 0.5.1. They differ in the firmware
file and in idle handling: 0.5.0 gates the clocks only, and 0.5.1 turns
the slices off through the SMU. This series adds the SMU support for
0.5.1 (SMU 15.0.5).

Patches:
  1-2  NVE slice power control and clock levels, SMU 15.0.5
  3    register headers, IH source IDs and PSP firmware types
  4    common layer, single-bundle firmware loading, HW IP and ring types
  5    ring ib_begin()/ib_end() callbacks
  6    NVE v0.5 IP block: start/stop, rings, IB tests, reset
  7    IP discovery
  8    queue types and context support
  9    firmware version, hardware info and video caps (INFO ioctl)

The Mesa userspace support will be posted after this kernel series.

Changes in v15:
- drop the v14 patch 1 (amdgpu_ctx_fini() skips the empty entity
  slots), from Christian's review of v13: the atomic add costs less
  than the branch that skips it. Patches 1-9 are the v14 patches
  2-10, with the v12 numbers again; the v13 and v14 notes below use
  the v14 numbers
- patch 6: drop the v14 VMID tracking and the v12 -ECANCELED mark of
  the cleared ring. The jobs of a queue complete before the queue is
  removed: the idle gate needs an idle queue, suspend waits for the
  fences first, and the queue and instance resets complete the old
  fences. After a reset, the core flushes all VMIDs again

Changes in v14:
- patch 2, from Pratik's review of v13: positive check for the NVE
  clock files; no slice mask clear in hw_init; dpm_enabled is
  cleared outside the NVE slice mutex again, as before v13, and the
  two checks under the mutex are dropped; no mutex for the clock
  level read; the helpers that need the mutex say so
- patch 7, from the Sashiko review of v13: a queue add or reset drops
  the commands left in its ring, and they can hold VM flushes; the
  VMIDs that the queue flushed since it was last idle are flushed
  again on their next use

Changes in v13 (from the Sashiko review of v12):
- new patch 1: amdgpu_ctx_fini() skips the empty entity slots; the
  NVE HW IP types add such slots to every context. Patches 2-10 are
  the v12 patches 1-9; the older notes below use the old numbers
- patch 2: dpm_enabled is cleared under the NVE slice mutex in
  suspend and hw_fini and checked again under it before a clock
  level write or a limit reset, so no NVE clock message reaches the
  SMU after its teardown starts
- patch 3: 96 feature bits on SMU 15.0.5, where NVE DPM is bit 67;
  the enabled mask is read by that count
- patch 5: the ring reset takes reset_domain->sem for read and stops
  the scheduler again, because debugfs IB tests and PCI recovery
  also restart the schedulers; it returns 0 when the timed-out fence
  has already signaled; the fwlog fetch moves the read pointer past
  empty entries
- patch 7: NVE is not supported on an SR-IOV VF yet, so early_init
  disables it there; the check can be removed when VF support is
  added. A wake from the clock-gated state adds only the requested
  queues, also after a failed reset, and turns all slices off when
  the start fails

Changes in v12 (from the Sashiko review of v11):
- patch 1: a slice whose clock table has a 0 MHz level gets no clock
  levels, so no 0 MHz soft limit reaches PMFW
- patch 4: check the firmware header and payload bounds; the fwlog
  read moves the read pointer only after the copy to user space, so
  -EFAULT loses no entries; little-endian types for the log data
  shared with the firmware; begin_use does not wake NVE for a ring
  that is not ready; sw_fini skips a ring that amdgpu_ring_init()
  did not finish
- patch 6: little-endian types for the firmware interface; use
  SOC_v2_1_IH_CLIENTID_NVE; set up a ring context when its queue is
  added, so the add of one queue does not clear a peer ring; the
  stop sends no commands with the base slice off; all-ones register
  reads return -ENODEV and end the command sequence; hw_fini flushes
  the run-job work; resume clears sched.ready when the cold init
  fails; the instance and queue resets complete the old fences
  before new jobs can reach the queue

Changes in v11 (from the Sashiko review of v10):
- patch 1: the NVE slice state has its own mutex, so a GPU reset does
  not race the pp_dpm_nveclk files; hw_fini and suspend turn off the
  slices that are still on, with no undo; a failed clock write
  restores the old limits, and a limit that fails at turn-on is
  dropped with one warning; no clock levels when NVE DPM is off
- patch 6: pg.lock is set up in sw_init and released on the sw_init
  error path and in sw_fini, as the other locks; the clock-only
  ungate starts the requested queues that are not up; the DSS IB
  test builds the DESTROY message and its job before CREATE, so no
  allocation can fail after CREATE

Changes in v10 (from the Sashiko review of v9):
- patch 4: add the NVE firmware types to psp_v15_0_3_get_fw_type();
  without them, PSP 15.0.3 fails the probe when the NVE 0.5.0
  firmware file is present
- patch 6: the full gate marks NVE gated under doorbell_lock before
  the power-off, and also turns the slices off when the queues are
  already down, so suspend and hw_fini retry a failed idle
  power-off; hw_init and resume take reset_mutex around the start
  and the cold init, as the reset, wake and idle paths do; the start
  returns the error of the SSS logging wait

Changes in v9 (from the Sashiko review of v8):
- patch 4: cast the context BO address to __iomem for memset_io();
  init doorbell_lock and reset_mutex in sw_init, as VCN and JPEG do,
  and destroy them in sw_fini and on the sw_init error path

Changes in v8:
- patch 6, from Ben's review of v6 patch 6: drop the command header
  field masks; nve_submit_cmd() returns void; the command timeout
  message moves into nve_wait_cmd_completion();
  nve_v0_5_start_subsystem() sets the failure string of a queue add.
  The IB limit needs no change: patch 8 already makes
  amdgpu_ring_max_ibs() return 1 for the NVE rings
- patch 6, from Ben's review of v6 patch 7: move the firmware
  interface definitions to nve_v0_5_fw_if.h, which only nve_v0_5.c
  includes; nve_v0_5.h only declares the IP blocks
- patch 6, from the Sashiko review of v7: nve_v0_5_early_fini()
  cancels the idle work synchronously, as VCN and JPEG do
- patches 7 and 9: add Ben's Reviewed-by

Changes in v7 (from the Sashiko review of v6):
- patches 4 and 6: doorbell_lock is a mutex; the doorbell register
  access can sleep on an SR-IOV VF
- patch 6: the start stops at the first failing sub-system and at a
  command timeout; the stop skips the log disable of a sub-system
  whose slices are off; the doorbell checks the power state under
  doorbell_lock, and the instance reset marks NVE gated under that
  lock before the power-off

Changes in v6:
- patches 4 and 6: drop the HDP invalidate and its barrier before the
  CPU reads of firmware data; amdgpu_device_invalidate_hdp() does
  nothing on the parts with NVE

Changes in v5 (from the Sashiko review of v4):
- patch 4: the fwlog read takes reset_domain->sem around the fetch
- patch 6: keep sched.ready over suspend, so HW_IP_INFO still reports
  the NVE rings; cpu_to_le32() in the encode and VPP IB tests; no
  extra page for the IB test context buffers

Changes in v4 (from the Sashiko review of v3):
- patch 2: clear the SMU feature mask before it is filled
- patch 4: idle work re-arm and last_used ordering; HDP invalidate
  before the fwlog read
- patch 6: HDP flush/invalidate for the CPU accesses to the context BO;
  clear the slice mask on a non-S0ix resume; no ring stop under
  reset_mutex in the instance reset; undo sw_init on failure and
  release the firmware in early_fini; clear sched.ready in hw_fini;
  fail MMIO waits on all-ones reads

Changes in v3:
- patch 1: turn the slices back on when a split turn-off fails halfway
- patch 4: fwlog fixes (-EINVAL after empty entries, fixed file size, read
  guarded against unplug); drop a redundant ucode name case
- patch 9: define the AMDGPU_INFO_FW_NVE index values in the uapi header

Changes in v2:
- fixes from the Sashiko review of v1 and from internal review;
  details below "---" in patches 4, 6, 7, 8 and 9

v14: https://lore.kernel.org/r/20261218012158.2695472-1-ruijing.dong@amd.com
v13: https://lore.kernel.org/r/20261217035138.1031171-1-ruijing.dong@amd.com
v12: https://lore.kernel.org/r/20261216222949.615093-1-ruijing.dong@amd.com
v11: https://lore.kernel.org/r/20261216184643.262366-1-ruijing.dong@amd.com
v10: https://lore.kernel.org/r/20261216002138.3243686-1-ruijing.dong@amd.com
v9: https://lore.kernel.org/r/20261215212055.2966004-1-ruijing.dong@amd.com
v8: https://lore.kernel.org/r/20261215184936.2742365-1-ruijing.dong@amd.com
v7: https://lore.kernel.org/r/20261215163457.2543856-1-ruijing.dong@amd.com
v6: https://lore.kernel.org/r/20261214162845.961970-1-ruijing.dong@amd.com
v5: https://lore.kernel.org/r/20261213202243.2872267-1-ruijing.dong@amd.com
v4: https://lore.kernel.org/r/20261211183129.3936196-1-ruijing.dong@amd.com
v3: https://lore.kernel.org/r/20261210192156.2354487-1-ruijing.dong@amd.com
v2: https://lore.kernel.org/r/20261210042743.1253273-1-ruijing.dong@amd.com
v1: https://lore.kernel.org/r/20261209210007.564033-1-ruijing.dong@amd.com

AI disclosure: parts of this series were prepared with the help of
Anthropic Claude models (Opus and Sonnet), used through Claude Code.

Ruijing Dong (9):
  drm/amd/pm: add NVE slice power control
  drm/amd/pm: add NVE slice power control for SMU 15.0.5
  drm/amdgpu: add NVE v0.5 register headers, IH source IDs and PSP
    firmware types
  drm/amdgpu: add NVE common layer and firmware loading
  drm/amdgpu: add ring ib_begin/ib_end callbacks
  drm/amdgpu: add NVE v0.5 IP block
  drm/amdgpu: wire NVE into IP discovery
  drm/amdgpu: add NVE queue types and context support
  drm/amdgpu: expose NVE firmware version and hardware info

 drivers/gpu/drm/amd/amdgpu/Makefile           |    5 +
 drivers/gpu/drm/amd/amdgpu/amdgpu.h           |    6 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c       |    7 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_debugfs.c   |    7 +
 .../gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c  |    1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c    |    2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c |   43 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c       |    9 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_fdinfo.c    |    7 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c        |    8 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c        |    1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ip.h        |    1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.h       |    1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c       |   95 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c       | 1016 ++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_nve.h       |  337 +++
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c       |    6 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c      |   34 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h      |   12 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c     |    7 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h     |   20 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c        |    2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h       |    1 +
 drivers/gpu/drm/amd/amdgpu/nve_v0_5.c         | 2126 +++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/nve_v0_5.h         |   31 +
 drivers/gpu/drm/amd/amdgpu/nve_v0_5_fw_if.h   |  219 ++
 drivers/gpu/drm/amd/amdgpu/psp_gfx_if.h       |    3 +
 drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c      |    6 +
 drivers/gpu/drm/amd/amdgpu/soc21.c            |   36 +
 drivers/gpu/drm/amd/include/amd_shared.h      |    2 +
 .../include/asic_reg/nve/nve_0_5_0_offset.h   |  236 ++
 .../include/asic_reg/nve/nve_0_5_0_sh_mask.h  |  242 ++
 .../amd/include/ivsrcid/nve/irqsrcs_nve_0_5.h |   30 +
 .../gpu/drm/amd/include/kgd_pp_interface.h    |    3 +
 drivers/gpu/drm/amd/include/soc15_hw_ip.h     |    1 +
 drivers/gpu/drm/amd/pm/amdgpu_dpm.c           |   15 +
 drivers/gpu/drm/amd/pm/amdgpu_pm.c            |   58 +
 drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h       |   12 +
 drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h        |    3 +
 drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c     |  236 +-
 drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h |   54 +
 .../inc/pmfw_if/smu15_driver_if_v15_0_0.h     |   13 +-
 .../pm/swsmu/inc/pmfw_if/smu_v15_0_0_pmfw.h   |    3 +
 .../pm/swsmu/inc/pmfw_if/smu_v15_0_0_ppsmc.h  |    6 +-
 drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h  |   12 +-
 drivers/gpu/drm/amd/pm/swsmu/inc/smu_v15_0.h  |   12 +
 .../gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c    |   97 +-
 .../drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c  |   94 +-
 include/uapi/drm/amdgpu_drm.h                 |   17 +-
 49 files changed, 5166 insertions(+), 29 deletions(-)
 create mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c
 create mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_nve.h
 create mode 100644 drivers/gpu/drm/amd/amdgpu/nve_v0_5.c
 create mode 100644 drivers/gpu/drm/amd/amdgpu/nve_v0_5.h
 create mode 100644 drivers/gpu/drm/amd/amdgpu/nve_v0_5_fw_if.h
 create mode 100644 drivers/gpu/drm/amd/include/asic_reg/nve/nve_0_5_0_offset.h
 create mode 100644 drivers/gpu/drm/amd/include/asic_reg/nve/nve_0_5_0_sh_mask.h
 create mode 100644 drivers/gpu/drm/amd/include/ivsrcid/nve/irqsrcs_nve_0_5.h


base-commit: de66a86b98d3d913eac5962ba4d6a55182dc906d
-- 
2.55.0.193.g27ea71069a

