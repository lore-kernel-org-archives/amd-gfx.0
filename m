Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED73606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 15:28:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Rh35q+98
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C10D410E75D;
	Tue, 15 Dec 2026 15:28:39 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011038.outbound.protection.outlook.com [52.101.52.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 93C4210E83F
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 15:28:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WlrwrQgc8doh1Iw/gjaRJAS9zlfVGwh2RNQ2/WWnBY2Hrw0Rn5/ORDduyfPE1Z3yrx9CkA9Sf83IVPeB0tPBKUaWV3PjX9eATPiNStihKnJamN0CX++P5BAcR1bnwO3lLGI9QeRFV8vLwYfthZrredwbW1QwfDg34EEwEpg12Eim7xFxfgAumfPeSX2hJTM2fVbVpycRLG4kAaRjALutG31bop+Uchsu2yNhAGPxPO+5QLDxZsmXOlykLOX04AnjKPn8vFuCwk/7T/Xjfuk7gOLsmEi+oqaTQphkAZI4cgnK4Rk595ZbMeUZpZ/IaULHWc7LGGiXpGZ+ypQBiAzObw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h9EMBkF+jW2yk54FpFxAYRHYqLJFRZj+Bv2W6X8y8dY=;
 b=TzwEyfJ/boTSbNtmoqbTXluESt/SC+m4yT7BPIGShDEryNlt/T2e0CBUxTn7w3PedqHZN1w8AXrkTB7c+/fhmON+Gx6/nDJbvlQxrdy0HpP/Gx6ykdYWzgJn6uYakn1g02HfBloM3nGbn6k07ix6JqrhGcYF7sFxK4lb2PetB/X9tZ0b3KBUzzUbFLeFFANetqmrVrt1yJ70LA0vpQ8K0EEA87HUJ7CGBq5aetdaEeyYcE/LjOnfSIUnhxmNaRKiq7ZWTOHKY6bQkcJD7EELlD3K90gYTY0hooDN0pYxc+rcrZv/wae4f979cmsF8DmlHE5DqV9pjODpfTwFFcykuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h9EMBkF+jW2yk54FpFxAYRHYqLJFRZj+Bv2W6X8y8dY=;
 b=Rh35q+98zGofeq1MPw9U/hwRw/k8zptkghsryF9GXhrRAv6iqnSRYlFwl5zvok+WIgKzk7h2kCyTrfeXl27K4Py93vU3Lsqk6XRQrJX/cQXClOmWkBce3kuW3mc97jDkwZCN5Qbd7f3SlCTC3J9Fvl9MTK4AJ3Z3GxBD5ktXZPM=
Received: from BL1P223CA0033.NAMP223.PROD.OUTLOOK.COM (2603:10b6:208:5b6::8)
 by CY3PR12MB9607.namprd12.prod.outlook.com (2603:10b6:930:103::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 15:28:23 +0000
Received: from BN2PEPF0000A894.namprd04.prod.outlook.com
 (2603:10b6:208:5b6:cafe::12) by BL1P223CA0033.outlook.office365.com
 (2603:10b6:208:5b6::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 15:28:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN2PEPF0000A894.mail.protection.outlook.com (10.167.248.186) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 15:28:23 +0000
Received: from MKMANAATHAN01.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 09:28:22 -0600
From: Abishek Naathan <anaathan@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <mario.limonciello@amd.com>,
 <Maharshii.Patel@amd.com>, <christian.koenig@amd.com>, Abishek Naathan
 <anaathan@amd.com>
Subject: [RFC PATCH 2/3] drm/amdgpu: use BACO for dGPUs in s2idle
Date: Tue, 15 Dec 2026 10:27:48 -0500
Message-ID: <20261215152749.1342-3-anaathan@amd.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261215152749.1342-1-anaathan@amd.com>
References: <d3c0cac5-f44e-4fea-a99f-db0f40f9f840@amd.com>
 <20261215152749.1342-1-anaathan@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A894:EE_|CY3PR12MB9607:EE_
X-MS-Office365-Filtering-Correlation-Id: 27103542-4796-4835-2a3c-08df5ac00e97
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|82310400026|23010399003|56012099006|5023799004|11063799006|4143699003|261009223027099003|13003099007|18002099003|22082099003|261102123227099003|261026140227099003|261022075727099003|261026121527099003|261022105027099003|261028144727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 0HpsI15eRjRTpXAoiemnVlWi3y+FkTu8GitLzkhvHCOOeKnSV93ZOBoMtvPLLkFzNar2EnWWOg8OT9reSLcsPZcu9ncHldS3g4+6O3Z5GWWBTzgKvmdPd++5ScLaqz0NUmzzs/sOCrlZZeMhtpCEDKYNNORmzrRXdZ1DtOnKUNR409JmwxB3Nyr6mYJV7mq5V17yh09pGC4llnNuUR96St1g5q83i/sVzXNAL4Hj+T2GiE72AB/QV8ychYGD+M/gAyThD4lu099wwxWXSKsVOa1uBGZgAhxMebE4k2awKcces2TpbybExV6JQevV3ks1ourofJmE1YUFKUJZjGdYRRJQRbKHT2585ppyj0dxzFaVo7FH7sFiET9eofdMCouo2RLE3XKFcIbdK+WFLmL6c/D9qumTCok3mv71tHdvii6+Ldt+mKn7Xr4WsfUQw/AqsGxyxWC4Ve3rz/8q6R3q2I+ClhOHh1iYeyJ7e5BTJFGircoAAKVFI2+KhozV6dVSS5b47X7hoqqwCCUgVrpqT5ASX/sFMsaHkWew439Vfr02r7zfsWSIsTdDtvwc6gUv4sR+4kpaxpFQywJoLxbUGbQIysX5TSakMCA08VtVN7xMquGpM50abd5k40QUOCEqlg2B+pUHRA652aHeE8vX3SP374KWHnrrMn2NmqtgMkqUeVUnHauEuoPeYED3IJTLc4DKYf3Kmy+lsXdnBR7b/A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(82310400026)(23010399003)(56012099006)(5023799004)(11063799006)(4143699003)(261009223027099003)(13003099007)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(261022075727099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: afAYk5mySQoWkdFrdJB8Y6+N2ayVAaEGuxmROF1XE0Fb+ync2goqUsn5butp1ztXt/OudgBOQwVK48lBIxdmToZIwSMGINVPkTFJzQjRE95UBJTPmlHjgaoipA+cCgR+aOdRPsYAqm5Fxx3Tp4sM5BZVuzCXh99+u+NW7tGzQCjcR2cG706EFoJu2OysG724eKRZy1dmZxIbEz9OScjtm8aqaH97+ofhuWefuzJBSPqc80qxUScpyA6Meg6hSJHotjqq9KDHK0r4HX0i4nl1ywDvOaY2hhWm/c4mhdrQ0DZuTmmJkgiI/nbOo5EJPLZB33O2qGBbKErVhPihTYfrjpyBoDOGkryuOW1hpWZnmZiG7e9J5uM/RTx+ZTK4maJdo9P7wmCOXsGagds3ycdAZUXh2h+i3F6Yx+n/KKhLEn58C8ttc2Sr0oVon45Hd7FO
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:28:23.4484 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 27103542-4796-4835-2a3c-08df5ac00e97
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A894.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9607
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
X-Spam-Status: No, score=-25.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_acpi_is_s3_active() is always true for a dGPU, so a dGPU takes
the S3 suspend path even when the system suspends to idle. That path
stops the SMU and expects the motherboard to stop sending power to the
GPU. Desktop platforms often keep the slot powered in s2idle, so the
GPU stays powered with nothing managing it for the whole sleep. On an
RX 9070 (SMU 14.0.2) the junction temperature rises roughly 13C over 60s
and the fan ramps until wake, where the resume then has to reset the
ASIC ("S3 suspend aborted, resetting...").

Use the runtime PM path for BACO/BAMACO-capable dGPUs in s2idle instead.
This would suspend the IPs as runtime PM does and enter BACO, which
keeps the SMU alive to manage the card. This has to happen before in_s3
is set, as amdgpu_dpm_is_baco_supported() refuses BACO while in_s3.
Leave BACO and resume the IPs on resume. If entering BACO fails, resume
the IPs again and fail the suspend.

Closes: https://github.com/ROCm/TheRock/issues/9344
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Abishek Naathan <anaathan@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h     |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 43 +++++++++++++++++++++++++
 2 files changed, 44 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index 9d7fa1aa6..eff80fa4c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -907,6 +907,7 @@ struct amdgpu_device {
 
 	/* enable runtime pm on the device */
 	bool                            in_runpm;
+	bool                            in_s2idle_baco;
 	bool                            has_pr3;
 
 	bool                            ucode_sysfs_en;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 60d1c194d..d88aa4334 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2652,10 +2652,23 @@ static void amdgpu_pmops_complete(struct device *dev)
 	amdgpu_device_complete(dev_get_drvdata(dev));
 }
 
+static bool amdgpu_s2idle_use_baco(struct amdgpu_device *adev)
+{
+#if IS_ENABLED(CONFIG_SUSPEND)
+	return pm_suspend_target_state == PM_SUSPEND_TO_IDLE &&
+	       !(adev->flags & AMD_IS_APU) &&
+	       (adev->pm.rpm_mode == AMDGPU_RUNPM_BACO ||
+		adev->pm.rpm_mode == AMDGPU_RUNPM_BAMACO);
+#else
+	return false;
+#endif
+}
+
 static int amdgpu_pmops_suspend(struct device *dev)
 {
 	struct drm_device *drm_dev = dev_get_drvdata(dev);
 	struct amdgpu_device *adev = drm_to_adev(drm_dev);
+	int r;
 
 #if IS_ENABLED(CONFIG_SUSPEND)
 	/*
@@ -2671,6 +2684,27 @@ static int amdgpu_pmops_suspend(struct device *dev)
 	}
 #endif
 
+	/* dGPU in s2idle: use BACO so the SMU keeps managing the powered GPU */
+	if (amdgpu_s2idle_use_baco(adev)) {
+		adev->in_runpm = true;
+		adev->in_s2idle_baco = true;
+		r = amdgpu_device_suspend(drm_dev, true);
+		if (!r) {
+			r = amdgpu_device_baco_enter(adev);
+			if (r)
+				amdgpu_device_resume(drm_dev, true);
+		}
+		if (r) {
+			adev->in_runpm = false;
+			adev->in_s2idle_baco = false;
+			return r;
+		}
+#if IS_ENABLED(CONFIG_SUSPEND)
+		adev->last_suspend_state = pm_suspend_target_state;
+#endif
+		return 0;
+	}
+
 	if (amdgpu_acpi_is_s0ix_active(adev))
 		adev->in_s0ix = true;
 	else if (amdgpu_acpi_is_s3_active(adev))
@@ -2716,6 +2750,15 @@ static int amdgpu_pmops_resume(struct device *dev)
 	struct amdgpu_device *adev = drm_to_adev(drm_dev);
 	int r;
 
+	if (adev->in_s2idle_baco) {
+		r = amdgpu_device_baco_exit(adev);
+		if (!r)
+			r = amdgpu_device_resume(drm_dev, true);
+		adev->in_runpm = false;
+		adev->in_s2idle_baco = false;
+		return r;
+	}
+
 	if (!adev->in_s0ix && !adev->in_s3)
 		return 0;
 
-- 
2.43.0

