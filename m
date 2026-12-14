Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB84C606A696
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 16:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=j/5SAwSi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60AA610F79A;
	Mon, 14 Dec 2026 16:08:28 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010070.outbound.protection.outlook.com [52.101.201.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 463C910F783
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 16:08:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oW/B9DuPMOBx5FC0BfKKCjRp3Lb8d2YuvvgsRIulDpgdStim7Ab+K3keTqcAKi0WM+1bLUyaB1mkn82IYmQ15SWU4r3r6uQVwmFqJPblA8RphQaNutjoJv9l4t/Yk7hfS0YugQ01ZRssvOFmbWogNilRAx1oYwXOtYytErGRYWTR6976R8vK3lX3jKp0j4ucYd9fcLq+KLrh5BJrxuc60mEJMPB+CqP5Cw9kRgOPOpQFwxIOBGzYhu1phbkmxo7XyzcnJ6FALKpn6DdyZUvW58LKGapsw+jYO+ztZk+KDPvWaHov6AbGTv6B3w6h8CvED5wCl4rTYGP6WJnK7KkN1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hbL9imLbF4L+rHNSnqZYFxRKvqU81LmdoDVha2bLz8k=;
 b=zKN1ptF6EXFc3hoCpPoeNrXtMR8jJ6qAixG97a9iRk1F5hhQ/sHU6cBpwzVG5MXak025maZl0jAN8e4uZF94gzhz+rfVQEUfBGuvlIpCBHkMn2btQXgzqN9JD73D/VAWZvhQjwA3wbo+CLjo3wpqjj0hK9qsyp09FaczGF2HtNF5VaCKSJIxi3qeaVPw30T0rvu+nzYX4iTF79918IwljLH8CHN+BE1S7TxtTck6iVupawUbzbDjeiBeGPO4uHM40ezSxnBprlHaEb59T4y4ruBG4u14mv1AVBs0cmoIPymvSpRLpbWYnH9Wl/jMdHjWH/QdJDg4r2hdT0nPzJlaiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=temperror (sender ip
 is 165.204.84.17)
 smtp.rcpttodomain=lists.freedesktop.org
 smtp.mailfrom=amd.com; dmarc=temperror action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hbL9imLbF4L+rHNSnqZYFxRKvqU81LmdoDVha2bLz8k=;
 b=j/5SAwSiFduh47tMeiu2kF52ZNpxjz3Prm9cmMj2ot2B3aTdGNmWOccM+BZAowKf5pFvB4LBsFHp1fjlIujjslSy4xMxhksTiRWdvU6nrL10GxDt1cggFa+JBqimj5axCV98d7VU8kVV1sNXcUP9R6ZNz+K98YiEQHFeWrXjhXg=
Received: from DS7PR03CA0279.namprd03.prod.outlook.com (2603:10b6:5:3ad::14)
 by DS7PR12MB6093.namprd12.prod.outlook.com (2603:10b6:8:9e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 16:08:06 +0000
Received: from DSM2EPF0000000C.namprd02.prod.outlook.com
 (2603:10b6:5:3ad:cafe::24) by DS7PR03CA0279.outlook.office365.com
 (2603:10b6:5:3ad::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 16:08:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=temperror
 (sender IP is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not
 signed) header.d=none;dmarc=temperror action=none header.from=amd.com;
Received-SPF: TempError (protection.outlook.com: error in processing during
 lookup of amd.com: DNS Timeout)
Received: from satlexmb09.amd.com (165.204.84.17) by
 DSM2EPF0000000C.mail.protection.outlook.com (10.167.23.6) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 16:08:05 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 10:08:05 -0600
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 10:08:04 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>, =?UTF-8?q?Timur=20Krist=C3=B3f?=
 <timur.kristof@gmail.com>
Subject: [PATCH] drm/amdgpu: clean up some non-DC leftovers
Date: Mon, 14 Dec 2026 11:07:53 -0500
Message-ID: <20261214160753.11814-1-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000C:EE_|DS7PR12MB6093:EE_
X-MS-Office365-Filtering-Correlation-Id: bd6a9b59-15cc-4e40-8053-08df59fc7003
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|82310400026|1800799024|23010399003|11063799006|56012099006|261009220027099003|261009221227099003|261009221727099003|261009223327099003|261009223027099003|6133799003|3023799007|18002099003|260925021911599003|260925022911599003|260925021311599003|261022115727099003|261021121427099003|261102123227099003|261028144727099003|261022105027099003|261026140227099003|261022113327099003|261021123027099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: VjzSqHYVzWc7zqnTheMQw8D1BAAQMWJH1NWHuIpBIMYNA6pOhYj5RDeRb0hL7mhETLg9wrA1BLMOEbWFqSp2ygITwgLGFeR5AYRKUIH+SD3p/RJQs7nDT4WUEec1IhWfZXnsB3ZDgg4Rkl28DuqDnPERKtfxQLZV4wm+x5e4WZ9+IUN6QO26RJgZ1rh7yRDvtS9KuATpiw/gIK81pIrrWiPz5LEiNA5pY+hTdVoLotR3GLdKauk2XSq8YYsoCmG7Tk3BKSdSQTqdHZ50C20cPNYmAmevOtS8waoOtbHypzctteewJXH1CfQUELaW9r2DwyhsIUyY8d+ACG99iE9GJkPOGPJ6vy+Xx95lBz6x2hbHJqtBKYcp8mnFtsLP+8TM3K0d+ywnQbEVF7jComJTZmfICslCSK77Qegun7e35K0ALCx4b27gSW0TEzCLZqFqNoCTEiLG/9rNjTVO3QXyC/1kmwVamFKcvd2RFljQ4WSry7LQgFvw0z3zEqmh8JMYPLbrL4VtturlDleIR9OvwFqKTDuOQZLAA294atH9ijXVyOVIsfmSW6JvD1lCliOQ++e3ZpKsrRHY7TsMTABQVYsjnfYVjLcGpCFIf3oKlgdsOK747SPSUQ61A+3Cx7bRd6sXgi7wnusMqB9asW3P/LsrH7j3LQPv4A+tfov+4OZ/c5E6N/LyqukcLATTEOvtAONl7vEncLCof6tnrdVEeQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(82310400026)(1800799024)(23010399003)(11063799006)(56012099006)(261009220027099003)(261009221227099003)(261009221727099003)(261009223327099003)(261009223027099003)(6133799003)(3023799007)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(261022115727099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003)(261022113327099003)(261021123027099003)(261022075727099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: GCwlOg3UElCi5Fe/GVINfQW+CQwEXi8nF7Afd4mB8/msFg1lBl1VH+ph47bY0O6m6idjA0jwzRZozYcnkkHLL8sJk91b8VMo0PetM0TKLkHBNGMtRdjKH2LrcogZr0mdNxRcYpxHcopPU8wMo+/P3leh//yA9jYYvQvvb/BQhLWR1ed9uXSTWHVonNy10a9IFiLMvOt4OY55AHY5BBgek5JwMCa2tICiTKgbwmHHN0Alq1FX5b8LCYgcMjAKqAV3dFM+xzy2gw3ASq+PKqH4H1LGOAnThOjhjC7VFX+8jRhxDVkH9Zrb/tPlkTXYEcqgFUMGxFopXMrHefuKlPOFXpBYKXwWFEoqknOjDRvY0eUIqL5Xgo3Uqb9at2lDKVpfWAPpFbjjQzjX8oSK8rycPaVVPzCz3xjaXDGCZU343tuK2qgb6HKghjqu0IPTE1A6
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:08:05.5172 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bd6a9b59-15cc-4e40-8053-08df59fc7003
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6093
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

Clean up a few leftover non-DC code pathes.

Cc: Timur Kristóf <timur.kristof@gmail.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.c      | 26 +----
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c    |  5 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_display.c   |  4 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c       | 35 ++-----
 drivers/gpu/drm/amd/pm/Makefile               |  2 +-
 drivers/gpu/drm/amd/pm/amdgpu_dpm_internal.c  | 95 -------------------
 .../gpu/drm/amd/pm/inc/amdgpu_dpm_internal.h  | 28 ------
 .../gpu/drm/amd/pm/legacy-dpm/legacy_dpm.c    |  4 -
 drivers/gpu/drm/amd/pm/legacy-dpm/si_dpm.c    |  1 -
 .../gpu/drm/amd/pm/powerplay/amd_powerplay.c  | 10 --
 10 files changed, 13 insertions(+), 197 deletions(-)
 delete mode 100644 drivers/gpu/drm/amd/pm/amdgpu_dpm_internal.c
 delete mode 100644 drivers/gpu/drm/amd/pm/inc/amdgpu_dpm_internal.h

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.c
index 4874ee864b807..45d8121480374 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.c
@@ -1302,32 +1302,12 @@ int amdgpu_acpi_init(struct amdgpu_device *adev)
 	struct amdgpu_atif *atif = &amdgpu_acpi_priv.atif;
 
 	if (atif->notifications.brightness_change) {
-		if (adev->dc_enabled) {
 #if defined(CONFIG_DRM_AMD_DC)
-			struct amdgpu_display_manager *dm = &adev->dm;
+		struct amdgpu_display_manager *dm = &adev->dm;
 
-			if (dm->backlight_dev[0])
-				atif->bd = dm->backlight_dev[0];
+		if (dm->backlight_dev[0])
+			atif->bd = dm->backlight_dev[0];
 #endif
-		} else {
-			struct drm_encoder *tmp;
-
-			/* Find the encoder controlling the brightness */
-			list_for_each_entry(tmp, &adev_to_drm(adev)->mode_config.encoder_list,
-					    head) {
-				struct amdgpu_encoder *enc = to_amdgpu_encoder(tmp);
-
-				if ((enc->devices & (ATOM_DEVICE_LCD_SUPPORT)) &&
-				    enc->enc_priv) {
-					struct amdgpu_encoder_atom_dig *dig = enc->enc_priv;
-
-					if (dig->bl_dev) {
-						atif->bd = dig->bl_dev;
-						break;
-					}
-				}
-			}
-		}
 	}
 	adev->acpi_nb.notifier_call = amdgpu_acpi_event;
 	register_acpi_notifier(&adev->acpi_nb);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 1a87501a78b18..ee73b928d4755 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -4903,10 +4903,7 @@ int amdgpu_device_resume(struct drm_device *dev, bool notify_clients)
 #ifdef CONFIG_PM
 		dev->dev->power.disable_depth++;
 #endif
-		if (!adev->dc_enabled)
-			drm_helper_hpd_irq_event(dev);
-		else
-			drm_kms_helper_hotplug_event(dev);
+		drm_kms_helper_hotplug_event(dev);
 #ifdef CONFIG_PM
 		dev->dev->power.disable_depth--;
 #endif
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_display.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_display.c
index 83b8c951002f4..51d348e78ee48 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_display.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_display.c
@@ -91,7 +91,6 @@ uint32_t amdgpu_display_supported_domains(struct amdgpu_device *adev,
 	 */
 	if ((bo_flags & AMDGPU_GEM_CREATE_CPU_GTT_USWC) &&
 	    amdgpu_bo_support_uswc(bo_flags) &&
-	    adev->dc_enabled &&
 	    adev->mode_info.gpu_vm_support)
 		domain |= AMDGPU_GEM_DOMAIN_GTT;
 #endif
@@ -1068,9 +1067,6 @@ static int amdgpu_display_setup_abm_prop(struct amdgpu_device *adev)
 	struct drm_property *prop;
 	int i;
 
-	if (!adev->dc_enabled)
-		return 0;
-
 	prop = drm_property_create(adev_to_drm(adev), DRM_MODE_PROP_ENUM,
 				"adaptive backlight modulation",
 				6);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 872873c6016f2..8e58287bc976e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2799,6 +2799,7 @@ static int amdgpu_runtime_idle_check_display(struct device *dev)
 	if (adev->mode_info.num_crtc) {
 		struct drm_connector *list_connector;
 		struct drm_connector_list_iter iter;
+		struct drm_crtc *crtc;
 		int ret = 0;
 
 		if (amdgpu_runtime_pm != -2) {
@@ -2822,33 +2823,13 @@ static int amdgpu_runtime_idle_check_display(struct device *dev)
 				return ret;
 		}
 
-		if (adev->dc_enabled) {
-			struct drm_crtc *crtc;
-
-			drm_for_each_crtc(crtc, drm_dev) {
-				drm_modeset_lock(&crtc->mutex, NULL);
-				if (crtc->state->active)
-					ret = -EBUSY;
-				drm_modeset_unlock(&crtc->mutex);
-				if (ret < 0)
-					break;
-			}
-		} else {
-			mutex_lock(&drm_dev->mode_config.mutex);
-			drm_modeset_lock(&drm_dev->mode_config.connection_mutex, NULL);
-
-			drm_connector_list_iter_begin(drm_dev, &iter);
-			drm_for_each_connector_iter(list_connector, &iter) {
-				if (list_connector->dpms ==  DRM_MODE_DPMS_ON) {
-					ret = -EBUSY;
-					break;
-				}
-			}
-
-			drm_connector_list_iter_end(&iter);
-
-			drm_modeset_unlock(&drm_dev->mode_config.connection_mutex);
-			mutex_unlock(&drm_dev->mode_config.mutex);
+		drm_for_each_crtc(crtc, drm_dev) {
+			drm_modeset_lock(&crtc->mutex, NULL);
+			if (crtc->state->active)
+				ret = -EBUSY;
+			drm_modeset_unlock(&crtc->mutex);
+			if (ret < 0)
+				break;
 		}
 		if (ret)
 			return ret;
diff --git a/drivers/gpu/drm/amd/pm/Makefile b/drivers/gpu/drm/amd/pm/Makefile
index a4dde44f7a44d..4b7631782923f 100644
--- a/drivers/gpu/drm/amd/pm/Makefile
+++ b/drivers/gpu/drm/amd/pm/Makefile
@@ -45,7 +45,7 @@ AMD_PM = $(addsuffix /Makefile,$(addprefix $(FULL_AMD_PATH)/pm/,$(PM_LIBS)))
 
 include $(AMD_PM)
 
-PM_MGR = amdgpu_dpm.o amdgpu_pm.o amdgpu_dpm_internal.o
+PM_MGR = amdgpu_dpm.o amdgpu_pm.o
 
 AMD_PM_POWER = $(addprefix $(AMD_PM_PATH)/,$(PM_MGR))
 
diff --git a/drivers/gpu/drm/amd/pm/amdgpu_dpm_internal.c b/drivers/gpu/drm/amd/pm/amdgpu_dpm_internal.c
deleted file mode 100644
index b5e9c3ecf7032..0000000000000
--- a/drivers/gpu/drm/amd/pm/amdgpu_dpm_internal.c
+++ /dev/null
@@ -1,95 +0,0 @@
-/*
- * Copyright 2021 Advanced Micro Devices, Inc.
- *
- * Permission is hereby granted, free of charge, to any person obtaining a
- * copy of this software and associated documentation files (the "Software"),
- * to deal in the Software without restriction, including without limitation
- * the rights to use, copy, modify, merge, publish, distribute, sublicense,
- * and/or sell copies of the Software, and to permit persons to whom the
- * Software is furnished to do so, subject to the following conditions:
- *
- * The above copyright notice and this permission notice shall be included in
- * all copies or substantial portions of the Software.
- *
- * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
- * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
- * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
- * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
- * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
- * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
- * OTHER DEALINGS IN THE SOFTWARE.
- *
- */
-
-#include "amdgpu.h"
-#include "amdgpu_display.h"
-#include "hwmgr.h"
-#include "amdgpu_smu.h"
-#include "amdgpu_dpm_internal.h"
-
-void amdgpu_dpm_get_display_cfg(struct amdgpu_device *adev)
-{
-	struct drm_device *ddev = adev_to_drm(adev);
-	struct amd_pp_display_configuration *cfg = &adev->pm.pm_display_cfg;
-	struct single_display_configuration *display_cfg;
-	struct drm_crtc *crtc;
-	struct amdgpu_crtc *amdgpu_crtc;
-	struct amdgpu_connector *conn;
-	int num_crtcs = 0;
-	int vrefresh;
-	u32 vblank_in_pixels, vblank_time_us;
-
-	cfg->min_vblank_time = 0xffffffff; /* if the displays are off, vblank time is max */
-
-	if (adev->mode_info.num_crtc && adev->mode_info.mode_config_initialized) {
-		list_for_each_entry(crtc, &ddev->mode_config.crtc_list, head) {
-			amdgpu_crtc = to_amdgpu_crtc(crtc);
-
-			/* The array should only contain active displays. */
-			if (!amdgpu_crtc->enabled)
-				continue;
-
-			conn = to_amdgpu_connector(amdgpu_crtc->connector);
-			display_cfg = &adev->pm.pm_display_cfg.displays[num_crtcs++];
-
-			if (amdgpu_crtc->hw_mode.clock) {
-				vrefresh = drm_mode_vrefresh(&amdgpu_crtc->hw_mode);
-
-				vblank_in_pixels =
-					amdgpu_crtc->hw_mode.crtc_htotal *
-					(amdgpu_crtc->hw_mode.crtc_vblank_end -
-					amdgpu_crtc->hw_mode.crtc_vdisplay +
-					(amdgpu_crtc->v_border * 2));
-
-				vblank_time_us =
-					vblank_in_pixels * 1000 / amdgpu_crtc->hw_mode.clock;
-
-				/* The legacy (non-DC) code has issues with mclk switching
-				 * with refresh rates over 120 Hz. Disable mclk switching.
-				 */
-				if (vrefresh > 120)
-					vblank_time_us = 0;
-
-				/* Find minimum vblank time. */
-				if (vblank_time_us < cfg->min_vblank_time)
-					cfg->min_vblank_time = vblank_time_us;
-
-				/* Find vertical refresh rate of first active display. */
-				if (!cfg->vrefresh)
-					cfg->vrefresh = vrefresh;
-			}
-
-			if (amdgpu_crtc->crtc_id < cfg->crtc_index) {
-				/* Find first active CRTC and its line time. */
-				cfg->crtc_index = amdgpu_crtc->crtc_id;
-				cfg->line_time_in_us = amdgpu_crtc->line_time;
-			}
-
-			display_cfg->controller_id = amdgpu_crtc->crtc_id;
-			display_cfg->pixel_clock = conn->pixelclock_for_modeset;
-		}
-	}
-
-	cfg->display_clk = adev->clock.default_dispclk;
-	cfg->num_display = num_crtcs;
-}
diff --git a/drivers/gpu/drm/amd/pm/inc/amdgpu_dpm_internal.h b/drivers/gpu/drm/amd/pm/inc/amdgpu_dpm_internal.h
deleted file mode 100644
index cc6d7ba040e98..0000000000000
--- a/drivers/gpu/drm/amd/pm/inc/amdgpu_dpm_internal.h
+++ /dev/null
@@ -1,28 +0,0 @@
-/*
- * Copyright 2021 Advanced Micro Devices, Inc.
- *
- * Permission is hereby granted, free of charge, to any person obtaining a
- * copy of this software and associated documentation files (the "Software"),
- * to deal in the Software without restriction, including without limitation
- * the rights to use, copy, modify, merge, publish, distribute, sublicense,
- * and/or sell copies of the Software, and to permit persons to whom the
- * Software is furnished to do so, subject to the following conditions:
- *
- * The above copyright notice and this permission notice shall be included in
- * all copies or substantial portions of the Software.
- *
- * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
- * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
- * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
- * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
- * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
- * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
- * OTHER DEALINGS IN THE SOFTWARE.
- *
- */
-#ifndef __AMDGPU_DPM_INTERNAL_H__
-#define __AMDGPU_DPM_INTERNAL_H__
-
-void amdgpu_dpm_get_display_cfg(struct amdgpu_device *adev);
-
-#endif
diff --git a/drivers/gpu/drm/amd/pm/legacy-dpm/legacy_dpm.c b/drivers/gpu/drm/amd/pm/legacy-dpm/legacy_dpm.c
index 6362a14b1a6ee..ed1ffe1e4439d 100644
--- a/drivers/gpu/drm/amd/pm/legacy-dpm/legacy_dpm.c
+++ b/drivers/gpu/drm/amd/pm/legacy-dpm/legacy_dpm.c
@@ -26,7 +26,6 @@
 #include "atom.h"
 #include "amd_pcie.h"
 #include "legacy_dpm.h"
-#include "amdgpu_dpm_internal.h"
 #include "amdgpu_display.h"
 
 #define amdgpu_dpm_pre_set_power_state(adev) \
@@ -963,9 +962,6 @@ void amdgpu_legacy_dpm_compute_clocks(void *handle)
 {
 	struct amdgpu_device *adev = (struct amdgpu_device *)handle;
 
-	if (!adev->dc_enabled)
-		amdgpu_dpm_get_display_cfg(adev);
-
 	amdgpu_dpm_change_power_state_locked(adev);
 }
 
diff --git a/drivers/gpu/drm/amd/pm/legacy-dpm/si_dpm.c b/drivers/gpu/drm/amd/pm/legacy-dpm/si_dpm.c
index 9b846b7eb9580..e9cdf111cc8ad 100644
--- a/drivers/gpu/drm/amd/pm/legacy-dpm/si_dpm.c
+++ b/drivers/gpu/drm/amd/pm/legacy-dpm/si_dpm.c
@@ -28,7 +28,6 @@
 #include "amdgpu_pm.h"
 #include "amdgpu_dpm.h"
 #include "amdgpu_atombios.h"
-#include "amdgpu_dpm_internal.h"
 #include "amd_pcie.h"
 #include "atom.h"
 #include "gfx_v6_0.h"
diff --git a/drivers/gpu/drm/amd/pm/powerplay/amd_powerplay.c b/drivers/gpu/drm/amd/pm/powerplay/amd_powerplay.c
index 7b0ff5a0993e1..0edbb119df67e 100644
--- a/drivers/gpu/drm/amd/pm/powerplay/amd_powerplay.c
+++ b/drivers/gpu/drm/amd/pm/powerplay/amd_powerplay.c
@@ -30,7 +30,6 @@
 #include "power_state.h"
 #include "amdgpu.h"
 #include "hwmgr.h"
-#include "amdgpu_dpm_internal.h"
 
 static const struct amd_pm_funcs pp_dpm_funcs;
 
@@ -1529,15 +1528,6 @@ static int pp_get_prv_buffer_details(void *handle, void **addr, size_t *size)
 
 static void pp_pm_compute_clocks(void *handle)
 {
-	struct pp_hwmgr *hwmgr = handle;
-	struct amdgpu_device *adev = hwmgr->adev;
-
-	if (!adev->dc_enabled) {
-		amdgpu_dpm_get_display_cfg(adev);
-		pp_display_configuration_change(handle,
-						&adev->pm.pm_display_cfg);
-	}
-
 	pp_dpm_dispatch_tasks(handle,
 			      AMD_PP_TASK_DISPLAY_CONFIG_CHANGE,
 			      NULL);
-- 
2.56.1

