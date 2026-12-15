Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16CAF606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HadXhARQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABAA71122DE;
	Tue, 15 Dec 2026 21:20:33 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013024.outbound.protection.outlook.com
 [40.93.196.24])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9DD601122D1
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:20:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lk/Lec+AbqU8ZtUn1i1bsw8MJZXrFPu997F7SYTV3If9ns1qlUhIkJYYlYayupB3cc2D5OSa1AR6rJUaC5LHDlp8ndcjfyHiY/wZ7gQESNO9dZ+3vtTZIBfsUFeUfMIOnKBwPJ34/XKzziurY1lSMDf0S547OJTpnh+Yy23Taf0tOOAxzANQVkcLQqn3bGGPvytR1l0K3z/91BAIVcXCA6QK3/BgobHDCa0tXFYQyKTSocIWQu3qqTgKu9TzEECoVcuEX4WZyOIJbMbOThiiLFqsWyftQoQUlqCLMP1ktzCCPdMvMpKU0q3yfkLRSYfTtc5IqJxnFAzMAsVuCBCpIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JGn43q/UT+6f7hZ/f0ycCLaQFbJ/K0wJd35GghnwRhU=;
 b=G21MLBhzf6+LVU0b7THn9L7sJYEDzlpO7+LbXG3kzeJsZAZx7/46uYg0Bi70dIGlqk12II4tz793Eua8iISYjWux1pikRXC/iLr2j3NSOIpPZgDIeW5Q7/E+RqGb4dvK7izB+8Xyq/ZDmb5Q8Pj87/5qMfYuz2iML9SblEZNb3fhW+mE3w4Q2GkX80yCQ6v8DYCHhHoVgE61B4VLVLDlAUnRT8qdBMA1D52U6IexfXugsQXsb9kp7mMw0t9L+4kvvbP3IQTj3bf8YI3Jfnpx1c6Y1ZbX5H28spDcA/hjJxpxHok4XPT8kYpbMatCkJfK14pMnbIoVyXtgI4FIMsmvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JGn43q/UT+6f7hZ/f0ycCLaQFbJ/K0wJd35GghnwRhU=;
 b=HadXhARQjTkWyFtxQBDN0zsI00nnoJDzMyEjdFoxADaVZFjJdZG86C3X2LQj/0dTHQHFQcIht+f7dHB5HHkHGqxx4KuUrtCv5YhUFBbb0AL9suUnctag4A+6JzgDcPy6rMRoBKgM+vwXstC3ZVcb1Wa0kgDkz5mRU1Sz3SQ5CjM=
Received: from MW4PR02CA0010.namprd02.prod.outlook.com (2603:10b6:303:16d::8)
 by SA1PR12MB8967.namprd12.prod.outlook.com (2603:10b6:806:38b::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 21:20:18 +0000
Received: from MWH0EPF000DD30C.namprd05.prod.outlook.com
 (2603:10b6:303:16d:cafe::38) by MW4PR02CA0010.outlook.office365.com
 (2603:10b6:303:16d::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 21:20:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MWH0EPF000DD30C.mail.protection.outlook.com (10.167.249.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:20:17 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:20:11 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, George Zhang <george.zhang@amd.com>
Subject: [PATCH 18/29] drm/amd/display: Disable/enable replay across GPU reset
Date: Tue, 15 Dec 2026 16:15:11 -0500
Message-ID: <62f103a22030ddc8dce9cf32b9d5c2e3baab0356.1797368165.git.dmitry.artemenko@amd.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30C:EE_|SA1PR12MB8967:EE_
X-MS-Office365-Filtering-Correlation-Id: 108a531e-ffa5-4488-2cb1-08df5af1378f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|82310400026|23010399003|1800799024|56012099006|11063799006|22082099003|18002099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261022105027099003|261102130727099003|261102123227099003|261026121527099003|261026140227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: r5WHmqHuE09ZmUGgU3txSjGjxCz4C+z0pQPO89Dvi32KdhhcrLSeuKlgElpJwY2Hu4zQ7jQyVQw5D3BBZDlSLrXMt/VdU3mhg7+DumS88P/Ox4yLBOQqSV/M27+x/hhWC9XY8IHi1LwsDnlf1KPLyF8q6f7FaNaPdW9VdfjGowkOHedKN2oBnc0AdaP6uCiHixdiWPHtSElZTN5CxgzaOBAMABYsEgw4vNCwkM73R++5/zPmcBcZTERQufx1/E78jbPZ1CPkWPp4k1GxTkbwmj/3RIK49mmuJBH1esT3I8ovfnSF+ic2UFEW0jcjlJ14PgS+7s9LWuS6u4zkSg5nsO6/LzvIely8qiaK8L1hlkq2Rv9HLA4HthHnXDtWER/6z30Pt0XxpIMD3OVsEzh0UgfaHfJbYrTEOFZjLwuVnQQRxIBVpXde1mVPBHqj155s1FCRc9K1m5YjbstBUSfQU6SjaWTHkMu5vHsiZ0kRevDJhAdUg4ZV5scyzHu4/lFcKE5UPw3JtJIbnVBQWFdFzFN7MaCXLZDtfRc7CUIFImpCMRgsz84T7kmX3ilDBnFTAhPxc+pPJibL6SOK/QB6DmRsq/HDs9bhRgDEQZrstCrk8ILtD3Wg0lQpe/lL8h1bfe/sBf6ez4S56iQ/dXXM/RS4mCZEh2pbgyzOkihKKRr1rnh5JvDuNkqjRRTY/JSor1J8tyF2jF/7aszdrpKRxg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(82310400026)(23010399003)(1800799024)(56012099006)(11063799006)(22082099003)(18002099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261102130727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 84wqzGphHKDe46jehgE3R7RtE1EiXCmBaDGipjUJ5W1v1b4Yg289ndZsLI7k8Nt5nQcYec/7P5hPTxybyaCnMrzFNJf8ESMeldv7AGdYvDO2dycq6vo3+ye7hsbRlIHkHxnKg9dfQXEuRuwMwExgx5KvfY8z9XEzfyk4sagJrmbcKBrYGqvTVtWdpT/p7yzYGOHGbpsaZZ1RVxNP1k5sChZHfDoTVUEQXBUC1TG2XPiIdXVLd6Paic/BaS8CzDEcIwuLCV8zYwVjZQbOMUaf2alHY0oGcXcl5oA1La2vTRHBuICp00AQO2COeDE8i+pcETh3eluCD6Gt1NSUWaYQQ2igDMpV76Bd/d70zOp1n7oWMneLyzJ22ddjeRB6L5F9SoKAELD7DIMRoJatJbeqdXSvT0LVHiNmy5jvCg/uOjHAtXQ2YXiu5qP11+3hvyir
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:20:17.4496 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 108a531e-ffa5-4488-2cb1-08df5af1378f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD30C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8967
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

From: George Zhang <george.zhang@amd.com>

Replay should be disabled during GPU reset. Since disabling replay
modifies dc_state, disable it before making the cached dc_state.

Since we want the ISM to return to the state it was in before the reset,
add ism_begin/end_reset to commit the BEGIN_UPDATE/END_UPDATE events
instead of using ism_force_full_power.

Also, clearing the link during the reset clears replay_feature_enabled.
We need to setup replay again before activating it during
gpureset_commit_state.

Add dm->adev fixture to the corresponding KUnit test.

Cc: Leo Li <sunpeng.li@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 32 ++++++++++++-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c | 48 +++++++++++++++++++
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_ism.h |  2 +
 .../display/amdgpu_dm/tests/amdgpu_dm_test.c  |  1 +
 4 files changed, 82 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index 83eb5a7a15c6..5d1b199d6a97 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -1728,6 +1728,7 @@ static int dm_suspend(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
 	struct amdgpu_display_manager *dm = &adev->dm;
+	int i;
 
 	if (amdgpu_in_reset(adev)) {
 		enum dc_status res;
@@ -1739,9 +1740,16 @@ static int dm_suspend(struct amdgpu_ip_block *ip_block)
 
 		mutex_lock(&dm->dc_lock);
 
-		amdgpu_dm_ism_force_full_power(dm);
+		amdgpu_dm_ism_begin_reset(dm);
 		dc_allow_idle_optimizations(adev->dm.dc, false);
 
+		for (i = 0; i < dm->dc->current_state->stream_count; i++) {
+			amdgpu_dm_replay_set_event(dm, dm->dc->current_state->streams[i],
+						   true, replay_event_hw_programming, true);
+			amdgpu_dm_psr_set_event(dm, dm->dc->current_state->streams[i],
+						true, psr_event_hw_programming, true);
+		}
+
 		dm->cached_dc_state = dc_state_create_copy(dm->dc->current_state);
 		if (!dm->cached_dc_state) {
 			drm_err(adev_to_drm(adev),
@@ -1922,6 +1930,27 @@ STATIC_IFN_KUNIT void dm_gpureset_commit_state(struct dc_state *dc_state,
 					 &bundle->stream_update,
 					 bundle->surface_updates);
 	}
+
+	// clearing a link resets the replay/psr state, so we need to reprogram it after a reset
+	for (k = 0; k < dc_state->stream_count; k++) {
+		struct dc_stream_state *stream = dc_state->streams[k];
+		struct dc_stream_status *stream_status = dc_stream_get_status(stream);
+		struct amdgpu_crtc *acrtc;
+
+		if (!stream_status)
+			continue;
+
+		acrtc = amdgpu_dm_get_crtc_by_otg_inst(dm->adev, stream_status->primary_otg_inst);
+
+		if (!acrtc)
+			continue;
+
+		amdgpu_dm_link_setup_replay(stream, &acrtc->dm_irq_params.vrr_params);
+		mod_power_notify_mode_change(dm->power_module, stream, false);
+
+		amdgpu_dm_replay_set_event(dm, stream, false, replay_event_hw_programming, false);
+		amdgpu_dm_psr_set_event(dm, stream, false, psr_event_hw_programming, false);
+	}
 }
 EXPORT_IF_KUNIT(dm_gpureset_commit_state);
 
@@ -2096,6 +2125,7 @@ static int dm_resume(struct amdgpu_ip_block *ip_block)
 		dm->cached_dc_state = NULL;
 
 		amdgpu_dm_irq_resume_late(adev);
+		amdgpu_dm_ism_end_reset(dm);
 
 		mutex_unlock(&dm->dc_lock);
 
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
index 2bdd1b78e3ea..ea140d73e6dd 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
@@ -636,6 +636,54 @@ void amdgpu_dm_ism_force_full_power(struct amdgpu_display_manager *dm)
 }
 EXPORT_IF_KUNIT(amdgpu_dm_ism_force_full_power);
 
+void amdgpu_dm_ism_begin_reset(struct amdgpu_display_manager *dm)
+{
+	struct drm_crtc *crtc;
+	struct amdgpu_crtc *acrtc;
+
+	/*
+	 * Caller must hold dc_lock: commit_event() drives the FSM and
+	 * may touch dc state via dc_allow_idle_optimizations() etc.
+	 */
+	lockdep_assert_held(&dm->dc_lock);
+
+	drm_for_each_crtc(crtc, dm->ddev) {
+		acrtc = to_amdgpu_crtc(crtc);
+
+		/*
+		 * During reset, use BEGIN_UPDATE to force the FSM into
+		 * FULL_POWER_BUSY state. This allows ISM to return to its
+		 * previous state after reset is complete
+		 */
+		amdgpu_dm_ism_commit_event(&acrtc->ism,
+					   DM_ISM_EVENT_BEGIN_UPDATE);
+	}
+}
+EXPORT_IF_KUNIT(amdgpu_dm_ism_begin_reset);
+
+void amdgpu_dm_ism_end_reset(struct amdgpu_display_manager *dm)
+{
+	struct drm_crtc *crtc;
+	struct amdgpu_crtc *acrtc;
+
+	/*
+	 * Caller must hold dc_lock: commit_event() drives the FSM and
+	 * may touch dc state via dc_allow_idle_optimizations() etc.
+	 */
+	lockdep_assert_held(&dm->dc_lock);
+
+	drm_for_each_crtc(crtc, dm->ddev) {
+		acrtc = to_amdgpu_crtc(crtc);
+
+		/*
+		 * Use END_UPDATE to return the FSM to its previous state
+		 */
+		amdgpu_dm_ism_commit_event(&acrtc->ism,
+					   DM_ISM_EVENT_END_UPDATE);
+	}
+}
+EXPORT_IF_KUNIT(amdgpu_dm_ism_end_reset);
+
 /**
  * amdgpu_dm_ism_enable - enable the ISM
  *
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.h
index 3cf488b16caa..46f28f884bf0 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.h
@@ -159,6 +159,8 @@ void amdgpu_dm_ism_commit_event(struct amdgpu_dm_ism *ism,
 				enum amdgpu_dm_ism_event event);
 void amdgpu_dm_ism_disable(struct amdgpu_display_manager *dm);
 void amdgpu_dm_ism_force_full_power(struct amdgpu_display_manager *dm);
+void amdgpu_dm_ism_begin_reset(struct amdgpu_display_manager *dm);
+void amdgpu_dm_ism_end_reset(struct amdgpu_display_manager *dm);
 void amdgpu_dm_ism_enable(struct amdgpu_display_manager *dm);
 
 #if IS_ENABLED(CONFIG_DRM_AMD_DC_KUNIT_TEST)
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
index 28ea2f8fbaf6..7aa6dd537a79 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
@@ -3626,6 +3626,7 @@ static void dm_test_gpureset_commit_state_no_streams(struct kunit *test)
 
 	KUNIT_ASSERT_NOT_NULL(test, context);
 	adev->dm.ddev = &adev->ddev;
+	adev->dm.adev = adev;
 
 	dm_gpureset_commit_state(context, &adev->dm);
 }
-- 
2.53.0

