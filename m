Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD8D9606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 20:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iZMCHmiK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8391D10FCBE;
	Tue,  1 Dec 2026 20:26:19 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011004.outbound.protection.outlook.com [40.107.208.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE27710FCC3
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 20:26:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zEdkrmgMj0hPXeANVZLSNoYUB9TNPnzfbF1Y0LtDomG1HYlOETXqCqx1dJVHIZvjhDI7hfCFFXD+AnhjCXiwYYuXt8TYWnYcfbOYSjAB1zNe5aN27jeFvYPKRvq8AZv8PInvSeZIPIJyC2FeeDsFOUWW72izgA665S43Ae3bGoB/Axwe+DuxUrH8cl2akT3HR+mORkTyhYBWkCrQcYgRjIUoxQyVogdO7BWTc77Op3KZoUXfGUc/4slEoEDryPfz4jPbK1pOK1mE6Om+YWwBkgxFBgg+UKTxa/RJdBJ2xpsTG9OfViqwSQoXCtSnQOTWh2p3nXm/s8N4spEAzUlSvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Lqc5RUYMIyDAXGGbY5Wcu3T+FqB2ybJKjSMBwKq9CiE=;
 b=auNsQ8pDjPT23dFOFQQMWbDVwbZc7UGIMq3K4409y2S2HENFj03k9T3CflfUFHWQNNWQqNPL6jAWREcutzhK2KlxxOJ0vyhadxJ6Goh6pwapmJ5VIAcUQsYz88PUhV1TGxZlw1zMPNEnq/ZBXrpivSabtNIrP8JvRaudqrAGxSnbpW+RFWvOM/fG/jPvZ1GI7M2zS4LtF2C8WEePo7ZP/SeI0h7S5+0SqaoH0FI4hMCxA2oecDknGGF15rezK76Nqq0ROS5XbK0mCHtD400OzTXnYiDSklg+hdOYAxHyIP7970rXygh5/3na9vCwVQgiJfcfkmhBdbzChcsiB8oLug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Lqc5RUYMIyDAXGGbY5Wcu3T+FqB2ybJKjSMBwKq9CiE=;
 b=iZMCHmiK+t4/2Uk9GmHuXMEerFFRNd6br6rapXkzb2WeSLVCpetv/xuZLX28Bfb1VgR+4pdJ4NQjX1vwooraP3ufNobyjBIrn5S/qekVcGHOolUcIE0zBRmrsiNFJNL6H8/9PcwQc9KQTnprrvzrqhH0nR+Yo+VdkgN1MczcBHc=
Received: from DS1PR06CA0024.namprd06.prod.outlook.com (2603:10b6:8:23e::11)
 by MN2PR12MB4141.namprd12.prod.outlook.com (2603:10b6:208:1d5::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 20:26:02 +0000
Received: from CH7PEPF0000001C.namprd21.prod.outlook.com
 (2603:10b6:8:23e:cafe::33) by DS1PR06CA0024.outlook.office365.com
 (2603:10b6:8:23e::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 20:26:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF0000001C.mail.protection.outlook.com (10.167.244.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Tue, 1 Dec 2026 20:26:02 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 14:26:01 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, George Zhang <george.zhang@amd.com>
Subject: [PATCH v2 00/30] DC Patches for Nov 30 2026
Date: Tue, 1 Dec 2026 15:22:34 -0500
Message-ID: <20261201202451.463794-2-george.zhang@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001C:EE_|MN2PR12MB4141:EE_
X-MS-Office365-Filtering-Correlation-Id: ba1c9423-7aa3-42d3-dd49-08df4fe95167
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|18002099003|3023799007|11063799006|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261021121427099003|261102123227099003|261021123027099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: IBNb2z3AnF1yIbAcAsFi9Yo2oV4saqK6fN45DtYuL7WsRVeo0iEFQipHiR2WEdkRUijLFvSzKtlJFNxXMLvvOQieEPKKuxKU0Tpbsfqm040zcaIJkehjiJ1m2uwQeQAEVtsQ3UHfQK8WmuB6VyY319TFjg8uyqbg9OSvX2YUYN+0JtBscqvB05IVFUF72QKLtT5A13xE9qb4WWDyrFiBOEt5ISEQUl/evZzcO/WQFLbYUaFAJUtwzJzHcWNQY2xANjXD+0yveqMssxXvLXnOklJrfVAAkf8+DKLAtGxBhXA7a5uxqfK+wMUkm6R8syY0igDnHhvtIuFtoFX/1yIqEr3x2gS7kz6T66SN171iN7X9gbo/BqsUS61Y2MSD6H6uk8yZKJXTdXCjGF9+Z0txQ3owH4nzeavH+GzXTyWZyP3dRC9xsdRz/Igp02REqDKRrKrMRcSwjfwYfrBEnwCpPfY11Cb4owRFah66psvRVUrzAGufEpZdp3juKwM+za4ODCx1rFZKu6Be60BS5wImEXY+tiI27N3LeDIEbTJfP+ysMy/GoHVnYQFo4A2GEXJU3x6l5DEjn2cAlBg661h1WPucovqZSFgmYCp6Zdw+/gyr7WL79Uy8nqs14KSizycM5BuCaGWY5tm0ENeD+HYd86ESnsjvVMFucc8j0aijWaU=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(18002099003)(3023799007)(11063799006)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261022105027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: J3+ppI++VC2RtdTLQ2vR4fvjZLCjZYb66vKyB2kkE17dcYktK5KGLVgvnfcxGIq2D0pycH/bv6mF9AvdS47EH/7nz4pkInFsTHbkY1LYerbS48pC0WgIn4aPeQ2xES+BUChcTC/KUAq13Hp/FTgL0l6qeFtFcLPYVYrOzUzbeojaqCxdhk+rkLtbNPBLEA7TUsReUqJeqAf5otQ1EkCR1Js/TZ44lHyN/FxMqJkFdzxV5Jwgp3v9MfTaEJW0cxBSzyolY7solkMc6vmbm0iqF8I41EpzYWAuguhhRQGluMFw4tgbk0EOMzUqaX3MIAkh+ZQzLPybCf6oeNt+eilap6MYcCoO06WOHXESsyGZTJIei78H83WwYe795IdpdEC3n/sDlxSRQgs6DyfgOWxzd8bHIiOVabdJxsxa1xo50v8rX6Uz+RD4roHCY8icIOVS
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:26:02.0349 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ba1c9423-7aa3-42d3-dd49-08df4fe95167
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF0000001C.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4141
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

This version brings along the following updates:
- Harden AUX handling: clamp the AUX reply length as unsigned, keep the
  DPCD read result signed in the MST ISR, and copy only the status byte
  on a DMUB AUX write status retry, with a test for the reply copy
- Cast the clamped rate conversion
- Make BLS sequences compliant: split HWSS_CURSOR_LOCK into flat BLS
  operations and make DPP_SET_INPUT_TRANSFER_FUNC BLS compliant
- Account for downspread and DFS in clock validation and read the max
  LSDMA bandwidth from DMU
- Precompute EASF lookup thresholds
- Add pipe init to core2
- Fix HDMI FRL no_timeout behavior
- Re-enable driver-controlled HUBP/DPP power gating on DCN42 and DCN42b
- DC2: program DSC on one stream, program YCbCr output, flip every DPP
  pipe of the stream, skip streams with no OTG master, and sync OTG
  timing in the non-seamless commit
- DC2: add a per-ASIC default for DC2 selection and report BLS step
  overflow behind a debug option
- Disable Replay and PSR across GPU reset and correctly block Panel
  Replay on MST
- Cover gamma 2.4 and 2.6 on the wide curve
- Improve P-state admissibility logic and revoke alternate channel
  P-State before pipe teardown
- Refactor Max VStartup calculations for DCN6
- Add VRR support on direct MST sinks
- Move shared dcn401 builder code to its own file

v2: Fixed the incorrect cover letter and added missing patches from v1

Charlene Liu (1):
  drm/amd/display: enable dcn42b hubp/dpp pg control from driver side

Dillon Varone (2):
  drm/amd/display: Refactor Max VStartup calculations for DCN6
  drm/amd/display: Improve P-state admissability logic

Fangzhi Zuo (1):
  drm/amd/display: VRR Support on Direct MST Sinks

Harry Wentland (1):
  drm/amd/display: cover gamma 2.4 and 2.6 on the wide curve

Ilya Bakoulin (2):
  drm/amd/display: Account for downspread and DFS in clock validation
  drm/amd/display: Fix HDMI FRL no_timeout behavior

Ivan Lipski (2):
  drm/amd/display: Read max LSDMA BW from DMU
  drm/amd/display: Revoke alternate channel P-State before pipe teardown

James Lin (2):
  drm/amd/display: cast clamped rate conversion
  drm/amd/display: Allow disabling CRC capture when the stream is gone

Leo Chen (1):
  drm/amd/display: Re-enable HUBP/DPP Driver PG on DCN42

Peichen Huang (1):
  drm/amd/display: block pr in mst right

Piotr Maziarz (1):
  drm/amd/display: Split HWSS_CURSOR_LOCK into flat BLS operations

Rafal Ostrowski (1):
  drm/amd/display: Make DPP_SET_INPUT_TRANSFER_FUNC BLS compliant

Taimur Hassan (1):
  drm/amd/display: Promote DC to 3.2.410

Tom Chung (4):
  drm/amd/display: clamp AUX reply length as unsigned
  drm/amd/display: keep the DPCD read result signed in the MST ISR
  drm/amd/display: copy only the status byte on a DMUB AUX write status
    retry
  drm/amd/display: test the DMUB AUX write status reply copy

Tomasz Siemek (2):
  drm/amd/display: Add pipe init to core2
  drm/amd/display: Add a per-ASIC default for the DC2 selection

Tony Cheng (7):
  drm/amd/display: Program DSC on one stream in DC2
  drm/amd/display: Flip every DPP pipe of the stream in DC2
  drm/amd/display: Report a DC2 BLS step overflow behind a debug option
  drm/amd/display: Program YCbCr output in DC2
  drm/amd/display: Skip a stream with no OTG master in DC2
  drm/amd/display: Sync OTG timing in the DC2 non-seamless commit
  drm/amd/display: Move shared dcn401 builder code to its own file

deguo (1):
  drm/amd/display: Precompute EASF lookup thresholds

 .../display/amdgpu_dm/amdgpu_dm_connector.c   |   44 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_crc.c |   12 +-
 .../amd/display/amdgpu_dm/amdgpu_dm_dmub.c    |    8 +-
 .../display/amdgpu_dm/amdgpu_dm_mst_types.c   |    5 +-
 .../tests/amdgpu_dm_connector_test.c          |  130 ++
 .../amdgpu_dm/tests/amdgpu_dm_crc_test.c      |    4 +-
 .../amdgpu_dm/tests/amdgpu_dm_dmub_test.c     |   81 +
 .../tests/amdgpu_dm_mst_types_test.c          |    2 +
 drivers/gpu/drm/amd/display/dc/Makefile       |    1 +
 .../amd/display/dc/bls_builder/bls_builder.c  |    2 +-
 .../amd/display/dc/bls_builder/bls_builder.h  |    5 +
 .../dc/bls_builder/bls_builder_internal.h     |    3 +-
 .../bls_builder/bls_builder_private_types.h   |    9 +-
 .../dc/bls_builder/dcn401_builder_internal.c  | 1817 +++++++++++++++++
 .../dc/bls_builder/dcn401_builder_internal.h  |    8 +
 .../dc/bls_builder/dcn401_init_builder.c      |   16 +-
 .../bls_builder/dcn401_init_builder_legacy.c  |    2 +-
 .../bls_builder/dcn401_non_seamless_builder.c |  125 +-
 .../dc/bls_builder/dcn401_seamless_builder.c  | 1755 +---------------
 .../display/dc/bls_executor/bls_executor.c    |  175 +-
 .../display/dc/clk_mgr/dcn60/dcn60_clk_mgr.c  |   35 +-
 .../drm/amd/display/dc/core/dc_hw_sequencer.c |  305 ++-
 .../gpu/drm/amd/display/dc/core2/dc_core2.c   |   45 +-
 .../gpu/drm/amd/display/dc/core2/dc_core2.h   |    8 +
 .../drm/amd/display/dc/core2/dc_core2_init.c  |   71 +-
 drivers/gpu/drm/amd/display/dc/dc.h           |    4 +-
 .../amd/display/dc/dc_api_dispatch/api_shim.c |   30 +-
 .../amd/display/dc/dc_api_dispatch/api_shim.h |    1 +
 .../amd/display/dc/dcn10/dcn10_cm_common.c    |    4 +-
 .../amd/display/dc/dcn30/dcn30_cm_common.c    |    2 +
 .../dml2_0/dml21/src/dml2_cga/dml2_cga_dcn6.c |   43 +-
 .../dml2_core_dcn5_funcs_mode_support.c       |   11 +-
 .../src/dml2_core/dml2_core_dcn6_calcs.h      |    6 +-
 .../dml2_core/dml2_core_dcn6_calcs_dchub.c    |   19 +-
 .../dml2_core/dml2_core_dcn6_calcs_dchub.h    |    6 +-
 .../dml2_core_dcn6_funcs_initialize.c         |    3 +
 .../dml2_core_dcn6_funcs_mode_support.c       |   18 +-
 .../src/dml2_core/dml2_core_shared_types.h    |    1 +
 .../dml2_pmo/dml2_pmo_dcn6_stage_optimizers.c |   20 +-
 .../src/inc/dml2_internal_shared_types.h      |    2 +
 .../display/dc/hubbub/dcn10/dcn10_hubbub.c    |    1 +
 .../display/dc/hubbub/dcn20/dcn20_hubbub.c    |    1 +
 .../display/dc/hubbub/dcn201/dcn201_hubbub.c  |    1 +
 .../display/dc/hubbub/dcn21/dcn21_hubbub.c    |    1 +
 .../display/dc/hubbub/dcn30/dcn30_hubbub.c    |    3 +-
 .../display/dc/hubbub/dcn301/dcn301_hubbub.c  |    1 +
 .../display/dc/hubbub/dcn31/dcn31_hubbub.c    |    3 +-
 .../display/dc/hubbub/dcn32/dcn32_hubbub.c    |    3 +-
 .../display/dc/hubbub/dcn35/dcn35_hubbub.c    |    3 +-
 .../display/dc/hubbub/dcn401/dcn401_hubbub.c  |    3 +-
 .../display/dc/hubbub/dcn42/dcn42_hubbub.c    |    3 +-
 .../display/dc/hubbub/dcn60/dcn60_hubbub.c    |    1 +
 .../amd/display/dc/hwss/dce110/dce110_hwseq.c |   19 +-
 .../amd/display/dc/hwss/dcn10/dcn10_hwseq.c   |  133 +-
 .../amd/display/dc/hwss/dcn10/dcn10_hwseq.h   |    2 +
 .../amd/display/dc/hwss/dcn10/dcn10_init.c    |    1 +
 .../amd/display/dc/hwss/dcn20/dcn20_hwseq.c   |   45 +-
 .../amd/display/dc/hwss/dcn20/dcn20_hwseq.h   |    5 +-
 .../amd/display/dc/hwss/dcn20/dcn20_init.c    |    1 +
 .../amd/display/dc/hwss/dcn201/dcn201_init.c  |    1 +
 .../amd/display/dc/hwss/dcn21/dcn21_init.c    |    1 +
 .../amd/display/dc/hwss/dcn30/dcn30_hwseq.c   |   32 +-
 .../amd/display/dc/hwss/dcn30/dcn30_hwseq.h   |    2 +-
 .../amd/display/dc/hwss/dcn30/dcn30_init.c    |    1 +
 .../amd/display/dc/hwss/dcn301/dcn301_init.c  |    1 +
 .../amd/display/dc/hwss/dcn31/dcn31_init.c    |    1 +
 .../amd/display/dc/hwss/dcn314/dcn314_init.c  |    1 +
 .../amd/display/dc/hwss/dcn32/dcn32_hwseq.c   |  102 +-
 .../amd/display/dc/hwss/dcn32/dcn32_hwseq.h   |    5 +-
 .../amd/display/dc/hwss/dcn32/dcn32_init.c    |    1 +
 .../amd/display/dc/hwss/dcn35/dcn35_hwseq.c   |    3 +-
 .../amd/display/dc/hwss/dcn35/dcn35_init.c    |    1 +
 .../amd/display/dc/hwss/dcn351/dcn351_init.c  |    1 +
 .../amd/display/dc/hwss/dcn401/dcn401_hwseq.c |   74 +-
 .../amd/display/dc/hwss/dcn401/dcn401_hwseq.h |    5 +-
 .../amd/display/dc/hwss/dcn401/dcn401_init.c  |    3 +-
 .../amd/display/dc/hwss/dcn42/dcn42_hwseq.c   |   56 +-
 .../amd/display/dc/hwss/dcn42/dcn42_hwseq.h   |   13 +-
 .../amd/display/dc/hwss/dcn42/dcn42_init.c    |    1 +
 .../amd/display/dc/hwss/dcn60/dcn60_hwseq.c   |   33 +-
 .../amd/display/dc/hwss/dcn60/dcn60_hwseq.h   |    2 +-
 .../amd/display/dc/hwss/dcn60/dcn60_init.c    |    1 +
 .../drm/amd/display/dc/hwss/hw_sequencer.h    |  172 +-
 .../display/dc/hwss/hw_sequencer_private.h    |   22 +-
 .../gpu/drm/amd/display/dc/inc/core_types.h   |    2 -
 .../amd/display/dc/inc/dc_core_interface.h    |   14 +-
 .../gpu/drm/amd/display/dc/inc/hw/dchubbub.h  |    1 +
 .../gpu/drm/amd/display/dc/inc/hw/hw_shared.h |    2 +
 .../drm/amd/display/dc/link/link_dpms_v1.c    |    1 +
 .../dc/link/protocols/link_dp_panel_replay.c  |   20 +-
 .../display/dc/link/protocols/link_hdmi_frl.c |   25 +-
 .../display/dc/link/protocols/link_hdmi_frl.h |    1 +
 .../dc/resource/dcn42/dcn42_resource.c        |    4 +-
 .../dc/resource/dcn42b/dcn42b_resource.c      |    4 +-
 .../dcn60/dcn60_soc_and_ip_translator.c       |    2 +
 .../display/dc/sspl/dc_spl_scl_easf_filters.c |  478 ++---
 .../display/dc/sspl/dc_spl_scl_easf_filters.h |    3 +-
 .../workaround_manager/workaround_manager.c   |  122 +-
 .../amd/display/modules/freesync/freesync.c   |    2 +-
 99 files changed, 3748 insertions(+), 2536 deletions(-)
 create mode 100644 drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.c

--
2.56.1

