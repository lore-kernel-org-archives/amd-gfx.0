Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3870606A323
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=k2nqoH0T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71F8C10E387;
	Wed,  9 Dec 2026 19:08:04 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010061.outbound.protection.outlook.com [52.101.61.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB01510E387
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:07:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CEDeJd+1P1byMVhELgIudYlFmbr3FHSZpiaFVzWbBC/eEEDSTAacMeqNNDtywOQ59dz5H7Jo0ykw8F2wTGfTLGCLF3Er8K1ggOqehlVzHqvwQJiYWm+hVZCwFUFSlxHOQBaSP56mWpkogv2EUAAXUIFGTFpV14ABElVS+g2VhRDDQcSzDwNv1c5LQI1QMN+NO8Yk+TrMBwKg1nx0iLL7bR3aJBtSMJ8JoGq8gpHUs0ASi1QEIU/iCqCTalGpeG51xcV5s9F3xDYcC6eXw5Bzp9U3otA4S3Km/yGrr3J6UCvZLTlMlmZqAzbBqXuYieQQdHcXIqwZlqgC5yNd7jT2gQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9lLtly7QhVticB16cVOsa9yO0THC5kSZ+FroRH8EcJQ=;
 b=fuNh2oUbFlMF+3NWFiF9stm9TUvC/1Ou8MRnwZStRyEVxMhUX+QYbXUgdYyjNoLx+72AvOhv5C9WxKA5FDepV1+UYR3QqUBigaCaOZ1KsH6IL0OAp5leXT+SjmA1wnwFKuzajJa6hL1tFpmOQ2A6I9mLL2oPMJ2xuIFgjhryPEK+7d+6deKX0ApfQ4+sIS1y3EUAksxCYBDgBQIXJLBuuwjnHHta7T1u+QnzZZjqSBrlkIB1pXdVnvXCiekRgoTz8HOrU6BYKV48Erq5KyKDZcrxQ/y9hV6pb+LqXoudae0qctFR0DrQfs0ldEe0bcPqE2RzZLIyVo4WaB1OvYTIeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9lLtly7QhVticB16cVOsa9yO0THC5kSZ+FroRH8EcJQ=;
 b=k2nqoH0Tnk68jHxWMI2qoW8QzgECzzEc8MGyTTW80AXAxa/RLKiiGuF2kd+VcGx1g0z6yaMTUzgWZxqqZYlB3gMomhpiUQZOTd0D2QHvdqvBW2WXqwP2vYV6LECg+I1M54MxFaOm0DUjPOatqGT/LsdRB0dFDTtfiFP76CuSETc=
Received: from PH7P220CA0007.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:326::13)
 by DM4PR12MB7743.namprd12.prod.outlook.com (2603:10b6:8:101::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 19:07:51 +0000
Received: from SJ1PEPF000026C8.namprd04.prod.outlook.com
 (2603:10b6:510:326:cafe::78) by PH7P220CA0007.outlook.office365.com
 (2603:10b6:510:326::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:07:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF000026C8.mail.protection.outlook.com (10.167.244.105) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:07:50 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:07:50 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:07:49 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:07:49 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>
Subject: [PATCH 00/52] DC Patches December 7, 2026
Date: Wed, 9 Dec 2026 14:03:48 -0500
Message-ID: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C8:EE_|DM4PR12MB7743:EE_
X-MS-Office365-Filtering-Correlation-Id: 3a5b7ee9-96a8-4b62-4fcb-08df5627b856
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|23010399003|1800799024|82310400026|261026140227099003|261022075727099003|261022105027099003|261021121427099003|10067099003|261009223027099003|261102123227099003|261026121527099003|261021123027099003|261028144727099003|18002099003|11063799006|56012099006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: UEEvreZ2a6ro78wVahtUPx+WfLqs2b0qIi5siQoQsraqV8JIeB8/WdTK9T145b+tyxpj37w/5ZtsqDKlLf8u6s13xUhE/o7Rde3JbR7VJymp3yLhsKFxRCIv831OjJDTsU3bi5jgi+qardnkE31yTxTWlkH1v59CZeeC9rBg6U953jp32bwtSnukDkRLsujc2k0YDU20W22WU1ducigJWMYLhgJXdemiQ+sZMcyg8Moc+4ugY3LYx5M8E4qaBMc1OvPXYoJPxBPrzfkOJDBCcijWC1QZANMxvi9bliUU4qGYebTjquWOIrbzXnjFd9DaNPNoaJ8EZpCNsfpxzmx+ykJ8SCmJDMJ3a2fUS+qMEuIkR7SFcwmiOdhbRTDFAif8HTPPFKGw4D34VDQPONRZ9sHym6SFHbEu0vwKLex54Ml7EyqEdeaV318To2Ss4pBxhbSgMwYK7yLyi6nnd7NHZgmmyWuFKpEPlmunGxkOK7I18+x+VYUBFHeJZADN3r7PgQKaEd+GKT1NkOWSiBs4h1I6OxR2s0yKb5wNg9gXyj9WHbRvs6buvuQVnStkj7J52aq/ESUbFl1vn7t30nwQPSzH5s/AsxHoF36xRvsx3m6p/X18qlxw3Pbuj9a20C1W4g22j8PlPP6LbwMd4g7Ss6AafR+ljOrkLWuyaN6HDHZ/exgaxAVSiGm3IFNrONFG
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(23010399003)(1800799024)(82310400026)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(10067099003)(261009223027099003)(261102123227099003)(261026121527099003)(261021123027099003)(261028144727099003)(18002099003)(11063799006)(56012099006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 3UHsJYG6RGszLFQqfRzWqy1Zr8uCyAM95iFiR8bAOB0dDJwIGu+SgnK2DhoUsYtrYLN6YvT6UMbcytnyrTw+7w9yDMGCBL/0Ig/Ib6bUPQLhBYPZApZE+jL7/d8pb25bWM6gDeC2XCmFXbPZAmbOyfj2DidW4ao7+LzHK7ngDaffPxfwupCLR6a3FO2Fr9ckEp7tcK7svcSwd0VvOM2YCWjPT7HL1rOlmLuNEZbYIMcct9qbMmHpG7gQDATlBtzom9e1FISzqEG0MTFPIzGDKmiMCzFVyRUGFOSIZnRI4A0WOfNGBOkuPkHVX5gOkg8mce57miWxEQKaGg3UztSkzITWqVUz2ohY7lY3z4TCI5shR+nCvrD0JRLIWI0pIMVymoygdJ/HRTJF2zGWGVXuQb++SkRHwqi0vXWoeyw3eF23qlJWWqjDdAi7XTYWPkyF
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:07:50.5499 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a5b7ee9-96a8-4b62-4fcb-08df5627b856
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C8.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7743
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

From: Ivan Lipski <ivan.lipski@amd.com>

This DC patchset brings improvements in multiple areas. In summary, we highlight:

- DCN6: Add Alternate + DRR p-state strategies and force disable DPP
  cursor on plane reset
- DC2: Program ODM 4:1 and ODM 2:1 with MPO
- Harden debugfs: validate link rate set index in edp_ilr_write, use
  scnprintf() in dcc_en_bits_read(), test bounds before dereferencing
  in the parser, terminate the write buffer, bound the DMCUB
  tracebuffer by its window and use simple_read_from_buffer() in read
  handlers
- Fix trigger_hpd_mst_set() to skip writeback connectors and end the
  connector list iteration; skip writeback connectors in
  update_phy_id_mapping()
- Fix MST DSC: count free time slots like DRM in increase_dsc_bpp(),
  test DSC fair share on 128b/132b links, offset fairness vars by
  link, compute FRL MST DSC bandwidth in 64 bits, give unallocated
  payloads no old time slots and report failed DSC enable DPCD writes
- Apple XDR display fix
- Skip the EDID test response when no EDID was read
- Clamp brightness to max in convert_brightness_to_user()
- Probes: support windowed average bandwidth probes, disallow P-state
  during measurement and require a stream scope for one-shot probes
- Replace DISABLE_AUDIO_STREAM with AUDIO_AZ_DISABLE and remove the
  PREPARE_BANDWIDTH block sequence opcode
- Correct pg_status check
- Do not read unused HPO stream encoders in hw state log
- Add is_odm_enabled callback to skip init_odm on active ODM pipes
- Pause memory latency counters in cstate
- Block CAB notifications per ASIC
- Fix arithmetic and range checks: keep freesync vtotal difference
  signed, take bandwidth as u32 in kbps_to_peak_pbn, divide by the
  full divisor in add_fs_modes, bound the clock before HDMI colour
  depth search, clamp out-of-order timings, compute centring offset
  signed, keep HDMI VRR max refresh within u16, compute refresh rate,
  plane scale and max refresh (uHz) in 64 bits and saturate the fixed
  refresh rate to u32
- Reject 10-bit and out-of-range i2c addresses
- Add KUnit tests for the connector range checks
- Update cable ID precedence to match spec
- Make the Adaptive-Sync SDP line ASIC specific
- Add set_low_power_state for DCN315 clk_mgr
- Promote DMUB firmware to 0.1.88.0

Cc: Dan Wheeler <daniel.wheeler@amd.com> 

Alvin Lee (1):
  drm/amd/display: Add Alternate + DRR p-state strategies for DCN6

Ashwin Santhosh (1):
  drm/amd/display: Make the Adaptive-Sync SDP line ASIC specific

Charlene Liu (1):
  drm/amd/display: Correct pg_status check

ChunTao (Chun-Tao) Tso (1):
  drm/amd/display: Set Replay frame skip enable DPCD per support

Deshui Guo (1):
  drm/amd/display: Add set_low_power_state for DCN315 clk_mgr

Dillon Varone (1):
  drm/amd/display: Block CAB notifications per ASIC

Eric Bernstein (1):
  drm/amd/display: Do not read unused HPO stream encoders in hw state
    log

Fangzhi Zuo (2):
  drm/amd/display: Manage Apple secondary DP links
  drm/amd/display: Disable FEC for 6K tiled displays

Ivan Lipski (1):
  drm/amd/display: Force disable DCN6 DPP cursor on plane reset

Michael Strauss (1):
  drm/amd/display: Update cable ID precedence to match spec

Rafal Ostrowski (2):
  drm/amd/display: Replace DISABLE_AUDIO_STREAM with AUDIO_AZ_DISABLE
  drm/amd/display: Remove PREPARE_BANDWIDTH block sequence opcode

Taimur Hassan (2):
  drm/amd/display: [FW Promotion] Release 0.1.88.0
  drm/amd/display: Promote DC to 3.2.411

Tom Chung (30):
  drm/amd/display: Validate link rate set index in edp_ilr_write
  drm/amd/display: Use scnprintf() in dcc_en_bits_read()
  drm/amd/display: skip writeback connectors in trigger_hpd_mst_set()
  drm/amd/display: Test the bound before dereferencing in debugfs parser
  drm/amd/display: Terminate the debugfs write buffer
  drm/amd/display: End the connector list iteration in
    trigger_hpd_mst_set()
  drm/amd/display: Count free MST time slots like DRM in
    increase_dsc_bpp()
  drm/amd/display: Test DSC fair share on 128b/132b MST links
  drm/amd/display: Offset the DSC fairness vars by link in the MST loops
  drm/amd/display: Bound the DMCUB tracebuffer debugfs by its window
  drm/amd/display: Compute FRL MST DSC bandwidth in 64 bits
  drm/amd/display: Give an unallocated MST payload no old time slots
  drm/amd/display: Do not report a failed DSC enable DPCD write as
    success
  drm/amd/display: Skip the EDID test response when no EDID was read
  drm/amd/display: Skip writeback connectors in update_phy_id_mapping()
  drm/amd/display: Clamp brightness to max in
    convert_brightness_to_user()
  drm/amd/display: Keep the freesync mode vtotal difference signed
  drm/amd/display: Take the bandwidth as u32 in kbps_to_peak_pbn
  drm/amd/display: Divide by the full divisor in add_fs_modes
  drm/amd/display: Bound the clock before the HDMI colour depth search
  drm/amd/display: Clamp out-of-order timings when filling the stream
  drm/amd/display: Compute the centring offset in signed arithmetic
  drm/amd/display: Keep the HDMI VRR max refresh within the u16 range
  drm/amd/display: Reject 10-bit and out-of-range i2c addresses
  drm/amd/display: Compute the refresh rate in 64 bits in
    set_master_stream
  drm/amd/display: Compute the plane scale in 64 bits
  drm/amd/display: Use simple_read_from_buffer() in debugfs read
    handlers
  drm/amd/display: Saturate the fixed refresh rate to u32
  drm/amd/display: Compute the max refresh in uHz in 64 bits
  drm/amd/display: Add KUnit tests for the connector range checks

Tony Cheng (2):
  drm/amd/display: Program ODM 4:1 in DC2
  drm/amd/display: Program ODM 2:1 with MPO in DC2

Wenjing Liu (4):
  drm/amd/display: Support windowed average bandwidth probes
  drm/amd/display: Pause memory latency counters in cstate
  drm/amd/display: Disallow P-state during probe measurement
  drm/amd/display: Require a stream scope for one-shot probes

Yi-Ling Chen (1):
  drm/amd/display: Add is _odm_enabled callback to skip init_odm on
    active ODM pipes

 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c |  10 +-
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |   1 +
 .../display/amdgpu_dm/amdgpu_dm_backlight.c   |   2 +
 .../display/amdgpu_dm/amdgpu_dm_connector.c   | 129 ++++--
 .../display/amdgpu_dm/amdgpu_dm_connector.h   |   1 +
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_crc.c |   3 +
 .../amd/display/amdgpu_dm/amdgpu_dm_cursor.c  |   7 +-
 .../amd/display/amdgpu_dm/amdgpu_dm_debugfs.c | 314 ++++-----------
 .../display/amdgpu_dm/amdgpu_dm_freesync.c    |   7 +-
 .../amd/display/amdgpu_dm/amdgpu_dm_helpers.c |  35 +-
 .../amd/display/amdgpu_dm/amdgpu_dm_helpers.h |   6 +-
 .../display/amdgpu_dm/amdgpu_dm_mst_types.c   |  64 +--
 .../tests/amdgpu_dm_backlight_test.c          |  24 +-
 .../tests/amdgpu_dm_connector_test.c          | 380 ++++++++++++++++++
 .../amdgpu_dm/tests/amdgpu_dm_helpers_test.c  |  32 ++
 .../tests/amdgpu_dm_mst_types_test.c          |  60 +++
 .../amd/display/dc/bls_builder/bls_builder.h  |   2 +-
 .../dc/bls_builder/dcn401_builder_internal.c  |  36 +-
 .../dc/bls_builder/dcn401_builder_internal.h  |   6 +-
 .../bls_builder/dcn401_non_seamless_builder.c |   4 +-
 .../dc/clk_mgr/dcn315/dcn315_clk_mgr.c        |  26 +-
 drivers/gpu/drm/amd/display/dc/core/dc.c      |   2 +-
 .../drm/amd/display/dc/core/dc_hw_sequencer.c |  57 +--
 .../gpu/drm/amd/display/dc/core/dc_resource.c |  80 ++--
 drivers/gpu/drm/amd/display/dc/dc.h           |   2 +-
 drivers/gpu/drm/amd/display/dc/dc_dp_types.h  |   8 +
 drivers/gpu/drm/amd/display/dc/dc_probe.h     |  15 +-
 .../dml2_core/dml2_core_dcn6_calcs_dchub.c    |  17 +-
 .../dml2_core_dcn6_funcs_mode_programming.c   |  22 +-
 .../dml2_0/dml21/src/dml2_pmo/dml2_pmo_dcn6.c |  50 ++-
 .../dml2_pmo/dml2_pmo_dcn6_stage_optimizers.c | 107 +++--
 .../src/inc/dml2_internal_shared_types.h      |  13 +-
 .../drm/amd/display/dc/dpp/dcn60/dcn60_dpp.c  |   3 +
 .../display/dc/hubbub/dcn60/dcn60_hubbub.c    |  36 +-
 .../amd/display/dc/hwss/dcn10/dcn10_hwseq.c   |   7 +
 .../amd/display/dc/hwss/dcn35/dcn35_hwseq.c   |   4 +-
 .../amd/display/dc/hwss/dcn42/dcn42_hwseq.c   | 187 +++++++++
 .../amd/display/dc/hwss/dcn42/dcn42_hwseq.h   |   5 +
 .../amd/display/dc/hwss/dcn42/dcn42_init.c    |   6 +-
 .../amd/display/dc/hwss/dcn42b/dcn42b_hwseq.c |   4 +-
 .../amd/display/dc/hwss/dcn60/dcn60_hwseq.c   |  62 ++-
 .../drm/amd/display/dc/hwss/hw_sequencer.h    |  27 +-
 .../gpu/drm/amd/display/dc/inc/core_types.h   |   3 +
 .../dc/link/protocols/link_dp_capability.c    |  36 +-
 .../link/protocols/link_edp_panel_control.c   |   3 +-
 .../amd/display/dc/pg/dcn42/dcn42_pg_cntl.c   | 218 ++++++----
 .../amd/display/dc/pg/dcn42/dcn42_pg_cntl.h   |   8 +
 .../dc/resource/dcn10/dcn10_resource.c        |  27 ++
 .../dc/resource/dcn10/dcn10_resource.h        |   4 +
 .../dc/resource/dcn20/dcn20_resource.c        |   1 +
 .../dc/resource/dcn201/dcn201_resource.c      |   1 +
 .../dc/resource/dcn21/dcn21_resource.c        |   1 +
 .../dc/resource/dcn30/dcn30_resource.c        |   1 +
 .../dc/resource/dcn301/dcn301_resource.c      |   1 +
 .../dc/resource/dcn302/dcn302_resource.c      |   1 +
 .../dc/resource/dcn303/dcn303_resource.c      |   1 +
 .../dc/resource/dcn31/dcn31_resource.c        |   1 +
 .../dc/resource/dcn314/dcn314_resource.c      |   1 +
 .../dc/resource/dcn315/dcn315_resource.c      |   1 +
 .../dc/resource/dcn316/dcn316_resource.c      |   1 +
 .../dc/resource/dcn32/dcn32_resource.c        |   1 +
 .../dc/resource/dcn321/dcn321_resource.c      |   1 +
 .../dc/resource/dcn35/dcn35_resource.c        |   1 +
 .../dc/resource/dcn351/dcn351_resource.c      |   1 +
 .../dc/resource/dcn36/dcn36_resource.c        |   1 +
 .../dc/resource/dcn401/dcn401_resource.c      |   1 +
 .../dc/resource/dcn42/dcn42_resource.c        |   1 +
 .../dc/resource/dcn42b/dcn42b_resource.c      |   1 +
 .../dc/resource/dcn60/dcn60_resource.c        |  15 +-
 .../dc/resource/dcn60/dcn60_resource.h        |   4 +
 .../gpu/drm/amd/display/dmub/inc/dmub_cmd.h   |  25 ++
 71 files changed, 1627 insertions(+), 598 deletions(-)

-- 
2.43.0

