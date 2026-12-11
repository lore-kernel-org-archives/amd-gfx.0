Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2260C606A327
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 13:11:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gyCgRSEy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF2DB10F150;
	Sun, 13 Dec 2026 13:11:01 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012008.outbound.protection.outlook.com [52.101.43.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6300810F128
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 13:10:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BoEXA8bEhs7GJFxagAQ3Biz3HME0ZM7n/hGrNKqnxWTatntCn1tPLg45Som5lNJ4LxukmJfMFoXIK0sOliEFTBz8MDMIPttKl5iDk0a77wQZjjES+VcWoTb7z/yKS3OJb2H/MZ9ZsuCiOUC9r5LjUwhbApRLqUODD6sa40iSJfC+5e4Oj4ClcLT4MTP+SoP7gg+wr0wbNvVoYWhMddog8yMPxLxw7aQWKm4Uao1jS8J8ObhDc9prdrrkeD2JtjBNJRDeNlfJaqQkxChe96YuQDRvns4tJg+VwWvRVeyy/jmgVJ7FHLirxM+KB2E+IczbGc7wrGgTXkuTJlTDEEOXFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wwb+KA9TWJruPHjPtZkTIA8ix2L1azCDahxMdewNSPA=;
 b=um6G7XyADa/N9A5ZuvMSkR1pL65kuN+EsZfHCgnFowrgOd4jEVLE9LoNdzJl0GT5qmWij6pO2sT5cuiTZkhm68p2r02PueouEb6g0xIyt2eoOq/D48hLIj2UGKye3UTyWQpT2tldXMOsWQFhz3VKkxI2X3re3JOhOEwcw41fj6XNHDXzFpRO+BbaIM760nby7KGFMwPd9bgSV4Dv8chZISwxywLEDdnu5KqhIdTLHN2IuVxsTidagqdsJi57x7WwrEiV5Yp1XOgEyZ//MLksurd4X1IsFh5RApU+kIKyitDwFe4JM8muXXWVOvHW/LoKFHLCiC6btJWbkamXWg/55Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wwb+KA9TWJruPHjPtZkTIA8ix2L1azCDahxMdewNSPA=;
 b=gyCgRSEyv1fUGG5M71FDCztEPc45WfQBCtpvlG+0hpq2e0bBz4SjWQDeSzDi/Bx7Fv9jTAZ9SE3FVl1Wqce6fMTRNPSIEYdke5e5+aVDKcK9K3hd5NOuQe1ayWr7/Z27S42x9BvdtpyGslVQnmAw2mAF81Pal4WLQlEEL/gt25k=
Received: from CH2PR18CA0025.namprd18.prod.outlook.com (2603:10b6:610:4f::35)
 by BN7PPFA42F4F89B.namprd12.prod.outlook.com
 (2603:10b6:40f:fc02::6dd) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 13:10:49 +0000
Received: from CH3PEPF0002457C.namprd04.prod.outlook.com
 (2603:10b6:610:4f:cafe::86) by CH2PR18CA0025.outlook.office365.com
 (2603:10b6:610:4f::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 13:10:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH3PEPF0002457C.mail.protection.outlook.com (10.167.252.22) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 13:10:47 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 12:32:08 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>
Subject: [PATCH v4 0/9] drm/amdgpu: add NVE v0.5 video engine support
Date: Fri, 11 Dec 2026 13:31:18 -0500
Message-ID: <20261211183129.3936196-1-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PEPF0002457C:EE_|BN7PPFA42F4F89B:EE_
X-MS-Office365-Filtering-Correlation-Id: 6d34cc6e-b801-4d87-7fe4-08df591a80f8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|18002099003|10067099003|261009223027099003|261022075727099003|261021123027099003|261021121427099003|261028144727099003|261022105027099003|261026121527099003|261102123227099003|261026140227099003|6133799003|11063799006|56012099006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: MScwJcH1LR1tE2JnljA3c14PR0z33Hkx5rrxWOLSwGQnMjmfwvHElqnwnVaa/K9HHx6VDT9Eo8ECpaJh0fr8dnkS6Or8RFMUC2r3SrFIGYrNfd2Q51YayirNKeeSXlc3ugJvZUv3ESWdAEZIH8wyRdjNaHmusEGk0JTULD7tmRL1nEkkJx59i9xiDs0wOdqv8t2QAaxNkwGOp867AsEAfNhziiuKPk5E3Ea8aLQkBXicbvAQUXX7SUSD94Mw65FkY3Q8tepWttCyvLkOqVhpfDfQMKDCc6I2+BNvNEkpPCJF10uI0g8mK5roMmeiAbQXoj5wtRo+34YUpAj7G93cs6bArGKtBWdWuWAmxFfvAD22RxXiLiVrmrOzjTBeXmT9qP2eb4K6jPJlxH9roFQildUlD0g9+mbX0gEwe3k3NH/+zTPdbbveHZrK9lm9Sk/WyBRxtAJUrvS2CrPIzfuuFz1ct/DRbrndP2kl89UEqpIQ1VFCg1kGLvqHH1axZU3BetFA+1OgK1OXAszOykPe8JTiqIgLrU1BUGTh4wLeR5RQVskOm2VSbXxlSsn1AUZR9V7Bbzc1LNtkL17Bw0ifKDNMvN1tjxZGz6ZaFHKNBAxE94p55LVT4hBfDDqm/NTlUG0yY4WHNDYCTEZWxOdsGA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(18002099003)(10067099003)(261009223027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261028144727099003)(261022105027099003)(261026121527099003)(261102123227099003)(261026140227099003)(6133799003)(11063799006)(56012099006)(13003099007)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: qZKcmDazm7qct1YSaCJuDD3z+nHHZvdY3roc0KjmPVOjyZI669UFAmkVkh7v/VeNtFWeF6FafYKjgRIbU//Y7+IkwHzFGiLmshuTYgXQO9W1rjGl2bqP59Twr5ZdFJ37ShgvKRUIJqpTZfnJNGWpHD3LPefpPc/s9Ccboz39TOT20lIF2C1+Zf+dfScgQeYkyR9o8Z39cZy4y6AUM02gJcEHqXuR5+caR7fkfdDf89co59FE0LyBoTNVMQCn1W7fHqzGmB4HI2u+rX0CTL5YdRqktZbctG+I93MaDcW9fuQDmRgtGalJ+L1DKYohCkCXnjHFpD88nkSCcuhoHRFBMUYs47kXx6xK1LAWUYiad6jVR1Vp3jnlNDEUHg/staEjS7bG5L7r/1szErYyBv9o1H3na+ya4m9fQv8dD3rLFOmeLr/23dgbNr+OpYII8Sit
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:10:47.7093 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d34cc6e-b801-4d87-7fe4-08df591a80f8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH3PEPF0002457C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPFA42F4F89B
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c       |  964 ++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_nve.h       |  337 +++
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c       |    6 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c      |   34 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h      |   12 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c     |    7 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h     |   20 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c        |    2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h       |    1 +
 drivers/gpu/drm/amd/amdgpu/nve_v0_5.c         | 2088 +++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/nve_v0_5.h         |  225 ++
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
 48 files changed, 4973 insertions(+), 28 deletions(-)
 create mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c
 create mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_nve.h
 create mode 100644 drivers/gpu/drm/amd/amdgpu/nve_v0_5.c
 create mode 100644 drivers/gpu/drm/amd/amdgpu/nve_v0_5.h
 create mode 100644 drivers/gpu/drm/amd/include/asic_reg/nve/nve_0_5_0_offset.h
 create mode 100644 drivers/gpu/drm/amd/include/asic_reg/nve/nve_0_5_0_sh_mask.h
 create mode 100644 drivers/gpu/drm/amd/include/ivsrcid/nve/irqsrcs_nve_0_5.h


base-commit: de66a86b98d3d913eac5962ba4d6a55182dc906d
-- 
2.55.0.193.g27ea71069a

