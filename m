Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F44606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 20:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iyaYuspW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 940D810FCFD;
	Tue,  1 Dec 2026 20:31:07 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013063.outbound.protection.outlook.com
 [40.107.201.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E6AC10FCF7
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 20:27:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xsrVx7M9VUwgs2CB/p/tvxSbIS+qZ3p46pfogcp851l+5DjCqkBqWUkLH6iVkMsmhc2qZ6g+hJY9W3T88s/bBRLY6k67QgrtmpNfAZcylaYo6WVQrdSoNvNg0GLYWs5+Tkr7sArZaeboEep/1W9bRPmFD7uuWvPQF3EPeVn3Twgo+dm/hkrwRFvwlNtRvpU+VRbxoUdcy8/eI5PgfX6RTFiiVHqf86DS5zXYNgzKbkZwf9eUYo8Cnd2ugacv/o+TkCmid3sGOLWFOg8+J7ggZkAv3mSCBiwtAkCnXYBoxtJ4l+uHMb/I6CZgxEwSsLERY+rUcMyQ8ifF/ACEN0Kqxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZQ/M5R4xrkiOk5yjLwx9bxPr3hDJzwLPwXhyud6APGM=;
 b=uls+0phzHmCzpQ5MD14QDDeuy1xOcCFk7mtdIz8HMYN6BtbUNsQ6GnVJu9X6y7FpxwZGo+gw/iCyyOES8X0WMAGKarNZRqZyUjjhfpoWj6DnnFqxQ1L9EC7LspuP7L8JtnE1isIInedBD5VvLMF5wSm9V2feA5aDRvv0bACveVDIaKGoVTmTvnGp2BhedwoQ+3NafsFJ/9ibPYarUZ47YGerepn0VH49/NKAoe0/WkB79t9kAdw/gaJDcMdkqktPWqd7SLRMtUzgWpsw/VA8Hl2wPFx3Fze/7QeDzGlpsiUZhmgAwkd+CURNtmQvFVEUnUUt3YOUfAT+DJBiVt397g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZQ/M5R4xrkiOk5yjLwx9bxPr3hDJzwLPwXhyud6APGM=;
 b=iyaYuspWMJAbEN4xS414x6is06b0axUKq8vpAspOp29OCYH0R7K+Ww93ug2q+eahEUFJ/AgEnnL2Ta1OCK/1vBBmOhJrsYAXfgSAQEOrGjn8yT68kuRkZVXdKm86yRED7qPl2p4vtqSKx+ACh/Rjin4wushnEQfr6lnZTd+y9/Q=
Received: from CH2PR08CA0007.namprd08.prod.outlook.com (2603:10b6:610:5a::17)
 by PH8PR12MB6772.namprd12.prod.outlook.com (2603:10b6:510:1c7::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 20:27:11 +0000
Received: from DSM2EPF0000000E.namprd02.prod.outlook.com
 (2603:10b6:610:5a:cafe::5a) by CH2PR08CA0007.outlook.office365.com
 (2603:10b6:610:5a::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.8 via Frontend Transport; Tue, 1
 Dec 2026 20:27:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DSM2EPF0000000E.mail.protection.outlook.com (10.167.23.8) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 20:27:09 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 14:26:42 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Taimur Hassan <Syed.Hassan@amd.com>, George Zhang
 <george.zhang@amd.com>
Subject: [PATCH v2 30/30] drm/amd/display: Promote DC to 3.2.410
Date: Tue, 1 Dec 2026 15:23:04 -0500
Message-ID: <20261201202451.463794-32-george.zhang@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201202451.463794-2-george.zhang@amd.com>
References: <20261201202451.463794-2-george.zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000E:EE_|PH8PR12MB6772:EE_
X-MS-Office365-Filtering-Correlation-Id: cd6c6578-6f77-4675-4e2d-08df4fe979ac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|18002099003|261009223027099003|3023799007|22082099003|56012099006|10067099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: EbSWn9wCj8aLLoOLp7WYVVBozMQ4iVXhdvvCC3wlzO95ERAM0WqVsuhvrphyua4J6DfxhoXsBlcELAceXAcZ8aEwW/kf1pzZbQNbowslCx84BfmuwLEipNLAXmmp/JAS/SGJwaMy1sdf57Yn/d4XyRRTw+xSJYjBZyo2ye0KGGZGbTHy7YmkB0FUvkXRJQeQlRj54sGr4dinRamtYb8QyJVjoRR6eNKMgePrRr7eWwX10bEzrpkjtDtNbTIOwvCzC+xjfyccYQHI2ViH7wJJsZENLth4waApMseITvXbp2Z+TQUIC6t/7ZD4lnNY9rFNak/nlc0dw247P0fgXV+f9PS/6JbVfMqvkBd52XixaZt1zV2GPnAcgsBv+UugDYsvEbELZEGdi2uU+gO85lvyk9KBdeD6PA/oURiW4u+JKfuxmkJJc0/2xSveECYdQdq/IMobrQMSyp+uO9fLqQEe+/c4W/XGVK9fRNHwHjihHAkH+zpHQmvqRWQNhI7IKtuRHdeXVgb8cCHjHWtpDtJ4pziRZoXbZ6s9YLVwq87StjR+sWQYKJLswDYoh0dVHgf4XNt3FOoWMh48NklhVYWablZAsY80orzXSVkDd1kcZyoJsvkFZ/nCI4ILDV1hUTxQPzI1bz33yBayMSBrKLLHFk9QVNrN7dqLrHmH0OYMo3rHfPXMK+vx6F4oEtKqeL+POgAyQNjtzhTaRsJ0lOK0Vg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(18002099003)(261009223027099003)(3023799007)(22082099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 13PubFJMY3wQ2z39catugHtpVc0vkouKxpRErYDbRNNJhMEY0ShmpR02yT9CGnFzMOCjwt/9hUE9U8unuK3XybCBacoW6T77PVr+CVB1GNpB/7w52rEOMFYxUqxIyVc+A/eExdxi+jrnJ/VEj8HoogSLTUAPPh2JLMSI9BKk1oTbAPuAdrBG8TpgVcnwTb8lHFscr8y2JgcBuRIjuuwdj80VvBfFxVWjW0ZYyq/7oEdNe1UGkLTnkV/f1o7a7v63ou+Mt1iz/3LzFNZh25jIYPdCcCp7zkkKGZSymuKDPNWjcueSegVLmCYiMsDBqssc4h6i1j6dLQ9uOAszBCCNkdiiuvgcN/jccgGdXQ9CfmcOOuCkqNZlgRe0N6aIADTyqfIAV4s7yWRuH3oYsvC+ZQI36SH8yeLmZj90qIUAll6gpyCXoDpQtoEP82NY+YBj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:27:09.6389 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cd6c6578-6f77-4675-4e2d-08df4fe979ac
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6772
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

From: Taimur Hassan <Syed.Hassan@amd.com>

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

Signed-off-by: Taimur Hassan <Syed.Hassan@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 drivers/gpu/drm/amd/display/dc/dc.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dc.h b/drivers/gpu/drm/amd/display/dc/dc.h
index 134204f4b051..f25e75b44c93 100644
--- a/drivers/gpu/drm/amd/display/dc/dc.h
+++ b/drivers/gpu/drm/amd/display/dc/dc.h
@@ -69,7 +69,7 @@ struct dcn_dsc_reg_state;
 struct dcn_optc_reg_state;
 struct dcn_dccg_reg_state;
 
-#define DC_VER "3.2.409"
+#define DC_VER "3.2.410"
 
 /**
  * MAX_SURFACES - representative of the upper bound of surfaces that can be piped to a single CRTC
-- 
2.56.1

