Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD0A0606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 20:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZvZ9S+jx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4E80F10FCF4;
	Tue,  1 Dec 2026 20:27:14 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011015.outbound.protection.outlook.com [40.107.208.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8301C10FCDD
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 20:27:05 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UnVBkfIqDqcS2bVOdTrxfgzZw+gD2V6GlkE8gEFl0DlFDNWifjl/fAZhnqsPpqjQKkdqC7jMfzqsW4nz4Hevf3mjMv9M4JYj4K7eTs3C+R2s0gxpLzp72te9mBoI3VO94B2R4H27nekdsWTfkshvg4idA5djIiMn9FChe5q+tx3UBqyIbKb1tMJX69fThNA1h8npTEGhp+kn+y9PNeLSNNKDEutJPHJtZ/MVvMmh2WpmUfiQrA3mTIlW3j3KQBBFxOUq7+PfcNKX1e0XWRI74NdGwgYwWWBZ0P1Xeshzj5pDkIEIhEKDJ8l7ijobH/cCkTxyv/WEt2awYZb3g9BESg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RyQiLFUWLwYiW68w4OS2brb0mXNeWINEQV3dlYRQeu4=;
 b=LiK2pw27aZ9MdOxt8Kz/BX4ikqiKBnTGZOcRYIsTM8A7BIVdUV1sV74cEaPMNKHZFQvEM6flEYT1nv2uplP7qsy9TEZls1O6aTso1vF91X2RAJJqKv8x3cuJ0d77HZjuPbksysYwOt3O04kkTLcHeNXzAuFg82qvDhLodhTI8rHueaACApX9nZUkHNntiV0SrtP5GWuiCZzgMmzKWY31dMtAvt/SulCyNWP0kE8taJ2hCOXacPCdukPGkMt+q5Rc+2zFO7wC27O+0ZBDptC97pMPTAfLLqn5r1GSNpS7GZgO6abhh4llQfm1RJtSqpFfhtE/QDWONDYj36ImwhyRPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RyQiLFUWLwYiW68w4OS2brb0mXNeWINEQV3dlYRQeu4=;
 b=ZvZ9S+jxA2XPbaEEruyhJ0F3LCFudACfzsOIlwxncq8Vhdz3PTAJ6AtLf7riJiwcJDzJPIY9VQNFT7ecNNHFpRzxz978bogEUqKZc8+RzXLNorGRTMOH8606RcTsRO8NRYXkdP7AFR2nv781DCYFnqfJbw0W72Hyq2c7qKjRFiw=
Received: from CH0PR04CA0023.namprd04.prod.outlook.com (2603:10b6:610:76::28)
 by DM4PR12MB7719.namprd12.prod.outlook.com (2603:10b6:8:101::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 20:26:57 +0000
Received: from DSM2EPF0000000C.namprd02.prod.outlook.com
 (2603:10b6:610:76:cafe::ab) by CH0PR04CA0023.outlook.office365.com
 (2603:10b6:610:76::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 20:26:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DSM2EPF0000000C.mail.protection.outlook.com (10.167.23.6) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 20:26:55 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 14:26:36 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Tony Cheng <tony.cheng@amd.com>, Jun Lei
 <jun.lei@amd.com>, George Zhang <george.zhang@amd.com>
Subject: [PATCH v2 22/30] drm/amd/display: Flip every DPP pipe of the stream
 in DC2
Date: Tue, 1 Dec 2026 15:22:56 -0500
Message-ID: <20261201202451.463794-24-george.zhang@amd.com>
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
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000C:EE_|DM4PR12MB7719:EE_
X-MS-Office365-Filtering-Correlation-Id: c8242280-556b-4714-9892-08df4fe970ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|261009223027099003|22082099003|18002099003|261026140227099003|56012099006|10067099003|261022105027099003|261028144727099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 3Cb5S8dkHHU53LmsSLiAVIZc8+RPjAzkl7PFJc5v+1QrQNxlhObOEOIvaSpjsTMwV6k7BuYFQzxNGY+Lt3niIDYDS6V6Q0ZXTO+u7VJ/1tWFJsx+bKUb+nUbGw1ynVq8SWFThNEb2hxAB3PdWS0G50ZqRbXhHo1g/pyCTzBVDBKldnYnZPtEKi71rFk+CpCLRewqBc4FaYWJ1f2eOkEdDukmJjiXS4WtseF2ZdNAUxUls9Uyd9VVB83Wd4lCHJDW01xFzHKX1S45zwvjQfO6VczS3U5oEjXb2C76cnnGKL8EG0GC0YfWd+fFPKzTRmPnbfYis9c112mIe+l0c54tW4EBWRZ5IHGxdrQGJ4B92qRPoHpoA64rR3nTwQwrEagRCG1DBREWRQQ+iWxiLelX6211eyBbOSTtMLO5Ay/T3AdnHBoAovpvaliDdJhbWNWA+1K5ZFCS9Pb6B5hNZBVItLAdhMDXHAFBw8wycVYSkBLAQaZMTYUZuOUJmo2rCqvVNn3VNNXHaeslFAzr7aY/5swWSTFFnxaa5Sicjfto+oeUumf3fMGy8bXCVync3cc/o0SEjY+DdrvzmbcHiaSU+tattSesaKI/jpC92u9fwrBJqDKI2CukEPkhXot8gsQc0nyJBP9X83JDGUzp6u7+fQtwbKyBqegcJIieVCs3nKki2LgOfyqOqBH/pbSbYAzFL06GVJrdhYlcIUWIHb/k2w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(261026140227099003)(56012099006)(10067099003)(261022105027099003)(261028144727099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: J3cDKAZUBSRcIWX5a/JIiTZaV1iGHj9jswtERhexk/2hnCNpDcx0dRrF9yCfHtVaJ5ctmGw8Wfzn6LoJDkKPGqbA4I8WKs2WntxO5ZaruRFTqBSCZFQQQ7tqaxG1c0NzYQEvWqV1fmrByp1wIU4DYssRzx/aDBh9I7Q2OHF9JlwB79leUQO91jFcBRtwa5HhoAnhkWqzUEUjMb8jq8kl6rzjk7fG4ZrlB7Ny5kAWcXZ7omXG+rbcQ3akLnf+NP5s+cCw93TVIUvpbDDL/AIUsRiwBh9HN9B22+Q/Pmvw+RB5eQ2bFCTwWGH11bck8ZKbi0R4+Gt4AGy9W6JE+pDw9qy6jg82L+dRYgD6twQJOPD/13KDHhpYiqcoUo7j33sBFot+kfYOjBUNlzJcaDfQXrwmlDmqJbaHCJkS1GvFNmaacz4O7jklNFgIOyjvzY39
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:26:55.0864 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c8242280-556b-4714-9892-08df4fe970ff
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7719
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

dcn401_check_flip accepted one plane on one OPP head and one DPP pipe,
so MPO and ODM flips on Core2 failed. The flip steps already run per
DPP pipe in DC1's order, so the check now accepts any pipe layout whose
planes all carry an address-only update. A plane without an address
update stays rejected, because the address step does not skip it as
DC1 does.

Cc: Jun Lei <jun.lei@amd.com>
Signed-off-by: Tony Cheng <tony.cheng@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 .../dc/bls_builder/dcn401_seamless_builder.c  | 39 +++++++++++--------
 1 file changed, 22 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_seamless_builder.c b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_seamless_builder.c
index 38b40fe8b02b..69d6c55e78e8 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_seamless_builder.c
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_seamless_builder.c
@@ -1055,32 +1055,37 @@ static bool check_no_stream_update_flags(const struct dc *dc,
 }
 
 /*
- * Any other plane update bit adds a step to the flip. DC1 hands an
- * offloaded flip to HWFQ. With triple-buffer flips, the pipe lock is not
- * a TG_LOCK leaf.
+ * Any other plane update bit adds a step to the flip. A plane without an
+ * address update would still get HUBP_UPDATE_PLANE_ADDR, which DC1 skips,
+ * so every plane of the stream flips. DC1 hands an offloaded flip to HWFQ.
+ * With triple-buffer flips, the pipe lock is not a TG_LOCK leaf.
  */
-static bool check_one_address_only_plane(const struct dc *dc,
+static bool check_address_only_planes(const struct dc *dc,
 		const struct dc_state *current_state,
 		const struct dc_state *new_state, unsigned int i)
 {
 	struct pipe_ctx *dpp_pipes[MAX_PIPES];
 	const struct dc_plane_state *plane;
+	int j, n;
 
 	(void)dc;
 	(void)current_state;
-	if (new_state->stream_status[i].plane_count != 1 ||
-			resource_get_opp_heads_for_stream(new_state->streams[i],
-			(struct resource_context *)&new_state->res_ctx,
-			dpp_pipes) != 1 ||
-			resource_get_dpp_pipes_for_stream(new_state->streams[i],
+	if (!new_state->stream_status[i].plane_count)
+		return false;
+	n = resource_get_dpp_pipes_for_stream(new_state->streams[i],
 			(struct resource_context *)&new_state->res_ctx,
-			dpp_pipes) != 1 ||
-			!dpp_pipes[0]->plane_state ||
-			!dpp_pipes[0]->plane_res.hubp)
+			dpp_pipes);
+	if (n <= 0)
 		return false;
-	plane = dpp_pipes[0]->plane_state;
-	return dc_check_address_only_update(plane->update_bits) &&
-			!plane->triplebuffer_flips;
+	for (j = 0; j < n; j++) {
+		plane = dpp_pipes[j]->plane_state;
+		if (!plane || !dpp_pipes[j]->plane_res.hubp)
+			return false;
+		if (!dc_check_address_only_update(plane->update_bits) ||
+				plane->triplebuffer_flips)
+			return false;
+	}
+	return true;
 }
 
 static bool dcn401_pipe_on_either(const struct dc_state *current_state,
@@ -1156,8 +1161,8 @@ static enum bls_builder_result dcn401_check_flip(const struct dc *dc,
 	CHECK_UPDATE(no_subvp, "subvp is set");
 	CHECK_UPDATE(no_dmub_work, "psr, replay, abm or hwfq needs dmub");
 	CHECK_UPDATE(no_stream_update_flags, "stream update flags are set");
-	CHECK_UPDATE(one_address_only_plane,
-			"stream has odm, or not one plane with an address-only update");
+	CHECK_UPDATE(address_only_planes,
+			"a plane of the stream has no address-only update");
 	CHECK_CONDITION(triple_buffer, "triple buffer is disabled");
 	CHECK_UPDATE(no_immediate_dcc_flip, "immediate flip of a dcc surface");
 	CHECK_UPDATE(no_mcm_luts, "an mcm lut is enabled");
-- 
2.56.1

