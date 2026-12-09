Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 178B6606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 22:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zNzMXb02
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A936610ECE1;
	Wed,  9 Dec 2026 22:39:00 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010017.outbound.protection.outlook.com [52.101.56.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2BA09112148
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 22:38:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eUTd9thCIsB89N1EAiCTV4Dhn38ahgwiE278X/14MuujQJ2aYikoICbAnEzD2rcKzQVzBMBWp8AizWy2VuOzjsmVLBzSNyw6j3l1Q0K1I+gmV+ZnarDrPhx374DlmJNOKlohbCT12uTDx8p/soKK1KnYWw7ATeE+mDHcHmPXqcbqbpcVoMB8Mxr169TSPGJSl6ViaoKbByLWxYyX9xJ1DqrtC4Jh8NzEddUGbQUYESxt3EcDp2xptYnaJYJUlwwkL1UHcal05j/dR4MsbfaV3uXOE6RT5Y2Kfinv8PAJaoEbUom242jTVBTocV3LZY/XCVPzyAkArq4JU6BIr3wAaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c9L5WOaeeIe4DG5qPqvmQRea9W1LxTgDkd20ePErAY4=;
 b=afADRO8/Pm3yFJ2IK/VmJ7LH3Ca6OetsP0cBGHT2MkCrIpd/lqEAQmpphiWsPiezyvR8noPvPuRb6/h2gPg6TJFWxflgLQph65lujewFtXNIuAdEAPaDfMKglO0T9brpXsyx0lW2ZTK2ki7RfTItZGYfSypghpNw+RRoEfPce8YvVNHpC/7lSYhnb7xx0V2eEgPltaVri8duNsYIlSzknk3rF81wpkKWXmsqPU2/mKnAcCqkqHS/3CGpIoaC2b8uQPpPCzh6gRV+qs2z8quiQcbYkdkoaZn+VlagywUdDFMCoN1fGkmsUDOwLfcyUo0u7I1S9wqiw2cEXao5v1pe3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c9L5WOaeeIe4DG5qPqvmQRea9W1LxTgDkd20ePErAY4=;
 b=zNzMXb02szbcxcvNCPKBzpkdreoKGJlH5tX+x39RNHKowRa+49bo9fBL5Kb71vvc0cCfmuRS6Y18wq4FnV/abEGwWlYKoION0Q68TUHQBupgQCGGi3b0S0WJmTT5h+pch/uQ4LuAxXF5O1Qxh8sndvWCIRttPqwMaHRKVq0qoL8=
Received: from CH8P221CA0026.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:25c::11)
 by IA1PR12MB6233.namprd12.prod.outlook.com (2603:10b6:208:3e7::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 22:38:50 +0000
Received: from CH7PEPF00000015.namprd21.prod.outlook.com
 (2603:10b6:610:25c:cafe::5d) by CH8P221CA0026.outlook.office365.com
 (2603:10b6:610:25c::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed, 9
 Dec 2026 22:38:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF00000015.mail.protection.outlook.com (10.167.244.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Wed, 9 Dec 2026 22:38:49 +0000
Received: from amd-desktop.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 16:38:40 -0600
From: Shahyan Soltani <shahyan.soltani@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <christian.koenig@amd.com>, <alexander.deucher@amd.com>
Subject: [PATCH v5 4/4] drm/amdgpu: remove pm_runtime from open/close kms paths
Date: Wed, 9 Dec 2026 17:38:26 -0500
Message-ID: <20261209223826.279139-5-shahyan.soltani@amd.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209223826.279139-1-shahyan.soltani@amd.com>
References: <20261209223826.279139-1-shahyan.soltani@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000015:EE_|IA1PR12MB6233:EE_
X-MS-Office365-Filtering-Correlation-Id: 618301d7-71c7-4430-356e-08df564531dc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|376014|23010399003|261021121427099003|261021123027099003|261022075727099003|56012099006|261009223327099003|261009221727099003|10067099003|261102123227099003|261009223027099003|261009221227099003|261009220027099003|11063799006|18002099003|22082099003|6133799003;
X-Microsoft-Antispam-Message-Info: +hxL3blTAkXU65/0b4rJl3325PqvioktG5tPagFmzh+PcPbo2BKSkHhQanXG206V0OAQg2X668Uuu9iMfhgLML00jyJZ+V2Oo7UT/Xp+JIMqoNLhxQbUwdCsMffof+Dd6spH0/XbI7avqqaSUsEMHt3xGZNWFj/29/T0HozUQZ7t5j1zq+/Qgt+Q+Yk1cbpYOVP+sqAPh7pHi5szPC8pNiUE/KtOR4YGKb1OccDTCVOsM2LIk88CQ5TKa4/BLi1etJaf6pmLI7dliJsZQQ4eL8RlvCBDrOU/b4g00VVIhWDdNCPuF62tKMFB1CXhCrutqdJcrcafD0DNk5U+K5aWjMFK1JyA4kPDCRwzdY+nJt4jBCz/RL1XqaC/84YYYQWd4cLz3Jm9cwjdqxPalZh75AELDrzaoEa86UFLFqV8jc4kVEY/W5HU0xExCe2B/m5uJ+myhzoPxNA0wQs+meyPOh9UR8E0rj0AK8h1lqWlDuxYSmwAfTGuHyktzim/VUEtIAJscFNONAaZ9dXK5qoY/IAs4Ap4XqJ3jrpuKkTDNVtAjRfS06aSXTyFzn1ggOATE8WZAQXhQgLs9PNMAfLuCVzBO7Sr9gQ+PRZvBAbTGRqFGnC+iZh2w/7xB5OdIzA1VxU5+jTGdB1mCeK3D1zjwMiccKi6eO9mn3YG4Us9K2iIwlTWGVnPT1NEynllc/86HEHf2MAtLZLQ6/HpcjpIOg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(376014)(23010399003)(261021121427099003)(261021123027099003)(261022075727099003)(56012099006)(261009223327099003)(261009221727099003)(10067099003)(261102123227099003)(261009223027099003)(261009221227099003)(261009220027099003)(11063799006)(18002099003)(22082099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: T7guaaVIvoYlU/ghyJdx5hZJ/jkqo72i1CeABknvo3TkJMA2XXQt1c6c8tjXElIdG5lGaZCoU+V2VLbEPsrnHDD83SYlz7L9tlWyJA4uIMME6C0W4Y0fUaKFBUdHvZdSk9ZqkUTEM/Z3M7js7S5xQYnGt93GdHf0mLsk/J66PpqTG1HOSe8OC4F9fH6BQv/cQCibRXG4Lojw1wyZiKjGZpZqUyb6ndUDUq3r6uhlxUL7oWxhY4KAb+QvK8VYYhjtM8yTql8dtqTDHvSScrvsxTTB2K8xVCnBs/KptzUJ02vNXrNK6Oz6UL4ZkdW5yqruSPwfcO50wwzRtdlF6nk43pyta6wn5Dy8l5IMrc3eobds/j+xum554DHB2YGZPyCdXW3AgP9GyqQZaY756Ew1cUFxdqhG1wkdJLKnjOpeniAzMWcqUqU7V7dcpghT1Ryu
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:38:49.8560 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 618301d7-71c7-4430-356e-08df564531dc
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF00000015.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6233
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

Every open system call for an amdgpu device holds a runtime reference
and resumes the device from a BACO/BOCO sleep state even if direct
hardware access is not required.

Drop pm_runtime_get_sync() and pm_runtime_put_autosuspend() from
open/close KMS to prevent unnecessary resumes.

Edit the UVD and VCE check to conditionally hold a runtime reference for
the duration of amdgpu_vce/uvd_free_handles() if the GPU was active.

Signed-off-by: Shahyan Soltani <shahyan.soltani@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c | 34 ++++++++++++-------------
 1 file changed, 16 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
index 75cbe0d90bd1..94c859ff0557 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
@@ -1508,7 +1508,6 @@ int amdgpu_driver_open_kms(struct drm_device *dev, struct drm_file *file_priv)
 	/* Ensure IB tests are run on ring */
 	flush_delayed_work(&adev->delayed_init_work);
 
-
 	if (amdgpu_ras_intr_triggered()) {
 		DRM_ERROR("RAS Intr triggered, device disabled!!");
 		return -EHWPOISON;
@@ -1516,14 +1515,10 @@ int amdgpu_driver_open_kms(struct drm_device *dev, struct drm_file *file_priv)
 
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
@@ -1586,7 +1581,7 @@ int amdgpu_driver_open_kms(struct drm_device *dev, struct drm_file *file_priv)
 	amdgpu_ctx_mgr_init(&fpriv->ctx_mgr, adev);
 
 	file_priv->driver_priv = fpriv;
-	goto out_suspend;
+	goto out;
 
 error_vm:
 	if (pasid) {
@@ -1599,10 +1594,7 @@ int amdgpu_driver_open_kms(struct drm_device *dev, struct drm_file *file_priv)
 error_pasid:
 	kfree(fpriv);
 
-out_suspend:
-pm_put:
-	pm_runtime_put_autosuspend(dev->dev);
-
+out:
 	return r;
 }
 
@@ -1627,12 +1619,20 @@ void amdgpu_driver_postclose_kms(struct drm_device *dev,
 	if (!fpriv)
 		return;
 
-	pm_runtime_get_sync(dev->dev);
+	bool uvd_block = (amdgpu_device_ip_get_ip_block(adev, AMD_IP_BLOCK_TYPE_UVD));
+	bool vce_block = (amdgpu_device_ip_get_ip_block(adev, AMD_IP_BLOCK_TYPE_VCE));
 
-	if (amdgpu_device_ip_get_ip_block(adev, AMD_IP_BLOCK_TYPE_UVD) != NULL)
-		amdgpu_uvd_free_handles(adev, file_priv);
-	if (amdgpu_device_ip_get_ip_block(adev, AMD_IP_BLOCK_TYPE_VCE) != NULL)
-		amdgpu_vce_free_handles(adev, file_priv);
+	if (uvd_block || vce_block) {
+		int r = pm_runtime_get_if_active(dev->dev);
+
+		if (uvd_block)
+			amdgpu_uvd_free_handles(adev, file_priv);
+		if (vce_block)
+			amdgpu_vce_free_handles(adev, file_priv);
+
+		if (r > 0)
+			pm_runtime_put_autosuspend(dev->dev);
+	}
 
 	if (fpriv->csa_va) {
 		uint64_t csa_addr = amdgpu_csa_vaddr(adev) & AMDGPU_GMC_HOLE_MASK;
@@ -1665,8 +1665,6 @@ void amdgpu_driver_postclose_kms(struct drm_device *dev,
 
 	kfree(fpriv);
 	file_priv->driver_priv = NULL;
-
-	pm_runtime_put_autosuspend(dev->dev);
 }
 
 
-- 
2.56.0

