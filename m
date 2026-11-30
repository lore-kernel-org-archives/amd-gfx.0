Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAEC9606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 20:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rvsT5z7H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6FEA910F47D;
	Mon, 30 Nov 2026 20:41:57 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012068.outbound.protection.outlook.com
 [40.93.195.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9DCE510F464
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 20:41:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vjc5dSFwBleAzQlEHhRtHyyKKjcM1IF4f6I+7YnAqE9iFGIi9mduIL1xyYZbZsYXC7CmDnpfTPfA+bbETphzeCYLyIaNWFlT9rT6VRgYR8RoS8RoGDUpEEKjjU2P3CbxuH9JQhnRAMEIW6RE16XeKNVOwKof6Bx9CJzYWN3A5jjV8ghiXhHeoyHhQ1uVUYST2pxg2Mp0tvoZJsWxgHv6odkqvMSoAIQckfcarA0CWpzustHiDpN2I7KqT/EIGqhQgcO4J5wPUKmIZU4/rcWpQaiQarVX3c5xow23ljN1Ooq4p3OcaZSAFAtzhLqhxsnG6SdiXNjsmxTDT0KXDcfjZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CzyMzDjXKigmbNl1FTst93CDFBMtIVpleH6T7sADSmo=;
 b=tHoiV6zpdCmVv+dFgfSoFPB+loaBwx+v9/GtlBDkRRh5pLDb+c66wP6/M1IifY10u+OhegW4ukszF/43uB+8OggfG5noJKRJIBNKgEQmguxemv3H0VFm5vWcqvSMNcQFr+btL4R/0MrG8R3fSi8tiC5HrDuCIA1O3sOmhUTW/QfFT73l8PRiQGJTM9ycRIZCf4du4qS2/x1dUrUMWdzEMbdBUb/V7VZQbMiGykt/zqz45fr81DPNM9AK12N/kWqSkgsixa8/N3woddibcwaFpLtMdUiDPZwJ+u9JaUi/1Fg8gZfC+UetydiW5+RQ6RUmeSqoADK1KiutFGp1ZVijsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CzyMzDjXKigmbNl1FTst93CDFBMtIVpleH6T7sADSmo=;
 b=rvsT5z7Haf2XufHT7kgwisvDdVffKvujAuI0z55kADXl5TGxc9GXZEXOiN4fThO7x3B8NresGjeaW5IQIx8AIKJhZluYnq9RHlxinpqrADHElAhTI6lkwRoUDWixYoMVEXTA7idCmJdzy1+Cxy2lcsFZk/E4jMsmjavz1w8KpMA=
Received: from BN9PR03CA0844.namprd03.prod.outlook.com (2603:10b6:408:13d::9)
 by PH8PR12MB7423.namprd12.prod.outlook.com (2603:10b6:510:229::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 20:41:40 +0000
Received: from BN6PEPF00000073.namprd03.prod.outlook.com
 (2603:10b6:408:13d:cafe::4b) by BN9PR03CA0844.outlook.office365.com
 (2603:10b6:408:13d::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 20:41:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN6PEPF00000073.mail.protection.outlook.com (10.167.248.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 20:41:40 +0000
Received: from amd-desktop.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 14:41:39 -0600
From: Shahyan Soltani <shahyan.soltani@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <christian.koenig@amd.com>, <alexander.deucher@amd.com>
Subject: [PATCH v4 3/3] drm/amdgpu: remove pm_runtime from open/close kms paths
Date: Mon, 30 Nov 2026 15:41:27 -0500
Message-ID: <20261130204127.95599-4-shahyan.soltani@amd.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261130204127.95599-1-shahyan.soltani@amd.com>
References: <20261130204127.95599-1-shahyan.soltani@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000073:EE_|PH8PR12MB7423:EE_
X-MS-Office365-Filtering-Correlation-Id: 421ceaeb-7b76-48d7-fc57-08df4f225653
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|10067099003|56012099006|11063799006|261102123227099003|261021121427099003|261009221227099003|261009223027099003|261021123027099003|6133799003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: Pf/Ot5VKQBZgpgpn4WHaGGGVOZGhnL7kLh+5G3G9Orzs0tH/FIUxfv5NGm/NyovXC8tsApuzvfjd6fXtL7P2FMWSVtjjzW+rpO15JRNc8wa3eZ5uS5IanerTr/RYzLBdvDhzwW7fx2n8Zr0IohrPuuuob2FIEqPLT2FInckzp22R2kV5/8cNcJHUlBDheAd1MKsleFMrFZbD/fFlrQhveNsq8tukvtRa4N4nnmo2A+IaH467Mz5MfEbIILfUkjFbXmeVPp8EpjCaFvsTiRDFCbDKFl71n4vqaVP+rhKyFHIsRjDVrmY4NTODX2MqCDeitlG9ikBHBKBA0CmbCDxEPJnnfhdMSjw8cdl/MqbBUVI3B0KWyvGJpWjhw2M5fomXbfkUrrBPNgmt78kJO5SRex9aOFejZAZsJwMEuPpExaGv1lmSWazWCjn4YkdFn3ko1iWpBrSwiXmNPIlpxm9AjOe4uQ2Njqzr/CuRwa8IZFlGolOvc9v0bm9lj03jgSppaX4q+Slm8QPvQOsAtHM8agZO/sGsYq7unEGC/osnrrCmR9iT0G9xJo+zoDPW20lC9fJ8bR5B04ed4X/TMHc8U3S4mZf1bp0dyWjQjkGpNERb+9zUhgc3yGg6RQXuVMf3qjTyGtWpFopSGFwKSsHL3wvmjXPXyP9QZsKqEw7LLPJ2IEY41b87TdpVOizBl6/NH+uXi8Sr09Kv1+Hq+kI70g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(10067099003)(56012099006)(11063799006)(261102123227099003)(261021121427099003)(261009221227099003)(261009223027099003)(261021123027099003)(6133799003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wKTTsI9L7LOhZi0GgvRLLfvQY4TEEESh8OSiCs9qAJp4EK/9MkvxNucjmbyLk+o1UghZfe+yYv4tKB+zJtHCGKNCa7UVfCIFxHQaH6kfY85sJ6tP6KKzUReUMbO2Pryh7Ec0ICVWp7thl6Dsxvd5tkUi22gvkzdWPWdq4fUXMtBoUD8yMHl8Idyhxq0wQ/4tq4IWCv3ZhyHsxtF2j7mgymXUTAfmxXGgG1Hsn8qNo5IsxjxSjg7GE8sCO5Q738kGEnqxl6e8vulvN8KdwOhfPmZyPAeVxfEVQhAck6JAMVKeKAjy5zMErnIglTgF9f432ANKldNNwuh3xF21NTOdQjwr45ijy64WRgo8iDof1V2QAqbMMC40KyJlm4pVPs6XrFoBzPaxtzNldeUd6N5xn2Oxm3/nylg+4US/SfU257YRw/jjaol94Hpz6UzMmbZ6
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 20:41:40.5245 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 421ceaeb-7b76-48d7-fc57-08df4f225653
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN6PEPF00000073.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7423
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Every open system call for an amdgpu device holds a runtime reference
and resumes the device from a BACO/BOCO sleep state even if direct
hardware access is not required.

Drop pm_runtime_get_sync() and pm_runtime_put_autosuspend() from
open/close KMS to prevent unnecessary resumes.

Signed-off-by: Shahyan Soltani <shahyan.soltani@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c | 34 ++++++++++++-------------
 1 file changed, 16 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
index d7872acb4d79..9e0e5892fffa 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
@@ -1506,7 +1506,6 @@ int amdgpu_driver_open_kms(struct drm_device *dev, struct drm_file *file_priv)
 	/* Ensure IB tests are run on ring */
 	flush_delayed_work(&adev->delayed_init_work);
 
-
 	if (amdgpu_ras_intr_triggered()) {
 		DRM_ERROR("RAS Intr triggered, device disabled!!");
 		return -EHWPOISON;
@@ -1514,14 +1513,10 @@ int amdgpu_driver_open_kms(struct drm_device *dev, struct drm_file *file_priv)
 
 	file_priv->driver_priv = NULL;
 
-	r = pm_runtime_get_sync(dev->dev);
-	if (r < 0)
-		goto pm_put;
-
 	fpriv = kzalloc(sizeof(*fpriv), GFP_KERNEL);
 	if (unlikely(!fpriv)) {
 		r = -ENOMEM;
-		goto out_suspend;
+		goto out;
 	}
 
 	r = amdgpu_xcp_open_device(adev, fpriv, file_priv);
@@ -1583,7 +1578,7 @@ int amdgpu_driver_open_kms(struct drm_device *dev, struct drm_file *file_priv)
 	amdgpu_ctx_mgr_init(&fpriv->ctx_mgr, adev);
 
 	file_priv->driver_priv = fpriv;
-	goto out_suspend;
+	goto out;
 
 error_vm:
 	if (pasid) {
@@ -1596,10 +1591,7 @@ int amdgpu_driver_open_kms(struct drm_device *dev, struct drm_file *file_priv)
 error_pasid:
 	kfree(fpriv);
 
-out_suspend:
-pm_put:
-	pm_runtime_put_autosuspend(dev->dev);
-
+out:
 	return r;
 }
 
@@ -1624,12 +1616,20 @@ void amdgpu_driver_postclose_kms(struct drm_device *dev,
 	if (!fpriv)
 		return;
 
-	pm_runtime_get_sync(dev->dev);
+	bool has_uvd = (amdgpu_device_ip_get_ip_block(adev, AMD_IP_BLOCK_TYPE_UVD) != NULL);
+	bool has_vce = (amdgpu_device_ip_get_ip_block(adev, AMD_IP_BLOCK_TYPE_VCE) != NULL);
 
-	if (amdgpu_device_ip_get_ip_block(adev, AMD_IP_BLOCK_TYPE_UVD) != NULL)
-		amdgpu_uvd_free_handles(adev, file_priv);
-	if (amdgpu_device_ip_get_ip_block(adev, AMD_IP_BLOCK_TYPE_VCE) != NULL)
-		amdgpu_vce_free_handles(adev, file_priv);
+	if (has_uvd || has_vce) {
+		int r = pm_runtime_get_if_active(dev->dev);
+
+		if (has_uvd)
+			amdgpu_uvd_free_handles(adev, file_priv);
+		if (has_vce)
+			amdgpu_vce_free_handles(adev, file_priv);
+
+		if (r > 0)
+			pm_runtime_put_autosuspend(dev->dev);
+	}
 
 	if (fpriv->csa_va) {
 		uint64_t csa_addr = amdgpu_csa_vaddr(adev) & AMDGPU_GMC_HOLE_MASK;
@@ -1662,8 +1662,6 @@ void amdgpu_driver_postclose_kms(struct drm_device *dev,
 
 	kfree(fpriv);
 	file_priv->driver_priv = NULL;
-
-	pm_runtime_put_autosuspend(dev->dev);
 }
 
 
-- 
2.56.0

