Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12535606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=X+/QGmYf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A5D1410F199;
	Mon,  7 Dec 2026 10:23:59 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010050.outbound.protection.outlook.com
 [52.101.193.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 16B2A10F199
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:23:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ISoMMihnNDsi8Oxuj/I2iBZccjqZ8VyGaUVh+W/84u7S48It6fx4vOgSCsxCnuxFRwxrEpOg75UQrKqbJ0y08jyZO61PHfwUNArYLcrPzGG0p2VxvrJH+QbSqeCG7FQsH47NrmWbZ9Cm5cLEGJXkDXELLyn6UGqUOcS/hN5tB5b9a4waqt2nGalMmwPv8rF1wl7xQSI94Gi3hv3qHj6D0aJLhPz0U6Rv5SMJEEsHl0Zf/jFR7cwPY6Fc40gN2IquG4x9+aEW4qVk+od0ujRtTWMaY4AcrHNn5/BIrmafwKW9h8q74D6WhxztyBH9ZIKfK/0K1+1qKvmTPoQpqa1QHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CfDjRuL2HWVrMTvuwYlXdFh1jCI6OvMRDI9WrL0lX+8=;
 b=s+AF24i46NIYzH5k8ANdfX32GNUzeqU2/VO7ZMyP2mowmCUisH9GoXjOTNPHWb0li2otM4HOVBbaFT0qclQpdR3wJY70u+OsYOGXprg8IseyJi5e/dnd9ND3N+AraNlaCOIdoIoOrLjNt1UH2SiOXXA4Y7PZaXrhRQOXhqbiO7Nge4qgj4BIcd2wPaJtpSF6A3IYiWu7kpyPkxTrzan9iTY9e3rXBpi4tgKCDVKtV4JAhUp/iqbF+OMRw8f51tbmLGKelpmbi3NR52Nw7bB02Eo8u9cH+7PuhTLpbi6RX2ihGGePZkG3nlED/c2fQIB70a3ZskuW3USc6UF2UIyNNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CfDjRuL2HWVrMTvuwYlXdFh1jCI6OvMRDI9WrL0lX+8=;
 b=X+/QGmYfzjuH2e83WqU4PNn6YWxyLk/pWd5SOKMQPPj19vuDRywhD3PBRgo+0jd5me20TE4WWdwDPTDAUB890pOFxOf269CUlPTFn/QJd6rdINpK2n7dTUwOheecpSpVHt3NAVdJmF8fFgaBscOAV3jKy4Qe3c+7MT8N8VZYwyA=
Received: from DM2PR03CA0020.namprd03.prod.outlook.com (2603:10b6:5:385::16)
 by IA1PR12MB6530.namprd12.prod.outlook.com (2603:10b6:208:3a5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:23:50 +0000
Received: from CH7PEPF00000015.namprd21.prod.outlook.com
 (2603:10b6:5:385:cafe::1e) by DM2PR03CA0020.outlook.office365.com
 (2603:10b6:5:385::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:23:49 +0000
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
 15.21.709.2 via Frontend Transport; Mon, 7 Dec 2026 10:23:49 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:23:49 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:23:48 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:23:47 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 49/69] drm/amd/sriov: enable VF 10-bit tags
 after SR-IOV is up
Date: Mon, 7 Dec 2026 18:23:47 +0800
Message-ID: <fed979ea478f39b5f8a48f1e72808f5bda7ba93d.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000015:EE_|IA1PR12MB6530:EE_
X-MS-Office365-Filtering-Correlation-Id: 63edf29b-b8ba-49d9-5d12-08df544c2f3d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|22082099003|18002099003|261102123227099003|10067099003|56012099006|261026121527099003|261021121427099003|261021123027099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: SY8CN46hNjzWxKbKYFMuI/MRliN/90LatH9zZBZCzulndVX3OqY9orDYwN+JSOp2IJE7qQwpceVpQ/PY44WDHQ+H22nIlUco2du6beV8AqeYRtpw8nDw1VDfpUg6rFCKAiazAsnhf0pycxsHHXplEy1Xw/8QfArY2/i7Rmnf3y+jQnqIfukuGEtyZwUECsOErJ1FHcthRhA4bnRxe2tJSupeEkd71C/3Clpi7m4WfH3c2bk5BpU0Hrc73PNkgP1KCAuGo/RCh7xxCxGqTeTiHaf/RCtc2IFGDnvdRcJURyOPbUkhIM5P7q6+9f9AzLCBPqkZJYbLcg0bP4b5GPgE115m5KQVEce/QdMNIMATr7X1McpeunrhdTM6dk3ofy6AQRgvrNucywkkrJJQKUv7H2ClZPenHvfaih6EJGZKXptGk67pcenfm7hSTFRKpBr7zKbyLUxJCSx/1tkxh1HfZKF7DwuOhpzJmPKUwVrw9GxC3M0nd+zOB6+AJc4GiS0zv59S1st+1sI4rP3bUIvyOtlgmDX4bswlZXxxFs3d4pINjUPO1wJcTp/cTtWFcNK1tfvqHK+mggcsJHt0Jwjnvm1adHqd/ZCQNvPXG8yZMUmyfb+nT0eZx/O8nRf3/owtoochlRdMYJ2hXXMUR3CxLqZH+rU6OG4+Dp4xQ1YzPm05wgYBWPNoHCKIhUs6VWdIVC+eqMyD5EPUadcFn3gXyw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: R9eCxb6+UUiupQrNW6tARIC52iIVRIDfMvvfSJCx+sNzSm3DDW+XGCssTD6MkCyK4ZuLSD88qphVUwBDBTM+GHjkhA3oUOfP1MK6XlIxN13HztNJbI1BTnl9rzSqE7Pb9m3hmwM5s54KIvBwNX1rlwF58pmIbIBOqwoEeelPNWDVcAH+SsMzS/BgrLkxmYXbfgqTDJ2xnJxue42YugNPqJnA4STqaEGaSB501He9b/8tZbDllti44NigJ+KXOhgMIKo91gdu3BQ91lF1mvK+vK8gMX8t1EkIB+1E6bigZfeNyVC1t4HjRPzg24f8zMT9YdFOsUurXu54DWtpzl1tcxwsyM4Ln+dkgQ9GnmmgcU3CgSZrtmy51Euov/vpKDXtSHXG/Ad+HeGftlNM7s3l8Fu2GGsZzlb4JxbTnDMbkGtVBBSPvVz1SP2LbUCXs6A8
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:23:49.6143 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 63edf29b-b8ba-49d9-5d12-08df544c2f3d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF00000015.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6530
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

sriov_host_enable_vfs() only enables the VFs. Program the VF 10-bit
tag after that succeeds, including when the VFs were already enabled.

The SR-IOV capability says the PF can request 10-bit tags for VFs, but
the link only carries them when the PF and every bridge up to the root
port advertise 10-bit tag completer support. Set the control bit only
in that case, and clear it otherwise.

BIOS clears Device Control 2 bit 12 when Ten Bit Tag Support is
disabled. Capability bits stay set, so require that PF enable bit too.
The write stays after pci_enable_sriov, which overwrites SR-IOV Control
from a cache that does not include bit 5.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov.c        | 62 ++++++++++++++++++------
 drivers/gpu/drm/amd/sriov/sriov.h        |  7 +++
 drivers/gpu/drm/amd/sriov/sriov_gpuiov.c |  2 +
 3 files changed, 57 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov.c b/drivers/gpu/drm/amd/sriov/sriov.c
index dd5292ef76a1..dd85f70611e5 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov.c
@@ -33,9 +33,6 @@
 #include "sriov_nbif_v7_10.h"
 #include "sriov_psp_15_0_3.h"
 
-#define SRIOV_PCI_SRIOV_CAP_VF_10BIT_TAG	BIT(2)
-#define SRIOV_PCI_SRIOV_CTRL_VF_10BIT_TAG	BIT(5)
-
 static bool sriov_pf_supported(struct amdgpu_device *adev)
 {
 	int total_vfs;
@@ -340,10 +337,40 @@ void sriov_host_vf_in_use(const struct pci_driver *pdrv)
 	}
 }
 
-static int sriov_host_enable_vf_10bit_tag(struct amdgpu_device *adev)
+/*
+ * Walk from dev up to the root port. True only when every device on the
+ * path has all bits in devcap2_mask set in PCIe Device Capabilities 2.
+ */
+static bool sriov_pci_devcap2_supported_on_path(struct pci_dev *pdev,
+						u32 devcap2_mask)
+{
+	u32 devcap2;
+
+	while (pdev) {
+		devcap2 = 0;
+
+		if (!pci_is_pcie(pdev))
+			return false;
+
+		pcie_capability_read_dword(pdev, PCI_EXP_DEVCAP2, &devcap2);
+		if ((devcap2 & devcap2_mask) != devcap2_mask)
+			return false;
+
+		if (pci_pcie_type(pdev) == PCI_EXP_TYPE_ROOT_PORT)
+			return true;
+
+		pdev = pci_upstream_bridge(pdev);
+	}
+
+	return false;
+}
+
+int sriov_host_enable_vf_10bit_tag(struct amdgpu_device *adev)
 {
 	u32 cap;
+	u32 devcap2;
 	u16 ctrl;
+	u16 devctl2;
 	int pos;
 	int r;
 
@@ -361,7 +388,23 @@ static int sriov_host_enable_vf_10bit_tag(struct amdgpu_device *adev)
 	if (r)
 		return r;
 
-	ctrl |= SRIOV_PCI_SRIOV_CTRL_VF_10BIT_TAG;
+	devcap2 = 0;
+	devctl2 = 0;
+	if (!pcie_capability_read_dword(adev->pdev, PCI_EXP_DEVCAP2,
+					&devcap2) &&
+	    !pcie_capability_read_word(adev->pdev, PCI_EXP_DEVCTL2,
+				       &devctl2) &&
+	    (devcap2 & SRIOV_PCI_EXP_DEVCAP2_10BIT_TAG_REQ) &&
+	    (devctl2 & SRIOV_PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN) &&
+	    sriov_pci_devcap2_supported_on_path(adev->pdev,
+						SRIOV_PCI_EXP_DEVCAP2_10BIT_TAG_COMP)) {
+		ctrl |= SRIOV_PCI_SRIOV_CTRL_VF_10BIT_TAG;
+		dev_info(adev->dev, "enabling VF 10-Bit Tag Requester\n");
+	} else {
+		ctrl &= ~SRIOV_PCI_SRIOV_CTRL_VF_10BIT_TAG;
+		dev_info(adev->dev, "disabling VF 10-Bit Tag Requester\n");
+	}
+
 	return pci_write_config_word(adev->pdev, pos + PCI_SRIOV_CTRL, ctrl);
 }
 
@@ -380,9 +423,6 @@ int sriov_host_enable_vfs(struct amdgpu_device *adev)
 
 	enabled_vfs = pci_num_vf(adev->pdev);
 	if (enabled_vfs == adev->num_vfs) {
-		r = sriov_host_enable_vf_10bit_tag(adev);
-		if (r)
-			return r;
 		sriov->pci_vfs_enabled = true;
 		return 0;
 	}
@@ -393,12 +433,6 @@ int sriov_host_enable_vfs(struct amdgpu_device *adev)
 	if (r)
 		return r;
 
-	r = sriov_host_enable_vf_10bit_tag(adev);
-	if (r) {
-		pci_disable_sriov(adev->pdev);
-		return r;
-	}
-
 	sriov->pci_vfs_enabled = true;
 	return 0;
 }
diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index ef3ede12a7c6..bb5be36f7b6f 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -180,8 +180,15 @@ struct amdgpu_sriov {
 	bool late_init;
 };
 
+#define SRIOV_PCI_SRIOV_CAP_VF_10BIT_TAG	BIT(2)
+#define SRIOV_PCI_SRIOV_CTRL_VF_10BIT_TAG	BIT(5)
+#define SRIOV_PCI_EXP_DEVCAP2_10BIT_TAG_COMP	0x00010000
+#define SRIOV_PCI_EXP_DEVCAP2_10BIT_TAG_REQ	0x00020000
+#define SRIOV_PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN	0x1000
+
 void sriov_init_func_add(struct amdgpu_device *adev,
 			 const struct sriov_init_func *func);
+int sriov_host_enable_vf_10bit_tag(struct amdgpu_device *adev);
 int sriov_host_enable_vfs(struct amdgpu_device *adev);
 void sriov_host_disable_vfs(struct amdgpu_device *adev);
 void sriov_vf_wreg(struct sriov_vf_resource *res, u32 reg, u32 v);
diff --git a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
index f7bdc5647ab4..ee2eee661387 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
@@ -313,6 +313,8 @@ static int sriov_gpuiov_hw_init(struct amdgpu_device *adev)
 			SRIOV_GPUIOV_CMD_SHUTDOWN_GPU;
 
 	r = sriov_host_enable_vfs(adev);
+	if (!r)
+		r = sriov_host_enable_vf_10bit_tag(adev);
 	if (r)
 		return r;
 
-- 
2.34.1

