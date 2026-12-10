Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9B2606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 19:22:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LjLjn1ev
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4475D10ED99;
	Thu, 10 Dec 2026 19:22:29 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012043.outbound.protection.outlook.com [40.107.209.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E93FE10E185
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 19:22:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SnxcfzT0PIPkYM5wnQS6f3ZvPqHKuev3ih/RCrM2TXiNxJC+9f8gyNZFlYQukhTMbODYu4e/q/VcPlZuAYHt0jmiQ31VTF5+rHna4SsthON5ZLSCqiOjMDI9jYIAeHVBtE/zSJmiFuG8QhEdz3VNVPnaphc/NQpHFXY6RXBpnaI8znNIME/0pesxAtw/S722zAduOko2Q9wghyLc6Y5tja5qc4YbZ8FK7MTiGt0QIgRFEaTFq/iCA6ARqfXsmwYHWwkLPABFYS49KfIufjEpWsR5CyaxyPMCUlYYKj6lzlZe8RioXZi39mSWyoR5QtlZ0f8MgdrAj9qEFGMXBUyphA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lH51+L3fWIjRyUzcbF4q9ZwaIx5JXq70+D2X+fPuatA=;
 b=heHmP1nkWpUtUmeRJeADst1GLwusIqmpcfB6ThbzMKKepPq57/90bseywczssi3mT60nPzOyRD97uuDL6PDEO+a5LQP8C+vP4jWkHX3NoW1RybelrPwYZA4489Rc/QnHPzYg/QKwHx72RiYZt+V2+lutuU9OMqVE7PLfNYsgaf5CF+0ORn6QxQVKbW/f+Mj6YBSp91tAcHhF9JuuVDbyhmOn2gonESsMQXNRe1VvnPk4Sv6ntFhFU8+WcioTkKUQsvEtevC9egpGb3E5Ss/34SH1ARP3TEXvD7Z8bDIwvca2Fqn1GrbY7dB9N2CfFUzlfKjFM6i/8DiVVX3KlcFnvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lH51+L3fWIjRyUzcbF4q9ZwaIx5JXq70+D2X+fPuatA=;
 b=LjLjn1evpsY2jWQVfDwXN7hNhA+YYN3VQ8dSkA4ol1PhbRFDudHpCcJTKN/p1MM+B58X4s9tkckHJlcuDpSqfu8BsyMYTTTPyLHCtWqyYErxe26+b1RCNlY5cl7JdRtHdytGNHCtc6AVq6zUCR9rNWAWNWtC8MVryqZxqYJxGq0=
Received: from BN9PR03CA0902.namprd03.prod.outlook.com (2603:10b6:408:107::7)
 by LV1PR12MB243904.namprd12.prod.outlook.com (2603:10b6:408:504::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 19:22:16 +0000
Received: from BN2PEPF0000A804.namprd02.prod.outlook.com
 (2603:10b6:408:107:cafe::65) by BN9PR03CA0902.outlook.office365.com
 (2603:10b6:408:107::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 19:22:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN2PEPF0000A804.mail.protection.outlook.com (10.167.245.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 19:22:15 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 13:22:13 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>
Subject: [PATCH v3 0/9] drm/amdgpu: add NVE v0.5 video engine support
Date: Thu, 10 Dec 2026 14:21:45 -0500
Message-ID: <20261210192156.2354487-1-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A804:EE_|LV1PR12MB243904:EE_
X-MS-Office365-Filtering-Correlation-Id: 0700d79c-fdef-4598-ec30-08df56f2e632
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|82310400026|36860700016|1800799024|11063799006|6133799003|261009223027099003|261021123027099003|261021121427099003|3023799007|13003099007|18002099003|261102123227099003|261026121527099003|261026140227099003|56012099006|261022105027099003|261028144727099003|10067099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: raPJJCy1nKw9nZaT5kSL5W3NyevisNLC7uCpcEifeX4SbNPjN1kUP53p211qOzezsawX5DDeGEeipq3vrN+sLQ5xz57TwEETofE4O9N7QRXOQzYdSrcQXjc+EmR9emwuahWWhElY5CKwXpR/auG8QEXe7zSy2A01SV3N04j9FlD6U2snY5wYrk9ZVM5Bq3QjOJGIFNh3M9g0aeVwBc8QPh0KWSdytTQOKjf+/jPb6Bc4R6kPP+L92If+a/2+3fontYTzZHqBtsarUYLEGOn0TlJZAuzw0ZymQcu7/QJx36y3/M2v/ygqcMzZlqcoQYKtVBgLR4WTNvRJpLlLJdy3MG5wx1c+ZoVU+7hruxr+gbiHg0z5IpZmDWknDl2dTiIBynIEa7CMe6HHNNndoUqy/E3+u8DB64tREn9aqKpB6IdgVkdar39HGoiDrblgM4MkuTIt2cC0G0SqoVw+UbdGGHrktKmWKCJJuUFgiFwXk0TBH66Xs3q0nxlKZhLtqznatNCkdYRLWhv+ECRGFNTHMP61Wl3E7mz+nvimuoyQEwSVOp1nA21qjKZmruEU56/c7cviKda0ohlLK25FUgsc3P6Ii3NzwXCo9Zyfz/VqTvkv4HbQnrObsUxr8gZqD5qQeB4ADcuvnW24TAyxgfCCdQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(82310400026)(36860700016)(1800799024)(11063799006)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(3023799007)(13003099007)(18002099003)(261102123227099003)(261026121527099003)(261026140227099003)(56012099006)(261022105027099003)(261028144727099003)(10067099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 3pEWWFXplu/o6XvaQ22QMW90l6hB/i5EzlKpyshiN/xN0cSHkHHk6Y8PEkDZHJIGH1ciZudbVVxE7XLYekf2l+IMnK+5yv8ulySx4IHtVkf8FozAfQ9DZ5tgDjNtJXz0jPEgC8W2D89he90pQIxrRdNO3dKGevrQR8nfmc7rPj17fzp+AQMVj6et3RCTZoHJdo4M5komsH5yejVKbCXAgDhV761NnYOyuG4MItHfkFkUkjMUl589YxQHUI8OopDEs9P5eO3fdy6EoKFBbh+rTvwGzQ2TOTxyTtwMR1R28WQKsyK4j0J2bpUEMhc0OnKjKu2V+wYCVu8xoemLPujmXpVWd19jdR5BlPBE1MSV1gMh6zhNNGv2k4AfUHbRTNVVSevUxfUBRoJUuyMmjfq1udNG/5Id4TIIq6aH39kPF251JU08EUZOEK1bcvsToTsY
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:22:15.3604 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0700d79c-fdef-4598-ec30-08df56f2e632
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A804.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB243904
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

Changes in v3:
- patch 1: turn the slices back on when a split turn-off fails halfway
- patch 4: fwlog fixes (-EINVAL after empty entries, fixed file size, read
  guarded against unplug); drop a redundant ucode name case
- patch 9: define the AMDGPU_INFO_FW_NVE index values in the uapi header

Changes in v2:
- fixes from the Sashiko review of v1 and from internal review;
  details below "---" in patches 4, 6, 7, 8 and 9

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
 drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c       |  958 ++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_nve.h       |  337 +++
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c       |    6 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c      |   34 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h      |   12 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c     |    7 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h     |   20 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c        |    2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h       |    1 +
 drivers/gpu/drm/amd/amdgpu/nve_v0_5.c         | 2019 +++++++++++++++++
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
 .../drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c  |   90 +-
 include/uapi/drm/amdgpu_drm.h                 |   17 +-
 48 files changed, 4894 insertions(+), 27 deletions(-)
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

