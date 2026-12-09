Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF1B606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lhW/duP9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 90323112574;
	Wed,  9 Dec 2026 19:08:15 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011068.outbound.protection.outlook.com [40.107.208.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC96511230D
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:08:08 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i5dkLAp2wejh7xhq3oDQNwUgbyiOoyVHHgMwFlPAX4mtynTz0nqInNrCGEAGo6L5dX8MFJ1NnNFCXQwesZO4sDF/YM83eeZ505Zm1hZ39/q6IZWoHmjt2lJ55Afub/a/2/NuDbPzv1nDY4tz5TtjQqTjTvJV0r7OkBFFY+9L9sqb1sBaigxqKy37Lz1tbXUXpmNTvVAoXRv8aaU8SMoKZRz8uPB4Gb0OfUs0dNplIpFTrjazyg1IcIzthp5ZYvB8AYMEK4Ttc4FU/4tyVpXRqGG1Y3mh+PKJvx0ZGWJwliJsyughUivRX0/XxPCmZ0SVp3vvV+lIxeNh6NAyEjCEhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QRk505de3XIr7HUE20dtYbhFnBff7fgZAFJ3UeNwGuU=;
 b=tehlMOS4BrcQ34OsidxncHFxaPa/xD9MD8HxP6hgXWM68uDQkRiAD4BM3T79Bqo6wwtOvD8QrYi8/UtYnsykhLXHiv18XvaKPs4ptSxNdT+C3pf7wqksWbOE6qwD42t7gr+bzX2I61OkaRx13wzcM6AvNlqh0Ji9JiHXrmf3tV6uJx4heBPqOSicLnFlqcNW4/27i6NDUw5UJd1n8HLYY7a9Xv1Ny9mD7wKBe8BGeQo4DdmsY3ys9j0/JZ9yy1JDOwT0oYPZbng9zLb0yPbNUUX6e9jWuddbg1CS1UMayVgqO3uXx7gkWO2q9WH71yVwiOLuRIHTgPA9lpdLnlIojQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QRk505de3XIr7HUE20dtYbhFnBff7fgZAFJ3UeNwGuU=;
 b=lhW/duP9lAVVjQVcUcNFxx+nxyXULgFr3cW4a6xdRLXlA3gybA5y/04yO3umB17vYH+qq9Xyhr3nX1fIKyMNOxka3wNWqclaPj7vqG4tar8Wxubr1r56+rr1GN68QIpEcjzs8VBQ/b/oqT64DK1gp7ezAr0NxyWMzTq79mrUV+E=
Received: from MW3PR06CA0014.namprd06.prod.outlook.com (2603:10b6:303:2a::19)
 by SJ5PPF01781787B.namprd12.prod.outlook.com
 (2603:10b6:a0f:fc02::986) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:07:58 +0000
Received: from SJ5PEPF000001EC.namprd05.prod.outlook.com
 (2603:10b6:303:2a:cafe::6b) by MW3PR06CA0014.outlook.office365.com
 (2603:10b6:303:2a::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:07:58 +0000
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
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:07:58 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:07:50 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:07:50 -0600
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
Subject: [PATCH 01/52] drm/amd/display: Program ODM 4:1 in DC2
Date: Wed, 9 Dec 2026 14:03:49 -0500
Message-ID: <20261209190716.1867917-2-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EC:EE_|SJ5PPF01781787B:EE_
X-MS-Office365-Filtering-Correlation-Id: ae0ca2ad-eef3-4909-e6af-08df5627bd0c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|376014|36860700016|1800799024|11063799006|18002099003|22082099003|3023799007|10067099003|56012099006|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: bJk/2A8bAC1+3Wotx7d1F2akpeJx8YOk4R+eRbH+NI7uFbHwKBeWlHCafCfBdN+448U2htD56MwJ1T8PhsO1Cxga+PQtE1LjvDn9nOVA8CbxFCjoEUlta4Lv8Umu4i5XaYNq7lxKPVH4BVHYuDc+9J28Mf+UUeDhkOu0+5qGfWJDazR9NFmotE2YUzwg2dT19ZBJG8ZX2uJ9KzLicK0RC5XLszrEGEy6QjQPXylhEBfI+cGPaNtEgKrc7ZUmQXuGEO+Ku8lzq8iYgTNsEt2Gd/kGrg+kdU/ZDDe+G7TnpQ+Vx3Ws5vpou3xBYd8BT0cBP+V4+/5CosUqC83/BEiu2u0+ekSCCC27S4yasjPd3V8/VMn6gexYzZu2k9kISGgfMBFj9fPCzLszNNI+G7raYPUKNKsWNSkbrPqiDbXjGiSK0DQj84TYyf42s9n73rEoQYT35Ns8B3OhpLf/SZqOyz8Jgz4WviltHJE1Ies62xLiPq0Mi5pqnD0hACRf0vbMBJFX146SeJj/OJOT/gTyrKU4lTcRkimbmwwdT2pE7mQM8cAQgR89VEf0vMhCy+DWNkiIlzgX9T7ZKHRS6F8Tqu5RmdFNr8otEQlJnd4okEyCnmiXW1zSEcsMTyQys5i6cfKBdYPI/Suz/Dnt6e2ym6FZQeyk1pdV2fkuYyuxxn08AKOkXPRa6PdLXvimNutZBo135CCl8nHbHZo6RuZPCA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(376014)(36860700016)(1800799024)(11063799006)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Lmr/Uu+rj1T3gyolGgFBRxb3K1uEaN6sIKVgU/x9GC5gHSEbdFgwrBSwfaL/DTGwi0OSrXdroSsygVlp7/hXGJRhbH/WIEIadb+gU8t58IjLfumP1CAEe1+/ltlJp/0k4k3Py7BGs5VITgvtTaoIbMH7827N4D5+qiBJDmD4a73tP5jWwFYYh3R4Avaede15b7MTY6nWqR/kpywNTgP1cvz2Dk+4xP643Ht1DyRY6Bj02DhVwmgxT0HkSJ7j3HBsk3FCIblcc28EI8NaoHrT6lFplJjXPmhVEJrK2D1S5ZFyjdCW/M/iH2eu4TNrHj2i740WDDrGFxasaJqzRsKg2LtCC92NRUdYIqIvsje/VrJQ9EiiGXBbq93EyPXy1f+s7qcPdE8Fsngt7GWHwTy8uaqkEpxHIFe+fVhK1CtfznHBMHpi+D01qSAImznioUC6
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:07:58.4179 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ae0ca2ad-eef3-4909-e6af-08df5627bd0c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EC.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF01781787B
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
The DC2 commit on dcn401 accepts at most three ODM slices. A stream
with ODM 4:1 falls back to the error path.

[How]
Accept up to four OPP heads per stream. The step tables already
expand per OPP head and per DPP pipe, so the steps do not change.

A plane add on four DPP pipes needs approximately 240 steps. The block
sequence holds 192 steps, and the builder rejects a longer sequence.
Increase the limit to 256 steps. The builder parameters are on the
heap and the workaround arrays are static, so the kernel stack does
not change.

Cc: Jun Lei <jun.lei@amd.com>
Signed-off-by: Tony Cheng <tony.cheng@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder.h      | 2 +-
 .../drm/amd/display/dc/bls_builder/dcn401_builder_internal.c  | 2 +-
 .../drm/amd/display/dc/bls_builder/dcn401_builder_internal.h  | 4 ++--
 .../amd/display/dc/bls_builder/dcn401_non_seamless_builder.c  | 4 ++--
 4 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder.h b/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder.h
index dad502422806..24494910f4e2 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder.h
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder.h
@@ -14,7 +14,7 @@
 #include "bls_builder/bls_builder_legacy_init.h"
 #include "pmfw_messenger/pmfw_messenger.h"
 
-#define DC2_BLS_MAX_STEPS 192
+#define DC2_BLS_MAX_STEPS 256
 
 enum bls_builder_result {
 	BLS_BUILD_SUCCESS,
diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.c b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.c
index 25cacb1138f1..cdfdefb50d67 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.c
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.c
@@ -439,7 +439,7 @@ static enum bls_builder_result dcn401_check_one_stream(const struct dc *dc,
 	CHECK_STREAM_CONDITION(abm, "ABM level is set");
 	CHECK_STREAM_RESOURCE(otg_master_present,
 			"stream has no otg master, or more than one");
-	CHECK_STREAM_CONDITION(odm_combine, "odm is not bypass, 2:1 or 3:1");
+	CHECK_STREAM_CONDITION(odm_combine, "odm is not bypass, 2:1, 3:1 or 4:1");
 	CHECK_STREAM_CONDITION(mpc_blend,
 			"more than one bottom pipe, off the otg or opp, or with odm");
 	CHECK_STREAM_RESOURCE(otg_master_blocks,
diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.h b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.h
index 7231fb3ad3fb..3f6d66662c9c 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.h
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.h
@@ -16,9 +16,9 @@
 
 /*
  * The support check allows the OTG master and one MPC bottom pipe, or up to
- * three ODM slices with one DPP pipe each.
+ * four ODM slices with one DPP pipe each.
  */
-#define DCN401_MAX_OPP_HEADS 3
+#define DCN401_MAX_OPP_HEADS 4
 #define DCN401_MAX_DPP_PIPES DCN401_MAX_OPP_HEADS
 
 void dcn401_commit_check_failed(const struct dc *dc, const char *msg);
diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_non_seamless_builder.c b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_non_seamless_builder.c
index a222e48cb381..a6bab528a7f8 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_non_seamless_builder.c
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_non_seamless_builder.c
@@ -15,8 +15,8 @@
  * enables every new stream, each with no plane. A kept stream keeps its
  * OTG, and the commit runs the seamless update's front end for it when its
  * pipes or planes change. Planes are added later by
- * DCN_DECL_SEAMLESS_UPDATE. Each stream is in ODM bypass, 2:1 or 3:1, with
- * one OPP head and at most one DPP pipe per slice.
+ * DCN_DECL_SEAMLESS_UPDATE. Each stream is in ODM bypass, 2:1, 3:1 or 4:1,
+ * with one OPP head and at most one DPP pipe per slice.
  *
  * The sequence follows legacy_commit_state_hw on dcn401: the same leaf
  * calls in the same order, including the calls DC1 repeats. Everything is
-- 
2.43.0

