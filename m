Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC7CF606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 22:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RRyPEeOr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4813010E0B9;
	Mon, 14 Dec 2026 22:53:07 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012065.outbound.protection.outlook.com [40.107.209.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6290B10E0B9
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 22:53:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ATWV9Q8XUetOw1ht0VTnpl4g8IUKeg6wvEBqP1B8JODbNFUmwmHBEISxL3bGw78zHzmxo4UoYjKUSy1pw9SyG1Va1XfSI8ivw5h1NqEWgyzm3XUSo26F+QumQftYc0DlC/JWDUi25tYcj6JvN2dKjR+V6RkvfNMf/2Fw+rcauHB4y9P1OYnvgBh1rJ7lkaf/xfdqAXBlLdzaQl+ML+ePhJfG2Mvkb56G/sJgZrfI4iPhndosoTvW84Vfp6Xcdt5wZzJxn4q2/KK2g+JHnz291GF58MayNAQaq39btKvbD71Ef3m/JWE0v/5r4Rrbyq+XgOQ5oPb2YHqf9fUdYJGQZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LtTCRb2lvJBhzFckL5cRIIZ7gWtDEmMmy9HJWk6nWwY=;
 b=hXLDAiqI6Ek8gYmDctY6ZSQN67unyCZmUaynBKcpTWYQNrrnlfC6NjuWiWlqnh1iev+h5pvcvusc5/a+KtdbbLvHqyqW8o5AxwD9GshHu+fUY0tGi/Bbi3tKIoiYd9oacv3Xopry/fVUh5fndiBW6ZktinfDm0cxRSnSpCqvJGeJsXkzwNQBWt5gKsfMjwaAMpR2wPqQ4zMayd76bQ65mq9lo4Unj6J1BE7hpp3ske3Mxz5VbsoskTxpA4nvh8f5rHrutgbLokEfyk5vNJzBAUtXibY1HXDrT14u8Yn2Zub64QVoiYBEH96whpIfnr3xMExeqz5tGNW/iVixDTQ8sw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LtTCRb2lvJBhzFckL5cRIIZ7gWtDEmMmy9HJWk6nWwY=;
 b=RRyPEeOrjp1gFqHiYUTCzfbhlZFx/5tbzXjluOva7yz5aXJa3DW0BFGbW7PjJvjOE6GY8P27Y3XF8yYEgCU3TWBXtrYNhYVBAyZzAoJXUywYZKyACMr6qfQMppiXIyS43MCa1rP9RuqpokOfgA5srptLK/CYC9HFWZtYFoStlXE=
Received: from MW4PR04CA0288.namprd04.prod.outlook.com (2603:10b6:303:89::23)
 by CY8PR12MB7515.namprd12.prod.outlook.com (2603:10b6:930:93::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Mon, 14 Dec
 2026 22:52:53 +0000
Received: from CO1PEPF00018862.namprd02.prod.outlook.com
 (2603:10b6:303:89:cafe::5e) by MW4PR04CA0288.outlook.office365.com
 (2603:10b6:303:89::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 22:52:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CO1PEPF00018862.mail.protection.outlook.com (10.167.249.251) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 22:52:52 +0000
Received: from kylin.lan (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 16:52:51 -0600
From: Alex Hung <alex.hung@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <alexander.deucher@amd.com>,
 <Haoming.Qi@amd.com>, <alex.hung@amd.com>, <harry.wentland@amd.com>,
 <sunpeng.li@amd.com>
CC: Alex Huang <Alex.Huang2@amd.com>, Mario Limonciello <superm1@kernel.org>
Subject: [PATCH] Revert "drm/amd/display: Clean up FreeSync capability
 detection"
Date: Mon, 14 Dec 2026 16:51:48 -0600
Message-ID: <20261214225148.554179-1-alex.hung@amd.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018862:EE_|CY8PR12MB7515:EE_
X-MS-Office365-Filtering-Correlation-Id: d172b671-0dbd-4f98-7715-08df5a34fc79
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|18002099003|10067099003|261021123027099003|261021121427099003|261026121527099003|261102123227099003|261022075727099003|261009223027099003|11063799006|5023799004|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: NTY0q67l2zU4LgWBzIFd3jIjt3sTy7dEqbRhm4xthWjwGYyQCQrr2jYen1DBXXjjSMGi7GhCIE7AWdyieM6KvePFZGs7sTeuZRtO1KLkUgO5KipViJhBRRZhXaHvvWFPfHNtOIYtzQQrTKpl1CST/En3xeoZyzkmUK+buK4sk4T+my75fb757PXRU5WwS4llCgfnUPi5RexOO6raw0rM7KhJa9Hwzu5tOTGilnhQOJ7U+G6W5u/UsJQD1V+7WF4Va6SA6WgpPR+KRo+JjGdny7GVtdLOapSuU7/XVN8l7eHTrHAme8CxNCFpI2Ha9SToj1/GgOGROlCCSz6f5BB+tWM9u93i54hrCiwZPn+qMmCiO1dyuxjPad55nj/s16++eS+CRsvC5RkBd2vXqv3gfNLG9xsdZ3ZxYAIO3Vq+XYrj3agRYOl5cUIpmnSz54ayKWyqwsi9NwnGsfAnbxazaXJKXSoC0xKm315LSveaFpLgMoo6pOiKaO33N7qIPrhUN94IHvLTEiGB282XqXJbT7NP5tvMgci7xk71KTjoF5M1+z7kURKinJlfBAeB3ghq0GjANE7Wl9W65Y/zkOoL84M+8B8jHz1jp9uSmeKWH73CO42vOipGI8FFVHAb+PG5FAJa+yUXnurGDp2DFAVVUT+r4rjh9jyEHMF9SdE6DYEsgKI4EdhknTihsA4AdjtuLauuOIM4L+JedtR9h/6puQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261022075727099003)(261009223027099003)(11063799006)(5023799004)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: vqA3pqnnSOLollPWtap/1fMwc8jcqLv5TcO0P7yjvL/WhhiTd+1QwZzIAp8ocaR0XYCOr3aQVeROuLd3raXjswXuDRw8aAYTcHaVv/xNnBjdeuf02ai1aXnwtriWvMA+pDPIY4ClR9BIt47Tt3dlNYSm4jaD6hmsAc/0GZx55Co1Q9ds8wFXyQmA+M19syKYuHeZDZTw6LBs4LZ6+1CzaqzESi2AaGasXC5gYqxSGrMIxpjNc04nhS5E+fYhLFlnPkg2snQt9mrS8HHcKOzxX+hTK0ZX/dDoA/HCmuX1JrL80/O7x9WJ7FZAjl5Y0OD2ejEVW0lS83nLobCtKFqtNacvFOSmLZwQtAP2dLI/eo3HriVS6VGFP6Biy/OBtQXSsV2hHRV0MYTdDOj60MxTKIzOlnUW5h+lc9M+XHe5yHn0VAiDtczecy5bc1ciXfIa
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 22:52:52.9334 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d172b671-0dbd-4f98-7715-08df5a34fc79
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CO1PEPF00018862.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7515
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This reverts commit ee28f3446dde3049c23ff647fcdab2f9c4944876.

Pulling get_amd_vsdb() and applying the AMD VSDB refresh range globally
in amdgpu_dm_update_freesync_caps() introduces several regressions:

- DP and eDP sinks report the AMD VSDB refresh range instead of the
  base EDID Display Range Limits, breaking
  igt@amdgpu/amd_vrr_range@freesync-parsing when the ranges differ.
- Sinks with an AMD VSDB where freesync_supported is false skip the
  monitor_range fallback, leaving min_vfreq/max_vfreq zero or stale.
- DP sinks without allow_invalid_MSA_timing_param still populate
  min_vfreq/max_vfreq.
- The PCON path applies the VSDB range even when amd_vsdb_version is 0.

Revert to per-signal AMD VSDB lookup and refresh rate range handling.

Fixes: ee28f3446dde ("drm/amd/display: Clean up FreeSync capability detection")
Cc: Alex Huang <Alex.Huang2@amd.com>
Cc: Mario Limonciello <superm1@kernel.org>
Signed-off-by: Alex Hung <alex.hung@amd.com>
---
 .../display/amdgpu_dm/amdgpu_dm_connector.c   | 198 ++++++++++--------
 1 file changed, 109 insertions(+), 89 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index 7385c146f1fb..afe84c6d0927 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -3861,7 +3861,7 @@ static bool amdgpu_dm_apply_hdmi_vrr_override(struct drm_connector *connector,
 void amdgpu_dm_update_freesync_caps(struct drm_connector *connector,
 				    const struct drm_edid *drm_edid, bool do_mccs)
 {
-	bool has_vsdb = 0;
+	bool has_vsdb = false;
 	struct amdgpu_dm_connector *amdgpu_dm_connector =
 			to_amdgpu_dm_connector(connector);
 	struct dm_connector_state *dm_con_state = NULL;
@@ -3922,32 +3922,24 @@ void amdgpu_dm_update_freesync_caps(struct drm_connector *connector,
 	     connector->display_info.monitor_range.max_vfreq == 0))
 		parse_edid_displayid_vrr(connector, edid);
 
-	has_vsdb = get_amd_vsdb(amdgpu_dm_connector, &vsdb_info) != 0;
-	amdgpu_dm_connector->vsdb_info = vsdb_info;
-
-	if (has_vsdb) {
-		/* copy refresh rate info as long as VSDB advertises FreeSync */
-		if (vsdb_info.freesync_supported) {
-			amdgpu_dm_connector->min_vfreq = vsdb_info.min_refresh_rate_hz;
-			amdgpu_dm_connector->max_vfreq = vsdb_info.max_refresh_rate_hz;
-
-			connector->display_info.monitor_range.min_vfreq =
-				vsdb_info.min_refresh_rate_hz;
-			connector->display_info.monitor_range.max_vfreq =
-				vsdb_info.max_refresh_rate_hz;
-		}
-	} else {
-		/* fall back to the base EDID range when there is no VSDB */
-		amdgpu_dm_connector->min_vfreq = connector->display_info.monitor_range.min_vfreq;
-		amdgpu_dm_connector->max_vfreq = connector->display_info.monitor_range.max_vfreq;
-	}
-
 	if (edid && sink->sink_signal == SIGNAL_TYPE_DISPLAY_PORT_MST &&
 	    amdgpu_dm_connector->mst_output_port) {
 		struct drm_dp_aux *aux = &amdgpu_dm_connector->mst_output_port->aux;
 		u8 port_count = 0;
 		int msa_ret;
 
+		has_vsdb = get_amd_vsdb(amdgpu_dm_connector, &vsdb_info) != 0;
+		amdgpu_dm_connector->vsdb_info = vsdb_info;
+		if (has_vsdb && vsdb_info.freesync_supported) {
+			amdgpu_dm_connector->min_vfreq = vsdb_info.min_refresh_rate_hz;
+			amdgpu_dm_connector->max_vfreq = vsdb_info.max_refresh_rate_hz;
+		} else {
+			amdgpu_dm_connector->min_vfreq =
+				connector->display_info.monitor_range.min_vfreq;
+			amdgpu_dm_connector->max_vfreq =
+				connector->display_info.monitor_range.max_vfreq;
+		}
+
 		/* Read IGNORE_MSA from the downstream MST receiver. */
 		msa_ret = drm_dp_dpcd_readb(aux, DP_DOWN_STREAM_PORT_COUNT, &port_count);
 		mst_ignore_msa = msa_ret == 1 &&
@@ -3963,86 +3955,105 @@ void amdgpu_dm_update_freesync_caps(struct drm_connector *connector,
 			 msa_ret, mst_ignore_msa,
 			 amdgpu_dm_connector->min_vfreq, amdgpu_dm_connector->max_vfreq,
 			 freesync_capable);
-	} else if (sink->sink_signal == SIGNAL_TYPE_DISPLAY_PORT ||
-		   sink->sink_signal == SIGNAL_TYPE_EDP) {
+	} else if (edid && (sink->sink_signal == SIGNAL_TYPE_DISPLAY_PORT ||
+		     sink->sink_signal == SIGNAL_TYPE_EDP)) {
 		if (amdgpu_dm_connector->dc_link &&
-		    amdgpu_dm_connector->dc_link->dpcd_caps.allow_invalid_MSA_timing_param &&
-		    amdgpu_dm_connector->max_vfreq - amdgpu_dm_connector->min_vfreq > 10)
-			freesync_capable = true;
+		    amdgpu_dm_connector->dc_link->dpcd_caps.allow_invalid_MSA_timing_param) {
+			amdgpu_dm_connector->min_vfreq = connector->display_info.monitor_range.min_vfreq;
+			amdgpu_dm_connector->max_vfreq = connector->display_info.monitor_range.max_vfreq;
+			if (amdgpu_dm_connector->max_vfreq - amdgpu_dm_connector->min_vfreq > 10)
+				freesync_capable = true;
+		}
+
+		get_amd_vsdb(amdgpu_dm_connector, &vsdb_info);
 
 		if (vsdb_info.replay_mode) {
+			amdgpu_dm_connector->vsdb_info.replay_mode = vsdb_info.replay_mode;
+			amdgpu_dm_connector->vsdb_info.amd_vsdb_version = vsdb_info.amd_vsdb_version;
 			amdgpu_dm_connector->as_type = ADAPTIVE_SYNC_TYPE_EDP;
 		}
-	} else if (has_vsdb && (sink->sink_signal == SIGNAL_TYPE_HDMI_TYPE_A ||
-				sink->sink_signal == SIGNAL_TYPE_HDMI_FRL)) {
+
+	} else if (drm_edid &&
+		  (sink->sink_signal == SIGNAL_TYPE_HDMI_TYPE_A ||
+		   sink->sink_signal == SIGNAL_TYPE_HDMI_FRL)) {
 		if (amdgpu_dm_apply_hdmi_vrr_override(connector, sink, &force_hdmi_vrr))
 			goto update;
+
 		if (!force_hdmi_vrr) {
+			has_vsdb = get_amd_vsdb(amdgpu_dm_connector, &vsdb_info);
 			amdgpu_dm_connector->vsdb_info = vsdb_info;
-			sink->edid_caps.freesync_vcp_code = vsdb_info.freesync_mccs_vcp_code;
+			if (has_vsdb) {
+				sink->edid_caps.freesync_vcp_code =
+					vsdb_info.freesync_mccs_vcp_code;
 
-			if (vsdb_info.freesync_supported) {
-				amdgpu_dm_connector->min_vfreq = vsdb_info.min_refresh_rate_hz;
-				amdgpu_dm_connector->max_vfreq = vsdb_info.max_refresh_rate_hz;
-				if (amdgpu_dm_connector->max_vfreq - amdgpu_dm_connector->min_vfreq > 10)
-					freesync_capable = true;
-
-				connector->display_info.monitor_range.min_vfreq = vsdb_info.min_refresh_rate_hz;
-				connector->display_info.monitor_range.max_vfreq = vsdb_info.max_refresh_rate_hz;
+				if (vsdb_info.freesync_supported) {
+					amdgpu_dm_connector->min_vfreq =
+						vsdb_info.min_refresh_rate_hz;
+					amdgpu_dm_connector->max_vfreq =
+						vsdb_info.max_refresh_rate_hz;
+					if (amdgpu_dm_connector->max_vfreq -
+					    amdgpu_dm_connector->min_vfreq > 10)
+						freesync_capable = true;
+
+					connector->display_info.monitor_range.min_vfreq =
+						vsdb_info.min_refresh_rate_hz;
+					connector->display_info.monitor_range.max_vfreq =
+						vsdb_info.max_refresh_rate_hz;
+				}
 			}
+
+			drm_dbg_driver(adev_to_drm(adev),
+				       "VRR: FreeSync hdmi_freesync=%d min=%d max=%d freesync_capable=%d\n",
+				       vsdb_info.freesync_supported,
+				       vsdb_info.min_refresh_rate_hz,
+				       vsdb_info.max_refresh_rate_hz, freesync_capable);
 		}
-	}
 
-	drm_dbg_driver(adev_to_drm(adev),
-		       "VRR: amd_vsdb fs_sup=%d min=%d max=%d fs_capable=%d\n",
-		       vsdb_info.freesync_supported,
-		       vsdb_info.min_refresh_rate_hz,
-		       vsdb_info.max_refresh_rate_hz, freesync_capable);
+		/*
+		 * If AMD VSDB didn't provide a valid FreeSync range, fall back to
+		 * the HDMI 2.1 VRR capability parsed from the HF-VSDB.
+		 */
+		if (!freesync_capable && connector->display_info.hdmi.vrr_cap.supported) {
+			struct drm_hdmi_vrr_cap *vrr_cap =
+				&connector->display_info.hdmi.vrr_cap;
 
-	/*
-	 * If AMD VSDB didn't provide a valid FreeSync range, fall back to
-	 * the HDMI 2.1 VRR capability parsed from the HF-VSDB.
-	 */
-	if (!freesync_capable && connector->display_info.hdmi.vrr_cap.supported) {
-		struct drm_hdmi_vrr_cap *vrr_cap =
-			&connector->display_info.hdmi.vrr_cap;
+			drm_dbg_driver(adev_to_drm(adev),
+				       "VRR: HDMI_VRR hdmi_vrr=1 vrr_cap[sup=%d min=%d max=%d] mrange_max=%d\n",
+				       vrr_cap->supported, vrr_cap->vrr_min, vrr_cap->vrr_max,
+				       connector->display_info.monitor_range.max_vfreq);
 
-		drm_dbg_driver(adev_to_drm(adev),
-			       "VRR: HF-VSDB fallback: hdmi_vrr=1 vrr_cap[sup=%d min=%d max=%d] mrange_max=%d\n",
-			       vrr_cap->supported, vrr_cap->vrr_min, vrr_cap->vrr_max,
-			       connector->display_info.monitor_range.max_vfreq);
-
-		if (vrr_cap->supported && vrr_cap->vrr_min > 0) {
-			amdgpu_dm_connector->min_vfreq = vrr_cap->vrr_min;
-			amdgpu_dm_connector->max_vfreq = vrr_cap->vrr_max ?
-				vrr_cap->vrr_max :
-				connector->display_info.monitor_range.max_vfreq;
+			if (vrr_cap->supported && vrr_cap->vrr_min > 0) {
+				amdgpu_dm_connector->min_vfreq = vrr_cap->vrr_min;
+				amdgpu_dm_connector->max_vfreq = vrr_cap->vrr_max ?
+					vrr_cap->vrr_max :
+					connector->display_info.monitor_range.max_vfreq;
 
-			/*
-			 * VRRMAX = 0 in the HF-VSDB means "up to the Base
-			 * Refresh Rate". If the EDID also did not provide a
-			 * monitor range max, fall back to the Base Refresh
-			 * Rate (the highest refresh rate of the preferred
-			 * timing) so a valid VRR range is still reported to
-			 * userspace.
-			 */
-			if (!amdgpu_dm_connector->max_vfreq) {
-				struct drm_display_mode *brr_mode =
-					amdgpu_dm_get_highest_refresh_rate_mode(amdgpu_dm_connector, true);
+				/*
+				 * VRRMAX = 0 in the HF-VSDB means "up to the Base
+				 * Refresh Rate". If the EDID also did not provide a
+				 * monitor range max, fall back to the Base Refresh
+				 * Rate (the highest refresh rate of the preferred
+				 * timing) so a valid VRR range is still reported to
+				 * userspace.
+				 */
+				if (!amdgpu_dm_connector->max_vfreq) {
+					struct drm_display_mode *brr_mode =
+						amdgpu_dm_get_highest_refresh_rate_mode(amdgpu_dm_connector, true);
 
-				if (brr_mode)
-					amdgpu_dm_connector->max_vfreq =
-						drm_mode_vrefresh(brr_mode);
-			}
+					if (brr_mode)
+						amdgpu_dm_connector->max_vfreq =
+							drm_mode_vrefresh(brr_mode);
+				}
 
-			if (amdgpu_dm_connector->max_vfreq -
-			    amdgpu_dm_connector->min_vfreq > 10)
-				freesync_capable = true;
+				if (amdgpu_dm_connector->max_vfreq -
+				    amdgpu_dm_connector->min_vfreq > 10)
+					freesync_capable = true;
 
-			connector->display_info.monitor_range.min_vfreq =
-				amdgpu_dm_connector->min_vfreq;
-			connector->display_info.monitor_range.max_vfreq =
-				amdgpu_dm_connector->max_vfreq;
+				connector->display_info.monitor_range.min_vfreq =
+					amdgpu_dm_connector->min_vfreq;
+				connector->display_info.monitor_range.max_vfreq =
+					amdgpu_dm_connector->max_vfreq;
+			}
 		}
 	}
 
@@ -4050,15 +4061,24 @@ void amdgpu_dm_update_freesync_caps(struct drm_connector *connector,
 	    sink->sink_signal != SIGNAL_TYPE_DISPLAY_PORT_MST)
 		as_type = dm_get_adaptive_sync_support_type(amdgpu_dm_connector->dc_link);
 
-	if (has_vsdb && as_type == FREESYNC_TYPE_PCON_IN_WHITELIST) {
-		sink->edid_caps.freesync_vcp_code = vsdb_info.freesync_mccs_vcp_code;
+	if (as_type == FREESYNC_TYPE_PCON_IN_WHITELIST) {
+		has_vsdb = get_amd_vsdb(amdgpu_dm_connector, &vsdb_info);
+		if (has_vsdb) {
+			amdgpu_dm_connector->vsdb_info = vsdb_info;
+			sink->edid_caps.freesync_vcp_code = vsdb_info.freesync_mccs_vcp_code;
 
-		if (vsdb_info.freesync_supported && vsdb_info.amd_vsdb_version > 0) {
-			amdgpu_dm_connector->pack_sdp_v1_3 = true;
-			amdgpu_dm_connector->as_type = as_type;
+			if (vsdb_info.freesync_supported && vsdb_info.amd_vsdb_version > 0) {
+				amdgpu_dm_connector->pack_sdp_v1_3 = true;
+				amdgpu_dm_connector->as_type = as_type;
 
-			if (amdgpu_dm_connector->max_vfreq - amdgpu_dm_connector->min_vfreq > 10)
-				freesync_capable = true;
+				amdgpu_dm_connector->min_vfreq = vsdb_info.min_refresh_rate_hz;
+				amdgpu_dm_connector->max_vfreq = vsdb_info.max_refresh_rate_hz;
+				if (amdgpu_dm_connector->max_vfreq - amdgpu_dm_connector->min_vfreq > 10)
+					freesync_capable = true;
+
+				connector->display_info.monitor_range.min_vfreq = vsdb_info.min_refresh_rate_hz;
+				connector->display_info.monitor_range.max_vfreq = vsdb_info.max_refresh_rate_hz;
+			}
 		}
 	}
 
-- 
2.53.0

