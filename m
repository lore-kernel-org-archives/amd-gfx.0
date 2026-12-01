Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13FDC606A327
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 19:03:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3YOD542A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 585C010FC12;
	Tue,  1 Dec 2026 19:03:32 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013031.outbound.protection.outlook.com
 [40.107.201.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD53610FC03
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 19:03:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QI2mydLgcx7VqLNxm/jSFA5FzrW6SRp45RIwr60pDr8RaxmMxmowGScGCgJ+rUk1ptPp8/qpiqHcgsK8wHnAIr59THBF9sa1bRxJ2lXALOg9coj8SFTGiAeMx8uxXgdnCnzmArSdgOoq+gJvk9u5HyKrO8fVwVL2c8hBb6TY66CcywT1gHe0wS0nEflugUOg92AypsbMhu+R6C/VyAvkenMVN0DnPwn0egJVG4FKCbIZEGdLdKHy/9Qtd7l5V/aw4pxc4jpGXDS21cQGZwD8lud/I1ktaTOSaut4PKXm26Syln+3/zMUq79eCIPNS9xAOAWVapdDqepzuhReamxn4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f80X0OgghKY42SXs4C5jRmZ59j3SkRlM07QpbGoWErk=;
 b=pSXBCtNCTyWh6kzafxL23BhiHjQ0Zk7tJY0McIVXwDm+rlzbQIRiN0ODGU81tLPitU3lpeDUFudPSs9yU3DeR1acB2rQEF1O7bukUzSHTfQh9cLvNZ0v/3RtlSLbkmAZ86cyH/8/SrzvN+BtY31w90+IjHr3E7T3uR9jLj7kLiwSUfVjTOLl03P8o4LV5uD9q4OhWWb+AVjL9kbYUnnhPZyDIUbDRjlfvbllOh9c3yoVY+T30suHnOAjNIz56+G6HkPqjcPuUJ1kQ5K8zRIYIMvyj4fEoSIvMHTRAmTCr1L4rO7cBXhh4i4YuQs3lb3gcvgd6lRyJz3Uiq2jcbmG4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f80X0OgghKY42SXs4C5jRmZ59j3SkRlM07QpbGoWErk=;
 b=3YOD542AL3t98FU1QbrrwXbjPh0Y4mtPgXo0wcEyZKQX4vWcugHSG40YpTh3oqtm/7oSxaaErIIfvzjRQHCPjLPpZCfazxziasC6B2Ur3DFxJlG6TPB1gjxB6TX7LnxTItRIl95qqX/HUh4O5UEJYunNbV3yFI0QquwfT8VHZt8=
Received: from DS1PR02CA0008.namprd02.prod.outlook.com (2603:10b6:8:452::7) by
 BL3PR12MB6380.namprd12.prod.outlook.com (2603:10b6:208:38d::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 19:03:18 +0000
Received: from DM3PEPF000265B0.namprd02.prod.outlook.com
 (2603:10b6:8:452:cafe::33) by DS1PR02CA0008.outlook.office365.com
 (2603:10b6:8:452::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 19:03:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DM3PEPF000265B0.mail.protection.outlook.com (10.167.23.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 19:03:18 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 13:03:16 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Tomasz Siemek <tomasz.siemek@amd.com>, Jun Lei
 <jun.lei@amd.com>, George Zhang <george.zhang@amd.com>
Subject: [PATCH 11/30] drm/amd/display: Add pipe init to core2
Date: Tue, 1 Dec 2026 13:57:47 -0500
Message-ID: <20261201190245.360906-12-george.zhang@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201190245.360906-1-george.zhang@amd.com>
References: <20261201190245.360906-1-george.zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B0:EE_|BL3PR12MB6380:EE_
X-MS-Office365-Filtering-Correlation-Id: d8932435-5912-4e74-5414-08df4fddc2eb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|376014|36860700016|23010399003|6133799003|18002099003|22082099003|3023799007|10067099003|11063799006|56012099006|261028144727099003|261102130727099003|261022105027099003|261021121427099003|261102123227099003|261026121527099003|261009221227099003|261026140227099003|261009223027099003|261009221727099003|261021123027099003|261009223327099003|261009220027099003;
X-Microsoft-Antispam-Message-Info: hjHujC9aWsKZWJg9iEsFnB72UWJGo8Q1KS7trqOydS+fZjGhs52UkpZawrZMVlHDPnkLxYsNckq2vvNKCxziJOx/jX/uE9fOF4DlJlglJr2Zem+zs4e1G8NP1zDMJTeGvtGjrqlANnBHQABhW9B5MwQlRP/v43I5O3VS7bYekv7dc/sIaZAbXF5XgIvbLi5yqYsPUFCNM0puwEEz6pBtUM6OIpW8UExR9f8vbnrm1zD0ogFYyY3Eo3YZ5o44kxFxxcIiUE5jQ4Eiao5XO4YSvwkPjzENE4G9u7gvt4seP3SVl8k02b49gS7z8MCPIb/BQqJrnovoXz+CRQmUPkjM4zynsNivHg7Q5kCEhgQzzuId1PGGFnsr5AymeJ+EfOBT59REQh6alWPI00ucN2PIe3BHZuS5nvGnVrghKTLt2hDqYeUw/auGPvv/Mc7PVYV3for+pNHn76VYFpQII4O3qtH2iWZAwhFYvk8VjxEm8gfFPpxUxqWLA5DZWbADoNwV2roNLq/+ha3lixYmzS6idurRnvEW9CzP69pUljRLfb5gN3pxTAan6mKCyedp86QJIBEBdv0bjOj+ygU60czhf9HkSYAU1/xxHGZgXCTiYLCGduo5UXDW+3w26izCdqVq+bYrOILcRVpfSRrKM11hN6TdLXrxTnpT/CX6uLbuMI6PxLHLX4tx/2DbKgnMS0bCB1Ofrui215Jb+YB+2u3tqg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(376014)(36860700016)(23010399003)(6133799003)(18002099003)(22082099003)(3023799007)(10067099003)(11063799006)(56012099006)(261028144727099003)(261102130727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261009221227099003)(261026140227099003)(261009223027099003)(261009221727099003)(261021123027099003)(261009223327099003)(261009220027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WviLBr0N4LuPoaN8b4Yf2eHpC2LaobcMkfUJ8XYIxLBpIpBjy0Av9sE2lH7nweM3+VSEEmy6Sftgvpza6uweTKZw891oGd6NnxuKDV5MezUi6ESw7W4RVr77GNDmDkfpLz5T2KIaqlDqEJAvbxbtdoxGcf5mkznz59jMQ4h2m64yzkl47rAg1CIZ45tmlzaL3bpSCPMIVo66imgkuuuwYPtHj9f8Zu7SO7Fxi2W+vSOePP5ntmWhlKb2/OHnHvejEJICsDPL0YNxNMCMDhTbIAL3TYouZtvumvxpFznUCxaPsfxyjNNRWocx6pWo5lEAx3Ublxl78NXSJ84WBmcWoeZ66EjazHAAieKBpnCz76Axj9epQvGqEgHBMRVctH11m2AP+nBWMVN7DSdG6LpcIUFwbcUR6F3hjo1JyFNQYT6LjpPRIV5pV/UMpYJknHhu
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 19:03:18.5733 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d8932435-5912-4e74-5414-08df4fddc2eb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265B0.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6380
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tomasz Siemek <tomasz.siemek@amd.com>

[Why]
Dc1 expects some software pipe state after initialization.

[How]
Add pipe initialization to core2 init, driven by a stage-based
build/run loop: core2_build_and_run() and
core2_run_wrapped_hardware_init() now loop while the builder returns
BLS_BUILD_MORE_STAGES, instead of running a single stage.

Export core2_run_sequence(), replacing core2_run_init_stage(), so the
new loop can run each stage as it is built.

Add HUBBUB_INIT, HUBBUB_GLOBAL_TIMER_ENABLE and MPC_INIT block-sequence
steps, and a global_timer_enable hook on every DCN hubbub, to program
the new pipe-init state.

Rename init_hpo_hw_control() to setup_hpo_hw_control() to match.

Guard the DMUB feature_caps write against a NULL dmub_srv/dmub, since
core init can now run before dmub_srv exists.

Cc: Jun Lei <jun.lei@amd.com>
Signed-off-by: Tomasz Siemek <tomasz.siemek@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 .../amd/display/dc/bls_builder/bls_builder.c  |  2 +-
 .../amd/display/dc/bls_builder/bls_builder.h  |  5 ++
 .../dc/bls_builder/bls_builder_internal.h     |  3 +-
 .../dc/bls_builder/dcn401_init_builder.c      | 16 +++--
 .../bls_builder/dcn401_init_builder_legacy.c  |  2 +-
 .../display/dc/bls_executor/bls_executor.c    | 42 ++++++++++-
 .../gpu/drm/amd/display/dc/core2/dc_core2.c   | 43 +++++++----
 .../gpu/drm/amd/display/dc/core2/dc_core2.h   |  7 ++
 .../drm/amd/display/dc/core2/dc_core2_init.c  | 71 +++++++++----------
 .../display/dc/hubbub/dcn10/dcn10_hubbub.c    |  1 +
 .../display/dc/hubbub/dcn20/dcn20_hubbub.c    |  1 +
 .../display/dc/hubbub/dcn201/dcn201_hubbub.c  |  1 +
 .../display/dc/hubbub/dcn21/dcn21_hubbub.c    |  1 +
 .../display/dc/hubbub/dcn30/dcn30_hubbub.c    |  3 +-
 .../display/dc/hubbub/dcn301/dcn301_hubbub.c  |  1 +
 .../display/dc/hubbub/dcn31/dcn31_hubbub.c    |  3 +-
 .../display/dc/hubbub/dcn32/dcn32_hubbub.c    |  3 +-
 .../display/dc/hubbub/dcn35/dcn35_hubbub.c    |  3 +-
 .../display/dc/hubbub/dcn401/dcn401_hubbub.c  |  3 +-
 .../display/dc/hubbub/dcn42/dcn42_hubbub.c    |  3 +-
 .../display/dc/hubbub/dcn60/dcn60_hubbub.c    |  1 +
 .../amd/display/dc/hwss/dcn401/dcn401_init.c  |  2 +-
 .../drm/amd/display/dc/hwss/hw_sequencer.h    | 29 ++++++++
 .../display/dc/hwss/hw_sequencer_private.h    |  5 --
 .../gpu/drm/amd/display/dc/inc/hw/dchubbub.h  |  1 +
 25 files changed, 176 insertions(+), 76 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder.c b/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder.c
index 80771e7751bb..9b98570476c1 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder.c
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder.c
@@ -6,7 +6,7 @@
 #include "dm_services.h"
 #include "bls_builder/bls_builder_internal.h"
 
-const struct bls_builder *dcn401_bls_builder_create(
+static const struct bls_builder *dcn401_bls_builder_create(
 		enum bls_builder_name name)
 {
 	switch (name) {
diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder.h b/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder.h
index 99d57e7c0789..dad502422806 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder.h
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder.h
@@ -18,6 +18,7 @@
 
 enum bls_builder_result {
 	BLS_BUILD_SUCCESS,
+	BLS_BUILD_MORE_STAGES,
 	BLS_BUILD_ERROR_UNSUPPORTED_STATE_UPDATE,
 	BLS_BUILD_ERROR_RESOURCE_MAPPING,
 };
@@ -36,6 +37,10 @@ enum bls_builder_kind {
 	BLS_BUILDER_IMPERATIVE,
 };
 
+/*
+ * Core builds and runs a builder at most this many times while it returns
+ * BLS_BUILD_MORE_STAGES; a builder still asking for more after that fails.
+ */
 #define BLS_BUILDER_INIT_MAX_STAGE_COUNT 4
 
 struct bls_builder_dpm {
diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder_internal.h b/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder_internal.h
index 265c4c2b4b9e..6fa9f13ad32f 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder_internal.h
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder_internal.h
@@ -7,10 +7,9 @@
 
 #include "bls_builder/bls_builder.h"
 
-const struct bls_builder *dcn401_bls_builder_create(
-		enum bls_builder_name name);
 const struct bls_builder *dcn401_initialization_builder(void);
 const struct bls_builder *dcn401_legacy_initialization_builder(void);
 const struct bls_builder *dcn401_accelerated_mode_query_builder(void);
 const struct bls_builder *dcn401_non_seamless_commit_builder(void);
 const struct bls_builder *dcn401_seamless_update_builder(void);
+
diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_init_builder.c b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_init_builder.c
index cdf5e7ee04fd..84e04750356e 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_init_builder.c
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_init_builder.c
@@ -19,7 +19,6 @@ enum dcn401_init_builder_stages {
 	DCN401_INIT_BUILDER_STAGE1,
 	DCN401_INIT_BUILDER_STAGE2,
 	DCN401_INIT_BUILDER_DONE,
-	DCN401_INIT_BUILDER_STAGE_COUNT,
 };
 
 static_assert(DCN401_INIT_BUILDER_DONE <= BLS_BUILDER_INIT_MAX_STAGE_COUNT,
@@ -507,11 +506,18 @@ static enum bls_builder_result dcn401_build_initialization(struct bls_builder_de
 	params->head_num_steps = 0;
 	params->tail_num_steps = 0;
 
-	if (initialization->stage >= DCN401_INIT_BUILDER_DONE)
+	switch (initialization->stage) {
+	case DCN401_INIT_BUILDER_STAGE1: {
+		enum bls_builder_result result = dcn401_build_stage1(params);
+
+		/* Stage 2 reads the DPM level counts stage 1 returns. */
+		return result == BLS_BUILD_SUCCESS ? BLS_BUILD_MORE_STAGES : result;
+	}
+	case DCN401_INIT_BUILDER_STAGE2:
+		return dcn401_build_stage2(params);
+	default:
 		return BLS_BUILD_SUCCESS;
-	if (initialization->stage == DCN401_INIT_BUILDER_STAGE1)
-		return dcn401_build_stage1(params);
-	return dcn401_build_stage2(params);
+	}
 }
 
 const struct bls_builder *dcn401_initialization_builder(void)
diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_init_builder_legacy.c b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_init_builder_legacy.c
index b47d2deed2a9..bdfdb47834a4 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_init_builder_legacy.c
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_init_builder_legacy.c
@@ -177,7 +177,7 @@ static enum bls_builder_result dcn401_validate_dc1_hwseq(struct dc *dc)
 		return BLS_BUILD_ERROR_RESOURCE_MAPPING;
 	if (!dc->debug.disable_clock_gate && !funcs->dcfclk_gating_control)
 		return BLS_BUILD_ERROR_RESOURCE_MAPPING;
-	if (!funcs->init_hpo_hw_control)
+	if (!funcs->setup_hpo_hw_control)
 		return BLS_BUILD_ERROR_RESOURCE_MAPPING;
 
 	return BLS_BUILD_SUCCESS;
diff --git a/drivers/gpu/drm/amd/display/dc/bls_executor/bls_executor.c b/drivers/gpu/drm/amd/display/dc/bls_executor/bls_executor.c
index 47278d7057d5..894e498e1ff4 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_executor/bls_executor.c
+++ b/drivers/gpu/drm/amd/display/dc/bls_executor/bls_executor.c
@@ -23,6 +23,7 @@
 #include "link_service.h"
 #include "dc_bios_types.h"
 #include "gpio_service_interface.h"
+#include "dm_helpers.h"
 #include "hwss/hw_sequencer_private.h"
 #include "bls_executor/bls_executor.h"
 #include "dmub_messenger/dmub_messenger.h"
@@ -117,7 +118,7 @@ static noinline_for_stack bool dc2_bls_step_supported(const struct dc2 *dc2,
 	case HPO_SET_HW_CONTROL: {
 		struct dce_hwseq *hws = step->params.hwseq_reg_control_params.hws;
 
-		return hws && hws->funcs.init_hpo_hw_control;
+		return hws && hws->funcs.setup_hpo_hw_control;
 	}
 	case PG_SET_PLANE_POWER_GATING: {
 		struct dce_hwseq *hws = step->params.hwseq_reg_control_params.hws;
@@ -283,6 +284,22 @@ static noinline_for_stack bool dc2_bls_step_supported(const struct dc2 *dc2,
 
 		return hubbub && hubbub->funcs && hubbub->funcs->init_crb;
 	}
+	case HUBBUB_INIT: {
+		struct hubbub *hubbub = step->params.hubbub_init_params.hubbub;
+
+		return hubbub && hubbub->funcs && hubbub->funcs->dchubbub_init;
+	}
+	case HUBBUB_GLOBAL_TIMER_ENABLE: {
+		struct hubbub *hubbub =
+				step->params.hubbub_global_timer_enable_params.hubbub;
+
+		return hubbub && hubbub->funcs && hubbub->funcs->global_timer_enable;
+	}
+	case MPC_INIT: {
+		struct mpc *init_mpc = step->params.mpc_init_params.mpc;
+
+		return init_mpc && init_mpc->funcs && init_mpc->funcs->mpc_init;
+	}
 	case HUBBUB_SET_REQUEST_LIMIT: {
 		struct hubbub *hubbub =
 				step->params.hubbub_set_request_limit_params.hubbub;
@@ -909,7 +926,7 @@ enum dc2_bls_exec_result dc2_bls_execute(
 			struct dce_hwseq *hws =
 					entry->params.hwseq_reg_control_params.hws;
 
-			hws->funcs.init_hpo_hw_control(hws,
+			hws->funcs.setup_hpo_hw_control(hws,
 					entry->params.hwseq_reg_control_params
 					.enable);
 			break;
@@ -1150,6 +1167,27 @@ enum dc2_bls_exec_result dc2_bls_execute(
 			hubbub->funcs->init_crb(hubbub);
 			break;
 		}
+		case HUBBUB_INIT: {
+			struct hubbub *hubbub =
+					entry->params.hubbub_init_params.hubbub;
+
+			hubbub->funcs->dchubbub_init(hubbub);
+			break;
+		}
+		case HUBBUB_GLOBAL_TIMER_ENABLE: {
+			const struct hubbub_global_timer_enable_params *p =
+					&entry->params.hubbub_global_timer_enable_params;
+
+			p->hubbub->funcs->global_timer_enable(p->hubbub, p->enable,
+					p->refdiv);
+			break;
+		}
+		case MPC_INIT: {
+			struct mpc *init_mpc = entry->params.mpc_init_params.mpc;
+
+			init_mpc->funcs->mpc_init(init_mpc);
+			break;
+		}
 		case HUBBUB_SET_REQUEST_LIMIT: {
 			const struct hubbub_set_request_limit_params *p =
 					&entry->params.hubbub_set_request_limit_params;
diff --git a/drivers/gpu/drm/amd/display/dc/core2/dc_core2.c b/drivers/gpu/drm/amd/display/dc/core2/dc_core2.c
index 1ab1f0ec2e41..c06735054eea 100644
--- a/drivers/gpu/drm/amd/display/dc/core2/dc_core2.c
+++ b/drivers/gpu/drm/amd/display/dc/core2/dc_core2.c
@@ -55,7 +55,7 @@ void core2_destruct(struct dc *dc)
 	(void)dc;
 }
 
-static bool core2_run_commit_sequence(struct dc *dc,
+bool core2_run_sequence(struct dc *dc,
 		const struct bls_builder *builder,
 		const struct workaround_manager *wam,
 		struct block_sequence *steps, unsigned int *num_steps)
@@ -109,7 +109,7 @@ static bool core2_query_accelerated_mode(struct dc *dc)
 
 	if (builder->build.declarative(params) != BLS_BUILD_SUCCESS ||
 			params->tail_num_steps ||
-			!core2_run_commit_sequence(dc, builder, wam,
+			!core2_run_sequence(dc, builder, wam,
 			params->head_sequence, &params->head_num_steps))
 		accelerated_mode = false;
 
@@ -170,6 +170,8 @@ static enum dc_status core2_build_and_run(struct dc *dc,
 	struct bls_builder_declarative_params *params;
 	enum dc_status status = DC_ERROR_UNEXPECTED;
 	struct dc_state_update_flags update_flags;
+	enum bls_builder_result build_result;
+	unsigned int stage = 0;
 
 	/* 256 block-sequence entries; keep them off the kernel stack. */
 	params = kvzalloc(sizeof(*params), GFP_KERNEL);
@@ -184,19 +186,30 @@ static enum dc_status core2_build_and_run(struct dc *dc,
 		goto out;
 	params->update_flags = &update_flags;
 
-	/*
-	 * A tail runs on the vsync after the head, so Core would have to wait
-	 * for that vsync on the stream first. Core has no wait-for-vsync
-	 * imperative yet, so a builder that emits a tail is not supported.
-	 */
-	if (builder->build.declarative(params) != BLS_BUILD_SUCCESS ||
-			params->tail_num_steps) {
-		status = DC_NOT_SUPPORTED;
-		goto out;
-	}
-	if (!core2_run_commit_sequence(dc, builder, wam,
-			params->head_sequence, &params->head_num_steps))
-		goto out;
+	do {
+		if (stage++ >= BLS_BUILDER_INIT_MAX_STAGE_COUNT)
+			goto out;
+
+		build_result = builder->build.declarative(params);
+		/*
+		 * A tail runs on the vsync after the head, so Core would have to wait
+		 * for that vsync on the stream first. Core has no wait-for-vsync
+		 * imperative yet, so a builder that emits a tail is not supported.
+		 */
+		if ((build_result != BLS_BUILD_SUCCESS &&
+				build_result != BLS_BUILD_MORE_STAGES) ||
+				params->tail_num_steps) {
+			status = DC_NOT_SUPPORTED;
+			goto out;
+		}
+		if (!core2_run_sequence(dc, builder, wam,
+				params->head_sequence, &params->head_num_steps))
+			goto out;
+
+		if (builder->postprocess)
+			builder->postprocess(params);
+	} while (build_result == BLS_BUILD_MORE_STAGES);
+
 	status = DC_OK;
 
 out:
diff --git a/drivers/gpu/drm/amd/display/dc/core2/dc_core2.h b/drivers/gpu/drm/amd/display/dc/core2/dc_core2.h
index 46fd3a2dfa3c..e97097829c80 100644
--- a/drivers/gpu/drm/amd/display/dc/core2/dc_core2.h
+++ b/drivers/gpu/drm/amd/display/dc/core2/dc_core2.h
@@ -9,6 +9,9 @@
 #include "inc/dc_core_interface.h"
 
 struct dc;
+struct bls_builder;
+struct block_sequence;
+struct workaround_manager;
 
 struct dc_core2 {
 	const struct dc2_funcs *legacy_funcs;
@@ -19,5 +22,9 @@ const struct dc2_funcs *core2_funcs(void);
 enum dc_status core2_commit_state_hw(struct dc *dc, struct dc_state *context);
 void core2_construct(struct dc *dc);
 void core2_destruct(struct dc *dc);
+/* Applies workarounds to a built head sequence and executes it. */
+bool core2_run_sequence(struct dc *dc, const struct bls_builder *builder,
+		const struct workaround_manager *wam,
+		struct block_sequence *steps, unsigned int *num_steps);
 
 #endif /* DC_CORE2_H_ */
diff --git a/drivers/gpu/drm/amd/display/dc/core2/dc_core2_init.c b/drivers/gpu/drm/amd/display/dc/core2/dc_core2_init.c
index 6d5dd6f00b9f..0e8e2d299bd3 100644
--- a/drivers/gpu/drm/amd/display/dc/core2/dc_core2_init.c
+++ b/drivers/gpu/drm/amd/display/dc/core2/dc_core2_init.c
@@ -12,6 +12,7 @@
 #include "bls_builder/bls_builder.h"
 #include "bls_executor/bls_executor.h"
 #include "workaround_manager/workaround_manager.h"
+#include "core2/dc_core2.h"
 #include "core2/dc_core2_init.h"
 #include "core2/dc_core2_legacy_init.h"
 #include "dc_api_dispatch/api_shim.h"
@@ -45,7 +46,8 @@ static void core2_resolve_dmub_abi(struct dc *dc,
 
 	dc2->dmub_abi = initialization->dmub_abi;
 	dc2->dmub_abi_resolved = true;
-	dc->ctx->dmub_srv->dmub->feature_caps = initialization->dmub_abi.feature_caps;
+	if (dc->ctx->dmub_srv && dc->ctx->dmub_srv->dmub)
+		dc->ctx->dmub_srv->dmub->feature_caps = initialization->dmub_abi.feature_caps;
 	dc->caps.dmub_caps.psr = initialization->dmub_abi.feature_caps.psr;
 	dc->caps.dmub_caps.mclk_sw = initialization->dmub_abi.feature_caps.fw_assisted_mclk_switch_ver > 0;
 	dc->caps.dmub_caps.fams_ver = initialization->dmub_abi.feature_caps.fw_assisted_mclk_switch_ver;
@@ -235,38 +237,20 @@ static void core2_update_bw_bounding_box(struct dc *dc,
 		dc->res_pool->funcs->update_bw_bounding_box(dc, dc->clk_mgr->bw_params);
 }
 
-/* Build, apply workarounds, execute, and let the builder read the replies. */
-static bool core2_run_init_stage(struct dc *dc,
-		const struct bls_builder *builder,
-		const struct workaround_manager *wam,
-		struct bls_builder_declarative_params *params)
+static void core2_init_pipe_state(struct dc *dc)
 {
-	struct workaround_context wa_ctx = {0};
-	struct block_sequence_state sequence;
-	enum dc2_bls_exec_result exec_result;
-
-	if (builder->build.declarative(params) != BLS_BUILD_SUCCESS)
-		return false;
-
-	sequence.steps = params->head_sequence;
-	sequence.num_steps = &params->head_num_steps;
-	wa_ctx.current_state = dc->current_state;
-	wa_ctx.builder_name = builder->name;
-	wa_ctx.dcn_version = dc->ctx->dce_version;
-	wa_ctx.bug_wa = &dc->work_arounds;
-	wa_ctx.debug = &dc->debug;
-	if (workaround_manager_apply(wam, &sequence, &wa_ctx) != WAM_OK ||
-			params->head_num_steps > DC2_BLS_MAX_STEPS)
-		return false;
-
-	exec_result = dc2_bls_execute(TO_DC2(dc), params->head_sequence,
-			params->head_num_steps);
-	if (exec_result != DC2_BLS_EXEC_OK &&
-			exec_result != DC2_BLS_EXEC_CONTINUED_ON_ERROR)
-		return false;
-
-	builder->postprocess(params);
-	return true;
+	const struct resource_pool *pool = dc->res_pool;
+
+	for (unsigned int index = 0; index < pool->pipe_count; index++) {
+		struct hubp *hubp = pool->hubps[index];
+		struct dpp *dpp = pool->dpps[index];
+		struct output_pixel_processor *opp = pool->opps[index];
+
+		hubp->mpcc_id = dpp->inst;
+		hubp->opp_id = OPP_ID_INVALID;
+		hubp->power_gated = true;
+		opp->mpc_tree_params.opp_id = opp->inst;
+	}
 }
 
 static void core2_run_wrapped_hardware_init(struct dc *dc)
@@ -277,8 +261,9 @@ static void core2_run_wrapped_hardware_init(struct dc *dc)
 	struct bls_builder_initialization *initialization;
 	const struct bls_builder_initialization_output *output;
 	const struct bls_builder *builder;
+	enum bls_builder_result build_result;
 	bool dchub_ref_freq_changed;
-	unsigned int stage;
+	unsigned int stage = 0;
 
 	builder = TO_DC2(dc)->builders[DCN_DECL_INITIALIZATION];
 	if (!builder || builder->kind != BLS_BUILDER_DECLARATIVE ||
@@ -301,11 +286,19 @@ static void core2_run_wrapped_hardware_init(struct dc *dc)
 	out_targets.DCN_DECL_INITIALIZATION = initialization;
 	params->out_targets = &out_targets;
 
-	/* Builders emit empty sequences for stages past their last one. */
-	for (stage = 0; stage < BLS_BUILDER_INIT_MAX_STAGE_COUNT; stage++) {
-		if (!core2_run_init_stage(dc, builder, wam, params))
+	do {
+		if (stage++ >= BLS_BUILDER_INIT_MAX_STAGE_COUNT)
 			goto out;
-	}
+		build_result = builder->build.declarative(params);
+		if (build_result != BLS_BUILD_SUCCESS &&
+				build_result != BLS_BUILD_MORE_STAGES)
+			goto out;
+		if (!core2_run_sequence(dc, builder, wam,
+				params->head_sequence, &params->head_num_steps))
+			goto out;
+		if (builder->postprocess)
+			builder->postprocess(params);
+	} while (build_result == BLS_BUILD_MORE_STAGES);
 
 	dc->current_state->bls_builder_initialization = *initialization;
 	output = &dc->current_state->bls_builder_initialization.output;
@@ -318,7 +311,7 @@ static void core2_run_wrapped_hardware_init(struct dc *dc)
 	core2_resolve_dmub_abi(dc, output);
 	core2_resolve_clocks(dc, output);
 	core2_update_bw_bounding_box(dc, dchub_ref_freq_changed);
-
+	core2_init_pipe_state(dc);
 out:
 	kvfree(params);
 	kvfree(initialization);
@@ -330,8 +323,10 @@ void core2_hardware_init(struct dc *dc)
 		return;
 
 	core2_detect_edp_presence(dc);
+
 	if (TO_DC2(dc)->init_method == DC2_INIT_METHOD_WRAPPED)
 		core2_run_wrapped_hardware_init(dc);
 	else
 		core2_run_legacy_hardware_init(dc, dc2_workaround_manager_get());
+
 }
diff --git a/drivers/gpu/drm/amd/display/dc/hubbub/dcn10/dcn10_hubbub.c b/drivers/gpu/drm/amd/display/dc/hubbub/dcn10/dcn10_hubbub.c
index 238824369e00..da1a59ac744b 100644
--- a/drivers/gpu/drm/amd/display/dc/hubbub/dcn10/dcn10_hubbub.c
+++ b/drivers/gpu/drm/amd/display/dc/hubbub/dcn10/dcn10_hubbub.c
@@ -923,6 +923,7 @@ static const struct hubbub_funcs hubbub1_funcs = {
 	.is_allow_self_refresh_enabled = hubbub1_is_allow_self_refresh_enabled,
 	.allow_self_refresh_control = hubbub1_allow_self_refresh_control,
 	.verify_allow_pstate_change_high = hubbub1_verify_allow_pstate_change_high,
+	.global_timer_enable = dcn10_hubbub_global_timer_enable,
 };
 
 void hubbub1_construct(struct hubbub *hubbub,
diff --git a/drivers/gpu/drm/amd/display/dc/hubbub/dcn20/dcn20_hubbub.c b/drivers/gpu/drm/amd/display/dc/hubbub/dcn20/dcn20_hubbub.c
index a145c3692f1b..17c1fb0a9d7a 100644
--- a/drivers/gpu/drm/amd/display/dc/hubbub/dcn20/dcn20_hubbub.c
+++ b/drivers/gpu/drm/amd/display/dc/hubbub/dcn20/dcn20_hubbub.c
@@ -677,6 +677,7 @@ static const struct hubbub_funcs hubbub2_funcs = {
 	.is_allow_self_refresh_enabled = hubbub1_is_allow_self_refresh_enabled,
 	.allow_self_refresh_control = hubbub1_allow_self_refresh_control,
 	.hubbub_read_state = hubbub2_read_state,
+	.global_timer_enable = dcn10_hubbub_global_timer_enable,
 };
 
 void hubbub2_construct(struct dcn20_hubbub *hubbub,
diff --git a/drivers/gpu/drm/amd/display/dc/hubbub/dcn201/dcn201_hubbub.c b/drivers/gpu/drm/amd/display/dc/hubbub/dcn201/dcn201_hubbub.c
index d626c1de92a7..375cc73861c8 100644
--- a/drivers/gpu/drm/amd/display/dc/hubbub/dcn201/dcn201_hubbub.c
+++ b/drivers/gpu/drm/amd/display/dc/hubbub/dcn201/dcn201_hubbub.c
@@ -87,6 +87,7 @@ static const struct hubbub_funcs hubbub201_funcs = {
 	.get_dchub_ref_freq = hubbub2_get_dchub_ref_freq,
 	.program_watermarks = hubbub201_program_watermarks,
 	.hubbub_read_state = hubbub2_read_state,
+	.global_timer_enable = dcn10_hubbub_global_timer_enable,
 };
 
 void hubbub201_construct(struct dcn20_hubbub *hubbub,
diff --git a/drivers/gpu/drm/amd/display/dc/hubbub/dcn21/dcn21_hubbub.c b/drivers/gpu/drm/amd/display/dc/hubbub/dcn21/dcn21_hubbub.c
index 3a92682c9cda..460a75ee67e7 100644
--- a/drivers/gpu/drm/amd/display/dc/hubbub/dcn21/dcn21_hubbub.c
+++ b/drivers/gpu/drm/amd/display/dc/hubbub/dcn21/dcn21_hubbub.c
@@ -703,6 +703,7 @@ static const struct hubbub_funcs hubbub21_funcs = {
 	.allow_self_refresh_control = hubbub1_allow_self_refresh_control,
 	.apply_DEDCN21_147_wa = hubbub21_apply_DEDCN21_147_wa,
 	.hubbub_read_state = hubbub2_read_state,
+	.global_timer_enable = dcn10_hubbub_global_timer_enable,
 };
 
 void hubbub21_construct(struct dcn20_hubbub *hubbub,
diff --git a/drivers/gpu/drm/amd/display/dc/hubbub/dcn30/dcn30_hubbub.c b/drivers/gpu/drm/amd/display/dc/hubbub/dcn30/dcn30_hubbub.c
index 71f45e07c10e..d288c8bd0716 100644
--- a/drivers/gpu/drm/amd/display/dc/hubbub/dcn30/dcn30_hubbub.c
+++ b/drivers/gpu/drm/amd/display/dc/hubbub/dcn30/dcn30_hubbub.c
@@ -469,7 +469,8 @@ static const struct hubbub_funcs hubbub30_funcs = {
 	.force_pstate_change_control = hubbub3_force_pstate_change_control,
 	.init_watermarks = hubbub3_init_watermarks,
 	.hubbub_read_state = hubbub2_read_state,
-	.hubbub_read_reg_state = hubbub3_read_reg_state
+	.hubbub_read_reg_state = hubbub3_read_reg_state,
+	.global_timer_enable = dcn10_hubbub_global_timer_enable,
 };
 
 void hubbub3_construct(struct dcn20_hubbub *hubbub3,
diff --git a/drivers/gpu/drm/amd/display/dc/hubbub/dcn301/dcn301_hubbub.c b/drivers/gpu/drm/amd/display/dc/hubbub/dcn301/dcn301_hubbub.c
index f432874b32dd..efb0ae4eb8fc 100644
--- a/drivers/gpu/drm/amd/display/dc/hubbub/dcn301/dcn301_hubbub.c
+++ b/drivers/gpu/drm/amd/display/dc/hubbub/dcn301/dcn301_hubbub.c
@@ -65,6 +65,7 @@ static const struct hubbub_funcs hubbub301_funcs = {
 	.force_pstate_change_control = hubbub3_force_pstate_change_control,
 	.init_watermarks = hubbub3_init_watermarks,
 	.hubbub_read_state = hubbub2_read_state,
+	.global_timer_enable = dcn10_hubbub_global_timer_enable,
 };
 
 void hubbub301_construct(struct dcn20_hubbub *hubbub3,
diff --git a/drivers/gpu/drm/amd/display/dc/hubbub/dcn31/dcn31_hubbub.c b/drivers/gpu/drm/amd/display/dc/hubbub/dcn31/dcn31_hubbub.c
index 2af656c2c529..3761c78b5c63 100644
--- a/drivers/gpu/drm/amd/display/dc/hubbub/dcn31/dcn31_hubbub.c
+++ b/drivers/gpu/drm/amd/display/dc/hubbub/dcn31/dcn31_hubbub.c
@@ -1072,7 +1072,8 @@ static const struct hubbub_funcs hubbub31_funcs = {
 	.init_crb = dcn31_init_crb,
 	.hubbub_read_state = hubbub2_read_state,
 	.hubbub_read_reg_state = hubbub3_read_reg_state,
-	.dchvm_init  = dcn21_dchvm_init
+	.dchvm_init  = dcn21_dchvm_init,
+	.global_timer_enable = dcn10_hubbub_global_timer_enable,
 };
 
 void hubbub31_construct(struct dcn20_hubbub *hubbub31,
diff --git a/drivers/gpu/drm/amd/display/dc/hubbub/dcn32/dcn32_hubbub.c b/drivers/gpu/drm/amd/display/dc/hubbub/dcn32/dcn32_hubbub.c
index ee01d52e6944..b3ee3e75ea8d 100644
--- a/drivers/gpu/drm/amd/display/dc/hubbub/dcn32/dcn32_hubbub.c
+++ b/drivers/gpu/drm/amd/display/dc/hubbub/dcn32/dcn32_hubbub.c
@@ -1036,7 +1036,8 @@ static const struct hubbub_funcs hubbub32_funcs = {
 	.force_usr_retraining_allow = hubbub32_force_usr_retraining_allow,
 	.set_request_limit = hubbub32_set_request_limit,
 	.get_mall_en = hubbub32_get_mall_en,
-	.hubbub_read_reg_state = hubbub3_read_reg_state
+	.hubbub_read_reg_state = hubbub3_read_reg_state,
+	.global_timer_enable = dcn10_hubbub_global_timer_enable,
 };
 
 void hubbub32_construct(struct dcn20_hubbub *hubbub2,
diff --git a/drivers/gpu/drm/amd/display/dc/hubbub/dcn35/dcn35_hubbub.c b/drivers/gpu/drm/amd/display/dc/hubbub/dcn35/dcn35_hubbub.c
index 771e209a0b3f..0431ce8130cb 100644
--- a/drivers/gpu/drm/amd/display/dc/hubbub/dcn35/dcn35_hubbub.c
+++ b/drivers/gpu/drm/amd/display/dc/hubbub/dcn35/dcn35_hubbub.c
@@ -643,7 +643,8 @@ static const struct hubbub_funcs hubbub35_funcs = {
 	.force_usr_retraining_allow = hubbub32_force_usr_retraining_allow,
 	.dchubbub_init = hubbub35_init,
 	.hubbub_read_reg_state = hubbub3_read_reg_state,
-	.dchvm_init = dcn35_dchvm_init
+	.dchvm_init = dcn35_dchvm_init,
+	.global_timer_enable = dcn10_hubbub_global_timer_enable,
 };
 
 void hubbub35_construct(struct dcn20_hubbub *hubbub2,
diff --git a/drivers/gpu/drm/amd/display/dc/hubbub/dcn401/dcn401_hubbub.c b/drivers/gpu/drm/amd/display/dc/hubbub/dcn401/dcn401_hubbub.c
index cc3fda2c470c..621956972a37 100644
--- a/drivers/gpu/drm/amd/display/dc/hubbub/dcn401/dcn401_hubbub.c
+++ b/drivers/gpu/drm/amd/display/dc/hubbub/dcn401/dcn401_hubbub.c
@@ -1255,7 +1255,8 @@ static const struct hubbub_funcs hubbub4_01_funcs = {
 	.wait_for_det_update = dcn401_wait_for_det_update,
 	.program_arbiter = dcn401_program_arbiter,
 	.hubbub_read_reg_state = hubbub3_read_reg_state,
-	.get_mall_en = hubbub32_get_mall_en
+	.get_mall_en = hubbub32_get_mall_en,
+	.global_timer_enable = dcn10_hubbub_global_timer_enable,
 };
 
 void hubbub401_construct(struct dcn20_hubbub *hubbub2,
diff --git a/drivers/gpu/drm/amd/display/dc/hubbub/dcn42/dcn42_hubbub.c b/drivers/gpu/drm/amd/display/dc/hubbub/dcn42/dcn42_hubbub.c
index b8ebe44c69c6..08ec6c09b018 100644
--- a/drivers/gpu/drm/amd/display/dc/hubbub/dcn42/dcn42_hubbub.c
+++ b/drivers/gpu/drm/amd/display/dc/hubbub/dcn42/dcn42_hubbub.c
@@ -554,7 +554,8 @@ static const struct hubbub_funcs hubbub42_funcs = {
 	.program_compbuf_segments = dcn401_program_compbuf_segments,
 	.wait_for_det_update = dcn401_wait_for_det_update,
 	.program_arbiter = dcn42_program_arbiter,
-	.hubbub_read_reg_state = hubbub3_read_reg_state
+	.hubbub_read_reg_state = hubbub3_read_reg_state,
+	.global_timer_enable = dcn10_hubbub_global_timer_enable,
 };
 
 void hubbub42_construct(struct dcn20_hubbub *hubbub2,
diff --git a/drivers/gpu/drm/amd/display/dc/hubbub/dcn60/dcn60_hubbub.c b/drivers/gpu/drm/amd/display/dc/hubbub/dcn60/dcn60_hubbub.c
index ab3a63cb2042..4feeb8510373 100644
--- a/drivers/gpu/drm/amd/display/dc/hubbub/dcn60/dcn60_hubbub.c
+++ b/drivers/gpu/drm/amd/display/dc/hubbub/dcn60/dcn60_hubbub.c
@@ -2060,6 +2060,7 @@ static const struct hubbub_funcs hubbub60_funcs = {
 			hubbub60_reset_display_qos_profile,
 	},
 	.set_sdpif_port_control = hubbub60_set_sdpif_port_control,
+	.global_timer_enable = dcn10_hubbub_global_timer_enable,
 };
 
 void hubbub60_construct(struct dcn20_hubbub *hubbub2,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_init.c
index 53d6fab1f400..7da504fc05b0 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_init.c
@@ -151,7 +151,7 @@ static const struct hwseq_private_funcs dcn401_private_funcs = {
 	.plane_atomic_power_down = dcn401_plane_atomic_power_down,
 	.plane_atomic_power_down_sequence = dcn401_plane_atomic_power_down_sequence,
 	.enable_power_gating_plane = dcn32_enable_power_gating_plane,
-	.init_hpo_hw_control = dcn401_setup_hpo_hw_control,
+	.setup_hpo_hw_control = dcn401_setup_hpo_hw_control,
 	.init_odm_mem_power = dcn401_init_odm_mem_power,
 	.power_down_vga_mem = dcn401_power_down_vga_mem,
 	.dcfclk_gating_control = dcn401_dcfclk_gating_control,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
index 3bf9a15be3dc..68f7bb01bdd3 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
@@ -309,6 +309,25 @@ struct hubbub_init_crb_params {
 	struct hubbub *hubbub;
 };
 
+struct hubbub_init_params {
+	struct hubbub *hubbub;
+};
+
+struct hubbub_global_timer_enable_params {
+	struct hubbub *hubbub;
+	bool enable;
+	uint32_t refdiv;
+};
+
+struct mpc_init_params {
+	struct mpc *mpc;
+};
+
+struct fpga_set_clk_params {
+	struct dc_context *ctx;
+	int freq_khz;
+};
+
 struct hubbub_set_request_limit_params {
 	struct hubbub *hubbub;
 	unsigned int num_chans;
@@ -1668,6 +1687,10 @@ union block_sequence_params {
 			dccg_set_root_clock_gating_params;
 	struct hubbub_init_watermarks_params hubbub_init_watermarks_params;
 	struct hubbub_init_crb_params hubbub_init_crb_params;
+	struct hubbub_init_params hubbub_init_params;
+	struct hubbub_global_timer_enable_params hubbub_global_timer_enable_params;
+	struct mpc_init_params mpc_init_params;
+	struct fpga_set_clk_params fpga_set_clk_params;
 	struct hubbub_set_request_limit_params hubbub_set_request_limit_params;
 	struct clk_mgr_initialize_min_clocks_params
 			clk_mgr_initialize_min_clocks_params;
@@ -1973,6 +1996,12 @@ enum block_sequence_func {
 	TG_DELAY_CURSOR_UNTIL_VUPDATE,
 	MPC_CURSOR_LOCK,
 	DMUB_HW_LOCK_MGR_CMD,
+	HUBBUB_INIT,
+	HUBBUB_GLOBAL_TIMER_ENABLE,
+	MPC_INIT,
+	FPGA_SET_DTBCLK,
+	FPGA_SET_DPREFCLK,
+	FPGA_SET_REFCLK,
 	/* This must be the last value in this enum, add new ones above */
 	HWSS_BLOCK_SEQUENCE_FUNC_COUNT
 };
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer_private.h b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer_private.h
index 9eabb391397c..af29d36ae0cc 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer_private.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer_private.h
@@ -207,11 +207,6 @@ struct hwseq_private_funcs {
 	void (*PLAT_58856_wa)(struct dc_state *context,
 			struct pipe_ctx *pipe_ctx);
 	void (*setup_hpo_hw_control)(const struct dce_hwseq *hws, bool enable);
-	/*
-	 * Init-time only. setup_hpo_hw_control also drives the HPO toggle
-	 * on every commit, so a DCN that leaves it unset keeps it unset.
-	 */
-	void (*init_hpo_hw_control)(const struct dce_hwseq *hws, bool enable);
 	void (*init_odm_mem_power)(struct dce_hwseq *hws);
 	void (*power_down_vga_mem)(struct dce_hwseq *hws);
 	void (*dcfclk_gating_control)(struct dce_hwseq *hws, bool enable);
diff --git a/drivers/gpu/drm/amd/display/dc/inc/hw/dchubbub.h b/drivers/gpu/drm/amd/display/dc/inc/hw/dchubbub.h
index 71658a4c775a..3bb79d76dd20 100644
--- a/drivers/gpu/drm/amd/display/dc/inc/hw/dchubbub.h
+++ b/drivers/gpu/drm/amd/display/dc/inc/hw/dchubbub.h
@@ -272,6 +272,7 @@ struct hubbub_funcs {
 	void (*force_usr_retraining_allow)(struct hubbub *hubbub, bool allow);
 	void (*set_request_limit)(struct hubbub *hubbub, int memory_channel_count, int words_per_channel);
 	void (*dchubbub_init)(struct hubbub *hubbub);
+	void (*global_timer_enable)(struct hubbub *hubbub, bool enable, uint32_t refdiv);
 	void (*get_mall_en)(struct hubbub *hubbub, unsigned int *mall_in_use);
 	void (*program_det_segments)(struct hubbub *hubbub, int hubp_inst, unsigned det_buffer_size_seg);
 	void (*program_compbuf_segments)(struct hubbub *hubbub, unsigned compbuf_size_seg, bool safe_to_increase);
-- 
2.56.1

