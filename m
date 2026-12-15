Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB12E606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=W90DE3SL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4941810FEE8;
	Tue, 15 Dec 2026 21:09:29 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012025.outbound.protection.outlook.com [52.101.53.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C319A10FEE8
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:09:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EhaDksf8MF3A6YG/SHs6dZ9Ptq54uB+0pkf9h14HYpfuqg3jqKGAdMk7+qOCFk9D5fNlAW4DS4T7aEabL4TJiX1QqB98/VkpApwTNPE3O7ugSi+2v/5/egVJnZbH3bbXJ/X3YsmfEcPowV+ANHtfeNyBt4FvG1lCKQ/JJmjclAKnYA4eyG9iD8qI5uj/Ci6IChtpjOX7e83cshCJ98fdjweweMWFXE3iaXadkNaOkM+inlz5sFwS6XG54hoUCpBoVlFuq+qsxLk1LFVM2QwV7VEI/PF3ZNhK1yio54qhxOv5PtNboI1gmbOoNGsh1R8qcrvkg+3yRTGgm4xgcm6yrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JLj3sXTtX5RPA8mll8boeNIHBYQrwlBWQY95S8a9u4g=;
 b=Eqh8Pt5ToDFNLz0r7Cc/Kbg6/i1v7UU0xmETArY22tMsbP/PJu508Zyf/3ZbI7nGeHE+jOMGXenlWOrXGyqAMBImfmDTCXxW5O/0EYZhvOk3vccBIed68m7W2dajz8EjlrEzVjoKJno3sqnoxTxW90V3iJb2qRzzJtKGyWGhd3/0CLKIIupsenxs1Vh+kZ5cARd1db1LmZ61h5sDB101Kc7BXJ3gvWM0R/YWT+bgJTRibROc8BgOKtVbklUsjSh09B6kUOtV/yIYe/c39EDCCpnx5/5gEopfISgvCqxrZz/uyeuD/Yo0K4AS/t3hWh5xYY/3acEgRgyMknxsz4hVxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JLj3sXTtX5RPA8mll8boeNIHBYQrwlBWQY95S8a9u4g=;
 b=W90DE3SLHzcYk2y6MGfSFjT+m8GzTMKDR6CLhjMBWBVUNQQwjykddg1ga+tW1uhQgS4xZDfw5pHquW0jNFVNMO7P7FuFRlGu1XJWCMkm3WUU24YCh2DoYoHyFpjGEqMS38xpx5gnJjUhiU5XSDI2BdCIcpMTt2rTN63AO/0wCP8=
Received: from PH7PR02CA0029.namprd02.prod.outlook.com (2603:10b6:510:33d::6)
 by DS5PPF5C5D42165.namprd12.prod.outlook.com (2603:10b6:f:fc00::64f)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 21:09:16 +0000
Received: from SJ1PEPF000037B5.namprd05.prod.outlook.com
 (2603:10b6:510:33d:cafe::50) by PH7PR02CA0029.outlook.office365.com
 (2603:10b6:510:33d::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 21:09:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037B5.mail.protection.outlook.com (10.167.244.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:09:15 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:09:14 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>
Subject: [PATCH 00/29] DC Patches December 14, 2026
Date: Tue, 15 Dec 2026 16:08:19 -0500
Message-ID: <cover.1797368165.git.dmitry.artemenko@amd.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B5:EE_|DS5PPF5C5D42165:EE_
X-MS-Office365-Filtering-Correlation-Id: 03502a58-5436-4ec1-039e-08df5aefad36
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|30052699003|1800799024|82310400026|18002099003|261022075727099003|10067099003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: nS4Duxuru/Cg9ruLEqCBx/xFGeCkMkBsJJFPZBesBA8M0bNlutLy+Oa/XqMk3JWyQ7fEMqv8U4OxD72mAv23qd4Y3TxvSszatJjRdvqDIIqSE/vnrS2neS92qAsIoJqmqjXQPpwU75st+mM7ojlOCnQewW4CzfnBBX9VSYp6kcVuAjDAIgAIM6VcZ6MR8IH0jrOKbA6l7hCE2rPY9XhzaDioqeBV6NSsJnchbxH3qnrgInH2cuib0iMkovo07TpPBTnaVF0YyDacQNUBTFrQRZE5ZM3hVkzzWopSfFnS3D76VFEAutbgbtm2lOa5qteJCKSnVQp7g6uoYgC/1tPKKbcju3NKvSzKeENh6Vr294FNSg/QoNFPnDtb/3SVPsiOwH5Ln6YTzO/EK7HZcQMZzlRyZZSMswJOXa9/gTibbbGg/rCHBWc5timHgYn/+uu+55YwAfrrVUHDQn7tDpR+yZBIQ8g5r5tmJ3CzLvmdOlHXxPHxWCj74B1W2YMivPxC0+jngLikcQwmt8Ki5SCNkdBYEWoxvVAURrLaviPVJ5mXgdv6t/OFGCEPe6z06YBLbPnRDDprIPh7L5l7jTgpAv5IqQmFYeOIccrLMAJiyNvJeUgIDFbprP8E7DKx5NCIOgV0GYBt68RZi3V/bMgE3FVkqtLSaI/bTd1KsrK5sboQZhCvQcbi070TR3Z6gRrJDL3YJQyvBp0gotrzTzwAmQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(30052699003)(1800799024)(82310400026)(18002099003)(261022075727099003)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: E8jYpmNOxrrQpEkjDr6qx9gZB0n/2KYuKo+KAk0JgIlo6GP3z0+Z61vP7A/na8bMZIo/UCZ/Q66PYRQIOqgT94W5goW5jLnAHqAoYvg4/mrNg75pLE+Y9ZT02YYHXHYxK4rZMJpgoV1/bQKQgJ7mrJodi2SiFP/GysGygtZi/ixxPd6yZrKk1yCXYlNT0tuiVHJfkPNBalQg3GCEpiP6rFmPllLPKNOxFdoMGA2WR3lrkvV15+OYo0QALxvrxuPZ34Z89x7yqXWdl3Xd0/dNmlb9GQgMvjZKCMwLoCAIxdibeh2sE40+kZ/y1BjvJ6riXQuaH66JylWxBajymYwZ/v4ELQozvCsnnxokVObUkL8xrbZMT/csbXhxIuA3bS5iT65DTlub1sH6/rto7PAmzNz2hlMr8B2DrfkbgyKAJ1ikpjwKZqjKw3OqbO1/R/3j
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:09:15.8814 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 03502a58-5436-4ec1-039e-08df5aefad36
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPF5C5D42165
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

This DC patchset brings improvements in multiple areas. In summary, we have:

* Report alt-channel support in capabilities debugfs and probe latency
  sample count
* Only offer the ABM property when ABM can work and use the same check
  for panel_power_savings
* Disable temporary DCN60 UTM overrides
* Update reporting of P-state support for mandatory P-states
* Fix HPO HDMI DME instance on DCN42
* Set DPIA callbacks on minimal encoders
* Split cursor attribute, cursor position and output CSC programming
  into BLS block steps and add runtime logs for BLS sequences
* Add Smart Power OLED pause command
* Remove unused P-state force opcode
* Set DCFCLK hard min on DCN315 low power entry
* Fix DCN42B resource count mismatches
* Move info frame programming out of ASIC HWSS callbacks
* Fix uninitialized variable in DCN6 watermark calculation
* Rename DM_ISM_EVENT_BEGIN/END_CURSOR_UPDATE
* Disable/enable replay across GPU reset and add KUnit tests for the
  replay reset paths
* Report whether a cursor update is waiting for VUPDATE and read that
  status through the hardware sequencer
* Refactor TG_LOCK HWSS opcode
* Add SCALING_FILTER plane property
* Remove unused dcn10_dwb.h
* Disallow P-state during urgent probes and do not force urgency while
  P-state is off

Cc: Dan Wheeler <daniel.wheeler@amd.com>

Alex Hung (1):
  drm/amd/display: Remove unused dcn10_dwb.h

Austin Zheng (1):
  drm/amd/display: Update Reporting Of P-state Support For Mandatory
    P-states

Chenyu Chen (2):
  drm/amd/display: Only offer the ABM property when ABM can work
  drm/amd/display: Use the same ABM check for panel_power_savings

Cruise Hung (1):
  drm/amd/display: Set DPIA callbacks on minimal encoders

Deshui Guo (2):
  drm/amd/display: Add Smart Power OLED pause command
  drm/amd/display: Set DCFCLK hard min on DCN315 low power entry

Dillon Varone (1):
  drm/amd/display: Add runtime logs for BLS sequences

Gabe Teeger (1):
  drm/amd/display: Fix DCN42B resource count mismatches

Gabriel Abarca (1):
  drm/amd/display: Fix uninitialized variable in DCN6 watermark
    calculation

George Zhang (3):
  drm/amd/display: Rename DM_ISM_EVENT_BEGIN/END_CURSOR_UPDATE
  drm/amd/display: Disable/enable replay across GPU reset
  drm/amd/display: Add KUnit tests for the replay reset paths

Harry Wentland (1):
  drm/amd/display: Add SCALING_FILTER plane property

Ivan Lipski (1):
  drm/amd/display: report alt-channel support in capabilities debugfs

Ovidiu Bunea (1):
  drm/amd/display: Fix HPO HDMI DME instance on DCN42

Piotr Maziarz (3):
  drm/amd/display: Split cursor attribute programming into BLS block
    steps
  drm/amd/display: Split output CSC programming into BLS block steps
  drm/amd/display: Split cursor position programming into BLS block
    steps

Rafal Ostrowski (2):
  drm/amd/display: Remove unused P-state force opcode
  drm/amd/display: Refactor TG_LOCK HWSS opcode

Taimur Hassan (3):
  drm/amd/display: Report whether a cursor update is waiting for VUPDATE
  drm/amd/display: Read the cursor update status through the hardware
    sequencer
  drm/amd/display: Promote DC to 3.2.412

Tomasz Siemek (1):
  drm/amd/display: Move info frame programming out of ASIC HWSS
    callbacks

Wenjing Liu (4):
  drm/amd/display: Report probe latency sample count
  drm/amd/display: Disable temporary DCN60 UTM overrides
  drm/amd/display: Disallow P-state during urgent probes
  drm/amd/display: Do not force urgency while P-state is off

 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c |  32 +-
 .../display/amdgpu_dm/amdgpu_dm_backlight.c   |  34 +-
 .../amd/display/amdgpu_dm/amdgpu_dm_debugfs.c |   7 +
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c |  64 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_ism.h |  18 +-
 .../amd/display/amdgpu_dm/amdgpu_dm_plane.c   |  38 +-
 .../tests/amdgpu_dm_backlight_test.c          | 448 ++++++++-
 .../amdgpu_dm/tests/amdgpu_dm_ism_test.c      |  92 +-
 .../amdgpu_dm/tests/amdgpu_dm_plane_test.c    |  97 ++
 .../display/amdgpu_dm/tests/amdgpu_dm_test.c  |  81 ++
 .../dc/bls_builder/dcn401_builder_internal.c  |   2 +-
 .../display/dc/bls_executor/bls_executor.c    |  48 +-
 .../dc/clk_mgr/dcn315/dcn315_clk_mgr.c        |   8 +
 .../display/dc/clk_mgr/dcn60/dcn60_clk_mgr.c  |   4 +-
 drivers/gpu/drm/amd/display/dc/core/dc.c      |  51 +-
 .../drm/amd/display/dc/core/dc_hw_sequencer.c | 861 +++++++++++++-----
 .../gpu/drm/amd/display/dc/core/dc_resource.c |  42 +-
 .../gpu/drm/amd/display/dc/core/dc_stream.c   |  36 +
 drivers/gpu/drm/amd/display/dc/dc.h           |   7 +-
 drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c  |  30 +
 drivers/gpu/drm/amd/display/dc/dc_dmub_srv.h  |  13 +
 drivers/gpu/drm/amd/display/dc/dc_probe.h     |   4 +-
 drivers/gpu/drm/amd/display/dc/dc_stream.h    |  14 +
 .../gpu/drm/amd/display/dc/dcn10/dcn10_dwb.h  | 267 ------
 .../dc/dio/dcn20/dcn20_stream_encoder.c       |   2 +-
 .../dc/dio/dcn30/dcn30_dio_stream_encoder.c   |   2 +-
 .../dc/dio/dcn30/dcn30_dio_stream_encoder.h   |   2 +-
 .../dc/dio/dcn314/dcn314_dio_stream_encoder.h |   2 +-
 .../dc/dio/dcn35/dcn35_dio_stream_encoder.c   |  37 +-
 .../dc/dio/dcn35/dcn35_dio_stream_encoder.h   |   2 +-
 .../dc/dio/dcn42/dcn42_dio_link_encoder.c     |  16 +
 .../dc/dio/dcn42/dcn42_dio_link_encoder.h     |   9 +
 .../dc/dio/dcn42/dcn42_dio_stream_encoder.c   |  24 +-
 .../dml2_core/dml2_core_dcn6_calcs_dchub.c    |   1 +
 .../dml2_pmo/dml2_pmo_dcn6_stage_optimizers.c |  46 +-
 .../hpo/dcn31/dcn31_hpo_dp_stream_encoder.c   |   2 +-
 .../display/dc/hubbub/dcn60/dcn60_hubbub.c    |  21 +-
 .../drm/amd/display/dc/hwss/dce/dce_hwseq.c   |  15 +-
 .../drm/amd/display/dc/hwss/dce/dce_hwseq.h   |   4 +-
 .../amd/display/dc/hwss/dce110/dce110_hwseq.c |  36 +-
 .../amd/display/dc/hwss/dce110/dce110_hwseq.h |   2 -
 .../amd/display/dc/hwss/dcn10/dcn10_hwseq.c   |  26 +-
 .../amd/display/dc/hwss/dcn10/dcn10_hwseq.h   |   4 +-
 .../amd/display/dc/hwss/dcn10/dcn10_init.c    |   3 +-
 .../amd/display/dc/hwss/dcn20/dcn20_hwseq.c   |  43 +-
 .../amd/display/dc/hwss/dcn20/dcn20_hwseq.h   |   2 +-
 .../amd/display/dc/hwss/dcn20/dcn20_init.c    |   2 +-
 .../amd/display/dc/hwss/dcn201/dcn201_hwseq.c |  18 +-
 .../amd/display/dc/hwss/dcn201/dcn201_hwseq.h |   4 +-
 .../amd/display/dc/hwss/dcn201/dcn201_init.c  |   4 +-
 .../amd/display/dc/hwss/dcn21/dcn21_init.c    |   2 +-
 .../amd/display/dc/hwss/dcn30/dcn30_hwseq.c   |  39 -
 .../amd/display/dc/hwss/dcn30/dcn30_hwseq.h   |   1 -
 .../amd/display/dc/hwss/dcn30/dcn30_init.c    |   2 +-
 .../amd/display/dc/hwss/dcn301/dcn301_init.c  |   2 +-
 .../amd/display/dc/hwss/dcn31/dcn31_hwseq.c   |  54 --
 .../amd/display/dc/hwss/dcn31/dcn31_hwseq.h   |   2 -
 .../amd/display/dc/hwss/dcn31/dcn31_init.c    |   2 +-
 .../amd/display/dc/hwss/dcn314/dcn314_init.c  |   2 +-
 .../amd/display/dc/hwss/dcn32/dcn32_init.c    |   2 +-
 .../amd/display/dc/hwss/dcn35/dcn35_init.c    |   2 +-
 .../amd/display/dc/hwss/dcn351/dcn351_init.c  |   2 +-
 .../amd/display/dc/hwss/dcn401/dcn401_hwseq.c |  15 +-
 .../amd/display/dc/hwss/dcn401/dcn401_init.c  |   2 +-
 .../amd/display/dc/hwss/dcn42/dcn42_init.c    |   2 +-
 .../amd/display/dc/hwss/dcn42b/dcn42b_hwseq.c | 128 ++-
 .../amd/display/dc/hwss/dcn50/dcn50_hwseq.c   |   4 +-
 .../amd/display/dc/hwss/dcn60/dcn60_hwseq.c   |  16 +
 .../amd/display/dc/hwss/dcn60/dcn60_hwseq.h   |   2 +
 .../amd/display/dc/hwss/dcn60/dcn60_init.c    |   3 +-
 .../drm/amd/display/dc/hwss/hw_sequencer.h    | 272 ++++--
 .../display/dc/hwss/hw_sequencer_private.h    |   2 +
 .../amd/display/dc/inc/hw/stream_encoder.h    |   4 +-
 .../amd/display/dc/inc/hw/timing_generator.h  |   1 +
 .../display/dc/link/accessories/link_dp_cts.c |   2 +-
 .../drm/amd/display/dc/link/link_dpms_v1.c    |   2 +-
 .../display/dc/link/protocols/link_hdmi_frl.c |   2 +-
 .../amd/display/dc/optc/dcn20/dcn20_optc.c    |  14 +
 .../amd/display/dc/optc/dcn20/dcn20_optc.h    |   1 +
 .../amd/display/dc/optc/dcn30/dcn30_optc.c    |   1 +
 .../amd/display/dc/optc/dcn301/dcn301_optc.c  |   1 +
 .../amd/display/dc/optc/dcn31/dcn31_optc.c    |   1 +
 .../amd/display/dc/optc/dcn314/dcn314_optc.c  |   1 +
 .../amd/display/dc/optc/dcn32/dcn32_optc.c    |   1 +
 .../amd/display/dc/optc/dcn35/dcn35_optc.c    |   1 +
 .../amd/display/dc/optc/dcn401/dcn401_optc.c  |   1 +
 .../amd/display/dc/optc/dcn42/dcn42_optc.c    |   1 +
 .../amd/display/dc/optc/dcn60/dcn60_optc.c    |   1 +
 .../amd/display/dc/pg/dcn42/dcn42_pg_cntl.h   |   2 +-
 .../dc/resource/dcn10/dcn10_resource.c        |   2 -
 .../dc/resource/dcn35/dcn35_resource.h        |   1 +
 .../dc/resource/dcn42/dcn42_resource.c        |   7 +-
 .../dc/resource/dcn42b/dcn42b_resource.c      |  79 +-
 .../dc/resource/dcn60/dcn60_resource.c        |   7 +
 94 files changed, 2369 insertions(+), 949 deletions(-)
 delete mode 100644 drivers/gpu/drm/amd/display/dc/dcn10/dcn10_dwb.h

-- 
2.53.0

