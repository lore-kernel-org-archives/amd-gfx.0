Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4887606A323
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=g+hoY+PR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2D59C1125C4;
	Wed,  9 Dec 2026 19:11:26 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010045.outbound.protection.outlook.com [52.101.85.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E207F1125CC
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:11:19 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q7jKmeGzWJ8RUmw3xQ5+cCNkrgdWZH4ZGmZtdnBL44FT5hksHALaP+YO0hExPte7sS+fjEwnm0kA82KHJHqnIgVKigA8CAGrsoXozKpfZbI8qjBPNQSrzU+w5osl449TK7qFTPcvUA4Q17MpgHvOFeTl/kKNxhTkP5dEo4FtujSphZoXBnwROMBI1mT3Fc5mT2QYbwfjIJdJNlIUl+dipw81Fq8tVADtP23NFx3zUXcCLIglveatzUiPvk3t4RWnPYtLyQ8/33T90AhzFwkzb0GyuvZfgfRCyEE30NhcSWkCRe+FEyhsbUnsC1hOx852CeSIR8SittgzOQlENaz3Cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7crIn96qskC7PTGsNY7XK++3/pyJPKSAV5zMEm+h+V8=;
 b=F6oc5Z3taWaOI0360iJkpyteSoCFS2UJ4Gpzg8cSstNWsJpTqszHlG1mmGqw2WRr6Vn2/p1bJ6NOKryApOXuyHnCG2s1Ebi8BEKN+VbZTqnXC33rYglCKhRoQPpzQtPHXgPs3OqZBy7nVRDEfwdH+m3SWLRsdliRdbBiFkr3nxVEEACJeMaUlLwJ07vShVYKN/RYXOWkUfb7+McZPbbrBCykiZ2o1QWleFQtxyXy8opb9l+FaQHTxJembe6lRrZnXXxqBTC8CHw484zCQy2ZyW2VHLtTwRnn05arhNmW171TfuYLEfoi/JTYUT3cxacSW4Gjlebw/0Fe3/n82zciew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7crIn96qskC7PTGsNY7XK++3/pyJPKSAV5zMEm+h+V8=;
 b=g+hoY+PRx2V1Z/u6qkqdmzQ3YyuUapbMkBwd8XYbe8m3HSu8ZAscEoF7ErPT2paC9Hryy/7VA9mMXmbFkV4g6TrEqqVjcVr21rpRfhdKm3D51Q5BFiPUU1anm7qmhqf2Gl39FRhCydhI86D5ArEvLT3TpfnDfSvvyOjmCQZWXi4=
Received: from BYAPR05CA0065.namprd05.prod.outlook.com (2603:10b6:a03:c0::20)
 by SA0PR12MB4461.namprd12.prod.outlook.com (2603:10b6:806:9c::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:11:15 +0000
Received: from SJ1PEPF000026C4.namprd04.prod.outlook.com
 (2603:10b6:a03:c0:cafe::5d) by BYAPR05CA0065.outlook.office365.com
 (2603:10b6:a03:c0::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Wed, 9
 Dec 2026 19:11:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF000026C4.mail.protection.outlook.com (10.167.244.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:11:15 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:11:04 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:11:04 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:11:03 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Taimur Hassan <Syed.Hassan@amd.com>
Subject: [PATCH 52/52] drm/amd/display: Promote DC to 3.2.411
Date: Wed, 9 Dec 2026 14:04:40 -0500
Message-ID: <20261209190716.1867917-53-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C4:EE_|SA0PR12MB4461:EE_
X-MS-Office365-Filtering-Correlation-Id: 44788600-9384-4640-1c37-08df56283279
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|23010399003|1800799024|36860700016|11063799006|6133799003|261009223027099003|261021121427099003|261021123027099003|18002099003|22082099003|56012099006|261102123227099003|261026121527099003|261022075727099003|261026140227099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: GZT8n9zQd2UQ8P1n4o+CkDsnnzq7F+hF35tsyMgqOzzOiiSgnxvkUhfB8rPE1h2EsRLw/MNV75SvDUpgCLwE4pNsUgRA+lPnEXPTIcycgCOF+19V77dLFw8Z1uLg4Npq/N7zwpWSUiCYrtvVP5B+YcZ46XJXs6va/ieOL3drHoz1zK2R5/jaASclJ728PUU34766F/836CPOPHcyAVZfE2W6r7dhEU6+txsbrb59qI2IhGDv29q+Z0nuERxokL0BSf3nNCZQ/X2dPG5xD4VqnD6OPUdy/HjVcCduZnBnrbAZbmRxrUycrRVg4T7lJRY/oAhp9Gxedx43D2SZ41wh3QDjd918abumOSFyMCQGoIgDlKDrm1qkKZRcIOOiI9FElphsDLEGrI10oI5ZCXiaLr5OqJpymFltlr4uGLB6FdDj3TbaU4zDWtvDkbVeZT3eCCOfbAQxx832gir4aiuhLvUbvFoxCG90iMsTJeCZPubEX7q9AB/duPJRwubeLJx4wUMf4AL3gaInbbp9rfLa/OHVBJfdx9xpeCTTPIvGpRT7kyxNqoBXMSmnN4labF2LYLexaw41+/bzrgBllfXj9KG+3DVfs+yGJsR/QBVUbRkrUBxLdHMfydBMMXpxskPmrwtNyx3gOqR7Ln/Q4io7nxDvBaIzLYoFi8t1OUK4d42jJetVwyC34nh86QO+39sc9Vm8w+PyAN0US5THG+OCiA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(23010399003)(1800799024)(36860700016)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(261021123027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(261022075727099003)(261026140227099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: C9gZbEZlg/VR2aMGvTCNoUuE1pH8JciiQ8/6d2hHeThz7+J8CDENdD1iUviEeaxe8+ZDqSxpfBMxdPLNbUWDL0LaN1IKApNk77naIJAaArLxjpKL2wmIYGBr0VTCuyxilnCdtKNrFcYiKJoKAeMDtQEEYjQ3MOSlrdQf67W0R2tHaGJJ3gQSYTl1nQZiOYYQNTfbqcpxwc96G8O0FC++JjHGMilfLms2JFicJQTFGKvXCI3Vla7HkBOk5oSgEA05rQw3N7Eu6kYRnRwzn9BjN2FFcURulgC/n3BYsDex6IaJgu2j6o2JKq5I6wNn86jUsmOZ8u3eBYWX1q1EKUsM7el+/Pz5rhbY03r83ZuiFGUcAi/+lTPYzjmmitgq0i+0kD4QGto/ZhqWlojcJ/esBkHHhoxdhddohUE0kFUD+O6x2MvN4trAmBNTuFXWjthc
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:11:15.4006 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 44788600-9384-4640-1c37-08df56283279
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4461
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Taimur Hassan <Syed.Hassan@amd.com>

This version brings along the following updates:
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

Signed-off-by: Taimur Hassan <Syed.Hassan@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 drivers/gpu/drm/amd/display/dc/dc.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dc.h b/drivers/gpu/drm/amd/display/dc/dc.h
index d30cb747d9a3..2e4bfdb2aac9 100644
--- a/drivers/gpu/drm/amd/display/dc/dc.h
+++ b/drivers/gpu/drm/amd/display/dc/dc.h
@@ -69,7 +69,7 @@ struct dcn_dsc_reg_state;
 struct dcn_optc_reg_state;
 struct dcn_dccg_reg_state;
 
-#define DC_VER "3.2.410"
+#define DC_VER "3.2.411"
 
 /**
  * MAX_SURFACES - representative of the upper bound of surfaces that can be piped to a single CRTC
-- 
2.43.0

