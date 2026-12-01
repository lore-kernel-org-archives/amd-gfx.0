Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E84606A320
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 19:03:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PZUiSXDw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7BDEE10FC27;
	Tue,  1 Dec 2026 19:03:41 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011063.outbound.protection.outlook.com [40.107.208.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 925A810FC03
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 19:03:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ncqnK2Yh/mqnHVQWkA1kLCB6zW84haA5zh0RMSsLAZUXPWPOYPoz8GpFZ5siDmVSgzasgyAPxVfDBwYIcAakpR4EBGfw2RpZcDNUS+YDKSTSxY/IdlxhhsYj7g7hgdax9evwaWu1PQw1ayZ7ZvQ0Q+UQXx1KARIV0YIWpbKXrSCrPYW9GVgNM+dH3yErBSJ9jVSRiBBjYYojryhc4pLkUoLnKq7cRRfXkFcgmyrwDXSoi+br+I8ZcO+9VW7CoSJVt8ePGfYV30BPtfmPD7k4KICtNfFMaCfrAwBnPlkyJsD+KLxPu4ULrVEePPntsks/0fzkyus/7D1NU8dmj5BidA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Oq5KD71YngnN4VsvF5cGN8DZgnFFm4lcUE2Zq7d4qJA=;
 b=R4xaSrvKKPkdygDcLrqYXBXLCwm2zgE0ZZ5YjNqFXlozjgvV+auGD6sr372ECIgdBUOIuLKfvPaDvd55G2YYpvNp3KBQBRySUqgEEWp7EchNvPUkjdESjfuGVWTI9SzT+cIUp+NGhZvj20M++4Z4uxWxdFAnEPoVi2jEBib/9DDfSj3/sOG8iXAjQglcX5I10jrlYPEnsZTPnLfGGbnZOoRdG0WuBeZaquRnSxMgXAQ4ME7cIuflP1SgJtO5FG5JDUwzM3qsI1imwFsvRgaZEOJHx1XT/GbPbZ5Y5DnS5vqd7a2N838DU7deEHNHedtx7Eun60TEWteS+5GGgHuxiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Oq5KD71YngnN4VsvF5cGN8DZgnFFm4lcUE2Zq7d4qJA=;
 b=PZUiSXDwA5R1dwD1SeG1MaTipTdyqDDJXPkdIKd0gxje4oJWUR45kHZRnCauUce/4YaegETpaI3raclp9wb7gLNjLt7n7Mpd1Kh3frwPUjaLXZuAFNddzNsoVovxRzr+dAs2f64wz+3+ZKLhdE1ZrJa4gforNc59xLlFLhTfKyI=
Received: from DS2PEPF00004566.namprd21.prod.outlook.com
 (2603:10b6:f:fc00::508) by DSVPR12MB502102.namprd12.prod.outlook.com
 (2603:10b6:8:3eb::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 19:03:33 +0000
Received: from DM3PEPF000265AF.namprd02.prod.outlook.com
 (2603:10b6:f:fc00::236) by DS2PEPF00004566.outlook.office365.com
 (2603:10b6:f:fc00::508) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.4 via Frontend Transport; Tue, 1
 Dec 2026 19:03:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DM3PEPF000265AF.mail.protection.outlook.com (10.167.23.38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 19:03:33 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 13:03:19 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Charlene Liu <Charlene.Liu@amd.com>, Leo Chen
 <leo.chen@amd.com>, George Zhang <george.zhang@amd.com>
Subject: [PATCH 15/30] drm/amd/display: enable dcn42b hubp/dpp pg control from
 driver side
Date: Tue, 1 Dec 2026 13:57:51 -0500
Message-ID: <20261201190245.360906-16-george.zhang@amd.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265AF:EE_|DSVPR12MB502102:EE_
X-MS-Office365-Filtering-Correlation-Id: ef62e9b6-037a-4057-8dae-08df4fddcb7f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|18002099003|261009223027099003|22082099003|56012099006|10067099003|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: hx4npI/+IkTUn2cagLGwG2+BW9Z4V18eRQj+wVGsLYiunbFdiongbHYBNgd2+VYJz7ALn163HuRhIa+U2SgKoHwYxeBoXyEH9+kgP5dc4hWOvVbuvkxYWSigERehS3CXDp8uxmO97paK7epPHU/O9/0kcaExXyDmpVFz/dw2V+CyaYlW2qmeW6bDitMvdQg/k/SVgln/5IW1vKfZWNVIEwRy6ovLpPjGmjYAk4N9hzZJdd7gfrt8IyzEnnCq+9UXtWgbZelz4C0qJ4MdP5Dpjoj/XcAkED+MABQSfDqJ5DHcvkUDgXBLySiLN0erhtqLRXovHFzarowiHZk9BKWU+ec5bTZKLRLweh/R/UNLh9XhgRFVeIQC05mMRFT4Q+jWDvo0msPPhHYIuubkDGD19YOBdVQuTkiSRQ+GlZyrawA7c5Kz3D412m0lbtPPkRs9IRw0wGxNFZN8DGgtalFuLCkd9n+3apwW3vuBiKGdpvhYTM0ijkM37oKpSii37j1wB61vIyWYcAzuNae44ak7SmVyskC0NBf6vzM4F9z47hkyiudfeBbxPOPeZWJEfcdxVjh8NUerK0Tss+5Pd1hjrHq/3w3DIMIr4qJLRs9fu0oMena568iZOZbiQqBO3i0Nh/7BqCq4KzqGG/iODIhvW0yOPO4OsCqzMIMgSvTfefwVyRvNjGMsDPBEPpJEqnS9tmPem5hsOjsIGqMjL9mmYQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(18002099003)(261009223027099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: uNftyckcuxcnXBnRUNDeRDqOopi/7HOK/gsQAbyfR0o3NnE1a9tciB1j3AuNy1HVGRAwFkZo2wUZgmuYd+E3JGEUKNaxpaNJFhArQMU+lUsJ+DwQO8cpU8mEG0s39A5vXRHhDhXTIZVfYJK1AiBy080Iyjcyy/L7VvImnUnLi3HLVAtETar8MWj/O5puKRFbMqLSxHtDCyK4pcCR9FvZg0io2Bf+frNt9cxT7WfFNLVfVVzHfEpIisboh1ujjjF/XoBTme1hkwSOlADoOgkF2uwaqphDuYPXY4EaCl/URKpP49oIjIvjhdWWkZ8utIDdg5rYoR4wT1xr5oKWBLlhMFgWKErjqIh0GA4IakYyaMQOm6RgdUajhmRuAh9iMK7izEAL0CcvDGVBunCrYKOQvH/oi7E2TlWyqDtEugqdGUSEFbhymSR9pwc9N9jslkb1
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 19:03:33.0017 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ef62e9b6-037a-4057-8dae-08df4fddcb7f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265AF.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR12MB502102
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

From: Charlene Liu <Charlene.Liu@amd.com>

[why]
dcn42/dcn42b sharing same dmubfw source from same branch.
driver side needs also in sync:
dcn42 renabled hubp/dpp pg, dcn42b needs update as well.

Cc: Leo Chen <leo.chen@amd.com>
Signed-off-by: Charlene Liu <Charlene.Liu@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 .../gpu/drm/amd/display/dc/resource/dcn42b/dcn42b_resource.c  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn42b/dcn42b_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn42b/dcn42b_resource.c
index aeecdd2daae2..497df23095c9 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn42b/dcn42b_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn42b/dcn42b_resource.c
@@ -803,8 +803,8 @@ static const struct dc_debug_options debug_defaults_drv = {
 	.clock_trace = true,
 	.disable_pplib_clock_request = false,
 	.ignore_pg = false,
-	.disable_dpp_power_gate = true,
-	.disable_hubp_power_gate = true,
+	.disable_dpp_power_gate = false,
+	.disable_hubp_power_gate = false,
 	.disable_optc_power_gate = true,
 	.disable_dsc_power_gate = false,
 	.disable_dio_power_gate = true,
-- 
2.56.1

