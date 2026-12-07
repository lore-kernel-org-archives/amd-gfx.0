Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08E98606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:25:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ziXKmfjP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C8E310F1A5;
	Mon,  7 Dec 2026 10:25:20 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010016.outbound.protection.outlook.com [52.101.46.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9864110F1B2
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:25:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kTvF9QEa9nPnNEwmjOg9SHT5G3RLLb+26e6MWrHXE6JU6kmrC0tFPV3ChZ9pUcVOCPw5Uk3YeI+9WosFWwm42Pbvkp0CBBa6eM6tLxcc6werRfN0YtA1rZ/oiyVFL4KmK0Cya413laMtxoIbIgvEuqOAyXOdQl5ENU1VOoc1TifiiAthR9tfzPVbwdCRilX6vhSdjFeTu6EMEB6vRfhVOMt+YJpyKpXSl/YJH6CdIkNZZq3vsybvkC5f0u/GQu5E1TjNsnkHRxIjawAed29BuwMwcklySPAk7c+Kl1R+IWE9K/hLwMkfpAwXYjGz9WmoO08/275eHQtApSFC+FGI8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/DcPOd+7sadzXAfjmPIyVJvk9E3Cp2HySc2/V6PkHgE=;
 b=TnjKZh+okfCT2AbXieZlwv4/H2sHjTAd3E6PJDOFuYP6WOL5mXcYWR/tiayy24Mj26ILI+LofkzDtXljfg3fdAOZRKhNrx1mVzTMYRgqbAZQSg22k4fRuIPTaICOyhkqXqbSKseMEgnyVHEBvGPi0ZLICTE/wALHqigFBOta/xkCBdyWGhwW7W4/KgLUtmyvQrEIkoavZ7TQ4ThtnWRxjaz+t+TMWQUuosnS0o16q4sAm02Gf5nthTQoWHOE0IyaaSZ/2r+eXkmFtvIeE6uKWYMs58/eG9I+kn1TfrCBKvagPQ5u6Y5A0BVeCpP0pM5SvkgqIrFlILKjZ30FJn3sKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/DcPOd+7sadzXAfjmPIyVJvk9E3Cp2HySc2/V6PkHgE=;
 b=ziXKmfjPVHTxGSssDghX8xtlm4kBTNr4YIHWRJAvwniYRUHZ/NH2Iu7UQGk9wIOi/5tPLqop9KYmQG2Ei7Fg9yPt9p/jI+DnGdMUb1j5Rk7azakfuzAYmfQDAw9Fl63TvYsSDCvB1DDhSHLRVJCgVnQmdepM9gT/M6ZBbokxpnc=
Received: from CY5PR13CA0125.namprd13.prod.outlook.com (2603:10b6:930:9::17)
 by CH3PR12MB8329.namprd12.prod.outlook.com (2603:10b6:610:12e::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:25:04 +0000
Received: from CY8PEPF0000005D.namprd21.prod.outlook.com
 (2603:10b6:930:9:cafe::17) by CY5PR13CA0125.outlook.office365.com
 (2603:10b6:930:9::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 7
 Dec 2026 10:25:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CY8PEPF0000005D.mail.protection.outlook.com (10.167.247.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Mon, 7 Dec 2026 10:25:04 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:25:02 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:25:01 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 56/69] drm/amd/sriov: add VFMGR WGR access and
 PCI restore
Date: Mon, 7 Dec 2026 18:24:55 +0800
Message-ID: <8698f840b0a3966ebd306adca414ed4c9db902f1.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF0000005D:EE_|CH3PR12MB8329:EE_
X-MS-Office365-Filtering-Correlation-Id: 32107056-d9c0-4a64-e3f4-08df544c5ba8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|11063799006|6133799003|261009223027099003|3023799007|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261022115727099003|261021123027099003|261022075727099003|261022113327099003|261021135927099003|261021133027099003|261021130227099003|261028144727099003|261026140227099003|261026121527099003|261026130827099003|261021121427099003|261026135527099003;
X-Microsoft-Antispam-Message-Info: vqXhM7Q7vdmRI7U2HHJG6+imfCmFEUL8ZyPVzDe1v8/vJzXMDzkhDt+IFLaL4x4yiwgMWAvCCszptODlb3p9L7gxlS6mozDGiJjLhem/PM8+YFfeth96VJJleutNVLKDJ272e9ZOSBl9oQaVxenLPeZSKmWHQGaNDIx0J88UiXH2hDrXLUrVuRutZ+w+DLbkgy12aaX9hWpxDhv4w8H5+x5QB1XNE00TD6b/+snHeNSCewl9+clIV/MpY7Yr645RSE/2nMRHAlYFqtczttrBdJXbTNSgHuqIaqKylngb+MyXQRtydq+g/HmdBAHfmwQhbcmtpqq7aPZbe1F99J8071lBzfGrXmTzZ05JKdEHygZ8izVZsS9wgtiRVC/2WIWWrEuScue14eo1FymMr31bo7+QOuTmqOSpBWmHd5V34Z/9phMu7cO8GOQQHNDamWkr0havs98BIOIPPqcZ+xKQo9qC5QovsOUb8a5yZyxnsGjy2g3lmJpOIil6KLAYTHp4mz3pKEMeKWjL9PQpoXLOXF4ljs53+Sem/yV9LkAtyXvtQw/+tYn/WZE09j0PqWWNk3jfkVNhq74nIyPlhCdWUoSyBW3HqkX6JgIJyrd6bMabnrFW/5X+819G3FIbNWXYFjhGJ2gMKXeqD/R6VgRieDPhYyFaihTJAMB+jscsOE3eFNfZ8euDZ/ip0+zrvBatcvk0yaMt4aNlw/huuvbuog==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261022115727099003)(261021123027099003)(261022075727099003)(261022113327099003)(261021135927099003)(261021133027099003)(261021130227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261026130827099003)(261021121427099003)(261026135527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: aUH7JzWzq3PjUjbJkGy4ZhjkCpaoMHJD9DHuu/ndC+/OC22xmSemZTeXbtIdqHf4nGaXGpQU+Wikd/9KdR5QKS6fv399pTKiJH/PzIbxCr6DgctsrdZVwJ4785jC1hBFiAmF7jtdFvvlD6OwMY9EyoY6nJa2NpX+D12q22jtXzvAFntJXu0roHi38oA5LJ+54qMMqwoUdMIcfU/NAoXRaWr5iah/G2dKObuWPxUKUOBKnDRlTexFdYQebvHUhFRjqM06EuTa6PAwaB2SVvqW63rkmPzrZzJnU+xaC9/gDTEXcz0tpg6QyFpk6z/4Oi88e5Z+6//xLz5PySwm9mqO+rwg8Te5ODxCjL5fj6ipDg90/SkE+FllUEWSwQVc/vL4c4TgdhyYcVWt6wibikztpbXtLKEyD4O7tionvkJ4xGlHiVOJVke0c35P6jandB2B
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:25:04.1055 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 32107056-d9c0-4a64-e3f4-08df544c5ba8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF0000005D.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8329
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

Save VF PCI and MSI-X before reset, keep guest access closed across
resume, and write access back without framebuffer from late init.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov.c             |  10 +
 drivers/gpu/drm/amd/sriov/sriov.h             |   1 +
 drivers/gpu/drm/amd/sriov/sriov_sched_event.c |   6 +
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.c       | 360 +++++++++++++++++-
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.h       |   8 +
 5 files changed, 377 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov.c b/drivers/gpu/drm/amd/sriov/sriov.c
index 632a5d939fe6..f04d292bfdac 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov.c
@@ -624,11 +624,21 @@ static void sriov_wgr_pre(struct amdgpu_device *adev)
 
 static int sriov_wgr_post(struct amdgpu_device *adev)
 {
+	int r;
+
 	if (!adev || !adev->sriov)
 		return 0;
 
+	r = sriov_vfmgr_wgr_post(adev);
+	if (r)
+		goto fail;
+
 	sriov_mailbox_wgr_post(adev);
 	return sriov_sched_wgr_post(adev);
+
+fail:
+	sriov_sched_wgr_post(adev);
+	return r;
 }
 
 static int sriov_suspend(struct amdgpu_ip_block *ip_block)
diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index 8296cfc84852..37037205da91 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -193,6 +193,7 @@ void sriov_init_func_add(struct amdgpu_device *adev,
 int sriov_host_enable_vf_10bit_tag(struct amdgpu_device *adev);
 int sriov_host_enable_vfs(struct amdgpu_device *adev);
 void sriov_host_disable_vfs(struct amdgpu_device *adev);
+int sriov_vfmgr_wgr_post(struct amdgpu_device *adev);
 void sriov_vf_wreg(struct sriov_vf_resource *res, u32 reg, u32 v);
 
 #endif
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
index 0e03038aa99a..ce1b21c55734 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
@@ -680,6 +680,12 @@ sriov_sched_handle_req_gpu_reset(struct amdgpu_device *adev,
 	if (r)
 		return r;
 
+	r = sriov_vfmgr_copy_vbios_to_vf(adev, vf_idx);
+	if (r)
+		dev_warn(adev->dev,
+			 "SR-IOV sched: VF%u REQ_GPU_RESET vbios upload failed r=%d\n",
+			 vf_idx, r);
+
 	r = sriov_vfmgr_update_pf2vf_message(adev, vf_idx);
 	if (r)
 		return r;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
index fd0442aace75..a6d7dce92c1b 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
@@ -24,6 +24,7 @@
 
 #include <linux/io.h>
 #include <linux/math64.h>
+#include <linux/mm.h>
 #include <linux/overflow.h>
 #include <linux/pci.h>
 #include <linux/slab.h>
@@ -34,6 +35,7 @@
 #include "amdgpu_lsdma.h"
 #include "sriov_iovm.h"
 #include "sriov.h"
+#include "sriov_reset.h"
 #include "atom.h"
 
 #define SRIOV_VFMGR_DATAEXCHANGE_SIZE	\
@@ -54,6 +56,76 @@ enum sriov_vf_fb_clear_type {
 	SRIOV_VF_FB_CLEAR_FORCE,
 };
 
+static void sriov_vfmgr_unmap_msix(struct sriov_vf_resource *res)
+{
+	if (res->msix_map) {
+		iounmap(res->msix_map);
+		res->msix_map = NULL;
+	}
+	res->msix_table = NULL;
+	res->msix_map_size = 0;
+	res->msix_bir = 0;
+	res->msix_ready = false;
+}
+
+static int sriov_vfmgr_setup_msix(struct sriov_vf_resource *res)
+{
+	resource_size_t table_offset;
+	resource_size_t start;
+	resource_size_t len;
+	resource_size_t map_start;
+	resource_size_t map_off;
+	resource_size_t map_len;
+	size_t need;
+	u32 table;
+	int pos;
+	int bir;
+
+	if (!res || !res->res_mapped || !res->vf_mmio || !res->pdev)
+		return -ENODEV;
+	if (res->msix_ready && res->msix_table)
+		return 0;
+
+	sriov_vfmgr_unmap_msix(res);
+
+	pos = pci_find_capability(res->pdev, PCI_CAP_ID_MSIX);
+	if (!pos)
+		return -ENODEV;
+
+	pci_read_config_dword(res->pdev, pos + PCI_MSIX_TABLE, &table);
+	bir = table & PCI_MSIX_TABLE_BIR;
+	table_offset = table & PCI_MSIX_TABLE_OFFSET;
+	need = SRIOV_VF_MSIX_DWORD_COUNT * sizeof(u32);
+	res->msix_bir = bir;
+
+	if (bir == res->mmio_bar) {
+		if (table_offset + need > res->vf_mmio_size)
+			return -EINVAL;
+		res->msix_table = res->vf_mmio + table_offset;
+		res->msix_ready = true;
+		return 0;
+	}
+
+	start = pci_resource_start(res->pdev, bir);
+	len = pci_resource_len(res->pdev, bir);
+	if (!start || !len || table_offset + need > len)
+		return -EINVAL;
+
+	map_start = (start + table_offset) & PAGE_MASK;
+	map_off = start + table_offset - map_start;
+	map_len = ALIGN(map_off + need, PAGE_SIZE);
+	if (map_start + map_len > start + len)
+		map_len = start + len - map_start;
+
+	res->msix_map = ioremap(map_start, map_len);
+	if (!res->msix_map)
+		return -ENOMEM;
+	res->msix_map_size = map_len;
+	res->msix_table = res->msix_map + map_off;
+	res->msix_ready = true;
+	return 0;
+}
+
 static void sriov_vfmgr_unmap_vf_dev_res(struct amdgpu_device *adev,
 					 unsigned int vf_idx)
 {
@@ -63,6 +135,7 @@ static void sriov_vfmgr_unmap_vf_dev_res(struct amdgpu_device *adev,
 		return;
 
 	res = &adev->sriov->vfmgr.resources[vf_idx];
+	sriov_vfmgr_unmap_msix(res);
 	if (res->vf_fb)
 		iounmap(res->vf_fb);
 	if (res->vf_mmio)
@@ -75,6 +148,7 @@ static void sriov_vfmgr_unmap_vf_dev_res(struct amdgpu_device *adev,
 	res->vf_mmio_size = 0;
 	res->vf_fb_size = 0;
 	res->mapped_fb_size = 0;
+	res->mmio_bar = 0;
 	res->res_mapped = false;
 }
 
@@ -136,6 +210,7 @@ static int sriov_vfmgr_map_vf_dev_res(struct amdgpu_device *adev,
 	if (!res->vf_mmio)
 		goto err_put_dev;
 	res->vf_mmio_size = len;
+	res->mmio_bar = bar;
 
 	len = pci_resource_len(pdev, 0);
 	if (len) {
@@ -144,9 +219,14 @@ static int sriov_vfmgr_map_vf_dev_res(struct amdgpu_device *adev,
 		if (!res->vf_fb)
 			goto err_unmap_mmio;
 		res->vf_fb_size = len;
+		res->mapped_fb_size = len;
 	}
 
 	res->res_mapped = true;
+	if (sriov_vfmgr_setup_msix(res))
+		dev_warn(adev->dev,
+			 "SR-IOV vfmgr: VF%u MSI-X table map failed (BIR=%u mmio_bar=%u)\n",
+			 vf_idx, res->msix_bir, res->mmio_bar);
 	return 0;
 
 err_unmap_mmio:
@@ -545,7 +625,9 @@ static int sriov_vfmgr_copy_to_vf_fb_abs(struct amdgpu_device *adev,
 		return -EINVAL;
 	if (offset > vf->fb_size || size > vf->fb_size - offset)
 		return -ERANGE;
-	if (res->res_mapped && res->vf_fb && offset <= res->mapped_fb_size &&
+	if (res->res_mapped && res->vf_fb &&
+	    (vf->access_mask & SRIOV_VF_ACCESS_FB) &&
+	    offset <= res->mapped_fb_size &&
 	    size <= res->mapped_fb_size - offset) {
 		memcpy_toio((u8 __force *)res->vf_fb + offset, buf, size);
 		return 0;
@@ -594,7 +676,9 @@ static int sriov_vfmgr_copy_from_vf_fb_abs(struct amdgpu_device *adev,
 		return -EINVAL;
 	if (offset > vf->fb_size || size > vf->fb_size - offset)
 		return -ERANGE;
-	if (res->res_mapped && res->vf_fb && offset <= res->mapped_fb_size &&
+	if (res->res_mapped && res->vf_fb &&
+	    (vf->access_mask & SRIOV_VF_ACCESS_FB) &&
+	    offset <= res->mapped_fb_size &&
 	    size <= res->mapped_fb_size - offset) {
 		memcpy_fromio(buf, (u8 __force *)res->vf_fb + offset, size);
 		return 0;
@@ -714,8 +798,8 @@ static int sriov_vfmgr_prepare_guest_vbios(struct amdgpu_device *adev,
 	return 0;
 }
 
-static int sriov_vfmgr_copy_vbios_to_vf(struct amdgpu_device *adev,
-					unsigned int vf_idx)
+int sriov_vfmgr_copy_vbios_to_vf(struct amdgpu_device *adev,
+				 unsigned int vf_idx)
 {
 	struct sriov_vf_state *vf;
 	u8 *image;
@@ -797,11 +881,13 @@ static int sriov_vfmgr_copy_ip_data_to_vf(struct amdgpu_device *adev,
 					  vf->ip_discovery_offset,
 					  image,
 					  vf->ip_discovery_size);
-	if (r)
+	if (r) {
 		dev_err(adev->dev,
 			"SR-IOV vfmgr: VF%u copy ip_discovery to FB failed r=%d (off=%llu size=%llu)\n",
 			vf_idx, r, vf->ip_discovery_offset,
 			vf->ip_discovery_size);
+		goto out_ip;
+	}
 
 out_ip:
 	kfree(image);
@@ -995,6 +1081,8 @@ int sriov_vfmgr_program_guest_mc(struct amdgpu_device *adev,
 	    !adev->sriov->psp_funcs->program_guest_mc_settings)
 		return -EOPNOTSUPP;
 
+	sriov_vfmgr_enable_vf_reg_write_access(adev, vf_idx);
+
 	r = adev->sriov->psp_funcs->program_guest_mc_settings(adev, vf_idx,
 							      vf->fb_size);
 	if (r)
@@ -1036,9 +1124,11 @@ static int sriov_vfmgr_init_vf_fb(struct amdgpu_device *adev,
 		if (r)
 			return r;
 
-		r = sriov_vfmgr_clear_vf_fb(adev, vf_idx);
-		if (r)
-			return r;
+		if (!amdgpu_in_reset(adev)) {
+			r = sriov_vfmgr_clear_vf_fb(adev, vf_idx);
+			if (r)
+				return r;
+		}
 
 		sriov_sched_clear_init_data_ready(adev, vf_idx);
 		return 0;
@@ -1108,6 +1198,16 @@ static int sriov_vfmgr_program_fb_layout(struct amdgpu_device *adev)
 				r = -EIO;
 				goto err_unmap_vfs;
 			}
+
+			if (ffbm_spa_base &&
+			    ffbm_spa_base != adev->sriov->vfs[i].fb_offset) {
+				r = sriov_gpuiov_set_vf_fb(
+					adev, i, ffbm_spa_base,
+					adev->sriov->vfs[i].fb_size);
+				if (r)
+					goto err_unmap_vfs;
+				adev->sriov->vfs[i].fb_offset = ffbm_spa_base;
+			}
 		}
 
 		adev->sriov->vfs[i].ffbm_gpa_base = ffbm_gpa_base;
@@ -1252,6 +1352,7 @@ int sriov_vfmgr_update_pf2vf_message(struct amdgpu_device *adev,
 	pf2vf->feature_flags.flags.error_log_collect = 1;
 	pf2vf->feature_flags.flags.mes_info_dump_enable =
 		adev->sriov->mes_info_dump_enable;
+	pf2vf->feature_flags.flags.host_flr_vramlost = vf->vram_lost;
 	if (adev->num_vfs == 1 &&
 	    (flags & SRIOV_FLAG_DISABLE_SELF_SWITCH) &&
 	    !(flags & SRIOV_FLAG_SMU_NO_SUPPORT_PP_ONE_VF))
@@ -1509,10 +1610,253 @@ static int sriov_vfmgr_hw_fini(struct amdgpu_device *adev)
 	return 0;
 }
 
+static bool sriov_vfmgr_save_msix_table(struct sriov_vf_resource *res,
+					u32 *msix_tab)
+{
+	void __iomem *table;
+	unsigned int entry;
+	unsigned int i;
+
+	if (sriov_vfmgr_setup_msix(res))
+		return false;
+
+	table = res->msix_table;
+	for (entry = 0; entry < SRIOV_VF_MSIX_VEC_COUNT; entry++) {
+		for (i = 0; i < 4; i++)
+			msix_tab[entry * 4 + i] =
+				readl(table + (entry * 4 + i) * sizeof(u32));
+	}
+
+	return true;
+}
+
+static void sriov_vfmgr_restore_msix_table(struct sriov_vf_resource *res,
+					   u32 *msix_tab)
+{
+	void __iomem *table;
+	unsigned int entry;
+	unsigned int i;
+
+	if (sriov_vfmgr_setup_msix(res))
+		return;
+
+	table = res->msix_table;
+	for (entry = 0; entry < SRIOV_VF_MSIX_VEC_COUNT; entry++) {
+		for (i = 0; i < 4; i++)
+			writel(msix_tab[entry * 4 + i],
+			       table + (entry * 4 + i) * sizeof(u32));
+	}
+}
+
+static void sriov_vfmgr_wgr_save_vf_pci(struct amdgpu_device *adev)
+{
+	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
+	struct sriov_vf_resource *res;
+	struct sriov_wgr_vf_pci_snap *snap;
+	struct pci_dev *pdev;
+	unsigned int i;
+
+	for (i = 0; i < vfmgr->num_vfs && i < SRIOV_MAX_VF_NUM; i++) {
+		snap = &adev->sriov->reset.wgr_vf[i];
+		memset(snap, 0, sizeof(*snap));
+		if (!adev->sriov->vfs[i].valid || !vfmgr->resources)
+			continue;
+
+		res = &vfmgr->resources[i];
+		pdev = res->pdev;
+		if (!pdev)
+			continue;
+		if (pci_save_state(pdev)) {
+			dev_warn(adev->dev,
+				 "SR-IOV vfmgr: VF%u pci_save_state failed\n",
+				 i);
+			continue;
+		}
+
+		pci_clear_master(pdev);
+		pci_wait_for_pending_transaction(pdev);
+		snap->saved = true;
+		if (res->res_mapped && res->vf_mmio)
+			snap->msix_saved =
+				sriov_vfmgr_save_msix_table(res, snap->msix_tab);
+	}
+}
+
+static int sriov_vfmgr_write_hw_access(struct amdgpu_device *adev,
+				       unsigned int vf_idx, u32 hw_mask)
+{
+	struct sriov_vf_state *vf;
+	u32 saved;
+	int r;
+
+	if (vf_idx >= adev->sriov->vfmgr.num_vfs)
+		return -EINVAL;
+
+	vf = &adev->sriov->vfs[vf_idx];
+	if (!vf->valid)
+		return 0;
+
+	saved = vf->access_mask;
+	r = sriov_vfmgr_set_vf_access(adev, vf_idx, SRIOV_VF_ACCESS_ALL, false);
+	if (!r && hw_mask)
+		r = sriov_vfmgr_set_vf_access(adev, vf_idx, hw_mask, true);
+	vf->access_mask = saved;
+	return r;
+}
+
+static void sriov_vfmgr_wgr_restore_vf_pci(struct amdgpu_device *adev)
+{
+	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
+	struct sriov_vf_resource *res;
+	struct sriov_wgr_vf_pci_snap *snap;
+	unsigned int i;
+	int r;
+
+	if (!vfmgr->resources)
+		return;
+
+	for (i = 0; i < vfmgr->num_vfs && i < SRIOV_MAX_VF_NUM; i++) {
+		res = &vfmgr->resources[i];
+		snap = &adev->sriov->reset.wgr_vf[i];
+
+		if (!snap->saved || !res->pdev)
+			continue;
+
+		pci_restore_state(res->pdev);
+		if (snap->msix_saved && res->res_mapped && res->vf_mmio) {
+			r = sriov_vfmgr_write_hw_access(
+				adev, i, SRIOV_VF_ACCESS_MMIO_REG_WRITE);
+			if (!r) {
+				sriov_vfmgr_restore_msix_table(res,
+							       snap->msix_tab);
+				r = sriov_vfmgr_write_hw_access(adev, i, 0);
+				if (r)
+					dev_warn(adev->dev,
+						 "SR-IOV vfmgr: VF%u MSI-X MMIO disable failed r=%d\n",
+						 i, r);
+			} else {
+				dev_warn(adev->dev,
+					 "SR-IOV vfmgr: VF%u MSI-X MMIO enable failed r=%d\n",
+					 i, r);
+			}
+		}
+
+		snap->saved = false;
+		snap->msix_saved = false;
+	}
+}
+
+static int sriov_vfmgr_suspend(struct amdgpu_device *adev)
+{
+	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
+	unsigned int i;
+
+	if (!vfmgr->hw_init)
+		return 0;
+
+	for (i = 0; i < vfmgr->num_vfs; i++) {
+		sriov_vfmgr_write_hw_access(adev, i, 0);
+		if (i < adev->num_vfs)
+			adev->sriov->vfs[i].vram_lost = true;
+	}
+
+	sriov_vfmgr_wgr_save_vf_pci(adev);
+	return 0;
+}
+
+int sriov_vfmgr_wgr_post(struct amdgpu_device *adev)
+{
+	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
+	struct sriov_vf_state *vf;
+	unsigned int i;
+	u32 mask;
+	int ret = 0;
+	int r;
+
+	sriov_vfmgr_wgr_restore_vf_pci(adev);
+	if (!vfmgr->hw_init)
+		return 0;
+
+	for (i = 0; i < vfmgr->num_vfs; i++) {
+		vf = &adev->sriov->vfs[i];
+		mask = vf->access_mask & ~SRIOV_VF_ACCESS_FB;
+
+		r = sriov_vfmgr_write_hw_access(adev, i, mask);
+		if (r) {
+			dev_warn(adev->dev,
+				 "SR-IOV vfmgr: VF%u WGR access restore failed r=%d\n",
+				 i, r);
+			if (!ret)
+				ret = r;
+			continue;
+		}
+		vf->access_mask = mask;
+	}
+
+	return ret;
+}
+
+static int sriov_vfmgr_resume(struct amdgpu_device *adev)
+{
+	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
+	unsigned int i;
+	int r;
+
+	if (!vfmgr->sw_init || !vfmgr->resources)
+		return -EINVAL;
+
+	if (!vfmgr->hw_init)
+		return sriov_vfmgr_hw_init(adev);
+
+	for (i = 0; i < vfmgr->num_vfs; i++)
+		sriov_vfmgr_write_hw_access(adev, i, 0);
+
+	for (i = 0; i < vfmgr->num_vfs; i++) {
+		if (vfmgr->resources[i].res_mapped)
+			continue;
+		r = sriov_vfmgr_map_vf_dev_res(adev, i);
+		if (r)
+			goto err_close;
+	}
+
+	sriov_vfmgr_enable_func_doorbell_access(adev, true);
+	sriov_vfmgr_assign_multi_media_doorbell(adev);
+	sriov_vfmgr_enable_vf_access_mmio_over_512k(adev);
+	sriov_vfmgr_disable_vf_flr(adev);
+
+	r = sriov_vfmgr_program_fb_layout(adev);
+	if (r)
+		goto err_close;
+
+	for (i = 0; i < vfmgr->num_vfs; i++) {
+		if (!adev->sriov->vfs[i].valid)
+			continue;
+		r = sriov_vfmgr_program_guest_mc(adev, i);
+		if (r)
+			goto err_close;
+	}
+	if (amdgpu_in_reset(adev)) {
+		for (i = 0; i < vfmgr->num_vfs; i++)
+			sriov_vfmgr_write_hw_access(adev, i, 0);
+	} else {
+		sriov_vfmgr_wgr_restore_vf_pci(adev);
+	}
+
+	vfmgr->resources_ready = true;
+	return 0;
+
+err_close:
+	for (i = 0; i < vfmgr->num_vfs; i++)
+		sriov_vfmgr_write_hw_access(adev, i, 0);
+	return r;
+}
+
 const struct sriov_init_func sriov_vfmgr_func = {
 	.name = "vfmgr",
 	.sw_init = sriov_vfmgr_sw_init,
 	.sw_fini = sriov_vfmgr_sw_fini,
 	.hw_init = sriov_vfmgr_hw_init,
 	.hw_fini = sriov_vfmgr_hw_fini,
+	.suspend = sriov_vfmgr_suspend,
+	.resume = sriov_vfmgr_resume,
 };
diff --git a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.h b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.h
index 2889c1222adc..7eac94fa3055 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.h
@@ -89,9 +89,15 @@ struct sriov_vf_resource {
 	struct pci_dev *pdev;
 	void __iomem *vf_mmio;
 	void __iomem *vf_fb;
+	void __iomem *msix_map;
+	void __iomem *msix_table;
 	u64 vf_mmio_size;
 	u64 vf_fb_size;
 	u64 mapped_fb_size;
+	u64 msix_map_size;
+	u8 mmio_bar;
+	u8 msix_bir;
+	bool msix_ready;
 	bool res_mapped;
 	struct amd_sriov_msg_pf2vf_info pf2vf_msg;
 	struct amd_sriov_msg_vf2pf_info vf2pf_msg;
@@ -137,6 +143,8 @@ int sriov_vfmgr_init_crit_region_caps(struct amdgpu_device *adev,
 				      unsigned int vf_idx);
 int sriov_vfmgr_update_init_data(struct amdgpu_device *adev,
 				 unsigned int vf_idx);
+int sriov_vfmgr_copy_vbios_to_vf(struct amdgpu_device *adev,
+				 unsigned int vf_idx);
 int sriov_vfmgr_program_guest_mc(struct amdgpu_device *adev,
 				 unsigned int vf_idx);
 int sriov_vfmgr_prepare_guest_fb(struct amdgpu_device *adev,
-- 
2.34.1

