Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4762A606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pArFvmXx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB1721122DB;
	Tue, 15 Dec 2026 21:21:40 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011061.outbound.protection.outlook.com [52.101.52.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 90DC21122DA
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:21:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UKuZFiL78HmgVcO/QPDj9ktlhlwyjuralWIz5BCFue/jeRU4vok6bVZYb7CYqDBtKaFxXHnHAn1LoQ3kdRrII7ZEmypc7pJo/bzwVNSxmceqhB/Gmp2psBWRnhA1GjyupwpYvPPT2ho7iA+9aEjL4gUmpkvS+ztaxglWSxw7M0kJ/+5BJ0/O1sGrSPPVOguWfQC6T/VJJmfsD6R5xIdkZ6Qr4V4A9zvVyR4oU8cJ3tAHFUT1fOR0nsQXLyjl28ywVPph+16Ga6vtumQoiw7LWuuYtJBBPjdD64xehWBNjFccMJTgSK3NRVhPMvx5+2qhKu2wLpuMbBVpp9EbMzIoJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vzCYaCVXJqx8WVI0o/pxiyFgzAGpVmPuQfiJch18eEg=;
 b=QLRyzjSOXwMLmO4sl7i5hqcWQyFrpGnEZIQR/9hT/Zqu00aqIXuCqzRTF4on7I5E7JOukPfkjooSAV8FRW0a4QxrNoHyOkTQXybYz5aKxvTGzSZ62jZjnP1/g4A822X2j5o31x4JucPx/5xuf8aQDJZu1injSOG9rzI27w9zW0x70SCTK6ttzlGe4ls/+nKz7XF1rejKiKsMSqfynft1dp+8cXJYo1nlY0uYK7O16Rl9pURu0XYPkoCxqBcNpVSP74dmdbY+rF1zl+OShULUflFQzqabTRfmJQ4ZymNTLtBdwAFvDKH5VRneIOw5h3q0VEn5d4+rUQTux6aarkCe1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vzCYaCVXJqx8WVI0o/pxiyFgzAGpVmPuQfiJch18eEg=;
 b=pArFvmXxZRLian8k5HWOthkcpv/O9wDsAlvsDxZW0Uil6uzny1z4eFbEp4eDYXhckvy4Alydmn679S5VBwQvFcTc7uPEphdxgu79+rpTbp57IGfSibgB3OKCb1iz1uRqPfmdE9mOmiYa1rURK6ZIjGWXcDU6OOoJPeq949YngZQ=
Received: from BY3PR05CA0034.namprd05.prod.outlook.com (2603:10b6:a03:39b::9)
 by PH7PR12MB6884.namprd12.prod.outlook.com (2603:10b6:510:1ba::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 21:21:26 +0000
Received: from MWH0EPF000DD30E.namprd05.prod.outlook.com
 (2603:10b6:a03:39b:cafe::1b) by BY3PR05CA0034.outlook.office365.com
 (2603:10b6:a03:39b::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Tue, 15
 Dec 2026 21:21:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MWH0EPF000DD30E.mail.protection.outlook.com (10.167.249.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:21:25 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:21:24 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>
Subject: [PATCH v9 0/9] drm/amdgpu: add NVE v0.5 video engine support
Date: Tue, 15 Dec 2026 16:20:46 -0500
Message-ID: <20261215212055.2966004-1-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30E:EE_|PH7PR12MB6884:EE_
X-MS-Office365-Filtering-Correlation-Id: 9d733abf-3861-4324-92a2-08df5af16067
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|11063799006|5023799004|56012099006|7136999003|261009223027099003|6133799003|3023799007|13003099007|11062099010|18002099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261022075727099003|261022105027099003|261021123027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: gG6350VWwiFzTVfUPnPSFdMOQywblRdyItJxt+pqRecTBRMugCDRArJZJ7eAfNAMZT5NuxuGqz73SV03zVRUho7Wi+LYd+dOsKRonAc2Aa/I1ouovATIa+lgg6ta7z0AsuZ3LGFrIjXw8xtflRGAVIXsjXB2FBS5b9Od2nz66KODQbcDF08b5U1giagoB7mAo4FDcd7vPOd31xMh6CIdEN9F/9P3iMdALrPYIbX3irA4c8t/F1I07SBBl82x9+oFcPmdoUiKktLwBVPrcj5Yyl0HPqSrDB/AEd6vbHLCZfTwhpr1ebxhIh/2ntQDbHuGxOQmaUSwzAuwHUzWdSO8HvWNMgJY448HqNXhSF8s3NYouEvn14X4slmfbb9BHQZI9uXrBVdaq3tlwVvF6VmzbCPMLIIyKpw9peVLDu0brXD0PCp5dOBIkO5G33AIar5bZqeVUaIkrdrrr6MXlFnYwdgXJOPMCHefm8J0L63b4mPsthIm0Q7kVumNP+IWwiYxxdBNH3+R9y132nWwf2x3fzqwYXr4+NUb3j2t2b6XnRCMBuQeqbC4xkojI3HT35qTGFs4nB9+JYLjCGoiDbWwCSTdzzvXTr5ogXqdRBOggvsY2OZd00snBFnrWUudh1fUM5SVPob9ozk5voET8T4wAw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(11063799006)(5023799004)(56012099006)(7136999003)(261009223027099003)(6133799003)(3023799007)(13003099007)(11062099010)(18002099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021123027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: jw4T/8LdoIGz31FUwh9hW/eKYrJPpNVbrug4twNcZJb8GUsTjyKG0PXGNJRyHYI1x9d3ueLVB1zLZuzIAo0Si3u55wXw7QbpA4Atj4NHqmySg9RSnPA7UObRsrmUsKxfRfDhK9gsgBgpHlHTY/OVuBsDK1MIRB0Mwur7qU/xvMOoPw8C+7q2MHwJwKNQBTOSDwHQxCInInDH5JHDKS86fzg6+fDZvdMzZrqEX42PZ17PUx6hww5oRNML0D+2LfnuNujhfI9CSnkyWIpZ06CgBX4CFOpDTBLi3lt9/Mqh+fxmgOj93X6p8ZtuThj7twZ4aPzb3Y46+XC9TLGAbMVv0er54Sgm7dzphRppq5JufBHVJ6My8XBlJ4Y8Ir5YVDdePcyQTRzKXGxpdj8HRFp6o8hVJ1i5gMk0l5Ct9XqcL6ZBOZ1cfx+Ou0keuxkEYcXd
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:21:25.8828 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d733abf-3861-4324-92a2-08df5af16067
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD30E.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6884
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c       |  972 ++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_nve.h       |  336 +++
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c       |    6 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c      |   34 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h      |   12 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c     |    7 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h     |   20 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c        |    2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h       |    1 +
 drivers/gpu/drm/amd/amdgpu/nve_v0_5.c         | 2067 +++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/nve_v0_5.h         |   31 +
 drivers/gpu/drm/amd/amdgpu/nve_v0_5_fw_if.h   |  219 ++
 drivers/gpu/drm/amd/amdgpu/psp_gfx_if.h       |    3 +
 drivers/gpu/drm/amd/amdgpu/soc21.c            |   36 +
 drivers/gpu/drm/amd/include/amd_shared.h      |    2 +
 .../include/asic_reg/nve/nve_0_5_0_offset.h   |  236 ++
 .../include/asic_reg/nve/nve_0_5_0_sh_mask.h  |  242 ++
 .../amd/include/ivsrcid/nve/irqsrcs_nve_0_5.h |   30 +
 .../gpu/drm/amd/include/kgd_pp_interface.h    |    3 +
 drivers/gpu/drm/amd/include/soc15_hw_ip.h     |    1 +
 .../gpu/drm/amd/include/soc15_ih_clientid.h   |    1 +
 drivers/gpu/drm/amd/pm/amdgpu_dpm.c           |   15 +
 drivers/gpu/drm/amd/pm/amdgpu_pm.c            |   58 +
 drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h       |   12 +
 drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h        |    3 +
 drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c     |  172 +-
 drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h |   54 +
 .../inc/pmfw_if/smu15_driver_if_v15_0_0.h     |   13 +-
 .../pm/swsmu/inc/pmfw_if/smu_v15_0_0_pmfw.h   |    3 +
 .../pm/swsmu/inc/pmfw_if/smu_v15_0_0_ppsmc.h  |    6 +-
 drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h  |   12 +-
 drivers/gpu/drm/amd/pm/swsmu/inc/smu_v15_0.h  |   12 +
 .../gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c    |   86 +
 .../drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c  |   95 +-
 include/uapi/drm/amdgpu_drm.h                 |   17 +-
 49 files changed, 4984 insertions(+), 28 deletions(-)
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

