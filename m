Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E41D9606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=27TN9Jrx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 84F041122D5;
	Tue, 15 Dec 2026 21:21:00 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012060.outbound.protection.outlook.com
 [40.107.200.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F2671122D6
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:20:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QnaHeU4o3sLFAN2DOND+BiPSSdTMhHPs7hGFmQ+FN+2VWKzE0Uhg06qSKNPkRx5ZvwzF0tg96l9ZNL+OEP4X2Dk3Hc8ncFl2hfqDHVCQ9usd5UmKj/Eca+o6j+5hoUQkHsMA2mXXrf7V/bn27+wlPFgN9j85yGDmHHTbprxlzxSDe1Infqg2AMJ/4fHXqX0jtgyinAnH/E5HDndLQbUR41Y8iUqornBis0cgQW5/kBO9KlvfbTBLpgHEZM2yJW+FXpey+MJ4J0r2pXvra2xw6cfnN4o4Vk1Tk8FH9Tuea78AcwuAGYcZgQlMR4H6iS81iFTm7HVAnMcbZ9RZT8UFjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0yAGQwnkRoI1QE+3UjuH6gm1WAz1lYtW+jw8eVdLquM=;
 b=ii8q7t/gSskMpVZzdUo0lVqIV6TLIsA2Rxw758GLBx89KalA91SSEIyNkE2KbcXEbcVOxGoxpWuJg/IQyC+jY9jh3zz6k9+djnd3VJTRX5Q+2u3aI5lL/1nvbX2khJIqDaKgF1yXonqEM2mRKmvNHo5gEaUyUS+q73wX/NWuqbklVktOSyfUSx/wI91TS2coEys4JLix3L8CyTXgvATocsKGhP9b3CL+ebIDX/h48rkkMy5HdNY+CkNJuA084vlxDktWfLhkl7fV/eM0ATpXOmvLHPrteVhGEG+UrOJXmwY1hTbBNBFtcuj9n5xyuHBe1JT1XjObShoD5isf4CSr7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0yAGQwnkRoI1QE+3UjuH6gm1WAz1lYtW+jw8eVdLquM=;
 b=27TN9JrxqlFq+cD0+0/oxHNaxWnGL3bEnGm0+H+4mGfiiARBJk+N644Vn5HGOCTw5oPDPPa65fAUL/dWDK3BepxMpJeW/tUREZhSX6ZP4v7ofXGKMjaobtugKUUFkozWM8cwfoSlbBxpsjQjRWlrAR6dp1Cv6dq0qfGkY5m02F0=
Received: from CY5PR15CA0169.namprd15.prod.outlook.com (2603:10b6:930:81::11)
 by BL3PR12MB6452.namprd12.prod.outlook.com (2603:10b6:208:3bb::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 21:20:47 +0000
Received: from MWH0EPF000DD30F.namprd05.prod.outlook.com
 (2603:10b6:930:81:cafe::83) by CY5PR15CA0169.outlook.office365.com
 (2603:10b6:930:81::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 21:20:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MWH0EPF000DD30F.mail.protection.outlook.com (10.167.249.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:20:47 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:20:46 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Dillon Varone <Dillon.Varone@amd.com>, Alvin Lee
 <alvin.lee2@amd.com>
Subject: [PATCH 20/29] drm/amd/display: Add runtime logs for BLS sequences
Date: Tue, 15 Dec 2026 16:15:13 -0500
Message-ID: <655100bc1add55bcc3c254c5c690c662f69f3479.1797368165.git.dmitry.artemenko@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797368165.git.dmitry.artemenko@amd.com>
References: <cover.1797368165.git.dmitry.artemenko@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30F:EE_|BL3PR12MB6452:EE_
X-MS-Office365-Filtering-Correlation-Id: db030711-d812-4e14-c90a-08df5af14962
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|22082099003|18002099003|10067099003|260925021911599003|260925022911599003|260925021311599003|261021121427099003|261026121527099003|261009221227099003|261009223327099003|261009220027099003|261009223027099003|261009221727099003|261102123227099003|261022105027099003|261026140227099003|261028144727099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: AsIszSUeVZw0HeO3cHBbOydEuWVMUyNfSUUwP0oNM9Kc8DvPtgf7vuxxlnHiAi3DX9anazo7xJY1kYRL0LwO57w1Qo+zDCoZ+aHldb/4Xz2tehKMKqIx9NQrufnIT5+5Xjs3QldS9bQBTvVbrKqJp2W79+jsFBHD76aGF4sAAdIFSLHuJf6ebD30JmuuXm0aPCTVh/H8Ica3n0QzlLaJRRI6aB/Y+4mj/icKhOTCw0Fn2Q6AV0Zwn5Q6o35sNHv0ZEHOv1PniQPM6UwJYVit3665RoQe5vZ65mPXzEHd55sVfhH08L9QW0U4ZUcbOv7SAQ1rsvMbpI5IJs6U5U5i8Gz99a1ab1eRffm7x2W3QrSVC13phG8zzMrJFmZjc877TFD73P6/aom7c+QOZMNxhRtTK2WJSZlGHBV7pS3ZLkwQvjIoew/rFD1e6nBEhDpHc2gbe+PR6XnUQlnCfCvOPDXHUwJi6QIWCbnzHAN88Ie9G8BNbDVdE2CUoVdnhDyY7HkAcC0bFTaM9o/1Y9jar9drtW4xN9Kt3PyneSjwRVYFM8mZqs268nZSVW9ffiFchWXMJ60ZcIt7LO4IV0xo3fu47EBEeWCKCzhf9xPQhw+Lox75uBqnKltgCX/5r0Puw48dBNJp5pUIlLmCZ7Ogw+ob//VQ/kYJPQmk+XgbRjPFKJJCphpl3ZhQNMG2Q2y54XRkz6BP/fxLciJFofxd3g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(260925021911599003)(260925022911599003)(260925021311599003)(261021121427099003)(261026121527099003)(261009221227099003)(261009223327099003)(261009220027099003)(261009223027099003)(261009221727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: pCeIWAu5tYGVOOE1+hUzGwdcWpqEX+00F2O2WEmdT9ppFPQLA43uY2J/6SLOse2OnQGCjynabvyBUBSoYkZDPi0CzRFPF5uukN2eP3V0PykQPqJ+hCLmNsIDphsbCqmGAvpcrERhMgNj6rl0mAApzNeShDgDuH6e0Y+ePuicCIcVn1SquRKs/t5vAFU/xOwyue/vqXKLG9nXKK40xGu9S/2DhCZNiyl3T3wdPzuy7qOChWsEwOidFAG1nkzlu2sOvqsWzpV/RSM5wcoLnXggRRBmK6qMvw2N7lMcfXk75mYpke6ljmn/QisXIbfIkaEKV40eGN+pCaENuku5twKewnigo32lxtO6s3qh/IFm5/yU4hrDCH3s4Lv4RKnffNn3Hydvj5tKnX4N5DkBMnJig8CVFHIGtIDX+62PzmvatFQio4hYXdMX7iv8sJJ5BjuR
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:20:47.3289 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: db030711-d812-4e14-c90a-08df5af14962
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD30F.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6452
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dillon Varone <Dillon.Varone@amd.com>

[WHY&HOW]
Adds logging support for BLS sequences, to improve diagnostics and
debugability of BLS sequences at runtime.

Cc: Alvin Lee <alvin.lee2@amd.com>
Signed-off-by: Dillon Varone <Dillon.Varone@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 .../display/dc/bls_executor/bls_executor.c    | 43 +++++++++++++++++++
 drivers/gpu/drm/amd/display/dc/dc.h           |  1 +
 .../drm/amd/display/dc/hwss/hw_sequencer.h    |  4 ++
 3 files changed, 48 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/dc/bls_executor/bls_executor.c b/drivers/gpu/drm/amd/display/dc/bls_executor/bls_executor.c
index f5f1aea3ab82..fcf8e6ab5184 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_executor/bls_executor.c
+++ b/drivers/gpu/drm/amd/display/dc/bls_executor/bls_executor.c
@@ -28,6 +28,10 @@
 #include "bls_executor/bls_executor.h"
 #include "dmub_messenger/dmub_messenger.h"
 
+#undef DC_LOGGER
+#define DC_LOGGER \
+	(dc2 && dc2->dc.ctx ? dc2->dc.ctx->logger : NULL)
+
 static noinline_for_stack bool dc2_bls_step_supported(const struct dc2 *dc2,
 		const struct block_sequence *step)
 {
@@ -880,6 +884,42 @@ static noinline_for_stack void dc2_bls_program_surface_config(
 	p->hubp->power_gated = false;
 }
 
+#define DC2_BLS_TRACE_IDS_SIZE 768
+
+/*
+ * Logs "[DC2_BLS_TRACE] n=<steps> c=<func count> <func ids>", the ids in
+ * hex. Tools can rebuild the run from it, so the func values must never
+ * change. Ids that do not fit the line are dropped; n shows how many.
+ */
+static noinline_for_stack void dc2_bls_trace(
+		struct dc2 *dc2,
+		const struct block_sequence *steps,
+		unsigned int num_steps)
+{
+	static const char hex[] = "0123456789abcdef";
+	char ids[DC2_BLS_TRACE_IDS_SIZE];
+	unsigned int i, len = 0, func;
+	int shift;
+
+	/* On Linux DC_LOG_DEBUG dereferences the logger. */
+	if (!dc2->dc.ctx || !dc2->dc.ctx->logger)
+		return;
+
+	/* An id is at most 8 digits plus a comma. */
+	for (i = 0; i < num_steps && len + 9 < sizeof(ids); i++) {
+		func = (unsigned int)steps[i].func;
+		if (len)
+			ids[len++] = ',';
+		for (shift = 28; shift > 0 && !(func >> shift); shift -= 4)
+			;
+		for (; shift >= 0; shift -= 4)
+			ids[len++] = hex[(func >> shift) & 0xf];
+	}
+	ids[len] = '\0';
+	DC_LOG_DEBUG("[DC2_BLS_TRACE] n=%u c=%u %s\n", num_steps,
+			(unsigned int)HWSS_BLOCK_SEQUENCE_FUNC_COUNT, ids);
+}
+
 enum dc2_bls_exec_result dc2_bls_execute(
 		struct dc2 *dc2,
 		struct block_sequence *steps,
@@ -900,6 +940,9 @@ enum dc2_bls_exec_result dc2_bls_execute(
 	if (!steps || num_steps > MAX_HWSS_BLOCK_SEQUENCE_SIZE)
 		return DC2_BLS_EXEC_ERROR;
 
+	if (dc2 && dc2->dc.debug.enable_bls_trace)
+		dc2_bls_trace(dc2, steps, num_steps);
+
 	for (i = 0; i < num_steps; i++)
 		if (!dc2_bls_step_supported(dc2, &steps[i]))
 			return DC2_BLS_EXEC_ERROR;
diff --git a/drivers/gpu/drm/amd/display/dc/dc.h b/drivers/gpu/drm/amd/display/dc/dc.h
index 36eece3b57bd..e30dd1072f31 100644
--- a/drivers/gpu/drm/amd/display/dc/dc.h
+++ b/drivers/gpu/drm/amd/display/dc/dc.h
@@ -1360,6 +1360,7 @@ struct dc_debug_options {
 	uint8_t utm_client_qc_profiles[4];
 	/* keep HW viewport unchanged by shrinking only recout for visual confirm */
 	bool visual_confirm_full_viewport;
+	bool enable_bls_trace;
 };
 
 
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
index fee32c125496..922b3c7a0fa5 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
@@ -1787,6 +1787,10 @@ union block_sequence_params {
 	struct pmfw_send_and_wait_params pmfw_send_and_wait_params;
 };
 
+/*
+ * Append only: dc2_bls_execute() logs these values by number, so never
+ * insert, reorder or remove an entry.
+ */
 enum block_sequence_func {
 	DMUB_SUBVP_PIPE_CONTROL_LOCK_FAST = 0, /* not used */
 	TG_LOCK,
-- 
2.53.0

