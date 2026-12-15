Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 305E7606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=q5hwIUnR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C6D031122BC;
	Tue, 15 Dec 2026 21:17:20 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012009.outbound.protection.outlook.com [52.101.48.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8FA8A1122BC
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:17:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eyjjmXnaEEUqd84lQjW2e75kCD4ZVCyFL1ghRHr2QxkNCbJSsMhXfJpRmj37TqF9urKMzMWntN2U1P+uSwXovfSpPnZEP2kaV+5roQYvKLQXhQZJC6LFYqnK044sE7i3qUjGqn40LAFk7xEQSjSryRkuFxoNjk6CP6gC2+QEUPrW56bNJUbV7xb5Tg03HrHBhxCISQJJ4JhWByrvjiCoj1yqcLyI5BQ4UkzcRd3QXX8ZpzFjF447k6zqDkQIGTPkkQlV9stWC8WcSUmcGEoGZkBbaSmlLsOTQBy0kN61x47fDgNJpWVDRi7TNz6md5nR883LdtOVxDFqtsmkttFhnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2PdK5FW+14oaV9Lm5hUvcoi/VElKxrsdL7zky39FWng=;
 b=MaRJ05NFKDGUF3FwnabYd12YID+OZRCaq5HyR9RstWdX5Bcsy72yB/2DL59sGqI89yqfc7uADpgyUlZRcU2xgVShSPNAEI/FrkJ/cfDmsRs22F/5y/56kzU/Rvf9oLLCptRp68bTZ8Z3JYJ7+EVz1ENV6KCipN3Lr6hpy2WjR5wGVn7VYA0Ek7al/bRs89WBlpqrLtH1+qmm7nxY7vkoWgI2LcimW3syf9xABP1icq+ioGvLC6iZKt92XFf6z10205GZ3rz0FCB1vVC1fk5NPC0+LRRAItSJaHvSbQFkaH3txXytyPNY0exP/7if7P0QIlWq5EUy4RyrZIGr5OhraQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2PdK5FW+14oaV9Lm5hUvcoi/VElKxrsdL7zky39FWng=;
 b=q5hwIUnRXqWOu/61kTSm8aTlDDTXygFyDVuoAN+6tTDaj1TCwoSw5p/f/As6Be0GVNACq2ff2+0fSxAkDiua0IRQpFk1oa9kMScNrJLB6WW2KYTZNfXpxldixp+wIrsp7lzRHo6MxoreP8Xavqs2cpW/FJN+ASpcSkWCeUIhBuo=
Received: from DS7PR03CA0013.namprd03.prod.outlook.com (2603:10b6:5:3b8::18)
 by PH0PR12MB8099.namprd12.prod.outlook.com (2603:10b6:510:29d::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 21:17:12 +0000
Received: from CH01EPF000BE940.namprd02.prod.outlook.com
 (2603:10b6:5:3b8:cafe::81) by DS7PR03CA0013.outlook.office365.com
 (2603:10b6:5:3b8::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 21:17:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH01EPF000BE940.mail.protection.outlook.com (10.167.244.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:17:11 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:17:09 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Cruise Hung <Cruise.Hung@amd.com>, Peichen Huang
 <peichen.huang@amd.com>
Subject: [PATCH 08/29] drm/amd/display: Set DPIA callbacks on minimal encoders
Date: Tue, 15 Dec 2026 16:15:01 -0500
Message-ID: <0b0926dc0b8d114bc4c7a57d5e4962f3d0dc8290.1797368165.git.dmitry.artemenko@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797368165.git.dmitry.artemenko@amd.com>
References: <cover.1797368165.git.dmitry.artemenko@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE940:EE_|PH0PR12MB8099:EE_
X-MS-Office365-Filtering-Correlation-Id: 7fc61074-d6b5-46dc-9f55-08df5af0c8c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|18002099003|22082099003|261022075727099003|10067099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: aIdRnxF/FaPDy8iBdFPZmjy7M30OkNEGV0QEaluD/5NwhPlajoWFZjNwj3C39TR5agYf2L2XzjgseOv/jooFqvmKd8XmDQk0LoEci3bPu+25b3zvxxz9HXLnMiFdgCKOlmK+6nn7HH31Ak+rStkCgiennOPs5YbuxIb9jlRBf4An+ZHTiKtttTsUwzFrsQxXTFim2PPAbVohh4k874lpfOWWzrfJ6UVQomU8bjlv0YdZoqUVokoz3jmbgRnf8itOZ0D7+45NPcfsew+6UbFJA1XbrV2CrCv98vzlc9LnwIL1Rl7/TcgbcLPv2nmaDBKuhN19kVAd31hlbWMrJxyWfpYRZoAFLpsCYEoTVUUaGafmMu6UiV+2N+NeaPCMk0tn09pfw2/qXEyoTN+yF+0mJ6b4mencmZOg3Bb9KYxCRXNjGAlZhQPGQxjcD7TE+WsmqlvBRYRnV7gS4WevorKpdwd9PuRq+9Is3CoqJBwfutJBDXKuBZNbsuusvE1Mf5C+8DY2IzgAn+5tq/0y6yOl1tpSPTaiAmZvX+o06PrHf0yfI2irHBbM87yvPhNjj0x+bilJf5zoqDCX/VhszQ3I2PPtZo8F0zMW9yX2o3NiqaPIylSzX0MZYW4f0Khbiric5wCEN02WgjrGq5BtMi2fwZ1kd3zRUu9KP32qArPsOW8urytMkfcjNXKKrQxMTfiiValXV1V+7HJLOXWQxN6rcw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(18002099003)(22082099003)(261022075727099003)(10067099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: lh6u4XMaHvWmESr59mY192gPN+QfvTiA9XGmLemz1cUb3ip4vsoUKyvVDrnFec7/et9jAz0NHaG8P+JA9lJ/rXdxJ0FrcC4yNa3lxlkUahRl1GbTuzpDVR4alcEUGAQiT0EsF5YbfnEN79cvMXcbQsJZtROBQn3ewJTqrpmxEaetO5c+zm20RmDwJEoH3aUMhD/nUkHAfYQwcPjaXKmsHgMQzCC9oN10MiOaP1Geee+lPSHncBVRKAPUKBd4DqOBitrh9lX2U4UDxWxVsBfnqgOoaX4VpmTgltI1j8G2z8z/w9llD8YJzNr5viJnj/ICao3LsxIgWoaGm2HgKICUhRZLRg0O9W5ulFNr8RUqShyKKeQP7JFg6r70JZBY8DTLnNc/4HePqIXDZ+CFURSlYVSDjyMHazRVUYUX/a8K7f0/p2h6rzFY23l/npvQEgUm
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:17:11.6517 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7fc61074-d6b5-46dc-9f55-08df5af0c8c7
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE940.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8099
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Cruise Hung <Cruise.Hung@amd.com>

[Why]
A dynamically allocated link encoder can lack the DPIA output
callbacks required for DP link training.

[How]
Install the generation-specific link encoder function table after
initializing the minimal encoder.

Cc: Peichen Huang <peichen.huang@amd.com>
Signed-off-by: Cruise Hung <Cruise.Hung@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 .../dc/dio/dcn42/dcn42_dio_link_encoder.c        | 16 ++++++++++++++++
 .../dc/dio/dcn42/dcn42_dio_link_encoder.h        |  9 +++++++++
 .../display/dc/resource/dcn42/dcn42_resource.c   |  2 +-
 3 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dio/dcn42/dcn42_dio_link_encoder.c b/drivers/gpu/drm/amd/display/dc/dio/dcn42/dcn42_dio_link_encoder.c
index 687df8cb4b60..98b93c95a524 100644
--- a/drivers/gpu/drm/amd/display/dc/dio/dcn42/dcn42_dio_link_encoder.c
+++ b/drivers/gpu/drm/amd/display/dc/dio/dcn42/dcn42_dio_link_encoder.c
@@ -119,6 +119,22 @@ static const struct link_encoder_funcs dcn42_link_enc_funcs = {
 	.program_hpd_filter = dcn42_program_hpd_filter,
 };
 
+void dcn42_link_encoder_construct_minimal(
+	struct dcn20_link_encoder *enc20,
+	struct dc_context *ctx,
+	const struct encoder_feature_support *enc_features,
+	const struct dcn10_link_enc_registers *link_regs,
+	const struct dcn10_link_enc_shift *link_shift,
+	const struct dcn10_link_enc_mask *link_mask,
+	enum engine_id eng_id)
+{
+	dcn31_link_encoder_construct_minimal(enc20, ctx, enc_features,
+		link_regs, link_shift, link_mask, eng_id);
+
+	/* Pool-only encoders also need the DCN42 DPIA output callbacks. */
+	enc20->enc10.base.funcs = &dcn42_link_enc_funcs;
+}
+
 void dcn42_link_encoder_construct(
 	struct dcn20_link_encoder *enc20,
 	const struct encoder_init_data *init_data,
diff --git a/drivers/gpu/drm/amd/display/dc/dio/dcn42/dcn42_dio_link_encoder.h b/drivers/gpu/drm/amd/display/dc/dio/dcn42/dcn42_dio_link_encoder.h
index bd9c071c2a9f..bf0918f4d01c 100644
--- a/drivers/gpu/drm/amd/display/dc/dio/dcn42/dcn42_dio_link_encoder.h
+++ b/drivers/gpu/drm/amd/display/dc/dio/dcn42/dcn42_dio_link_encoder.h
@@ -217,6 +217,15 @@
 	LE_SF(DIO_CLK_CNTL, SYMCLKD_G_HDCP_GATE_DIS, mask_sh),\
 	LE_SF(DIO_CLK_CNTL, SYMCLKE_G_HDCP_GATE_DIS, mask_sh)
 
+void dcn42_link_encoder_construct_minimal(
+	struct dcn20_link_encoder *enc20,
+	struct dc_context *ctx,
+	const struct encoder_feature_support *enc_features,
+	const struct dcn10_link_enc_registers *link_regs,
+	const struct dcn10_link_enc_shift *link_shift,
+	const struct dcn10_link_enc_mask *link_mask,
+	enum engine_id eng_id);
+
 void dcn42_link_encoder_construct(
 	struct dcn20_link_encoder *enc20,
 	const struct encoder_init_data *init_data,
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn42/dcn42_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn42/dcn42_resource.c
index 2b4baae11c4f..bd3861a05f70 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn42/dcn42_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn42/dcn42_resource.c
@@ -1930,7 +1930,7 @@ static struct link_encoder *dcn42_link_enc_create_minimal(
 	if (!enc20)
 		return NULL;
 
-	dcn31_link_encoder_construct_minimal(
+	dcn42_link_encoder_construct_minimal(
 			enc20,
 			ctx,
 			&link_enc_feature,
-- 
2.53.0

