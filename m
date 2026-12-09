Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67FA1606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=16iZurS5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0B5C1125A7;
	Wed,  9 Dec 2026 19:10:02 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012060.outbound.protection.outlook.com [52.101.53.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C241411259E
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:09:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bzcNs/sSkukdyKpEvh0c0Oqejo0I/60fWn/r1HkXNVlRxAShR7BIAJ4tWNsDLBZBjLUKVUA9DlYR8UP1BpMACSP2fnVUpetQzmi632dtgYQW+688a9E49+1da1SMUYIIQiP8akyeAfrk+gp1Oi7EpCOP7L/kMiloZB+RctXBlZ057U9lKyHhnuFNFUn5I6yK4dGne3YPJ4EZ0D28vVPFeYaM27eF9Er7f7lSkKkdahu8sEEkRctG/wQj8yucT9LBtyRSPtBGDKDVgwabu5blxkrPy+6lHjPXVucdL3HzrkOHMkl0UP5rD4NUduq/SgvBMR/RhNJwNoc6yI71htcTEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wIeCOlp7pvcwahVQ/Jg4Ud2fsFn/spqgrSCDgULiNFI=;
 b=Sq3XdS3KtspvPJcrJtgKGXkL8h1F/YP8r8BaQg6ts6zK2twhv7zcWW+2mSwkGwGq4h1vqFLZ9G7uLcPiveFm3PAJGl5pdKJ52QllRVBudYrSDDcXshT8tY/mDGn1BI+P4nxcvUPM2v47ppDOa1oMaOvMV87E2nq8tNdY1p7gs2bCdY142zxvhBglG4XCqe9GGwyQRRkudDSDRFHRTWufTsZQgUaUNi4IXcH3PLZcIXXZOG6NDrF1FS6Ucw7yTVsp0PLuBY8hAr8NmCeITCac9sudqqEg+UkdLY0YvTJVPwkvgOwrU5Q/R3h3grMaIHalSr2AcwQMmd+UBT76+EERsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wIeCOlp7pvcwahVQ/Jg4Ud2fsFn/spqgrSCDgULiNFI=;
 b=16iZurS5ZSjaLlRcUpxZB1yDCBiTCVGZpdsKH7fFD5uHP7UCpy4BqRYoUp8awQFY8+T79FyT4ipsNEZmPwK9QiL0WTX2WmZNMhWpTdRwUfg3OhjoWMBZtoK6396aRiE2wzO1IUoeRnUrMLy/X9DOEg8jAsqfbUcYvR4nZqZoVj4=
Received: from BYAPR05CA0056.namprd05.prod.outlook.com (2603:10b6:a03:c0::24)
 by MW5PR12MB5682.namprd12.prod.outlook.com (2603:10b6:303:19f::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 19:09:48 +0000
Received: from SJ1PEPF000026C4.namprd04.prod.outlook.com
 (2603:10b6:a03:c0:cafe::9) by BYAPR05CA0056.outlook.office365.com
 (2603:10b6:a03:c0::24) with Microsoft SMTP Server (version=TLS1_3,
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
 2026 13:09:32 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:09:31 -0600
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
Subject: [PATCH 29/52] drm/amd/display: Require a stream scope for one-shot
 probes
Date: Wed, 9 Dec 2026 14:04:17 -0500
Message-ID: <20261209190716.1867917-30-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C4:EE_|MW5PR12MB5682:EE_
X-MS-Office365-Filtering-Correlation-Id: 00dd0015-2f7c-4d32-8dc9-08df5627fe2f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|376014|1800799024|23010399003|18002099003|22082099003|10067099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|11063799006|56012099006|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: qtoY6Uky0ZfELKZfFdtzLpx/X8gsJ+CNqXXS4drGB22wfSywYeeIWPCjau+IegCov71KofecOrXo9Ah+3jUwzekq9alVbV4acUCqaKOHqWhKX1B2xGiaZzzi7rUv8lyT76D82d3yqAfWHNP8zuoSthlkdJbTd+/ZD6KghGtcf0EfEqiqyYx6o36vpHSo8NNoMLhiYPJPM2EiI0Q9eXAzKwM+E6URouz1KGrAaeeBGi4jkR0m2KwBAlrc+gXzy2TzOwcMa6+aMBxnCOxG0w91Ew7sFhggh1IfHN+DNHfhPVFt4mQtmRPaTcHLHqDzEltl86qLs2DLsDPRhNZ48NiNUpRp7RsDx2vLoamisnQX3PtFBEB2y7xkRB0sBWLVxCio0BOaLdkdmnHRUUdN9iXWS0voTQlWdZ6WuPFqXAp5fmv22Kv1pr05FVONKwTa4TlNq34rlWYfK65zvHT5LUbEds5nNnhkETZjkf3+8PyAI1qryfegjSUx+3MO/al1zWaODhehIxwvRN/tx35EtCtNIfOM3S2bYcYTrcujC6/agBSDclJy+5GAn/OMULYfmRS4oFTG4mHXLiOTtmEgNZ1I/nTz0Jp9QuUBK6d9ScIfSTcTHiGoLoYeJmfGGK2Ue4ZpJYgd8ClFtF9Cl+jE7mWm2UetSiPbjL3dKg8qc1pPTl2MFSgj/rXCihCBbLqYoBkbwACQvlllSIPR1aHTJNgS7A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(376014)(1800799024)(23010399003)(18002099003)(22082099003)(10067099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(11063799006)(56012099006)(261028144727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 2BzBbts9gLP3gL/zh5ZVlYyFHGtMjVuQgDgKap61wtcR5utWoRqJ2omp2HF66hJpAx/+uDXLVI4bfd1Xn5csCSxBVb5RYj8VOIwnORmQJPWGwP0/TlZ/9OFuwbyKDTt7hbIay+fZo8GBvg/H4tnFkO1zrTfrZbSHefvTs1C6nlxQ3J2kXLJz8EDeWyaGExT5BS8qjCJ7pYZAAtbiv32LuYxPBQwmP8jO5nAiRLgiC55NqrHdgputv+khWz5wjN6nDDWHnc+YviFJ8/Gf6gqL+XucUS+2XvvRxMZSId16WL89RHI4OU9pvz0D32C53hqUTU+3ATPbc1Pd7j9Vmneptb67ViTgbq1qCdCtie2VUqQJN5gpN/4aTijNj7WL0gubEg+TsEUR1csjf8w0Et2NcuYMKSdaK1z7BOYW8oGcLun9148XCdbkhmHDuUfeAMc6
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:09:47.7125 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 00dd0015-2f7c-4d32-8dc9-08df5627fe2f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR12MB5682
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
	SPF_PASS,T_PDS_OTHER_BAD_TLD,URG_BIZ,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wenjing Liu <wenjing.liu@amd.com>

[Why]
A one-shot probe measured against the first stream instead of the
selected one.

[How]
Reject a one-shot (DC_PROBE_MEASURED) probe unless it has a
DC_PROBE_SCOPE_STREAM scope, so a global probe scope is left only
for polling and release. Accept only global and stream scopes, and
check per probe type whether a windowed stream scope is supported.
Update the scope kernel-doc and the reference OTG comment to match.

Cc: Alvin Lee <alvin.lee2@amd.com>
Signed-off-by: Wenjing Liu <wenjing.liu@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../gpu/drm/amd/display/dc/core/dc_resource.c | 19 ++++++++++++-------
 drivers/gpu/drm/amd/display/dc/dc_probe.h     |  6 ++++--
 .../amd/display/dc/hwss/dcn60/dcn60_hwseq.c   |  6 +++---
 3 files changed, 19 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_resource.c b/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
index bea7d68f9cd6..4fda2626559f 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
@@ -4682,11 +4682,11 @@ enum dc_status resource_validate_probe_set(struct dc *dc,
 	for (i = 0; i < probe_count; i++) {
 		const struct dc_probe_state *probe = &probes[i];
 		bool supports_polling = false;
-		bool supports_stream = false;
+		bool supports_window = false;
 		bool supports_disallow_pstate = false;
 
 		switch (probe->type) {
-		/* This global probe supports a one-frame measurement and reset. */
+		/* This probe supports a one-frame measurement and reset. */
 		case DC_PROBE_PREFETCH_DATA_SIZE:
 			break;
 		/* These also support a one-frame measurement with P-state disallowed. */
@@ -4697,21 +4697,23 @@ enum dc_status resource_validate_probe_set(struct dc *dc,
 			break;
 		/* Average bandwidth also supports a one-shot stream window. */
 		case DC_PROBE_AVG_MEM_BW:
-			supports_stream = true;
+			supports_window = true;
 			supports_disallow_pstate = true;
 			break;
-		/* The urgent counters additionally support polling, and a stream scope. */
+		/* The urgent counters additionally support polling, and a stream window. */
 		case DC_PROBE_URGENT_ASSERTION_COUNT:
 		case DC_PROBE_URGENT_REQUEST_COUNT:
 			supports_polling = true;
-			supports_stream = true;
+			supports_window = true;
 			break;
 		default:
 			return DC_NOT_SUPPORTED;
 		}
 
-		if (probe->scope.type != DC_PROBE_SCOPE_GLOBAL
-				&& !(probe->scope.type == DC_PROBE_SCOPE_STREAM && supports_stream))
+		if (probe->scope.type != DC_PROBE_SCOPE_GLOBAL && probe->scope.type != DC_PROBE_SCOPE_STREAM)
+			return DC_NOT_SUPPORTED;
+
+		if (dc_probe_scope_is_windowed(&probe->scope) && !supports_window)
 			return DC_NOT_SUPPORTED;
 
 		/* Only a one-shot measurement ends, so only it has a point to allow P-state again. */
@@ -4735,6 +4737,9 @@ enum dc_status resource_validate_probe_set(struct dc *dc,
 				return DC_NOT_SUPPORTED;
 			break;
 		case DC_PROBE_MEASURED:
+			/* A one-shot measurement is timed by the frame edges of a stream. */
+			if (probe->scope.type != DC_PROBE_SCOPE_STREAM)
+				return DC_NOT_SUPPORTED;
 			/* A window must end on a line. Without lines, one whole frame is measured. */
 			if (dc_probe_scope_is_windowed(&probe->scope) && probe->scope.u.stream.end_line == 0)
 				return DC_NOT_SUPPORTED;
diff --git a/drivers/gpu/drm/amd/display/dc/dc_probe.h b/drivers/gpu/drm/amd/display/dc/dc_probe.h
index c24e8d2a5316..739d2e7be93b 100644
--- a/drivers/gpu/drm/amd/display/dc/dc_probe.h
+++ b/drivers/gpu/drm/amd/display/dc/dc_probe.h
@@ -56,9 +56,11 @@ enum dc_probe_target_state {
 
 /**
  * enum dc_probe_scope_type - What the probe is scoped to.
- * @DC_PROBE_SCOPE_GLOBAL: whole memory subsystem, no stream/plane selector.
+ * @DC_PROBE_SCOPE_GLOBAL: whole memory subsystem, no stream/plane selector. It
+ *   is only valid for a continuous measurement and for a release.
  * @DC_PROBE_SCOPE_STREAM: lines of one stream, selected by u.stream of
- *   struct dc_probe_scope.
+ *   struct dc_probe_scope. A one-shot measurement needs it, because the frame
+ *   edges of the stream time the measurement.
  *
  * Per-stream/plane scoping must select targets by stable id, not object
  * pointer — dc_state copy semantics would dangle a raw pointer when the
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c
index 0bc4e8a8aa40..6ef513d0d36f 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c
@@ -995,9 +995,9 @@ static struct pipe_ctx *dcn60_get_otg_master_pipe(
  * @context: committed dc state to resolve streams from
  * @probe:   probe to resolve the OTG master for
  *
- * All probe types gate their measurement window to frame edges of the OTG
- * master of the probe's stream, or of stream 0 when the probe has no stream.
- * Returns NULL when that stream is not active.
+ * A one-shot probe gates its measurement window to frame edges of the OTG
+ * master of the probe's stream. A continuous probe has no stream and uses
+ * stream 0. Returns NULL when that stream is not active.
  */
 static struct timing_generator *dcn60_get_ref_tg_for_hubbub_probe(
 		struct dc_state *context,
-- 
2.43.0

