Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97117606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 20:27:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VWX3z4eB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 037AC10FCF3;
	Tue,  1 Dec 2026 20:27:16 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012046.outbound.protection.outlook.com [52.101.53.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 36BC410FCF0
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 20:27:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l9rde+iCuGRlCtoX9v1GDm+10kmXWS1uKNfEVc1CHj+ccKUHo5C+j1xRVm6gCsKyxoR4pBcwbbaINZA+omTcXGuoTt219lIvv3PBjX2Xat1kDhg0VjhqdgTMj4lDd4eSuuIcLfC7qEOmhyrMtVfjl6t84K/IvD40+J8Zw/LBaj7erQY+I4cG6iAXVm99lYliPZXLaZ28ZVCLzs4UCArMUvedkte+3FXZjvpWcyJTEKaCphLTx0zMqLLEYdFFzvZFUs+Q8dO76Ns+OaaK4Nd6CZGYSJQSRuIrhMW7wJCXAkgBOuhxntA2SuFSonBHU8k9l7y9PJg3+6BPT26CA/YtCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jknph17p8sx7OKppbrmHnNP5WZKaucT94fU98aUN1no=;
 b=jgYwF7XyPpHvFEa5nTC8DgFSjCeVnVjlHuyKNskXgAhUMShyJJvm7n5MFnl/F00LYgnLLGxFhlcns+8+UvzIDYFvx5+mnw9PAMxa7VO6zfyefUmKv5GddT07+P0dbUwvDrgu3DaC+jQoU5fKRZx0SYK42BNtbJtTiQd2/e2Ff5085aim1TdUj6C94hGA9n6DeT3YBfdt651hpX3bWYeCO8BO3hzgeV9uJvllBPyRvOA0DZPo49RyhF7bmerlRcS30sWibAY+kojEx+GWScY6j4T1INJOJiLJdq1bLU2RYRvQGp6PnCwgO5/Cu76FlmSRYGlQjliBgy2RFaG4PIiQvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jknph17p8sx7OKppbrmHnNP5WZKaucT94fU98aUN1no=;
 b=VWX3z4eBM4Y7Ha0yrljopqzr3UA3OY4BovjiWQaAemjuERFAW5KyH0Q5/DevftEf3Hs30tg0jiK+BT7i+s1BvidZe+GNngVxd1ZNh4K1kspbxknlk2H8KSzrCvvUd1QK5g/KVUT+I/hdVJe51Bu3RGXOjpWDfoEEOzaXGuxkYVA=
Received: from CH2PR08CA0017.namprd08.prod.outlook.com (2603:10b6:610:5a::27)
 by AT6PR12MB522127.namprd12.prod.outlook.com (2603:10b6:170:117::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 20:27:06 +0000
Received: from DSM2EPF0000000E.namprd02.prod.outlook.com
 (2603:10b6:610:5a:cafe::1) by CH2PR08CA0017.outlook.office365.com
 (2603:10b6:610:5a::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.9 via Frontend Transport; Tue, 1
 Dec 2026 20:27:06 +0000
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
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 20:27:06 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 14:26:39 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Tony Cheng <tony.cheng@amd.com>, Jun Lei
 <jun.lei@amd.com>, Dillon Varone <dillon.varone@amd.com>, George Zhang
 <george.zhang@amd.com>
Subject: [PATCH v2 26/30] drm/amd/display: Skip a stream with no OTG master in
 DC2
Date: Tue, 1 Dec 2026 15:23:00 -0500
Message-ID: <20261201202451.463794-28-george.zhang@amd.com>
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
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000E:EE_|AT6PR12MB522127:EE_
X-MS-Office365-Filtering-Correlation-Id: 53706f36-1204-4423-624f-08df4fe977a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|11063799006|18002099003|261009223027099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: oxG1J4CB9mtf94A7aHraWSqdyIhel97IFxZ7hOB9EPuEgHYdH+MzL5+EFO3wrfEjchn07euKJXaMSWhvrOVttKAE76o9fDSC0YiwwpoIG5HO43DduVBDgqBVBmhyAn1WYbX3wpisXoO7bgM3uYecXlYt8uHuPRJgR7kH6arTjeuM15aMrRXLd/5pgePQIbL3usGkBG/hALbQAUToLw02Twvg1+9ypP5MfuIC+FKePlfAuzpig3GP6xz4snnOfQg7DaQiCoKsCzxFlG45/uaWevMmbxBcn3Mbk74hTYdq+9Rbxe3/3uIkCSC4sNQOrNSi1VWwREfKM51vLfmQ6ZcC5G9pKO3Z0y0ZjwrEXJSFjzFE9TO4jXmCmaCxL1tHUfdu0NRB97GOt/iJj6ICD04o0lB/gt+G6CopZx6AxZoIfpodVkCFmVPmEEYAZGy06YYvuNjODNKmtQOQE5dMWu4XB44qLZLKQgRlnKfUv7G44vqOsMN/lxJD9JPQ/EU8mmuTjZl/pbppt8IFpA3zpGHS4i+XAV1sEKuKFX0llhGUm3BdGJdi3dJDL1XfQi/XRFiBukucQ7OJYOy8VzwTlzx9ZnvH/Nc4A8uyo1NvGkI6QzA0utDfkoSLU+ipPqd0tt/PST2NLitu4+yQ1634S2pDU+j8jkDhLriL9egWY8Ivc9x7huLtNDlS63Y/PO/N2uH8T5YvZtz1rdacM5fRxs9VUw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(11063799006)(18002099003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: mw6EZkHt2Xc611u2p911k91JKKjQcnAqR2C5oYfCewc1r5vbyUHSwXcwD5O8hfUdNkt4kmNNxJtJvZJiC0jthEQb73U3L+li37Xy/8sS9S7NF9JiW9bITbdQ7gA9eU2/wWcU+LcyYrV22CGQqtbdXcu+eDU1jacxEMESk9ZPWvuhdunKsYEz/Gcz5LxfyXw98AaJoBMxuGE6FdDf+97g0p4HUS1/OqDM1S9AXjgifssi1P7dG/axnBHMw7ZiRGB5IGFeWv3z+FL58ZwbVqQiMfCE9FHImFpv1Y4ZligROczWQ6c7U/Krq72py+f9qDlOK33y83TXiWgHsRy9KOxk4BVuuMjOcjVyHgImaVFNU+EdCWVax89GJJW0vNnXbo9HcjsOyxxIDC8iHLv3ydL3CCn+YZjUvFhRSN8Lz5tIQSWK8dvBzHdQOhYm8yUnXxqD
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:27:06.2455 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 53706f36-1204-4423-624f-08df4fe977a6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AT6PR12MB522127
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

From: Tony Cheng <tony.cheng@amd.com>

[Why]
resource_get_otg_master_for_stream can return NULL, and the dcn401 OTG
master walker passes the result on.

[How]
Skip the stream when it has no OTG master.

Cc: Jun Lei <jun.lei@amd.com>
Cc: Dillon Varone <dillon.varone@amd.com>
Signed-off-by: Tony Cheng <tony.cheng@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 .../drm/amd/display/dc/bls_builder/dcn401_seamless_builder.c    | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_seamless_builder.c b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_seamless_builder.c
index 401062ec3a0c..6ee61bea0c0b 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_seamless_builder.c
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_seamless_builder.c
@@ -2866,6 +2866,8 @@ static void dcn401_add_per_otg_master(struct block_sequence_state *sequence,
 			continue;
 		args.pipe = resource_get_otg_master_for_stream(
 				&state->res_ctx, state->streams[i]);
+		if (!args.pipe)
+			continue;
 		dcn401_add_steps(sequence, &args, steps, count);
 	}
 }
-- 
2.56.1

