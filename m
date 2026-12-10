Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E7A2606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 19:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VUIyn8BX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D90AB112DFC;
	Thu, 10 Dec 2026 19:36:09 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012016.outbound.protection.outlook.com [52.101.48.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF6EB112DFC;
 Thu, 10 Dec 2026 19:36:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KOqSS+JFbQ31wY+wycZJsmWrRbH3riMGGzoKkzmudf/C5lmFRdLCTNDz0INRJTBuKvED2OsYqI9cczgO98J6oHytF1Qz9UloLxvRwLRzOeeRbk6Fy+T9OATqrTQAgNRL0vux8aWIvEAmx9Rr+kjQILClMf2jXQtjmEAPLKsyJer8yocVWVdPgo2G0GI9U9D4nr7s904PK76Nq1wcJ0tNHGGrNAPYWB1997yWfjWGBkrf9UaDWshAbCBy/wMAtWrEWP4bVd8nsIpREQu/J6U+vCSt/5xh4WYZfe1jOHezYMbkFkT8Vs+taewTVpUfogkU5riyG+5iRt/TNMjavVP6hQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zW9MEgMc8KOhZWc2mVFgjnnk7JeJ5pusuLLPsadr+Yc=;
 b=c0T/iQfpAtchIc1a3kvySr9pVPwYJpPeLUbbqJX7FdUBJaOdyTUlM6EaNpKAWD1aKS176iHys2eSRO6TVzO6Q2zTgXUz4j5MIJ1XQ6rn8nKOCWDiZVcBCxqyvR9hwh1PwyyaCsMq6DlX3T4pH4f0j+kdx0RE+m10EYoNj2FEbPCZjW5wORMLpC8vUefoPG0ThpVWtSjzZdOVqnd50VsZyB/yOm3AA8xd7cTXwurEOKjjnwScZENfr3TMwxx+V7+yKXi3b6OECYr/TcOWyYkB5Fq7bFyONAYWcpIUqrvjSUuOoGqVu8RAx1oywSwiu7h4z3/QBLaudmune7EB0OkHqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zW9MEgMc8KOhZWc2mVFgjnnk7JeJ5pusuLLPsadr+Yc=;
 b=VUIyn8BXGiIWK2H729zQVxO5GkssPrESonXWb77Aec2ouN7IPYgsPo6TuxSRLiiuFEs1m2k0vjbpSzLohTnihtGMD7KuV0X9Uo2jss3mZjkodWqVnYkBMa/RKMQYfZrQltjOFpfkTcm58tSZNAJZ4DRW/sj1Y8MVcoDzYvpmC6c=
Received: from CH8P221CA0003.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:25c::16)
 by IA0PR12MB7649.namprd12.prod.outlook.com (2603:10b6:208:437::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 19:35:59 +0000
Received: from IA0PEPF00000045.namprd04.prod.outlook.com
 (2603:10b6:610:25c:cafe::5b) by CH8P221CA0003.outlook.office365.com
 (2603:10b6:610:25c::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 19:35:59 +0000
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
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 19:35:59 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 13:35:57 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Date: Thu, 10 Dec 2026 13:35:45 -0600
Subject: [PATCH v3 4/7] drm/xe: report the device type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID: <20261210-amd-staging-drm-next-v3-4-455f9141ea0b@amd.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000045:EE_|IA0PR12MB7649:EE_
X-MS-Office365-Filtering-Correlation-Id: c1a707eb-b5c3-483b-4fa9-08df56f4d145
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|7416014|376014|82310400026|22082099003|921020|18002099003|10067099003|56012099006|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: qjD4y90vrBuCMcaGM1or1mWMJHCNxk38bPQqtW4Wvtt+ttMv841RvTAcGjBFZMiC3nboxOy9AWF0SqEud26/hzpBTfG/jP6E1U5ahRrccVTOtQf4dMGGME9pnTLmg4K2/ojLTZ5vFVBrBHsbi590gTZgTrZAP0urnVOjz+TretVg2clagbD+phfR8kaZ31tn+kztIHok67Hriy3QWWdcthLrl/tSHnsJGVXhyuswg/YSMj8Dz6Qs3l6sXf0A5TSpaBBtNh5XWJZPNnD4ZgcmVFmDCxsgh0pM8xt43e2FXz36XtOXrRd3A5f9QzBky4hq+SgBHcp4AzQTBsO5LMcb+9xIHrRspngXY8SqOA86hllU0t5hHSpaZJx5VndG7eKJm3cgiH3t1j1WTgMVGXoWk0oxsyNhB7YoG/TachsOUZPO3BGZGBi9noU9Fi6jzNaJXlh74Kr3Ryz+9EaXq9bePLdNX3y39/XZLLa6P5ZMIl3GaMDsAurpygDKS2mblLfedDHrwWroORscu/XtpuZNGkOCkrhd7/W0qi9q1/jx3+1PsjkHz2k90pF+l5K0hvHLxp4BGMAsiQTIA30pejWAp918z7l73ReNfFUSF8vFVLKGeQUEftuN1v9zS9pMU2Ze+RcqcxqbCVNM3mqUNOJBeROT0MY8MOBgkEqM3lMmPZ+xpV+VzYFY2XaGfWtKvefhurnfPCrHmFT+1CayClNbFM3y10rfrgSr//MJGgKyJuU7XTUy850Q6CJFAd3LkO1L
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(7416014)(376014)(82310400026)(22082099003)(921020)(18002099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: iMFNiFe2F1lhbzqU8JHW3eXwA7DJpNClWxskybXx2SiJFHe1U/aUzACC35vYZrC+JRqEhdYa9ID5qLRi0iqIHfTvsG5AoQ05vixxWsU91h3cXoBe6s8jqwp/eei6DKaKN4Ex0uuRe4S/sFEXCJbNKK+4I2cVlLxudNWp1OSmOQvcfMXM3EpXYzm8RbQN091l8SBjiiFQABvsG7WZk0buyGS/U7aPh1dAy9nJO815guTJaeRYPFAO0phT9Vo4NNK6pSjoaNFoyO50gALR26yjUiaIUWAs1o8clVs+++QQM6rh9MnLVxNPMnZABpu1uvqJjJUmj2H8h/9cIKNK2HHQVod8ZWYH+vuXGaETDNxu39RCGx2Vs33qHhYiTC6xEPbumtl1nUUQd2ujuA9TslkeWwPi+7UhUGoaD4qmOkG3A6OJg3NqWiLyZjSkdJiP5y2G
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:35:59.2434 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c1a707eb-b5c3-483b-4fa9-08df56f4d145
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000045.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7649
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
 drivers/gpu/drm/xe/xe_device.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index 7e6027f49a4ca..aebcc7c4bbe97 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -1049,6 +1049,9 @@ int xe_device_probe(struct xe_device *xe)
 	if (err)
 		return err;
 
+	drm_dev_set_dev_type(&xe->drm, IS_DGFX(xe) ? DRM_DEV_TYPE_DISCRETE :
+						     DRM_DEV_TYPE_INTEGRATED);
+
 	err = drm_dev_register(&xe->drm, 0);
 	if (err)
 		return err;

-- 
2.43.0

