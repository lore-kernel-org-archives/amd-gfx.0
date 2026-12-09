Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80940606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:11:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rsjcbrcD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C2C61125C5;
	Wed,  9 Dec 2026 19:11:28 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012013.outbound.protection.outlook.com [52.101.43.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 822061125CD
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:11:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n7GtF8YawNvMl8DMhpxyFOR6NFPa5DncmsB1SQ9MFE78eYzdRWie9nF/G/eAsGX1F149fMZB+uOqkAZedQyPReaeagw0lfAd3eBv+7W2cMeNObjGSvGz3qOxq2Vx/HkDCrshX/EvPiArG7nijZvsWCVMf7CeduE3D1CbZgWGgJGx0cjMjBXQZT7V4jSHmwO421CP+1EweatQz5mMNX9r2RjsARDGwxFpA/pWb2SJ/wLZiS8nnn1iCKDxSLYLrBDhLmBHc5saEIj5KRSdbYIUKny957l/9sDj+ZoFBARbqsy1Lea2qS8vlEWZDhEbTKKVp//zLa7nGrtVToUKut7Ifg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cseWe06ro6oGbppNT7GVMGHB8L5FtB0PtNVEAm+F58M=;
 b=oZGjz+3tMNTg9nzOEl+XVb6sS9QPejiowMJlvrCz8tQ85qmKaLjGOMkEziBTh+/V6se4+lQkVPgXdKVt4M1/bl/5ZOkuWGAoOePTlm+rEzZHR9eci7ArnXyZBg7FGiFe05eGF7Y0i2kg5t8YJ8tbQHhgQQlxoGcQ9p9syB83nc+SsZdJc3tVsj0xNFbvvjdagOvDW/MDVBdzUJR7y7WhvMEugAWSywnA1Q+/Xr+qplItNNX91iK+WegK+txzMLVG5SrsoBW7ffbi01ZE4RjhX0xUYHB3Fysu9XrzlrzpP1XpE9fmrFyuRFjM8yuuJWLhr3OTrcln24VhlfQjj9N//g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cseWe06ro6oGbppNT7GVMGHB8L5FtB0PtNVEAm+F58M=;
 b=rsjcbrcDr0jkES/SshBZ0gWvJulwIov+gDyXB5zpD/jmYp5NkLk6xle7uti80sP2JdxfwigdnXnWzkOVFEa5T4e6e6ejOFXqmVWeicxfDa3Mc8eFBtTDv2PjOK9/TozW0L0OkS6tfb3/yAsGMz+0K0GUpINviB4uVlm/lyZc2Kk=
Received: from BYAPR05CA0038.namprd05.prod.outlook.com (2603:10b6:a03:c0::42)
 by CY8PR12MB8266.namprd12.prod.outlook.com (2603:10b6:930:79::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:11:08 +0000
Received: from SJ1PEPF000026C4.namprd04.prod.outlook.com
 (2603:10b6:a03:c0:cafe::88) by BYAPR05CA0038.outlook.office365.com
 (2603:10b6:a03:c0::42) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Wed, 9
 Dec 2026 19:11:06 +0000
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
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:11:06 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:10:57 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:10:56 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>
Subject: [PATCH 49/52] drm/amd/display: Manage Apple secondary DP links
Date: Wed, 9 Dec 2026 14:04:37 -0500
Message-ID: <20261209190716.1867917-50-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C4:EE_|CY8PR12MB8266:EE_
X-MS-Office365-Filtering-Correlation-Id: 2945e0bb-b953-4ad1-41fd-08df56282d41
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|82310400026|1800799024|36860700016|11063799006|5023799004|6133799003|261009221227099003|261009223027099003|261021123027099003|261021121427099003|3023799007|18002099003|22082099003|261102130727099003|261102123227099003|56012099006|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 05yLqmKFMKjOf/kua1WnjD2MQL8s+d2j+FljSXlwNjDHQflQwjELLU7il+sUYPMvSMVrgQOiuObHppdXbdaRikO67xgv/h20sBeebapSj7H7BqGXuy2zcushdZKeFPWw6mS48Hln6yCIGxcHV1Kul6X6LpV2qWA/Tu+KUJgUbftSCs7tGZ/ixBd78lPfwCbcHU9Jshup4CtWl5NAd+hJIEVsj6wwTNB/JbzMZIsjLElBPBoG8ycwO9LQNWDeIEuqffCOK7J31zH2y5z7ZDOVMcIswsZiYlpaH+cT00Xr47r1PFdIrhCXVYIp19cgqgQLQ+dV8o/jT2eu9wyWXR5z6o/k7q2MFYVUu1WOKGf4rcUuZOv0Us4EfFGitny19VeYGkAOtEmgTFb0yQZ72anCpdd4ocaoCoTUJ9khzE4yJJSVMFOxk+XTWyvNfaX2iuJIoSVZdH2PQliTJPSW4P/9VHOo0vRNo9azHU+ZDA2lAVXcYs1oEfNFtASF9ezE5Hu6fEmtnHmkIDdUpRwnIznX2t5++RISHWAjcky/L4hrNBSmkv4c3AxOVLLD7ebZ+ssHBjmehtfZX1L/xRfUXxFEBKvHoAOgnhZ5o4QsWv0/7ghudh3H8TyDzTZcWb0e5QuneFtGWegXEoxqDIo51ha8Zs0LrqzaKggQ+n5WnWmR0h1hEu2ompGK+qM9o263xDxGMlhEL1VuvurLMy4Ao5SJqA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(82310400026)(1800799024)(36860700016)(11063799006)(5023799004)(6133799003)(261009221227099003)(261009223027099003)(261021123027099003)(261021121427099003)(3023799007)(18002099003)(22082099003)(261102130727099003)(261102123227099003)(56012099006)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1SacNyB5qodKRqohHjetNign+H04iJ2bAdvpXqvaO4Bxx4J+AH939Z0M4wiLJHVqXjTnIU6dH+5AyQQTR7aA3MynOE2iqJBWQ0RanidZfrCT/4kccj41vt5QZRiA7vQP6YnykE9eu99i3p/cDdJoN+C5UGhpICqUhd7OPwPmXu6ptCIEGc5qnXAQDZoh2Rqj3xVS/UAUnkLlqpht+A0qOcErkbKLQeoa3pQIeMsz/k0VZZqXX5PQY+AfkGOAS/rsoQH1H3eHUOJ4ylRhtXxOEQbch1lFDFcE3dXYDJXtTP8XcHtPKlIdRXVdg7qVSq4fDINAK7sAoZ5D0WdRIGJ/aDLsiXEPTmvctVvN7QhxgGYsVek9e4tIEjwE+VPK7X2fuiym1Nx1XxihVSH6Aog1FfqPL+1/fMRegP7FDVdWR4zoKl9+bnhoe6uXt7h5RCY5
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:11:06.6730 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2945e0bb-b953-4ad1-41fd-08df56282d41
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8266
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

From: Fangzhi Zuo <jerry.zuo@amd.com>

[Why]
Apple XDR displays use tiled connectors across two SST DisplayPort links.
Their secondary-link control must match whether DSC can be used, while
secondary tiles must not issue control writes of their own.

[How]
Add EDID quirks for XDR IDs AE22/AE2E and track the flag per connector.
Operate DPCD 0x427 on the primary tile, selecting its state from DSC/FEC
support and retrying while busy. Generalize Apple tile log wording.

Cc: Harry Wentland <harry.wentland@amd.com>
Signed-off-by: Fangzhi Zuo <jerry.zuo@amd.com>
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |   1 +
 .../display/amdgpu_dm/amdgpu_dm_connector.c   |  58 +++++-
 .../display/amdgpu_dm/amdgpu_dm_connector.h   |   1 +
 .../amd/display/amdgpu_dm/amdgpu_dm_helpers.c |   5 +
 .../tests/amdgpu_dm_connector_test.c          | 168 ++++++++++++++++++
 .../amdgpu_dm/tests/amdgpu_dm_helpers_test.c  |  32 ++++
 6 files changed, 263 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
index 68f4d6e500d1..b17bc1bfc45a 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
@@ -910,6 +910,7 @@ struct amdgpu_dm_connector {
 	struct dc_sink *dc_em_sink;
 
 	/* DM only */
+	bool manage_secondary_link;
 	struct drm_dp_mst_topology_mgr mst_mgr;
 	struct amdgpu_dm_dp_aux dm_dp_aux;
 	struct drm_dp_mst_port *mst_output_port;
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index f074f0dd16d4..362a3c6ce7e3 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -69,6 +69,7 @@
 #include <drm/display/drm_hdcp_helper.h>
 
 #include <linux/backlight.h>
+#include <linux/delay.h>
 
 #include <media/cec-notifier.h>
 
@@ -499,6 +500,58 @@ STATIC_IFN_KUNIT void amdgpu_dm_update_cacp_caps(struct amdgpu_dm_connector *aco
 }
 EXPORT_IF_KUNIT(amdgpu_dm_update_cacp_caps);
 
+#define DP_APPLE_SECONDARY_LINK_CTRL 0x427
+#define DP_APPLE_SECONDARY_LINK_CTRL_BUSY BIT(7)
+#define DP_APPLE_SECONDARY_LINK_CTRL_RETRIES 20
+#define DP_APPLE_SECONDARY_LINK_CTRL_DISABLE 0x81
+#define DP_APPLE_SECONDARY_LINK_CTRL_ENABLE 0x83
+
+STATIC_IFN_KUNIT void amdgpu_dm_manage_secondary_link(struct amdgpu_dm_connector *aconnector)
+{
+	struct dc_link *link = aconnector->dc_link;
+	u8 secondary_link_ctrl;
+	u8 read_link_ctrl;
+	unsigned int retry;
+	bool dsc_available;
+
+	if (!aconnector->manage_secondary_link || !link || !link->local_sink ||
+	    link->local_sink->sink_signal != SIGNAL_TYPE_DISPLAY_PORT)
+		return;
+
+	if (aconnector->base.has_tile &&
+	    (aconnector->base.tile_h_loc || aconnector->base.tile_v_loc))
+		return;
+
+	dsc_available = !link->dc->debug.disable_dsc &&
+		link->dpcd_caps.fec_cap.bits.FEC_CAPABLE &&
+		link->dpcd_caps.dsc_caps.dsc_basic_caps.fields.dsc_support.DSC_SUPPORT &&
+		dc_resource_is_dsc_encoding_supported(link->dc);
+	secondary_link_ctrl = dsc_available ? DP_APPLE_SECONDARY_LINK_CTRL_DISABLE :
+			DP_APPLE_SECONDARY_LINK_CTRL_ENABLE;
+	drm_dbg_driver(aconnector->base.dev,
+		       "Apple secondary link: DSC %s, writing DPCD 0x427=0x%02x\n",
+		       dsc_available ? "available" : "unavailable",
+		       secondary_link_ctrl);
+
+	for (retry = 0; retry < DP_APPLE_SECONDARY_LINK_CTRL_RETRIES; retry++) {
+		if (dm_helpers_dp_read_dpcd(link->ctx, link, DP_APPLE_SECONDARY_LINK_CTRL,
+					    &read_link_ctrl, sizeof(read_link_ctrl)) &&
+		    !(read_link_ctrl & DP_APPLE_SECONDARY_LINK_CTRL_BUSY)) {
+			if (!dm_helpers_dp_write_dpcd(link->ctx, link,
+						      DP_APPLE_SECONDARY_LINK_CTRL,
+						      &secondary_link_ctrl,
+						      sizeof(secondary_link_ctrl)))
+				drm_dbg_driver(aconnector->base.dev,
+					       "Failed to update Apple secondary link control\n");
+			return;
+		}
+
+		fsleep(1000);
+	}
+}
+
+EXPORT_IF_KUNIT(amdgpu_dm_manage_secondary_link);
+
 DEFINE_FREE(sink_release, struct dc_sink *, if (_T) dc_sink_release(_T))
 
 void amdgpu_dm_update_connector_after_detect(
@@ -518,6 +571,7 @@ void amdgpu_dm_update_connector_after_detect(
 	if (sink)
 		dc_sink_retain(sink);
 
+	amdgpu_dm_manage_secondary_link(aconnector);
 	/*
 	 * Edid mgmt connector gets first update only in mode_valid hook and then
 	 * the connector sink is set to either fake or physical sink depends on link status.
@@ -1832,7 +1886,7 @@ static bool amdgpu_dm_hide_secondary_tile_from_userspace(struct drm_connector *c
 		return false;
 
 	drm_dbg_kms(connector->dev,
-		    "[CONNECTOR:%d:%s] hiding secondary Apple Studio Display tile from userspace\n",
+		    "[CONNECTOR:%d:%s] hiding secondary Apple tile from userspace\n",
 		    connector->base.id, connector->name);
 
 	return true;
@@ -3055,7 +3109,7 @@ STATIC_IFN_KUNIT void amdgpu_dm_prune_primary_tile_modes(struct drm_connector *c
 			continue;
 
 		drm_dbg_kms(connector->dev,
-			    "[CONNECTOR:%d:%s] pruning per-tile %dx%d timing from primary Apple Studio Display tile\n",
+			    "[CONNECTOR:%d:%s] pruning per-tile %dx%d timing from primary Apple tile\n",
 			    connector->base.id, connector->name,
 			    mode->hdisplay, mode->vdisplay);
 
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.h
index 496d2037e0c0..8b6c10fa9566 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.h
@@ -223,6 +223,7 @@ void decide_crtc_timing_for_drm_display_mode(struct drm_display_mode *drm_mode,
 					     const struct drm_display_mode *native_mode,
 					     bool scale_enabled);
 void amdgpu_dm_set_panel_type(struct amdgpu_dm_connector *aconnector);
+void amdgpu_dm_manage_secondary_link(struct amdgpu_dm_connector *aconnector);
 void amdgpu_dm_update_cacp_caps(struct amdgpu_dm_connector *aconnector);
 struct drm_atomic_commit;
 int amdgpu_dm_connector_atomic_check(struct drm_connector *conn,
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
index 0778ca56eec1..26bb45d83805 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
@@ -104,6 +104,7 @@ STATIC_IFN_KUNIT void apply_edid_quirks(struct dc_link *link, struct edid *edid,
 	struct amdgpu_dm_connector *aconnector = link->priv;
 	struct drm_device *dev = aconnector->base.dev;
 	uint32_t panel_id = edid_extract_panel_id(edid);
+	aconnector->manage_secondary_link = false;
 
 	switch (panel_id) {
 	/* Workaround for monitors that need a delay after detecting the link */
@@ -145,6 +146,10 @@ STATIC_IFN_KUNIT void apply_edid_quirks(struct dc_link *link, struct edid *edid,
 		drm_dbg_driver(dev, "Skip PHY SSC reduction on panel id %X\n", panel_id);
 		link->wa_flags.skip_phy_ssc_reduction = true;
 		break;
+	case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE22):
+	case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE2E):
+		aconnector->manage_secondary_link = true;
+		break;
 	/*
 	 * Workaround for Apple Studio Display which exposes a 2x1 tiled panel
 	 * over two SST DP links. Hide the secondary tile from userspace so
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_test.c
index 8ceaaf761782..5b0f41d0d5e3 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_test.c
@@ -15,6 +15,7 @@
 #include <drm/drm_kunit_helpers.h>
 #include <drm/drm_managed.h>
 #include <drm/drm_mode_object.h>
+#include <drm/display/drm_dp_helper.h>
 #include <drm/drm_modes.h>
 #include <drm/drm_modeset_helper_vtables.h>
 #include <drm/drm_property.h>
@@ -7965,6 +7966,168 @@ static void dm_test_update_after_detect_sink_unchanged(struct kunit *test)
 	KUNIT_EXPECT_NULL(test, aconnector->dc_sink);
 }
 
+/* Tests for amdgpu_dm_manage_secondary_link() */
+
+struct dm_test_secondary_link_aux {
+	unsigned int read_count;
+	unsigned int busy_reads;
+	unsigned int write_count;
+	u8 write_value;
+};
+
+struct dm_test_secondary_link_ctx {
+	struct amdgpu_device *adev;
+	struct amdgpu_dm_connector *aconnector;
+	struct dc_link *link;
+	struct dc *dc;
+	struct resource_pool *pool;
+	struct resource_caps *caps;
+	struct dm_test_secondary_link_aux *aux_mock;
+};
+
+static ssize_t dm_test_aux_transfer(struct drm_dp_aux *aux, struct drm_dp_aux_msg *msg)
+{
+	struct dm_test_secondary_link_aux *mock = aux->ddc.algo_data;
+	u8 *data = msg->buffer;
+	u8 request = msg->request & ~DP_AUX_I2C_MOT;
+
+	if (msg->address != 0x427 || msg->size != sizeof(*data))
+		return -EINVAL;
+
+	if (request == DP_AUX_NATIVE_READ) {
+		mock->read_count++;
+		*data = mock->read_count <= mock->busy_reads ? BIT(7) : 0;
+	} else if (request == DP_AUX_NATIVE_WRITE) {
+		mock->write_count++;
+		mock->write_value = *data;
+	} else {
+		return -EINVAL;
+	}
+
+	msg->reply = DP_AUX_NATIVE_REPLY_ACK;
+	return msg->size;
+}
+
+static struct dm_test_secondary_link_ctx *
+dm_test_secondary_link_ctx_alloc(struct kunit *test)
+{
+	struct dm_test_secondary_link_ctx *ctx;
+	struct dc_sink *sink;
+	struct drm_dp_aux *aux;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+	ctx->adev = dm_kunit_alloc_adev(test);
+	ctx->link = dm_kunit_alloc_link(test);
+	ctx->dc = dm_kunit_alloc_dc_with_ctx(test);
+	ctx->pool = kunit_kzalloc(test, sizeof(*ctx->pool), GFP_KERNEL);
+	ctx->caps = kunit_kzalloc(test, sizeof(*ctx->caps), GFP_KERNEL);
+	ctx->aux_mock = kunit_kzalloc(test, sizeof(*ctx->aux_mock), GFP_KERNEL);
+	sink = kunit_kzalloc(test, sizeof(*sink), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx->pool);
+	KUNIT_ASSERT_NOT_NULL(test, ctx->caps);
+	KUNIT_ASSERT_NOT_NULL(test, ctx->aux_mock);
+	KUNIT_ASSERT_NOT_NULL(test, sink);
+
+	ctx->aconnector = dm_kunit_alloc_connector(test, ctx->adev, ctx->link);
+	ctx->dc->ctx->driver_context = ctx->adev;
+	ctx->dc->res_pool = ctx->pool;
+	ctx->pool->res_cap = ctx->caps;
+	ctx->dc->debug.disable_dsc = true;
+	ctx->link->ctx = ctx->dc->ctx;
+	ctx->link->dc = ctx->dc;
+	ctx->link->priv = ctx->aconnector;
+	ctx->link->connector_signal = SIGNAL_TYPE_DISPLAY_PORT;
+	ctx->link->local_sink = sink;
+	sink->sink_signal = SIGNAL_TYPE_DISPLAY_PORT;
+	ctx->aconnector->manage_secondary_link = true;
+
+	aux = &ctx->aconnector->dm_dp_aux.aux;
+	aux->drm_dev = &ctx->adev->ddev;
+	aux->dev = ctx->adev->ddev.dev;
+	aux->transfer = dm_test_aux_transfer;
+	drm_dp_aux_init(aux);
+	drm_dp_dpcd_set_probe(aux, false);
+	aux->ddc.algo_data = ctx->aux_mock;
+
+	return ctx;
+}
+
+/**
+ * dm_test_manage_secondary_link_dsc - Test DSC-capable link disables secondary
+ * @test: The KUnit test context
+ *
+ * The helper retries while the control register is busy, then disables the
+ * secondary link when DSC and FEC are available.
+ */
+static void dm_test_manage_secondary_link_dsc(struct kunit *test)
+{
+	struct dm_test_secondary_link_ctx *ctx =
+		dm_test_secondary_link_ctx_alloc(test);
+
+	ctx->dc->debug.disable_dsc = false;
+	ctx->caps->num_dsc = 1;
+	ctx->link->dpcd_caps.fec_cap.bits.FEC_CAPABLE = 1;
+	ctx->link->dpcd_caps.dsc_caps.dsc_basic_caps.fields.dsc_support.DSC_SUPPORT = 1;
+	ctx->aux_mock->busy_reads = 2;
+
+	amdgpu_dm_manage_secondary_link(ctx->aconnector);
+
+	KUNIT_EXPECT_EQ(test, ctx->aux_mock->read_count, 3U);
+	KUNIT_EXPECT_EQ(test, ctx->aux_mock->write_count, 1U);
+	KUNIT_EXPECT_EQ(test, ctx->aux_mock->write_value, (u8)0x81);
+}
+
+/**
+ * dm_test_manage_secondary_link_no_dsc - Test unavailable DSC enables link
+ * @test: The KUnit test context
+ */
+static void dm_test_manage_secondary_link_no_dsc(struct kunit *test)
+{
+	struct dm_test_secondary_link_ctx *ctx =
+		dm_test_secondary_link_ctx_alloc(test);
+
+	amdgpu_dm_manage_secondary_link(ctx->aconnector);
+
+	KUNIT_EXPECT_EQ(test, ctx->aux_mock->read_count, 1U);
+	KUNIT_EXPECT_EQ(test, ctx->aux_mock->write_count, 1U);
+	KUNIT_EXPECT_EQ(test, ctx->aux_mock->write_value, (u8)0x83);
+}
+
+/**
+ * dm_test_manage_secondary_link_busy_timeout - Test busy control times out
+ * @test: The KUnit test context
+ */
+static void dm_test_manage_secondary_link_busy_timeout(struct kunit *test)
+{
+	struct dm_test_secondary_link_ctx *ctx =
+		dm_test_secondary_link_ctx_alloc(test);
+
+	ctx->aux_mock->busy_reads = 20;
+	amdgpu_dm_manage_secondary_link(ctx->aconnector);
+
+	KUNIT_EXPECT_EQ(test, ctx->aux_mock->read_count, 20U);
+	KUNIT_EXPECT_EQ(test, ctx->aux_mock->write_count, 0U);
+}
+
+/**
+ * dm_test_manage_secondary_link_skips_secondary_tile - Test secondary tile is
+ * not programmed
+ * @test: The KUnit test context
+ */
+static void dm_test_manage_secondary_link_skips_secondary_tile(struct kunit *test)
+{
+	struct dm_test_secondary_link_ctx *ctx =
+		dm_test_secondary_link_ctx_alloc(test);
+
+	ctx->aconnector->base.has_tile = true;
+	ctx->aconnector->base.tile_h_loc = 1;
+	amdgpu_dm_manage_secondary_link(ctx->aconnector);
+
+	KUNIT_EXPECT_EQ(test, ctx->aux_mock->read_count, 0U);
+	KUNIT_EXPECT_EQ(test, ctx->aux_mock->write_count, 0U);
+}
+
 /* Tests for amdgpu_dm_update_connector_after_detect() */
 
 /*
@@ -11105,6 +11268,11 @@ static struct kunit_case amdgpu_dm_connector_tests[] = {
 	KUNIT_CASE(dm_test_create_validate_stream_prune_context),
 	KUNIT_CASE(dm_test_create_validate_stream_hdmi_rgb_first),
 	/* amdgpu_dm_update_connector_after_detect */
+	/* amdgpu_dm_manage_secondary_link */
+	KUNIT_CASE(dm_test_manage_secondary_link_dsc),
+	KUNIT_CASE(dm_test_manage_secondary_link_no_dsc),
+	KUNIT_CASE(dm_test_manage_secondary_link_busy_timeout),
+	KUNIT_CASE(dm_test_manage_secondary_link_skips_secondary_tile),
 	KUNIT_CASE(dm_test_update_after_detect_mst_noop),
 	KUNIT_CASE(dm_test_update_after_detect_sink_unchanged),
 	KUNIT_CASE(dm_test_update_after_detect_mst_sink),
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c
index 6e564f60b0df..d45397b5b248 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c
@@ -273,6 +273,37 @@ static void dm_test_apply_edid_quirks_disable_second_tile(struct kunit *test)
 	KUNIT_EXPECT_TRUE(test, edid_caps.panel_patch.disable_second_tile);
 }
 
+/**
+ * dm_test_apply_edid_quirks_manage_secondary_link - Test Apple XDR IDs
+ * @test: The KUnit test context
+ */
+static void dm_test_apply_edid_quirks_manage_secondary_link(struct kunit *test)
+{
+	static const u32 panel_ids[] = {
+		drm_edid_encode_panel_id('A', 'P', 'P', 0xAE22),
+		drm_edid_encode_panel_id('A', 'P', 'P', 0xAE2E),
+	};
+	struct dc_edid_caps edid_caps = {0};
+	struct dc_link *link = dm_test_quirk_link(test);
+	struct amdgpu_dm_connector *aconnector = link->priv;
+	struct edid *unknown_edid;
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(panel_ids); i++) {
+		struct edid *edid = dm_test_edid_with_panel_id(test, panel_ids[i]);
+
+		aconnector->manage_secondary_link = false;
+		apply_edid_quirks(link, edid, &edid_caps);
+		KUNIT_EXPECT_TRUE(test, aconnector->manage_secondary_link);
+	}
+
+	aconnector->manage_secondary_link = true;
+	unknown_edid = dm_test_edid_with_panel_id(test,
+						  drm_edid_encode_panel_id('X', 'Y', 'Z', 0));
+	apply_edid_quirks(link, unknown_edid, &edid_caps);
+	KUNIT_EXPECT_FALSE(test, aconnector->manage_secondary_link);
+}
+
 /**
  * dm_test_apply_edid_quirks_force_freesync_min_60 - Test Lenovo G34w-30 FreeSync min quirk
  * @test: The KUnit test context
@@ -4865,6 +4896,7 @@ static struct kunit_case amdgpu_dm_helpers_test_cases[] = {
 	KUNIT_CASE(dm_test_apply_edid_quirks_dpcd_poweroff_delay),
 	KUNIT_CASE(dm_test_apply_edid_quirks_disable_fams),
 	KUNIT_CASE(dm_test_apply_edid_quirks_remove_sink_ext_caps),
+	KUNIT_CASE(dm_test_apply_edid_quirks_manage_secondary_link),
 	KUNIT_CASE(dm_test_apply_edid_quirks_disable_colorimetry),
 	KUNIT_CASE(dm_test_apply_edid_quirks_psr_phy_power_down),
 	KUNIT_CASE(dm_test_apply_edid_quirks_skip_phy_ssc),
-- 
2.43.0

