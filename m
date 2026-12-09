Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A7F4606A323
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:08:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jKZTMNAa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF0B9112577;
	Wed,  9 Dec 2026 19:08:09 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012039.outbound.protection.outlook.com
 [40.107.200.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B40210EC69
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:08:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dyzpa8Hx/3BJcACF8pEKEbetWv4/tzLrl8bxaTGF3ihccsNxp4B+IS6wGaBTrq98aNoOpaNTZvNXZHsAOKAL6p/31zFdcrRMWJIGHK6KpeN+FTtbJlwgKU2yY8RDIiWhcNgtDJHAVjARw+aa+Sx55Jc5p7D2f78SIPPUVKbAWzjgPyydeY0iO2CITEUGaoGkOBMeT8Pe+nGgDULgvT4qi+wv+rQJy/beHAMXUj/57gDBVeoPt7IGTqQhGHm/qpXYXRZ03LO0vE0qTnIniHKPaOpj62CRsZPz7isrZRxbLPCL4pscpHpe4skgBPATvrQQHtjmY7OMKKXinTNcsuaUSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r+TOogo6ZUrtY4NPn0es3xjfe2I7bYfm12VtCv1STtk=;
 b=QeHpaKM5aaQLZlhnkyQZCnsaJrtZjuKhlSFXJvskgcUgkBp+6uoi7k8P576XhPk5thK1fvLlSjpnDqIMeQNn+vM//jrERXW1zCY5Gpm8G7M7jDBcJmu4AgjXmwklDMu3gTUkWr7YYAl+vNJdCRgds9e1VnfAGPwy8CNavR2YEsVMRL7msRQ3cmdwpniaO8o0R9kuUlbD9B3Uwjm4nXRkxFwJvPskoia3cw60P74AamV8yrFPachwqvDLT2paVIa11ozfMSC7Xag/hxDOjqj4yjKgm3t9KT6QGv1mWbuVd+JatbbXXFfHbRs/35r9De+xfJxyyb5JcTCzQF7AYgvCgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r+TOogo6ZUrtY4NPn0es3xjfe2I7bYfm12VtCv1STtk=;
 b=jKZTMNAaW84MGB4KF0Ius7dWcY8SNetuOiGljCltCalm3UPVQIGYjoh6he4aMbQsCjBiClCP60wI9OlqAm/xk2O1jGheQ9a1gzf+U5jtzhpRVwexufQg5tNdJD9Eapip+bF5dWubbiBfHqBvR2PMpUndTePjXs5JCFI99hAjPZc=
Received: from MW3PR06CA0029.namprd06.prod.outlook.com (2603:10b6:303:2a::34)
 by PH7PR12MB6883.namprd12.prod.outlook.com (2603:10b6:510:1b9::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:07:54 +0000
Received: from SJ5PEPF000001EC.namprd05.prod.outlook.com
 (2603:10b6:303:2a:cafe::94) by MW3PR06CA0029.outlook.office365.com
 (2603:10b6:303:2a::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:07:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001EC.mail.protection.outlook.com (10.167.242.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:07:51 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:07:51 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:07:50 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Tony Cheng <tony.cheng@amd.com>, Jun Lei
 <jun.lei@amd.com>
Subject: [PATCH 02/52] drm/amd/display: Program ODM 2:1 with MPO in DC2
Date: Wed, 9 Dec 2026 14:03:50 -0500
Message-ID: <20261209190716.1867917-3-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EC:EE_|PH7PR12MB6883:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b911fe2-ce45-43ea-a023-08df5627b91f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|23010399003|1800799024|36860700016|11063799006|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261021123027099003|261026121527099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: +GOwkXadgN8uIdiZaJiFXLMkHUo6WMWKWxaNJZs8h2KOP9qjtkH7MeTm8vgMX/I1Wwatyt+f+J8NuDA3B4bQMMfZxm/Cx2m++zod7N7NXH63IZ0i8f2jBVIpfgwl/GlbbIYru2EWrGYRAN1BWK5r8GCZ6xTHG7ZOlswVi83SwVQz4V/y45L6Al+iXgayk+f3hUkHOWRW1N0CIkxYcCynEgPLRlHPJBLVuP7nNYPBODDr0cv1pe6Lw/JcwfraCIaKiJP8s5/bPM9mQ5VeSugCDDpfmt7G0Ba5YxSwBMOEDP8sTsi9ub3eWTJgB6w7Ox/g72megsbZq29fxI7NacPcdpsCDgAA7LGCcntUBIVXiYERH6JGopq5/bEKUY8ky/ynfGwwkqrw/YSLov/q+xHp56b+o2Y8puVrDljjf0x0Vg5pHmR70sRBTEjGx7tiza7cDJVMQ2WV5GyLmPlZe+wyQXnXfgTvjHn1FaQbbN5G51tz1hGXdf9yqcEAXTXRLViaQC9LmmY+TlU5zB1aZlP2wBoYUcW0HayAgLsNCH9Z3OXuv9K1u89+fFbd30aRRKJpLb3cnQEK67LpQVu0dEcBi5KUnlhM8K/ZSdPEXFS0CPgYY+c05da64Uepsbys/AUi1QXrs3LUw1GDKzpSBC7VRotks6s8DtVGBnoceaKZvcQL+BJldnVM/FVJHgi2nxMCqmWBcmV+mlZJA6INSGBQGw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(23010399003)(1800799024)(36860700016)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261021123027099003)(261026121527099003)(261021121427099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: OYQt+kkc7hwPXVVzd57d9ismEqUKgdPTkULYYeBMlqHjXR7ElKY8wWecUriOReJG7hxzy6i6W6+qffz8vWrdDz/OAt/9ayxookH0wWI7ZyZ2+WH4Uz+gnZNRgoUh/ORsI4eHlp57TtON3bQF3dbPm4c/lJ9Skk7725RAMNWboNs+aigd8ZqRFkmBQsHKGk83a3p9jTSsM9fIaSKscPn9apESHoCpNoyRCXtUOEr0ccVqUbPwLzP3Kv9PYQQ+2b/E4GuQj6L0lOijJEYOI4/oFppTXCLtyjfckUnslbhrpX0YAZuikmNUNJmWN8Y+CSdbXmAN5BTZaTUP6k+0GrwEXeLndiTr9WzFtZWBtQschSLlpFgE8lCqesJ3apS9q7VzHTQilm60kUo4+fOfmETWHH5Pa3Ee6UbOd1n6sxXDpmcYa6Wcxwz89uLu1diOT/rL
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:07:51.8368 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b911fe2-ce45-43ea-a023-08df5627b91f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EC.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6883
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

From: Tony Cheng <tony.cheng@amd.com>

[Why]
The DC2 commit on dcn401 rejects a stream that has both ODM and an MPC
bottom pipe. When the DM adds a plane to a stream at ODM 2:1, the
update falls back to the error path.

[How]
Check the MPC blend of each OPP head, not only of the OTG master. Each
OPP head must have the same number of DPP pipes, at most two. Each
bottom pipe must use the OTG and the OPP of its OPP head. A stream has
at most four DPP pipes, so ODM 3:1 and 4:1 with MPO stay rejected.

The steps already expand per DPP pipe in the order of
resource_get_dpp_pipes_for_stream, which is each OPP head, then its
bottom pipe. Thus each OPP tree gets its top MPCC before its bottom
MPCC, as in DC1. The MPC insert and remove steps use the tree of the
OPP of the pipe.

Cc: Jun Lei <jun.lei@amd.com>
Signed-off-by: Tony Cheng <tony.cheng@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../dc/bls_builder/dcn401_builder_internal.c  | 34 +++++++++++++------
 .../dc/bls_builder/dcn401_builder_internal.h  |  4 +--
 .../bls_builder/dcn401_non_seamless_builder.c |  2 +-
 3 files changed, 26 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.c b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.c
index cdfdefb50d67..c6016d0ea07a 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.c
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.c
@@ -323,22 +323,34 @@ static bool check_odm_combine(const struct dc *dc,
 	return count;
 }
 
+/*
+ * Each OPP head has the same number of bottom pipes, at most one, on its OTG
+ * and OPP. The stream has at most DCN401_MAX_DPP_PIPES DPP pipes.
+ */
 static bool check_mpc_blend(const struct dc *dc,
 		const struct dc_state *state, unsigned int i)
 {
-	struct dc_state_facts facts;
+	const struct pipe_ctx *opp_head = dcn401_otg_master(state,
+			state->streams[i]);
+	const struct pipe_ctx *pipe = NULL;
+	unsigned int count = 0, per_opp_head = 0, total = 0;
 
 	(void)dc;
-	dc_state_facts_derive(state, &facts);
-	/*
-	 * At most one bottom pipe, on the master's OTG and OPP. A bottom pipe
-	 * and ODM do not go together.
-	 */
-	return facts.global.blend_tree[i].dpp_pipe_count <= 2 &&
-			facts.global.blend_tree[i].on_otg_master_blocks &&
-			(facts.global.blend_tree[i].dpp_pipe_count == 1 ||
-			!dc_state_facts_any_pipe(&facts, (uint8_t)i,
-			DC_TRAIT_MATCH(DC_PIPE_TRAIT_ODM, 0)));
+	for (; opp_head; opp_head = opp_head->next_odm_pipe) {
+		count = 0;
+		for (pipe = opp_head; pipe; pipe = pipe->bottom_pipe)
+			if (!DCN401_SAME_INST(pipe->stream_res.tg,
+					opp_head->stream_res.tg) ||
+					!DCN401_SAME_INST(pipe->stream_res.opp,
+					opp_head->stream_res.opp) ||
+					++count > 2)
+				return false;
+		if (per_opp_head && count != per_opp_head)
+			return false;
+		per_opp_head = count;
+		total += count;
+	}
+	return per_opp_head && total <= DCN401_MAX_DPP_PIPES;
 }
 
 static bool check_otg_master_blocks(const struct dc *dc,
diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.h b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.h
index 3f6d66662c9c..e37f81700efb 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.h
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.h
@@ -15,8 +15,8 @@
  */
 
 /*
- * The support check allows the OTG master and one MPC bottom pipe, or up to
- * four ODM slices with one DPP pipe each.
+ * The support check allows up to four ODM slices with one DPP pipe each, or
+ * up to two ODM slices with one MPC bottom pipe each.
  */
 #define DCN401_MAX_OPP_HEADS 4
 #define DCN401_MAX_DPP_PIPES DCN401_MAX_OPP_HEADS
diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_non_seamless_builder.c b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_non_seamless_builder.c
index a6bab528a7f8..8ee2223a7777 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_non_seamless_builder.c
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_non_seamless_builder.c
@@ -16,7 +16,7 @@
  * OTG, and the commit runs the seamless update's front end for it when its
  * pipes or planes change. Planes are added later by
  * DCN_DECL_SEAMLESS_UPDATE. Each stream is in ODM bypass, 2:1, 3:1 or 4:1,
- * with one OPP head and at most one DPP pipe per slice.
+ * with one OPP head per slice and one or two DPP pipes per OPP head.
  *
  * The sequence follows legacy_commit_state_hw on dcn401: the same leaf
  * calls in the same order, including the calls DC1 repeats. Everything is
-- 
2.43.0

