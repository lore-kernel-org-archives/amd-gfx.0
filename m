Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD73D606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BeQmw6nY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7DDB01122AF;
	Tue, 15 Dec 2026 21:15:43 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013022.outbound.protection.outlook.com
 [40.93.201.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0499D1122AF
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:15:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VTHv9Fof7+JJ7uYztkcoiWufIuoA/AQedFkYNKObDh/mTd1Vmbi9QLd7gYsKP6WutEkBP9CwgZC3bVEFLf5lk9s7mVSakyzutvEl4KhI7BUB/ltH4Dw7ljrAswWw9WmvXdMZmT37iLSkl8SsGDEsEV/z/ieX0gNd75UidhuQbH3gIpFuompmL7eeXnMVl5mmhbZ77RVRO3HCdxgF3E8a6pbQ4rh4++QRoFVAVaeUC2sAJv+cIi86lvXuQrjf+fLA4kD0HwsFxkBVfADQjMzQS7YVE6hjdlw0ZyiVxOkAlOaLUAa3m4p0pHRpinMfk8OJa9Gc60L/RUPqmfcbiis3EQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VLA74LYVdPTTfIMgC9w30HQV0cNpAP7uwu33O1lDNbQ=;
 b=vxxk4YNCrLe20UImKHxlmJ/uH48smvHloNuhkN1aPAlC2jSnpttO9MLFYUF1UuMTMiQjJfVU+BsNLHMOp/duYGaiXAKAXrbbtI8B0SNGAzoOQ6rGqT+xtGNkAR7fjLdBr2Yb3CHNGgGCCJ0PfEEQlENnoi1tjGsdM2B0NX9aGx/XYEdQs3ypis/0K2Lz8LXwexGGMwQWIzfEUexfT9E5MxjVRyhX5AHUpRkaUykumEoUhjhrEFNXIOEtM0q3B3XLWzPzxmSFPxszjQSi6MNQJYB9wNIGVupvLeMM3G5ImmGP0TjCAGWSR8dQvgOnaN/U7zYFyYVhHTwMrmMpN7/W+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VLA74LYVdPTTfIMgC9w30HQV0cNpAP7uwu33O1lDNbQ=;
 b=BeQmw6nYhVaScKSFXbnBnYRYZF6L1UNNJHz7iHE5tG8tJX7T0wLTkGDbk4pn9LlWAzEY7QzPqZJ7wxWhTcjf64eMbG1N9qpp7CiWffSoT/LMapYmApQeDZHF4WQdCJGfDAmEqUf+5d7ryLTCfiXSXsoZhnE1C9Kkc5T2tpn8Wew=
Received: from CH2PR19CA0017.namprd19.prod.outlook.com (2603:10b6:610:4d::27)
 by PH9PR12MB468031.namprd12.prod.outlook.com (2603:10b6:510:415::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 21:15:34 +0000
Received: from DS2PEPF00006E1F.namprd05.prod.outlook.com
 (2603:10b6:610:4d:cafe::94) by CH2PR19CA0017.outlook.office365.com
 (2603:10b6:610:4d::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 21:15:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00006E1F.mail.protection.outlook.com (10.167.23.212) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:15:33 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:15:32 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Chenyu Chen <chen-yu.chen@amd.com>, Mario Limonciello
 <mario.limonciello@amd.com>
Subject: [PATCH 04/29] drm/amd/display: Use the same ABM check for
 panel_power_savings
Date: Tue, 15 Dec 2026 16:14:57 -0500
Message-ID: <0a99ae15354a689dd3076c331fd82ac758667e3d.1797368165.git.dmitry.artemenko@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E1F:EE_|PH9PR12MB468031:EE_
X-MS-Office365-Filtering-Correlation-Id: 6ceb2e32-3fdc-4d08-a1e1-08df5af08e84
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|18002099003|22082099003|10067099003|261009223027099003|261021121427099003|261021123027099003|261102130727099003|261102123227099003|261022105027099003|261026140227099003|261028144727099003|261022075727099003|261026121527099003|6133799003|5023799004|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: fAkTy7IsXUuA1TUr1m6AvyeLnGxPckN0pa/R2a78+Le9MxNyfv+UVDZ9u7Go9qYMQ4b+dBFJLpNtff2RoqcQ1RIWXjwmgls969k86HUZxzXpWmAID1rcadN21hA3vjKrmC8Qg53xpXx9hr6PY/NIeO4JQK48wqLpqccW7PtEzMngwNGipY1SB/dH88b/eszQv2o5//IuWRqX8/qbhxf0XgF7I98OPLB3Ux0MO2B+IHQPwz+Qqw0km0XLtuAN1sxDFegO2c/k3YB1IezpxVWjHCV1J2nVynM3f7IRHUdWliAVAaubARvqTMNtoZsC0RwH4UEvwRFB2w/FJAORK2Fn/zLk3SMlbYYhp4Aay7NuNiL27yd3Lm2p4auW3u+/+XvpZuIYpYcbARQn1Hkdi7RRUeLBKfl7OAdX0pf41XZ2ME9SFDU74lGqHh4bC3BO2N58MpGfpZvC4iOHUV2iH+3wY6kJs6z9umYv7cj5N6bqLpn8/Qltw46nzRc7imp3Zy6DoHm83xBKOqpVqVrtyueMbOvymkP1nK4AioCJ2ek5B9jbClXB+hfOcdNcOdRCLea1MvR94q8WogKPkoCd3CMAs5I4umwjAfzGSAqbZhCXmhdxzNO7F1BweWOKUSzHRoGMj9ryjANGnBCA4VL77sli17beB7FrTQPfgmHHtg0YrOtua8S1BdRWujWsvw5g2wf5NiozTaVDjBg/Cf/k1vOTOA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102130727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(261022075727099003)(261026121527099003)(6133799003)(5023799004)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: bTaGc/C42Xb5/M5Lh+aFHG5XtQBE0X50lL/GJvN2T2LkrzfFKuvyBuBixkZ98tDk6HLpe2Uz/T+4A0D2KiBRkrYrU7H+cAdeO/7JpmFvlPiwMtLvyXohsZRinNB1zxfpkbPKq0OW+q/foS+nJ5dBTSlYJVx4/SzPrS0xsRJ+wyjCf2726jOEZw2bX68CYCx1PF3wYDGNf7Oxchfnnw4SNF+/xVoDJrb+9F6k29iqJOQN8wMHDmlyU5hS+kABxNeevgQPnBIzPt2BJOV9s2jL49xM60FU/YTp1M0+U4fO63TDbhr9u1Rq0wqGyJq2PFj9FP1cx4b6X4U03cmysTwJAkF7PZqSChn8NTO9L11YmbiZvTVL59KLqz/RTDybCBh10KHxNe+SHWWgWsHVqg3+Lby+PcR7NvJSWOFzc/VOfQdlV1nt3Ug2/o6Y7nNRnhq8
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:15:33.8782 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6ceb2e32-3fdc-4d08-a1e1-08df5af08e84
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00006E1F.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH9PR12MB468031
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

From: Chenyu Chen <chen-yu.chen@amd.com>

[Why]
The panel_power_savings sysfs file has its own check: an eDP connector
with an LCD panel or CACP support. It never looked at the firmware, so
on a chip with no ABM firmware running the file is there and writing
it does nothing. Its panel check also isn't the one the ABM property
uses now, so the two can disagree about the same panel.

[How]
After the existing abmlevel and eDP checks, decide with
amdgpu_dm_abm_supported(), the same helper the ABM property uses.

This changes two things on purpose:

- Devices with no ABM firmware running lose panel_power_savings.
- MiniLED panels without CACP gain it. DC already runs ABM on MiniLED
  (dmub_abm_feature_support() treats it like LCD), so writes to the
  file now take effect. Userspace such as power-profiles-daemon may
  start writing it once it shows up, so ABM can kick in on these
  machines without the user doing anything.

Add KUnit tests for amdgpu_dm_should_create_sysfs(): no file for an
LCD panel without ABM firmware, with a stopped DMCU, or with DMUB plus
a stopped DMCU, and no file for an unknown panel type; a file for an
LCD panel with a running DMCU and for a MiniLED panel. Give the
existing tests firmware so each one only depends on the condition it
is named after.

Fixes: 63d0b87213a0 ("drm/amd/display: add panel_power_savings sysfs entry to eDP connectors")
Fixes: 7b0cc3085216 ("drm/amd/display: Enable CACP on Linux")
Cc: Mario Limonciello <mario.limonciello@amd.com>
Signed-off-by: Chenyu Chen <chen-yu.chen@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 .../display/amdgpu_dm/amdgpu_dm_backlight.c   |   7 +-
 .../tests/amdgpu_dm_backlight_test.c          | 160 +++++++++++++++++-
 2 files changed, 158 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
index 5cd0e230530f..8aeec86d0725 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
@@ -757,18 +757,13 @@ const struct attribute_group amdgpu_group = {
 bool
 amdgpu_dm_should_create_sysfs(struct amdgpu_dm_connector *amdgpu_dm_connector)
 {
-	struct dc_link *link = amdgpu_dm_connector->dc_link;
-
 	if (amdgpu_dm_abm_level >= 0)
 		return false;
 
 	if (amdgpu_dm_connector->base.connector_type != DRM_MODE_CONNECTOR_eDP)
 		return false;
 
-	if (link->panel_type != PANEL_TYPE_LCD && !link->panel_config.cacp.cacp_supported)
-		return false;
-
-	return true;
+	return amdgpu_dm_abm_supported(amdgpu_dm_connector);
 }
 EXPORT_IF_KUNIT(amdgpu_dm_should_create_sysfs);
 
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_backlight_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_backlight_test.c
index bd237f4eeae0..fa07d620e1aa 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_backlight_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_backlight_test.c
@@ -66,6 +66,7 @@ enum dm_backlight_test_abm_fw {
 	DM_BACKLIGHT_TEST_ABM_FW_DMUB,
 	DM_BACKLIGHT_TEST_ABM_FW_DMCU_RUNNING,
 	DM_BACKLIGHT_TEST_ABM_FW_DMCU_STOPPED,
+	DM_BACKLIGHT_TEST_ABM_FW_DMUB_DMCU_STOPPED,
 };
 
 static bool dm_backlight_test_dmcu_running(struct dmcu *dmcu)
@@ -97,13 +98,16 @@ static void setup_test_abm_fw(struct kunit *test, struct amdgpu_device *adev,
 	KUNIT_ASSERT_NOT_NULL(test, pool);
 	dc->res_pool = pool;
 
-	switch (fw) {
-	case DM_BACKLIGHT_TEST_ABM_FW_DMUB:
+	if (fw == DM_BACKLIGHT_TEST_ABM_FW_DMUB ||
+	    fw == DM_BACKLIGHT_TEST_ABM_FW_DMUB_DMCU_STOPPED) {
 		dc->ctx->dmub_srv = kunit_kzalloc(test, sizeof(*dc->ctx->dmub_srv), GFP_KERNEL);
 		KUNIT_ASSERT_NOT_NULL(test, dc->ctx->dmub_srv);
-		break;
+	}
+
+	switch (fw) {
 	case DM_BACKLIGHT_TEST_ABM_FW_DMCU_RUNNING:
 	case DM_BACKLIGHT_TEST_ABM_FW_DMCU_STOPPED:
+	case DM_BACKLIGHT_TEST_ABM_FW_DMUB_DMCU_STOPPED:
 		dmcu = kunit_kzalloc(test, sizeof(*dmcu), GFP_KERNEL);
 		KUNIT_ASSERT_NOT_NULL(test, dmcu);
 		dmcu->funcs = fw == DM_BACKLIGHT_TEST_ABM_FW_DMCU_RUNNING ?
@@ -112,6 +116,7 @@ static void setup_test_abm_fw(struct kunit *test, struct amdgpu_device *adev,
 		pool->dmcu = dmcu;
 		break;
 	case DM_BACKLIGHT_TEST_ABM_FW_NONE:
+	case DM_BACKLIGHT_TEST_ABM_FW_DMUB:
 		break;
 	}
 
@@ -1716,6 +1721,9 @@ static void dm_test_update_connector_ext_caps_force_pwm(struct kunit *test)
 /**
  * dm_test_should_create_sysfs_abm_forced - Test forced ABM disables sysfs
  * @test: The KUnit test context
+ *
+ * A panel that can do ABM must still not expose the sysfs interface when the
+ * module parameter forces a level.
  */
 static void dm_test_should_create_sysfs_abm_forced(struct kunit *test)
 {
@@ -1724,7 +1732,9 @@ static void dm_test_should_create_sysfs_abm_forced(struct kunit *test)
 
 	amdgpu_dm_set_abm_level_param(1);
 	setup_test_connector(test, &fixture, 0, SIGNAL_TYPE_EDP);
+	setup_test_abm_fw(test, fixture.adev, DM_BACKLIGHT_TEST_ABM_FW_DMUB);
 	fixture.aconnector->base.connector_type = DRM_MODE_CONNECTOR_eDP;
+	fixture.link->panel_type = PANEL_TYPE_LCD;
 
 	KUNIT_EXPECT_FALSE(test, amdgpu_dm_should_create_sysfs(fixture.aconnector));
 
@@ -1760,6 +1770,7 @@ static void dm_test_should_create_sysfs_no_backlight_index(struct kunit *test)
 
 	amdgpu_dm_set_abm_level_param(-1);
 	setup_test_connector(test, &fixture, -1, SIGNAL_TYPE_EDP);
+	setup_test_abm_fw(test, fixture.adev, DM_BACKLIGHT_TEST_ABM_FW_DMUB);
 	fixture.aconnector->base.connector_type = DRM_MODE_CONNECTOR_eDP;
 	fixture.link->panel_type = PANEL_TYPE_LCD;
 
@@ -1782,6 +1793,7 @@ static void dm_test_should_create_sysfs_oled_no_cacp(struct kunit *test)
 
 	amdgpu_dm_set_abm_level_param(-1);
 	setup_test_connector(test, &fixture, 0, SIGNAL_TYPE_EDP);
+	setup_test_abm_fw(test, fixture.adev, DM_BACKLIGHT_TEST_ABM_FW_DMUB);
 	fixture.aconnector->base.connector_type = DRM_MODE_CONNECTOR_eDP;
 	fixture.link->panel_type = PANEL_TYPE_OLED;
 	fixture.link->panel_config.cacp.cacp_supported = false;
@@ -1805,6 +1817,7 @@ static void dm_test_should_create_sysfs_oled_cacp(struct kunit *test)
 
 	amdgpu_dm_set_abm_level_param(-1);
 	setup_test_connector(test, &fixture, 0, SIGNAL_TYPE_EDP);
+	setup_test_abm_fw(test, fixture.adev, DM_BACKLIGHT_TEST_ABM_FW_DMUB);
 	fixture.aconnector->base.connector_type = DRM_MODE_CONNECTOR_eDP;
 	fixture.link->panel_type = PANEL_TYPE_OLED;
 	fixture.link->panel_config.cacp.cacp_supported = true;
@@ -1825,6 +1838,7 @@ static void dm_test_should_create_sysfs_lcd_panel(struct kunit *test)
 
 	amdgpu_dm_set_abm_level_param(-1);
 	setup_test_connector(test, &fixture, 0, SIGNAL_TYPE_EDP);
+	setup_test_abm_fw(test, fixture.adev, DM_BACKLIGHT_TEST_ABM_FW_DMUB);
 	fixture.aconnector->base.connector_type = DRM_MODE_CONNECTOR_eDP;
 	fixture.link->panel_type = PANEL_TYPE_LCD;
 
@@ -1833,6 +1847,140 @@ static void dm_test_should_create_sysfs_lcd_panel(struct kunit *test)
 	amdgpu_dm_set_abm_level_param(saved_abm_level);
 }
 
+/**
+ * dm_test_should_create_sysfs_lcd_no_fw - Test LCD without ABM firmware disables sysfs
+ * @test: The KUnit test context
+ *
+ * ABM is run by DMUB or DMCU firmware. A device that has neither must not
+ * expose the sysfs interface.
+ */
+static void dm_test_should_create_sysfs_lcd_no_fw(struct kunit *test)
+{
+	struct dm_backlight_connector_fixture fixture = {};
+	int saved_abm_level = amdgpu_dm_get_abm_level_param();
+
+	amdgpu_dm_set_abm_level_param(-1);
+	setup_test_connector(test, &fixture, 0, SIGNAL_TYPE_EDP);
+	setup_test_abm_fw(test, fixture.adev, DM_BACKLIGHT_TEST_ABM_FW_NONE);
+	fixture.aconnector->base.connector_type = DRM_MODE_CONNECTOR_eDP;
+	fixture.link->panel_type = PANEL_TYPE_LCD;
+
+	KUNIT_EXPECT_FALSE(test, amdgpu_dm_should_create_sysfs(fixture.aconnector));
+
+	amdgpu_dm_set_abm_level_param(saved_abm_level);
+}
+
+/**
+ * dm_test_should_create_sysfs_lcd_dmcu_running - Test LCD with running DMCU enables sysfs
+ * @test: The KUnit test context
+ *
+ * A device without DMUB but with running DMCU firmware can do ABM.
+ */
+static void dm_test_should_create_sysfs_lcd_dmcu_running(struct kunit *test)
+{
+	struct dm_backlight_connector_fixture fixture = {};
+	int saved_abm_level = amdgpu_dm_get_abm_level_param();
+
+	amdgpu_dm_set_abm_level_param(-1);
+	setup_test_connector(test, &fixture, 0, SIGNAL_TYPE_EDP);
+	setup_test_abm_fw(test, fixture.adev, DM_BACKLIGHT_TEST_ABM_FW_DMCU_RUNNING);
+	fixture.aconnector->base.connector_type = DRM_MODE_CONNECTOR_eDP;
+	fixture.link->panel_type = PANEL_TYPE_LCD;
+
+	KUNIT_EXPECT_TRUE(test, amdgpu_dm_should_create_sysfs(fixture.aconnector));
+
+	amdgpu_dm_set_abm_level_param(saved_abm_level);
+}
+
+/**
+ * dm_test_should_create_sysfs_lcd_dmcu_stopped - Test LCD with stopped DMCU disables sysfs
+ * @test: The KUnit test context
+ *
+ * A DMCU whose firmware was not loaded cannot do ABM.
+ */
+static void dm_test_should_create_sysfs_lcd_dmcu_stopped(struct kunit *test)
+{
+	struct dm_backlight_connector_fixture fixture = {};
+	int saved_abm_level = amdgpu_dm_get_abm_level_param();
+
+	amdgpu_dm_set_abm_level_param(-1);
+	setup_test_connector(test, &fixture, 0, SIGNAL_TYPE_EDP);
+	setup_test_abm_fw(test, fixture.adev, DM_BACKLIGHT_TEST_ABM_FW_DMCU_STOPPED);
+	fixture.aconnector->base.connector_type = DRM_MODE_CONNECTOR_eDP;
+	fixture.link->panel_type = PANEL_TYPE_LCD;
+
+	KUNIT_EXPECT_FALSE(test, amdgpu_dm_should_create_sysfs(fixture.aconnector));
+
+	amdgpu_dm_set_abm_level_param(saved_abm_level);
+}
+
+/**
+ * dm_test_should_create_sysfs_lcd_dmub_dmcu_stopped - Test stopped DMCU with DMUB disables sysfs
+ * @test: The KUnit test context
+ *
+ * DC drives ABM through DMCU on a device that has one, even when DMUB is
+ * also present. If that DMCU is not running, ABM does nothing.
+ */
+static void dm_test_should_create_sysfs_lcd_dmub_dmcu_stopped(struct kunit *test)
+{
+	struct dm_backlight_connector_fixture fixture = {};
+	int saved_abm_level = amdgpu_dm_get_abm_level_param();
+
+	amdgpu_dm_set_abm_level_param(-1);
+	setup_test_connector(test, &fixture, 0, SIGNAL_TYPE_EDP);
+	setup_test_abm_fw(test, fixture.adev, DM_BACKLIGHT_TEST_ABM_FW_DMUB_DMCU_STOPPED);
+	fixture.aconnector->base.connector_type = DRM_MODE_CONNECTOR_eDP;
+	fixture.link->panel_type = PANEL_TYPE_LCD;
+
+	KUNIT_EXPECT_FALSE(test, amdgpu_dm_should_create_sysfs(fixture.aconnector));
+
+	amdgpu_dm_set_abm_level_param(saved_abm_level);
+}
+
+/**
+ * dm_test_should_create_sysfs_miniled - Test MiniLED panel enables sysfs
+ * @test: The KUnit test context
+ *
+ * A MiniLED panel has a backlight, so it can do ABM without CACP support.
+ */
+static void dm_test_should_create_sysfs_miniled(struct kunit *test)
+{
+	struct dm_backlight_connector_fixture fixture = {};
+	int saved_abm_level = amdgpu_dm_get_abm_level_param();
+
+	amdgpu_dm_set_abm_level_param(-1);
+	setup_test_connector(test, &fixture, 0, SIGNAL_TYPE_EDP);
+	setup_test_abm_fw(test, fixture.adev, DM_BACKLIGHT_TEST_ABM_FW_DMUB);
+	fixture.aconnector->base.connector_type = DRM_MODE_CONNECTOR_eDP;
+	fixture.link->panel_type = PANEL_TYPE_MINILED;
+
+	KUNIT_EXPECT_TRUE(test, amdgpu_dm_should_create_sysfs(fixture.aconnector));
+
+	amdgpu_dm_set_abm_level_param(saved_abm_level);
+}
+
+/**
+ * dm_test_should_create_sysfs_unknown_panel - Test unknown panel type disables sysfs
+ * @test: The KUnit test context
+ *
+ * A panel whose type is not determined must not expose the sysfs interface.
+ */
+static void dm_test_should_create_sysfs_unknown_panel(struct kunit *test)
+{
+	struct dm_backlight_connector_fixture fixture = {};
+	int saved_abm_level = amdgpu_dm_get_abm_level_param();
+
+	amdgpu_dm_set_abm_level_param(-1);
+	setup_test_connector(test, &fixture, 0, SIGNAL_TYPE_EDP);
+	setup_test_abm_fw(test, fixture.adev, DM_BACKLIGHT_TEST_ABM_FW_DMUB);
+	fixture.aconnector->base.connector_type = DRM_MODE_CONNECTOR_eDP;
+	fixture.link->panel_type = PANEL_TYPE_NONE;
+
+	KUNIT_EXPECT_FALSE(test, amdgpu_dm_should_create_sysfs(fixture.aconnector));
+
+	amdgpu_dm_set_abm_level_param(saved_abm_level);
+}
+
 /* Tests for amdgpu_dm_setup_backlight_device() */
 
 /**
@@ -2266,6 +2414,12 @@ static struct kunit_case dm_backlight_test_cases[] = {
 	KUNIT_CASE(dm_test_should_create_sysfs_oled_no_cacp),
 	KUNIT_CASE(dm_test_should_create_sysfs_oled_cacp),
 	KUNIT_CASE(dm_test_should_create_sysfs_lcd_panel),
+	KUNIT_CASE(dm_test_should_create_sysfs_lcd_no_fw),
+	KUNIT_CASE(dm_test_should_create_sysfs_lcd_dmcu_running),
+	KUNIT_CASE(dm_test_should_create_sysfs_lcd_dmcu_stopped),
+	KUNIT_CASE(dm_test_should_create_sysfs_lcd_dmub_dmcu_stopped),
+	KUNIT_CASE(dm_test_should_create_sysfs_miniled),
+	KUNIT_CASE(dm_test_should_create_sysfs_unknown_panel),
 	/* amdgpu_dm_setup_backlight_device */
 	KUNIT_CASE(dm_test_setup_backlight_device_non_edp),
 	KUNIT_CASE(dm_test_setup_backlight_device_connection_none),
-- 
2.53.0

