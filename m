Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790C5606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PwYQdgQx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 18C1210EDBD;
	Tue, 15 Dec 2026 21:17:02 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013030.outbound.protection.outlook.com
 [40.107.201.30])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2BD3710EDBD
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:16:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HwN/LIY73LPYVzyD1gUvaYbIc3PbZHHLdL+PltFAu6BLn72fxtgeVFK3krLrphwu93ULmqPjvjM2AdWurmqsOn6do6Lo+MhSnvEUxV6J8bLiET9gujwmxBQjs3RE7hgNBJzbqpgoR3HCiDCu4I3AzAl73X2Tpy/gbsar4jYV9ClCdyuO5OARVuKt1qsh/OxYNbh4fM+VEXLn1HPpVFo9zn9Pq192SyUQGSUkyJMgNqNYalZE/OGiXS+NI/dzpB0E+pkiljaIPIYP3ZIONpmpuw8TbFnxVZqsoAlGwo6Zy+uPq67/NAaNzfH1DGZ3wHOAHPuHv7M4V6nobWYFVB/BJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WWj4WWEyrcENkI/oTZHjWEBl3C7AgWTL805YvbDadqI=;
 b=XrI4KG+GQ2wkK9fj3kJ/ooHXBHazgiKYBIAWmTnxlUVEpOmILrD+YbryxYvSKSFO/naVyDQndUjkUOk06OO2dgE/M1GxCLH+9t0tgmCMR6NVpj0r8cE9U4YulPQG7WhxOS6hJW3QmDKrIp7HX9OnuINBeGaRSx0qK4vMwOkzwHUqs6hHqafA84sOsmSlRfl9CGDMAuK5wY5DEwsQIwc+F79cXHJeXTU0yE+/pcsOif+NieB/TXdSn2qQS5l45OUSUi8e+a4cMp1AQVy6sZCd/+Bq1pyPzOO8w5eVqVHiSzLBB/CtSjO7X4DEizpaz26AH+MM2m3s9gYrH/R7bEflFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WWj4WWEyrcENkI/oTZHjWEBl3C7AgWTL805YvbDadqI=;
 b=PwYQdgQxqUqg9vHGwIOv6mBL4otuTNqqo9HOBgeg149yK7FcqcjbixbPu7d5ynuqHUH+jg0kiH3wf8BYNW+yi7pkziu+7EiLzwJ1g/NrHUsVb+6azLKbeERhWjBUygBzPBhGu2CyTk0RaMAZ2hYPz2nBLBNetH9ND7f3gC1sQTo=
Received: from DS1PR02CA0024.namprd02.prod.outlook.com (2603:10b6:8:44a::10)
 by SA1PR12MB8642.namprd12.prod.outlook.com (2603:10b6:806:383::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 21:16:46 +0000
Received: from CH01EPF000BE943.namprd02.prod.outlook.com
 (2603:10b6:8:44a:cafe::a8) by DS1PR02CA0024.outlook.office365.com
 (2603:10b6:8:44a::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 21:16:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH01EPF000BE943.mail.protection.outlook.com (10.167.244.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:16:46 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:16:44 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ovidiu Bunea <ovidiu.bunea@amd.com>, Leo Chen
 <leo.chen@amd.com>
Subject: [PATCH 07/29] drm/amd/display: Fix HPO HDMI DME instance on DCN42
Date: Tue, 15 Dec 2026 16:15:00 -0500
Message-ID: <cf650e685a99d5aeff318625644848f3de952100.1797368165.git.dmitry.artemenko@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE943:EE_|SA1PR12MB8642:EE_
X-MS-Office365-Filtering-Correlation-Id: 31104510-2192-4471-889c-08df5af0b9b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|56012099006|11063799006|261009223027099003|18002099003|22082099003|261102123227099003|261021121427099003|261022075727099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: uGH6TTje3nUiSGU9UVj18I8j7ybQ2AtCZp/TNAkar5vhvD1EqpFjYbjbdLjn7w0RnDE00h/Ky1NxV9YDqrZo+W01kY4IutRiTzRxiD11VURCAmonEi+/WPOEyht7XvG2pXPITlihhuKkEuEH6X2efIG9zMAcIRHIAt59Fl/4+45ks4m2qawC6ibrH2LA9LUhHkXEUQFSyJyYGCYcWCm3SCLEEGdP8AyM1hZvD92Mkulv5L5PZBdq4fv3GF+nI3kCF7gJx3N4zxEP+/kNYlnJrW0ilqab79OxQwgsAj18Owtzc5V4akEatY9un68hLTbUlu2EdtPr83FlGX9ZiqjtCxJZ70KJuSrsohudK4hKReDtcUk/N1VleGnsa9Mq+Kyhye0WGNaYj7bGkghwfmvMHGpSzqtjHgrxs7IIzws4erA3L65YJ4ALbsxws15NsISnN4RdE/naXiBE5eokqQQi05mkzccCu9wacaPji122eb5aTnAxc7pnKWITCk3rKtfEBGQBJTJqZfYPY8jIgtXyG3hel+vucZQwWRHinCc2Gb+hxCLhxWI8mIffD0V2osBrA44FXrFV/5zusqL7p97BbTzBjO8uqrac3snEMLqUMZYHY1uaqBKSmv6I/w461hh9sT3czWapkS8ls/i+HgFkP+COr39AwwZf8T4zMWSKD5tZhfeE/nYj/yBGSjSRMz1LYYPLBUDnFBuW7m3Ng18fAg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(261022075727099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: nRhC1xiEeG9ZMmrov2AeAT9fLWfkqOnDA+QI7s4MFu89X0rbWbjDVLEtE4DfPCz/GBvGAcwz85i2hU6HRdagTI8H5cULbR4Y1cJbPZO8DbYiav22o96A6n26zPU2UZsxzVUlbLuax+Lf0Fa84MBcnr9yz4oAqjM1BoECamHs0emcLJYjl+JJ4LqoNo+/loUkVyutFYjdbTS+eUujVUL1TVJVmugr6bLmnOgUWpbg2C3pVVAAXaziKwpNEexeJILDCAMP+6FsNLnxpEV++JsfOxQUx6pj103YzqoORt31WaV8nsen2B6Zz3++J+g+a7SKPeG2d4Qj51WFM6DbOjpRm0y+lDH2RhssLcXNW1yeY9+jD5MSgXt+gZEvPWyKRczvoliIqdFihwtg63bSw9mFJ9GVNly++0gXuFdvdXooVf8JcHWFefxvSHYi30ARZM1r
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:16:46.3937 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 31104510-2192-4471-889c-08df5af0b9b9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE943.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8642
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

From: Ovidiu Bunea <ovidiu.bunea@amd.com>

[Why]
The DME register of the HPO HDMI stream encoder was mapped to DME6,
which is the dynamic metadata engine of HPO DP stream encoder 1. The
engine of the HPO HDMI stream encoder is DME9.

[How]
Map the register to DME9.

Cc: Leo Chen <leo.chen@amd.com>
Signed-off-by: Ovidiu Bunea <ovidiu.bunea@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 .../gpu/drm/amd/display/dc/resource/dcn42/dcn42_resource.c   | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn42/dcn42_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn42/dcn42_resource.c
index ad250b220306..2b4baae11c4f 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn42/dcn42_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn42/dcn42_resource.c
@@ -308,8 +308,9 @@ static const struct dcn10_link_enc_mask le_mask = {
 #define hpo_frl_stream_encoder_reg_list(id) \
 	DCN42_HPO_FRL_STREAM_ENC_REG_LIST_RI(id)
 
+/* DME9 is the DME of the HPO HDMI stream encoder; DME5-8 belong to HPO DP */
 #define hpo_frl_stream_encoder_dme_reg_list(id) \
-	DCN3_0_HPO_STREAM_ENC_DME_REG_LIST_RI(id, 6)
+	DCN3_0_HPO_STREAM_ENC_DME_REG_LIST_RI(id, 9)
 
 static struct dcn30_hpo_frl_stream_enc_registers hpo_frl_stream_enc_regs[2];
 
@@ -1348,7 +1349,7 @@ static struct hpo_frl_stream_encoder *dcn42_hpo_frl_stream_encoder_create(
 #undef REG_STRUCT
 #define REG_STRUCT hpo_frl_stream_enc_regs
 	hpo_frl_stream_encoder_reg_list(0),
-		hpo_frl_stream_encoder_dme_reg_list(6);
+		hpo_frl_stream_encoder_dme_reg_list(9);
 
 	/* Mapping of VPG, DME register blocks to HPO block instance */
 	if (eng_id == ENGINE_ID_HPO_0) {
-- 
2.53.0

