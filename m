Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D1CE606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=s04CY3yN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2A8BD11258E;
	Wed,  9 Dec 2026 19:09:00 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010060.outbound.protection.outlook.com [52.101.56.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 293B1112576
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:08:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FzO7CwUgAez47JksUg2xxiE1S0iEqvSJHrjHhvgz/Q/8K7bzwywhfnLWEXlZr73Zy7e3Oa1AA4qwjXAXIuWfTq2T0rQpFzZwcZm2zXNlkqTHxhF0rZcrnjSEoUOazGh7eLOQG0ixnhuW6fGJBeEav/Wv+0ZJqtqb36OSFdSLWNlKMxpOV/9d5JskjvMlvVaGFXOMtuMW8hqZBYvpqSlkLlAoatH1BlXxFeT6lz1KMa3kdZl2CLfLZzePJuvuXYPjsfx4+t62LHChADp1l9d0oTwSGaAM0pR0ABkJv8dO3r/9hR0bkydtaiaeUw7uICqXYoyQqOmT8AgwPNux+26Ozg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kkRLuCCO/+wEh4hmwrhZmPBPZX9IGveqsHz7gRxEuOE=;
 b=HHWDbJjFOtknXYpXXL8AuYKjGBkwtehXJ4JdAeXfrDg9DWidyUgB3vx4kcj8OmxtuNIijeOw/g1jWHyjQj+P4W/CneHl3VFquylyvIye4NvVif2aJNDU8J222PTd4yvY/CVrNQq1ylRBpzJANCi/KhcVmh0uD28AIGoI0WYNuQeZzJrDbdraQy1ps+xCoZ51QDMHhQYL3STa7ayayJtWNERU0Hldiy41DMpQLJ2rXEtDTGqTIEdjoLGAatDE+jJKtDnNux9iWu/tLKKxSiz+yhNpJHxl//NlhcSNCLx2uIKTyfNia7RiObrjB/QCDUnPTMDruFGnEp8klrOefI998w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kkRLuCCO/+wEh4hmwrhZmPBPZX9IGveqsHz7gRxEuOE=;
 b=s04CY3yN2YC58pfB3rT7ndSsgNWwB25Nh5+5gpDPq0KuT24MLTz4z19A6GuthYemFTAb4qbRyZlBHZ4KUQJqixwIjTWqq0KVMeH2Y8EJePElvhwvaR6915S+EvBb4krBJQ3Xb/7Tzep5U/Lo6X9zMEQZFhZJwspTCVoCJLQQ96U=
Received: from PH7P220CA0174.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:33b::21)
 by PH8PR12MB6796.namprd12.prod.outlook.com (2603:10b6:510:1c7::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 19:08:43 +0000
Received: from SJ1PEPF000026C9.namprd04.prod.outlook.com
 (2603:10b6:510:33b:cafe::a2) by PH7P220CA0174.outlook.office365.com
 (2603:10b6:510:33b::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:08:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF000026C9.mail.protection.outlook.com (10.167.244.106) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:08:42 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:08:38 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:08:38 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:08:32 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 10/52] drm/amd/display: Test DSC fair share on 128b/132b MST
 links
Date: Wed, 9 Dec 2026 14:03:58 -0500
Message-ID: <20261209190716.1867917-11-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C9:EE_|PH8PR12MB6796:EE_
X-MS-Office365-Filtering-Correlation-Id: 29041f8f-9302-43cf-d909-08df5627d794
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|1800799024|82310400026|23010399003|18002099003|22082099003|261102123227099003|10067099003|56012099006|261026140227099003|261022105027099003|261026121527099003|261021121427099003|261028144727099003|261009223027099003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info: SSzsAio3lixBSCSWVCx2GmHGdas+PCrJ45hGqBXBgUns8Iw466ZmtqxLIVYElZpP6nr9eVE37BnR0zFi5Ow3VY8fkPI4bNPPrPqn4JLMz9ma71Z/q5z+8Dizcxl5wXseKCx4itKCbNkI7cTI4B/DEHohr/zcSefW3qdVsptvwq2+ShYAs9+GFy/FML9pCjQihTz/Bw3VtQRSpfHAWoIs1H5lmJgioiszfJKA6FfADHlDYz1IHpiysuhbMYDjEoYFB+X5JiqXRohS8NXMDecR4FdERdZLp5wv0ZuGy2xvhcLvD2RsoP9nygA0sg0y7aCxezfuWED0pDh3j9zMk23y+7sNo2sBIyV5Jj7lu+Zqdj0EmdxaSc2ME59AdwpiZQi/+shBb7ii3lxgs/gEr3npkj0NnuQFAxu3b93jEChy4/JO1fqi4kwZU1S9o2kPFBftr40EqO4hqVxzEmG6W0N2edA0R38hpF+uIvIaEKc1Bd0TunFPRIp5fm5tKfHlw56c2SpEY1TrpIOhIGXfEd+eI1shNvetUJa9TfyLLsLYyHFSQz4X6AQ2mvPuESkBnIxsprQd1jDYX5/Lc9sdspqaLfHWmuRw58V2rsx0bpdKwy9+kyxDA4T1xNxDsS12pcKSwySo2ib0ZepL+YQbc0a5mxeYjPxHx9Z0t1lOeFbKoB9qoLv4iWdiuaGqw6pRN6rmWy8yaAcqmI56Ubt3TJ8qEg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(1800799024)(82310400026)(23010399003)(18002099003)(22082099003)(261102123227099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261026121527099003)(261021121427099003)(261028144727099003)(261009223027099003)(5023799004)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XYKivY0o3w+/lRhNT9RAWisg04fdj7LjA8IUPADe0K66U3g2H5VwGOX/g4AaOgBk9wn7h/WDNBpBxEzxzuUApRm39HGP3fNnOzoXRTqqyAXsP661hUx33YPZG8UOOsYTYsRmG3ChHReoCm4UePEVPlO6ld19r/wcAEYQ2hJfnsUMvTI7gQE5j5pG6b3XpyNaewTywbUNcyggebd+Gp7QDN2CbkVzbMwWJAw3RvHapegsZPzwLYAJiFxmdSw3iWM5/4mYd8byXM3WdZs6UcP9MXngWhqdbLn/c/dJjAblpD3w6yXzgyJC7+F+OPXUp9MAp0R9gAGiwUdoE+oBxIpmWKphuw0tfPgPYiENA2Zs6L7yVbX1Jlxh4OL5TJb2C/X6WtK8F8FY3wgozW9IsGQgO4l25wsYcgBSEtcwWdI1/waRshNGHpDaqdxUCy3G75Rq
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:08:42.9345 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 29041f8f-9302-43cf-d909-08df5627d794
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C9.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6796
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

From: Tom Chung <chiahsuan.chung@amd.com>

[why]
No test covered increase_dsc_bpp() on a 64 slot 128b/132b link, where
the previous commit fixed the free time slot count.

[how]
Add two cases: one where the maximum compression allocation fills
every slot, and one with a fractional PBN per slot that leaves two
slots free. Before the fix both ended with DSC enabled at 0 bits per
pixel.

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../tests/amdgpu_dm_mst_types_test.c          | 60 +++++++++++++++++++
 1 file changed, 60 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_mst_types_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_mst_types_test.c
index 05decad30510..60647d022453 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_mst_types_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_mst_types_test.c
@@ -3721,6 +3721,11 @@ static enum dp_link_encoding dm_mst_test_mst_encoding_format(const struct dc_lin
 	return DP_8b_10b_ENCODING;
 }
 
+static enum dp_link_encoding dm_mst_test_mst_encoding_format_128b132b(const struct dc_link *link)
+{
+	return DP_128b_132b_ENCODING;
+}
+
 struct dm_mst_test_dsc_link_ctx {
 	struct drm_modeset_acquire_ctx acquire_ctx;
 	struct amdgpu_dm_connector *aconnector;
@@ -4042,6 +4047,59 @@ static void dm_mst_test_dsc_link_bpp_between_limits(struct kunit *test)
 	KUNIT_EXPECT_LT(test, vars[0].bpp_x16, 16 * 16);
 }
 
+/**
+ * dm_mst_test_dsc_link_full_128b132b_link - all 64 slots taken leaves no share
+ * @test: KUnit test context
+ *
+ * A 128b/132b link has 64 time slots. At 160 MHz the maximum compression PBN
+ * is 191, which needs exactly 64 slots of 3 PBN, so nothing is free and the
+ * optimisation loop must leave the stream at the policy minimum rather than
+ * take PBN away from it.
+ */
+static void dm_mst_test_dsc_link_full_128b132b_link(struct kunit *test)
+{
+	struct dsc_mst_fairness_vars vars[MAX_PIPES] = {};
+	struct dm_mst_test_dsc_link_ctx *ctx;
+
+	ctx = dm_mst_test_alloc_dsc_link_ctx(test, 64);
+	ctx->aconnector->dc_link->dc->link_srv->mst_decide_link_encoding_format =
+		dm_mst_test_mst_encoding_format_128b132b;
+	ctx->mst_state->pbn_div.full = dfixed_const(3);
+	ctx->stream->timing.pix_clk_100hz = 1600000;
+
+	KUNIT_EXPECT_EQ(test, pre_compute_mst_dsc_configs_for_state(ctx->state, ctx->dc_state, vars), 0);
+	KUNIT_EXPECT_TRUE(test, vars[0].dsc_enabled);
+	KUNIT_EXPECT_EQ(test, vars[0].pbn, 191);
+	KUNIT_EXPECT_GE(test, vars[0].bpp_x16, 8 * 16);
+	KUNIT_EXPECT_EQ(test, ctx->stream->timing.dsc_cfg.bits_per_pixel, vars[0].bpp_x16);
+}
+
+/**
+ * dm_mst_test_dsc_link_fractional_pbn_div - slots are counted like DRM does
+ * @test: KUnit test context
+ *
+ * UHBR rates give a fractional PBN per time slot. The 178 PBN maximum
+ * compression allocation takes 62 slots of 2.875 PBN, leaving two free on a
+ * 64 slot link. Counting slots with the divider truncated to 2 would claim 89
+ * are in use and shrink the stream instead of growing it.
+ */
+static void dm_mst_test_dsc_link_fractional_pbn_div(struct kunit *test)
+{
+	struct dsc_mst_fairness_vars vars[MAX_PIPES] = {};
+	struct dm_mst_test_dsc_link_ctx *ctx;
+
+	ctx = dm_mst_test_alloc_dsc_link_ctx(test, 64);
+	ctx->aconnector->dc_link->dc->link_srv->mst_decide_link_encoding_format =
+		dm_mst_test_mst_encoding_format_128b132b;
+	ctx->mst_state->pbn_div.full = dfixed_const(23) / 8;
+
+	KUNIT_EXPECT_EQ(test, pre_compute_mst_dsc_configs_for_state(ctx->state, ctx->dc_state, vars), 0);
+	KUNIT_EXPECT_TRUE(test, vars[0].dsc_enabled);
+	KUNIT_EXPECT_GT(test, vars[0].pbn, 178);
+	KUNIT_EXPECT_GT(test, vars[0].bpp_x16, 8 * 16);
+	KUNIT_EXPECT_EQ(test, ctx->stream->timing.dsc_cfg.bits_per_pixel, vars[0].bpp_x16);
+}
+
 static struct kunit_case dm_mst_types_test_cases[] = {
 	/* needs_dsc_aux_workaround tests */
 	KUNIT_CASE(dm_mst_test_needs_dsc_aux_workaround_match),
@@ -4188,6 +4246,8 @@ static struct kunit_case dm_mst_types_test_cases[] = {
 	KUNIT_CASE(dm_mst_test_dsc_link_bpp_overwrite),
 	KUNIT_CASE(dm_mst_test_dsc_link_compression_disabled),
 	KUNIT_CASE(dm_mst_test_dsc_link_bpp_between_limits),
+	KUNIT_CASE(dm_mst_test_dsc_link_full_128b132b_link),
+	KUNIT_CASE(dm_mst_test_dsc_link_fractional_pbn_div),
 	{}
 };
 
-- 
2.43.0

