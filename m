Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21449606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 17:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZK8OJsXb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AFB3010F49F;
	Thu, 31 Dec 2026 17:00:41 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011044.outbound.protection.outlook.com
 [40.93.194.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4BD7010F481
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 17:00:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jXWwt7/ymQgPAa/ilzQ0JrBPSOhoJrKz5Hf5nmuJmMHZ3kum+AkrsQYbB2VFKgOL58sdeN35g+YQlHguzIJ1l5ndLEFvisx9jWbOhSm/r0g5ncBBWNeZOmoVCua13/23dvk0O0gORf7i8z2vxqpC05PNOFwfrKA3olHWLU3h3E0/ifeTsyK71pYoiLRRwfi+wwxFf2RakrOl45q4CoCu3VvuouKB5Gupr6mo7IZnBD8k4X8z85udt6xvahnAqQ++dJocPjH4NeweZgnr6VbZ5VFlNhXisdT5sRCny2YVmpcUNzaYnGZhmnQPQLatddLSx1u4EHdWXRzskG7oe1hKxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NwN0Z7Okt52cw6obud57zxYajDAPEO8lDMixJ2How/c=;
 b=FKTZjNDmGnnS/bZIiIg6TxAwXKSohCtpmBVwIJwm1qOCSVpUdS9fyDjXWt9Ds6yU6jao/nJEtTAJi5xL3ukzDlWJsHnNg172b2pYngaQq/6gnWSb7/PpgCnzlOmQN53rdJ5PWhlCD/x9MowbRcsVRuMqMNbzAlz6NRcfQM7kCiOQKamlxG0Ol95U2icMAfN8767c24rgdWd7nV14Hc1Ilm0ldZRYxQHIQ8gOcrPdTlugKXpvLuD1OO+ktmyPM44DZ7virvCpMgjiJSourgK611RGGa6rh5sCGvQOCpOxd+bZJt+ycOwXnXJINf2j1EyAU1xWu+tI098EqHvB+7+Q6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NwN0Z7Okt52cw6obud57zxYajDAPEO8lDMixJ2How/c=;
 b=ZK8OJsXb0iZo86O3B5vs8RZs/R+tgTJ043fao0aVm0GMXkRMG8PwDLqQ8hdUycf3qwYz7QfrebkpNRWV/ItPJ/MqIe5OGt1wp9mI5UDdcogVgjgwG7F7gIH3R1j0Tqd5/k+yfqBSTi0mPBS/9OPRx5vCLpyjNnUWf5oAAmJ1+TM=
Received: from MW4PR03CA0103.namprd03.prod.outlook.com (2603:10b6:303:b7::18)
 by SA3PR12MB8021.namprd12.prod.outlook.com (2603:10b6:806:305::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 17:00:26 +0000
Received: from MW3PEPF00001654.namprd21.prod.outlook.com
 (2603:10b6:303:b7:cafe::a2) by MW4PR03CA0103.outlook.office365.com
 (2603:10b6:303:b7::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend
 Transport; Thu, 31 Dec 2026 17:00:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MW3PEPF00001654.mail.protection.outlook.com (10.167.249.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.2 via Frontend Transport; Thu, 31 Dec 2026 17:00:25 +0000
Received: from MKMANAATHAN01.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 11:00:24 -0600
From: Abishek Naathan <anaathan@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alexander Deucher <alexander.deucher@amd.com>, Mario Limonciello
 <mario.limonciello@amd.com>, Christian Koenig <christian.koenig@amd.com>,
 Maharshii Patel <Maharshii.Patel@amd.com>, Abishek Naathan <anaathan@amd.com>
Subject: [PATCH v2 3/3] drm/amdgpu: use BACO/BOCO/PX for dGPUs in s2idle
Date: Thu, 31 Dec 2026 11:59:24 -0500
Message-ID: <20261231165924.2082-4-anaathan@amd.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261231165924.2082-1-anaathan@amd.com>
References: <20261231165924.2082-1-anaathan@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001654:EE_|SA3PR12MB8021:EE_
X-MS-Office365-Filtering-Correlation-Id: 9d7ba17a-e4cd-4d34-c1e3-08df675f90cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|261223233116899003|23010399003|1800799024|376014|11063799006|5023799004|56012099006|261009223027099003|18002099003|22082099003|261022105027099003|261102123227099003|261026140227099003|261021121427099003|261021123027099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: QnnIcdfxhXctXNrjaZpvWi9emp1XYFzApLUHeNJqUpx97W9v1jOcGoiNYYoNgjzKxe9DRqVkDgahobGty21ghUOR4KVG9yloV8D3ajvH0VZAPu9dt0Pj6lzjMQHhkKdnML9Uq1Fim4AmajrLpCjI0RWv8FoCX8J+aWFzOTeVYEAfmXc8DeR86jYUfS3xe2D3zsYQy/izzUdwLDshG3LZErZeVWa/JoYCREWFKd4KDMhzFosOgSF1XJdCgYfnxMDdO3X5pyEuVaYLU7B7pHs1DWrv6/QiTmCVP91lUGLs33KpnNkbnmkkoWiKKBHZj0bddOprsrnyj7xWJputD05Xv1x3chbHTwOlPSFDqm6mqbcapCpJrNSPVxsoyi5+Bp856G3KNigTmxIrQnimlJpluSAJfBsNv5EdSEieulIXa9Ya14LMUs0fmroqGSfrbQmXE/7YbsRmhSl57ykqkg/dRz0V7+pcnW9+DaOAhZhmYbVk0C6LZKmJzDhxlcD9yUq3XgBxLscKRM3MVpdhbL5xY8do9wYrxnUl9uvm8bTWOWWk/Y9OiBZLTQXSDK+nbjX9ZD8oHfKtFMHta5vzw6ycH02Oy1ahRmF0lkI7DeYUItPKWODK71ZK+bmg31OoqbcbAjt+QoIircGkxOomAqYB1cmc0FYB23N3xNnRz6WO0Wukq6EeJ8j5StZ/tQzvxuAp0sGeJrjY4Bhkj+Juwc+K1Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(261223233116899003)(23010399003)(1800799024)(376014)(11063799006)(5023799004)(56012099006)(261009223027099003)(18002099003)(22082099003)(261022105027099003)(261102123227099003)(261026140227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: rMbJzDoFfbJYO66ag2FEJHhNjaN9DOi9DfUVa/2liRxmbMAfEyPpd+rsKD5dznh9YVDSu9bhv3V4R5szkr1Vxcno89DkFQiXofg0CmAXSkFYGeP3GqRtXEQAnCZTaFgAUbRmOVDYPBAvIBYTtptoiGR09iLUqhL8AeOZ3nVBg8gpxxQ3ab9lYT/osTQm5GkTkLf8kGI9X2k6CHUveEFXkf/CULYHIwC8a6RMh0FmW3GIoF700lqv5zs6VQmp+w3Ksa5Ah59t/Iwc0vOLOsWU9uMlig9CkuPewvs3VLoAVwzKBqNJvFJDDdw9QisLfJdnkiVC7TEJxH1Ik3pgIzFxRhisrwGn/hTyauzH3QSsgQfQgYAL8d2vfbLbYsY12377uvjlE5c+V2SlVbbhAlZarlpiaOulGJ22d6ougbTa8hOT3HnzT0CJhDDqWBZOuX60
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 17:00:25.7517 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d7ba17a-e4cd-4d34-c1e3-08df675f90cd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001654.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB8021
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
X-Spam-Status: No, score=-24.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_acpi_is_s3_active() is always true for a dGPU, so a dGPU takes
the S3 path even when the system suspends to idle. That path
stops the SMU and expects the motherboard to stop sending power to the
GPU. Desktop platforms often keep the slot powered in s2idle, so the
GPU stays powered with nothing managing it for the whole sleep. On an
RX 9070 (SMU 14.0.2) the junction temperature rises roughly 13C over 60s
and the fan ramps until wake, where the resume then has to reset the
ASIC ("S3 suspend aborted, resetting...").

Use the runtime PM path for dGPUs in s2idle instead. Suspend the IPs
with in_runpm set, as runtime PM does, and enter BACO/BOCO/PX with the
runtime PM helpers. In BACO this keeps the SMU alive to manage the card.
Also, in_s3 is not set, as amdgpu_dpm_is_baco_supported() refuses
BACO while in_s3.

Enter BACO/BOCO/PX in suspend_noirq and leave it in resume_noirq. The
HDA (audio) function saves and restores its PCI state in its own noirq
callbacks, and the device link orders them around the GPU's. Leaving
BACO later, in resume, loses the HDA state and the HDA driver reads all
ones:

  snd_hda_intel 0000:0b:00.1: CORB reset timeout#2, CORBRP = 65535

Runtime PM never runs with KFD processes, so amdgpu_device_suspend()
skips them when in_runpm is set. Suspend and resume them here instead.

Based on an earlier patch by Alex Deucher.

Suggested-by: Alex Deucher <alexander.deucher@amd.com>
Closes: https://github.com/ROCm/TheRock/issues/9344
Signed-off-by: Abishek Naathan <anaathan@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 86 ++++++++++++++++++++++++-
 1 file changed, 85 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 99713c90e..32cb3e1f1 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2683,6 +2683,26 @@ static int amdgpu_bxcx_exit(struct device *dev)
 	return 0;
 }
 
+static bool amdgpu_s2idle_use_bxcx(struct amdgpu_device *adev)
+{
+#if IS_ENABLED(CONFIG_SUSPEND)
+	return pm_suspend_target_state == PM_SUSPEND_TO_IDLE &&
+	       !(adev->flags & AMD_IS_APU) &&
+	       adev->pm.rpm_mode != AMDGPU_RUNPM_NONE;
+#else
+	return false;
+#endif
+}
+
+/* A runtime suspended BOCO device skips system suspend but keeps in_runpm */
+static bool amdgpu_in_s2idle_bxcx(struct device *dev)
+{
+	struct amdgpu_device *adev = drm_to_adev(dev_get_drvdata(dev));
+
+	return adev->in_runpm && !pm_runtime_status_suspended(dev) &&
+	       amdgpu_s2idle_use_bxcx(adev);
+}
+
 static int amdgpu_pmops_prepare(struct device *dev)
 {
 	struct drm_device *drm_dev = dev_get_drvdata(dev);
@@ -2719,6 +2739,7 @@ static int amdgpu_pmops_suspend(struct device *dev)
 {
 	struct drm_device *drm_dev = dev_get_drvdata(dev);
 	struct amdgpu_device *adev = drm_to_adev(drm_dev);
+	int r;
 
 #if IS_ENABLED(CONFIG_SUSPEND)
 	/*
@@ -2734,6 +2755,31 @@ static int amdgpu_pmops_suspend(struct device *dev)
 	}
 #endif
 
+	/* dGPU in s2idle: suspend like runtime PM so the SMU keeps managing it */
+	if (amdgpu_s2idle_use_bxcx(adev)) {
+		adev->in_runpm = true;
+		/* runtime PM never runs with KFD processes, so in_runpm skips them */
+		amdgpu_amdkfd_suspend_process(adev);
+		if (adev->pm.rpm_mode == AMDGPU_RUNPM_PX)
+			drm_dev->switch_power_state = DRM_SWITCH_POWER_CHANGING;
+		if (adev->pm.rpm_mode == AMDGPU_RUNPM_BOCO)
+			adev->mp1_state = PP_MP1_STATE_UNLOAD;
+		r = amdgpu_device_suspend(drm_dev, true);
+		if (adev->pm.rpm_mode == AMDGPU_RUNPM_BOCO)
+			adev->mp1_state = PP_MP1_STATE_NONE;
+		if (r) {
+			if (adev->pm.rpm_mode == AMDGPU_RUNPM_PX)
+				drm_dev->switch_power_state = DRM_SWITCH_POWER_ON;
+			amdgpu_amdkfd_resume_process(adev);
+			adev->in_runpm = false;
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
@@ -2763,6 +2809,10 @@ static int amdgpu_pmops_suspend_noirq(struct device *dev)
 	if (drm_dev->switch_power_state == DRM_SWITCH_POWER_OFF)
 		return 0;
 
+	/* After the HDA function has saved its state in its own suspend_noirq */
+	if (amdgpu_in_s2idle_bxcx(dev))
+		return amdgpu_bxcx_enter(dev);
+
 	if (amdgpu_acpi_should_gpu_reset(adev)) {
 		amdgpu_device_lock_reset_domain(adev->reset_domain);
 		r = amdgpu_asic_reset(adev);
@@ -2773,11 +2823,44 @@ static int amdgpu_pmops_suspend_noirq(struct device *dev)
 	return 0;
 }
 
+static int amdgpu_pmops_resume_noirq(struct device *dev)
+{
+	struct drm_device *drm_dev = dev_get_drvdata(dev);
+	struct amdgpu_device *adev = drm_to_adev(drm_dev);
+
+	if (!amdgpu_in_s2idle_bxcx(dev) ||
+	    drm_dev->switch_power_state == DRM_SWITCH_POWER_OFF)
+		return 0;
+
+	/* Avoids registers access if device is physically gone */
+	if (!pci_device_is_present(adev->pdev))
+		adev->no_hw_access = true;
+
+	if (adev->pm.rpm_mode == AMDGPU_RUNPM_PX)
+		drm_dev->switch_power_state = DRM_SWITCH_POWER_CHANGING;
+
+	/* Before the HDA function restores its state in its own resume_noirq */
+	return amdgpu_bxcx_exit(dev);
+}
+
 static int amdgpu_pmops_resume(struct device *dev)
 {
 	struct drm_device *drm_dev = dev_get_drvdata(dev);
 	struct amdgpu_device *adev = drm_to_adev(drm_dev);
-	int r;
+	int r, rk;
+
+	if (amdgpu_in_s2idle_bxcx(dev)) {
+		r = amdgpu_device_resume(drm_dev, true);
+		if (adev->pm.rpm_mode == AMDGPU_RUNPM_PX) {
+			if (r)
+				pci_disable_device(to_pci_dev(dev));
+			else
+				drm_dev->switch_power_state = DRM_SWITCH_POWER_ON;
+		}
+		rk = amdgpu_amdkfd_resume_process(adev);
+		adev->in_runpm = false;
+		return r ? r : rk;
+	}
 
 	if (!adev->in_s0ix && !adev->in_s3)
 		return 0;
@@ -3166,6 +3249,7 @@ static const struct dev_pm_ops amdgpu_pm_ops = {
 	.complete = pm_sleep_ptr(amdgpu_pmops_complete),
 	.suspend = pm_sleep_ptr(amdgpu_pmops_suspend),
 	.suspend_noirq = pm_sleep_ptr(amdgpu_pmops_suspend_noirq),
+	.resume_noirq = pm_sleep_ptr(amdgpu_pmops_resume_noirq),
 	.resume = pm_sleep_ptr(amdgpu_pmops_resume),
 	.freeze = pm_sleep_ptr(amdgpu_pmops_freeze),
 	.thaw = pm_sleep_ptr(amdgpu_pmops_thaw),
-- 
2.43.0

