Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AEB606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:10:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NAcwBnjK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 600341125AB;
	Wed,  9 Dec 2026 19:09:56 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011050.outbound.protection.outlook.com [52.101.57.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E6DC611259E
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:09:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=agHo35I8YnrbaYKuXpIS+GaJ1genB+RrMAJVdkdEjAEVpck2gTehwEuASge5MoaEYhx5shrLDIh8cvMS+roMobmw1V0M6RvivRNCmqTCBGm4kAwPIvWi9wUIzEZeJ7nf9Ic6+/b7gNztgZhZmfg75fv8CbBVmcRflk0K4GQSPsm/XlDKNrCVqx0RBbMYBSKGOHJA/cNBh/N8yYI9g10NRiAXRn/8IFaVUpUv2xBjwM9zzE2mbOQuxqNvCJQ7nagCO+Y4TKSKn5cEaWwb1gXlF4M3sn3iYWMjOuXgRxumcB8TdeY8c8yUqjpKtDbwtmjFINu4jtu8zxLxBD7T/EtTHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=azjYlnl00dTUMdpD+szA6ja8dK/OoBiSmvKfh4FI34E=;
 b=olPGqWxA2I7uNbIY3GGLQzjyOtDX+zAzXmgqvcxgx7ysjUXHOWREUKh16LKcJxHUsgtYlKRqYUGXqd9szDtEsxTRUwo/2/6kUti9dewRHmB0a1SyRujygXodce+7m1wB/eCEVTQ3P/Aydg7ZhXRMu5pshgb6/m/00nnA+Yu5rcDLVwbD1HtKIhFbUOrN+X57EByr6LViIcCA8PFafcoJuYRENnaErKOgrOzPs2aGzNTJBtHj/CjwJpt1NTLoawEnccim90m2LJj7eR0hNIEaNRXbjYMR3EVAAR9t4rJeouBtpc/c+/USZDWaNOjBwuoovcCAFBVn02UAd10dX2XMdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=azjYlnl00dTUMdpD+szA6ja8dK/OoBiSmvKfh4FI34E=;
 b=NAcwBnjKHmEOMMoTyRc+eE/hETNakKZdqUon7SkYJArAVNwrV+Y4ZoKXIVzRCNhCP60OZA8v7CeaBvSOVKZb8N1Qh++Odm35Lnl29TuEuHE3/uvslH3Zbf1O3REiseXFRNQnRy5iJPUr0+r1pkG1VNZ+tqCminfJd9v7YHH8xPw=
Received: from PH7P222CA0003.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:33a::18)
 by CH3PR12MB8460.namprd12.prod.outlook.com (2603:10b6:610:156::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:09:40 +0000
Received: from SJ5PEPF000001EF.namprd05.prod.outlook.com
 (2603:10b6:510:33a:cafe::8c) by PH7P222CA0003.outlook.office365.com
 (2603:10b6:510:33a::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:09:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001EF.mail.protection.outlook.com (10.167.242.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:09:39 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:28 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:28 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:09:27 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Charlene Liu <Charlene.Liu@amd.com>
Subject: [PATCH 24/52] drm/amd/display: Correct pg_status check
Date: Wed, 9 Dec 2026 14:04:12 -0500
Message-ID: <20261209190716.1867917-25-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EF:EE_|CH3PR12MB8460:EE_
X-MS-Office365-Filtering-Correlation-Id: 47bb1ea7-cae5-4744-d1c4-08df5627f96c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|82310400026|23010399003|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261009221227099003|11063799006|6133799003|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info: sCdc+cXTVABlkWCgfMAEtRgQjuTF1LaWYmpk1LMECXFMUWy1p9ZlZ9+T68rr6dqTmbb02vpADErHHl0GPl6j6054YQvD/kx86Qqr7zKFmmtAWGIjmGMPZzEn8qI/M5+5Ww2ncNWyhxQCH0Laf/cBnF4xhPAXKgBC1ngr5tHWGJUfgTmLwjFbrbGo3wa4relHZrXeckyDtfcx835+vb+6fSZki9EhTcTnRyzN9hMWvCNbLAjy3ExB6eWsQsYaPqAjsnED/BbJxSOZpv/pmiQl3iLuWSpHXPTitTqzU3UU1sI9Lk4ThDw9T5Gv3fyuUd4GJvfAfpNx/iUhY5UAIw1wCfZRSRQo3Ikgj1VP8WdPsO39WpReV5Ztblo2Ibn4x1PzZPKPEyQkb+QdqJCiNt2t0SgfyQLqMi7Iny0JsT+h3auuAPq45rhgOEusD5hcWauwgTvCf24lgWn6SWjcuq+20nBRw+F8el1lDll+N0UZoUcOrG8TBDIsCU1d1kdzGkCmn+cCFNmZNFiEjM6WyhSvjnzyW8lguasOZBNltIurD9wlrlC6+E4rVH5qmKEGmGvKgXxNipcfE7FzCz4kOMO1L0rBY9ff3hsP3KGirPfbis6NHvcKW5MrmAMsn32ztUBBtD5JY4aeXV8JEHJKpUqfSG4jZmNHOHAITRGMHNCvUBUYztCeNgbybjGQPZN9FK42fdTpUsDpAg8X02xzJdsJIQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(82310400026)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009221227099003)(11063799006)(6133799003)(261009223027099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Jz/bhUd3yo10Gkl5+wZYqrReu5Vo/2Dc96JLb9ZEpEzPyM3CELPCx8/Nxnzt0CKvOU06rBW4Nu7qoIgps/QjQk8U1Tga1ZqbEeTKnmV3Yx0IgtT8q80yTZ8BcPtmcVbKLshPAi5R8WhIhbk7Auhh6vb0dc/L0vmYO8SGCiPQWMcSmDxB/PpsPnPVu3PWzqY9QVWo6348/S15tHK5peysjj/5BxvzRmlX1vEihQwp7zhh6d2ba150Z36u++SR6Z8x9MS+0RpBhFBIRC4dEweDuvfDASsKmTrpoy+j1NlEZPQRdlX3quikQ6vfn5W14hYVfNG/Fkh0ou9i/8sKRFp6mRwwk9djEpmP7FJGuPs1SG+CeT6rA1uB6lyqnHSxz1Q6dPghrdALWPNlBVqRwmI2T6+OedrIxtZTJU769jKcwelmmSwvpTyhe+FCC2M3hjqt
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:09:39.7448 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 47bb1ea7-cae5-4744-d1c4-08df5627f96c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8460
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

From: Charlene Liu <Charlene.Liu@amd.com>

[why]
The PG control code treated any non-zero DOMAIN_PGFSM_PWR_STATUS as
powered off and tracked the requested power state rather than the
state the hardware actually reached. As a result, pipes could be left
power gated when they need to be ungated, and registers of gated
blocks could be accessed.

DOMAIN_PGFSM_PWR_STATUS has 4 states:
power on (0)
power on in progress (1)
power off (2)
power off in progress (3)

[how]
- Add an enum for the 4 PGFSM power status values and read back the
  full status for each power domain.
- Only issue a PG request when the domain is not already in the
  requested state. While idle optimizations are allowed, defer power
  down to IPS, but still power up blocks that are about to be
  programmed (logging a warning).
- Track the PG state read back from hardware after each request
  instead of the requested state, and log an error if the domain did
  not reach the requested state.
- Raise the HUBP/DPP and DSC REG_WAIT timeouts from 1000 to 10000.
- In dcn42_init_hw(), power up DCHUBBUB/DCHVM and all HUBP/DPP domains
  before they are programmed, in case a previous driver instance left
  them power gated.
- Add dcn42_get_underflow_debug_data(), dcn42_get_dcc_en_bits() and
  dcn42_clear_status_bits() hooks that skip power gated HUBP/DPP/DSC
  blocks instead of accessing their registers.

Cc: Roman Li <roman.li@amd.com>
Signed-off-by: Charlene Liu <Charlene.Liu@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../amd/display/dc/hwss/dcn42/dcn42_hwseq.c   | 187 +++++++++++++++
 .../amd/display/dc/hwss/dcn42/dcn42_hwseq.h   |   5 +
 .../amd/display/dc/hwss/dcn42/dcn42_init.c    |   6 +-
 .../amd/display/dc/pg/dcn42/dcn42_pg_cntl.c   | 218 +++++++++++-------
 .../amd/display/dc/pg/dcn42/dcn42_pg_cntl.h   |   8 +
 5 files changed, 342 insertions(+), 82 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_hwseq.c
index 14a9f5240bd2..86e691bf2bd6 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_hwseq.c
@@ -28,6 +28,8 @@
 #include "dcn20/dcn20_optc.h"
 #include "dce/dmub_hw_lock_mgr.h"
 #include "dcn42/dcn42_resource.h"
+#include "dcn42/dcn42_pg_cntl.h"
+#include "dcn10/dcn10_hubp.h"
 #include "link_service.h"
 #include "../dcn10/dcn10_hwseq.h"
 #include "../dcn20/dcn20_hwseq.h"
@@ -58,6 +60,34 @@ static void print_pg_status(struct dc *dc, const char *debug_func, const char *d
 			dc->res_pool->pg_cntl->funcs->print_pg_status(dc->res_pool->pg_cntl, debug_func, debug_log);
 	}
 }
+
+/*
+ * init_hw programs DCHUBBUB and resets every HUBP/DPP before the PG status is
+ * initialized, so make sure none of those domains is left power gated, e.g. by
+ * a previous driver instance that did not release the HW.
+ */
+static void dcn42_power_up_hubbub_hubp_dpp(struct dc *dc)
+{
+	struct pg_cntl *pg_cntl = dc->res_pool->pg_cntl;
+	unsigned int i;
+
+	if (!pg_cntl)
+		return;
+
+	if (pg_cntl->funcs->mem_pg_control)
+		pg_cntl->funcs->mem_pg_control(pg_cntl, true);
+
+	if (!pg_cntl->funcs->hubp_dpp_pg_control)
+		return;
+
+	for (i = 0; i < dc->res_pool->pipe_count; i++) {
+		struct hubp *hubp = dc->res_pool->hubps[i];
+
+		if (hubp)
+			pg_cntl->funcs->hubp_dpp_pg_control(pg_cntl, hubp->inst, true);
+	}
+}
+
 void dcn42_init_hw(struct dc *dc)
 {
 	struct abm **abms = dc->res_pool->multiple_abms;
@@ -84,6 +114,8 @@ void dcn42_init_hw(struct dc *dc)
 	if (res_pool->dccg->funcs->dccg_init)
 		res_pool->dccg->funcs->dccg_init(res_pool->dccg);
 
+	dcn42_power_up_hubbub_hubp_dpp(dc);
+
 	// Disable DMUB Initialization until IPS state programming is finalized
 	//if (!dcb->funcs->is_accelerated_mode(dcb)) {
 	//	hws->funcs.bios_golden_init(dc);
@@ -1270,3 +1302,158 @@ void dcn42_power_down_on_boot(struct dc *dc)
 	if (dc->clk_mgr->funcs->set_low_power_state)
 		dc->clk_mgr->funcs->set_low_power_state(dc->clk_mgr);
 }
+
+/* HUBPn/DPPn registers must not be accessed while DOMAINn is power gated. */
+static bool dcn42_is_hubp_dpp_powered_on(struct dce_hwseq *hws, unsigned int hubp_dpp_inst)
+{
+	uint32_t pwr_status = DCN42_PGFSM_PWR_STATUS_ON;
+
+	switch (hubp_dpp_inst) {
+	case 0:
+		REG_GET(DOMAIN0_PG_STATUS, DOMAIN_PGFSM_PWR_STATUS, &pwr_status);
+		break;
+	case 1:
+		REG_GET(DOMAIN1_PG_STATUS, DOMAIN_PGFSM_PWR_STATUS, &pwr_status);
+		break;
+	case 2:
+		REG_GET(DOMAIN2_PG_STATUS, DOMAIN_PGFSM_PWR_STATUS, &pwr_status);
+		break;
+	case 3:
+		REG_GET(DOMAIN3_PG_STATUS, DOMAIN_PGFSM_PWR_STATUS, &pwr_status);
+		break;
+	default:
+		break;
+	}
+
+	return pwr_status == DCN42_PGFSM_PWR_STATUS_ON;
+}
+
+/* DCHUBBUB, DCHUBBUBMEMn and DCHVM are in DOMAIN23. */
+static bool dcn42_is_hubbub_powered_on(struct dce_hwseq *hws)
+{
+	uint32_t pwr_status = DCN42_PGFSM_PWR_STATUS_ON;
+
+	REG_GET(DOMAIN23_PG_STATUS, DOMAIN_PGFSM_PWR_STATUS, &pwr_status);
+
+	return pwr_status == DCN42_PGFSM_PWR_STATUS_ON;
+}
+
+static bool dcn42_is_dsc_powered_on(struct dce_hwseq *hws, unsigned int dsc_inst)
+{
+	return !hws->funcs.dsc_pg_status || hws->funcs.dsc_pg_status(hws, dsc_inst);
+}
+
+/* Same as dcn30_get_underflow_debug_data(), but skips power gated blocks. */
+void dcn42_get_underflow_debug_data(const struct dc *dc,
+	struct timing_generator *tg,
+	struct dc_underflow_debug_data *out_data)
+{
+	(void)tg;
+	struct dce_hwseq *hws = dc->hwseq;
+	struct hubbub *hubbub = dc->res_pool->hubbub;
+
+	if (hubbub && hubbub->funcs->hubbub_read_reg_state) {
+		if (dcn42_is_hubbub_powered_on(hws))
+			hubbub->funcs->hubbub_read_reg_state(hubbub, out_data->hubbub_reg_state);
+		else if (out_data->hubbub_reg_state)
+			memset(out_data->hubbub_reg_state, 0, sizeof(*out_data->hubbub_reg_state));
+	}
+
+	for (int i = 0; i < MAX_PIPES; i++) {
+		struct hubp *hubp = dc->res_pool->hubps[i];
+		struct dpp *dpp = dc->res_pool->dpps[i];
+		struct output_pixel_processor *opp = dc->res_pool->opps[i];
+		struct display_stream_compressor *dsc = dc->res_pool->dscs[i];
+		struct mpc *mpc = dc->res_pool->mpc;
+		struct timing_generator *optc = dc->res_pool->timing_generators[i];
+		struct dccg *dccg = dc->res_pool->dccg;
+
+		if (hubp && hubp->funcs->hubp_read_reg_state) {
+			if (dcn42_is_hubp_dpp_powered_on(hws, hubp->inst))
+				hubp->funcs->hubp_read_reg_state(hubp, out_data->hubp_reg_state[i]);
+			else if (out_data->hubp_reg_state[i])
+				memset(out_data->hubp_reg_state[i], 0, sizeof(*out_data->hubp_reg_state[i]));
+		}
+
+		if (dpp && dpp->funcs->dpp_read_reg_state) {
+			if (dcn42_is_hubp_dpp_powered_on(hws, dpp->inst))
+				dpp->funcs->dpp_read_reg_state(dpp, out_data->dpp_reg_state[i]);
+			else if (out_data->dpp_reg_state[i])
+				memset(out_data->dpp_reg_state[i], 0, sizeof(*out_data->dpp_reg_state[i]));
+		}
+
+		if (opp && opp->funcs->opp_read_reg_state)
+			opp->funcs->opp_read_reg_state(opp, out_data->opp_reg_state[i]);
+
+		if (dsc && dsc->funcs->dsc_read_reg_state) {
+			if (dcn42_is_dsc_powered_on(hws, dsc->inst))
+				dsc->funcs->dsc_read_reg_state(dsc, out_data->dsc_reg_state[i]);
+			else if (out_data->dsc_reg_state[i])
+				memset(out_data->dsc_reg_state[i], 0, sizeof(*out_data->dsc_reg_state[i]));
+		}
+
+		if (mpc && mpc->funcs->mpc_read_reg_state)
+			mpc->funcs->mpc_read_reg_state(mpc, i, out_data->mpc_reg_state[i]);
+
+		if (optc && optc->funcs->optc_read_reg_state)
+			optc->funcs->optc_read_reg_state(optc, out_data->optc_reg_state[i]);
+
+		if (dccg && dccg->funcs->dccg_read_reg_state)
+			dccg->funcs->dccg_read_reg_state(dccg, out_data->dccg_reg_state[i]);
+	}
+}
+
+/* Same as dcn10_get_dcc_en_bits(), but skips power gated HUBPs. */
+void dcn42_get_dcc_en_bits(struct dc *dc, int *dcc_en_bits)
+{
+	struct resource_pool *pool = dc->res_pool;
+	unsigned int i;
+
+	for (i = 0; i < pool->pipe_count; i++) {
+		struct hubp *hubp = pool->hubps[i];
+		struct dcn_hubp_state *s = &(TO_DCN10_HUBP(hubp)->state);
+
+		if (!dcn42_is_hubp_dpp_powered_on(dc->hwseq, hubp->inst))
+			continue;
+
+		hubp->funcs->hubp_read_state(hubp);
+
+		if (!s->blank_en)
+			dcc_en_bits[i] = s->dcc_en ? 1 : 0;
+	}
+}
+
+/*
+ * Same as dcn10_clear_status_bits(), but the HUBP underflow status is only
+ * read and cleared on HUBPs that are not power gated.
+ */
+void dcn42_clear_status_bits(struct dc *dc, unsigned int mask)
+{
+	/* Mask bit used by dcn10_clear_status_bits() for HUBP underflow */
+	const unsigned int hubp_underflow_mask = 0x1;
+	struct resource_pool *pool = dc->res_pool;
+	unsigned int i;
+
+	if (mask == 0x0)
+		mask = 0xFFFFFFFF;
+
+	if (mask & hubp_underflow_mask) {
+		for (i = 0; i < pool->pipe_count; i++) {
+			struct hubp *hubp = pool->hubps[i];
+			struct dcn_hubp_state *s = &(TO_DCN10_HUBP(hubp)->state);
+
+			if (!dcn42_is_hubp_dpp_powered_on(dc->hwseq, hubp->inst))
+				continue;
+
+			hubp->funcs->hubp_read_state(hubp);
+
+			if (!s->blank_en && hubp->funcs->hubp_clear_underflow)
+				hubp->funcs->hubp_clear_underflow(hubp);
+		}
+	}
+
+	/* A zero mask would make dcn10_clear_status_bits() clear everything. */
+	mask &= ~hubp_underflow_mask;
+	if (mask)
+		dcn10_clear_status_bits(dc, mask);
+}
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_hwseq.h b/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_hwseq.h
index 2121c9f31128..5d26d5510985 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_hwseq.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_hwseq.h
@@ -46,4 +46,9 @@ bool dcn42_dmub_hw_control_lock(struct dc *dc, struct dc_state *context, bool lo
 bool dcn42_is_dmub_hw_lock_supported(const struct dc *dc);
 void dcn42_setup_stereo(struct pipe_ctx *pipe_ctx, struct dc *dc);
 void dcn42_power_down_on_boot(struct dc *dc);
+void dcn42_get_underflow_debug_data(const struct dc *dc,
+	struct timing_generator *tg,
+	struct dc_underflow_debug_data *out_data);
+void dcn42_get_dcc_en_bits(struct dc *dc, int *dcc_en_bits);
+void dcn42_clear_status_bits(struct dc *dc, unsigned int mask);
 #endif
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_init.c
index 1894a4f57a75..d3acec8b12ec 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_init.c
@@ -58,7 +58,7 @@ static const struct hw_sequencer_funcs dcn42_funcs = {
 	.set_avmute = dcn30_set_avmute,
 	.log_hw_state = dcn10_log_hw_state,
 	.get_hw_state = dcn10_get_hw_state,
-	.clear_status_bits = dcn10_clear_status_bits,
+	.clear_status_bits = dcn42_clear_status_bits,
 	.wait_for_mpcc_disconnect = dcn10_wait_for_mpcc_disconnect,
 	.edp_backlight_control = dce110_edp_backlight_control,
 	.edp_power_control = dce110_edp_power_control,
@@ -102,7 +102,7 @@ static const struct hw_sequencer_funcs dcn42_funcs = {
 	.set_disp_pattern_generator = dcn30_set_disp_pattern_generator,
 	.optimize_pwr_state = dcn21_optimize_pwr_state,
 	.exit_optimized_pwr_state = dcn21_exit_optimized_pwr_state,
-	.get_dcc_en_bits = dcn10_get_dcc_en_bits,
+	.get_dcc_en_bits = dcn42_get_dcc_en_bits,
 	.enable_phantom_streams = dcn32_enable_phantom_streams,
 	.disable_phantom_streams = dcn32_disable_phantom_streams,
 	.update_visual_confirm_color = dcn10_update_visual_confirm_color,
@@ -119,7 +119,7 @@ static const struct hw_sequencer_funcs dcn42_funcs = {
 	.enable_plane = dcn35_enable_plane,
 	.update_dchubp_dpp = dcn20_update_dchubp_dpp,
 	.post_unlock_reset_opp = dcn20_post_unlock_reset_opp,
-	.get_underflow_debug_data = dcn30_get_underflow_debug_data,
+	.get_underflow_debug_data = dcn42_get_underflow_debug_data,
 	// Driver PG
 	.hw_block_power_up = dcn42_hw_block_power_up,
 	.hw_block_power_down = dcn42_hw_block_power_down,
diff --git a/drivers/gpu/drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.c b/drivers/gpu/drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.c
index ef389687af03..080e71e87ecf 100644
--- a/drivers/gpu/drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.c
+++ b/drivers/gpu/drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.c
@@ -62,25 +62,54 @@ static void pg_cntl42_restore_global_fgcg_rep(struct pg_cntl *pg_cntl,
 	REG_UPDATE(AZ_CLOCK_CNTL, AZ_GLOBAL_FGCG_REP_DIS, state->az_rep_fgcg);
 }
 
-static bool should_skip_pg_control(bool dc_in_idle_opt, bool power_on, bool block_enabled)
+/*
+ * Return true if a PG request must be issued to move a domain currently in
+ * @status to the requested power state. While idle optimizations are allowed,
+ * IPS owns power gating so power down is deferred to it. Power up is still
+ * requested because the caller is about to program the block.
+ */
+static bool pg_cntl42_need_pg_request(struct pg_cntl *pg_cntl, const char *block,
+		unsigned int inst, bool power_on, enum dcn42_pgfsm_pwr_status status)
 {
-	if (dc_in_idle_opt)
-		return true;
+	if (power_on) {
+		if (status == DCN42_PGFSM_PWR_STATUS_ON)
+			return false;
 
-	if (power_on && block_enabled)
-		return true;
+		if (pg_cntl->ctx->dc->idle_optimizations_allowed)
+			DC_LOG_WARNING("%s %u: power up requested while idle optimizations are allowed, PGFSM_PWR_STATUS=%d\n",
+					block, inst, status);
 
-	if (!power_on && !block_enabled)
 		return true;
+	}
 
-	return false;
+	if (pg_cntl->ctx->dc->idle_optimizations_allowed)
+		return false;
+
+	return status != DCN42_PGFSM_PWR_STATUS_OFF;
 }
 
+/*
+ * Check the PGFSM status read back after a PG request. Returns true if the
+ * domain is powered on so callers track the real HW state, not the request.
+ */
+static bool pg_cntl42_check_pg_result(struct pg_cntl *pg_cntl, const char *block,
+		unsigned int inst, bool power_on, enum dcn42_pgfsm_pwr_status status)
+{
+	enum dcn42_pgfsm_pwr_status expected = power_on ?
+			DCN42_PGFSM_PWR_STATUS_ON : DCN42_PGFSM_PWR_STATUS_OFF;
 
-static bool pg_cntl42_dsc_pg_status(struct pg_cntl *pg_cntl, unsigned int dsc_inst)
+	if (status != expected)
+		DC_LOG_ERROR("%s %u: failed to power %s, PGFSM_PWR_STATUS=%d\n",
+				block, inst, power_on ? "on" : "off", status);
+
+	return status == DCN42_PGFSM_PWR_STATUS_ON;
+}
+
+static enum dcn42_pgfsm_pwr_status pg_cntl42_dsc_pwr_status(struct pg_cntl *pg_cntl,
+		unsigned int dsc_inst)
 {
 	struct dcn_pg_cntl *pg_cntl_dcn = TO_DCN_PG_CNTL(pg_cntl);
-	uint32_t pwr_status = 0;
+	uint32_t pwr_status = DCN42_PGFSM_PWR_STATUS_ON;
 
 	switch (dsc_inst) {
 	case 0: /* DSC0 */
@@ -100,23 +129,29 @@ static bool pg_cntl42_dsc_pg_status(struct pg_cntl *pg_cntl, unsigned int dsc_in
 		break;
 	}
 
-	return pwr_status == 0;
+	return (enum dcn42_pgfsm_pwr_status)pwr_status;
+}
+
+static bool pg_cntl42_dsc_pg_status(struct pg_cntl *pg_cntl, unsigned int dsc_inst)
+{
+	return pg_cntl42_dsc_pwr_status(pg_cntl, dsc_inst) == DCN42_PGFSM_PWR_STATUS_ON;
 }
 
 void pg_cntl42_dsc_pg_control(struct pg_cntl *pg_cntl, unsigned int dsc_inst, bool power_on)
 {
 	struct dcn_pg_cntl *pg_cntl_dcn = TO_DCN_PG_CNTL(pg_cntl);
 	uint32_t power_gate = power_on ? 0 : 1;
-	uint32_t pwr_status = power_on ? 0 : 2;
+	uint32_t pwr_status = power_on ? DCN42_PGFSM_PWR_STATUS_ON : DCN42_PGFSM_PWR_STATUS_OFF;
 	uint32_t org_ip_request_cntl = 0;
 	struct dcn42_global_fgcg_rep_state fgcg_rep_state = {0};
 	bool block_pg_disabled = pg_cntl->ctx->dc->debug.ignore_pg || pg_cntl->ctx->dc->debug.disable_dsc_power_gate;
+	bool block_enabled;
 
 	if (block_pg_disabled && !power_on)
 		return;
 
-	bool block_enabled = pg_cntl42_dsc_pg_status(pg_cntl, dsc_inst);
-	if (should_skip_pg_control(pg_cntl->ctx->dc->idle_optimizations_allowed, power_on, block_enabled))
+	if (!pg_cntl42_need_pg_request(pg_cntl, "DSC", dsc_inst, power_on,
+			pg_cntl42_dsc_pwr_status(pg_cntl, dsc_inst)))
 		return;
 
 	REG_GET(DC_IP_REQUEST_CNTL, IP_REQUEST_EN, &org_ip_request_cntl);
@@ -133,7 +168,7 @@ void pg_cntl42_dsc_pg_control(struct pg_cntl *pg_cntl, unsigned int dsc_inst, bo
 
 		REG_WAIT(DOMAIN16_PG_STATUS,
 				DOMAIN_PGFSM_PWR_STATUS, pwr_status,
-				1, 1000);
+				1, 10000);
 		break;
 	case 1: /* DSC1 */
 		REG_UPDATE(DOMAIN17_PG_CONFIG,
@@ -141,7 +176,7 @@ void pg_cntl42_dsc_pg_control(struct pg_cntl *pg_cntl, unsigned int dsc_inst, bo
 
 		REG_WAIT(DOMAIN17_PG_STATUS,
 				DOMAIN_PGFSM_PWR_STATUS, pwr_status,
-				1, 1000);
+				1, 10000);
 		break;
 	case 2: /* DSC2 */
 		REG_UPDATE(DOMAIN18_PG_CONFIG,
@@ -149,7 +184,7 @@ void pg_cntl42_dsc_pg_control(struct pg_cntl *pg_cntl, unsigned int dsc_inst, bo
 
 		REG_WAIT(DOMAIN18_PG_STATUS,
 				DOMAIN_PGFSM_PWR_STATUS, pwr_status,
-				1, 1000);
+				1, 10000);
 		break;
 	case 3: /* DSC3 */
 		REG_UPDATE(DOMAIN19_PG_CONFIG,
@@ -157,7 +192,7 @@ void pg_cntl42_dsc_pg_control(struct pg_cntl *pg_cntl, unsigned int dsc_inst, bo
 
 		REG_WAIT(DOMAIN19_PG_STATUS,
 				DOMAIN_PGFSM_PWR_STATUS, pwr_status,
-				1, 1000);
+				1, 10000);
 		break;
 	default:
 		BREAK_TO_DEBUGGER();
@@ -167,14 +202,18 @@ void pg_cntl42_dsc_pg_control(struct pg_cntl *pg_cntl, unsigned int dsc_inst, bo
 	if (power_on)
 		pg_cntl42_restore_global_fgcg_rep(pg_cntl, &fgcg_rep_state);
 
+	block_enabled = pg_cntl42_check_pg_result(pg_cntl, "DSC", dsc_inst, power_on,
+			pg_cntl42_dsc_pwr_status(pg_cntl, dsc_inst));
+
 	if (dsc_inst < MAX_PIPES)
-		pg_cntl->pg_pipe_res_enable[PG_DSC][dsc_inst] = power_on;
+		pg_cntl->pg_pipe_res_enable[PG_DSC][dsc_inst] = block_enabled;
 }
 
-static bool pg_cntl42_hubp_dpp_pg_status(struct pg_cntl *pg_cntl, unsigned int hubp_dpp_inst)
+static enum dcn42_pgfsm_pwr_status pg_cntl42_hubp_dpp_pwr_status(struct pg_cntl *pg_cntl,
+		unsigned int hubp_dpp_inst)
 {
 	struct dcn_pg_cntl *pg_cntl_dcn = TO_DCN_PG_CNTL(pg_cntl);
-	uint32_t pwr_status = 0;
+	uint32_t pwr_status = DCN42_PGFSM_PWR_STATUS_ON;
 
 	switch (hubp_dpp_inst) {
 	case 0:
@@ -198,25 +237,31 @@ static bool pg_cntl42_hubp_dpp_pg_status(struct pg_cntl *pg_cntl, unsigned int h
 		break;
 	}
 
-	return pwr_status == 0;
+	return (enum dcn42_pgfsm_pwr_status)pwr_status;
+}
+
+static bool pg_cntl42_hubp_dpp_pg_status(struct pg_cntl *pg_cntl, unsigned int hubp_dpp_inst)
+{
+	return pg_cntl42_hubp_dpp_pwr_status(pg_cntl, hubp_dpp_inst) == DCN42_PGFSM_PWR_STATUS_ON;
 }
 
 void pg_cntl42_hubp_dpp_pg_control(struct pg_cntl *pg_cntl, unsigned int hubp_dpp_inst, bool power_on)
 {
 	struct dcn_pg_cntl *pg_cntl_dcn = TO_DCN_PG_CNTL(pg_cntl);
 	uint32_t power_gate = power_on ? 0 : 1;
-	uint32_t pwr_status = power_on ? 0 : 2;
+	uint32_t pwr_status = power_on ? DCN42_PGFSM_PWR_STATUS_ON : DCN42_PGFSM_PWR_STATUS_OFF;
 	uint32_t org_ip_request_cntl;
 	struct dcn42_global_fgcg_rep_state fgcg_rep_state = {0};
 	bool block_pg_disabled = pg_cntl->ctx->dc->debug.ignore_pg ||
 			pg_cntl->ctx->dc->debug.disable_hubp_power_gate ||
 			pg_cntl->ctx->dc->debug.disable_dpp_power_gate;
+	bool block_enabled;
 
 	if (block_pg_disabled && !power_on)
 		return;
 
-	bool block_enabled = pg_cntl42_hubp_dpp_pg_status(pg_cntl, hubp_dpp_inst);
-	if (should_skip_pg_control(pg_cntl->ctx->dc->idle_optimizations_allowed, power_on, block_enabled))
+	if (!pg_cntl42_need_pg_request(pg_cntl, "HUBP DPP", hubp_dpp_inst, power_on,
+			pg_cntl42_hubp_dpp_pwr_status(pg_cntl, hubp_dpp_inst)))
 		return;
 
 	REG_GET(DC_IP_REQUEST_CNTL, IP_REQUEST_EN, &org_ip_request_cntl);
@@ -230,22 +275,22 @@ void pg_cntl42_hubp_dpp_pg_control(struct pg_cntl *pg_cntl, unsigned int hubp_dp
 	case 0:
 		/* DPP0 & HUBP0 */
 		REG_UPDATE(DOMAIN0_PG_CONFIG, DOMAIN_POWER_GATE, power_gate);
-		REG_WAIT(DOMAIN0_PG_STATUS, DOMAIN_PGFSM_PWR_STATUS, pwr_status, 1, 1000);
+		REG_WAIT(DOMAIN0_PG_STATUS, DOMAIN_PGFSM_PWR_STATUS, pwr_status, 1, 10000);
 		break;
 	case 1:
 		/* DPP1 & HUBP1 */
 		REG_UPDATE(DOMAIN1_PG_CONFIG, DOMAIN_POWER_GATE, power_gate);
-		REG_WAIT(DOMAIN1_PG_STATUS, DOMAIN_PGFSM_PWR_STATUS, pwr_status, 1, 1000);
+		REG_WAIT(DOMAIN1_PG_STATUS, DOMAIN_PGFSM_PWR_STATUS, pwr_status, 1, 10000);
 		break;
 	case 2:
 		/* DPP2 & HUBP2 */
 		REG_UPDATE(DOMAIN2_PG_CONFIG, DOMAIN_POWER_GATE, power_gate);
-		REG_WAIT(DOMAIN2_PG_STATUS, DOMAIN_PGFSM_PWR_STATUS, pwr_status, 1, 1000);
+		REG_WAIT(DOMAIN2_PG_STATUS, DOMAIN_PGFSM_PWR_STATUS, pwr_status, 1, 10000);
 		break;
 	case 3:
 		/* DPP3 & HUBP3 */
 		REG_UPDATE(DOMAIN3_PG_CONFIG, DOMAIN_POWER_GATE, power_gate);
-		REG_WAIT(DOMAIN3_PG_STATUS, DOMAIN_PGFSM_PWR_STATUS, pwr_status, 1, 1000);
+		REG_WAIT(DOMAIN3_PG_STATUS, DOMAIN_PGFSM_PWR_STATUS, pwr_status, 1, 10000);
 		break;
 	default:
 		BREAK_TO_DEBUGGER();
@@ -255,31 +300,34 @@ void pg_cntl42_hubp_dpp_pg_control(struct pg_cntl *pg_cntl, unsigned int hubp_dp
 	if (power_on)
 		pg_cntl42_restore_global_fgcg_rep(pg_cntl, &fgcg_rep_state);
 
+	block_enabled = pg_cntl42_check_pg_result(pg_cntl, "HUBP DPP", hubp_dpp_inst, power_on,
+			pg_cntl42_hubp_dpp_pwr_status(pg_cntl, hubp_dpp_inst));
+
 	DC_LOG_DEBUG("HUBP DPP instance %d, power %s", hubp_dpp_inst,
-		power_on ? "ON" : "OFF");
+		block_enabled ? "ON" : "OFF");
 
 	if (hubp_dpp_inst < MAX_PIPES) {
-		pg_cntl->pg_pipe_res_enable[PG_HUBP][hubp_dpp_inst] = power_on;
-		pg_cntl->pg_pipe_res_enable[PG_DPP][hubp_dpp_inst] = power_on;
+		pg_cntl->pg_pipe_res_enable[PG_HUBP][hubp_dpp_inst] = block_enabled;
+		pg_cntl->pg_pipe_res_enable[PG_DPP][hubp_dpp_inst] = block_enabled;
 	}
 }
 
-static bool pg_cntl42_hpo_pg_status(struct pg_cntl *pg_cntl)
+static enum dcn42_pgfsm_pwr_status pg_cntl42_hpo_pwr_status(struct pg_cntl *pg_cntl)
 {
 	struct dcn_pg_cntl *pg_cntl_dcn = TO_DCN_PG_CNTL(pg_cntl);
-	uint32_t pwr_status = 0;
+	uint32_t pwr_status = DCN42_PGFSM_PWR_STATUS_ON;
 
 	REG_GET(DOMAIN25_PG_STATUS,
 			DOMAIN_PGFSM_PWR_STATUS, &pwr_status);
 
-	return pwr_status == 0;
+	return (enum dcn42_pgfsm_pwr_status)pwr_status;
 }
 
 void pg_cntl42_hpo_pg_control(struct pg_cntl *pg_cntl, bool power_on)
 {
 	struct dcn_pg_cntl *pg_cntl_dcn = TO_DCN_PG_CNTL(pg_cntl);
 	uint32_t power_gate = power_on ? 0 : 1;
-	uint32_t pwr_status = power_on ? 0 : 2;
+	uint32_t pwr_status = power_on ? DCN42_PGFSM_PWR_STATUS_ON : DCN42_PGFSM_PWR_STATUS_OFF;
 	uint32_t org_ip_request_cntl;
 	uint32_t power_forceon;
 	struct dcn42_global_fgcg_rep_state fgcg_rep_state = {0};
@@ -290,9 +338,8 @@ void pg_cntl42_hpo_pg_control(struct pg_cntl *pg_cntl, bool power_on)
 	if (block_pg_disabled && !power_on)
 		return;
 
-	bool block_enabled = pg_cntl42_hpo_pg_status(pg_cntl);
-
-	if (should_skip_pg_control(pg_cntl->ctx->dc->idle_optimizations_allowed, power_on, block_enabled))
+	if (!pg_cntl42_need_pg_request(pg_cntl, "HPO", 0, power_on,
+			pg_cntl42_hpo_pwr_status(pg_cntl)))
 		return;
 
 	REG_GET(DOMAIN25_PG_CONFIG, DOMAIN_POWER_FORCEON, &power_forceon);
@@ -311,27 +358,29 @@ void pg_cntl42_hpo_pg_control(struct pg_cntl *pg_cntl, bool power_on)
 	if (power_on)
 		pg_cntl42_restore_global_fgcg_rep(pg_cntl, &fgcg_rep_state);
 
-	pg_cntl->pg_res_enable[PG_HPO] = power_on;
+	pg_cntl->pg_res_enable[PG_HPO] = pg_cntl42_check_pg_result(pg_cntl, "HPO", 0, power_on,
+			pg_cntl42_hpo_pwr_status(pg_cntl));
 }
 
-static bool pg_cntl42_io_clk_status(struct pg_cntl *pg_cntl)
+static enum dcn42_pgfsm_pwr_status pg_cntl42_io_clk_pwr_status(struct pg_cntl *pg_cntl)
 {
 	struct dcn_pg_cntl *pg_cntl_dcn = TO_DCN_PG_CNTL(pg_cntl);
-	uint32_t pwr_status = 0;
+	uint32_t pwr_status = DCN42_PGFSM_PWR_STATUS_ON;
 
 	REG_GET(DOMAIN22_PG_STATUS,
 		DOMAIN_PGFSM_PWR_STATUS, &pwr_status);
 
-	return pwr_status == 0;
+	return (enum dcn42_pgfsm_pwr_status)pwr_status;
 }
 
 void pg_cntl42_io_clk_pg_control(struct pg_cntl *pg_cntl, bool power_on)
 {
 	struct dcn_pg_cntl *pg_cntl_dcn = TO_DCN_PG_CNTL(pg_cntl);
 	uint32_t power_gate = power_on ? 0 : 1;
-	uint32_t pwr_status = power_on ? 0 : 2;
+	uint32_t pwr_status = power_on ? DCN42_PGFSM_PWR_STATUS_ON : DCN42_PGFSM_PWR_STATUS_OFF;
 	uint32_t org_ip_request_cntl;
 	uint32_t power_forceon;
+	bool block_enabled;
 
 	bool block_pg_disabled = pg_cntl->ctx->dc->debug.ignore_pg ||
 			pg_cntl->ctx->dc->debug.disable_io_clk_power_gate;
@@ -339,9 +388,8 @@ void pg_cntl42_io_clk_pg_control(struct pg_cntl *pg_cntl, bool power_on)
 	if (block_pg_disabled && !power_on)
 		return;
 
-	bool block_enabled = pg_cntl42_io_clk_status(pg_cntl);
-
-	if (should_skip_pg_control(pg_cntl->ctx->dc->idle_optimizations_allowed, power_on, block_enabled))
+	if (!pg_cntl42_need_pg_request(pg_cntl, "DCCG DCIO DCOH", 0, power_on,
+			pg_cntl42_io_clk_pwr_status(pg_cntl)))
 		return;
 
 	REG_GET(DOMAIN22_PG_CONFIG, DOMAIN_POWER_FORCEON, &power_forceon);
@@ -360,20 +408,23 @@ void pg_cntl42_io_clk_pg_control(struct pg_cntl *pg_cntl, bool power_on)
 	REG_UPDATE(DOMAIN22_PG_CONFIG, DOMAIN_POWER_GATE, power_gate);
 	REG_WAIT(DOMAIN22_PG_STATUS, DOMAIN_PGFSM_PWR_STATUS, pwr_status, 1, 1000);
 
-	pg_cntl->pg_res_enable[PG_DCCG] = power_on;
-	pg_cntl->pg_res_enable[PG_DCOH] = power_on;
-	pg_cntl->pg_res_enable[PG_DCIO] = power_on;
+	block_enabled = pg_cntl42_check_pg_result(pg_cntl, "DCCG DCIO DCOH", 0, power_on,
+			pg_cntl42_io_clk_pwr_status(pg_cntl));
+
+	pg_cntl->pg_res_enable[PG_DCCG] = block_enabled;
+	pg_cntl->pg_res_enable[PG_DCOH] = block_enabled;
+	pg_cntl->pg_res_enable[PG_DCIO] = block_enabled;
 }
 
-static bool pg_cntl42_plane_otg_status(struct pg_cntl *pg_cntl)
+static enum dcn42_pgfsm_pwr_status pg_cntl42_plane_otg_pwr_status(struct pg_cntl *pg_cntl)
 {
 	struct dcn_pg_cntl *pg_cntl_dcn = TO_DCN_PG_CNTL(pg_cntl);
-	uint32_t pwr_status = 0;
+	uint32_t pwr_status = DCN42_PGFSM_PWR_STATUS_ON;
 
 	REG_GET(DOMAIN24_PG_STATUS,
 		DOMAIN_PGFSM_PWR_STATUS, &pwr_status);
 
-	return pwr_status == 0;
+	return (enum dcn42_pgfsm_pwr_status)pwr_status;
 }
 
 void pg_cntl42_mpcc_pg_control(struct pg_cntl *pg_cntl,
@@ -406,24 +457,25 @@ void pg_cntl42_optc_pg_control(struct pg_cntl *pg_cntl,
 	if (optc_inst < MAX_PIPES)
 		pg_cntl->pg_pipe_res_enable[PG_OPTC][optc_inst] = power_on;
 }
-static bool pg_cntl42_mem_status(struct pg_cntl *pg_cntl)
+static enum dcn42_pgfsm_pwr_status pg_cntl42_mem_pwr_status(struct pg_cntl *pg_cntl)
 {
 	struct dcn_pg_cntl *pg_cntl_dcn = TO_DCN_PG_CNTL(pg_cntl);
-	uint32_t pwr_status = 0;
+	uint32_t pwr_status = DCN42_PGFSM_PWR_STATUS_ON;
 
 	REG_GET(DOMAIN23_PG_STATUS,
 		DOMAIN_PGFSM_PWR_STATUS, &pwr_status);
 
-	return pwr_status == 0;
+	return (enum dcn42_pgfsm_pwr_status)pwr_status;
 }
 
 void pg_cntl42_mem_pg_control(struct pg_cntl *pg_cntl, bool power_on)
 {
 	struct dcn_pg_cntl *pg_cntl_dcn = TO_DCN_PG_CNTL(pg_cntl);
 	uint32_t power_gate = power_on ? 0 : 1;
-	uint32_t pwr_status = power_on ? 0 : 2;
+	uint32_t pwr_status = power_on ? DCN42_PGFSM_PWR_STATUS_ON : DCN42_PGFSM_PWR_STATUS_OFF;
 	uint32_t org_ip_request_cntl;
 	uint32_t power_forceon;
+	bool block_enabled;
 
 	bool block_pg_disabled = pg_cntl->ctx->dc->debug.ignore_pg ||
 			pg_cntl->ctx->dc->debug.disable_mem_power_gate;
@@ -431,8 +483,8 @@ void pg_cntl42_mem_pg_control(struct pg_cntl *pg_cntl, bool power_on)
 	if (block_pg_disabled && !power_on)
 		return;
 
-	bool block_enabled = pg_cntl42_mem_status(pg_cntl);
-	if (should_skip_pg_control(pg_cntl->ctx->dc->idle_optimizations_allowed, power_on, block_enabled))
+	if (!pg_cntl42_need_pg_request(pg_cntl, "DCHUBBUB DCHVM", 0, power_on,
+			pg_cntl42_mem_pwr_status(pg_cntl)))
 		return;
 	REG_GET(DOMAIN23_PG_CONFIG, DOMAIN_POWER_FORCEON, &power_forceon);
 	if (power_forceon)
@@ -450,25 +502,28 @@ void pg_cntl42_mem_pg_control(struct pg_cntl *pg_cntl, bool power_on)
 	REG_UPDATE(DOMAIN23_PG_CONFIG, DOMAIN_POWER_GATE, power_gate);
 	REG_WAIT(DOMAIN23_PG_STATUS, DOMAIN_PGFSM_PWR_STATUS, pwr_status, 1, 1000);
 
-	pg_cntl->pg_res_enable[PG_DCHUBBUB] = power_on;
-	pg_cntl->pg_res_enable[PG_DCHVM] = power_on;
+	block_enabled = pg_cntl42_check_pg_result(pg_cntl, "DCHUBBUB DCHVM", 0, power_on,
+			pg_cntl42_mem_pwr_status(pg_cntl));
+
+	pg_cntl->pg_res_enable[PG_DCHUBBUB] = block_enabled;
+	pg_cntl->pg_res_enable[PG_DCHVM] = block_enabled;
 }
-static bool pg_cntl42_dio_pg_status(struct pg_cntl *pg_cntl)
+static enum dcn42_pgfsm_pwr_status pg_cntl42_dio_pwr_status(struct pg_cntl *pg_cntl)
 {
 	struct dcn_pg_cntl *pg_cntl_dcn = TO_DCN_PG_CNTL(pg_cntl);
-	uint32_t pwr_status = 0;
+	uint32_t pwr_status = DCN42_PGFSM_PWR_STATUS_ON;
 
 	REG_GET(DOMAIN26_PG_STATUS,
 		DOMAIN_PGFSM_PWR_STATUS, &pwr_status);
 
-	return pwr_status == 0;
+	return (enum dcn42_pgfsm_pwr_status)pwr_status;
 }
 
 void pg_cntl42_dio_pg_control(struct pg_cntl *pg_cntl, bool power_on)
 {
 	struct dcn_pg_cntl *pg_cntl_dcn = TO_DCN_PG_CNTL(pg_cntl);
 	uint32_t power_gate = power_on ? 0 : 1;
-	uint32_t pwr_status = power_on ? 0 : 2;
+	uint32_t pwr_status = power_on ? DCN42_PGFSM_PWR_STATUS_ON : DCN42_PGFSM_PWR_STATUS_OFF;
 	uint32_t org_ip_request_cntl;
 	struct dcn42_global_fgcg_rep_state fgcg_rep_state = {0};
 
@@ -478,8 +533,8 @@ void pg_cntl42_dio_pg_control(struct pg_cntl *pg_cntl, bool power_on)
 	if (block_pg_disabled && !power_on)
 		return;
 
-	bool block_enabled = pg_cntl42_dio_pg_status(pg_cntl);
-	if (should_skip_pg_control(pg_cntl->ctx->dc->idle_optimizations_allowed, power_on, block_enabled))
+	if (!pg_cntl42_need_pg_request(pg_cntl, "DIO", 0, power_on,
+			pg_cntl42_dio_pwr_status(pg_cntl)))
 		return;
 
 	REG_GET(DC_IP_REQUEST_CNTL, IP_REQUEST_EN, &org_ip_request_cntl);
@@ -495,7 +550,8 @@ void pg_cntl42_dio_pg_control(struct pg_cntl *pg_cntl, bool power_on)
 	if (power_on)
 		pg_cntl42_restore_global_fgcg_rep(pg_cntl, &fgcg_rep_state);
 
-	pg_cntl->pg_res_enable[PG_DIO] = power_on;
+	pg_cntl->pg_res_enable[PG_DIO] = pg_cntl42_check_pg_result(pg_cntl, "DIO", 0, power_on,
+			pg_cntl42_dio_pwr_status(pg_cntl));
 
 }
 
@@ -503,11 +559,12 @@ void pg_cntl42_plane_otg_pg_control(struct pg_cntl *pg_cntl, bool power_on)
 {
 	struct dcn_pg_cntl *pg_cntl_dcn = TO_DCN_PG_CNTL(pg_cntl);
 	uint32_t power_gate = power_on ? 0 : 1;
-	uint32_t pwr_status = power_on ? 0 : 2;
+	uint32_t pwr_status = power_on ? DCN42_PGFSM_PWR_STATUS_ON : DCN42_PGFSM_PWR_STATUS_OFF;
 	uint32_t org_ip_request_cntl;
 	unsigned int i;
 	bool all_mpcc_disabled = true, all_opp_disabled = true;
 	bool all_optc_disabled = true, all_stream_disabled = true;
+	bool block_enabled;
 
 	bool block_pg_disabled = pg_cntl->ctx->dc->debug.ignore_pg ||
 			pg_cntl->ctx->dc->debug.disable_optc_power_gate;
@@ -515,9 +572,8 @@ void pg_cntl42_plane_otg_pg_control(struct pg_cntl *pg_cntl, bool power_on)
 	if (block_pg_disabled && !power_on)
 		return;
 
-	bool block_enabled = pg_cntl42_plane_otg_status(pg_cntl);
-
-	if (should_skip_pg_control(pg_cntl->ctx->dc->idle_optimizations_allowed, power_on, block_enabled))
+	if (!pg_cntl42_need_pg_request(pg_cntl, "MPC OPP OPTC", 0, power_on,
+			pg_cntl42_plane_otg_pwr_status(pg_cntl)))
 		return;
 
 	for (i = 0; i < pg_cntl->ctx->dc->res_pool->pipe_count; i++) {
@@ -552,10 +608,13 @@ void pg_cntl42_plane_otg_pg_control(struct pg_cntl *pg_cntl, bool power_on)
 	REG_UPDATE(DOMAIN24_PG_CONFIG, DOMAIN_POWER_GATE, power_gate);
 	REG_WAIT(DOMAIN24_PG_STATUS, DOMAIN_PGFSM_PWR_STATUS, pwr_status, 1, 1000);
 
+	block_enabled = pg_cntl42_check_pg_result(pg_cntl, "MPC OPP OPTC", 0, power_on,
+			pg_cntl42_plane_otg_pwr_status(pg_cntl));
+
 	for (i = 0; i < pg_cntl->ctx->dc->res_pool->pipe_count; i++) {
-		pg_cntl->pg_pipe_res_enable[PG_MPCC][i] = power_on;
-		pg_cntl->pg_pipe_res_enable[PG_OPP][i] = power_on;
-		pg_cntl->pg_pipe_res_enable[PG_OPTC][i] = power_on;
+		pg_cntl->pg_pipe_res_enable[PG_MPCC][i] = block_enabled;
+		pg_cntl->pg_pipe_res_enable[PG_OPP][i] = block_enabled;
+		pg_cntl->pg_pipe_res_enable[PG_OPTC][i] = block_enabled;
 	}
 }
 
@@ -565,17 +624,18 @@ void pg_cntl42_init_pg_status(struct pg_cntl *pg_cntl)
 	unsigned int i = 0;
 	bool block_enabled;
 
-	pg_cntl->pg_res_enable[PG_HPO] = pg_cntl42_hpo_pg_status(pg_cntl);
+	pg_cntl->pg_res_enable[PG_HPO] =
+			pg_cntl42_hpo_pwr_status(pg_cntl) == DCN42_PGFSM_PWR_STATUS_ON;
 
-	block_enabled = pg_cntl42_io_clk_status(pg_cntl);
+	block_enabled = pg_cntl42_io_clk_pwr_status(pg_cntl) == DCN42_PGFSM_PWR_STATUS_ON;
 	pg_cntl->pg_res_enable[PG_DCCG] = block_enabled;
 	pg_cntl->pg_res_enable[PG_DCIO] = block_enabled;
 	pg_cntl->pg_res_enable[PG_DCOH] = block_enabled;
 
-	block_enabled = pg_cntl42_dio_pg_status(pg_cntl);
+	block_enabled = pg_cntl42_dio_pwr_status(pg_cntl) == DCN42_PGFSM_PWR_STATUS_ON;
 	pg_cntl->pg_res_enable[PG_DIO] = block_enabled;
 
-	block_enabled = pg_cntl42_mem_status(pg_cntl);
+	block_enabled = pg_cntl42_mem_pwr_status(pg_cntl) == DCN42_PGFSM_PWR_STATUS_ON;
 	pg_cntl->pg_res_enable[PG_DCHUBBUB] = block_enabled;
 	pg_cntl->pg_res_enable[PG_DCHVM] = block_enabled;
 
@@ -591,7 +651,7 @@ void pg_cntl42_init_pg_status(struct pg_cntl *pg_cntl)
 		pg_cntl->pg_pipe_res_enable[PG_DSC][i] = block_enabled;
 	}
 
-	block_enabled = pg_cntl42_plane_otg_status(pg_cntl);
+	block_enabled = pg_cntl42_plane_otg_pwr_status(pg_cntl) == DCN42_PGFSM_PWR_STATUS_ON;
 	for (i = 0; i < pg_cntl->ctx->dc->res_pool->pipe_count; i++) {
 		pg_cntl->pg_pipe_res_enable[PG_MPCC][i] = block_enabled;
 		pg_cntl->pg_pipe_res_enable[PG_OPP][i] = block_enabled;
diff --git a/drivers/gpu/drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.h b/drivers/gpu/drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.h
index 813fa5c81172..794edd41a425 100644
--- a/drivers/gpu/drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.h
+++ b/drivers/gpu/drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.h
@@ -7,6 +7,14 @@
 
 #include "pg_cntl.h"
 
+/* DOMAINn_PG_STATUS.DOMAIN_PGFSM_PWR_STATUS encoding */
+enum dcn42_pgfsm_pwr_status {
+	DCN42_PGFSM_PWR_STATUS_ON = 0,
+	DCN42_PGFSM_PWR_STATUS_ON_IN_PROGRESS = 1,
+	DCN42_PGFSM_PWR_STATUS_OFF = 2,
+	DCN42_PGFSM_PWR_STATUS_OFF_IN_PROGRESS = 3,
+};
+
 #define PG_CNTL_REG_LIST_DCN42()\
 	SR(DOMAIN0_PG_CONFIG), \
 	SR(DOMAIN1_PG_CONFIG), \
-- 
2.43.0

