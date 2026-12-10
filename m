Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D28A606A330
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 07:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KR3yUWnx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BCD751127DE;
	Thu, 10 Dec 2026 07:14:59 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011000.outbound.protection.outlook.com [52.101.52.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E1541127DE
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 07:14:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dGX5AKWtcux9cwdxfuV2neE/kd7XsgEuM2qp66x2f/MYONqiog51g0eK1Ial/G9ejBn7eL0PtaDhc4hW3KhMWQFw6ga3k1X+8SSHkBUumQW0IZCI8gM847/CAUczadTEUz+GjBLACA+O5yovLxTIh8xuHq44OaNJZGCFlAgFyiiBhMg9gibPBEV5RZp8DR8bWZBm1UcEgWiwTvoEQtEgmfVEeugdisYGPhlxIpNc+eYXJ7g9l+efhazh/mqYAmO73uAsvWQ1bapZrGQj6yzw54tleX2xMD/hgjUu7Axhq6A4du3wYrX0/7/Dsh4E5ZOAMRYy9kBLAPMXRpAwqfg+bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R5UCWyNqUj/F5y3tyoSW08unAIAc5ca9HKGMgpjC9cw=;
 b=PWY2SOusCoZowJwapp74g6eK8rkakvC0Kz3Qoj23H2LTk/fDPVVkn38mzeUCASD+LO0TBLUdB94tILq53zD7EtAzI43wDPGlYWfR8Wf9SnKhEQQePPOWr6RWrOh1BN1AufGAUnAeWgTu4qbuT8gX4YPiwPyyqyilYEhQpwLgAUV4a6d8EfzR1WY2g/cYSkVONwX5AoDH92+uhw5k+p8JcgIN9sKKnJBcA1zDtec5TnEzZOqzhBtRbxzVJZu0AtjIHAGBhpgRNT8NuAhdyOgDs2fDFMVJx5+RYtsdL1KxFSag0QpHnjVM7hKLookz4O3cJH0cp4WbDJ46ot7Wjtg/og==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R5UCWyNqUj/F5y3tyoSW08unAIAc5ca9HKGMgpjC9cw=;
 b=KR3yUWnxOOPinK/ZSwz/EEXleQrV896gL0SeSgJ2zC4QaPYjFIB8VxVo1q+liwKyuYEI6/uaJNLvfzmuanYseAKBaezcZ2TIRIMo8nJs0fmjyLCkHSk2UI7I+the1EEK+lj3AidRMHYJCK4feHVeLmnG2XaYDqe70zEVJaFyA2M=
Received: from BL1PR13CA0430.namprd13.prod.outlook.com (2603:10b6:208:2c3::15)
 by MN2PR12MB4253.namprd12.prod.outlook.com (2603:10b6:208:1de::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 07:14:49 +0000
Received: from BL4PEPF000003F3.namprd04.prod.outlook.com
 (2603:10b6:208:2c3:cafe::86) by BL1PR13CA0430.outlook.office365.com
 (2603:10b6:208:2c3::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.8 via Frontend Transport; Thu, 10
 Dec 2026 07:14:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BL4PEPF000003F3.mail.protection.outlook.com (10.167.249.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 07:14:47 +0000
Received: from asad-mlse-vm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 01:14:45 -0600
From: Asad Kamal <asad.kamal@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <lijo.lazar@amd.com>, <hawking.zhang@amd.com>, <le.ma@amd.com>,
 <shiwu.zhang@amd.com>, <alexander.deucher@amd.com>, <Kevin.Wang@amd.com>,
 <asad.kamal@amd.com>
Subject: [PATCH] drm/amd/pm: fix hwmon power1_input above 2147 W
Date: Thu, 10 Dec 2026 15:14:31 +0800
Message-ID: <20261210071431.2936142-1-asad.kamal@amd.com>
X-Mailer: git-send-email 2.46.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F3:EE_|MN2PR12MB4253:EE_
X-MS-Office365-Filtering-Correlation-Id: 7f35f674-49a5-4b1a-6308-08df568d4603
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|18002099003|56012099006|261102123227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: eOwz3zQNqrVhowuuzWNwNjDil3AACEv7mlDLaHd+U3sXHwgqIUtCOTCw2nw4ZFbvmaUVBZiOSuKCE2ctW2MvhNfIVRALT3kz3YHlOObSPRNlx0DnwI0h5H7FXf7CU0HNiPsW1hkl1cNJuZHlxlfzDCanZJ0kxtAkpVr/gLDtbaiuhT/0+maIAwn/J4JiTsJmvspu9FKwvB+HzlPil9J3lRRmHZ5jf7DKh8O8gqBwqMUS7BevoTeAtduIAa8K1qSWo/hFgIhOTc0Bhz6EHoTV8QqFMyB5or3Wk/VOwdhYRHyo6bx4MEyKHDnn1iOrMHgJVThSx73Z5beYAG55L80ViDa6kRmkXWu67+TzjCfu/I+5/fLnLJBaGalPUUfdhOmxLau3GBCmu5B4pkw1OgKyVZ6KnXVNKS7N9mbT/lfw5YlPlWq91YamVvq8cp8iu0wCaAPmgjgnuYnIs5Hrt+aIcFikPYImep/HZ9NdnQI5malca4An0pjFLH40GlXcu/dtxneC5qJO2lgGmry+tlYMRHeoBOOl1vmCMeLZ6N3xJ+Xy7pn4S2OcrxXCyd66tXjCrUPFbDKjGWcETIpos9TpJUVTsXkMMFdrwFTeUhQJleXcwXY7yWAA9akMD8b5cNVHKIuZNlfxJXH7LSxjiVHKNDyJWo27NmP+DIPkbQCOepuZCHJWslcYiHmvBhctmQaeZWPtO4cyktmjRUOyDVwLyg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: IhTBjGHz3/4TIaozxX3vJir9pGbS3dgY90E6hbYJayd6kEov2a+PKv8DMwZkBxVDkzROtiSQ/IxeJHiLovGwkwvNI8f0KTcCpBpcHo9cJYG1HrJP5zaDESvNDl4g7tjLFzdhbSY8kAEIDwQte/vnL9GCpgrg6RNHML2o4RHKV+GlgfjxR3uLBLYpSgCtG7qlA/wimauApC3jfFSCSJymxBZWMWMn1bS4Oh462UgvC3yRTmRatKLBL6mdIHKqG12RHmDNd4MWaD8AEjVALPDXJh0bfk729A5EXQYAUnazF+Iw41lyg0ENHW8VTurCYfzjdbaeIt49W41CRbv5aZQOAapYzj0FdUrMxufM9Zy2dU2cYLuREJcvZtM5JY/d4slNN26v5J471nhMvmp+QKFu3WyD/ELQuDG9kbNEUIMg241S74ABCO6aFKP0qyiEcoXw
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:14:47.4464 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f35f674-49a5-4b1a-6308-08df568d4603
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL4PEPF000003F3.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4253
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

hwmon power1_input and power1_average return microwatts through an int,
so values above 2147.48 W look like errors. Return the status separately
and pass the value back through a u32.

Fixes: 757ba0790baf ("drm/amd/pm: use milliwatts for GPU power sensors")

Signed-off-by: Asad Kamal <asad.kamal@amd.com>
---
 drivers/gpu/drm/amd/pm/amdgpu_pm.c | 31 ++++++++++++++++++------------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/amdgpu_pm.c b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
index 48c52ac0fc77..65be0ccc4bf1 100644
--- a/drivers/gpu/drm/amd/pm/amdgpu_pm.c
+++ b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
@@ -3374,44 +3374,51 @@ static ssize_t amdgpu_hwmon_show_vddnb_label(struct device *dev,
 }
 
 static int amdgpu_hwmon_get_power(struct device *dev,
-				  enum amd_pp_sensors sensor)
+				  enum amd_pp_sensors sensor, u32 *val)
 {
 	struct amdgpu_device *adev = dev_get_drvdata(dev);
 	u32 query = 0;
 	int r;
 
+	if (!val)
+		return -EINVAL;
+
 	r = amdgpu_pm_get_sensor_generic(adev, sensor, (void *)&query);
 	if (r)
 		return r;
 
 	/* convert to microwatts */
-	return query * 1000;
+	*val = query * 1000;
+
+	return 0;
 }
 
 static ssize_t amdgpu_hwmon_show_power_avg(struct device *dev,
 					   struct device_attribute *attr,
 					   char *buf)
 {
-	ssize_t val;
+	u32 val;
+	int r;
 
-	val = amdgpu_hwmon_get_power(dev, AMDGPU_PP_SENSOR_GPU_AVG_POWER);
-	if (val < 0)
-		return val;
+	r = amdgpu_hwmon_get_power(dev, AMDGPU_PP_SENSOR_GPU_AVG_POWER, &val);
+	if (r)
+		return r;
 
-	return sysfs_emit(buf, "%zd\n", val);
+	return sysfs_emit(buf, "%u\n", val);
 }
 
 static ssize_t amdgpu_hwmon_show_power_input(struct device *dev,
 					     struct device_attribute *attr,
 					     char *buf)
 {
-	ssize_t val;
+	u32 val;
+	int r;
 
-	val = amdgpu_hwmon_get_power(dev, AMDGPU_PP_SENSOR_GPU_INPUT_POWER);
-	if (val < 0)
-		return val;
+	r = amdgpu_hwmon_get_power(dev, AMDGPU_PP_SENSOR_GPU_INPUT_POWER, &val);
+	if (r)
+		return r;
 
-	return sysfs_emit(buf, "%zd\n", val);
+	return sysfs_emit(buf, "%u\n", val);
 }
 
 static ssize_t amdgpu_hwmon_show_power_cap_generic(struct device *dev,
-- 
2.46.0

