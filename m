Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F56606A322
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 19:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Bp4HuAc3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 665A210FBD1;
	Tue,  1 Dec 2026 19:03:30 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013037.outbound.protection.outlook.com
 [40.93.196.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3AAD110FC04
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 19:03:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XswQUJCCWTaPoZukxjbQGcOjS636aUisGKsEvfh19NUTOPy6Z5Uc9uIrw4q+erwUZH2J35gogfmcJfXG3uRaw7v/pKCenNdHZkYyFO6tcLHlaDm8OTbqdqMuNGTfPSHOiihgLItia/PCdyAum+7wvLCds7qCDV5OX9igS7wyumPqQ7ruqnNi8v6JrnE0EmHRUvdHQdzStatnf1fNOsdTDAzFIhrwGUCiZBWZTgojvslCLSDcrQu8Es+yT9aUBvlvNxmJCwanVBBzig/dabJkxLHWc32wMxxYhhZUqsJbfLvDl2b2OUXvCs/ennQpHKjJQqPAJYeQ6WVerZfsnBXE1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P7wMiFEpWs0XMUfPbSdfmLIPUfsA5RyAfVMlPvu48sU=;
 b=WFYnUx4bi5BVdUW8AzS7GI0N2Cug4/+h/wKfYUgKCJqmQQIjdf0/1WS/hjO+yelx/baVt/unZvRwVMQbovkwsd/linD4HwvdH75etUi/k4BxBtOB3/4p9dLQVpxjFq2/z8t62QI9UxVR1XkSPOOmm4WYi10YR2dKHF8miww2Z8VMjUa9S1wu2v82IAAvr0QGw94INbcmKEDWM1GulOrFoGTNz1ikOwSt4mqBdHSRSQc9rSIJ2iivoruW5U8RlREj6dnzji4aszZV6D2pOFDfJZppn0i2WeMfMyurISud4VcrB2w4T0ii8OLy4EMalSXrN8KWxjzO/fD8aDvDb3n+PQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P7wMiFEpWs0XMUfPbSdfmLIPUfsA5RyAfVMlPvu48sU=;
 b=Bp4HuAc3ativrEfixy8D457h/Vbfl1R/HJ4WRlrDTJ9JS1mLRJnGfTCb49YvK+cxyKVRxs6jm7aJU/BHfOIf1afxHOmXRAO2xF7TiuL7CcJ7rdZOwlawY9/lznlvdGr1FeI4Hf7XckURf7Yt1Y6y1lQhhBGTcvUce8Iemx8jaDI=
Received: from DS1PR02CA0012.namprd02.prod.outlook.com (2603:10b6:8:452::9) by
 CY5PR12MB6300.namprd12.prod.outlook.com (2603:10b6:930:f::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Tue, 1 Dec 2026 19:03:19 +0000
Received: from DM3PEPF000265B0.namprd02.prod.outlook.com
 (2603:10b6:8:452:cafe::7a) by DS1PR02CA0012.outlook.office365.com
 (2603:10b6:8:452::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 19:03:19 +0000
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
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 19:03:19 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 13:03:17 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ilya Bakoulin <Ilya.Bakoulin@amd.com>, Chris Park
 <chris.park@amd.com>, George Zhang <george.zhang@amd.com>
Subject: [PATCH 12/30] drm/amd/display: Fix HDMI FRL no_timeout behavior
Date: Tue, 1 Dec 2026 13:57:48 -0500
Message-ID: <20261201190245.360906-13-george.zhang@amd.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B0:EE_|CY5PR12MB6300:EE_
X-MS-Office365-Filtering-Correlation-Id: 88cf9509-6fe0-452d-527b-08df4fddc36f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|10067099003|11063799006|56012099006|261102123227099003|261021121427099003|261009223027099003|261009220027099003|261009223327099003|261021123027099003|261009221727099003|261009221227099003|261028144727099003|261022105027099003|261022075727099003|261026140227099003|18002099003|22082099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: L/7g8Lz/zUwEjOQMWsC0L5ucudHUzW2eB9PB8+umhS68tOyAr6YpjUr8tjANjwje0W/kXR4n/436Ar4Dm0cHDWtSyE63Q9kCm7oI0sAZG4ioFv8LRtqv0hssvFRc2xRQdrvH9zxBM4VrK5T1cW/zbVdn8mA3Rq5BkJO0btnlV9UJutqjVuZmcmzalj1ADynN9eF2aW6ktDq53tCNzTUJ1jUltJus3VZBNA/yrBFQrOHPYpyUnkI1HPsU7fcDAwQ0FLLJ231BBSD23sh4DTXfb18OWLN98BK6JMXMcWCZB/5iZ4+7fsf70iEOuzFn5YxkvC31NNOpneeFLwgvTLqzg7p7Q+juUrUvL0MsK2M3uw7M//KnyLqJ60pjbkvOJ8BjH73fkNKqtLfFdYRVKDzHfG8SwbegLmwztVIMZzWij2eDzTzO6BoJMSoa2QqFrKdxpWuj+amUqASYMnu36DLpJ7uHxniD3fbLFpYoq7/Gq+gF5HEcnVdG7FbzbUtPeCWm3iSM0vIlOmg49D5t3jr+o3Mdr6bgruoZSjdl3JdJIah3GCI9+bP6Ipqd5w4XokG8Lo0f+tPO2f9Y+6MsF9ZmoRxlooC1Ej3GFRUGv/6sMUyidYE/niZhMIvjE931lRbsBOa1u3VYsCVfUUPywm+ryCjveRuhIPf1V3yQpkcOx26IagFk8peij42jjHE1+ahnIL9uu4H1TraDkemnyWeweg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(10067099003)(11063799006)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003)(261009220027099003)(261009223327099003)(261021123027099003)(261009221727099003)(261009221227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003)(18002099003)(22082099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: PsE/ClFzOcop5oVEGcOtcu2ajhZUPe2aE8vWt/KsRtzJnNY5i3+u2hdp0/uj8fSWXLNEihq4n5P/JhQjnEo1Zwoopok5txZcuj6m5ec4znlUlQ5CAFpTx2yAFi+2z+08uGvDDzr3SeMdLlzfe0r9xCjC/+P4e89LwknAJDEbGXo+5J5PANej6gjY2tpOlyhZ5hJOt/NzQIyJGe0HYuCGc7LHPuR5s48/SlfplD4SU/GAJKv3c6YMS9SGS9G7+jZJyPKTeMwbP9kUdeGq1rqMz3LnCYHu+Sr9DLIIIsYzA5ninFOpYbRPSiS9V/R9XBEOFR9Nj24qqMy4vHmcBvzimQXSijem0AHhhRDRntFwUYutpBuUGhezv7GBrvTgO2W+wUZbphT2iHMQbCEOy/7+SkZhuAzYc8z25DfEC1VCNWs4/aR0bcmrfIW5thcrMDzP
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 19:03:19.4327 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 88cf9509-6fe0-452d-527b-08df4fddc36f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265B0.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6300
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

From: Ilya Bakoulin <Ilya.Bakoulin@amd.com>

[Why/How]
Addresses a couple issues encountered while running compliance tests
that assert the no_timeout flag:
- Handle a couple of additional cases where link rate is not updated
  properly during a no_timeout test sequence due to the link not being
  cycled on/off
- Increase polling rate while no_timeout is asserted to ensure we
  respond to updates in a reasonable amount of time (<10ms)

Cc: Chris Park <chris.park@amd.com>
Signed-off-by: Ilya Bakoulin <Ilya.Bakoulin@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 .../drm/amd/display/dc/link/link_dpms_v1.c    |  1 +
 .../display/dc/link/protocols/link_hdmi_frl.c | 25 +++++++++++++------
 .../display/dc/link/protocols/link_hdmi_frl.h |  1 +
 3 files changed, 19 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/link/link_dpms_v1.c b/drivers/gpu/drm/amd/display/dc/link/link_dpms_v1.c
index 4677ad4a2cd0..09162d56b350 100644
--- a/drivers/gpu/drm/amd/display/dc/link/link_dpms_v1.c
+++ b/drivers/gpu/drm/amd/display/dc/link/link_dpms_v1.c
@@ -2068,6 +2068,7 @@ static enum dc_status enable_link_hdmi_frl(struct pipe_ctx *pipe_ctx)
 	frl_phy_clock_source_id = hdmi_frl_find_matching_phypll(stream->link);
 
 	FRL_INFO("FRL LINK TRAINING:  LTS:P Start\n");
+	hdmi_frl_cycle_link_on_no_timeout_rate_change(stream->link);
 	/* Setup FRL PHY, enable HDMI character clock and HPO link encoder */
 	core_dc->hwss.setup_hdmi_frl_link(stream->link,
 			(pipe_ctx->stream_res.hpo_frl_stream_enc->id - ENGINE_ID_HPO_0),
diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c b/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c
index cb201c9ee3c6..235588174940 100644
--- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c
+++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c
@@ -781,6 +781,20 @@ static enum link_result hdmi_frl_perform_link_training(struct ddc_service *ddc_s
 	return result;
 }
 
+/* disable_link_output is a no-op while in FLT_no_timeout mode, so if the FRL
+ * rate changed since the no_timeout training, cycle the link off here so that
+ * the subsequent PHY setup properly applies the new link rate.
+ */
+void hdmi_frl_cycle_link_on_no_timeout_rate_change(struct dc_link *link)
+{
+	if (!link->frl_flags.no_timeout ||
+			link->frl_flags.no_timeout_frl_link_rate == link->frl_link_settings.frl_link_rate)
+		return;
+
+	link->hpo_frl_link_enc->funcs->disable_link_encoder(link->hpo_frl_link_enc);
+	link->link_enc->funcs->disable_output(link->link_enc, SIGNAL_TYPE_HDMI_FRL);
+}
+
 enum link_result hdmi_frl_perform_link_training_with_retries(
 	struct dc_link *link)
 {
@@ -836,14 +850,7 @@ enum link_result hdmi_frl_perform_link_training_with_fallback(
 
 		msleep(200);
 
-		/* If we're in a NO_TIMEOUT state and link rate changes, cycle the link on/off
-		 * so that the new link rate is properly applied */
-		if (link->frl_flags.no_timeout) {
-			if (link->frl_flags.no_timeout_frl_link_rate != link->frl_link_settings.frl_link_rate) {
-				link->hpo_frl_link_enc->funcs->disable_link_encoder(link->hpo_frl_link_enc);
-				link->link_enc->funcs->disable_output(link->link_enc, SIGNAL_TYPE_HDMI_FRL);
-			}
-		}
+		hdmi_frl_cycle_link_on_no_timeout_rate_change(link);
 
 		link->ctx->dc->hwss.setup_hdmi_frl_link(link, 0,
 				frl_phy_clock_source_id);
@@ -1108,6 +1115,8 @@ void hdmi_frl_set_preferred_link_settings(struct dc *dc,
 		/* Find proper clock source in HDMI FRL mode for phy used for DCCG */
 		frl_phy_clock_source_id = hdmi_frl_find_matching_phypll(link);
 
+		hdmi_frl_cycle_link_on_no_timeout_rate_change(link);
+
 		dc->hwss.setup_hdmi_frl_link(link,
 				(pipe->stream_res.hpo_frl_stream_enc->id - ENGINE_ID_HPO_0),
 				frl_phy_clock_source_id);
diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.h b/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.h
index abeec56c6528..fd6d401e090e 100644
--- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.h
+++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.h
@@ -31,6 +31,7 @@ void hdmi_frl_LTS_clear_Update_flag(struct ddc_service *ddc_service);
 void hdmi_frl_poll_start(struct ddc_service *ddc_service);
 void hdmi_frl_LTS_clear_Link_Setting(struct ddc_service *ddc_service);
 void hdmi_frl_retrieve_link_cap(struct dc_link *link, struct dc_sink *sink);
+void hdmi_frl_cycle_link_on_no_timeout_rate_change(struct dc_link *link);
 enum link_result hdmi_frl_perform_link_training_with_retries(
 	struct dc_link *link);
 enum link_result hdmi_frl_perform_link_training_with_fallback(
-- 
2.56.1

