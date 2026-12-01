Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8889B606A331
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 19:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QRMlszbd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3016410E624;
	Tue,  1 Dec 2026 19:03:14 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010058.outbound.protection.outlook.com [52.101.85.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1033C10E624
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 19:03:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vm1DGtHyxW0AXu7hNfFfmbyC0qC9bO39EDGLSKadGiDBOTHfTZbcTjn8LLQenSync22Lt+LPyZqoLEY3Z9KqxAlUJrHxH42QH08aFQ8gIwDe55BnjXWc66/ZkqIrLpu7HAnC2pztpyADIIibdmoE0EBKAyRTRaE5ul2nLM24PLJ33FhM+oqiGuBKgQoke1MLko9N1q0Pg1bPTwyrszIAAag60BT2lQvT7eUDI3C510W6j7X3vRXb+wxWwQQfILNkpJBnLcI7jIqw7CWuXFR3rpT/qp7xEOwuFJPBhhZVZ86PxunE8O52scADnhJ/214B7WQLy5pqaHPDFdaF6nYFtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j6cG+RaKpz6Rr8LSpzb+PWFWKzhTNdYwU8LQwE/tySg=;
 b=JypYq5wPgP3KBUsMgsfWhFkmumfhEpNChXlMZ9iHYVNGjxr48W2JLJxS1ZzmXccIUH7ECZ2R6vdU5y1mJ5ojyMUHzVGFVjjuMXd2ICrsN58Q6TrxuxyJBJuhpL1dAeCKfxWSITNJ8KIqW5ENtZgguEGvmJsl+X1b8puRfCFAqlLc7S+VJI4YYI/dYL/yZ6zDA9KKFcux0nQ3c/PTboV/JljmdO6mVh2sj0HbiwR1clQyv09Zul5szPiBXUhNBywGAefTs17f2623hoFvDq40tJIVvKAFoN20TaJy3zGyZ6tmFl0zpD1eTx/NAPh8qXOrVytMXI1oYbpbBCWfHLWJYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=temperror (sender ip
 is 165.204.84.17)
 smtp.rcpttodomain=lists.freedesktop.org
 smtp.mailfrom=amd.com; dmarc=temperror action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j6cG+RaKpz6Rr8LSpzb+PWFWKzhTNdYwU8LQwE/tySg=;
 b=QRMlszbd3iuaVLcVprVRl5UnI7Xrho9dILzIXOLSkn4a4qhHYo8b2EvPjSmRG3wsYZaxiHgV9/n6CLPx+2Mph7T5n/+bgS4u/lQAYmTxwX3YJoNS68ko3LX8czJP6YJbzm35Bfz7cf73yARIp37BHIGx0Xq1WfVdD4FLz8E57js=
Received: from DM6PR12CA0025.namprd12.prod.outlook.com (2603:10b6:5:1c0::33)
 by DS0PR12MB999104.namprd12.prod.outlook.com (2603:10b6:8:2fe::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 19:03:04 +0000
Received: from DM3PEPF000265B3.namprd02.prod.outlook.com
 (2603:10b6:5:1c0:cafe::6c) by DM6PR12CA0025.outlook.office365.com
 (2603:10b6:5:1c0::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 19:03:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=temperror
 (sender IP is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not
 signed) header.d=none;dmarc=temperror action=none header.from=amd.com;
Received-SPF: TempError (protection.outlook.com: error in processing during
 lookup of amd.com: DNS Timeout)
Received: from satlexmb07.amd.com (165.204.84.17) by
 DM3PEPF000265B3.mail.protection.outlook.com (10.167.23.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 19:03:02 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 13:02:59 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, George Zhang <george.zhang@amd.com>
Subject: [PATCH 00/30] DC Patches for Nov 30 2026
Date: Tue, 1 Dec 2026 13:57:36 -0500
Message-ID: <20261201190245.360906-1-george.zhang@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B3:EE_|DS0PR12MB999104:EE_
X-MS-Office365-Filtering-Correlation-Id: b97d7dfb-8031-4d29-ee09-08df4fddb9a2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|10067099003|260925021311599003|56012099006|260925021911599003|260925022911599003|11063799006|261022075727099003|261022113327099003|261022105027099003|261009223027099003|261021121427099003|261021123027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info: 64VbHG423r8ePS+ZRXidDMjluevoRbIQ1D85drJ2SyTh3r7x8Bv76F0ahVMyAsAeMU2my2nkhm42Gk6DaApO+YxKyIr+6zD9wy4IzdYO2ymEOqCakSu3tGBdOrcgrJ/7qFNpDl0eTyFzOZZD69iYHjWgO1LdqPDqJg9ZNuWp8IZ7OEzmQvgIDQ+m0AVENGiWThP3qqFLLKWMi7YZKyGaZJM9bv8rbiZ1ggcaSuQCXlkyjbAfCBOpmk7eh1nLTLNHdcQk33mkhJoPJcLgWtdn7CGc+3R7bg7PRerH3LeK3IdS1Df802wvCnECxCkIUsk8Mswe4ZTVNbZ/ECtbtrb7PGTTrK8Hp1+BylsEJ1wVu7ZhfJp46sSmYGND+7svkCbVNstApssMx0S7t0teM3mzZYC1Pt736INk3zuZ2xsoj9ADv0hWKzFiufhNpUIaDLz6xlOplmIMV+gI7nKYK6sDFhPIpKkTCXcE0Zy8oAS41ss8CWiAJgLKIacBBBM42sz4c/Vri6u3/ZQ7hgAWxOPzlzageGhrmFUvHErAj+8VaFhollWw/55mQd7JLRMFXGKVQ3IkkAp5F5oJkUXMLHcfdzt3dHKUVIYVLOiFyxgunZHPnyyLad/PqtJhtHvLVHMBJtAsfsCCWCdIxjMyQgKzlhBmjMiu8jxxZ18aui8f7zOpZbaOi0sOChmZ2fZfYIpjqYY8u/SJ5qcy+94O4sIjxg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(10067099003)(260925021311599003)(56012099006)(260925021911599003)(260925022911599003)(11063799006)(261022075727099003)(261022113327099003)(261022105027099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(18002099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: OU6iiOy4WoA/VFor/NpHn21Oi9saGCnbuVpKuot1LtuiFkv4NZjMMdDmCsuCvRIkWqwwrmnfTSJATvRYmvLe483yq41mDlgACDtyR6SuD6xY7ieIFA89wByxBQScMrYRfELBgKk7+FdBSlyP5k3djvlbaj5v7ze9ooHhfzkrdqk3V1RZW69o5SRcP8DDCuxErOraEUwBMBIBbkYyY7azIu1TC0l02HyaWtpizm9tLr6cCKEEHKNVh/YtYsmX6vlxnjl5sFFsSvzGnJUd9NXa5tcEeNLO4fm73XxWkWOE+FzGepXHxjFNAxnrpiQxhcPPpO/apYqvmnlmeUKuixpPb7koTkkmxjz6JAYyKGy+f4Oas57PhPlC8h8J/i+Gup2XVxGKPgJDE6DyhX+MSRQIpFCaPQouPF7/Py7vhz0zSsqhus9Ap8gme+78i4VCQy2/
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 19:03:02.9865 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b97d7dfb-8031-4d29-ee09-08df4fddb9a2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265B3.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB999104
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

Start from:
	a778a341090d drm/amd/display: cast clamped rate conversion

Stopped at:
	d3708ad452c5 drm/amd/display: Promote DC to 3.2.410

Please, pay extra attention to the following patches:

	4b6f8abbb59f drm/amd/display: Split HWSS_CURSOR_LOCK into flat BLS operations
	- Removed mention of BLS docs

	eea8df93b534 drm/amd/display: Account for downspread and DFS in clock validation
	- Fixed commit message description

	69da65636649 drm/amd/display: Make DPP_SET_INPUT_TRANSFER_FUNC BLS compliant
	- Dropped "Update BLS spec and unit test" bullet from commit
	  message

	a6fc8a07db55 drm/amd/display: Add pipe init to core2
	- This patch contains some code mentioning FPGA, not sure if it's
	  supposed to be there. Please check if it's correct.

        03fa0f389b59 drm/amd/display: cover gamma 2.4 and 2.6 on the wide curve
        - Fixed commit message to mention that helper is also used for
          output regamma, blend LUT, writeback and stream shaper

        8d85efcd5d69 drm/amd/display: block pr in mst right
        - Fixed the typo and documented the NULL link_enc guard

        0596409912f4 drm/amd/display: Improve P-state admissability logic
        - Added the missing per-stream disallow-time clamp description

        75a7d2d02f86 drm/amd/display: Flip every DPP pipe of the stream in DC2
        - Removed DAL331-* and "gtests cover..." in commit message

        c2a80dad7f65 drm/amd/display: Allow disabling CRC capture when the stream is gone
        - Added note about clearing remaining jiffies in the commit
          message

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

