Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B3D606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 21:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2U+JC6pu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 010F111268A;
	Wed,  9 Dec 2026 21:00:40 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011036.outbound.protection.outlook.com [52.101.57.36])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75B4F112610
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 21:00:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SfNa5LVG4gtUJgVKO8ZK0db9/C3yGi2lR3285wxCSe4axfpsM2mVIYlL9UAagVeb7KDZXeuQ2mDz2aruTyIU1LXISEKapHolEwX7U80YbxYpBdbnDVSck3ghNDD6qQ/2gzNvkPiyC9ltgJ5EsWxwiZTI5F74Dfo+6Y3QHI2ascMTCQNQfUm87+tQQr9ZPASHO+atsar3qjFa2OqYOCm2Bpa5ZR5i1ZcPRcj2cAdZYN9JyZMrBUKiO5UG/Q5qI0jT4YAhziHxSv09uhOaZrZV4SUukR+vHrAXg7d/csofGCslwK27I2/7CSraeLg6zdxLMhczuXLHVeyycQr4Knqlhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t7khQODQgIMtPCj8jXcrn8FiSqY9jIrccq2KodJXmvU=;
 b=VzNTkaq0Pnchi8KuPOJ1cMNPTf0NMn7WaLT1yqVIf4yUxIYQFnMIiJ5nG94Pp0zgYJE7TznNbpxdqploBCpH3M4f72fpOyay3unEcCSd0RTqzez6R6akbm6GlNKeqjEiatURhGxfY7mfhLZkFedhPcjlVmQfzqmNn6Aj6XHACiPtMnkNGtGGwymk682ZPQlSqx4axnv1L+tfO/AfMJKXDoXFMl/58iXvf6BaN1Ye5FASBoFz5Nz0C1Bogn2I47bOr6OqGuW6NJ6ULfNDRGSwsj/uaWI+tSc9hvyX/18X2aB2lBSvQx+zlSY6hKNgZe+6zkse5cnuyIGBVjKGCCX4Zg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t7khQODQgIMtPCj8jXcrn8FiSqY9jIrccq2KodJXmvU=;
 b=2U+JC6pueiA3RhnMsLnqBHa7TTx//GpCS1qL83d9rvmsflyjgT8NwP3vgdCAuz/uwAKn+tVEm9ITvxbve6x2mdkJDhdxgO6Mg8N45zvRYWO0qAQ47I1NkaDoFPN5H5Im62UK06hU7CMHanUuPeG3RfMkJQE+/WJXWLTUtWJPcOU=
Received: from CH8P221CA0014.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:25c::37)
 by BL4PR12MB9535.namprd12.prod.outlook.com (2603:10b6:208:591::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 21:00:24 +0000
Received: from CH3PEPF0002457A.namprd04.prod.outlook.com
 (2603:10b6:610:25c:cafe::3d) by CH8P221CA0014.outlook.office365.com
 (2603:10b6:610:25c::37) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 21:00:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH3PEPF0002457A.mail.protection.outlook.com (10.167.252.20) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 21:00:23 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 15:00:22 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>
Subject: [PATCH 0/9] drm/amdgpu: add NVE v0.5 video engine support
Date: Wed, 9 Dec 2026 15:59:55 -0500
Message-ID: <20261209210007.564033-1-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PEPF0002457A:EE_|BL4PR12MB9535:EE_
X-MS-Office365-Filtering-Correlation-Id: 36190a6e-e833-4a40-bef4-08df5637719e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|23010399003|36860700016|1800799024|11063799006|6133799003|261009223027099003|18002099003|3023799007|261022075727099003|261028144727099003|261022105027099003|56012099006|261026121527099003|10067099003|261102123227099003|261021121427099003|261026140227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: ZQvLmT+Z4N5EtU8hHhawO8oZIFUM/HBml2ybESXWE5rIgZeyIm7h5Fz8b/0BbO2BO3bn6/HS+cJ0hIBQNCTvan/RX99cZL06rLZ+1dQuGW7DNLPOmZFa1JZEyRkub3zo4HlMOLHvj4PhMYtNNSnfIHOeKE+T0T0xyeP1e3m/4Pb9K7ikmljxNYjBCC7ektnw8NdmIue8pRL4mSzmYzU+LltXx7IHZ85xQ3UuE8bz4udk6Zsx/SE5dZJWZWZ7IICXTAJKRfUAozIpkeGZN+NbdVeifCmQSvLxNNL7brnGKFu+xiCZYABDQVuGkAUGAcwtplPO2Wgld+95aik2wC5AlN+xElXzGuToGneAz8u0LB9yQo7jtanzhP2vJPVYpfI/v67rFeWW+fw+nORIUxzuQZJYTV86drSr2V03uJ3mdnQqrVUW7d4ddP5RPgxh+MO46pMpin2kEl99y0Q5uLt+JIm8gcxBRuZfYYOvlOsv2UqpXrcey7YSAfeLXSAiS/UKuQWceXT23TKFiaXlZ+aBR+uxcdfENEGRLzjmrnjh8lmnEuYRYb1h1bCu+GivJ9N/5rokYzCO9ww94EbFLLKXNn9nrJrTUtBgBp6gjWoS5buVZO4Og8ZE30X1wv6RSyIZyBKCIgsa+woBP3uUwcgsReAbOBkAQdo8B5XnMcbVM3iDUW02JIp+BeOP2qZCVq0d
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(23010399003)(36860700016)(1800799024)(11063799006)(6133799003)(261009223027099003)(18002099003)(3023799007)(261022075727099003)(261028144727099003)(261022105027099003)(56012099006)(261026121527099003)(10067099003)(261102123227099003)(261021121427099003)(261026140227099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: b+MTrRHFWdjLRpuAW+Ej9A3y8J5LVXZdJiWPavsGR9Ct4gwlZlcMHXKGB8LlmPI5n3rJ+No6JqmVri3tYDV8na/g01CwtWakzOew2OITilv/bWFAfsRMWXhbJlePo7xHiQ+gN4DgBMGCn6SsCovAMzB+YdoWfoOtUp9AKlKCGcwVVSyfqeFGSML+5FwFR91QgD4PvBW+bVFObt2KZ/nKz7EH+RQTV3ta0dm672zLMKBdzIxFuUdWSQblguGuyEQOYA1u2MUdkxkhVyTLmLcGme/+YlOWEzXHxzTU5qvTvzx9jcYbvYRQmZdISeSSyLRV6M8ScVh+IUpfk2/L9KGDw444E3h+Nzc7XHSx5egX7bwivSgELvK338K1jGma1OM4hc2V++co5ee+kWfmAh3ITs5jFjgHEhMh/V1cCD2QXIEG1l88FZi8HGKzQW1vO7OV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:00:23.8409 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 36190a6e-e833-4a40-bef4-08df5637719e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH3PEPF0002457A.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR12MB9535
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
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c       |   14 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_debugfs.c   |    7 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c    |    2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c |   45 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c       |    9 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c        |    8 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c        |    1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ip.h        |    1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c       |   75 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c       |  915 ++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_nve.h       |  337 +++
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c       |    6 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c      |   34 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h      |   12 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c     |   14 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h     |   20 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c        |    2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h       |    1 +
 drivers/gpu/drm/amd/amdgpu/nve_v0_5.c         | 2009 +++++++++++++++++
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
 drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c     |  169 +-
 drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h |   54 +
 .../inc/pmfw_if/smu15_driver_if_v15_0_0.h     |   13 +-
 .../pm/swsmu/inc/pmfw_if/smu_v15_0_0_pmfw.h   |    3 +
 .../pm/swsmu/inc/pmfw_if/smu_v15_0_0_ppsmc.h  |    6 +-
 drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h  |   12 +-
 drivers/gpu/drm/amd/pm/swsmu/inc/smu_v15_0.h  |   12 +
 .../gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c    |   86 +
 .../drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c  |   90 +-
 include/uapi/drm/amdgpu_drm.h                 |   12 +-
 45 files changed, 4820 insertions(+), 27 deletions(-)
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

