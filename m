Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFEEE606A320
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 20:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cQ6GsCs7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D1FD10FCE5;
	Tue,  1 Dec 2026 20:27:00 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010011.outbound.protection.outlook.com
 [40.93.198.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 731B910FCA2
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 20:26:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HwOLIdr71jWV6SYVaoe9GncmOTuodKOUqSH7/y0XDeUunXpXuy1gpxgBtWjunjBUY3Fk1P9j5yP0nVTWVCbiEDqJ8AJuNydA6oXts7iFcsLywd1nuoMmWo1HrbDAPmIhwh/Stk/ZcQcc9yGvd/tdZP76jEvaRkg06EXc84dSWipLX25Hn3dn2roOtSXmB6iDwpEt2ebVjs/HKiGJVa1onV2zCXNzL1cRmb6QrRhzbZrx/2RL5H1Wn9eMUF3mN/lwv89KzjnFEoBT9A2P3EczeHcdcamjA+wX4UhKbX96w+ogVoqzELcI2hV8TDDgWpmANM94wy/z3a5/mTi88nMRhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/qtHoN2r8Ijqc4VcRx/DrOwIwmIaDx4CshoeqsRLgfI=;
 b=RqJKg4Had4EbAyIY81qVnKD/RmdPvIjvcVg4//eceLMV8oDe25tFvYaB0cA6CPLhudWw2MgOPtmgnvknzCXYyZVMkgfXFLCgJP4uIwIjuQMHHPifGLBdAF1qkWILQ923qijioHD7G90JtMIFSa33Z914It0DMki2oeelCuEjVP57+fXaGPjNPV+hUAsalUIQ2wAxJrN5cUCRcQLSDxvjjRx/zDN7IxcYvMjKU55DHLS98ofEwZSFAmDproCud8NGvdfp0zRncGIINNxAgDER2rpx9wyA0Bca9Lm/kviYf1G3of7nEjRUd4TfkuObEa9POZDF1wG68Tfss1OC/SUxiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/qtHoN2r8Ijqc4VcRx/DrOwIwmIaDx4CshoeqsRLgfI=;
 b=cQ6GsCs7WnIN4Itn6B152386G0wmotzs6faalzj+8tWx1kreDu4K+bxYY8dRjqHC4k/QC4N8cjgD0el3LmItdOm8pMHynKay1tDNP/YihIxhYhuEUk1umYUuNbOJUaHdy+QfXeRQJqU/VNP5MxYReN3tUYCGJrRgybRDYAQvofI=
Received: from DS1PR06CA0021.namprd06.prod.outlook.com (2603:10b6:8:23e::6) by
 DS5PR12MB484139.namprd12.prod.outlook.com (2603:10b6:8:47c::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 20:26:40 +0000
Received: from CH7PEPF0000001C.namprd21.prod.outlook.com
 (2603:10b6:8:23e:cafe::83) by DS1PR06CA0021.outlook.office365.com
 (2603:10b6:8:23e::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 20:26:40 +0000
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
 15.21.688.0 via Frontend Transport; Tue, 1 Dec 2026 20:26:40 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 14:26:29 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Leo Chen <leo.chen@amd.com>, "Ovidiu (Ovi) Bunea"
 <ovidiu.bunea@amd.com>, George Zhang <george.zhang@amd.com>
Subject: [PATCH v2 13/30] drm/amd/display: Re-enable HUBP/DPP Driver PG on
 DCN42
Date: Tue, 1 Dec 2026 15:22:47 -0500
Message-ID: <20261201202451.463794-15-george.zhang@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001C:EE_|DS5PR12MB484139:EE_
X-MS-Office365-Filtering-Correlation-Id: 9ed6ee8b-57e3-4918-2950-08df4fe96803
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|11063799006|18002099003|261009223027099003|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: enbN++ybFvuiNlM7zbNmHIPdc/B8/ptPt99VwZ9HXLAsbX/4lUfXlEffi40z+Df4lbF5Ou5OkJkTEKRVud3wo9GsBokFldpIhcLBbJcA4ibF/LfCnF7473RI460IFAvb0iax97n+dqxJ8daVopPJmKk948fECEn6x19HnweV7uNUMT7G5igmRWPlrBDRKgV+zVtp+UAQidFT2OXSs7Xeehd4tW2tp9r3L6rsF4mmehq/CcQoPby3e7ardc49iaLNq3YUnT8kjekjfFNbZJ1b9B3jinzAdeNunDT1JHAiSkKz22lTW1yjFAaCn3f6uOWL3VJeH5gc138uw+GqE4NsGrvwqy3eV6k8mhcMYTtM6XMqrH1SrQFcWeNdkN8rrCf6IATJISJxDkAV17V9pB7IzjdD2tnve1vM/p/mDvGa5p7HkrIMWMYy3k+zaKtyoG6AzkL18ZLjUh8IT5GsuuvljzT8AavGQ4bPb+eZX2+taR+GNgCBtWMHSZk/BQKSTeqjMhFuI3n1ma2Z67eg+dh/kw6WskmClITwt234GTj5xh+usl45PReo1yt5vKKRf2nDhzvthqsbYsfiVFtIpWLpy8lNe6Po6oaOeN1LvkkrfKEYiQaAFnKjEtVvveZS2rAtfCu5t2ObbUF0zeJ2R7Jg1TrVLahwZlwX+f4gPralG7k=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(11063799006)(18002099003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: h2upsFdOPMo8eVbf5tlhiTqcT3z9SpPPq+jBDlN9pVQ81hjlVgQjdBPov4dcALc5QDw2Rkjmd5lXjfdBTa5wCvkUx0C6c7X3ytqXAjrdu6o7+RimMiBvQzW+EN+sG9Q8i13m3dzLFjHoWyGBcKDO6liUmHuc0Brsej0MmLXlAsx4WDW6+RiIzQCLgqDRM+YA6GwszuQdT6ctwjOOUSmYfNrh81zlU/bPyPFY2d6spwxkbql5cE44tYJ6ryTRdNCQKmgMRik3iM/OuC9VwQ/sJ+Iz/8k1IvMJ9IuTG8e/512ew6RcI7pg3VgcQUcuiG1Mu4KSJ00dz3LXE5L3jwGHu4kqu63umf45RGScV4PbCxTKFkZb+OnLGVjjDePEKL7+scP/B5YTF68x7n//yaYCJGggDUYB0ncMOz160OWysfwIJGT/DSh+pj49eNizPGjo
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:26:40.0348 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ed6ee8b-57e3-4918-2950-08df4fe96803
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF0000001C.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PR12MB484139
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

From: Leo Chen <leo.chen@amd.com>

[Why & How]
Power regression is resolved, disabling the HUBP/DPP driver PG
is no longer needed as a workaround. Re-enabling HUBP/DPP driver PG on
DCN42.

Cc: Ovidiu (Ovi) Bunea <ovidiu.bunea@amd.com>
Signed-off-by: Leo Chen <leo.chen@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 .../gpu/drm/amd/display/dc/resource/dcn42/dcn42_resource.c    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn42/dcn42_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn42/dcn42_resource.c
index a6fd956d12e9..89e40927a0e8 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn42/dcn42_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn42/dcn42_resource.c
@@ -745,8 +745,8 @@ static const struct dc_debug_options debug_defaults_drv = {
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

