Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34310606A683
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TItMASBF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B8D0710ECEF;
	Mon, 28 Dec 2026 02:54:37 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011051.outbound.protection.outlook.com [40.107.208.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C861010ECE1
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:54:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eXl49NwaVY6Dq+P4zGR1rbOwKZVTuDGSSbrCDvUPE2zjSC2jbuoz+Ovb72WnY8NV5LBa5nm4mjrtQgP9BmiVVKTzPgy/vWy9XQoVfvAaNlsZpTcAEDwCWchpB7rL7wcMQVceqrIEOeAIYiEHCAN5blZdv/WEoT9FW6vERx+Re4aV15AVcoMUMXIIGqh0Lrd4MpPqWWorejH50GhS1YwvHpxYVnZvB9TeT2QL9ArkxLd4jEjWBSIU2Vr0fJmrSiZvmGBnBP9Y1axpBM/VrGMY19Z6NLv6RPETZFI8XV1MrCLf27HkUkwZZu8MGpcGZQ6UTBjyHgJETt2vEXnMNQtwwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dzXXGAzD0LN9tN4qZd1EurKZzogicavJK+IB8yRwiJ4=;
 b=OPBN0p6EAklL+MHbVbJ1xAIPS+ECwJ6ounYG/JNsVOa8XDdkeBqn5ke4WjEkZqJ/MU5H3PtNaVn5y2NRpmpvImAfFD5RKuPY4IEkL18QLvuFimKeKzpKLs4xy94vWYBUPDdSA8NU1B72nD7CfJPSiOEwhQ40GLmG1kQdMaESz6H5wchSfX2lYe09kcUfE+ss8p5Fw7BhsaJrVSWnFV0MNojQpsBKOMwVXoc1Er4d1A6KptbW9PNwlmlaZd/RW77YM7zGB3mMtNqVzbvE7ayRaQA81RE2CYw3LVygATGXPk36olzJgn8QOs+MEzeHNGSdb+6IB5IIA0VmGed8vedy8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dzXXGAzD0LN9tN4qZd1EurKZzogicavJK+IB8yRwiJ4=;
 b=TItMASBFKwBgUbaZbQXq8J73Wt5Wrf/5tmZGmloRUKGzgOv6ZjdsiC2IOq4bYsOeXq/XeElh1toAWCekWp1FhlWQqHm3AjjkYwOVDsMPZF74oZrFR7GvSliItXPDhRIz2anoLe6H8doAacbtDzXFFs5SPG2gpjksJ9RDaeXzkag=
Received: from BY1P220CA0009.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:59d::7)
 by DS7PR12MB9551.namprd12.prod.outlook.com (2603:10b6:8:24f::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Mon, 28 Dec
 2026 02:54:24 +0000
Received: from MW3PEPF00001655.namprd21.prod.outlook.com
 (2603:10b6:a03:59d:cafe::36) by BY1P220CA0009.outlook.office365.com
 (2603:10b6:a03:59d::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:54:23 +0000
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
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:54:23 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:54:20 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>
Subject: [PATCH 30/38] drm/amd/ras: keep RAS EEPROM driver managed by default
Date: Mon, 28 Dec 2026 10:51:28 +0800
Message-ID: <20261228025136.2488454-30-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001655:EE_|DS7PR12MB9551:EE_
X-MS-Office365-Filtering-Correlation-Id: d01ca5b8-0144-4f96-7d33-08df648de0eb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|261223233116899003|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: PyWj4gySRZcvBu6rIycB5/6q00F1j2Qu3dBGLDF9/wp6LSmJi3uBaLP3aq6lD4YklRyIJigzqN3E436Xj0tXhpY5ID9TPi4WZ8GDbTfbU/5p9p1uNOpCaK9yCBEQ9YW33nbeJISrQ2f4a0FaxtxvEs2RNABHbTgbzarkFeDzW3GIbnGRoLm/i/DXsMwUOkSTxdDBp2kmZ47vU5WW3/avEwsfF8PYA3oO6OgZTT5hDyj+xqON26E8lLBuFgEPBXe2WzW0Icc+uGJDRQJerSoFBKCRsQPan/HOccmJPEQG5skxQyVdGKc5mKNqE0ey/i/2FjeutTSqLFcIUDI2nQ2Uoz9BswQC4y7qo+rc1j6EcjuXYKtTuqK0jlntXSumV8B/JMr/SzExqLoSfXt8gK4QIN8Wtq796r35EA3vs7u+N6BbEshuf+TAdqDe6guyiusntdHKpG70b2RQvI2uuMNdC9Tao/rZ9nfhv1+4BbiGvbt9dItVs+Rr0eHyvjYLehwUQNN5iBVwdmRaaWSEdgN3qqW2QDoFix+6/Nem283PldnIT5hTjpAoeqb+WgVyl5OBeLt2SDjBtfX5E2k+UhUrM2ehL5onorAPtILALBDtdyZaKhhrJQpEd69ACgX/9SHADFRiIxvGtDn8gTIvfAgY9UlezOngs9CTOTHdl0WjXqg/ba8KYEeZUD5Q4uNB71QZTQeRCtIiVobpOu7+PBxN4Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: C8F6t0sDdPCb0aLqxRTOMhR9tEcO5XQIt3FeR/AM8JeSXK0TehQyNq43i4idlx17hY03tYt8TnqDnO/kxRhHr03rHgbW7JsZiZB+TjSxOwLHQ00JbjMCSRxxywsz6JtCalu0u8smvumLARMpHudKJnOuWgaEeFBPNlYtrt5CbVE80pH2NDjr/6JehOKeXXmDiYbz2bNojDaknjDJWEODXfYrRSeD1rknDQTzvEpRPKjL1gtnPlBZ2Hxf716bj8hfiguAjImxLSDTz6I7AL3Xf08Lw0zpym/EgXlIysavzuQm/7bVoN+mo7lGrohAqo42sg0STsvrOQG6HWVDlYCxy6qfRdHZrVDFz+Ev40gzkqSL2rrJBNTWNAmGm8unHPDZlOJXPtf9MS3PEb9NRp97f0hTK/un8Kysthk8PtgklYA9V9A5L+u5b3ICLXfsePRA
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:54:23.5210 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d01ca5b8-0144-4f96-7d33-08df648de0eb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001655.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB9551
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

Querying the PMFW-managed EEPROM before PMFW is ready can leave PMFW
unresponsive. Use the driver-managed EEPROM by default and switch to
the PMFW-managed one only when amdgpu_debug_mask 0x4000 is set.

The debug bit no longer forces a mode2 reset.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h              | 2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c          | 8 ++++----
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c          | 3 ---
 drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.c    | 2 +-
 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c | 2 +-
 5 files changed, 7 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index 4ab2231eeea4..8c8d2fa1239d 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -977,7 +977,7 @@ struct amdgpu_device {
 	bool                            debug_hibernation_thaw_resume_gpu;
 	bool                            debug_disable_ip_block_soft_reset;
 	bool                            debug_disable_userptr_size_limit;
-	bool                            debug_ras_disable_eeprom;
+	bool                            debug_ras_pmfw_eeprom;
 	bool                            debug_ras_partition_reset;
 
 	/* Protection for the following isolation structure */
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 97c1c9ba92d9..d9a5c8ffda12 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -153,7 +153,7 @@ enum AMDGPU_DEBUG_MASK {
 	AMDGPU_DEBUG_DISABLE_IP_BLOCK_SOFT_RESET = BIT(12),
 	AMDGPU_DEBUG_SDMA_RB_CMD = BIT(13),
 	AMDGPU_DEBUG_DISABLE_USERPTR_SIZE_LIMIT = BIT(14),
-	AMDGPU_DEBUG_RAS_DISABLE_EEPROM = BIT(15),
+	AMDGPU_DEBUG_RAS_PMFW_EEPROM = BIT(15),
 	AMDGPU_DEBUG_RAS_PARTITION_RESET = BIT(16),
 };
 
@@ -2341,9 +2341,9 @@ static void amdgpu_init_debug_options(struct amdgpu_device *adev)
 		adev->debug_disable_userptr_size_limit = true;
 	}
 
-	if (amdgpu_debug_mask & AMDGPU_DEBUG_RAS_DISABLE_EEPROM) {
-		pr_info("debug: RAS EEPROM disabled\n");
-		adev->debug_ras_disable_eeprom = true;
+	if (amdgpu_debug_mask & AMDGPU_DEBUG_RAS_PMFW_EEPROM) {
+		pr_info("debug: RAS EEPROM managed by PMFW\n");
+		adev->debug_ras_pmfw_eeprom = true;
 	}
 
 	if (amdgpu_debug_mask & AMDGPU_DEBUG_RAS_PARTITION_RESET) {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
index 2e730850db54..b6c42af2ed3b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
@@ -2763,9 +2763,6 @@ static void amdgpu_ras_debug_override_reset_flags(struct amdgpu_device *adev,
 		break;
 	}
 
-	if (adev->debug_ras_disable_eeprom)
-		reset_flags->flags = AMDGPU_RAS_GPU_RESET_MODE2_RESET;
-
 	if (adev->debug_ras_partition_reset)
 		reset_flags->flags = AMDGPU_RAS_GPU_RESET_MODE3_RESET;
 }
diff --git a/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.c b/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.c
index 67f1e61fe2c6..22b0aa5442ab 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.c
@@ -50,7 +50,7 @@ static const struct ras_eeprom_ops *ras_eeprom_mgr_get_ip_func(
 			return &ras_fw_eeprom_ops;
 		}
 		mgr->eeprom_early_init_service_supported = false;
-		break;
+		return &ras_drv_eeprom_ops;
 	default:
 		RAS_DEV_ERR(ras_core->dev,
 			"EEPROM(MP1) ip version(0x%x) is not supported!\n", ip_version);
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
index bd206cb09c0a..044fe17cb783 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
@@ -138,7 +138,7 @@ static int amdgpu_ras_mgr_init_eeprom_config(struct amdgpu_device *adev,
 
 	switch (config->mp1_ip_version) {
 	case IP_VERSION(15, 0, 8):
-		eeprom_cfg->fw_record_enabled = !adev->debug_ras_disable_eeprom;
+		eeprom_cfg->fw_record_enabled = adev->debug_ras_pmfw_eeprom;
 		break;
 	default:
 		eeprom_cfg->fw_record_enabled = false;
-- 
2.43.0

