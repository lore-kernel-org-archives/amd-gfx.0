Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B895606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 20:27:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GTCURn9c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A38FE10FCE6;
	Tue,  1 Dec 2026 20:27:01 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012059.outbound.protection.outlook.com
 [40.107.200.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CAC9C10FCE0
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 20:26:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NB+NjCZg6aMZKcTSOzCeKVE904vAy3nRTyEzU33RYRlRL87lG69BMsEDKkQuZKY31vLUjM7UYYWM7zVa1IR2IxeyctKuGeRpWICnGs1TxtLZ6cQl39R5R1A9tFF8TaYCGYC/YFrYvsmK0zV1MFgNTK2AmH/KXDeiYeAWLu30J2LWHSf5Y93fOKwIBVnTHYpl92DZrPfFkskT90KSLndRxPz8uw/f+ijRuiwWGoLzwJUCsWxbwdPz4l8j3oGCl9xL9qZ6vVAkyxRuGtVVvX1BCYkjHI/Ww1yUge1bE0p+PZ9MdhFtNhOGns8XMFhkAsoloDwOXMPcx4kDblezq9qfJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vzC2dsxPhLFCmg082hLODZcy2gm465iFHW5/rIv3Oi0=;
 b=G6qXuEXoT0Vvquct7hedQxe9Hoz98UJM++90V+zSU2/YKx5Fp3araDMxWKGdaqKZsF9+XN62Uu2+ARl1aa+es5bF5lhmYv9nJC6Z0ANlckE3dyleTaDbaDpPD2XVvFbqmy4FkB7HwWarshZ3UaWz8KLjmZY2i9gwLsLjaxI7tlo1BjwOd02oHfipEmav3YoYsG1LQEFy3mziNkeenRmOoYgnKTC4U/qK3n9ZEWLjZ7b73yTbm/yY8wuXxXf7Yh46h6CL69fUJwYuW0BgF0wd1Kx4g+sQiPj/rZrP5YFfGWujsMoB0ach0xi/BUdWD9y0CNeKY/NaxGtlUTxFMAMWvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vzC2dsxPhLFCmg082hLODZcy2gm465iFHW5/rIv3Oi0=;
 b=GTCURn9c2plFiLbKnMZ0QBXqonPQPhfpfBgij5+xk3b6JQXIYFbVY/v6nIVf8C0Ms6mR1xt5sieChzvhamXyhgZBiM6vH4siL+k/lHLA2b13PVRvVNf/LNrQe1/hvbfGDXbyCgnlGy19d5x8ExF66FGO4KaWhbQ15Fpmn9wCf6g=
Received: from DS1PR06CA0028.namprd06.prod.outlook.com (2603:10b6:8:23e::8) by
 MN0PR12MB5980.namprd12.prod.outlook.com (2603:10b6:208:37f::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 20:26:47 +0000
Received: from CH7PEPF0000001C.namprd21.prod.outlook.com
 (2603:10b6:8:23e:cafe::6b) by DS1PR06CA0028.outlook.office365.com
 (2603:10b6:8:23e::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 20:26:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF0000001C.mail.protection.outlook.com (10.167.244.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Tue, 1 Dec 2026 20:26:47 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 14:26:30 -0600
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
Subject: [PATCH v2 15/30] drm/amd/display: enable dcn42b hubp/dpp pg control
 from driver side
Date: Tue, 1 Dec 2026 15:22:49 -0500
Message-ID: <20261201202451.463794-17-george.zhang@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001C:EE_|MN0PR12MB5980:EE_
X-MS-Office365-Filtering-Correlation-Id: 222f6561-72e1-473a-a24e-08df4fe96c65
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|376014|36860700016|23010399003|18002099003|22082099003|10067099003|11063799006|56012099006|261021121427099003|261102123227099003|261009223027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: a9+i1D4E17/eW61C0rZoWwwCirfhCQLtjlJqH8wzZo0HcuNcCdnfYtljZInRESBweUv8PMXx+2A/fxni8CB9KATcdvCVeNv+fWGDjXvI/ifaa/FOtI5oD4aQW+JUx3XWmdutZYJ+UhcDY86ig9kbrpK+LULp2lwJxCr1Ie+8vFem3t/hBY+TMeG3vL0m0jzvh2SuEAMEXxATLjXunQM52xM8uoDBjt2MSsK1Z757y4qEnZ+pnB5Yn77lbHo1RutNtkuwdAWYin2NhI4qrbu9yo+mTcUu+dflBA/cnbO7AJbRYvhQTOPi+jDSsECHU5QdLJtIGbm4FG1uoYC8JBNP2moJq1Gxvp6sVg+demVtgIfvmcKM75390ua187lK5It2Jyh9a+0kkLKHorzPmFUhGrHiQEVIH475at03zmFrjwI+rYSoTMxvH7BI1NRxNawalEbqSFf24r1S+YROT9tqGU5XUvnkqQJem5007Wa72RhjDqpUNpttKGNj/cGMfKYCnDzi8G5mjUjmSbeEhBLWNV47UrjBwDIAndHkv5SdKEWutIC3Ji73e6LBmNI9+qamng+T7b/brFGiHBfrFFO7f42D73C4GkULiBUMB3WHig76pbfEmeUcPJZG+JCFmoH6O+vRPoy0i7osaig9Z4G2PkHo6XtVmrtjQaiIDINbNRU=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(376014)(36860700016)(23010399003)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006)(261021121427099003)(261102123227099003)(261009223027099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4y9FHHNi6UDOSkjAtn6EaTa0cD7yOiE9qAzjFA39Ykr3ttATSs+v8/N+5hx7yUEQrMEsY6jwL6GmKVqaFqMWeo6HvYztJcE/3hjEMNVVhKPrC7G9oM+04n4eK9x0fCBtfKTMgy5VopD1eZI9W0xKfh/JWbQNfkVrivAEmXb6i9Gb1cJHr+ufVx4rroZ015kSPd6DO4tCXvddAanmCpgaIO9olGawdGW/IXqV2xCBOF7BIoWQiDOKH6jRcNVte/CpcZo1iHkjzN+lWCP+X/jlyp3SrQr/82/RXtV2DgN4vliqMDty4KSiQagupb24GW2Bi0en6o+5fXVjXDs6iZ0qYbQExBGuRkh38p0lFVmmDr/+I3VAM4gZTZF09dwybxn5f2y4pnFhDO5HFmr/LExMbrXKf3RP7w6c7/CxWeR2szsCbujXxWi28vY+Ntibqm2l
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:26:47.3917 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 222f6561-72e1-473a-a24e-08df4fe96c65
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF0000001C.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5980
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
dcn42 re-enabled hubp/dpp pg, dcn42b needs update as well.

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

