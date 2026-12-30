Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 511B5606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 20:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XedQks6+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E167510EEE9;
	Wed, 30 Dec 2026 20:22:13 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013070.outbound.protection.outlook.com
 [40.93.196.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10A4410EF03
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 20:22:08 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cfoofPXauBYyzt+9vSF8NPIo6Na+/t4RqhTGDjWm3tb5fEcTbTcLYb1DMMeUPnQf2EvFaDMk5yTmaoHCvON4tgVXv12CEXOFLtPe81U1mx038Jju6Zsov8wS316iMjABVmnDAzVQ9tbdyNITWaWUgB5GjVMvoJg+PIlTOwE8tVuLQc3wz+AJSOt+72y4lWwgZ0yFGxukbMYTt8S5TocY4ZKTZrLOh1QZs+CbMyBGnkScQL50FYsdchqUN5nx+auCCgIUGIOUHD45/Uhi1JjCdzFyLoHj4k36Mfih5+2LvoPPm9eM0nKjV7xHuU4+7t4ULv3n6nUtgOUgQo4u3S6nhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u6mDEobBCv/vuZYifvcpEvXkfloS2uD5Wb1e4edQSGs=;
 b=cb6Ge7dV5xFu2gTBU+TevArG1x4RTEAbX30q0Vi/1MoFzRlt/1BpCS1Zcym/xMYAFARm00yHDlspByH1lA7vkkCqu/vwhIu04YhLzd1FvQzCoLDrt2qReJ/nJJ9HWUy7jVucyJdeZ4D9hFs7DIiE5YHX7nk5S/jb/o+NkZdGI7HDqYxUcs+s/HG5gEW/eC97+mzxKtM388qpWGDlgg364UEZ1BuEWucPqlwTsiw4aHRh5wobxGFj3GetLN97bT0e+tKh3tPIOi6Kj+48kPLaUHU8mly1bMp/aP2TH9raH/vEWysr1wuGd66PAcgDfiwlGxrj+FO9Uzo8MvhKjXXckg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u6mDEobBCv/vuZYifvcpEvXkfloS2uD5Wb1e4edQSGs=;
 b=XedQks6+CznHSYLbW2saFWA3Wgi2OM0WHXM+QFZQaxhYv6QfSDhk5ze7unwvwLkxu+T3Eu674x2TC62UkaWDmabkm3DExKk0OrPy821x2E2piwm5vw8HEW0zOXe56//i1ViJ78M/OsVxTV2uNL2/T2sb6a2rlEuxeyFMb08Rsu0=
Received: from CH0P221CA0048.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:11d::29)
 by SA1PR12MB6918.namprd12.prod.outlook.com (2603:10b6:806:24d::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 20:22:02 +0000
Received: from CH1PEPF0005BD5C.namprd02.prod.outlook.com
 (2603:10b6:610:11d:cafe::7d) by CH0P221CA0048.outlook.office365.com
 (2603:10b6:610:11d::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Wed, 30
 Dec 2026 20:22:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH1PEPF0005BD5C.mail.protection.outlook.com (10.167.244.245) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 20:22:01 +0000
Received: from pnirujog-linux.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 30 Dec
 2026 14:22:00 -0600
From: Pratap Nirujogi <pratap.nirujogi@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <alexander.deucher@amd.com>,
 <christian.koenig@amd.com>, <mlimonci@amd.com>
CC: <benjamin.chan@amd.com>, <phil.jawich@amd.com>, <bin.du@amd.com>,
 <king.li@amd.com>, Pratap Nirujogi <pratap.nirujogi@amd.com>, Phil Jawich
 <phjawich@amd.com>
Subject: [PATCH] drm/amdgpu: fix the ISP power domain membership and teardown
Date: Wed, 30 Dec 2026 15:20:10 -0500
Message-ID: <20261230202010.2723337-1-pratap.nirujogi@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5C:EE_|SA1PR12MB6918:EE_
X-MS-Office365-Filtering-Correlation-Id: 7e4368d0-4bae-42c9-d7e8-08df66b28fd9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|261223233116899003|23010399003|1800799024|82310400026|376014|18002099003|261021121427099003|261022105027099003|10067099003|261021123027099003|260925022911599003|261009223027099003|260925021311599003|260925021911599003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022075727099003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: CZkDHRYzvq8GUe2hQhdxlYhQYCUO/XO77DBSWKYbthuYlYHngAs4wsBKmZQK92A0j/8ey96F3HthCVsEjipfR6P00U9Or3BL7ufXawAStp3/YUaDg1BqIIjjB8LW2L54yiwkcyXDvgaPH/iI7KZ+8BvpgE9nK+yAjdgU1zg0qyyqZwbKWIl3V5gPqx4jAiKFNMI+xP+ElYna+n0XYnsmpGq/hcxjjtZz/Vn09ghhYaNVAB6Cn6XfXYyfkYirZy8iPnY69UCocTTxrqQRKiMUcj55ggFQ9VgLZA3/V9MlU6A1rb6pIQvP2Yt+2zoGoyECEQaU/21UbF7EsC9nHf3Xo9Jbq58/xwrFqXSsLbLCAqsrUp3I0UHURKZaLMFDDiaCaUqrjd5Ge8Lvo/T3A2xkqmNczH9HYnSyfhDNckkm9hPeil5Lg4dQfwxfgrtIYa8luyUr6xUsL2rury2rWGGSKGgajvbmblC/drPj5dPAFRmXSqM/EklFdDOkqirGHFy5pPMREnPhkfp9Xf5/S2v+8SNCcPmU0EtSS7KFgYSb97pgMtdcWir/JSYN1F433s4Ymj2S0LMNqSR4ICebsORe1R1G5IHZN8WpX5AyN4vWII+A9ClE3QbwlcB6wQo3yE3RpU5fQKLOvAXR9dm7N8hxdw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(261223233116899003)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(261021121427099003)(261022105027099003)(10067099003)(261021123027099003)(260925022911599003)(261009223027099003)(260925021311599003)(260925021911599003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(5023799004)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hYyuNljBynFra1j2N4uYpHvK5asGtBB64yA1xetgw6NSunOwZL3/u8UqSdG4ZFreEG1VtEteYAlIUYxjRsYXb07WZ6SaHd9oQbTI8DlopjyoTlgl8mlprboRpIaVs9nblslu3nln7U7OzAtwGUu77CH/UHnBY3x9lGm7mM0Xg1tjtTukVJDQSGJFP2vk2Mv6vgPFNFbUPJGRQl+2W7UcbBwzqo8AzcODutS8t+MvmrZOkO8JqFX5guYQtxW3JffUfr/eC9HtJ3coLbdYSzgZPzIUI5Tky3SJQAkdCGs5i23wH/9CckUXTfM+JmQK8Le+DsLKI9EJxdO5zvAtNlISqavybyt3H9M51obG5umTGI4pMl5iNqtDJlpp2wuCxzFdToK6zYcYuzVrj/9PeaVa41qUA2Ca57rQzkYxyuNbyVujtZZMQjedCWJGawY8yqB0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 20:22:01.3229 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e4368d0-4bae-42c9-d7e8-08df66b28fd9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH1PEPF0005BD5C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6918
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With CONFIG_I2C_DESIGNWARE_AMDISP=y the platform never reaches a hardware
sleep state in s2idle and the battery drains while suspended.

isp_v4_1_1_hw_init() adds the ISP devices and only then walks them into
the ISP power domain. platform_device_add() binds a device as soon as it
is registered, so a built-in driver probes before the device has a PM
domain. i2c-designware-amdisp brackets its setup with
dev_pm_genpd_resume() and dev_pm_genpd_suspend(), which return silently
without a domain, so the probe reads a still power gated ISP and fails:

  amd_isp_i2c_designware: Unknown Synopsys component type: 0xffffffff
  amd_isp_i2c_designware: error -ENODEV: i2c_dw_probe failed

The driverless device joins the domain anyway. Never having reached
pm_runtime_enable(), pm_runtime_suspended() is false for it forever, so
genpd_power_off() counts it into not_suspended and bails out, and the ISP
stays powered for the lifetime of the system.

Register a platform bus notifier before the devices are created and tie
membership to the driver instead of the device: really_probe() sends
BUS_NOTIFY_BIND_DRIVER before probe(), __device_release_driver() sends
BUS_NOTIFY_UNBOUND_DRIVER after remove(), and BUS_NOTIFY_DRIVER_NOT_BOUND
covers a probe that fails or defers. A device no driver manages, because
its module is absent or it was unbound later, then stays out of the domain
instead of vetoing genpd_power_off() in the same way.

Additionally, fix the teardown to release the power domain cleanly and
leave the ISP powered off. hw_fini() faulted on the NULL it passed as the
power domain, and the domain was never removed, neither on unload nor
after a failed hw_init(). Remove it on both paths, powering the ISP off
first because unregistering the domain does not gate the hardware. Skip
both when isp_cell is NULL, as hw_init() returns 0 without touching the
ISP when there is no ISP4 supported ACPI camera device.

hw_fini() alone is not enough: amdgpu skips it for a block whose status.hw
is clear, and amdgpu_ip_block_suspend() clears it while
amdgpu_ip_block_resume() sets it again only on success, so a failed resume
or GPU reset leaves the ISP suspended and never torn down. The notifier
would then outlive struct amdgpu_device, leaving a notifier_block in freed
memory on the platform bus chain with a callback in an unloaded module.
Undo hw_init() from early_fini() as well, which amdgpu runs for every
block, and track hw_init_done so neither path runs twice.

Developed with Claude Opus 5.

Fixes: fd1478607102 ("drm/amd/amdgpu: Add ISP Generic PM Domain (genpd) support")
Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6136
Co-developed-by: Phil Jawich <phjawich@amd.com>
Signed-off-by: Phil Jawich <phjawich@amd.com>
Signed-off-by: Pratap Nirujogi <pratap.nirujogi@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_isp.c |  34 +++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_isp.h |   6 +
 drivers/gpu/drm/amd/amdgpu/isp_v4_1_1.c | 198 +++++++++++++++++-------
 3 files changed, 177 insertions(+), 61 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_isp.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_isp.c
index 976b65f90bc1..e7a2d72993b5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_isp.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_isp.c
@@ -45,11 +45,16 @@ static int isp_hw_init(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
 	struct amdgpu_isp *isp = &adev->isp;
+	int r;
 
-	if (isp->funcs->hw_init != NULL)
-		return isp->funcs->hw_init(isp);
+	if (!isp->funcs->hw_init)
+		return -ENODEV;
 
-	return -ENODEV;
+	r = isp->funcs->hw_init(isp);
+	if (!r)
+		isp->hw_init_done = true;
+
+	return r;
 }
 
 /**
@@ -62,12 +67,34 @@ static int isp_hw_fini(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_isp *isp = &ip_block->adev->isp;
 
+	/* Nothing to undo: hw_init() did not succeed, or was undone already. */
+	if (!isp->hw_init_done)
+		return 0;
+
+	isp->hw_init_done = false;
+
 	if (isp->funcs->hw_fini != NULL)
 		return isp->funcs->hw_fini(isp);
 
 	return -ENODEV;
 }
 
+/*
+ * amdgpu calls hw_fini() only for a block that is not suspended. After a
+ * failed resume or GPU reset the ISP block stays suspended, and the ISP
+ * devices, the power domain and the platform bus notifier would outlive
+ * struct amdgpu_device. early_fini() runs for every block, so undo
+ * hw_init() from here in that case.
+ */
+static int isp_early_fini(struct amdgpu_ip_block *ip_block)
+{
+	/* The regular hw_fini() call undoes a block that is not suspended. */
+	if (ip_block->status.hw)
+		return 0;
+
+	return isp_hw_fini(ip_block);
+}
+
 static int isp_load_fw_by_psp(struct amdgpu_device *adev)
 {
 	const struct common_firmware_header *hdr;
@@ -338,6 +365,7 @@ static int isp_suspend(struct amdgpu_ip_block *ip_block)
 static const struct amd_ip_funcs isp_ip_funcs = {
 	.name = "isp_ip",
 	.early_init = isp_early_init,
+	.early_fini = isp_early_fini,
 	.hw_init = isp_hw_init,
 	.hw_fini = isp_hw_fini,
 	.suspend = isp_suspend,
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_isp.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_isp.h
index 9a5d2b1dff9e..4e3b4cec8b1a 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_isp.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_isp.h
@@ -29,6 +29,7 @@
 #define __AMDGPU_ISP_H__
 
 #include <drm/amd/isp.h>
+#include <linux/notifier.h>
 #include <linux/pm_domain.h>
 
 #define ISP_REGS_OFFSET_END 0x629A4
@@ -54,6 +55,11 @@ struct amdgpu_isp {
 	unsigned int harvest_config;
 	const struct firmware	*fw;
 	struct generic_pm_domain ispgpd;
+	/* Moves the capture and I2C devices into and out of ispgpd */
+	struct notifier_block genpd_nb;
+	int genpd_add_err;
+	/* hw_init() succeeded and hw_fini() has not undone it yet */
+	bool hw_init_done;
 };
 
 extern const struct amdgpu_ip_block_version isp_v4_1_0_ip_block;
diff --git a/drivers/gpu/drm/amd/amdgpu/isp_v4_1_1.c b/drivers/gpu/drm/amd/amdgpu/isp_v4_1_1.c
index 363266f3e0a3..18a48c90c7c0 100644
--- a/drivers/gpu/drm/amd/amdgpu/isp_v4_1_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/isp_v4_1_1.c
@@ -118,74 +118,110 @@ static int isp_set_performance_state(struct generic_pm_domain *genpd,
 	return 0;
 }
 
-static int isp_genpd_add_device(struct device *dev, void *data)
+/* The capture and I2C devices are in the ISP power domain; pinctrl is not. */
+static bool isp_genpd_member(struct device *dev)
 {
-	struct generic_pm_domain *gpd = data;
-	struct platform_device *pdev = container_of(dev, struct platform_device, dev);
-	struct amdgpu_isp *isp = container_of(gpd, struct amdgpu_isp, ispgpd);
-	struct amdgpu_device *adev = isp->adev;
-	int ret;
+	struct platform_device *pdev;
 
-	if (!pdev)
-		return -EINVAL;
+	if (!dev->type || !dev->type->name ||
+	    strcmp(dev->type->name, "mfd_device"))
+		return false;
 
-	if (!dev->type || !dev->type->name) {
-		drm_dbg(&adev->ddev, "Invalid device type to add\n");
-		goto exit;
-	}
+	pdev = to_platform_device(dev);
+	return pdev->mfd_cell &&
+	       (!strcmp(pdev->mfd_cell->name, "amd_isp_capture") ||
+		!strcmp(pdev->mfd_cell->name, "amd_isp_i2c_designware"));
+}
 
-	if (strcmp(dev->type->name, "mfd_device")) {
-		drm_dbg(&adev->ddev, "Invalid isp mfd device %s to add\n", pdev->mfd_cell->name);
-		goto exit;
-	}
+static int isp_genpd_add_device(struct amdgpu_isp *isp, struct device *dev)
+{
+	int ret;
+
+	/*
+	 * BUS_NOTIFY_BIND_DRIVER can fire again without an intervening detach:
+	 * with CONFIG_DEBUG_TEST_DRIVER_REMOVE really_probe() unbinds the
+	 * driver and jumps back to re_probe(), and the device stays in the
+	 * domain because genpd leaves dev_pm_domain::detach NULL for
+	 * pm_genpd_add_device() users. Adding it twice fails, so take an
+	 * existing membership as success.
+	 */
+	if (dev->pm_domain == &isp->ispgpd.domain)
+		return 0;
 
-	ret = pm_genpd_add_device(gpd, dev);
+	ret = pm_genpd_add_device(&isp->ispgpd, dev);
 	if (ret) {
-		drm_err(&adev->ddev, "Failed to add dev %s to genpd %d\n",
-			pdev->mfd_cell->name, ret);
-		return -ENODEV;
+		drm_err(&isp->adev->ddev, "Failed to add dev %s to genpd %d\n",
+			to_platform_device(dev)->mfd_cell->name, ret);
+		return ret;
 	}
 
 	/* The devices will be managed by the pm ops from the parent */
 	dev_pm_syscore_device(dev, true);
 
-exit:
-	/* Continue to add */
 	return 0;
 }
 
-static int isp_genpd_remove_device(struct device *dev, void *data)
+static void isp_genpd_remove_device(struct amdgpu_isp *isp, struct device *dev)
 {
-	struct generic_pm_domain *gpd = data;
-	struct platform_device *pdev = container_of(dev, struct platform_device, dev);
-	struct amdgpu_isp *isp = container_of(gpd, struct amdgpu_isp, ispgpd);
-	struct amdgpu_device *adev = isp->adev;
 	int ret;
 
-	if (!pdev)
-		return -EINVAL;
-
-	if (!dev->type || !dev->type->name) {
-		drm_dbg(&adev->ddev, "Invalid device type to remove\n");
-		goto exit;
-	}
-
-	if (strcmp(dev->type->name, "mfd_device")) {
-		drm_dbg(&adev->ddev, "Invalid isp mfd device %s to remove\n",
-			pdev->mfd_cell->name);
-		goto exit;
-	}
+	if (dev->pm_domain != &isp->ispgpd.domain)
+		return;
 
 	ret = pm_genpd_remove_device(dev);
 	if (ret) {
-		drm_err(&adev->ddev, "Failed to remove dev from genpd %d\n", ret);
-		return -ENODEV;
+		drm_err(&isp->adev->ddev, "Failed to remove dev %s from genpd %d\n",
+			to_platform_device(dev)->mfd_cell->name, ret);
+		return;
 	}
+
 	dev_pm_syscore_device(dev, false);
+}
 
-exit:
-	/* Continue to remove */
-	return 0;
+/*
+ * Registered from hw_init() until the ISP devices are removed. Membership
+ * follows the driver, not the device: really_probe() sends BUS_NOTIFY_BIND_DRIVER
+ * from driver_sysfs_add() before it calls probe(), so each capture and I2C
+ * device is in the power domain for the whole life of its driver, and
+ * __device_release_driver() sends BUS_NOTIFY_UNBOUND_DRIVER after remove(), so
+ * the domain outlives it.
+ *
+ * Tying membership to the binding keeps devices no driver manages out of the
+ * domain. One that never binds, because its module is absent or its probe
+ * failed or deferred, or that is unbound later by rmmod or sysfs, would
+ * otherwise stay in the domain with runtime PM disabled: pm_runtime_suspended()
+ * is false for it, genpd_power_off() counts it into not_suspended, and the ISP
+ * can never gate again.
+ */
+static int isp_genpd_notify(struct notifier_block *nb, unsigned long action,
+			    void *data)
+{
+	struct amdgpu_isp *isp = container_of(nb, struct amdgpu_isp, genpd_nb);
+	struct device *dev = data;
+	int r;
+
+	if (dev->parent != isp->parent || !isp_genpd_member(dev))
+		return NOTIFY_DONE;
+
+	switch (action) {
+	case BUS_NOTIFY_BIND_DRIVER:
+		r = isp_genpd_add_device(isp, dev);
+		/*
+		 * probe() runs next, whatever the notifier returns. A device
+		 * that did not join keeps a NULL pm_domain; its probe may fail
+		 * against the unpowered ISP, and hw_init() then removes the
+		 * devices.
+		 */
+		if (r && !isp->genpd_add_err)
+			isp->genpd_add_err = r;
+		return NOTIFY_OK;
+	case BUS_NOTIFY_DRIVER_NOT_BOUND:
+	case BUS_NOTIFY_UNBOUND_DRIVER:
+		isp_genpd_remove_device(isp, dev);
+		return NOTIFY_OK;
+	default:
+		return NOTIFY_DONE;
+	}
 }
 
 static int isp_suspend_device(struct device *dev, void *data)
@@ -222,6 +258,26 @@ static int isp_v4_1_1_hw_resume(struct amdgpu_isp *isp)
 	return r;
 }
 
+/*
+ * Power the ISP off and remove its power domain. Neither taking the last
+ * device out of the domain nor unregistering the domain gates the hardware,
+ * and the I2C driver powers the ISP on to remove its adapter, so the domain
+ * can be left on. Gate it explicitly, so the hardware matches the state that
+ * pm_genpd_init(..., true) and the SMU assume on the next load.
+ */
+static int isp_v4_1_1_remove_genpd(struct amdgpu_isp *isp)
+{
+	int r;
+
+	if (isp->ispgpd.status == GENPD_STATE_ON) {
+		r = isp_poweroff(&isp->ispgpd);
+		if (r)
+			drm_err(&isp->adev->ddev, "failed to power off ISP (%d)\n", r);
+	}
+
+	return pm_genpd_remove(&isp->ispgpd);
+}
+
 static int isp_v4_1_1_hw_init(struct amdgpu_isp *isp)
 {
 	const struct software_node *amd_camera_node, *isp4_node;
@@ -355,48 +411,74 @@ static int isp_v4_1_1_hw_init(struct amdgpu_isp *isp)
 	isp->isp_cell[2].platform_data = isp->isp_pdata;
 	isp->isp_cell[2].pdata_size = sizeof(struct isp_platform_data);
 
-	/* add only amd_isp_capture and amd_isp_i2c_designware to genpd */
-	r = mfd_add_hotplug_devices(isp->parent, isp->isp_cell, 2);
+	/*
+	 * Register before the devices are created, so each one joins the power
+	 * domain when its driver binds, before probe() runs. Only
+	 * amd_isp_capture and amd_isp_i2c_designware join; the pinctrl device
+	 * stays out. genpd_add_err only catches a bind that happens while this
+	 * call is still on the stack.
+	 */
+	isp->genpd_add_err = 0;
+	isp->genpd_nb.notifier_call = isp_genpd_notify;
+	r = bus_register_notifier(&platform_bus_type, &isp->genpd_nb);
 	if (r) {
-		drm_err(&adev->ddev, "add mfd hotplug device failed (%d)\n", r);
+		drm_err(&adev->ddev, "failed to register genpd notifier (%d)\n", r);
 		goto failure;
 	}
 
-	r = device_for_each_child(isp->parent, &isp->ispgpd,
-				  isp_genpd_add_device);
+	r = mfd_add_hotplug_devices(isp->parent, isp->isp_cell, 3);
 	if (r) {
-		drm_err(&adev->ddev, "failed to add devices to genpd (%d)\n", r);
-		goto failure;
+		drm_err(&adev->ddev, "add mfd hotplug device failed (%d)\n", r);
+		goto remove_devices;
 	}
 
-	r = mfd_add_hotplug_devices(isp->parent, &isp->isp_cell[2], 1);
-	if (r) {
-		drm_err(&adev->ddev, "add pinctl hotplug device failed (%d)\n", r);
-		goto failure;
+	if (isp->genpd_add_err) {
+		r = isp->genpd_add_err;
+		drm_err(&adev->ddev, "failed to add devices to genpd (%d)\n", r);
+		goto remove_devices;
 	}
 
 	return 0;
 
+remove_devices:
+	mfd_remove_devices(isp->parent);
+	bus_unregister_notifier(&platform_bus_type, &isp->genpd_nb);
 failure:
 
 	kfree(isp->isp_pdata);
 	kfree(isp->isp_res);
 	kfree(isp->isp_cell);
+	isp->isp_cell = NULL;
 	kfree(isp->isp_i2c_res);
 	kfree(isp->isp_gpio_res);
+	isp_v4_1_1_remove_genpd(isp);
 
 	return r;
 }
 
 static int isp_v4_1_1_hw_fini(struct amdgpu_isp *isp)
 {
-	device_for_each_child(isp->parent, NULL,
-			      isp_genpd_remove_device);
+	int r;
+
+	/*
+	 * Nothing to undo if hw_init() returned early without the ISP: it
+	 * never reached pm_genpd_init(), and pm_genpd_remove() would fault on
+	 * the uninitialized domain.
+	 */
+	if (!isp->isp_cell)
+		return 0;
 
+	/* The capture and I2C devices left the domain as their drivers unbound. */
 	mfd_remove_devices(isp->parent);
+	bus_unregister_notifier(&platform_bus_type, &isp->genpd_nb);
+
+	r = isp_v4_1_1_remove_genpd(isp);
+	if (r)
+		drm_err(&isp->adev->ddev, "failed to remove genpd (%d)\n", r);
 
 	kfree(isp->isp_res);
 	kfree(isp->isp_cell);
+	isp->isp_cell = NULL;
 	kfree(isp->isp_pdata);
 	kfree(isp->isp_i2c_res);
 	kfree(isp->isp_gpio_res);
-- 
2.34.1

