Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 710F8606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vU4qLu69
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE98C1125AA;
	Wed,  9 Dec 2026 19:10:01 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012070.outbound.protection.outlook.com [52.101.48.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A14B1125A2
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:09:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lQN+pfLkaqWfylT5rl0D97T10AB6DvCqNkK7ZYhsauQo4L71g8lAEPH0wUJ76Gw5UOaFJ9TAUN2gIHs0q0IBvUOIXSCi9crYYUt95VVYf+D64oF01ig2F0ljT2HMsvtS8OyNhIP6R2YYQqHV/Zyic0H5uIHX5Uvng5VoJ/nz1d6whuszLWAkJAh6cLRa4CJ6BBhObSsR/kWR4NxWF55tjqAEzu87EmLay4Dh3CJfKkeUCtl8D/9EIX9bdKKNKJq4f1BDxPy3PamMj7e24Waf+fylqVHV0CQy5CMFTJ6RpaT6TUyLLr4oBh9MpLu9+VzubEwE4fgqtLL5T7eBL5MeDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uj0XPMI1WWx0pkTlYF9ZVLeQJLHSMcAAyygNuyVRM8w=;
 b=SA2vCp3uWdf14LZCMcaJk4ZrXXozpChpJL3cJfOoi47WEMkldNnh24AuYuR9UeYyptbTwJBc2hp3w8BczkS0FEb5ay92jxahTskCxnzapcleV1M1A44H9oNld2o6np3Ym4U7oquW2/Y8n+zVtd2yRIMtmcvmHwpI6uFPYpd+c+NlqeUPJF5qXF2+eBxm2hvnH/xOEraHC6abjgRMMhCHB+bLeMLHlOKB5XiRWyac/Q9DEPAscYSQ2OeyXvP13VOP2hMYOTayTnVMpzbUM9MNL8195ULC4nYerTXZgvK1ftOnS0dIifLZcyX5+syloq7fjB+BEZ+bc3GJgZNe1lhICA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uj0XPMI1WWx0pkTlYF9ZVLeQJLHSMcAAyygNuyVRM8w=;
 b=vU4qLu69C4DJPDbc1x0PkYEIKGzTs5MywuLfeshYvHPnKEx8NHH7+FyD5fH/l9RrJeeCNAU461Fl2/UBSPov9yxTMAJ29zZKMOhCt7EMtgwJdienXJBwZUxcntp+TjWR+yCduOsPOMNSQsghpsDeRntzwYOggUMUigQ07eBVF8c=
Received: from PH7P222CA0016.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:33a::7)
 by IA1PR12MB6020.namprd12.prod.outlook.com (2603:10b6:208:3d4::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:09:44 +0000
Received: from SJ5PEPF000001EF.namprd05.prod.outlook.com
 (2603:10b6:510:33a:cafe::7b) by PH7P222CA0016.outlook.office365.com
 (2603:10b6:510:33a::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:09:44 +0000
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
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:09:44 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:30 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:09:30 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Wenjing Liu <wenjing.liu@amd.com>, Alvin Lee
 <alvin.lee2@amd.com>
Subject: [PATCH 27/52] drm/amd/display: Pause memory latency counters in cstate
Date: Wed, 9 Dec 2026 14:04:15 -0500
Message-ID: <20261209190716.1867917-28-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EF:EE_|IA1PR12MB6020:EE_
X-MS-Office365-Filtering-Correlation-Id: 871c4642-cf9d-4c62-0c6d-08df5627fc0c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026140227099003|261022075727099003|261028144727099003|261022105027099003|261026121527099003|261021123027099003|261021121427099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: L1W6BjvSEMM9BIhzeOXcBh2MJnliLSmELx4UEDGsACV0V0fqG5pmpwC43crm6Vk2YRq406IASxA2KjhndZWeve6U/WAyjCIMJQZrJGRaT3ZghPAspVPk3sAhPw5G7WmqGwCsVXXHVYqpdDQeJjVXUQGclRE1AJ0BML/sGp6lS2DysbjgzJ6Yyckr5HNTsK+oIJ5dEEc8VpqX7cmoWDXOTE/xBHt+mxHV4uDLNmAPGDl3/3TagNBwqB8Nql/UwiGmGWkNH45v2mFPsfUtFEp7LVMKPzdVtQrhRH4k3qhHvUATJi1412W0FIqRT34OYkClxvp58l2ba0/7TEw8kR+qpjIRQ/nInNmJtpgCWXlb/7VWsQbGqb5PPAuSOtbn4OWSRe3Kwl9dv8Ai/SpBsLyI7HjvOl+SlUIpRm21izHSgHwaH7MwVhoPZEHjS/wAZ3ZmcuhViaAOcAU8uzltrLaZ5A6841Q/E41r5D6SU4sgNZFiNa6cP/+rIwGpOSw7sirncVTZFw3hZc4/9n6PWpLFyHhPjowIue9iXLu82Uwi1itdZVubn+Fpeiv8RcEzJH8KvIUF8dqsG603KL3Jyv+NhYZ2N/p+2gcBGLtLorDW7qVjTBUNvQxC8ytFLPPRB/+fFYizabLiLIziZXMJ/mb93IsGjZPJZXkT/zNPsBADnq7vOFBCwVYKJaIgPc1WtVxsvhJtudAOcgtN7jcalW7iEA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6hqR0vf0Fvw98zfQSQT0Amq3fAcR5vUNYLBPZ00R2PFW3aB6bR52ChrqkJqFhYyK6ZnM99HxSIABaSF3iQY1vesfjl5icWPMJq9An6PFP5ioVepkvKpD01tkqXgzcpUtTxcQMOV0WrVQ0KuJprc8OPL9TWVQWxa5H3MidrD6X9s4ysP34cpiNiGMTxiJ095uRS5T+8POlzm2n4ThQbMBkIwfZi+kTYo9J3FgO/Fy1l1Qlomwb7COp6JRn96EaVOUbx2+4DTSyxte4Et7E2pPxRzK7KhtH4MrirgcjSsXqdvXsa0y3scvDJAO7m2n3bH4E308ZAP8Dd1hbBOPHmcwiYkGnncF/DpY9YJQWaMtNdNm4cPM7G0VHrQtoPQ4LzXRNfJoADJSEo67pOSGkfjzQc0gRnisSZypAiqV7Wl7ln0CaKWGUexHz6iZUKbc2dgN
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:09:44.1265 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 871c4642-cf9d-4c62-0c6d-08df5627fc0c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6020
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

From: Wenjing Liu <wenjing.liu@amd.com>

[Why]
The average latency reads inaccurately when a measurement spans a
cstate blackout.

[How]
Use the request count for the average denominator and select the
request tracker event for the minimum and maximum latency, so the
counters pause during the blackout.

Cc: Alvin Lee <alvin.lee2@amd.com>
Signed-off-by: Wenjing Liu <wenjing.liu@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../display/dc/hubbub/dcn60/dcn60_hubbub.c    | 36 +++++++++----------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/hubbub/dcn60/dcn60_hubbub.c b/drivers/gpu/drm/amd/display/dc/hubbub/dcn60/dcn60_hubbub.c
index 4feeb8510373..27006d23896d 100644
--- a/drivers/gpu/drm/amd/display/dc/hubbub/dcn60/dcn60_hubbub.c
+++ b/drivers/gpu/drm/amd/display/dc/hubbub/dcn60/dcn60_hubbub.c
@@ -767,24 +767,24 @@ static void hubbub60_perfmon_reset(struct hubbub *hubbub)
  * Starts measuring memory latencies (maximum, minimum, and average) in
  * nanoseconds using performance counters.
  *
- * This function configures and enables performance monitoring counters 4, 5,
+ * This function configures and enables performance monitoring counters 0, 5,
  * 6, and 7 to track memory latency within the hubbub hardware block. The
  * function sets up:
  *
- * Counter 4: Counts the number of memory latency samples
+ * Counter 0: Counts the number of memory latency samples using event 78
  * (PERFCOUNTER_INC_MODE = 0x3 for positive edge counting)
  * Counter 5: Accumulates total latency cycles for average calculation
  * (PERFCOUNTER_INC_MODE = 0x2 for LSB level counting)
  * Counter 6: Tracks maximum latency values (PERFCOUNTER_COUNTED_VALUE_TYPE =
- * 0x1, event 74 for frame_window_refclk)
+ * 0x1, event 79 for request-tracker latency)
  * Counter 7: Tracks minimum latency values (PERFCOUNTER_COUNTED_VALUE_TYPE =
- * 0x2, event 74 for frame_window_refclk)
+ * 0x2, event 79 for request-tracker latency)
  *
  * Configuration details:
  * - Uses Data Fabric latency source (LATENCY_SOURCE_SEL = 0x2)
  * - Monitors all request types (UTM_FILTER_SEL = 0)
- * - Event 79 for memory latency monitoring (counters 4, 5)
- * - Event 74 for frame_window_refclk timing (counters 6, 7)
+ * - Event 78 for the memory latency sample count (counter 0)
+ * - Event 79 for memory latency monitoring (counters 5, 6, 7)
  * - Counters 6 and 7 use independent state mode with restart enabled
  * - All counters run on refclk cycles for consistent timing measurement
  *
@@ -804,10 +804,10 @@ static void hubbub60_perfmon_start_measuring_memory_latencies(
 			LATENCY_SOURCE_SEL, 0x2,
 			UTM_FILTER_SEL, 0);
 
-	/* program counter 4 to count until duration  */
+	/* program counter 0 to count memory latency samples */
 	REG_SET_8(DC_PERFMON5_PERFCOUNTER_CNTL, 0,
-			PERFCOUNTER_CNTL_SEL, 0x4,
-			PERFCOUNTER_EVENT_SEL, 79,
+			PERFCOUNTER_CNTL_SEL, 0x0,
+			PERFCOUNTER_EVENT_SEL, 78,
 			PERFCOUNTER_CVALUE_SEL, 0x0,
 			PERFCOUNTER_INC_MODE, 0x3,
 			PERFCOUNTER_HW_CNTL_SEL, 0x0,
@@ -815,7 +815,7 @@ static void hubbub60_perfmon_start_measuring_memory_latencies(
 			PERFCOUNTER_RESTART_EN, 0x0,
 			PERFCOUNTER_ACTIVE, 0x1);
 	REG_SET_4(DC_PERFMON5_PERFCOUNTER_CNTL2, 0,
-			PERFCOUNTER_CNTL2_SEL, 0x4,
+			PERFCOUNTER_CNTL2_SEL, 0x0,
 			PERFCOUNTER_COUNTED_VALUE_TYPE, 0x0,
 			PERFCOUNTER_HW_STOP1_SEL, 0x0,
 			PERFCOUNTER_HW_STOP2_SEL, 0x0);
@@ -839,7 +839,7 @@ static void hubbub60_perfmon_start_measuring_memory_latencies(
 	/* program counter 6 to measure max latency */
 	REG_SET_8(DC_PERFMON5_PERFCOUNTER_CNTL, 0,
 			PERFCOUNTER_CNTL_SEL, 0x6,
-			PERFCOUNTER_EVENT_SEL, 74,
+			PERFCOUNTER_EVENT_SEL, 79,
 			PERFCOUNTER_CVALUE_SEL, 0x0,
 			PERFCOUNTER_INC_MODE, 0x2,
 			PERFCOUNTER_HW_CNTL_SEL, 0x0,
@@ -855,7 +855,7 @@ static void hubbub60_perfmon_start_measuring_memory_latencies(
 	/* program counter 7 to measure min latency */
 	REG_SET_8(DC_PERFMON5_PERFCOUNTER_CNTL, 0,
 			PERFCOUNTER_CNTL_SEL, 0x7,
-			PERFCOUNTER_EVENT_SEL, 74,
+			PERFCOUNTER_EVENT_SEL, 79,
 			PERFCOUNTER_CVALUE_SEL, 0x0,
 			PERFCOUNTER_INC_MODE, 0x2,
 			PERFCOUNTER_HW_CNTL_SEL, 0x0,
@@ -913,15 +913,15 @@ static uint32_t hubbub60_perfmon_get_memory_latencies_ns(
 		uint32_t *avg_latency_ns)
 {
 	struct dcn20_hubbub *hubbub2 = TO_DCN20_HUBBUB(hubbub);
-	uint32_t count4 = 0, count5 = 0, count6 = 0, count7 = 0;
+	uint32_t count0 = 0, count5 = 0, count6 = 0, count7 = 0;
 	struct fixed31_32 temp;
 
 	ASSERT(refclk_mhz != 0);
 	if (refclk_mhz == 0)
 		return 0;
 
-	REG_SET(DC_PERFMON5_PERFMON_HI, 0, PERFMON_READ_SEL, 0x4);
-	REG_GET(DC_PERFMON5_PERFMON_LOW, PERFMON_LOW, &count4);
+	REG_SET(DC_PERFMON5_PERFMON_HI, 0, PERFMON_READ_SEL, 0x0);
+	REG_GET(DC_PERFMON5_PERFMON_LOW, PERFMON_LOW, &count0);
 
 	REG_SET(DC_PERFMON5_PERFMON_HI, 0, PERFMON_READ_SEL, 0x5);
 	REG_GET(DC_PERFMON5_PERFMON_LOW, PERFMON_LOW, &count5);
@@ -932,8 +932,8 @@ static uint32_t hubbub60_perfmon_get_memory_latencies_ns(
 	REG_SET(DC_PERFMON5_PERFMON_HI, 0, PERFMON_READ_SEL, 0x7);
 	REG_GET(DC_PERFMON5_PERFMON_LOW, PERFMON_LOW, &count7);
 
-	if (avg_latency_ns && count4) {
-		temp = dc_fixpt_from_fraction(count5, count4);
+	if (avg_latency_ns && count0) {
+		temp = dc_fixpt_from_fraction(count5, count0);
 		temp = dc_fixpt_div_int(temp, refclk_mhz);
 		*avg_latency_ns = dc_fixpt_ceil(dc_fixpt_mul_int(temp, 1000));
 	}
@@ -948,7 +948,7 @@ static uint32_t hubbub60_perfmon_get_memory_latencies_ns(
 		*min_latency_ns = dc_fixpt_ceil(dc_fixpt_mul_int(temp, 1000));
 	}
 
-	return count4;
+	return count0;
 }
 
 /**
-- 
2.43.0

