Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE699606A320
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 19:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=phe8Yuti
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3DB3110FC2E;
	Tue,  1 Dec 2026 19:03:56 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011019.outbound.protection.outlook.com [52.101.57.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37B5310FC23
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 19:03:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e4EGqiKk7WyrckchOkmG2OnB1cCwsmmVqQkuzk796WO5fkzXsdhW4FqRIRziVhzpr/FxE5BwNaDokynO4/KW6FEZ9RvZDQssMccyyCV/1+/fZYX0A/izICxhNXnIE9uN4yd1P+yv5lb9CQeWjW509EHfL5vYkpim3orms1LLXXUMjhRO03+YSaq7mryRSUgQVx+yTDJhA2+8SKMmcH4z/LDLr0Srfke6hCkkCuPOOsYjzLXSTmIP+p0UZaJvRFbaUiFyEof60/VNoS9UAVZ7Sj4o85htJp8yYrjnlMMsVvVUqZ1MsS8+NEtkMpCPwFSk40EzWSpHXFq3SBtqWGTmEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jknph17p8sx7OKppbrmHnNP5WZKaucT94fU98aUN1no=;
 b=WNKXzHlyQWNGf4LpRm0qTN8aqAKCfC+bb3zoGzhDRyvzliTbLXRBv9Y0O9YjzuSGW+yYJ0NW4WyYXJBCWyLaNVyYYo1YeV0aTj8xiXf/HCYY2uQJnNr5drSqJ0OxDUcfDHBDc9JLpYEsMPW4THt9IcKgCaz2Ijifi6gnT75qje/yOZCLNUvXk3/RM3I7NggE8ZUV3hs4Kl/AZchcmDvwUl3+TET6B3dofP/vedd8GZDYy2Bd6CcxNgPKMmZrGi73tDZe/INexyXti4l392owjSGzlB6Wv7eingoNKfMInyzt6yiB2gzClaoNmZP3FnARe9+V2oK9J8XUp+uuu5IBdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jknph17p8sx7OKppbrmHnNP5WZKaucT94fU98aUN1no=;
 b=phe8YutimWAWVXyTDn/0xQmIY1Z859io0NQOTodmuZRjI05xtF+Vdvm5iNJbc/DjYfzE0iI5aLkFK5dCAK7mar25yVsoqfeXxKkdRcvcMxRqB1uU2nZi/os5tCuFoSFZbl4/hjbJqiwJQve9avHN8zM4YaZv1azluPJNMsB3xPo=
Received: from DM6PR06CA0075.namprd06.prod.outlook.com (2603:10b6:5:336::8) by
 DS6PR12MB934327.namprd12.prod.outlook.com (2603:10b6:8:4c5::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Tue, 1 Dec 2026 19:03:41 +0000
Received: from DM3PEPF000265AE.namprd02.prod.outlook.com
 (2603:10b6:5:336:cafe::8) by DM6PR06CA0075.outlook.office365.com
 (2603:10b6:5:336::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 19:03:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DM3PEPF000265AE.mail.protection.outlook.com (10.167.23.37) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Tue, 1 Dec 2026 19:03:41 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 13:03:27 -0600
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
Subject: [PATCH 26/30] drm/amd/display: Skip a stream with no OTG master in DC2
Date: Tue, 1 Dec 2026 13:58:02 -0500
Message-ID: <20261201190245.360906-27-george.zhang@amd.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265AE:EE_|DS6PR12MB934327:EE_
X-MS-Office365-Filtering-Correlation-Id: 5bd01b5a-42fd-496c-38f9-08df4fddd0c6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|11063799006|18002099003|261009223027099003|22082099003|10067099003|56012099006|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: cQtc7xckm9vw5WiLUGnUPqB9wqYHJVwtnAZ7W7RB18ijtlMVP7S4/FTvqFepee6WizWsbja7MdsHMdL7Gf8zWnUvPw0T8Zq1uJ7I2Y4fqTo65WGx/59wLc/5azjJ2J2y8mvGf5htQh6H2xKClUCmur8+aN8OHH1BY6QdncmoKcUzle1Xr8F89i1x/X+2/T4EVCa1MQVRV37YZOxuJ5CMXX7NtEvoTjA7+dxKFmq7SWkyaZrulTRkUqXKO9ob/7Y9rsQXnsnQsV2BExvQqZHrokQtBjlfXZ1L7FG7704Y/atdi0OGRUGebsqWjbDTTfzCL0l1qFkQCSGZezYPGv9mY5mCX3ZytB3kJ4GHRFDfmuTe2oaNxvjWwcWMP8FHGHA6/1wwbhjupla6gavqpqss/n7aSPS6tq0laSUhCDN0wkRpMgxPEcUYUzXVNU1hviuXdx80JpR9EL8V5TEki5VdtsH6gZlC1z6rheLPicrtcNaPIkHLbN/VjdFRX5CK/JYqKa6bI1DMQz8adH4ybdRCZ0y8dQ4SS9zm++svXovKaQKGkma0/EMCkWzK2+s53CMFnxYo66IjO58t29RUtN7OQ9GfoKm8uxbY0BYwQ+5KpdJ5ZXGYGRQlqAE1PH7DScmqV5Eb+HlGD15dTCvoopxCphNlp54I8ZVfXWHuHQZHqdXtowbColyad/S+kM/otPMFaGBefXIIDFDX6QmP9O40KA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(11063799006)(18002099003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: R9+fTh4D9qzplBFG9cqF3o49/nxcUaM2naVCkPTOnWH8uB0kx/fp+JrQ75XhqZF/nf2OWVx89/HY9gg7iq+V0pRaCrR8sqJG5oqDfx11J9JQuSSG4Zda3PXN5nOQWb9RZKHIkNkx10+sn1TT1j/UN6G9gNpSO/v6Qz8CSQuxnGXy+BdwVIFcrYsdMXeBYismY57Tyd2LNoquGM+N+fuq53RYs0RaYWn6J2jsMs+q87Mz9ssNiv8L2yVX6js0c3E7cNKH+FamTSV+7B/Vi4IaxugTNbPlKg9dwCA4TM9mW7V5+FkyjjbLD/7v8UTBUL8DgEnBMtwyi2Sy9rt+IX3kOJMvvUfovEFGyVcfREX8nWxMSF/v+pZIvFZwayqrgsLHSr/vX9XcwUYbOuMiZfo7c+Tl4uvq2bwF7pv78LsuBNgeZkbFkPMCzsODcRw0SyEg
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 19:03:41.8531 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5bd01b5a-42fd-496c-38f9-08df4fddd0c6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265AE.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB934327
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

