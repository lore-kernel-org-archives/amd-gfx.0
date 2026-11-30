Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA4D8606A320
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tV+dyohd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 676F310EFE6;
	Mon, 30 Nov 2026 13:31:35 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010062.outbound.protection.outlook.com [52.101.61.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 877A010EFE6
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TxTJV36S6FugBTwCvWM3nKQwfY6Chvns2WZHndt+1SlPmexxzUcfvgxUTT3AEHKQI5VXbeev+BGrkWmsURpRKiVLlC2LlwbBlP4NLWMTAs0/v6e63A+qF1Pi74rPvhs05DbIgHRX7cPqNN4PsVKCTNgTZSnj0yAi94N9OxK2mEsWRHIRrYIB9qutiviJ+zIYj+YEEMUulRrB75ziMDTnnjdLGFPWBOQFcedhKyXYjefvrgtR2Ww4g/7sFZWOiiMzBHfbmudfHEmTTzgP9T3yxz21Yr5pv4EC8yN072NwhtGeS3S9pqgH3nU1aow1LPCskrsVXdHvbb8KilZDcWTzMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yaOUAhh6uymcDLi/OtpxDbk5EUI80pRXC7aZcBeMjNU=;
 b=LLbFnxiqJ64YYGDAe0ENwDUMfPgRfiUZGFYmmBxudiAKAfVLVPmBgVrN7xJLNLrcPWvdBkYJzQJbgb3oeQTGmJb9+2d35/DdDmEDGy3WkfTSU8pB//nGuK2V2J62cByy9nEhLuLVPxo6rVxqYikl3mW/RpYEkZtfDb247Lc9VbNTO9jWIsLzYA7avVlav1aXDklwTnr4n7nFlsYbApryekB3JeSBKlXmaMTRgL4nzTKhzwUo7DJakoenf2pDtzkJ2/rJCOuWi00jzZztMIgaRYdrK72OFl0TfDQ6H86SO5yIhQfd6ZIL7cOnenylnZqx6A9TicEIBliW06mXJdMadg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yaOUAhh6uymcDLi/OtpxDbk5EUI80pRXC7aZcBeMjNU=;
 b=tV+dyohdqMpGSHzFsAjnLKhEr9rdSMQG0SdinKxrXqRlEJbi4lKJ7sbb2i3ry0qrARvEoXb8ntZKAeZWjJYu3nkrdRHEYYeDDQ8FL95n6Ig3xrrgc0w39k8LA8I7W4rrybzTNUW/3lTop2DZ3EkHCT1FOD2vkPboBtbzFI5UGS4=
Received: from MW4PR04CA0040.namprd04.prod.outlook.com (2603:10b6:303:6a::15)
 by CH3PR12MB9730.namprd12.prod.outlook.com (2603:10b6:610:253::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:31:25 +0000
Received: from SJ5PEPF00000204.namprd05.prod.outlook.com
 (2603:10b6:303:6a:cafe::8d) by MW4PR04CA0040.outlook.office365.com
 (2603:10b6:303:6a::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:31:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF00000204.mail.protection.outlook.com (10.167.244.37) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:24 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:23 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 00/28] drm/amdgpu: per-partition profiler features and PC
 sampling
Date: Mon, 30 Nov 2026 08:30:49 -0500
Message-ID: <20261130133117.3281156-1-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000204:EE_|CH3PR12MB9730:EE_
X-MS-Office365-Filtering-Correlation-Id: 60a5c38e-0b70-43d3-91db-08df4ee63a93
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|23010399003|1800799024|82310400026|10067099003|56012099006|11063799006|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|261028144727099003|261102123227099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: zqqiEDyg99q+pa1vd2TWJVkd6MVEayfcEmLpftp12ag5qKRkKEQlYdQI4N5CKucxl3szkSrtwDb3rTWhAItydRkWVg/6FDSgwWABF2l0dvKqG7XOzZG77ciQF4hraOZjwytJ4G+eCoR3bRanwhXF5tRsUxTo/Ae7hFmhVHQ+sd1SCxRMow9UDRkXM7DpPvH0cVsRFkDtYgkn8V3jZhv00odT0gzqArszTK9wSqtN5JIzEZsF2kkRs7mZ+O4tWaoo1oWn/vPyVKeUngIiEAcoaiE2CQLK2jO0Yf0c/gEg3XJN/KpVZetHukRaDs77dOLMAfJhXMYTBkMG5NG6JW9ap/0x/LM8u2vP2UCq02/klF+RIA0/GYGKw8tB0WfgmdCTizYFbpuHXTxT6YqTbwSUxzpfx9K1UC2Y9Bpi9HP3kvg+vx50nFU/EWCpn6zFLMPUP8OaAwc3Oy8xkk/oUUldTmhXI5n8J23G7Vn3SJBEVSCOB3u6MPaZpXjf0qh6bgG3yp9KzmyLVGVNew+f0WKCrpPMdVcMf+puo4sm83pRpLsfmcPEGy7n8VgvqrZvQE5lFeIjA3OgEYBpKiuSvIPTIMYCQs8vgdMuWCTre2tfmJvVp4APtc2ImzZ1TDD/B+hSCXctf8gzb4twmuf813unOfly7v68pB7YK1L9W1WpfdEmvatZUXCGqzT7LPgKab5fKbnvPmK3QHi3xEyyTxGX9g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(11063799006)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(261102123227099003)(18002099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: TpUOmsWqhCQkx/OAVbB5yT9MQkjm6mok8Zd4lpBeTSPz4RHDCGNhXZ68ex9GHsFdWFp2K7FfurZZZH8vYuPVPFij5R+L9GMnItxTTTCr8usZ4co/CLZi0P2B62AuYxSC6QFH04TGgoB9XBKIx4vpcwpeqGM69R0WD2CumBwetQ492HEZaEFWCJBQ0B6qDLhZjr3PW1wC7Jqz0BGkcW4Sn/45j3IBoEXgtBKEYn2YQ3mpmS7FdPPdidW3V0Mxm+CY5OsGsMhzIPpKk4o8/f3Q7Iro6U3kjENMbUyuOzXtZw7hlNTPK6GPn7Lav08Kooddfz6lEotFrGlyAzDIAeZgeWCIINNNFdbeltIr/kRSEadV3Dnxs3tj03MLa5qVM3ThyAogYwhg8kogD2r8tvitxpB5LhI65LroP53x1uv45M77O4p2LCofogTwKtRQ5fF4
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:24.1278 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 60a5c38e-0b70-43d3-91db-08df4ee63a93
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000204.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9730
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds a framework for profiler features that are scoped to a
partition (XCP), i.e. to the render node a file is opened on, and uses
it to add PC sampling to the profiler ioctl. PC sampling records the
program counter of the shaders a file runs: with host traps sent by a
kernel thread, or with stochastic sampling done by the hardware.

Patches 1-4 add the MES command that sends a host trap, for MES 12.0
and 12.1.

Patches 5-8 prepare existing code:
- amdgpu_trap_set_flags() changes single flags of the first-level TMA
  instead of writing the whole word;
- a helper remaps the compute user queues of one file;
- the profiler ioctl arguments get a 64-bit aligned layout, and the
  ioctl runs inside drm_dev_enter().

Patches 9-16 are the framework. A feature keeps its state per XCP and
is set up on first use. It provides callbacks to stop it on device
removal and suspend, after a GPU reset, after the soft reset of an IP
block and when a file is closed. The kernel-doc of
struct amdgpu_profiler_funcs states the rules a feature has to follow
for locking, for hardware access during a reset and for runtime PM.

Patch 17 adds the UAPI: AMDGPU_PROFILER_OP_PCS with the ops
QUERY_CAPABILITIES, CREATE, DESTROY, START and STOP.

Patches 18-20 add the GFX callback that sends a PC sampling host trap,
for gfx12 and gfx12.1. Both go through MES.

Patches 21-24 add PC sampling itself: the feature with
QUERY_CAPABILITIES, the session ops CREATE, DESTROY, START and STOP,
and the host trap method on GC 12.0.0, 12.0.1 and 12.1.0.

Patches 25-27 add stochastic sampling on GC 12.1.0, and patch 28 bumps
AMDGPU_PROFILER_VERSION_NUM so that userspace can tell that the op
exists.

The sessions of a method on an XCP share one format (unit and
interval). Whether a wave records its PC is decided per GPUVM by a flag
in the first-level TMA, which START sets and STOP clears for the file.
The kernel stops the sessions on suspend, reset and device removal;
userspace has to start them again.

Every patch builds with W=1.

James Zhu (28):
  drm/amdgpu: add MES v12 firmware API definition for SEND_HOST_TRAP
  drm/amdgpu: add mes send host trap API
  drm/amdgpu: implement send_host_trap backend for gfx_v12_0
  drm/amdgpu: implement send_host_trap backend for gfx_v12_1
  drm/amdgpu: change single trap handler flags in the first-level TMA
  drm/amdgpu/userq: add a helper to remap the compute queues of a file
  drm/amdgpu: make the drm_amdgpu_profiler_args arguments 64-bit aligned
  drm/amdgpu: run the profiler ioctl inside drm_dev_enter()
  drm/amdgpu: add per-partition profiler manager
  drm/amdgpu: add per-XCP profiler features with on-demand setup
  drm/amdgpu: stop profiler features on device removal and suspend
  drm/amdgpu: stop profiler features after a GPU reset
  drm/amdgpu: stop profiler features after the soft reset of an IP block
  drm/amdgpu: release a file's use of profiler features when it is
    closed
  drm/amdgpu: add a helper for the GFX instances of an XCP
  drm/amdgpu: add amdgpu_profiler_hw_lock() for ops that stop the
    hardware
  drm/amdgpu/uapi: add the PC sampling interface to the profiler
  drm/amdgpu: add a GFX callback to trigger a PC sampling host trap
  drm/amdgpu/gfx12: implement the PC sampling host trap callback
  drm/amdgpu/gfx12.1: implement the PC sampling host trap callback
  drm/amdgpu: add the PC sampling profiler feature
  drm/amdgpu: add PC sampling sessions
  drm/amdgpu: start and stop PC sampling sessions
  drm/amdgpu: add host trap PC sampling
  drm/amdgpu: add a GFX callback and a trap flag for stochastic PC
    sampling
  drm/amdgpu/gfx12.1: implement the stochastic PC sampling callback
  drm/amdgpu: add stochastic PC sampling
  drm/amdgpu/uapi: bump the profiler version for PC sampling

 drivers/gpu/drm/amd/amdgpu/Makefile           |    2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu.h           |    8 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c    |   24 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c       |    7 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h       |   39 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c        |    3 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c       |    3 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c       |   35 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h       |   21 +
 .../gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c   | 1168 +++++++++++++++++
 .../gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h   |  101 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c  |  441 ++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h  |  133 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_trap.c      |   32 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_trap.h      |   30 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c     |   47 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h     |    1 +
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c        |   33 +
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c        |   69 +
 drivers/gpu/drm/amd/amdgpu/mes_v12_0.c        |   27 +
 drivers/gpu/drm/amd/amdgpu/mes_v12_1.c        |   28 +
 drivers/gpu/drm/amd/include/mes_v12_api_def.h |   35 +
 include/uapi/drm/amdgpu_drm.h                 |  141 +-
 23 files changed, 2408 insertions(+), 20 deletions(-)
 create mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c
 create mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h


base-commit: 09bf19a0496af6ba1d3d1c6e13642c592d4714fb
-- 
2.56.1

