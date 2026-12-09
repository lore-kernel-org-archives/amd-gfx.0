Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 598ED606A330
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 20:46:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WsI1bGsn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCFDF112671;
	Wed,  9 Dec 2026 20:46:14 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012015.outbound.protection.outlook.com [52.101.43.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1169711268E;
 Wed,  9 Dec 2026 20:45:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kPfr2SJCrBsZLpHpOmXKOJlAvoyp8pZIGfzYfdaLdWwnWHa9GONBjsAwZNWI/GX9dCPIXp9ZUZDzmpaNu4W9YTIjie5sHY3LB3TBT85qMKg1M2AT01qwd5NNCpDtcGEXr916RkMDeNg+fvWEnDHpY1egZTWIehACm+poJilu3GrMVZzcrPqs3+GrHpy5W2iQS/QLlp25D3j/nA4dQOlEVNj+rB/iwXYdRb5o/xCsaU21kJvVEE4o8YVV0GjCB3quU9+v+dBJXAwT4cv1Uq/Wmw8JHOjHMQj71LdNaTQeEQGxNZY5+a0V/QtOngLVTJZ25ArBmRTd2qLlXxqhpKDdNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z4UcvMN8Tw+ppK4LggBgrHAMEFkOUQS1vNGnnDwgPGE=;
 b=hajveaeHFg6OZ55PiEF/+GfQlEVoXJfKruJUP/HcxnQ7uwomA4zJ/IN2lst8W0v+7beyl6Iac0tiNUWbuOj6tMLq+qB7t8zco6pi/aTSuNuwZaqO97R1aIa6cWTDyiYib5JPRJvfX/nW/swWRJqENnO1HsJHIlFGk9oR3PuqQlYg6pXpB2pYPpji60FCMT5hECG3N8116HU+hjt0bb8Obe04DuHLuUyjHTb0sN1urCO58qqwVzMCdeeVFRYQdLuSQUloSKH1UN1iRYMItwWuJyTGEiztkIni4mAz1jufjEhrwADIruTVML1Ev+wDjW9ozx3iOl5MCiWe1V/7EpjFaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z4UcvMN8Tw+ppK4LggBgrHAMEFkOUQS1vNGnnDwgPGE=;
 b=WsI1bGsnoSIAFTcnsZre0eZhk8tn6210qiBUWn36tENJb8DLz80cQkQvigFcG2gR/xLkfWIVaz1ShCiEmEb2VneRPo7Z0PmCEU4BBayE1yi4Odk3hjsnkCU4t3Ox3dfQ4JxRnFgD611YIpCmt9lEUiZ4lO7PNP+Hb/SHrU3R20M=
Received: from SJ0PR03CA0373.namprd03.prod.outlook.com (2603:10b6:a03:3a1::18)
 by PH7PR12MB7820.namprd12.prod.outlook.com (2603:10b6:510:268::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 20:45:54 +0000
Received: from PH1PEPF00062F2F.namprd03.prod.outlook.com
 (2603:10b6:a03:3a1:cafe::1c) by SJ0PR03CA0373.outlook.office365.com
 (2603:10b6:a03:3a1::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 20:45:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH1PEPF00062F2F.mail.protection.outlook.com (10.167.243.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 20:45:52 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 14:45:46 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Date: Wed, 9 Dec 2026 14:45:21 -0600
Subject: [PATCH v2 6/6] drm/nouveau: report the GPU type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261209-amd-staging-drm-next-v2-6-8d301401c16b@amd.com>
References: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com>
In-Reply-To: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Alex Deucher
 <alexander.deucher@amd.com>, =?utf-8?q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, Jani Nikula <jani.nikula@linux.intel.com>,
 "Joonas Lahtinen" <joonas.lahtinen@linux.intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, "Matthew
 Brost" <matthew.brost@intel.com>, =?utf-8?q?Thomas_Hellstr=C3=B6m?=
 <thomas.hellstrom@linux.intel.com>, Lyude Paul <lyude@redhat.com>, "Danilo
 Krummrich" <dakr@kernel.org>
CC: <amd-gfx@lists.freedesktop.org>, Mario Limonciello
 <mario.limonciello@amd.com>, <linux-kernel@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>,
 <intel-xe@lists.freedesktop.org>, <nouveau@lists.freedesktop.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F2F:EE_|PH7PR12MB7820:EE_
X-MS-Office365-Filtering-Correlation-Id: 616afeca-5d66-4d13-49b3-08df56356a8d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|7416014|82310400026|18002099003|921020|22082099003|10067099003|56012099006|261102123227099003|261009221227099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: 8dieRuigGuQXixI6qDL1kPyb5XFndx5uKJOvY784XWM2U/VAEXY9gTNbks9/sGmbuWW1SGwVSVxOx26SN8I5vRO1utcdnyOKgeLi3JXZ67pJZYv+ULDYPuFy1rzartmjuIzu/v75p3R/qSKWRxhtQzahmE2GKJf8bSZH7VNdGvWJHQNAVmWUMahEn+QaZ2yD7JSXbFodi7ytxiCh64tlImJqkl468525mdM9v4tFC8Ycqr+9QOP997CBG9HU80vh2Ci3bz3S643m5oRclt3LQwkkp5L5GTkjdlsPlgh7sUe+O6/Q1sAajZgbd1OFZRm0CJ1Jt4xxfOoKo07hhiGkH79d4GJP+am/OtDolrxf07MOzWi9CeIfwnM56XSkd1sy2FOStxF476eLcyVX/4gzbJ39VmWpXZnT2sUSG/omJYyU5nXdl1K+EYXZYQLLg3rAhhDYOnZEy00rWew0rgnCFS/fuQTwUpBlAuYCgxUzMHZ2rjT2HrHCUXNd7NqmgeE7s58fGA0sgHLCof0b2p0qji84Si3Ut4iZXgPL0rC9XVNZbesDx4+E5nwhk910w6sodl7ezgdPNGcJmg1ct4+oRN1BWL02kWP0c7xqr2kNpSmHEk1fvp8wXW7WnfJE5fKHlGXwgT3+3DEnKXb4YCAqB9L5wwe6oCUuh+AmmRW4ARhxFWlskrPdRd8GChQe8zOVxhmYKptkVzQDkTX1ePGq1fmX7EGlQoJdtlrD16zI6N46rPSqun61gHX+bdb2k891
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(7416014)(82310400026)(18002099003)(921020)(22082099003)(10067099003)(56012099006)(261102123227099003)(261009221227099003)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: aP6+JhxNONRQIFnlp5Cq59FImAk7rRRtnMJCbOb5Yl/sGuHYNui8datcbcd/MHghkrkpHLx3De/kcMBbQ3MPEXCPayrlhngR4jNh1YFXU+y12G1BUHOKsNqOLCvUz/neVROj7+DpTHhphbNjm1jABs/JCVXPheeQphRp4L+n9QhK85nQUFOcvINpqNvYY3Oqg97/NuVe8WTfoh+pIKoze9MYdEZaxaif6oswHhO3nXgRlm9OZ04C/5soBHdeYPkTMA48p9kzO/Z/sBxWggiKBRLBYa4I4VmP++Dvm7R9GSGuS0i3zDjPytDvoHpyhJkhJqVxw9NYSUSyzHbG7bnGMxPCTWBwTmA2UYXE/huUgjVPUuEeIuhafldwQPioJwd/KRwxeYPTMrmRa6H2d1Ra5gLyKqaEnbnD8JBVE2rh+Rst7+ERw6MXBS9dAkdQ3+kT
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 20:45:52.9664 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 616afeca-5d66-4d13-49b3-08df56356a8d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH1PEPF00062F2F.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7820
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

Set drm_device->gpu_type so that the generic gpu_type sysfs attribute
reports whether the device is discrete.  Chipset-integrated (IGP) and
Tegra (SOC) devices, as reported in the NVIF platform, are integrated.

Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
---
 drivers/gpu/drm/nouveau/nouveau_drm.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c b/drivers/gpu/drm/nouveau/nouveau_drm.c
index 30311688618cc..30233fdae23aa 100644
--- a/drivers/gpu/drm/nouveau/nouveau_drm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
@@ -695,6 +695,16 @@ nouveau_drm_device_init(struct nouveau_drm *drm)
 		pm_runtime_put(dev->dev);
 	}
 
+	switch (drm->client.device.info.platform) {
+	case NV_DEVICE_INFO_V0_IGP:
+	case NV_DEVICE_INFO_V0_SOC:
+		drm->dev->gpu_type = DRM_GPU_INTEGRATED;
+		break;
+	default:
+		drm->dev->gpu_type = DRM_GPU_DISCRETE;
+		break;
+	}
+
 	ret = drm_dev_register(drm->dev, 0);
 	if (ret) {
 		nouveau_drm_device_fini(drm);

-- 
2.43.0

