Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F87606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lGyJCOn+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE13710F135;
	Mon,  7 Dec 2026 10:17:42 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010025.outbound.protection.outlook.com [52.101.46.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B7AC910F135
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:17:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cOzQgLY4bL22N1Ub3WKOGspcR47tOR72Pd2+oVGFyESoGUmLA+dFiqDCUHpCl4Pmnm6br7XFNgmtVOywjC4yTC4sWMAiJQjHXTWGMMb7MJeAm8CQ7vsWADMbG61JCG4T9QwfMk2Z48A+yF92+6cRiF2LfPCCWTtlcKqf708btSFSWpChe5xcSbvx6FJg13lEQC29k1oPSuAirzfcO0uj5lLXugCZEqfNHyP08y9TlBmDP+dywlNWa95nuP3HhNwpXywY0wQEW4CtlhGlkFsToTt0jNZPF5VlIHIsu8fcOc+9j4a3daN2g1aATez1uNhBFVL6djMR2tngewRCkINc4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wb/MPCtohtjDFNdRgvWzBXWdKzMAepYtH5gWulpyvDM=;
 b=bxkGrvTjdJ4+wOQu2YF7KBHbt0TUAmXewu06oq/dOpVZRQVIDXpPCvlXsXgOidc6PYCrbVXigJ9bap4Un4biPC8+VGUWfzRfu7thVMEDw1gOASveuQ2/+d/8/Y+5Sok6Ck8QWC9+Gyngbeq0oF3MTQGs0wwfWbWiBK2Ofy0ulcaJxCpJewFn3BQNAKdbjf73FuicnA867N/fW4QHoTu2XECxzVlbd3/eUZfxZ/qxxbVyAPts7m8Rcy5HLHc92bOQRDDMSWf2mMTlaZ99YxgMxW4Sz7PF3B0dPTjyuqkFAhjtJYPcywxVO6ogj0GBYrMA5+svYo60C2Y2qUZxOLX6lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wb/MPCtohtjDFNdRgvWzBXWdKzMAepYtH5gWulpyvDM=;
 b=lGyJCOn+OeSB5zI50p+HifR1ZDWQVyAbwBJTTRfXJQtSkjQEtDV7x0fxtbFxqrO9FK/wyWRLuCBj4zZWTdUAM5PAATFUFFTJUWE4FAS+2UlE3VMrV197SX57W+J5OykdPb0zUlezVGdx31p4fUr+IfYKcp8QQuAJE2Gu9qIO7Jo=
Received: from SJ0PR03CA0005.namprd03.prod.outlook.com (2603:10b6:a03:33a::10)
 by SA0PR12MB4365.namprd12.prod.outlook.com (2603:10b6:806:96::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:17:30 +0000
Received: from PH5PEPF0000002B.namprd04.prod.outlook.com
 (2603:10b6:a03:33a:cafe::9f) by SJ0PR03CA0005.outlook.office365.com
 (2603:10b6:a03:33a::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.592.13 via Frontend Transport; Mon, 7
 Dec 2026 10:17:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 PH5PEPF0000002B.mail.protection.outlook.com (10.167.243.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:17:30 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:17:29 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:17:28 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:17:27 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 10/69] drm/amd/sriov: wait for VF users before
 module exit
Date: Mon, 7 Dec 2026 18:17:22 +0800
Message-ID: <2e0eb9d26b452cc942a1119b98129ac06888d299.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002B:EE_|SA0PR12MB4365:EE_
X-MS-Office365-Filtering-Correlation-Id: bea82f50-8e59-44ee-98ca-08df544b4d0b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261026121527099003|261102123227099003|261022075727099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: u2ORTBBSsuYJQRipFHM4P5aHZr1THNjLxdyQTakiTKJwS7UkzTHTOlYB2GceCs8EeskHIEaP0baHTZv9eKo+27zVZfkqJX5PkkO9eq2SMg2NKQTx0sgEhvP6aKe2d2T8ysihmTIiUxhGBWITSw+RS7R8Tdad5Ll5IUuh/X3I53E2dpvWLHR3kkRPXnvhVbNcljfElK0MWMZROIFOgwWokyB/dgkqAnfOCreqOR3ftKtrggACFDsAHMuqA24X8Ko82YI2Hv/OhjSl9Sbf7ieFqH9GQkxY8gDTTVj/QA0kUFuNDyqRcMK8rshN/L1PvA2Q6OqVl1tsyuOSlQ3nUAphrXCiYJ8jU8WV8cst7Nn42mr2CrhPmjUJYfAkyRyvo1Z6i+mGVegB6H/8Q9qGxMshCk9y9zXAle1ZtaL3I9TthG3ByiMLZacao9nQ2kjgNeK4ZNipyc1/5WS3t7ATEgj7ZcPr/KiP86pYYr2lZyfZEgaB+nqp+pJdyZDe7MD6JjfRPbAixpw4dnnReeyEQ4RXZunIOAZy+03F/d80dpvUHAMiT4O3xVhLE8imCZA9IxitmHOLSmw3zJYIh41QUD/3E5g0PaFQnpxZ7a8z3smLDvIRsHlrx7lSJtNpXDtoWZ/BpXHiaUO5LNFD1III6WByfnBPKYLYk3ORac0Tb5hkaNWM72FYqV1HLwVErfifLq2N00y9/QJUZEAJE9C2rjXKKQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: G5dSb/ZJCD/Q+znfQfAB2noJs8xACZ1HzvZNLJ/euFCCVfODQWeiPOLb5JvfyyiZ5dZaICnim90EKuH3Wty0dVH95LDgKgAd9EcnF5OQ5LaA7x+H6xBmKdccX1sbprAR0tDe8ZH4/ylzdJr31LNxNFoDMTU7Ud00jZAStV3PLheRl5g647LG//pZez6TZR3py9yqToOloY+ubvLhQaHGm23tiaMj+F+3U5KIaGS/Il806iH2k9ZBYjjEwMIs1Ozhq/yWU7EIwLwZH8ixtL6enPEoyZcib2wX0Nq2JsqpbsKP+4A1sbayqE5AiXKTQExbqoH3a7BAYoYL3ryQVRSYh99In2gm9sD7T4RYN64qTtbaOfwy+TpVr8g5ZPp3GLQ4nUNcSXs2mFkN4K3QknvDidyhaZzHCdD4q94qLbHa/zfHlGZ3tMpxSFdO3HDMrod9
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:17:30.1121 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bea82f50-8e59-44ee-98ca-08df544b4d0b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH5PEPF0000002B.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4365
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

Hold module unload while a PF still has an enabled VF or is inside
reset, so the host driver is not removed out from under a guest.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c       |  2 +
 .../gpu/drm/amd/amdgpu/amdgpu_sriov_host.h    |  2 +
 drivers/gpu/drm/amd/sriov/sriov.c             | 47 +++++++++++++++++++
 3 files changed, 51 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 44535670b78e..7260adfd06f2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -3305,6 +3305,8 @@ static int __init amdgpu_init(void)
 
 static void __exit amdgpu_exit(void)
 {
+	sriov_host_vf_in_use(&amdgpu_kms_pci_driver);
+
 	/*
 	 * Undo amdgpu_init() in reverse order, except that KFD goes before
 	 * the PCI driver. A primary KFD context can outlive its /dev/kfd file
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h
index 576f00288aae..1320b7e10fc0 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h
@@ -25,6 +25,7 @@
 #ifndef __SRIOV_HOST_H__
 #define __SRIOV_HOST_H__
 
+#include <linux/pci.h>
 #include <linux/types.h>
 
 struct amdgpu_device;
@@ -32,6 +33,7 @@ struct amdgpu_ip_block_version;
 struct amdgpu_sriov;
 
 int sriov_host_reserve_vf_vram(struct amdgpu_device *adev);
+void sriov_host_vf_in_use(const struct pci_driver *pdrv);
 extern const struct amdgpu_ip_block_version sriov_host_v1_0_ip_block;
 
 #endif
diff --git a/drivers/gpu/drm/amd/sriov/sriov.c b/drivers/gpu/drm/amd/sriov/sriov.c
index f5da485cb58d..f3eb5c99103c 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov.c
@@ -209,6 +209,53 @@ static int sriov_early_fini(struct amdgpu_ip_block *ip_block)
 	return sriov_fini(adev);
 }
 
+void sriov_host_vf_in_use(const struct pci_driver *pdrv)
+{
+	struct pci_dev *pdev = NULL;
+	struct drm_device *ddev;
+	struct amdgpu_device *adev;
+	struct pci_dev *vf;
+	bool in_use;
+
+	if (!pdrv)
+		return;
+
+	for (;;) {
+		in_use = false;
+
+		while ((pdev = pci_get_device(PCI_VENDOR_ID_ATI,
+					      PCI_ANY_ID, pdev))) {
+			vf = NULL;
+
+			if (pdev->driver != pdrv)
+				continue;
+			ddev = pci_get_drvdata(pdev);
+			if (!ddev)
+				continue;
+			adev = drm_to_adev(ddev);
+			if (!amdgpu_sriov_pf(adev) || !adev->pdev || !adev->num_vfs)
+				continue;
+			if (adev->reset_domain && amdgpu_in_reset(adev)) {
+				in_use = true;
+				continue;
+			}
+
+			while ((vf = pci_get_device(adev->pdev->vendor,
+						    PCI_ANY_ID, vf))) {
+				if (!vf->is_virtfn || vf->physfn != adev->pdev)
+					continue;
+				if (atomic_read(&vf->enable_cnt) <= 0)
+					continue;
+
+				in_use = true;
+			}
+		}
+		if (!in_use)
+			return;
+		msleep(5000);
+	}
+}
+
 static int sriov_host_enable_vf_10bit_tag(struct amdgpu_device *adev)
 {
 	u32 cap;
-- 
2.34.1

