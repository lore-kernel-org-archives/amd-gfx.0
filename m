Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E7A606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:10:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EUyourNh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 82FE31125AC;
	Wed,  9 Dec 2026 19:09:56 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012028.outbound.protection.outlook.com [52.101.48.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8434D1125A1
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:09:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oU+MUzOEpbOAc7uUonB+kvPT/+guS8MRT4wXppVL+k2VIf2tRvJlLfCy2trQIAu6OOoZUHY4F4gzgApXRZXaCanxU86bu9ygagOiXumWWj57SVRloHrCHdUiRpadjhCRBvIEFGZQ1Jxbq+juhMOrKrYBXdOoL3iRuHzrV5IAeSuMOSW3X9OfZ5rUIvDYoZxfj5gWBctFXaeA3f9iGWzu6bsYtnKS2z16hijcUJSkfw0WRAjqEKkDRSgWgTnKokcLh3c0NvOTPn51Edmg6HQexx7NuHSIMiAHikQePkOoybS00npNJHaNZE+g81vta9AHH5VYgrGeccxi8msW2JgeQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eyVJC/T1hlnjcaClFs/KcUH+nNUki2OqSBFO2kafFro=;
 b=YUq4QjESaWEmZ2FLhpsUnHYLSWQQZvixcUSa3w5k0oRw9Hc7z7vG2KOdup/xIKZlW3vBj3Zn5R0DVbTUKGybdxu9Xm1otNH8/Ofig8uG4G4WOEewkn+/k9v58ndtvXpUy7yEdDi6KhzPfcrkd0ERhJlwanxKjkOAKCuod+RblIKIYYqS8OOQ6qx+85DuQtJi6kg0x9nrDx+tnkqKQs6FZrdCxhhd1gIuPz9JNrY7pbzUd+8YPiOvtTDTdGjO6+yLE6mjgxoPtmHq8a+PXhWPjSzDcVjASzJoXS+Hr/JsRe7gOdPW3QEXjbUDBYFEH03LkGbC010SxnQJLpMIXu0U2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eyVJC/T1hlnjcaClFs/KcUH+nNUki2OqSBFO2kafFro=;
 b=EUyourNhz9VtP9X0fbcWw7ey7iGkHR/dCMbZpGVWq311XQNgiRl06vi0ppAIQchXaMaP2h0uCzHYDJKxNgjbJPfngf10ZG24kruRAwM5V7d1YJMd2KGjXbwK5qj4DsmiZeMwX02ZjdN7B8tQs3YhK8lp0G2zRGhfiKv2tNy3gXk=
Received: from PH7P222CA0002.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:33a::21)
 by SA1PR12MB7038.namprd12.prod.outlook.com (2603:10b6:806:24d::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 19:09:41 +0000
Received: from SJ5PEPF000001EF.namprd05.prod.outlook.com
 (2603:10b6:510:33a:cafe::82) by PH7P222CA0002.outlook.office365.com
 (2603:10b6:510:33a::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:09:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001EF.mail.protection.outlook.com (10.167.242.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:09:41 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:30 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:09:29 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Yi-Ling Chen <yi-lchen@amd.com>, Aric Cyr
 <aric.cyr@amd.com>
Subject: [PATCH 26/52] drm/amd/display: Add is _odm_enabled callback to skip
 init_odm on active ODM pipes
Date: Wed, 9 Dec 2026 14:04:14 -0500
Message-ID: <20261209190716.1867917-27-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EF:EE_|SA1PR12MB7038:EE_
X-MS-Office365-Filtering-Correlation-Id: f943d131-e317-49b6-7262-08df5627fa37
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|376014|1800799024|11063799006|22082099003|18002099003|10067099003|56012099006|261009223027099003|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: T4YQKdscWCOU0gOyKsjvKm2+T5dO+CQnujQW3v0q2gnBfvnQ3L+JMtTuCiRWguKYZ9BG0zRK8ZveOxI74T7Lqk1JG0dt8u6JAX/DT4tGRo79w7r85kaH46DVlmh3o9YZFzG0htbA5V+pLmLPdHKRsF3m6T/BwOnLiYWa6u2WjfnTDdU/M5a3n9+Dy3hutZg2ULJeZEAbH+MFHbEVU31DWHwQ4XmD3SO6JSSHXPRqg/1bubTp11fC+1zyaViRvsqT/jzxtiQ5Hb+9+aD31Ek7t/FvCUKbNn3Mg6bByWjHRlELynrrC+d1edAVh8g2ZgXjZp6nzLBy2AK2G1kJ2IpgJcVhx71ZaubBt7ua25JOGnLbfzSotZW0nx9CaVxin0zdtXG9NxW2tWdaULe365IzawYxxGnl1GRvXQ4zVGFRqdRkoB0A2178I39s/oZocQGjItTHf5m6R4zWk9wcE5e7xpmWQEsTXswqv5kaMjgt8Tp4V+MRkLMMupQTCfwm3qdTc9MSTQLb6TdCQnsJsLUi+G5PZcdPd5KedAO63mYOrDgfLug5afV4XnF8mvo8Y2TZOhrXBQP21jyfUEX4Oiye+eFc9z8Ls8ArBzBZ/rtKZr8uYejPlA+ECyGoXfdQH27ykQtvPMKklj4jX4qvjC7FbqAYU0/m4bLWOVxK5ThJDSseoTW9xfflVzStwt2ScGxQV7V7tqZ+xf1Nq95jJNedoA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(11063799006)(22082099003)(18002099003)(10067099003)(56012099006)(261009223027099003)(261102123227099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: a3VE/FV6+0SyHoUxoR2VGiKGl8/Pvg6mWH2RxbR5lG/AcWWv/5jpaDrcmUUtpUWf0j6vREWGu25KjRyAq4KL8+aSxhWZLZHP5KMxpt8XbQYvGOSmlIBEZP0jdoYcEDYwy7c9EV8blrOarLLlPSRZFBfUwknzIips05jK4FQlDRXYCgVRsW+Sr0tZRAqXqUX3QSnq+gT3cS7eFjgP3fsqGNfQjIsBvtOJ/t1kWoDSMuXRnJlySjDfQCGHPJN1vmB/nqv7DWMCR2DN/L7gdK4ewLlTgnIB3A+994TmmfcMn67Di+njZyr9Wh6RfHk+0XVoCJefbNUCkvgg7uihB9A1+UmgnW8JiiCUf2rlL1H/lIVkL2HJSWrS2+IEcPI9vNsp4F4I/RqmzlCx/92uhkQkf3fEyBfqj0E56bySQJMH1e7JszDjPOAz8xYo3yx6w6XB
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:09:41.0151 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f943d131-e317-49b6-7262-08df5627fa37
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7038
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Yi-Ling Chen <yi-lchen@amd.com>

[why/How]
Align dcn35 and dcn42b to previous ASICS to skip init_odm on active ODM pipes.

Cc: Aric Cyr <aric.cyr@amd.com>
Signed-off-by: Yi-Ling Chen <yi-lchen@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 drivers/gpu/drm/amd/display/dc/hwss/dcn35/dcn35_hwseq.c   | 4 +++-
 drivers/gpu/drm/amd/display/dc/hwss/dcn42b/dcn42b_hwseq.c | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn35/dcn35_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn35/dcn35_hwseq.c
index 8ecd7aac5367..5b668524938d 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn35/dcn35_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn35/dcn35_hwseq.c
@@ -777,7 +777,9 @@ void dcn35_init_pipes(struct dc *dc, struct dc_state *context)
 
 		if (tg->funcs->is_tg_enabled(tg)) {
 			if (tg->funcs->init_odm)
-				tg->funcs->init_odm(tg);
+				if (!tg->funcs->is_odm_enabled ||
+					!tg->funcs->is_odm_enabled(tg))
+						tg->funcs->init_odm(tg);
 		}
 
 		tg->funcs->tg_init(tg);
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn42b/dcn42b_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn42b/dcn42b_hwseq.c
index 167f2e53e1f4..f9aed877a12d 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn42b/dcn42b_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn42b/dcn42b_hwseq.c
@@ -174,7 +174,9 @@ void dcn42b_init_pipes(struct dc *dc, struct dc_state *context)
 
 		if (tg->funcs->is_tg_enabled(tg)) {
 			if (tg->funcs->init_odm)
-				tg->funcs->init_odm(tg);
+				if (!tg->funcs->is_odm_enabled ||
+					!tg->funcs->is_odm_enabled(tg))
+						tg->funcs->init_odm(tg);
 		}
 
 		tg->funcs->tg_init(tg);
-- 
2.43.0

