Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC67606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 19:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jLOEM9hm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5DE5410FC04;
	Tue,  1 Dec 2026 19:03:35 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010062.outbound.protection.outlook.com [52.101.85.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B81ED10FC04
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 19:03:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zQ/89AkyfZMmvC1Kg++GoKrMwq9bof4rOLNCv9WrBt5mgTGD3sfI7MqjVVmT5mHHvwkhv4mLqylj0ExCqNc3K21mGj/iDKDQqfdCckmgqeS25J3hX2FI2N44Ztumoqg5GQV9WJzTOFhZewEOZ49ANC9n+u+SQtf3eQt5g3qJoxgRuKHwlim+fJtehadbE5WiL8yipeDGSKm689ANMmEA6KtwqAWiL+x9ln5NXd3jUbsG7c6CGhiCjDRdmzdST3eV2E9bA8SPfS3QsJCJToKU2pF7SH8w369yrVR3ySbZVmeLrQNjQii1rEnOLsxI0/K0Jf1+3GTxB/HpCE5DcewSvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/qtHoN2r8Ijqc4VcRx/DrOwIwmIaDx4CshoeqsRLgfI=;
 b=RwmIYhWnkHm9IzdMVd9XCLWpwjAALomfhQgm9AklFcO3SXBExTBNBAwzRrL5Pr6uG67RspLRt2mcjzcad0qYx+U76ugEIacwQPoagOwEodVYEpQaYOKOcjwSLRVkMeztL7Q/rD1C2vZBh6mhCdH+2DcPipv8CXJcouFFHi/SadnqCNrNnCAZqYSlvNHTAhMpTUsn2l8FC9WQzzZhYzDxENJ1wfsxefb+kAL39Ltl7wzDVKHIK9ePhatyYqadsa46D3hlDUO4tcwskdT9fv4EZRNriCQijrLAJFvvLNKqJb4VMAY0vdd6WHLTj7nZ35EX7FFnmZn7odMWRI0ZxJuRlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/qtHoN2r8Ijqc4VcRx/DrOwIwmIaDx4CshoeqsRLgfI=;
 b=jLOEM9hmwYhIE4B8cAAh8pju637Ggki72IZlDCUBwCw1obRcHRfT0gdEogSO6gyN3VSLnB5eMSK+EGYmM8/RZB2uk9cTjUdHAvBg0PY8hlnzbVioF3wAtcoq+Dv5MpxJcAX4cDnnDxbOurb/78CuWluWXuOTTKNCh90ie4Wr9fE=
Received: from DS1PR02CA0006.namprd02.prod.outlook.com (2603:10b6:8:452::12)
 by LV3PR12MB9259.namprd12.prod.outlook.com (2603:10b6:408:1b0::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 19:03:21 +0000
Received: from DM3PEPF000265B0.namprd02.prod.outlook.com
 (2603:10b6:8:452:cafe::46) by DS1PR02CA0006.outlook.office365.com
 (2603:10b6:8:452::12) with Microsoft SMTP Server (version=TLS1_3,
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
 2026 13:03:18 -0600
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
Subject: [PATCH 13/30] drm/amd/display: Re-enable HUBP/DPP Driver PG on DCN42
Date: Tue, 1 Dec 2026 13:57:49 -0500
Message-ID: <20261201190245.360906-14-george.zhang@amd.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B0:EE_|LV3PR12MB9259:EE_
X-MS-Office365-Filtering-Correlation-Id: a9e6d2c1-4be7-4ad6-8fd6-08df4fddc371
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|11063799006|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261021121427099003|10067099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: mo7FT+FGCcWCUBCi6+t2FlEGOrBknoWky3Ax8txS5l0UC0rR1r78w0cGx+kaZeVP1NkvKcdCM30pLvVugNqt79D+eDRA+l63t3NKAlQ1hKI7O7oDCG7VvW5nfWFT8vgkFDXszsXf1BSAthomy5ncmo1naIUoczhVm6MRpIjcDf/izphXJHjjQbNlTNqrn/0haUjq0HEnmDTqmBJEP9N19clPyUzznrHFwvkAGdFTMrVFXUEMn/4qX4Wn+b42H8OEPgCpOmHTbAOMd2l542WWpUr8lXM+f7ySeDN4+1HryMjbGTbmmYxFs7ixhmz2fapBx30n7qYtcJTPDAS4pUFLi/aGmxRffNF25tLZZSlQr6BBxi94fZeMRP8FN9WKpbW7AWW2NEb8KlsbB6rz+1WhiMY4ZrcCtgh0hz5GQc4Mo53/Y2lw/+B7fndaChmF7sQzows4KNs2NzJaxt81xCjcGDWgn75rHaMS5Xz3n17545q/ZqWybG1IOswGFIItacgiFTamppe/Ek9jUgEz/Z2VRO4AeIxC8q+1IGu1Ev8jBrqn+KebauajbJiamDySzh2udaJL3ma/qJI7W4Hdv8USLYP/ku8Yre91I8TYRQIx2rFOCUVsYN3za0uYGcaQ8PPOrKB74DAo5Tw6lKyYm67TbOAdZZjHZZI8ObKqoTqm+uo43vI0nyKiEkgg205HPCbgnJcgJSQO+7Rfwt40agUMZQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261021121427099003)(10067099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: HCH+TFaGyF1sDpHXft+plKEowWA2aG83zIJZy+IyUL/O9yImpMBEOCOgYtsq7j8sUjfalq/NArkghU/Y9FjkBsZcVSbDASurnEuF8RDWt2s0m6aeHRTw8ChCIFTWE0rHzualsa3XfRRJ9aUyf1fPnClatX0rZ91vcKOeil1jirnZNhCwRR+cNR/ITshVXg2Gs6z/UNfzjozVpmOi2b600uAc6/O8aabQU+2M3+y9DPlomEohjnR0NLzNU3YvFpWmy3ngu/EQkKbBHT+FkYiPq3FVSiywUjgD9fzygFlMN9D6i6IU1MXerd+Az3XCKHK6FSe6+BQGC8Lrd+l3d10G5V+34V+I5R1TAyZyjlK+O0aKSSSDLFS3wWCmleivmxSrhfdxKJvx7pPwe38tB71XhcBlUkhVH3ZX1aAKTt+w7zri3ombp71Igrm369q1S3pN
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 19:03:19.4521 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a9e6d2c1-4be7-4ad6-8fd6-08df4fddc371
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265B0.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9259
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

