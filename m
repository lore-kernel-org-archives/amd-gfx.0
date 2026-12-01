Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59901606A327
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 20:27:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CBBlvbRk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E661110FCEA;
	Tue,  1 Dec 2026 20:27:25 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011037.outbound.protection.outlook.com [40.107.208.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2DA1510FCFA
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 20:27:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hwaTHQs0XBf52XiiK7kNgullX1pNpSsz2inag6VMT5DfezboEz8U3zvnd+s743eeJC6+5Janyd/um9fPi9ROwnFiD0odOzJ3ACQD+/ponqla/QTss50aJHYqE3GS9cD0hgXLoMrUb20OVUYhMNsa246vjg0xYZvfNXTzfWN55zc/amM/P/SsyFY1sJl+cBd9fQRihKM1CjKYtedP8mr90IJnmDBJHTbEi6M6SVCfWvn5nUomklYZ6T3/DXNz/kdVzGKFMHrPZPd8Wgd3EHSLIFG0YiMvHStc10EjC96kHZ5ZTRKhEGCeR2MAh4n3F/fN41mTZ09eut1SL+EypithJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AeXv9wzIpx43M7w//KU9ZyMaWSu4KRxvNIOwqipvUIA=;
 b=sinhmxFBqI5C1m78rzB2O5HbVHEpo9I6ggYcXg1qIerVTZtDl+GsMz8jbV3DBEuF/+9THL1J8qNrbFf4tAjXgvS8a/UGdxZ8Ekih3Y294PWl/ysIKdpZnwDdnKo9MW+5/e7ybmkQP8hHRnGcniJi0RHLcsyIvY6qlW3nCqkUiNPopTmPolpeY1bn8yCtuzaiB4ALgZfNyPOaGE6mXPRHLdycystTkdN7xDOp9mi67g/yuj9t5PNvZLfoda8lpc/jRVxjUzcm9BcRMCs1dGF2iPYOnNEXxP+rY4+lr6xSXKYSoS2AFcWEUFR21XU1a70jKJ03UhU0ps4DC07zWnkQaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AeXv9wzIpx43M7w//KU9ZyMaWSu4KRxvNIOwqipvUIA=;
 b=CBBlvbRkcMfAEWNUMv/Vm9+MGhUo5lpCRsVMumzAb/MyeUvfmCAabsgnUJxFFJcxQq80QxS12mMyHa3Cw5DEAGaOhoYVatoJYx7tuH1IDDZ2vz2WWQ25pBM34DOPsQXjq7CTBdTKOQGoV/7eJiDF1mUnBmLFIrkGFI56GkzaIn4=
Received: from CH2PR08CA0025.namprd08.prod.outlook.com (2603:10b6:610:5a::35)
 by SA3PR12MB8812.namprd12.prod.outlook.com (2603:10b6:806:312::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 20:27:05 +0000
Received: from DSM2EPF0000000E.namprd02.prod.outlook.com
 (2603:10b6:610:5a:cafe::7) by CH2PR08CA0025.outlook.office365.com
 (2603:10b6:610:5a::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.592.13 via Frontend Transport; Tue, 1
 Dec 2026 20:27:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DSM2EPF0000000E.mail.protection.outlook.com (10.167.23.8) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 20:27:04 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 14:26:38 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, George Zhang <george.zhang@amd.com>
Subject: [PATCH v2 24/30] drm/amd/display: VRR Support on Direct MST Sinks
Date: Tue, 1 Dec 2026 15:22:58 -0500
Message-ID: <20261201202451.463794-26-george.zhang@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201202451.463794-2-george.zhang@amd.com>
References: <20261201202451.463794-2-george.zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000E:EE_|SA3PR12MB8812:EE_
X-MS-Office365-Filtering-Correlation-Id: b69f2abe-7522-439e-3573-08df4fe9769c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|10067099003|56012099006|5023799004|261026140227099003|261021123027099003|261026121527099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261028144727099003|11063799006|261009221227099003|261009223027099003|22082099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: cUNje55xnckGZM5hdZEKBiw9EcavIwchZzvINmQaJ1KFA/rkqzZTlahvp9So8QAkDBmZ3KXLR97ZYNxybX4QdzoaABmCOMMo89d5sZtXO0+TbHi07e4K1M0gT/vsxwjjGXNc4aYw4JrxRm/PWz4w8COlMGiab0g3QmnzuHgBTMhBPy/bn7k0Clgf3MiLukePMbQn7Evj/H/qSzYGoIa4cl0dAhZ2IoUqeThCRAMZdUVtZ0vFF0dxPEQ/F61CM0oTiXmp36VmJClzfulKoh7e3l3q8+S7OCpkVMaVDmzbheRh/eHP0Vp2feZwZGjvHSVTKRhFjwebh1b/NEQJr0Xv9RA+joXZE5plb6VBStAwYL3efvA+7JwnBUy9YMkOwT6URHF+84u+RaWnncEilcZPjGyBC78hsij105KNjZyejmdAzdOg8VrQXXebaVT1h+w+66aQh0DIvt+vRJUq3KROCY15Y8agwW5+ejRCz+EmF93RCZK8e+VU1CRhpmaH/L+ndS8cHHtxl+wbjbS6/QiTq4btuofDPVeACxpgTgUFFfmYZFeUFOnAuZaSIrKphcXMpS7EDbq1Qgp9HuzHJo7yov4WhAiAmOh966eZUTtTdEGTkmf6XnD9HB0DFTc4n2ijK10n0KPX98jgna8aIkYVJ0GdLhOPG15/jyn6zccovegq394AJMN21iqoCFbTAMOSoHFSjSg3AT5vlZRw/DlUHA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(10067099003)(56012099006)(5023799004)(261026140227099003)(261021123027099003)(261026121527099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261028144727099003)(11063799006)(261009221227099003)(261009223027099003)(22082099003)(18002099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: G6EHGXdr+avrhLAyPPxlIww+Dz8e7ta420Hw6RMwKkXR/lfp4nTY/XbpTS5SAVplxt8YyEChH9y/R8W3nAcPUJnwKF+OZGNjGgH0+4GZsUI+bMvNaLPPZgO8mTF/JOYKhDIvcXn8uGGbwQZkJzx5zJfxiHW7C9kS9YgwA7GTi815npjUvqcMB+i9n373dqZuXA0mLuG7CCvnu1+ClTV983aQyG5aSBPLk9L+tyvXLyijNJgvzMe6MuTXjN2YJ6hzzGI0pD8RjSBR8uk7PYmXMKnH0pZXqxJLyvdpwPtOot4y4Sxh/gOMdDEG9YWtiFues4f6gDEH42OqA6JNKLtijpPA73SjW91mXbJNxQxpMSMUlckOp/yoENn99fHy8brPuoJehst5QZtBH+Ued1pyZARXhOYVRfzjJ1WtqY8rHaCmhJIQ/HHrPz0ompCkUNjP
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:27:04.5017 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b69f2abe-7522-439e-3573-08df4fe9769c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB8812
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fangzhi Zuo <jerry.zuo@amd.com>

[Why]
MST leaf connectors need their own downstream VRR capability check.
Inferring support from root-link capabilities can expose VRR on unsupported
leaves and miss valid HDMI VRR capability behind an MST branch.

Direct MST sink connections are supported when the downstream leaf reports
the required capability. MST paths through a hub or dock also depend on the
branch device's VRR rendering capability.

[How]
Read the leaf AUX downstream port data and combine IGNORE_MSA with the leaf
refresh range when determining VRR capability. Attach the inherited VRR
property to MST connectors and add leaf-AUX and non-MST isolation KUnit
coverage.

Cc: IVAN LIPSKI <ivan.lipski@amd.com>
Signed-off-by: Fangzhi Zuo <jerry.zuo@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 .../display/amdgpu_dm/amdgpu_dm_connector.c   |  44 +++++-
 .../display/amdgpu_dm/amdgpu_dm_mst_types.c   |   3 +-
 .../tests/amdgpu_dm_connector_test.c          | 130 ++++++++++++++++++
 .../tests/amdgpu_dm_mst_types_test.c          |   2 +
 4 files changed, 176 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index 1acc2b44c968..6d04d7de5d0c 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -3872,6 +3872,7 @@ void amdgpu_dm_update_freesync_caps(struct drm_connector *connector,
 	const struct edid *edid;
 	bool force_hdmi_vrr = false;
 	bool freesync_capable = false;
+	bool mst_ignore_msa = false;
 	enum adaptive_sync_type as_type = ADAPTIVE_SYNC_TYPE_NONE;
 
 	if (!connector->state) {
@@ -3883,6 +3884,11 @@ void amdgpu_dm_update_freesync_caps(struct drm_connector *connector,
 		amdgpu_dm_connector->dc_sink :
 		amdgpu_dm_connector->dc_em_sink;
 
+	if (sink && sink->sink_signal == SIGNAL_TYPE_DISPLAY_PORT_MST) {
+		amdgpu_dm_connector->as_type = ADAPTIVE_SYNC_TYPE_NONE;
+		amdgpu_dm_connector->pack_sdp_v1_3 = false;
+	}
+
 	drm_edid_connector_update(connector, drm_edid);
 
 	if (!drm_edid || !sink) {
@@ -3917,7 +3923,40 @@ void amdgpu_dm_update_freesync_caps(struct drm_connector *connector,
 	     connector->display_info.monitor_range.max_vfreq == 0))
 		parse_edid_displayid_vrr(connector, edid);
 
-	if (edid && (sink->sink_signal == SIGNAL_TYPE_DISPLAY_PORT ||
+	if (edid && sink->sink_signal == SIGNAL_TYPE_DISPLAY_PORT_MST &&
+	    amdgpu_dm_connector->mst_output_port) {
+		struct drm_dp_aux *aux = &amdgpu_dm_connector->mst_output_port->aux;
+		u8 port_count = 0;
+		int msa_ret;
+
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
+		/* Read IGNORE_MSA from the downstream MST receiver. */
+		msa_ret = drm_dp_dpcd_readb(aux, DP_DOWN_STREAM_PORT_COUNT, &port_count);
+		mst_ignore_msa = msa_ret == 1 &&
+			(port_count & DP_MSA_TIMING_PAR_IGNORED);
+		freesync_capable = mst_ignore_msa &&
+			amdgpu_dm_connector->min_vfreq > 0 &&
+			amdgpu_dm_connector->max_vfreq > amdgpu_dm_connector->min_vfreq &&
+			amdgpu_dm_connector->max_vfreq - amdgpu_dm_connector->min_vfreq > 10;
+
+		drm_info(connector->dev,
+			 "VRR: MST leaf %s port=%u msa_ret=%d ignore_msa=%d range=%d-%dHz capable=%d\n",
+			 connector->name, amdgpu_dm_connector->mst_output_port->port_num,
+			 msa_ret, mst_ignore_msa,
+			 amdgpu_dm_connector->min_vfreq, amdgpu_dm_connector->max_vfreq,
+			 freesync_capable);
+	} else if (edid && (sink->sink_signal == SIGNAL_TYPE_DISPLAY_PORT ||
 		     sink->sink_signal == SIGNAL_TYPE_EDP)) {
 		if (amdgpu_dm_connector->dc_link &&
 		    amdgpu_dm_connector->dc_link->dpcd_caps.allow_invalid_MSA_timing_param) {
@@ -4019,7 +4058,8 @@ void amdgpu_dm_update_freesync_caps(struct drm_connector *connector,
 		}
 	}
 
-	if (amdgpu_dm_connector->dc_link)
+	if (amdgpu_dm_connector->dc_link &&
+	    sink->sink_signal != SIGNAL_TYPE_DISPLAY_PORT_MST)
 		as_type = dm_get_adaptive_sync_support_type(amdgpu_dm_connector->dc_link);
 
 	if (as_type == FREESYNC_TYPE_PCON_IN_WHITELIST) {
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
index 68b53cd3c15f..c2073375f166 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
@@ -715,7 +715,8 @@ dm_dp_add_mst_connector(struct drm_dp_mst_topology_mgr *mgr,
 
 	connector->vrr_capable_property = master->base.vrr_capable_property;
 	if (connector->vrr_capable_property)
-		drm_connector_attach_vrr_capable_property(connector);
+		drm_object_attach_property(&connector->base,
+					   connector->vrr_capable_property, 0);
 
 	drm_object_attach_property(
 		&connector->base,
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_test.c
index 33082a674d9e..59cfd555e352 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_test.c
@@ -18,6 +18,7 @@
 #include <drm/drm_modes.h>
 #include <drm/drm_modeset_helper_vtables.h>
 #include <drm/drm_property.h>
+#include <drm/display/drm_dp_mst_helper.h>
 #include <linux/hdmi.h>
 #include <linux/i2c.h>
 
@@ -9707,6 +9708,7 @@ dm_test_fs_edid_displayid(struct kunit *test, u8 min_vfreq, u8 max_vfreq)
 	ext[1] = 0x25;
 	ext[2] = 0x00;
 	ext[3] = 9;
+	ext[5] = -(ext[1] + ext[2] + ext[3] + ext[4]);
 	ext[10] = min_vfreq;
 	ext[11] = max_vfreq;
 
@@ -9884,6 +9886,131 @@ static void dm_test_fs_caps_dp_msa_not_allowed(struct kunit *test)
 	KUNIT_EXPECT_FALSE(test, dm_test_fs_caps_capable(ctx));
 }
 
+struct dm_test_mst_vrr_aux {
+	struct drm_dp_mst_port port;
+	u8 port_count;
+	bool fail;
+	unsigned int calls;
+};
+
+static ssize_t dm_test_mst_vrr_transfer(struct drm_dp_aux *aux,
+					struct drm_dp_aux_msg *msg)
+{
+	struct drm_dp_mst_port *port = container_of(aux, struct drm_dp_mst_port, aux);
+	struct dm_test_mst_vrr_aux *mock =
+		container_of(port, struct dm_test_mst_vrr_aux, port);
+
+	mock->calls++;
+	if (mock->fail)
+		return -EIO;
+	if (msg->request != DP_AUX_NATIVE_READ)
+		return -EINVAL;
+	memset(msg->buffer, 0, msg->size);
+	if (msg->address == DP_DOWN_STREAM_PORT_COUNT && msg->size)
+		((u8 *)msg->buffer)[0] = mock->port_count;
+	msg->reply = DP_AUX_NATIVE_REPLY_ACK;
+	return msg->size;
+}
+
+static void dm_test_fs_caps_mst_leaf(struct kunit *test)
+{
+	struct dm_test_fs_caps_ctx *ctx =
+		dm_test_fs_caps_ctx_alloc(test, SIGNAL_TYPE_DISPLAY_PORT_MST);
+	const struct drm_edid *drm_edid = dm_test_fs_edid_displayid(test, 96, 240);
+	struct dm_test_mst_vrr_aux *mock;
+
+	mock = kunit_kzalloc(test, sizeof(*mock), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, mock);
+	mock->port.aux.drm_dev = ctx->drm;
+	mock->port.aux.dev = ctx->drm->dev;
+	mock->port.aux.transfer = dm_test_mst_vrr_transfer;
+	drm_dp_aux_init(&mock->port.aux);
+	ctx->aconnector->mst_output_port = &mock->port;
+
+	mock->port_count = DP_MSA_TIMING_PAR_IGNORED;
+	amdgpu_dm_update_freesync_caps(&ctx->aconnector->base, drm_edid, false);
+	KUNIT_EXPECT_TRUE(test, dm_test_fs_caps_capable(ctx));
+	KUNIT_EXPECT_EQ(test, ctx->aconnector->min_vfreq, 96);
+	KUNIT_EXPECT_EQ(test, ctx->aconnector->max_vfreq, 240);
+	KUNIT_EXPECT_EQ(test, (int)ctx->aconnector->as_type,
+			(int)ADAPTIVE_SYNC_TYPE_NONE);
+
+	/* Root-link caps must not make an unsupported MST leaf capable. */
+	ctx->link->dpcd_caps.allow_invalid_MSA_timing_param = true;
+	mock->port_count = 0;
+	amdgpu_dm_update_freesync_caps(&ctx->aconnector->base, drm_edid, false);
+	KUNIT_EXPECT_FALSE(test, dm_test_fs_caps_capable(ctx));
+
+	mock->fail = true;
+	amdgpu_dm_update_freesync_caps(&ctx->aconnector->base, drm_edid, false);
+	KUNIT_EXPECT_FALSE(test, dm_test_fs_caps_capable(ctx));
+}
+
+struct dm_test_fs_caps_non_mst_param {
+	const char *name;
+	enum signal_type signal;
+	bool pcon;
+	bool displayid_range;
+};
+
+static const struct dm_test_fs_caps_non_mst_param
+dm_test_fs_caps_non_mst_params[] = {
+	{ "dp_displayid_range", SIGNAL_TYPE_DISPLAY_PORT, false, true },
+	{ "dp_pcon", SIGNAL_TYPE_DISPLAY_PORT, true, false },
+	{ "hdmi_type_a", SIGNAL_TYPE_HDMI_TYPE_A, false, false },
+	{ "hdmi_frl", SIGNAL_TYPE_HDMI_FRL, false, false },
+};
+
+KUNIT_ARRAY_PARAM_DESC(dm_test_fs_caps_non_mst,
+		       dm_test_fs_caps_non_mst_params, name);
+
+/**
+ * dm_test_fs_caps_non_mst_unchanged - Ensure non-MST sinks do not query MST AUX
+ * @test: The KUnit test context
+ *
+ * Non-MST FreeSync detection uses its usual EDID and PCON inputs without
+ * issuing the MST-leaf downstream-port AUX query.
+ */
+static void dm_test_fs_caps_non_mst_unchanged(struct kunit *test)
+{
+	const struct dm_test_fs_caps_non_mst_param *param = test->param_value;
+	struct dm_test_fs_caps_ctx *ctx =
+		dm_test_fs_caps_ctx_alloc(test, param->signal);
+	const struct drm_edid *drm_edid = param->displayid_range ?
+		dm_test_fs_edid_displayid(test, 48, 144) :
+		dm_test_fs_edid_amd_vsdb(test, 1, 48, 144);
+	struct dm_test_mst_vrr_aux *mock;
+	struct dpcd_caps *caps = &ctx->link->dpcd_caps;
+	struct adaptive_sync_caps *adaptive_sync_caps =
+		&caps->adaptive_sync_caps;
+	enum adaptive_sync_type expected_type = ADAPTIVE_SYNC_TYPE_NONE;
+
+	mock = kunit_kzalloc(test, sizeof(*mock), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, mock);
+	mock->port.aux.drm_dev = ctx->drm;
+	mock->port.aux.dev = ctx->drm->dev;
+	mock->port.aux.transfer = dm_test_mst_vrr_transfer;
+	mock->fail = true;
+	drm_dp_aux_init(&mock->port.aux);
+	ctx->aconnector->mst_output_port = &mock->port;
+
+	caps->allow_invalid_MSA_timing_param = true;
+	if (param->pcon) {
+		adaptive_sync_caps->dp_adap_sync_caps.bits.ADAPTIVE_SYNC_SDP_SUPPORT = 1;
+		caps->dongle_type = DISPLAY_DONGLE_DP_HDMI_CONVERTER;
+		caps->branch_dev_id = DP_BRANCH_DEVICE_ID_0060AD;
+		expected_type = FREESYNC_TYPE_PCON_IN_WHITELIST;
+	}
+
+	amdgpu_dm_update_freesync_caps(&ctx->aconnector->base, drm_edid, false);
+
+	KUNIT_EXPECT_TRUE(test, dm_test_fs_caps_capable(ctx));
+	KUNIT_EXPECT_EQ(test, (int)ctx->aconnector->as_type,
+			(int)expected_type);
+	KUNIT_EXPECT_EQ(test, ctx->aconnector->pack_sdp_v1_3, param->pcon);
+	KUNIT_EXPECT_EQ(test, mock->calls, 0U);
+}
+
 /**
  * dm_test_fs_caps_edp_replay_mode - Test an eDP panel advertising replay
  * @test: The KUnit test context
@@ -10699,6 +10826,9 @@ static struct kunit_case amdgpu_dm_connector_tests[] = {
 	KUNIT_CASE(dm_test_prune_removes_per_tile),
 	/* dm_validate_stream_and_context */
 	KUNIT_CASE(dm_test_validate_stream_null_stream),
+	KUNIT_CASE(dm_test_fs_caps_mst_leaf),
+	KUNIT_CASE_PARAM(dm_test_fs_caps_non_mst_unchanged,
+			dm_test_fs_caps_non_mst_gen_params),
 	KUNIT_CASE(dm_test_validate_stream_dc_ok_no_pipe),
 	/* amdgpu_dm_connector_to_encoder */
 	KUNIT_CASE(dm_test_to_encoder_no_encoder),
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_mst_types_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_mst_types_test.c
index e624eb55cae1..05decad30510 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_mst_types_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_mst_types_test.c
@@ -1476,6 +1476,8 @@ static void dm_mst_test_add_mst_connector_inherits_props(struct kunit *test)
 	KUNIT_EXPECT_PTR_EQ(test, connector->colorspace_property,
 			    ctx.master->base.colorspace_property);
 	KUNIT_EXPECT_TRUE(test, dm_mst_test_has_prop(connector, connector->max_bpc_property));
+	KUNIT_EXPECT_TRUE(test,
+			  dm_mst_test_has_prop(connector, connector->vrr_capable_property));
 	KUNIT_EXPECT_TRUE(test, dm_mst_test_has_prop(connector, connector->colorspace_property));
 
 	dm_dp_mst_connector_destroy(connector);
-- 
2.56.1

