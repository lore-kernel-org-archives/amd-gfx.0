Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 711B2606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 17:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jtcQrJlc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0BE8E10F47A;
	Thu, 31 Dec 2026 17:00:38 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013025.outbound.protection.outlook.com
 [40.107.201.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FFF610F47A
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 17:00:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NHR1D91ZYhokznF9nIHIKJk03W5e3vIIwkujZvSfTIFQv8igBQCJ9k4c8S2/uiBSXP1aiGCtxrZl5gmTBh345CP1Zp/7xWYZQu/CzAGxXj8X4UBvDZwz26R+43GGocA0Ts7qMBVCuI2V4IinTIyH3sEQRs0AsubtZzk28xoeRh4PAXg0lUl5vRKj4cUbe+E7hCiGeeKjUJJPwQiYcAXkoo59qKosC2zGajXAIH9w2drXbMBrNfPg11//ngdnebzUKF+I913BZcLjCLiS3OJt9+zN14FU9aCB64EzMo6QLqVBkLhijqQUILVjK2wuXZQFO7lRGt4dk//IscwBUCdx6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KQliF4OcnfTm2mVP1DeopjXWLdDg+sU2R7SgpcBvFuI=;
 b=sDpfiR4wY26vS4gzrUWhwEOIdR5XIatKOos9Sn5cHK7LzNTvlc6yQ/Jp952/c1SFptQA/i4MksdvojhN2mDtSZ/13qc82VOE2y1ZDEZCtP6X5VXWdEWX9tedk8CcDNGGqF8CNqtplTLMFrlOuE+BeiSo7cylI8VkOM83WvFu4NaaIMeFdtrg/Jk/8+OIFXz3TzDAvzJU6aleE6GBan3vvBna3mL2tZk6OFRdX4KiOsnHJ/DZBCfnF1/83czTGwgdP8G0UdYMMvVF4KKGoKIrwzLaYE0WOFY3xVQdmwcrFdoQRJe9jYbYh1mPwfEk1g+G4pUmdu5GcGABC3st7NI+Pg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KQliF4OcnfTm2mVP1DeopjXWLdDg+sU2R7SgpcBvFuI=;
 b=jtcQrJlc9W2Gi09f4rGgIRRCO4/5LO6/TqxYBJigtiB4WjvotMJKMl0DyLPL6l8nSwoPuB0UrMqshxgreQgvcoKrV1ZzAT39dRPALFPXx1cy8lPMwq4Oof+XkwehJDTpUd1IWWB5Wl39owMJAX5BARn6OcwyYSAbjaMhPhLtaZc=
Received: from MW4PR03CA0102.namprd03.prod.outlook.com (2603:10b6:303:b7::17)
 by BL3PR12MB6524.namprd12.prod.outlook.com (2603:10b6:208:38c::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 17:00:25 +0000
Received: from MW3PEPF00001654.namprd21.prod.outlook.com
 (2603:10b6:303:b7:cafe::33) by MW4PR03CA0102.outlook.office365.com
 (2603:10b6:303:b7::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend
 Transport; Thu, 31 Dec 2026 17:00:24 +0000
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
 15.21.804.2 via Frontend Transport; Thu, 31 Dec 2026 17:00:24 +0000
Received: from MKMANAATHAN01.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 11:00:23 -0600
From: Abishek Naathan <anaathan@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alexander Deucher <alexander.deucher@amd.com>, Mario Limonciello
 <mario.limonciello@amd.com>, Christian Koenig <christian.koenig@amd.com>,
 Maharshii Patel <Maharshii.Patel@amd.com>, Abishek Naathan <anaathan@amd.com>
Subject: [PATCH v2 2/3] drm/amdgpu: split BACO/BOCO/PX entry and exit into
 helpers
Date: Thu, 31 Dec 2026 11:59:23 -0500
Message-ID: <20261231165924.2082-3-anaathan@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001654:EE_|BL3PR12MB6524:EE_
X-MS-Office365-Filtering-Correlation-Id: d32d7ec2-08ce-4c2d-43a9-08df675f9016
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|261223233116899003|376014|36860700016|23010399003|1800799024|5023799004|11063799006|56012099006|6133799003|18002099003|22082099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 1ECb1EhYWOehAFJ38OXLxjYcvzVCJVL3OCb0VdLsJzIRPgGWepr+V/B2UMMsp6Vb1bBMR2yM+4efRF+Y8UpGJFrrn9I4iqBGvpau2QcsaPS46g/3LcYi9uUeG41/YjrGI4Ij3yXz03G5MW9+/qJXeOB5tLAFu5m9pdIU5xrmZLQ9THAg2dBueoa4ARgUjkqIzM1MKQmD/TS8rDXjcHwG35IBiaxugMmudy70n6ihkyTdBmzvK974mlnNg0W/2RyMia1O+XU1j0NYz3uERZ+PIkWgQFlDcRaA/3lj5E5slsN036cQCX8/cM4NJaPtHqpyKtcdzXY+pCLTYEgpPPyaiEH08IFyKNCshD/JC95+3WOiU0OU5Pua3SVRKMnZvqcYG90h2/aW2ZFPVqKPwgpAPSeydV8NxGUerDeMWFvTTb5hdUWolsuZM7686G54UoN6j9hTaB8krh7TsT1aWcRlb6u1GcE4XYPAjxGqNDB6T/W9r+GEq9RuHuzROOi6QUWAQRShTATcFt31e29zkzlc4iRnfOZ51NlWmXabjF4mbvcTardLE5V8tMAozDhg1L4H0lzu4A2B+RMBraph9RszM7zSzfD8RzcZZhXFVSFaJfzsu6t53AUI7lLCe+yKm8x0ROBMPANU8Uj1mJRld3zsmXwKbl8hjKAGVBqBAgZ+v4jq/1k3esu6lGQFtOEylcVb
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(261223233116899003)(376014)(36860700016)(23010399003)(1800799024)(5023799004)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: fXSyTo/AkAwseSYu54UVTaruNN0DiZeSqCiNdSi3BumqtKetXrH14cJKz7pJD/i8OK6fDzHxstYEu5BQ2TLNL/KGYR1d7+S82+qI6ZDVrOgF3h+QKZ2YDxCB0ZNOcO0JVU2yFAHXsoOh0eeN4Kx08Z5nbZ3ZXGWlNrFGHN3JVZVUGPe7AqVsyDbAnuarXhXmQKyPTgK/wXABvvH8kf1OS9nowgsLaYH7a/3Cvzd+tr9dF6VeaawkWya4c4z40JTJ3q0CAiiMyOT909/K2O6w9pA5Dgxw6oahlZVNm6Vo0E206UNPqM/VLqgAr7fsCTMDGT17UE+/LIqCwwFw1LDxdDEDrTgS3ksLeYPK7buNLPkHDvTLxApEX+lTe43Xqh7evlByVPoUXxJkhasoGYKc3TSR+zNuL36e8rBGuIxm8JDShMuVz8uNPZ+FdZp5Er2C
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 17:00:24.6072 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d32d7ec2-08ce-4c2d-43a9-08df675f9016
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001654.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6524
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alex Deucher <alexander.deucher@amd.com>

No functional change, just split the code into helper functions
so we can use them for s0ix as well.

Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Abishek Naathan <anaathan@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 97 ++++++++++++++++---------
 1 file changed, 63 insertions(+), 34 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index d671471fb..99713c90e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2628,6 +2628,61 @@ amdgpu_pci_shutdown(struct pci_dev *pdev)
 	adev->mp1_state = PP_MP1_STATE_NONE;
 }
 
+static int amdgpu_bxcx_enter(struct device *dev)
+{
+	struct pci_dev *pdev = to_pci_dev(dev);
+	struct drm_device *drm_dev = pci_get_drvdata(pdev);
+	struct amdgpu_device *adev = drm_to_adev(drm_dev);
+
+	if (adev->pm.rpm_mode == AMDGPU_RUNPM_PX) {
+		/* Only need to handle PCI state in the driver for ATPX
+		 * PCI core handles it for _PR3.
+		 */
+		amdgpu_device_cache_pci_state(pdev);
+		pci_disable_device(pdev);
+		pci_ignore_hotplug(pdev);
+		pci_set_power_state(pdev, PCI_D3cold);
+		drm_dev->switch_power_state = DRM_SWITCH_POWER_DYNAMIC_OFF;
+	} else if (adev->pm.rpm_mode == AMDGPU_RUNPM_BOCO) {
+		/* nothing to do */
+	} else if ((adev->pm.rpm_mode == AMDGPU_RUNPM_BACO) ||
+		   (adev->pm.rpm_mode == AMDGPU_RUNPM_BAMACO)) {
+		amdgpu_device_baco_enter(adev);
+	}
+
+	return 0;
+}
+
+static int amdgpu_bxcx_exit(struct device *dev)
+{
+	struct pci_dev *pdev = to_pci_dev(dev);
+	struct drm_device *drm_dev = pci_get_drvdata(pdev);
+	struct amdgpu_device *adev = drm_to_adev(drm_dev);
+	int ret;
+
+	if (adev->pm.rpm_mode == AMDGPU_RUNPM_PX) {
+		/* Only need to handle PCI state in the driver for ATPX
+		 * PCI core handles it for _PR3.
+		 */
+		pci_set_power_state(pdev, PCI_D0);
+		amdgpu_device_load_pci_state(pdev);
+		ret = pci_enable_device(pdev);
+		if (ret)
+			return ret;
+		pci_set_master(pdev);
+	} else if (adev->pm.rpm_mode == AMDGPU_RUNPM_BOCO) {
+		/* Only need to handle PCI state in the driver for ATPX
+		 * PCI core handles it for _PR3.
+		 */
+		pci_set_master(pdev);
+	} else if ((adev->pm.rpm_mode == AMDGPU_RUNPM_BACO) ||
+		   (adev->pm.rpm_mode == AMDGPU_RUNPM_BAMACO)) {
+		amdgpu_device_baco_exit(adev);
+	}
+
+	return 0;
+}
+
 static int amdgpu_pmops_prepare(struct device *dev)
 {
 	struct drm_device *drm_dev = dev_get_drvdata(dev);
@@ -2944,21 +2999,9 @@ static int amdgpu_pmops_runtime_suspend(struct device *dev)
 	if (adev->pm.rpm_mode == AMDGPU_RUNPM_BOCO)
 		adev->mp1_state = PP_MP1_STATE_NONE;
 
-	if (adev->pm.rpm_mode == AMDGPU_RUNPM_PX) {
-		/* Only need to handle PCI state in the driver for ATPX
-		 * PCI core handles it for _PR3.
-		 */
-		amdgpu_device_cache_pci_state(pdev);
-		pci_disable_device(pdev);
-		pci_ignore_hotplug(pdev);
-		pci_set_power_state(pdev, PCI_D3cold);
-		drm_dev->switch_power_state = DRM_SWITCH_POWER_DYNAMIC_OFF;
-	} else if (adev->pm.rpm_mode == AMDGPU_RUNPM_BOCO) {
-		/* nothing to do */
-	} else if ((adev->pm.rpm_mode == AMDGPU_RUNPM_BACO) ||
-			(adev->pm.rpm_mode == AMDGPU_RUNPM_BAMACO)) {
-		amdgpu_device_baco_enter(adev);
-	}
+	ret = amdgpu_bxcx_enter(dev);
+	if (ret)
+		return ret;
 
 	dev_dbg(&pdev->dev, "asic/device is runtime suspended\n");
 
@@ -2979,27 +3022,13 @@ static int amdgpu_pmops_runtime_resume(struct device *dev)
 	if (!pci_device_is_present(adev->pdev))
 		adev->no_hw_access = true;
 
-	if (adev->pm.rpm_mode == AMDGPU_RUNPM_PX) {
+	if (adev->pm.rpm_mode == AMDGPU_RUNPM_PX)
 		drm_dev->switch_power_state = DRM_SWITCH_POWER_CHANGING;
 
-		/* Only need to handle PCI state in the driver for ATPX
-		 * PCI core handles it for _PR3.
-		 */
-		pci_set_power_state(pdev, PCI_D0);
-		amdgpu_device_load_pci_state(pdev);
-		ret = pci_enable_device(pdev);
-		if (ret)
-			return ret;
-		pci_set_master(pdev);
-	} else if (adev->pm.rpm_mode == AMDGPU_RUNPM_BOCO) {
-		/* Only need to handle PCI state in the driver for ATPX
-		 * PCI core handles it for _PR3.
-		 */
-		pci_set_master(pdev);
-	} else if ((adev->pm.rpm_mode == AMDGPU_RUNPM_BACO) ||
-			(adev->pm.rpm_mode == AMDGPU_RUNPM_BAMACO)) {
-		amdgpu_device_baco_exit(adev);
-	}
+	ret = amdgpu_bxcx_exit(dev);
+	if (ret)
+		return ret;
+
 	ret = amdgpu_device_resume(drm_dev, false);
 	if (ret) {
 		if (adev->pm.rpm_mode == AMDGPU_RUNPM_PX)
-- 
2.43.0

