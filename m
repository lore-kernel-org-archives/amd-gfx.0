Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA4EA606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 19:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Wp3+AibH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 58DAA10E9DC;
	Tue,  1 Dec 2026 19:03:27 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011007.outbound.protection.outlook.com [52.101.52.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9EB7510FBD1
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 19:03:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cf2S8xzNxftMKkaSv18LM1Ai/x9S2BsTfxEx2c79U/LV4+p1ObkdbXiCzzK4H2DDsnpCUz0YKVkzFIgpgqVDmBGOUYN6sbi03B1IzZMPhLQuuCGIcy12o6RNRaigl/exyR+1SEHYzR6M5tAGc9ITGqy4nZmX9l1wDKvQ7CYZN9SG1ZMahpU7aXg+EZ3CaTrUgOkbWWpWTcFm31vBeldan1b0IpgNoUEf89NXCZXDBSELgdbuNyslTU6Ig9Gc0fde5v6+3cjFrLI3hVilOS3PH6LGmyQ+pPfRSmtdn5BjglxDsLcHhFv2R4JQBrnsVHQGnbBr43Sn6akHyjSMVNQwAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M3DJB7AZpTs2VW9k6841K4waGGZxA3vkQ5Sc4fvbl3A=;
 b=ECJRbsAikrbAWFMhUfBWkosPNcBJ2ec+iUzEekr+t21bUCnaL/ZIJbxaArsVjjYnNh2UEsxVBb+hIdFtN9Wt1snpl+D1FfjQe9oGAkPZwvsPQHACpVzZempGjK0Q8ksqWT3rRtGUzXpb7CrqYflV3fUsx6U3HvyNN7+zv1uWRrGywsu+do5NHz1n9RDROKS7qsJ9iDzP5DmxJtz8rMpTJEm1sjrk13LAiU1ULcH1FYJj7LNEPwFXvKUgXRzG3v9U7QtfdfSvlpvUc9Ns7zGYrfYeVu3mAVxyVBJW6Zbdg3Esbwf1jwWw+hCjUYmBdxugsIUza+IY76rYVA7gqbsguA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M3DJB7AZpTs2VW9k6841K4waGGZxA3vkQ5Sc4fvbl3A=;
 b=Wp3+AibH8zkFpsIyCAtGmoy5ynrB2R87l4Ub1M3/TNZMYKYQJ/zlshFruoPjWXolk0UVPSGYQ9j/GC7/bEooQ9cvf20XwXLC3jpReRKsGIp3+7DElbHczyuTTHaMlOInuMPnC8QbrWU6JZCUroe23M22o147EVMdSzRJxe/XjN8=
Received: from DS7P220CA0081.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:259::6) by
 LY0PR12MB461782.namprd12.prod.outlook.com (2603:10b6:404:233::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 19:03:17 +0000
Received: from DM3PEPF000265B2.namprd02.prod.outlook.com
 (2603:10b6:8:259:cafe::8d) by DS7P220CA0081.outlook.office365.com
 (2603:10b6:8:259::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 19:03:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DM3PEPF000265B2.mail.protection.outlook.com (10.167.23.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Tue, 1 Dec 2026 19:03:17 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 13:03:14 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Alvin Lee <alvin.lee2@amd.com>, George Zhang
 <george.zhang@amd.com>
Subject: [PATCH 08/30] drm/amd/display: Read max LSDMA BW from DMU
Date: Tue, 1 Dec 2026 13:57:44 -0500
Message-ID: <20261201190245.360906-9-george.zhang@amd.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B2:EE_|LY0PR12MB461782:EE_
X-MS-Office365-Filtering-Correlation-Id: 97bc0914-edf6-48d7-e46c-08df4fddc276
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|22082099003|56012099006|261102123227099003|261021121427099003|10067099003|261009223027099003|11063799006|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info: G/lk99zSTpElOvZsyOhLG4XvJycBdQzYhSSpGqytmD5JAxAulBI7ynaVnzuQQomrtU9L8ZEvRJF3Jqjf7QpRLH2WsgKiTi8l0n5QB8plQvhtxmltytWozJ073v4T/hLTxM66/VIZLFvxIll9ruDN0yNrj8WImcubtH/CqUdPU8tVd8XZomuo8Mq7UT72X6TRn899oWOg3jXq2lC6krbHrTt3pF77qf9OUhtIrEQBjtuluqyAS/o0ZCzudMBA05UhVoszsZ8Hu4gxL8igyMc+ffZhyA6Sfn0VecmCHDOfoPg1qVibVjVFUMbeX7wvLsiF99shJ4y+FisG2+nOtWzbQ4RQsD/pg864JAG7G17pU9ENsLpNl8BUYKutUodwXxSn+zPvtjtHMsppjgsKPZOL5N/bv4IS7StRnFV6+C8vLcKIwugnO4HcNHIr9ltFifwTOwEYBr5UbRP4+es9oqhmVR6nN6Dqbmfmn/mAnFqxP8PAClgQH0AwgEsz9szhv8AWeSCPRJLb5AK0M41DB+hVms9ILyDQe8Qu5j2y2NDY62clVNiR8g1EiOdPi7TZpBHpWNICVPiCzrtSEXoNwSMNiu/7F+9rxYAByvKphBrWxbz/MEdgvA87+XjRMYTGCgrYoWjKlU9DidLwtb38txAimtezIbuxeNH6cG3lrACKK96h0BbGNXclamgo+lb6L9feoChdKKC1Gs1pDQLmwsxIhg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(22082099003)(56012099006)(261102123227099003)(261021121427099003)(10067099003)(261009223027099003)(11063799006)(18002099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: vuU5hqz55q7Rvhp/J42QmILHz3m9vkY7AW5zH3fQ7SV7MRGPvwgcBb9KykT0XQSdxPxrAwChpC+Jxn3zQuqa0Tz76FE+OVBXEJcPXWF/cbjqTpkJYCsyp4inA3JfCLWPOGdPVC6lIe8fLLJM5WYDhRPCI5C5z1KMYwwwUbeAhMs8YMCltSn6dIl3d46RL1MtRJo8oCSq3d1eWBhYABXbDIIPb87J+bRZaz7o2eirN3qe1tEOOg7CeSqc3gcNCQEroLFTBNUpRYnm0E6RnkYWO0FN7fGtaNqgcXxtQWLB61Q2WArlxnSe0WP5iGpbNd/DVD+FWYZJP61otU9Y/7i42AWCppW8q7okwdKuxmnUv9VxCFAvYLp95zPxSqSO8mc26krADLtl7v5gq/3RF/DhCPEr35GfxFyX+3HVaaAQy0aRNfA9ZTHJyS28iTZ8IntZ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 19:03:17.8102 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 97bc0914-edf6-48d7-e46c-08df4fddc276
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265B2.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB461782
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

From: Ivan Lipski <ivan.lipski@amd.com>

[Why&How]
We parse LSDMA bandwidth info from DMU, so we should set it to the SOC BB.

Cc: Alvin Lee <alvin.lee2@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 .../soc_and_ip_translator/dcn60/dcn60_soc_and_ip_translator.c   | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/dc/soc_and_ip_translator/dcn60/dcn60_soc_and_ip_translator.c b/drivers/gpu/drm/amd/display/dc/soc_and_ip_translator/dcn60/dcn60_soc_and_ip_translator.c
index 9c92c5bf7a0f..a7aad081d750 100644
--- a/drivers/gpu/drm/amd/display/dc/soc_and_ip_translator/dcn60/dcn60_soc_and_ip_translator.c
+++ b/drivers/gpu/drm/amd/display/dc/soc_and_ip_translator/dcn60/dcn60_soc_and_ip_translator.c
@@ -78,6 +78,8 @@ static void dcn60_update_soc_bb_with_values_from_dmub(struct dml2_soc_bb *soc_bb
 	if (dmub_bb_params->alternate_dram_carveout_size_mb > 0)
 		soc_bb->power_management_parameters.alternate_dram_carveout_size_mb =
 				dmub_bb_params->alternate_dram_carveout_size_mb;
+	if (dmub_bb_params->max_lsdma_bandwidth_kbps > 0)
+		soc_bb->max_lsdma_bandwidth_kbps = dmub_bb_params->max_lsdma_bandwidth_kbps;
 
 	/* populate alt-channel info */
 	for (i = 0; i < 2; i++) {
-- 
2.56.1

