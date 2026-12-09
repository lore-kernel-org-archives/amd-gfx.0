Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D176606A325
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=u9yvEp+n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 744B11125AF;
	Wed,  9 Dec 2026 19:09:43 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010004.outbound.protection.outlook.com
 [40.93.198.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5CD1211259D
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:09:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NZvfC1HKvdW3aMBXeuof5sYxZJ4ifxhPMLXY8KpyHTxdHrlMG8SuJVOMTSTjuaby5L1X+BQQh7DDAd377GCw+93YhWlk0zJLCynqX11wEzm9d1na5w7FfezSbyjIxiWK+6/wXxe8ahTmgOUfBDCLK8q9iJZrbuG7WzN47imAvQd4hkp+FKPCCW+k4CzUHD/Gk01PBhmLthpwObu/uQMgtk5wlt5xnuex06kQcu/ubkaJmhab02v+NCdzG24P8v7ECgvkmJOFxtJ77UbySnai1Sfcv8fasw4tQFbRDYlphANg6DNozYqC95d9hPcw1SNE9sw1hhRazWGFtXHmlo/2zA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hrj+TZApx4N7OK4ZCGbCGoKAJjfZKFaq1ITD4snTDbk=;
 b=bTZ+O2Z7krwtAFUa/IYfj37HW5XQAe1jph0mfbzrWmb8V1obrnerXWJ6wZPje4PyGjvZkqk3lfuIes9GpVdDUF0Wvxe8w0AAOI3bxguINksVu8jXZRAeIjcIwU43+2WHKB41RhZorkigr/fdWH29PgBz1MlYhAhfcfiETZiCl0cC5aL50CaTwTGNUDG9+VBNZz0oKjnLwNjfV91ntQOKZLn6VC1tLTEvuPJUxYUhX47ThVY0wpHoBAcJV8SHjYfaUAJlyaKGGUoVEaXuXjdvwjeQGAdwZyvKIyygOJyGuz+d7iPOWk1E3qtsdNLD0Wm+cOYEPM+UulpoIZ/TPUy6+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hrj+TZApx4N7OK4ZCGbCGoKAJjfZKFaq1ITD4snTDbk=;
 b=u9yvEp+nQdgsm8SW9owiA+LkPQqKxzgZuhuOEskC/yFhQX2WIV0p9bgDEFMlcoUGSNk1YtuA3LUr75shcB8bvSbJxVQgKs0MP58534YWQwVp8o0o20Qk+0HVewYrLQUPFD3hifwWBFBdTJZJEt0uhlvKwsYB7IP9SldRg4h4aaM=
Received: from SJ0PR03CA0149.namprd03.prod.outlook.com (2603:10b6:a03:33c::34)
 by PH7PR12MB6636.namprd12.prod.outlook.com (2603:10b6:510:212::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:09:28 +0000
Received: from SJ5PEPF000001E9.namprd05.prod.outlook.com
 (2603:10b6:a03:33c:cafe::6) by SJ0PR03CA0149.outlook.office365.com
 (2603:10b6:a03:33c::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.10 via Frontend Transport; Wed, 9
 Dec 2026 19:09:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001E9.mail.protection.outlook.com (10.167.242.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:09:27 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:24 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:24 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:09:24 -0600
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
Subject: [PATCH 19/52] drm/amd/display: Support windowed average bandwidth
 probes
Date: Wed, 9 Dec 2026 14:04:07 -0500
Message-ID: <20261209190716.1867917-20-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001E9:EE_|PH7PR12MB6636:EE_
X-MS-Office365-Filtering-Correlation-Id: 379d1206-49ef-4494-a5fd-08df5627f26a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|82310400026|30052699003|1800799024|36860700016|11063799006|261021123027099003|261009223027099003|261021121427099003|18002099003|22082099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: sl0HI7MyNfISa+JZ/C4KLNVw5yqzRJ0TomiSsQfIs39mw7r5wFhKqdHDiGbEcCWxsqxR3dSItcjdhQCR0lRq3qcdrbJRoJXwSt9tbJTTFwBP3Jt90etI76xq7IU3CZHg6ISyFZqCr1rwhlSCR7W4NOd8RvFNLkqON//XyWfV7IntI+t5QRQyJibSgkAr5C3GHkFHXuNmVc9C271SJ5gK8TmpzAefTzVSiCie8RDs5RBiDjIxxShZ4tzcKJwEvecJjHQEaodnIHrEjQc6mH4uV0lMAefSucUeGn+wP0WxU57mtzuAmBxZoZ6++d3Vo9UMDVpqmgGQPlhM079ZNC8/lF5yC3uEcR2HrD0y7vcQGQ1npW1FIrcfyAIrf5Qeq1OA5xAFAlpP7ePf0+PqugYvSD/V+YYtVO0o1tQD0LS66f0nB4bYYbAhxN0QDmsBjseoydTlu1DjzjdhBHWO14rQeapveSiP5jA3T6+HDhWYRm2AfoH3cjFjAs1vRLH/gWlnuwWL4RGOKeSRgrqn/sjuerX+FayR4xom8bHZd6vdpW5fX1XfcN7rCuP0W3oEcwRpJh+byYizKsDVxcx1duQOm3DEry9FDESdE/CMaEFWI1V8fKCstURz1ecg03e6Z9xBjUDaahNg5MBe88vWZtXvcyrx46jsnAx1S2+SMlZlQZLJtzYKpYaf3fdRBUOmpxFTsyoEF3Q5IM0jsvelSN/M9A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(82310400026)(30052699003)(1800799024)(36860700016)(11063799006)(261021123027099003)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: YVcYEDyeyBLp1r4qAKnJMIQrTjUI9/a+08BW4Wtgew8CNhPQEGoKxK48VjG21GxKbh36ANzBmgjEdkqd07xeZ9vOKG2LOvhgQJXBos/1u6cBHARVLOcAVS4t5Au8Ecz7clbZPwm1YijzxVUs7xhtu6BDqo7OyJWzuN70VDoMHOOSv946q9i39QI6g9JGYCuD7mCDC1E4DogVQP/pXbQbZZBrL9oo9A9Uxbp2KD/EJoqYpy+x8Z0yjc0EXsotIgM0h0qIQvAtu9JNNcIoo09JJOkDgdzSL3VLWqNmLFE/A0Xo5S0w2C3vDi8E0Kkk9yPkC6cZ7634ESh4DCZPe5YnFw05okkPSx08b3pnFkmXlYf0o6dljWqtwkpNWlHy3+LdqYWVV+2yJ+0zzvNa4N45/pwRNkDmBIJc8D4PMmGfrjGk4agToAVP0eodMXu19C5l
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:09:27.9561 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 379d1206-49ef-4494-a5fd-08df5627f26a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001E9.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6636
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,URG_BIZ,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wenjing Liu <wenjing.liu@amd.com>

[Why]
Full-frame averages include vertical blanking and understate active
scanout bandwidth.

[How]
Allow one-shot average bandwidth probes to select a stream line
window and retain both window validity and nonzero result checks.

Cc: Alvin Lee <alvin.lee2@amd.com>
Signed-off-by: Wenjing Liu <wenjing.liu@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../gpu/drm/amd/display/dc/core/dc_resource.c |  5 +++-
 drivers/gpu/drm/amd/display/dc/dc_probe.h     |  5 ++++
 .../amd/display/dc/hwss/dcn60/dcn60_hwseq.c   | 26 +++++++++++++++----
 3 files changed, 30 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_resource.c b/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
index cb537aa90ad5..aa6d046ef62b 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
@@ -4688,10 +4688,13 @@ enum dc_status resource_validate_probe_set(struct dc *dc,
 		/* These global probes support a one-frame measurement and reset. */
 		case DC_PROBE_PEAK_MEM_BW:
 		case DC_PROBE_PEAK_MEM_BW_STRESSED:
-		case DC_PROBE_AVG_MEM_BW:
 		case DC_PROBE_MEM_LATENCY:
 		case DC_PROBE_PREFETCH_DATA_SIZE:
 			break;
+		/* Average bandwidth also supports a one-shot stream window. */
+		case DC_PROBE_AVG_MEM_BW:
+			supports_stream = true;
+			break;
 		/* The urgent counters additionally support polling, and a stream scope. */
 		case DC_PROBE_URGENT_ASSERTION_COUNT:
 		case DC_PROBE_URGENT_REQUEST_COUNT:
diff --git a/drivers/gpu/drm/amd/display/dc/dc_probe.h b/drivers/gpu/drm/amd/display/dc/dc_probe.h
index 14ecb871c3d0..4c5209223760 100644
--- a/drivers/gpu/drm/amd/display/dc/dc_probe.h
+++ b/drivers/gpu/drm/amd/display/dc/dc_probe.h
@@ -13,6 +13,11 @@
  * Each value names a measurable quantity as an abstraction. DC resolves it to
  * whatever HW measurement block fulfills it. DM never selects the HW block.
  *
+ * DC_PROBE_AVG_MEM_BW supports a one-shot stream window with
+ * DC_PROBE_SCOPE_STREAM, allowing DM to exclude vblank from the average.
+ * The stream selects the timing window, while bandwidth covers the memory
+ * subsystem. Without a window, the average covers one whole frame.
+ *
  * DC_PROBE_URGENT_ASSERTION_COUNT and DC_PROBE_URGENT_REQUEST_COUNT are
  * measured continuously with DC_PROBE_MEASURING, or as a one shot with
  * DC_PROBE_MEASURED, which can be scoped to one frame or to a window of one
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c
index a0367632d01a..9bc2282d8689 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c
@@ -1020,10 +1020,10 @@ static struct timing_generator *dcn60_get_ref_tg_for_hubbub_probe(
 }
 
 /**
- * dcn60_build_urgent_window_sequence - Build the BLS sequence for one urgent window.
+ * dcn60_build_hubbub_window_sequence() - Build the BLS sequence for one probe window.
  * @dc:        DC structure
  * @context:   Committed dc state to resolve streams from
- * @probe:     Urgent probe state scoped to a window of a stream
+ * @probe:     Probe state scoped to a window of a stream
  * @status:    Result sink for the sequence
  * @seq_state: Sequence to append steps to
  *
@@ -1038,7 +1038,7 @@ static struct timing_generator *dcn60_get_ref_tg_for_hubbub_probe(
  * sampled once after the counter has been read, so the sample does not disturb the
  * window. No steps are added when prerequisites are not met.
  */
-static void dcn60_build_urgent_window_sequence(
+static void dcn60_build_hubbub_window_sequence(
 		struct dc *dc,
 		struct dc_state *context,
 		const struct dc_probe_state *probe,
@@ -1063,6 +1063,22 @@ static void dcn60_build_urgent_window_sequence(
 	if (!start_line)
 		start_line = otg_pipe->stream->timing.v_total - otg_pipe->stream->timing.v_front_porch;
 
+	if (probe->type == DC_PROBE_AVG_MEM_BW) {
+		if (!hubbub->funcs->perfmon.start_measuring_in_order_bandwidth
+				|| !hubbub->funcs->perfmon.get_in_order_bandwidth_mbps)
+			return;
+
+		status->valid = true;
+		hwss_add_hubbub_perfmon_reset(seq_state, hubbub);
+		hwss_add_tg_wait_for_position(seq_state, ref_tg, start_line, 0, NULL);
+		hwss_add_hubbub_perfmon_start_in_order_bw(seq_state, hubbub);
+		hwss_add_tg_wait_for_position(seq_state, ref_tg, end_line, start_line,
+				&status->valid);
+		hwss_add_hubbub_perfmon_get_in_order_bw(seq_state, hubbub,
+				refclk_mhz, 0, &status->u.bandwidth_mbps, NULL);
+		return;
+	}
+
 	if (probe->type == DC_PROBE_URGENT_REQUEST_COUNT) {
 		if (!hubbub->funcs->perfmon.start_measuring_urgent_request_count ||
 				!hubbub->funcs->perfmon.get_urgent_request_count)
@@ -1136,7 +1152,7 @@ static void dcn60_build_hubbub_perfmon_sequence(
 	}
 
 	if (dc_probe_scope_is_windowed(&probe->scope)) {
-		dcn60_build_urgent_window_sequence(dc, context, probe, status, &seq_state);
+		dcn60_build_hubbub_window_sequence(dc, context, probe, status, &seq_state);
 		return;
 	}
 
@@ -1381,7 +1397,7 @@ static void dcn60_update_probe_status(
 
 	/* A window is valid only if its sequence was built and the end line was not missed. */
 	if (probe->target_state == DC_PROBE_MEASURED && dc_probe_scope_is_windowed(&probe->scope))
-		status->valid = result.valid;
+		status->valid = status->valid && result.valid;
 }
 
 /**
-- 
2.43.0

