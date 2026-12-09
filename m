Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF39D606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aI/NO+3H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 548721125A2;
	Wed,  9 Dec 2026 19:10:07 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010023.outbound.protection.outlook.com [52.101.201.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3690D11259F
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:10:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UIbomOCbCCXZCI7w9iyz9mXgxkv0mOtMiF5cC95KhzYxK0xgvkj66GGz63sgaImypjw09BaFma9/3mrJKagy43vTb5V40+btVUMyUDBKoKxuKjpeuSpPsCB5QhPTqU9akMBDjFpfnmpzBFdG7sYbhCfssY7wS66tUfRVKvTrk/Le1QrBvdyRqKdIStvw8QTHRtfY3obdHwYQeA2Pos7N8hnn4yRrBVZlVR/79g+0AwHhQPpc/qRKx0Y6oHJxw3fecqgCiVoEd6/GzO5qNAC9Ue3wfYywsV1ysqYb2LYLKn+MuOc+nRjFeAElyIDvRobWD3I0O6EpbJUa47Xxr4VvOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dZ1eXR0vbZih3UgwrI7haB0SOY1tydK2gffV3sLh6DE=;
 b=oluuJ5F0hnWvVlLX2b2jdTenrb/QGBU+QiWUWIE1yHf5B5RMSvutcKyxbRwF5uck5lq/BlATHinp01vuo34yugvtewUKpildM53DabYLc6UuBRoryXfjUrrNoKCN8rHc2bl2nnbkaNymeOHLIzOxsuntaqJvhjtj7Q8OoYO8sUhJxYL1euQE3ukdcpZd/pcFWy602QjqzF6QyEMXD8ZMpe4ETLmmlARFnSBwPwMCpxmX7GdMBEgNmoRjLG221+9F5KkH1HJi9ja5bErpt85g1ak4rgYkRp5IYErZw2/NftKpayzXxCKbAGeuERs6M/0C/ZQKlBnXXUYVP1FCfrjyUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dZ1eXR0vbZih3UgwrI7haB0SOY1tydK2gffV3sLh6DE=;
 b=aI/NO+3HzRC+pQjlBhdoowHrZmCauHbN/Vk1D2VlhHjqbUYSPg6HTYPVffM5pHVl8OS9xSCdUar08NaXUnZ2lj7ffYbGcvEtvWQ+si2DWDpHGy+sHIJGl6gOT7nFXOBUximsggRJQ9Qn6W3yLJwdWa9gi3DoyZWQh2LpJ4IJcrg=
Received: from BYAPR05CA0041.namprd05.prod.outlook.com (2603:10b6:a03:c0::25)
 by CH3PR12MB7619.namprd12.prod.outlook.com (2603:10b6:610:14b::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:09:49 +0000
Received: from SJ1PEPF000026C4.namprd04.prod.outlook.com
 (2603:10b6:a03:c0:cafe::11) by BYAPR05CA0041.outlook.office365.com
 (2603:10b6:a03:c0::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Wed, 9
 Dec 2026 19:09:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF000026C4.mail.protection.outlook.com (10.167.244.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:09:47 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:31 -0600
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
Subject: [PATCH 28/52] drm/amd/display: Disallow P-state during probe
 measurement
Date: Wed, 9 Dec 2026 14:04:16 -0500
Message-ID: <20261209190716.1867917-29-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C4:EE_|CH3PR12MB7619:EE_
X-MS-Office365-Filtering-Correlation-Id: 65b1c2a5-a763-4d5d-68eb-08df5627fe04
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|30052699003|23010399003|376014|82310400026|1800799024|36860700016|11063799006|261009223027099003|18002099003|22082099003|261026140227099003|260925021311599003|260925022911599003|260925021911599003|261102123227099003|261026121527099003|261028144727099003|10067099003|261021123027099003|261021121427099003|56012099006|261022105027099003;
X-Microsoft-Antispam-Message-Info: xfjYkvv9AoGNq8AjGe1AVzZ6Z63RubegrhFp7GKxW4iTTM+CdDT29t5yQsD7S9H8xI/Ad+E4phyx6S1t1wMZ+5Ijtbvhjz7hlToibWFZcd8hQhBfZmJCFhNw48KAHs64mpyL2t6UFDxrb1ZX/n/lQ2V5zvuxgA2itvNOo4+N7ot18kM4mvpgDD9zoERwRqNP/FbzMEimtg0J6m8+keywKyxeq9G/w6HioUY2atHInQGXahILsVThozf2Ag4tiCXOsKrAevAWPwqESEX67F3TYMTpJizjmjiC3TukyGQZuRP6z3vCfA8ToJtVl4tHc1y2cS9R7IlhrxA8TBmJAL9iXufLSbPN/5FVZYnAiAV6/GnWkngVkdV/auMcwPgKarkuEQ3fkV/eWTNm3liUfgOsYslMyIuVJJq0Bldn+JSv4qzfZvEcEKEedLYNXOogcpz1WTd04rIxIBP3pHnryXkDhqQshBBj5kDPsoCPVU0iCj83/dIw0Kj7JYE7ZV9Xsa8BOSo47Hgw8bzTAKVwHm1lTJSwgxoBb9saW5dOdiYyI0GHO1SzIO3XSFw8uef9oKz0Wt6POhx7QHquNo8ib+TwZE+/2Ds1rJJcmhJuykQBwzoicjInoNSEWO7FR1Npfsy6VB6rs3i6TWSjd1NY69iAGyu5E3lt1z65Xp2Iq+LwvcfO4dV7KrnbaUfTu73WHXFSW5Cd0pHq3UYah8TmMFsitg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(30052699003)(23010399003)(376014)(82310400026)(1800799024)(36860700016)(11063799006)(261009223027099003)(18002099003)(22082099003)(261026140227099003)(260925021311599003)(260925022911599003)(260925021911599003)(261102123227099003)(261026121527099003)(261028144727099003)(10067099003)(261021123027099003)(261021121427099003)(56012099006)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: b4qg6kTSEtxnTnqaIwfM0PHqhL9njgKri+sRhzO02Kf6Ej8XSC+Kw4WJfm6yNkurcchlYTcfE3IupLsu8ka47+ScOnLCainKG+Gy6cQ/6dWAFe0sr+xsPnW62hWmungBSYg9DtONDb5DltNvYUB8IeycDu7nIyGLoiBdWz63GMjDVBpJDJn1fV3twCfhLOrwH07BV1XAIHCNYFju3xi6nd/0IzpVSr6iMszjStcfzOgaRpMbEPb5ya3oXuA40bbCOTSLYHZV53L8qpw/G5ohK1Xm8cEcpbN+/gAtNFbh9mBp5WpLZeeoeXSOFxC7sLcDksTQpCxFcQzAom921eqGSZ+3O+Is2IJ3sHrc5XDMH4fZJs2mCeOmtjIRiTNZwZ9ocFQ6XEqTDfBshM50nPQ/qbFr5V0a4tqdbfFTZjizsFrikk458b6I/Gigy/AvE3c2
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:09:47.3935 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 65b1c2a5-a763-4d5d-68eb-08df5627fe04
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7619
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
A P-state change inside a memory measurement skews the result.

[How]
Add a probe scope flag that forces the P-state allow off around a
one-shot measurement, before the counter starts, and releases the
force after the result is read. Reject the flag for polling probes
and for hubbubs that cannot force the P-state change control.

Cc: Alvin Lee <alvin.lee2@amd.com>
Signed-off-by: Wenjing Liu <wenjing.liu@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../gpu/drm/amd/display/dc/core/dc_resource.c | 18 +++++++++++--
 drivers/gpu/drm/amd/display/dc/dc_probe.h     |  4 +++
 .../amd/display/dc/hwss/dcn60/dcn60_hwseq.c   | 27 +++++++++++++++++++
 3 files changed, 47 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_resource.c b/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
index aa6d046ef62b..bea7d68f9cd6 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
@@ -4683,17 +4683,22 @@ enum dc_status resource_validate_probe_set(struct dc *dc,
 		const struct dc_probe_state *probe = &probes[i];
 		bool supports_polling = false;
 		bool supports_stream = false;
+		bool supports_disallow_pstate = false;
 
 		switch (probe->type) {
-		/* These global probes support a one-frame measurement and reset. */
+		/* This global probe supports a one-frame measurement and reset. */
+		case DC_PROBE_PREFETCH_DATA_SIZE:
+			break;
+		/* These also support a one-frame measurement with P-state disallowed. */
 		case DC_PROBE_PEAK_MEM_BW:
 		case DC_PROBE_PEAK_MEM_BW_STRESSED:
 		case DC_PROBE_MEM_LATENCY:
-		case DC_PROBE_PREFETCH_DATA_SIZE:
+			supports_disallow_pstate = true;
 			break;
 		/* Average bandwidth also supports a one-shot stream window. */
 		case DC_PROBE_AVG_MEM_BW:
 			supports_stream = true;
+			supports_disallow_pstate = true;
 			break;
 		/* The urgent counters additionally support polling, and a stream scope. */
 		case DC_PROBE_URGENT_ASSERTION_COUNT:
@@ -4709,6 +4714,15 @@ enum dc_status resource_validate_probe_set(struct dc *dc,
 				&& !(probe->scope.type == DC_PROBE_SCOPE_STREAM && supports_stream))
 			return DC_NOT_SUPPORTED;
 
+		/* Only a one-shot measurement ends, so only it has a point to allow P-state again. */
+		if (probe->scope.disallow_pstate
+				&& (!supports_disallow_pstate
+					|| probe->target_state != DC_PROBE_MEASURED
+					|| !dc->res_pool->hubbub
+					|| !dc->res_pool->hubbub->funcs
+					|| !dc->res_pool->hubbub->funcs->force_pstate_change_control))
+			return DC_NOT_SUPPORTED;
+
 		switch (probe->target_state) {
 		case DC_PROBE_NOT_MEASURING:
 			/* A release names the probe by its type only, so it has no stream. */
diff --git a/drivers/gpu/drm/amd/display/dc/dc_probe.h b/drivers/gpu/drm/amd/display/dc/dc_probe.h
index 4c5209223760..c24e8d2a5316 100644
--- a/drivers/gpu/drm/amd/display/dc/dc_probe.h
+++ b/drivers/gpu/drm/amd/display/dc/dc_probe.h
@@ -82,6 +82,9 @@ enum dc_probe_scope_type {
  *   wrap. Arming the counter takes a few lines. A window the position has
  *   already left when the counter is armed is missed, and its status is not
  *   valid, so a window needs to be longer than the arm latency.
+ * @disallow_pstate: disallow P-state while a one-shot probe measures. The memory
+ *   bandwidth and latency probes support it, on an ASIC whose hubbub can force
+ *   the P-state change control.
  *
  * The lines and the target state select what is measured:
  *
@@ -103,6 +106,7 @@ struct dc_probe_scope {
 			uint32_t end_line;
 		} stream;
 	} u;
+	bool disallow_pstate;
 };
 
 /**
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c
index 9bc2282d8689..0bc4e8a8aa40 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c
@@ -1019,6 +1019,25 @@ static struct timing_generator *dcn60_get_ref_tg_for_hubbub_probe(
 	return otg_pipe->stream_res.tg;
 }
 
+/**
+ * dcn60_add_probe_pstate_allow() - Force P-state off for a probe that disallows it, or release the force.
+ * @dc:        DC structure
+ * @probe:     Probe whose scope selects whether P-state is disallowed
+ * @seq_state: Sequence to append the step to
+ * @allow:     False forces P-state off, true releases the force
+ *
+ * The force is added before the waits for the measurement window, so it has taken effect when the counter starts.
+ */
+static void dcn60_add_probe_pstate_allow(
+		struct dc *dc,
+		const struct dc_probe_state *probe,
+		struct block_sequence_state *seq_state,
+		bool allow)
+{
+	if (probe->scope.disallow_pstate)
+		hwss_add_hubbub_force_pstate_change_control(seq_state, dc->res_pool->hubbub, !allow, false);
+}
+
 /**
  * dcn60_build_hubbub_window_sequence() - Build the BLS sequence for one probe window.
  * @dc:        DC structure
@@ -1070,12 +1089,14 @@ static void dcn60_build_hubbub_window_sequence(
 
 		status->valid = true;
 		hwss_add_hubbub_perfmon_reset(seq_state, hubbub);
+		dcn60_add_probe_pstate_allow(dc, probe, seq_state, false);
 		hwss_add_tg_wait_for_position(seq_state, ref_tg, start_line, 0, NULL);
 		hwss_add_hubbub_perfmon_start_in_order_bw(seq_state, hubbub);
 		hwss_add_tg_wait_for_position(seq_state, ref_tg, end_line, start_line,
 				&status->valid);
 		hwss_add_hubbub_perfmon_get_in_order_bw(seq_state, hubbub,
 				refclk_mhz, 0, &status->u.bandwidth_mbps, NULL);
+		dcn60_add_probe_pstate_allow(dc, probe, seq_state, true);
 		return;
 	}
 
@@ -1229,12 +1250,14 @@ static void dcn60_build_hubbub_perfmon_sequence(
 			}
 		}
 
+		dcn60_add_probe_pstate_allow(dc, probe, &seq_state, false);
 		hwss_add_tg_wait_for_state(&seq_state, ref_tg, CRTC_STATE_VACTIVE);
 		hwss_add_tg_wait_for_state(&seq_state, ref_tg, CRTC_STATE_VBLANK);
 		hwss_add_hubbub_perfmon_start_out_of_order_bw(&seq_state, hubbub);
 		hwss_add_tg_wait_for_state(&seq_state, ref_tg, CRTC_STATE_VACTIVE);
 		hwss_add_hubbub_perfmon_get_out_of_order_bw(&seq_state, hubbub,
 				refclk_mhz, &status->u.bandwidth_mbps, NULL);
+		dcn60_add_probe_pstate_allow(dc, probe, &seq_state, true);
 		return;
 
 	case DC_PROBE_AVG_MEM_BW:
@@ -1245,6 +1268,7 @@ static void dcn60_build_hubbub_perfmon_sequence(
 			return;
 
 		hwss_add_hubbub_perfmon_reset(&seq_state, hubbub);
+		dcn60_add_probe_pstate_allow(dc, probe, &seq_state, false);
 		hwss_add_tg_wait_for_state(&seq_state, ref_tg, CRTC_STATE_VACTIVE);
 		hwss_add_tg_wait_for_state(&seq_state, ref_tg, CRTC_STATE_VBLANK);
 		hwss_add_hubbub_perfmon_start_in_order_bw(&seq_state, hubbub);
@@ -1252,6 +1276,7 @@ static void dcn60_build_hubbub_perfmon_sequence(
 		hwss_add_tg_wait_for_state(&seq_state, ref_tg, CRTC_STATE_VBLANK);
 		hwss_add_hubbub_perfmon_get_in_order_bw(&seq_state, hubbub,
 				refclk_mhz, 0, &status->u.bandwidth_mbps, NULL);
+		dcn60_add_probe_pstate_allow(dc, probe, &seq_state, true);
 		return;
 
 	case DC_PROBE_MEM_LATENCY:
@@ -1260,6 +1285,7 @@ static void dcn60_build_hubbub_perfmon_sequence(
 			return;
 
 		hwss_add_hubbub_perfmon_reset(&seq_state, hubbub);
+		dcn60_add_probe_pstate_allow(dc, probe, &seq_state, false);
 		hwss_add_tg_wait_for_state(&seq_state, ref_tg, CRTC_STATE_VACTIVE);
 		hwss_add_tg_wait_for_state(&seq_state, ref_tg, CRTC_STATE_VBLANK);
 		hwss_add_hubbub_perfmon_start_memory_latencies(&seq_state, hubbub);
@@ -1267,6 +1293,7 @@ static void dcn60_build_hubbub_perfmon_sequence(
 		hwss_add_tg_wait_for_state(&seq_state, ref_tg, CRTC_STATE_VBLANK);
 		hwss_add_hubbub_perfmon_get_memory_latencies(&seq_state, hubbub,
 				refclk_mhz, &status->u.latency);
+		dcn60_add_probe_pstate_allow(dc, probe, &seq_state, true);
 		return;
 
 	case DC_PROBE_URGENT_ASSERTION_COUNT:
-- 
2.43.0

