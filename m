Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED5A606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 19:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QUnY+umV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A201B112E17;
	Thu, 10 Dec 2026 19:36:11 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011050.outbound.protection.outlook.com
 [40.93.194.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A76D112DFD;
 Thu, 10 Dec 2026 19:36:04 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o6iKfFI5PK/QMeyiYRF75NAyBsU8P/xbFQGoxXs2nNZSdaRIZRs4s6FodUMKl/SaUnw15gbebYH0jEaRVyXocr8LD+Q3URoTfjmW1KigxammRUCmKCGJb5o4EnbwC9OU1+Vtuy+aDt4MiP+iy1IMAXlIA6hczhz91Ybj4qwV/BkkE3zl65tS9BUkSFH93cPbvb81+kuVyBqBU5fHPaY6Wof3GTNDmlLCKkWIGlodHGEOp0hm7cfLqZQt/qfzoCu/+03JYpVb8T0hIjmhYo9D98wrV8DXSxotqLGOiTBLGofMKzvrst3L8aAV/oo3OQpj7CKnAz1XHQA7aQIlUxPnig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1q1FPUkVY24qImdDukzximoneCjBkT1dsUpAZ7o/9/4=;
 b=pR89a8X5FfnfpROan2Q8SdF9OBvWpGvZaJTCg3TM9YbWcbNLuR3YbXkFfi9N/Y2WXYqoDbeuyelk3mtp6t9F9RyeFnBBbSD1eF3K2o3LVsgtbt2kcaxpxu5akJJzxJ5+3EXZbIUzisJq+twv/b1O4ay196YfOJE8fd5D7wfthQC9LSNR4L0vEy2hC2/rnbypX68bLhH1MrPq1WoLwMMKByDJE9WNyPYEnAku78PrNNpASw8g++mIm8YFNv9/LROWJk42DFMBWqjYC1QC/NWPkn0H6RMbMxfa2xCnXnxOqWcIgQ6tz44xfuiBSa7CmyEki9DWE883NHZ8ecxNpSdilQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1q1FPUkVY24qImdDukzximoneCjBkT1dsUpAZ7o/9/4=;
 b=QUnY+umV/DJw7zI10Yr9dmowd7KfgXUTk5WFAyOL++47zq9AXcEmfb6Zh5kAp2Aq6Vdz1RnxptMbBlorBkLNig5XkNzxRVlja+kt5wvHULv08Kxn/wUUzMFWeZEU/k5b4iDokmzTFFFBNM10w1eUrRYfKHtNT7OxYVwJAF3zTxs=
Received: from CH8P221CA0015.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:25c::29)
 by CH2PR12MB4248.namprd12.prod.outlook.com (2603:10b6:610:7a::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 10 Dec
 2026 19:35:58 +0000
Received: from IA0PEPF00000045.namprd04.prod.outlook.com
 (2603:10b6:610:25c:cafe::37) by CH8P221CA0015.outlook.office365.com
 (2603:10b6:610:25c::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 19:35:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 IA0PEPF00000045.mail.protection.outlook.com (10.167.249.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 19:35:58 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 13:35:56 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Date: Thu, 10 Dec 2026 13:35:44 -0600
Subject: [PATCH v3 3/7] drm/i915: report the device type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID: <20261210-amd-staging-drm-next-v3-3-455f9141ea0b@amd.com>
References: <20261210-amd-staging-drm-next-v3-0-455f9141ea0b@amd.com>
In-Reply-To: <20261210-amd-staging-drm-next-v3-0-455f9141ea0b@amd.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Alex Deucher
 <alexander.deucher@amd.com>, =?utf-8?q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, Jani Nikula <jani.nikula@linux.intel.com>,
 "Joonas Lahtinen" <joonas.lahtinen@linux.intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, "Matthew
 Brost" <matthew.brost@intel.com>, =?utf-8?q?Thomas_Hellstr=C3=B6m?=
 <thomas.hellstrom@linux.intel.com>, Lyude Paul <lyude@redhat.com>, "Danilo
 Krummrich" <dakr@kernel.org>, Min Ma <mamin506@gmail.com>, Lizhi Hou
 <lizhi.hou@amd.com>, Oded Gabbay <ogabbay@kernel.org>
CC: <amd-gfx@lists.freedesktop.org>, Mario Limonciello
 <mario.limonciello@amd.com>, <linux-kernel@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>,
 <intel-xe@lists.freedesktop.org>, <nouveau@lists.freedesktop.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000045:EE_|CH2PR12MB4248:EE_
X-MS-Office365-Filtering-Correlation-Id: e46a8a3a-a3de-4b82-9450-08df56f4d0d3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|23010399003|7416014|376014|82310400026|921020|10067099003|261102123227099003|261021121427099003|56012099006|261009223027099003|22082099003|18002099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: oxI3YVGo/HVT8gFhBOl2Br7135qYPrxrZsc13I0+wH1KG1frBUZMBEG3W/tFV69bSIMhtrp0D/0A0tYG2wIaLPpb4DrefYXrZJXBdPRr2pNEb3CmZlUrcZ8eSyfhh9GF7hrxVnh0NrluF8EIrUKe2lwBj7oPWiL/KfJrk3gHlQCCuwuwSJbHqaY99orB27E1VV0RK+cD8UzMy/rKBM9puYs5R8PVrXDrV3Li/5oJWZCbCqMcRF4TcB/1ukNCib0nUHNIjRSO7JYgeKSjtHatpm4++1lKakEXGz5HOh+Uok1CH5SjSwfq2DJ/sMHR79e0I4TtkML4TGUbnVMi3rUnya5PiyPGmhDkoW6bWFuZDWG5d4F5r0KkHEoTeAUORKTrRi/qrq+4hjKeqSUKwjtELjp5ioQbGwh5Sq9FimRyYNSqXJo7BUAan9TOzY17RtIdSkmpzJacZ4mp4sLTGBBuYP5/MCG4ppJdPyg7cwO5LkYJGQOvvke/HzKU5AP1rNWlR/fIyQqjWzT4kupV/Txc0caoppADce3l+/5KjoGcm+EgbxlvN2t37AEM5FJyXXYzzThbaZZBBxNuf28rruBgLRzLOpkIUhp/a01VMPQDrAoc2iuZzJILg/U0CfBlk4gL2vXWVVZyf7r9owGWZQvoPwOLZSQBZtN+D4gw2RkD9QAW7tnkSF+WCAgcOCmaIQSZUEgbCcFpqiIVBY4MlMcqpXBuQCh/1onuIVOGQU0coZiFrC5xOjG9e0IVGlSYwMpB
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(23010399003)(7416014)(376014)(82310400026)(921020)(10067099003)(261102123227099003)(261021121427099003)(56012099006)(261009223027099003)(22082099003)(18002099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: L2hqg+kfMP2/RTzef+Uz2JwjhEQmYbWRCPw7dG9R38EDgz5WLAdmxsz0kMOPTEupoYsCDZh05lbgBLcsclh1G4NWmxcJvf7cgDy9s90jiYMwE2e9Kfbr90IhpdLjlC6dFEGBv6JeBIjyq0/LZ6oMl5+pBOIWcfbEQNoY1FCyDtNQPSHb4Gk7kcsFQFRknNloGPnZIKnQhN0TTJCExosvAFwZU37co2qg+SVMuAh3pN8+o5FPigBJGA76Ug4MwXYa01urhyVphxfUgcl+iOE4KtazuW78HMcp8MUUOg2u0JFbM70bF3G1d2yVjQT+6wr2yrLmERCAQkGkscQJRq49ryp3F85w275DgIH2hkBNswodg3Q+cgwHnQz/eXRgmE/IBZ7tJEec8fiuFiFlxiHrMnTZo8+s/Ac5CHiyOipjetzfCj0OjM0NmApMpE/nNACc
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:35:58.5002 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e46a8a3a-a3de-4b82-9450-08df56f4d0d3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000045.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4248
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Report whether the device is discrete or integrated through the generic
dev_type sysfs attribute, using drm_dev_set_dev_type().  The type comes
from IS_DGFX().

Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
Acked-by: Christian König <christian.koenig@amd.com>

---
v3: renamed to dev_type and use drm_dev_set_dev_type().
---
 drivers/gpu/drm/i915/i915_driver.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/i915/i915_driver.c b/drivers/gpu/drm/i915/i915_driver.c
index aeb7b24c81c8b..aa53742a4b1d7 100644
--- a/drivers/gpu/drm/i915/i915_driver.c
+++ b/drivers/gpu/drm/i915/i915_driver.c
@@ -613,6 +613,9 @@ static int i915_driver_register(struct drm_i915_private *dev_priv)
 
 	intel_vgpu_register(dev_priv);
 
+	drm_dev_set_dev_type(&dev_priv->drm, IS_DGFX(dev_priv) ?
+			     DRM_DEV_TYPE_DISCRETE : DRM_DEV_TYPE_INTEGRATED);
+
 	/* Reveal our presence to userspace */
 	ret = drm_dev_register(&dev_priv->drm, 0);
 	if (ret) {

-- 
2.43.0

