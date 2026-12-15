Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A28F606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FHUg6NWt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3CDB91122A5;
	Tue, 15 Dec 2026 21:11:16 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013066.outbound.protection.outlook.com
 [40.93.201.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B9C71122A5
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:11:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ktTi07ihlSKEhH0Pr8ZQ8/KwtJG3lPMSrH7Wdog/IRImMl0djGw2RwkabVpgs9SvnBIEPOlxM0Js+ve9+2Feu/QwT2Mskhot4BE4qZrSpokvM2AwsRV8bxdVp5CElNMCLe8BNeBx5ydSDxjeowu+imd6t67MWTAPhniYybWhVNv94ylUkzZ7m63TG4S6yIfACuMugXX/anj1xUqB3XrQL6/I/izkZuYvSEX4+g/gzTzICCt3YiOpMx55eyj6pcu+nS6QbS++jJrKSwnZgQxk3m0Qqo7FDm2dufciWunYj+IFCFfAHBxhbP+pU7SWF2QDw75aBdFyxu1AcTEptzD16Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BmLZz2XNGh7zQfJTQu430D3y8hnf9eFeyjxZyNkVTvw=;
 b=t4I5+83x4wpG6Yis2kdx0F+isXScLAACKaoQZwWD2VEsx6cZBh796Axv1A6OeSZWmBRdoXwnZR/Y1ZxxnxO0wII+VQJeFoKSaj4SC5WbFrbO9rX4JxI2Ok0TBaSzfR3lc/3VPadKYv2yAY7vGQ5d7wtaEmOt3R6hI1TT7YCEvTnPEz92HdkaVct40Jy3/TwRRi0ik/WE+8844iP2aJ8OpOMIHN8pPd1Yd7OgPsmbGqwfd8+7oH9YMu668WicICGuvkE9O8kKIh+fUIjYYPXQePVmo2tBE65XKIbrVlS8JIemeknHzvRD3qzNff6OIDlILd9ZIQBp7y+IfHrRjZ+vDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BmLZz2XNGh7zQfJTQu430D3y8hnf9eFeyjxZyNkVTvw=;
 b=FHUg6NWtXc21XgsexHzo7N6kQRfkIOOuJykADmfDwiUZwsyLYEfop5LECkwpLEORC57oA2Xks0qV56oRYUpfhzlOR62BD29PHz0ybUNUAh6eULPWA76a8wmhKz0i+sThB+lrLVVKoJYEDzlNmTYV6M1j50LAj6KTgDdvHDs8QVg=
Received: from CYXP220CA0008.NAMP220.PROD.OUTLOOK.COM (2603:10b6:930:ee::15)
 by CY3PR12MB9702.namprd12.prod.outlook.com (2603:10b6:930:103::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 21:11:00 +0000
Received: from CY7PEPF000000F5.namprd05.prod.outlook.com
 (2603:10b6:930:ee:cafe::ac) by CYXP220CA0008.outlook.office365.com
 (2603:10b6:930:ee::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 21:11:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY7PEPF000000F5.mail.protection.outlook.com (10.167.247.153) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:10:59 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:10:57 -0600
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
Subject: [PATCH 03/29] drm/amd/display: Only offer the ABM property when ABM
 can work
Date: Tue, 15 Dec 2026 16:08:22 -0500
Message-ID: <454cb06e5a795ac64bbc8cf515f7e58274d10e10.1797368165.git.dmitry.artemenko@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F5:EE_|CY3PR12MB9702:EE_
X-MS-Office365-Filtering-Correlation-Id: 2d752184-8d52-449d-827a-08df5aefeb38
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|56012099006|11063799006|5023799004|261009223027099003|3023799007|18002099003|22082099003|260925021911599003|260925022911599003|260925021311599003|261026121527099003|261102123227099003|261022075727099003|261021123027099003|261102130727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: H2UWRFM8m/oVPYRhN40h5q6kDA9OBDujXR7GPeBFee/U2gE2eDs83hbhab9ErZT+oNQWptx0iH9nbBLUFTw2EEiAPTmhEnr9p73HErwM3DavkxlX2y+jmM4Ktos7O12/xExENXgw7LuXfIi1xcKj5wrYcyZu/orn7xO46N0CObai3xJFMA+XS1iCoGbUK/WxilkljrCQrKfnoFWuNSyOQQwvzOHoRHOw3/QHYhlOeU5LeXAaziZ00Mksl0O0Li1195D6xC8AT5/bVj6VlWzjgPISxGIKSlHh/unA+/gwrOyI5AGa4gt7wg0htLWjnsT9Svl2pwT9gnQL+7663thM4zdJd35S317EhDKP8ls5EvODMzEmqKA7qovEuWQYfxnUQqYumRrTZzA3BMUdhFYLmDyjpZjOGTRE7NMeQeCpKY25Pr2ZV74ZQD9jSUOubHTXDOCGPFM3ZuUQna/6hDADPEPu/Dyq0zCMPdRcrIRiM4wkgQSgdxs8keUryFCIVZH5v2FZOMMVKBxuEZkBjVlIBLyX/DFeDJuUcrNpM78HJcpiyOF3HsSzC2Ipnj7XXa6mtskUivMStVVm3NruwgZsYFjKKBLS5mvjTfcthOk3cM/Ooz/if1RLPjXfVoDAL+JI8jNEObLCfFSNZ3/wl9S5M+Bq8jMcKSg9DAyp61hBhL/hnKQTUATy+4oqGhhkeFDNGYZBucLK+Lalz54ePsmONw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(56012099006)(11063799006)(5023799004)(261009223027099003)(3023799007)(18002099003)(22082099003)(260925021911599003)(260925022911599003)(260925021311599003)(261026121527099003)(261102123227099003)(261022075727099003)(261021123027099003)(261102130727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: BFjP63Knl1XJT8Ly2O2M7TTHqMZe6M4w8Iy8uWK/DNeYhP+jI48JNPhpHCrFi6ONcNLTcgBrJVOxcHBCiF6T8wUeig9Mmkhsx1+y4Kqs2wytG1zzNLvXwW3cq98KVnVXrMCx8oQzc3NAZAB6kgsM7i/dRLff//WbSg8hdciM4BFw2/Frs2GZeJIwIze+flRRzpPk/DzeqE9qTyxR5Nn95OQALTCfZgc+3MXgh0iddAAo0Ei1eaBqGg79ALZxJWt0c88+Qc/KNgQLjClCWKuo6J15n4DaBpc23pB1dF2zH2iNvt6wK/wZku8Dfl1iRA1hK51+7cv133NOYuJmmhoSxiKNocU+meSxOImdVik7+jA/4zawqxVY+msVdOVfDieyF5pIRdJfaPm3QzImbidUNW+WhRVDm/1PdrPkWfRANfBLHq6DB6Tl7CGOtvfXQqaN
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:10:59.9038 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d752184-8d52-449d-827a-08df5aefeb38
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY7PEPF000000F5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9702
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
Right now every eDP and LVDS panel gets the "adaptive backlight
modulation" property unless the abmlevel module parameter is set.
Nothing checks whether anything will actually act on it, so on some
machines the property is there, writes to it succeed, and nothing
happens:

- chips with no DMUB and no DMCU, or with a DMCU that isn't running
- OLED panels without CACP support
- LVDS panels on chips that only have DMUB, because the DMUB path only
  sends ABM commands for eDP

Compositors have started checking this property to decide whether to
show a power saving switch in Settings. On these machines users get a
switch that does nothing.

Before the property was dropped in 2024 it was only attached when
DMUB or DMCU firmware was around. When it came back, that check didn't
come back with it, and enabling CACP later dropped the OLED exclusion
too.

[How]
Add amdgpu_dm_abm_supported(), which tells whether ABM can work on a
connector:

- The panel supports CACP, or it's an LCD or MiniLED panel. This is
  the same rule DC uses in dmub_abm_feature_support().
- The firmware that runs ABM is there. DC goes through the DMCU
  whenever the chip has one, even if DMUB is there as well, so check
  the DMCU in that case and DMUB otherwise.
- On the DMUB path, the panel is eDP.

Only attach the property when that returns true. The abmlevel check
stays where it was.

Add KUnit tests for amdgpu_dm_setup_backlight_device(): the property
is not attached for an OLED panel without CACP, without ABM firmware,
when abmlevel forces a level, or for an LVDS panel on a DMUB-only
device, and it is attached for an LVDS panel with a running DMCU.
Move the setup of the existing ABM property test into a helper so the
new tests can share it, and give that test DMUB firmware.

Fixes: 1454642960b0 ("drm/amd: Re-introduce property to control adaptive backlight modulation")
Fixes: 7b0cc3085216 ("drm/amd/display: Enable CACP on Linux")
Cc: Mario Limonciello <mario.limonciello@amd.com>
Signed-off-by: Chenyu Chen <chen-yu.chen@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 .../display/amdgpu_dm/amdgpu_dm_backlight.c   |  27 +-
 .../tests/amdgpu_dm_backlight_test.c          | 294 +++++++++++++++++-
 2 files changed, 303 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
index eabda0174f58..5cd0e230530f 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
@@ -530,6 +530,25 @@ void amdgpu_dm_update_connector_ext_caps(struct amdgpu_dm_connector *aconnector)
 }
 EXPORT_IF_KUNIT(amdgpu_dm_update_connector_ext_caps);
 
+static bool amdgpu_dm_abm_supported(struct amdgpu_dm_connector *aconnector)
+{
+	struct amdgpu_device *adev = drm_to_adev(aconnector->base.dev);
+	struct dc_link *link = aconnector->dc_link;
+	struct dc *dc = adev->dm.dc;
+
+	if (!link->panel_config.cacp.cacp_supported &&
+	    link->panel_type != PANEL_TYPE_LCD &&
+	    link->panel_type != PANEL_TYPE_MINILED)
+		return false;
+
+	/* DC drives ABM through DMCU if there is one, and through DMUB otherwise */
+	if (dc->res_pool->dmcu)
+		return dc_is_dmcu_initialized(dc);
+
+	/* The DMUB path only sends ABM commands for eDP panels */
+	return dc->ctx->dmub_srv && link->connector_signal == SIGNAL_TYPE_EDP;
+}
+
 void amdgpu_dm_setup_backlight_device(struct amdgpu_display_manager *dm,
 			    struct amdgpu_dm_connector *aconnector)
 {
@@ -553,11 +572,11 @@ void amdgpu_dm_setup_backlight_device(struct amdgpu_display_manager *dm,
 
 	amdgpu_dm_update_connector_ext_caps(aconnector);
 
-	/* Offer ABM property when user didn't turn off by module parameter.
-	 * OLED panels are included to support CACP (Content Adaptive
-	 * Contrast and Power) feature via set_abm_level.
+	/* Offer ABM property when user didn't turn off by module parameter
+	 * and the panel can do ABM or CACP (Content Adaptive Contrast and
+	 * Power), which is also controlled via set_abm_level.
 	 */
-	if (amdgpu_dm_abm_level < 0)
+	if (amdgpu_dm_abm_level < 0 && amdgpu_dm_abm_supported(aconnector))
 		drm_object_attach_property(&aconnector->base.base,
 					   dm->adev->mode_info.abm_level_property,
 					   ABM_SYSFS_CONTROL);
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_backlight_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_backlight_test.c
index 26d55e8935d5..bd237f4eeae0 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_backlight_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_backlight_test.c
@@ -20,6 +20,8 @@
 
 #include "dc.h"
 #include "dc_dmub_srv.h"
+#include "dc/inc/core_types.h"
+#include "dc/inc/hw/dmcu.h"
 #include "amdgpu.h"
 #include "amdgpu_display.h"
 #include "amdgpu_mode.h"
@@ -59,6 +61,63 @@ static void setup_test_connector(struct kunit *test,
 	fixture->link->connector_signal = signal;
 }
 
+enum dm_backlight_test_abm_fw {
+	DM_BACKLIGHT_TEST_ABM_FW_NONE,
+	DM_BACKLIGHT_TEST_ABM_FW_DMUB,
+	DM_BACKLIGHT_TEST_ABM_FW_DMCU_RUNNING,
+	DM_BACKLIGHT_TEST_ABM_FW_DMCU_STOPPED,
+};
+
+static bool dm_backlight_test_dmcu_running(struct dmcu *dmcu)
+{
+	return true;
+}
+
+static bool dm_backlight_test_dmcu_stopped(struct dmcu *dmcu)
+{
+	return false;
+}
+
+static const struct dmcu_funcs dm_backlight_test_dmcu_running_funcs = {
+	.is_dmcu_initialized = dm_backlight_test_dmcu_running,
+};
+
+static const struct dmcu_funcs dm_backlight_test_dmcu_stopped_funcs = {
+	.is_dmcu_initialized = dm_backlight_test_dmcu_stopped,
+};
+
+static void setup_test_abm_fw(struct kunit *test, struct amdgpu_device *adev,
+			      enum dm_backlight_test_abm_fw fw)
+{
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct resource_pool *pool;
+	struct dmcu *dmcu;
+
+	pool = kunit_kzalloc(test, sizeof(*pool), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, pool);
+	dc->res_pool = pool;
+
+	switch (fw) {
+	case DM_BACKLIGHT_TEST_ABM_FW_DMUB:
+		dc->ctx->dmub_srv = kunit_kzalloc(test, sizeof(*dc->ctx->dmub_srv), GFP_KERNEL);
+		KUNIT_ASSERT_NOT_NULL(test, dc->ctx->dmub_srv);
+		break;
+	case DM_BACKLIGHT_TEST_ABM_FW_DMCU_RUNNING:
+	case DM_BACKLIGHT_TEST_ABM_FW_DMCU_STOPPED:
+		dmcu = kunit_kzalloc(test, sizeof(*dmcu), GFP_KERNEL);
+		KUNIT_ASSERT_NOT_NULL(test, dmcu);
+		dmcu->funcs = fw == DM_BACKLIGHT_TEST_ABM_FW_DMCU_RUNNING ?
+			      &dm_backlight_test_dmcu_running_funcs :
+			      &dm_backlight_test_dmcu_stopped_funcs;
+		pool->dmcu = dmcu;
+		break;
+	case DM_BACKLIGHT_TEST_ABM_FW_NONE:
+		break;
+	}
+
+	adev->dm.dc = dc;
+}
+
 static void setup_test_dm_ddev(struct kunit *test, struct amdgpu_display_manager *dm)
 {
 	dm->ddev = dm_kunit_alloc_drm_with_connector_list(test);
@@ -1875,24 +1934,15 @@ static void dm_test_setup_backlight_device_oled_success(struct kunit *test)
 	amdgpu_dm_set_abm_level_param(saved_abm_level);
 }
 
-/**
- * dm_test_setup_backlight_device_attaches_abm_property - Test ABM property path
- * @test: The KUnit test context
- */
-static void dm_test_setup_backlight_device_attaches_abm_property(struct kunit *test)
+static void setup_test_abm_property_connector(struct kunit *test,
+					      struct dm_backlight_connector_fixture *fixture)
 {
 	struct amdgpu_dm_connector *aconnector;
-	struct amdgpu_display_manager *dm;
 	struct amdgpu_device *adev;
 	struct drm_property *prop;
 	struct dc_link *link;
-	int saved_abm_level = amdgpu_dm_get_abm_level_param();
-	int saved_backlight = amdgpu_dm_get_backlight_param();
-	int old_count;
 	int ret;
 
-	amdgpu_dm_set_abm_level_param(-1);
-	amdgpu_dm_set_backlight_param(-1);
 	adev = dm_kunit_alloc_adev(test);
 	ret = drmm_mode_config_init(&adev->ddev);
 	KUNIT_ASSERT_EQ(test, ret, 0);
@@ -1912,9 +1962,39 @@ static void dm_test_setup_backlight_device_attaches_abm_property(struct kunit *t
 	link->type = dc_connection_single;
 	aconnector->dc_link = link;
 	aconnector->bl_idx = -1;
-	dm = &adev->dm;
-	dm->adev = adev;
-	dm->ddev = &adev->ddev;
+	adev->dm.adev = adev;
+	adev->dm.ddev = &adev->ddev;
+
+	fixture->adev = adev;
+	fixture->aconnector = aconnector;
+	fixture->link = link;
+}
+
+/**
+ * dm_test_setup_backlight_device_attaches_abm_property - Test ABM property path
+ * @test: The KUnit test context
+ *
+ * An LCD panel on a device that runs DMUB firmware can do ABM, so the ABM
+ * property must be attached to the connector.
+ */
+static void dm_test_setup_backlight_device_attaches_abm_property(struct kunit *test)
+{
+	struct dm_backlight_connector_fixture fixture = {};
+	struct amdgpu_dm_connector *aconnector;
+	struct amdgpu_display_manager *dm;
+	struct drm_property *prop;
+	int saved_abm_level = amdgpu_dm_get_abm_level_param();
+	int saved_backlight = amdgpu_dm_get_backlight_param();
+	int old_count;
+
+	amdgpu_dm_set_abm_level_param(-1);
+	amdgpu_dm_set_backlight_param(-1);
+	setup_test_abm_property_connector(test, &fixture);
+	setup_test_abm_fw(test, fixture.adev, DM_BACKLIGHT_TEST_ABM_FW_DMUB);
+	fixture.link->panel_type = PANEL_TYPE_LCD;
+	aconnector = fixture.aconnector;
+	dm = &fixture.adev->dm;
+	prop = fixture.adev->mode_info.abm_level_property;
 	old_count = aconnector->base.base.properties->count;
 
 	amdgpu_dm_setup_backlight_device(dm, aconnector);
@@ -1930,6 +2010,187 @@ static void dm_test_setup_backlight_device_attaches_abm_property(struct kunit *t
 	amdgpu_dm_set_abm_level_param(saved_abm_level);
 }
 
+/**
+ * dm_test_setup_backlight_device_oled_no_cacp_no_abm_property - Test OLED without CACP
+ * @test: The KUnit test context
+ *
+ * An OLED panel that does not support CACP has nothing to control, so the
+ * backlight is still set up but the ABM property must not be attached.
+ */
+static void dm_test_setup_backlight_device_oled_no_cacp_no_abm_property(struct kunit *test)
+{
+	struct dm_backlight_connector_fixture fixture = {};
+	struct amdgpu_dm_connector *aconnector;
+	struct amdgpu_display_manager *dm;
+	int saved_abm_level = amdgpu_dm_get_abm_level_param();
+	int saved_backlight = amdgpu_dm_get_backlight_param();
+	int old_count;
+
+	amdgpu_dm_set_abm_level_param(-1);
+	amdgpu_dm_set_backlight_param(-1);
+	setup_test_abm_property_connector(test, &fixture);
+	setup_test_abm_fw(test, fixture.adev, DM_BACKLIGHT_TEST_ABM_FW_DMUB);
+	fixture.link->panel_type = PANEL_TYPE_OLED;
+	fixture.link->panel_config.cacp.cacp_supported = false;
+	aconnector = fixture.aconnector;
+	dm = &fixture.adev->dm;
+	old_count = aconnector->base.base.properties->count;
+
+	amdgpu_dm_setup_backlight_device(dm, aconnector);
+
+	KUNIT_EXPECT_EQ(test, dm->num_of_edps, 1);
+	KUNIT_EXPECT_EQ(test, aconnector->bl_idx, 0);
+	KUNIT_EXPECT_EQ(test, aconnector->base.base.properties->count, old_count);
+
+	amdgpu_dm_set_backlight_param(saved_backlight);
+	amdgpu_dm_set_abm_level_param(saved_abm_level);
+}
+
+/**
+ * dm_test_setup_backlight_device_no_fw_no_abm_property - Test LCD without ABM firmware
+ * @test: The KUnit test context
+ *
+ * ABM is run by DMUB or DMCU firmware. On a device that has neither, the
+ * backlight is still set up but the ABM property must not be attached.
+ */
+static void dm_test_setup_backlight_device_no_fw_no_abm_property(struct kunit *test)
+{
+	struct dm_backlight_connector_fixture fixture = {};
+	struct amdgpu_dm_connector *aconnector;
+	struct amdgpu_display_manager *dm;
+	int saved_abm_level = amdgpu_dm_get_abm_level_param();
+	int saved_backlight = amdgpu_dm_get_backlight_param();
+	int old_count;
+
+	amdgpu_dm_set_abm_level_param(-1);
+	amdgpu_dm_set_backlight_param(-1);
+	setup_test_abm_property_connector(test, &fixture);
+	setup_test_abm_fw(test, fixture.adev, DM_BACKLIGHT_TEST_ABM_FW_NONE);
+	fixture.link->panel_type = PANEL_TYPE_LCD;
+	aconnector = fixture.aconnector;
+	dm = &fixture.adev->dm;
+	old_count = aconnector->base.base.properties->count;
+
+	amdgpu_dm_setup_backlight_device(dm, aconnector);
+
+	KUNIT_EXPECT_EQ(test, dm->num_of_edps, 1);
+	KUNIT_EXPECT_EQ(test, aconnector->bl_idx, 0);
+	KUNIT_EXPECT_EQ(test, aconnector->base.base.properties->count, old_count);
+
+	amdgpu_dm_set_backlight_param(saved_backlight);
+	amdgpu_dm_set_abm_level_param(saved_abm_level);
+}
+
+/**
+ * dm_test_setup_backlight_device_abm_forced_no_abm_property - Test forced ABM level
+ * @test: The KUnit test context
+ *
+ * A panel that can do ABM must still not get the ABM property when the
+ * module parameter forces a level.
+ */
+static void dm_test_setup_backlight_device_abm_forced_no_abm_property(struct kunit *test)
+{
+	struct dm_backlight_connector_fixture fixture = {};
+	struct amdgpu_dm_connector *aconnector;
+	struct amdgpu_display_manager *dm;
+	int saved_abm_level = amdgpu_dm_get_abm_level_param();
+	int saved_backlight = amdgpu_dm_get_backlight_param();
+	int old_count;
+
+	amdgpu_dm_set_abm_level_param(1);
+	amdgpu_dm_set_backlight_param(-1);
+	setup_test_abm_property_connector(test, &fixture);
+	setup_test_abm_fw(test, fixture.adev, DM_BACKLIGHT_TEST_ABM_FW_DMUB);
+	fixture.link->panel_type = PANEL_TYPE_LCD;
+	aconnector = fixture.aconnector;
+	dm = &fixture.adev->dm;
+	old_count = aconnector->base.base.properties->count;
+
+	amdgpu_dm_setup_backlight_device(dm, aconnector);
+
+	KUNIT_EXPECT_EQ(test, dm->num_of_edps, 1);
+	KUNIT_EXPECT_EQ(test, aconnector->bl_idx, 0);
+	KUNIT_EXPECT_EQ(test, aconnector->base.base.properties->count, old_count);
+
+	amdgpu_dm_set_backlight_param(saved_backlight);
+	amdgpu_dm_set_abm_level_param(saved_abm_level);
+}
+
+/**
+ * dm_test_setup_backlight_device_lvds_dmub_no_abm_property - Test LVDS with DMUB
+ * @test: The KUnit test context
+ *
+ * The DMUB path only sends ABM commands for eDP panels, so an LVDS panel on
+ * a device that only has DMUB firmware must not get the ABM property.
+ */
+static void dm_test_setup_backlight_device_lvds_dmub_no_abm_property(struct kunit *test)
+{
+	struct dm_backlight_connector_fixture fixture = {};
+	struct amdgpu_dm_connector *aconnector;
+	struct amdgpu_display_manager *dm;
+	int saved_abm_level = amdgpu_dm_get_abm_level_param();
+	int saved_backlight = amdgpu_dm_get_backlight_param();
+	int old_count;
+
+	amdgpu_dm_set_abm_level_param(-1);
+	amdgpu_dm_set_backlight_param(-1);
+	setup_test_abm_property_connector(test, &fixture);
+	setup_test_abm_fw(test, fixture.adev, DM_BACKLIGHT_TEST_ABM_FW_DMUB);
+	fixture.link->connector_signal = SIGNAL_TYPE_LVDS;
+	fixture.link->panel_type = PANEL_TYPE_LCD;
+	aconnector = fixture.aconnector;
+	dm = &fixture.adev->dm;
+	old_count = aconnector->base.base.properties->count;
+
+	amdgpu_dm_setup_backlight_device(dm, aconnector);
+
+	KUNIT_EXPECT_EQ(test, dm->num_of_edps, 1);
+	KUNIT_EXPECT_EQ(test, aconnector->bl_idx, 0);
+	KUNIT_EXPECT_EQ(test, aconnector->base.base.properties->count, old_count);
+
+	amdgpu_dm_set_backlight_param(saved_backlight);
+	amdgpu_dm_set_abm_level_param(saved_abm_level);
+}
+
+/**
+ * dm_test_setup_backlight_device_lvds_dmcu_attaches_abm_property - Test LVDS with DMCU
+ * @test: The KUnit test context
+ *
+ * The DMCU path does not tell eDP and LVDS panels apart, so an LVDS panel on
+ * a device with a running DMCU must get the ABM property.
+ */
+static void dm_test_setup_backlight_device_lvds_dmcu_attaches_abm_property(struct kunit *test)
+{
+	struct dm_backlight_connector_fixture fixture = {};
+	struct amdgpu_dm_connector *aconnector;
+	struct amdgpu_display_manager *dm;
+	struct drm_property *prop;
+	int saved_abm_level = amdgpu_dm_get_abm_level_param();
+	int saved_backlight = amdgpu_dm_get_backlight_param();
+	int old_count;
+
+	amdgpu_dm_set_abm_level_param(-1);
+	amdgpu_dm_set_backlight_param(-1);
+	setup_test_abm_property_connector(test, &fixture);
+	setup_test_abm_fw(test, fixture.adev, DM_BACKLIGHT_TEST_ABM_FW_DMCU_RUNNING);
+	fixture.link->connector_signal = SIGNAL_TYPE_LVDS;
+	fixture.link->panel_type = PANEL_TYPE_LCD;
+	aconnector = fixture.aconnector;
+	dm = &fixture.adev->dm;
+	prop = fixture.adev->mode_info.abm_level_property;
+	old_count = aconnector->base.base.properties->count;
+
+	amdgpu_dm_setup_backlight_device(dm, aconnector);
+
+	KUNIT_EXPECT_EQ(test, dm->num_of_edps, 1);
+	KUNIT_EXPECT_EQ(test, aconnector->bl_idx, 0);
+	KUNIT_EXPECT_EQ(test, aconnector->base.base.properties->count, old_count + 1);
+	KUNIT_EXPECT_PTR_EQ(test, aconnector->base.base.properties->properties[old_count], prop);
+
+	amdgpu_dm_set_backlight_param(saved_backlight);
+	amdgpu_dm_set_abm_level_param(saved_abm_level);
+}
+
 static struct kunit_case dm_backlight_test_cases[] = {
 	/* dm_find_stream_with_link */
 	KUNIT_CASE(dm_test_find_stream_with_link_returns_match),
@@ -2011,6 +2272,11 @@ static struct kunit_case dm_backlight_test_cases[] = {
 	KUNIT_CASE(dm_test_setup_backlight_device_max_edps),
 	KUNIT_CASE(dm_test_setup_backlight_device_oled_success),
 	KUNIT_CASE(dm_test_setup_backlight_device_attaches_abm_property),
+	KUNIT_CASE(dm_test_setup_backlight_device_oled_no_cacp_no_abm_property),
+	KUNIT_CASE(dm_test_setup_backlight_device_no_fw_no_abm_property),
+	KUNIT_CASE(dm_test_setup_backlight_device_abm_forced_no_abm_property),
+	KUNIT_CASE(dm_test_setup_backlight_device_lvds_dmub_no_abm_property),
+	KUNIT_CASE(dm_test_setup_backlight_device_lvds_dmcu_attaches_abm_property),
 	{}
 };
 
-- 
2.53.0

