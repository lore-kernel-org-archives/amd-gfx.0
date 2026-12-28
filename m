Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48948606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Y5E6H0xS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D745610ECE3;
	Mon, 28 Dec 2026 02:54:34 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010030.outbound.protection.outlook.com [52.101.201.30])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A45B510ECD7
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:54:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M158/YBE5qS0FRh7xRdfmt3iAHYaHUmf5gOI/5+WP99vphdOiFKjHlRxilAQ7nJF91O1247HemwjmiK747CIQ4Ozl1jZcaDXXzXiS3vz8BDk6TF1Y0PCCbpzbaT4Ek7ZPxq/2EUUwR6HgNxV+slk6Sb6j+366nc83mjdRU5o6m/1Wvq267k9n/5MvhcEEAkVGGCLxKFx0NSkcEZJA6+oPZD6B1EegJiuD9IqzZlJ52nceiSaPqUJJ4zBptagqewr3T5zK+vH0oyc1woEeSkGH4yWkzqjeArVPreKkb4r7Z4EHij7vap0eKjMinZflNfwVLwINGwIoubkUmwmNLDIeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g2C4nMV/xQgKKatAS9KtC4EmhFzZkFI5guLB7mHFgIg=;
 b=jbwpQVsrr2NVIA/hqh8C3bzb5NYOAasy6nZ9eSRHt647zE20S1N/pEiTs+CEDM3ZGr5tR50qmM9GfUC+/HvGfCa0KJ3Dmm5ltkC6R5ICSyuZgkbiAuE8YnWephlSUK0Lv4GQkxP022MBSsjU4kfzoolCoYnThSSrlKA58FuJUetaRLtkrfmSV7qbvrgQETfwS5QzIGtSTrzjcQeTa+PYpKdanb3h9M8klRe37Hj9BkJIqywhW1KrIgvgPWLF94mw6Qdtp32bxK2B2tgDl4vF3nt/eJZxT/bS6BkSejr+omxLbxZzEH1GRMxYlYWu8okXwNkSi1rJ9VmFk8GjHoBcFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g2C4nMV/xQgKKatAS9KtC4EmhFzZkFI5guLB7mHFgIg=;
 b=Y5E6H0xSgR4TC8QknqsCoYpZDR/Us7B136PKxcxkUEqSNm1hKIzNCRmSI+dQ1dbmmIpsNE72rHLp+VYPGkjQ7ZHROx/N5PY6digudEhkAxSjn3DKyaFUpSiLvPPK0M1XWFJz3U/zRKPQyRgGh44deFb8aOOlzO+cWz5gpSd/R/I=
Received: from BY1P220CA0003.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:59d::10)
 by DM4PR12MB6615.namprd12.prod.outlook.com (2603:10b6:8:8d::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.13; Mon, 28 Dec 2026 02:54:19 +0000
Received: from MW3PEPF00001655.namprd21.prod.outlook.com
 (2603:10b6:a03:59d:cafe::e) by BY1P220CA0003.outlook.office365.com
 (2603:10b6:a03:59d::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:54:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001655.mail.protection.outlook.com (10.167.249.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:54:18 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:54:14 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 27/38] drm/amd/ras: enable bad page retirement on MP1 v15.0.8
Date: Mon, 28 Dec 2026 10:51:25 +0800
Message-ID: <20261228025136.2488454-27-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228025136.2488454-1-YiPeng.Chai@amd.com>
References: <20261228025136.2488454-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001655:EE_|DM4PR12MB6615:EE_
X-MS-Office365-Filtering-Correlation-Id: 102f38fd-8140-4d4b-ac64-08df648dde19
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|82310400026|376014|36860700016|23010399003|1800799024|56012099006|11063799006|261009223027099003|22082099003|18002099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003|261028144727099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: Zg5ND2+fcRNKLVVv90B0NSpUM9rBmCgGUb5NjrdePMO/6AQwQN5yPa3R46sDWpHjwKcY8olVycXsghXYYZHBAbNnCFZHXaKw38vlSuOV37HdF6gGRPwTslAoKFCDkrIdrVTb1csdCi6Y4rqpvw9hRZTTA8rVN08JaGsEP9TcVbwI2vIZhBsuTpvBQOVRHP0avOTtLKasechQCPBgyM2oFrYLvckVNCV0+T+MpZhVipN5550ayLQso/jkx4HapUGfCQQL8gF4FZgW675Ya7tyLuoBBgJsr+I3NPPycFpQWyv7PBICE/I/M4i2J3gvzfrC3q1SXvenGcBa4KDUx4YUlTA0lLWqXWLaNAK+qq/Dp3LahYPts4Sx1XhKFLf6Z10oh2vlU9XnMs0V3OU6u7mB9eMO7L8NB3SsLzVxXjDqsJlGgP4GtX6p1gMlRVUypyFN/RIIbKD/UOHUWAcOsEnyj+l0lR/XhKuP1/iApMpzWpj8HamXmd4Sj62vHlPqNwS8hADLI7mnXz2h46UFMmj7USL4ibr74NC+bYrtaVVSX2dVtTLp/MEvKyD86L18ziRHf5XL1DSscI83fs6LNsKeTFVBPCaJv4GBND3dZnbXlzfVvjn+WRvY+uJ8hmzZ+Y4AWZgKs5lY7p29rdSmDbXGcQDUBrj5ryUKIbz60h2vD+3xnTduG9VXTK0br9JdTVii8o74QOkF3cOhgI7ZMl0V9g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(261223233116899003)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: lBCAgIsJD9rlRlGqGUMGwE/W/ulkHTw8sKQglfT3SYhh30uP2g6bjeJCDrXa0oFQnnB+SPI2TXKKWg4KYK961/G9LFUpPve9me30gmFrQZHmxfzMm7JSJqxX07+CHym4V+0o6jiYGo5kCcWI2+U8okZbRfMfB+nCnQ48ROzT37GK2e3Otv1wh5drmIezH+9zEdwSi6gC7V+eJlMwx+XW6IAYqHloBVrsvi5PL48gym5kgD75xDfXQtGlT0RVuOW1+hCSiZKnqInqk85nxNSppOlMP1FsEvmHrMDDZgXxNViQ06zGflKqVEQc1l8tH9uK+qbBO97V3n4OMA6v7IDvAxq3FnqHcfddXdphr/AJ6VPEN3SkOFe9KO4D7aEHRNBIMEDjkvWceIvsU5zsfc0kROb5DyiWbPhPaGoHBti3aAiMGSuxM+gzvr96B3oeBzNT
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:54:18.8434 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 102f38fd-8140-4d4b-ac64-08df648dde19
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001655.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6615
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

From: Xiang Liu <xiang.liu@amd.com>

Enable the RAS EEPROM and page retirement for MP1 v15.0.8. PMFW-managed
records are turned off when debug_ras_disable_eeprom is set, and EEPROM
I2C transfers fail when no adapter is available.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 .../amd/ras/ras_mgr/amdgpu_ras_eeprom_i2c.c   |  3 +++
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c  | 19 ++++++++-----------
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_eeprom_i2c.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_eeprom_i2c.c
index 5f550abd8dbf..c41c57f41025 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_eeprom_i2c.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_eeprom_i2c.c
@@ -222,6 +222,9 @@ static int ras_eeprom_i2c_xfer(struct ras_core_context *ras_core, u32 eeprom_add
 	int r;
 	u16 len;
 
+	if (!i2c_adap)
+		return -ENODEV;
+
 	for (r = 0; buf_size > 0;
 	      buf_size -= len, eeprom_addr += len, eeprom_buf += len) {
 		/* Set the EEPROM address we want to write to/read from.
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
index 4e78054f5d9a..8737045a1b61 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
@@ -138,10 +138,10 @@ static int amdgpu_ras_mgr_init_eeprom_config(struct amdgpu_device *adev,
 
 	switch (config->mp1_ip_version) {
 	case IP_VERSION(15, 0, 8):
-		config->eeprom_cfg.fw_record_enabled = true;
+		eeprom_cfg->fw_record_enabled = !adev->debug_ras_disable_eeprom;
 		break;
 	default:
-		config->eeprom_cfg.fw_record_enabled = false;
+		eeprom_cfg->fw_record_enabled = false;
 		break;
 	}
 
@@ -159,6 +159,8 @@ static bool amdgpu_ras_mgr_eeprom_is_supported(struct amdgpu_device *adev)
 	case IP_VERSION(13, 0, 14):
 	case IP_VERSION(13, 0, 15):
 		return (adev->gmc.is_app_apu) ? false : true;
+	case IP_VERSION(15, 0, 8):
+		return true;
 	default:
 		return false;
 	}
@@ -280,10 +282,12 @@ static int amdgpu_ras_mgr_init_psp_config(struct amdgpu_device *adev,
 
 static bool amdgpu_ras_mgr_retire_page_is_supported(struct amdgpu_device *adev)
 {
-	if (amdgpu_ip_version(adev, UMC_HWIP, 0) == IP_VERSION(15, 0, 0))
+	switch (amdgpu_ip_version(adev, MP1_HWIP, 0)) {
+	case IP_VERSION(15, 0, 3):
 		return false;
-	else
+	default:
 		return true;
+	}
 }
 
 static int amdgpu_ras_mgr_init_umc_config(struct amdgpu_device *adev,
@@ -338,13 +342,6 @@ static struct ras_core_context *amdgpu_ras_mgr_create_ras_core(struct amdgpu_dev
 	amdgpu_ras_mgr_init_psp_config(adev, &init_config);
 	amdgpu_ras_mgr_init_umc_config(adev, &init_config);
 
-	if (init_config.umc_ip_version == IP_VERSION(15, 0, 0) &&
-	    adev->debug_ras_disable_eeprom) {
-		init_config.retire_page_supported = true;
-		init_config.eeprom_cfg.fw_record_enabled = false;
-		init_config.ras_eeprom_supported = false;
-	}
-
 	return ras_core_create(&init_config);
 }
 
-- 
2.43.0

