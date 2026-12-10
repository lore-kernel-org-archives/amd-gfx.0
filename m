Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D64D606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 19:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=E6YG6gUQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A43D112E20;
	Thu, 10 Dec 2026 19:36:13 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012025.outbound.protection.outlook.com
 [40.93.195.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97620112E03;
 Thu, 10 Dec 2026 19:36:06 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gSpSfmeVWrzcSF8wfJV8xyelqUp7z237uO88f25T6JubCRewVF6ct9wfae0Cj6tv5WA0IuiasLcm8J1msPj22qHnJmBXLXhcYMCMvbaYNQa6lzPM42H+ty4JI0Tg6uJGQ8Kzp6u9gjFZRm0Z9iol1WkKcg3KOFJChXLKp/lnkq5IYchb0BBEdzsj5BiYEpMPYvvhgg1fbwYmP8tisfxE+fzI0LTec60uUDSFIEQ/F6uzykT0FMTicei5pysRgOGZrOmmnrM4++FEBLr3eAjJow7Ptw8qbQtgV2VKvuZfVq2un8LquRwj/0TW4Q/oVnJQk/9vP+ryrIdAOhee8SSbIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6E8lX3i4JdjkGoDENOlqRG2xgx9ioHVd8jAr3Q9BWX8=;
 b=oRy1UU4H3IIxVOXzXUXCYoJrVICLT+AQWAIhDJ3putwvP73vKFPhVjADO2+8bd7unSh9VWtmAG1832fxdhKa96sOoCcllnewdYuMxW6joZ2yn0fqnR5DvktGxAdjnvl7ccDT2sxv+JvbRbFNQT7CL/0mm2ec2eLcUQdcKsqoC1YFc2UzbqOIvNJUiryEBb0HsSNxfIPDWQKxaGryXyDYdcVcNXulXrOoSWngwOkpY8OGiYeur7RT854nLQ5pfFXdu3FUWRomq3wtcOydpn9RBtGFdtM2LZAGfffL5VLuNr2LGwC8tJsk2ByNcmjOmJVUpx0HPAM9jb/XBGFvFSUa4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6E8lX3i4JdjkGoDENOlqRG2xgx9ioHVd8jAr3Q9BWX8=;
 b=E6YG6gUQSFYlvwl5JFcO/pnd7jAculdqzr1+8uCFOZFzodwrHOxlt/ZCdrRPWhRJC0oFPcxu8uU/h6tSUSVgWayIZw1NJW7z42l+CV8XEzSS8e9w+QCFrzQA7c4cZU62rX6PODkkJvRX6Nmn8y+kk4Ln/OpXUTRw0SEa52fNdqM=
Received: from CH8P221CA0005.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:25c::25)
 by SA1PR12MB7038.namprd12.prod.outlook.com (2603:10b6:806:24d::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 10 Dec
 2026 19:36:01 +0000
Received: from IA0PEPF00000045.namprd04.prod.outlook.com
 (2603:10b6:610:25c:cafe::61) by CH8P221CA0005.outlook.office365.com
 (2603:10b6:610:25c::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 19:36:01 +0000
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
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 19:36:01 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 13:35:59 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Date: Thu, 10 Dec 2026 13:35:47 -0600
Subject: [PATCH v3 6/7] drm/nouveau: report the device type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID: <20261210-amd-staging-drm-next-v3-6-455f9141ea0b@amd.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000045:EE_|SA1PR12MB7038:EE_
X-MS-Office365-Filtering-Correlation-Id: e090dd7e-120c-43ac-992e-08df56f4d25e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|1800799024|36860700016|23010399003|376014|82310400026|10067099003|921020|56012099006|261009221227099003|261021121427099003|261009223027099003|261102123227099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: vFJpuUCOl64VyzAXKG4DZUlWqHcJBKHvbeELiMtsDSWq/osIc5hOv6E45Z2xCRzIuW+zhmENBDUx+zJ/2QtHrCs4cssmHZZUnWjJbRPWKjvUj2sVgjUI6pBHi19Tdhl+t+QXLVE9OLcsKLR05h9U02bkvLxF8lQyHtzGt9n1RYLSfrjYs2uNs6e0hKC8Xm98Xt0bdskxLYtrWfghoxXK+BG2FNm5MipoA018+ffa2dneMt/7xSlncQ6kXAUF6CZCjZxxL7n0z6woJq1+Y3X6vHYd0JQk3VmEm6fbcqWlJA26xZiOC2di4xLNksjOhJgLQJmYBG5cBj7fjiwod9Yrijin7hQqymOdhfiZmRknXjZUW8jxEGd2Ib+1T7baiBWJUZVWMuzsYGQlIC+CjzP30zmkjt7p2zUz61hica+dVvKyAIEU1H2OIFGNybMpeM4WRxWVd2uQlU2T1rvr3q6q2lQJ5Hmi0uwGjdFYeUKzie2MH3KQuzkipUNI1wWdyFoe+rrwR/bLztToWf0ZQIRZetUOlO4tn+V3a/YxqhNkWNiCTResqwGAv23JeOw2spMN0IgQTpN0DgFqvaEGgmkvKt54oh23s6JGVtCSR09+dBa3XKWe8NHmg2fqquBCIuOn1HeT1ekHUKog1b4ExQOkKi0RzJWIT8OMYjRRaUPhEHysY47q5mpYH76mF6qG2zMHH73Rl3FFMczoZJI9HBmx4SrWyTS+h3tYkh5rueOMOHJlorDtLkuh9zbXBCXkbw1P
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(7416014)(1800799024)(36860700016)(23010399003)(376014)(82310400026)(10067099003)(921020)(56012099006)(261009221227099003)(261021121427099003)(261009223027099003)(261102123227099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: jCjqjPz3SExB2VMBtIwocmwaRzoLHd6XK48u5EpioEM3hVoupGr0KXywPHJsxVbUbb4EEPTLMvEooHKUleCGpStd06m0mQG7Egyf27Fm7BjRDXQuz4Y6uZynZmXjKJxAtpRc3C8Vmh+sb90eLpSIfZuuBRYS1s93Fo83QGSbxENDxPV4Zpm84x2Ch+UkYVVv5JaaCbco6R3NnklmnXAeWllnSFDv+35q3qFvcbrjxRn8eWP+5v8rDXQmwOPR8B72OtTCdqJJplyolKsSAYP/IIMU88+y927sndDaPrwn4Oczwq1HXiG0Vhi9CB1TTrcDEAorr9Iko59GjmeVlO1e4GWHktSvVutNiJkKGXEuTRAqbGBgkTTm2lgzOah0oLwLJDawpaotqLYHcEWW6Ph/g10agsRrgjAzjUOIED0uJX2terGzJkOiI0iHhbAn2W7f
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:36:01.0873 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e090dd7e-120c-43ac-992e-08df56f4d25e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000045.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7038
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

Report whether the device is discrete through the generic dev_type sysfs
attribute, using drm_dev_set_dev_type().  Chipset-integrated (IGP) and
Tegra (SOC) devices, as reported in the NVIF platform, are integrated.

Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
Acked-by: Christian König <christian.koenig@amd.com>

---
v3: renamed to dev_type and use drm_dev_set_dev_type().
---
 drivers/gpu/drm/nouveau/nouveau_drm.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c b/drivers/gpu/drm/nouveau/nouveau_drm.c
index 30311688618cc..3336a1e4d6ce1 100644
--- a/drivers/gpu/drm/nouveau/nouveau_drm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
@@ -695,6 +695,16 @@ nouveau_drm_device_init(struct nouveau_drm *drm)
 		pm_runtime_put(dev->dev);
 	}
 
+	switch (drm->client.device.info.platform) {
+	case NV_DEVICE_INFO_V0_IGP:
+	case NV_DEVICE_INFO_V0_SOC:
+		drm_dev_set_dev_type(drm->dev, DRM_DEV_TYPE_INTEGRATED);
+		break;
+	default:
+		drm_dev_set_dev_type(drm->dev, DRM_DEV_TYPE_DISCRETE);
+		break;
+	}
+
 	ret = drm_dev_register(drm->dev, 0);
 	if (ret) {
 		nouveau_drm_device_fini(drm);

-- 
2.43.0

