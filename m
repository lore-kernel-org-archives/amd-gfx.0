Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0FF606A32C
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jd0/F29e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 29804112E8A;
	Fri,  4 Dec 2026 10:54:06 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010042.outbound.protection.outlook.com [52.101.61.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1EB1A112E8A
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:54:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GX1qj19PR43Ka/KlaYDqxipwWfJ6SkpyMF8J3vuGbMZc387NCPZGReRcWET02i945fqTcnIqBThFjVMcoY+T7e28OZQjD7rJT+8Tn7FY5lul1f/n+ozt3N9+lkU/wUiXlKFbk/fEJsIr7o9cRTPkE5sDZ0xiUXALieBBWJkCS8CvXJS0U5ct7WxEqjepaDsgkHuNsCHfrwqe/kEh1wWs3k7U3TCfMpXFLMdnHLIy1sk6A/sYlU5dP/+9I37sF0lVLEz8Z3jqWVr1V4jURI/zZd0/Dg32GvuMmbAg+l/sHZNnk4q3yPZ2ivS2E+/4UNsDT2MUT/grKN5KtocKyYTkng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lJ1bu0yFgQqd8lgqxwHb/HGYw8obPJxZKsjAIMZooXg=;
 b=cD9iYOJb2w4yTzwtbMwWcSBhADSO2I7aOC1l9p3ydB2B30i0pterpUW2Z99pZJO8uPL+zSuiSUz5jb619mOZl0WTepKyZ/HMEI0Ps2b3QRVqbOAUAW5NHME8gC6jqkZ4lA3zMPMIgVaLD1D+yJEd4tprsDwQlQrpY+F8PzsEJTZBKsAe75z+GZ+TTZpVUHQl2a34OHSOFzA4KIhMPrSMhXU9yqgquX7aQ5SYQ765xPHJMDOBqkbkgBIMPbO0ZZayUn3pbioGk9bOFJlEGfW2x8g8SgiruNiefAEN33OGrAyiRegUtMMk8Sp1Jpb/64TpIGIoBHkEq1MJHfPHU3SIIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lJ1bu0yFgQqd8lgqxwHb/HGYw8obPJxZKsjAIMZooXg=;
 b=jd0/F29erBajT0eYq9LAHVKUYE19snDsnCRQ2Oq7/dUNjhYUn7dBWMCN8RxFACHDu5KsGjq1UH1QLzy0EA1UHCAHVRRjBgbAqNBxSuBeAnGFutKWrHtEKxiBzcemCzVrR5LcmHmzQXbdRNMfzBGgA9c7ezSQXCV53FeCFfc3a2c=
Received: from PH7PR03CA0016.namprd03.prod.outlook.com (2603:10b6:510:339::13)
 by DM6PR12MB4340.namprd12.prod.outlook.com (2603:10b6:5:2a8::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 10:53:56 +0000
Received: from PH4PEPF0000B60B.namprd21.prod.outlook.com
 (2603:10b6:510:339:cafe::2c) by PH7PR03CA0016.outlook.office365.com
 (2603:10b6:510:339::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:53:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH4PEPF0000B60B.mail.protection.outlook.com (10.167.243.86) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Fri, 4 Dec 2026 10:53:55 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:53:54 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:53:53 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 11/34] drm/amd/sriov: add PSP 15.0.3 IOVM driver
 bootloader callback
Date: Fri, 4 Dec 2026 18:53:52 +0800
Message-ID: <2959379d1c5e9b6fe150234e8af58bdb33e4121b.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60B:EE_|DM6PR12MB4340:EE_
X-MS-Office365-Filtering-Correlation-Id: 639ec47f-d9eb-4520-c677-08df51f4e457
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: MbeeudY1hQb/t26DMgeFeV+J61kiSwflWHDPK5HLaSAPugfA624R3BJKDbVN1UR52XtWfp0/MPSO8y4HS27rq+nzmYrK92iPJugWwpVgFhXxiVT5nvjNzxg6w3ZU3duSQcJ28sVLXTPgotk36NZvssQg46Y1YNwEamx2nhjNhHYRm3IDhqGYMs4qUcvrYZU5Bi7rVwkeZZMSXVw738jTKAQGswoJX9hMh82MyluxzZooEWlfw2sqjwD7/URUseYc+dXRmq/Pb/r31NrFAMXETD/KbfrIebANgkdJD6KA92b2p1ob7TEa0Q06sJbvR/6JY6NlQnbnct6lXqDVDQnV2sJR29HYEhzpDFhVwrPuHroNe4qbbEviluZHMEYWOOes/9JasMKHDvbgGZYyqFGRVQgUBcwNS7s5P8y8MspAFF0TSERxvc/AHjudbrW2HWrp8wbCCLFpPYZAkWFLjmtquIWhtGo5APVmZQrBmCWaU2UgOF/5rMusN/3oqubhL0BlpgaQ1zU2zdOfCSY7W9LgmsgZf3oxTYYd5+KNR78hZAKydgd79ppa7IRn7Iu7ZPFLH8XoP2RdNqZpmzyspchf47mJJIk7dM0UkY+ID3k5T9QdRFOWXQ3ogfux9Hr6QRfJHoCF83m+r07/6kmMHOXHOKBTENyo0qKJyyTMbuz7tPf75tu6W1T2jOi4M4h8gHE39f9nJHDmCugj4O5PmP0mOw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: mhMFUS3OjiZJwS0FarnM1YTU9OsFs8X6BMSOIhX7xc3RZsN6FMJWpp313lfynZVSufb9PRw2ZBL3D4dMhmbGmiUmEN7ECyD0EnOfgFrcycRF06hd5SwJjhsJhiSKby1E+GbGS/loX3O9k3gI3CSePWGCxLrKyaFwbmbEAEr+H0RdiVoWRWOHC3q44F+NgT93Xc/YOFE39SwZ3MRYrH62qxlbeha+Ko2ubY+g8/oTamdfMU7FxK0qz5LlUnRGX9Y01eYy4U17VWyYjl67GCgae18sLxW5qX7EQZV/iiOdgOdDUdOFFKkda5XT1kMzOhIpFvYhGraIuWSjSwrNxygvA21gD/nDqCO8PW/umHQqeHyDO/UFP9sCvr54DC+AzCceAo0te1TDDBthx2UYdiuoL/+8JH7tN1fsiIXhnzFUXhSr3OIPkoQRbnYphDXNQ/o7
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:53:55.3615 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 639ec47f-d9eb-4520-c677-08df51f4e457
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH4PEPF0000B60B.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4340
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Register the IOVM driver bootloader load path for PSP 15.0.3 and stage
IOVM driver firmware descriptors in the PSP context.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
Acked-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.h   | 9 +++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c | 2 ++
 drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c  | 7 +++++++
 3 files changed, 18 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.h
index 8b101a8fdb9b..666b79fff4b1 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.h
@@ -102,6 +102,7 @@ enum psp_bootloader_cmd {
 	PSP_BL__LOAD_INTFDRV		= 0xD0000,
 	PSP_BL__LOAD_RASDRV		= 0xE0000,
 	PSP_BL__LOAD_IPKEYMGRDRV	= 0xF0000,
+	PSP_BL__LOAD_IOVMDRV		= 0x130000,
 	PSP_BL__DRAM_LONG_TRAIN		= 0x100000,
 	PSP_BL__DRAM_SHORT_TRAIN	= 0x200000,
 	PSP_BL__LOAD_TOS_SPL_TABLE	= 0x10000000,
@@ -153,6 +154,7 @@ struct psp_funcs {
 	int (*bootloader_load_dbg_drv)(struct psp_context *psp);
 	int (*bootloader_load_ras_drv)(struct psp_context *psp);
 	int (*bootloader_load_ipkeymgr_drv)(struct psp_context *psp);
+	int (*bootloader_load_iovm_drv)(struct psp_context *psp);
 	int (*bootloader_load_spdm_drv)(struct psp_context *psp);
 	int (*bootloader_load_sos)(struct psp_context *psp);
 	int (*ring_create)(struct psp_context *psp,
@@ -448,6 +450,8 @@ struct psp_context {
 	struct psp_bin_desc		ras_drv;
 	struct psp_bin_desc		ipkeymgr_drv;
 	struct psp_bin_desc		spdm_drv;
+	struct psp_bin_desc		iovm_drv;
+	bool				iovm_enabled;
 
 	/* tmr buffer */
 	struct amdgpu_bo		*tmr_bo;
@@ -458,6 +462,8 @@ struct psp_context {
 
 	/* toc firmware */
 	const struct firmware		*toc_fw;
+	/* iovm driver firmware (iOVM) */
+	const struct firmware		*iovm_drv_fw;
 
 	/* cap firmware */
 	const struct firmware		*cap_fw;
@@ -549,6 +555,9 @@ struct amdgpu_psp_funcs {
 #define psp_bootloader_load_ipkeymgr_drv(psp) \
 		((psp)->funcs->bootloader_load_ipkeymgr_drv ? \
 		 (psp)->funcs->bootloader_load_ipkeymgr_drv((psp)) : 0)
+#define psp_bootloader_load_iovm_drv(psp) \
+		((psp)->funcs->bootloader_load_iovm_drv ? \
+		 (psp)->funcs->bootloader_load_iovm_drv((psp)) : 0)
 #define psp_bootloader_load_spdm_drv(psp) \
 		((psp)->funcs->bootloader_load_spdm_drv ? \
 		 (psp)->funcs->bootloader_load_spdm_drv((psp)) : 0)
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c
index 3989360de882..ea829284b04f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c
@@ -813,6 +813,7 @@ FW_VERSION_ATTR(sos_fw_version, 0444, psp.sos.fw_version);
 FW_VERSION_ATTR(asd_fw_version, 0444, psp.asd_context.bin_desc.fw_version);
 FW_VERSION_ATTR(ta_ras_fw_version, 0444, psp.ras_context.context.bin_desc.fw_version);
 FW_VERSION_ATTR(ta_xgmi_fw_version, 0444, psp.xgmi_context.context.bin_desc.fw_version);
+FW_VERSION_ATTR(iovm_drv_fw_version, 0444, psp.iovm_drv.fw_version);
 FW_VERSION_ATTR(smc_fw_version, 0444, pm.fw_version);
 FW_VERSION_ATTR(mp5_fw_version, 0444, pm.mp5_fw_version);
 FW_VERSION_ATTR(sdma_fw_version, 0444, sdma.instance[0].fw_version);
@@ -833,6 +834,7 @@ static struct attribute *fw_attrs[] = {
 	&dev_attr_mec_fw_version.attr, &dev_attr_mec2_fw_version.attr,
 	&dev_attr_sos_fw_version.attr, &dev_attr_asd_fw_version.attr,
 	&dev_attr_ta_ras_fw_version.attr, &dev_attr_ta_xgmi_fw_version.attr,
+	&dev_attr_iovm_drv_fw_version.attr,
 	&dev_attr_smc_fw_version.attr, &dev_attr_sdma_fw_version.attr,
 	&dev_attr_sdma2_fw_version.attr, &dev_attr_vcn_fw_version.attr,
 	&dev_attr_dmcu_fw_version.attr, &dev_attr_dmcub_fw_version.attr,
diff --git a/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c b/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c
index de2bcdc3a86e..9aa5d9e6bfdf 100644
--- a/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c
+++ b/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c
@@ -177,6 +177,12 @@ static int psp_v15_0_3_bootloader_load_ipkeymgr_drv(struct psp_context *psp)
 	return psp_v15_0_3_bootloader_load_component(psp,&psp->ipkeymgr_drv, PSP_BL__LOAD_IPKEYMGRDRV);
 }
 
+static int psp_v15_0_3_bootloader_load_iovm_drv(struct psp_context *psp)
+{
+	return psp_v15_0_3_bootloader_load_component(psp, &psp->iovm_drv,
+						      PSP_BL__LOAD_IOVMDRV);
+}
+
 static int psp_v15_0_3_bootloader_load_sos(struct psp_context *psp)
 {
 	int ret;
@@ -852,6 +858,7 @@ static const struct psp_funcs psp_v15_0_3_funcs = {
 	.bootloader_load_dbg_drv = psp_v15_0_3_bootloader_load_dbg_drv,
 	.bootloader_load_ras_drv = psp_v15_0_3_bootloader_load_ras_drv,
 	.bootloader_load_ipkeymgr_drv = psp_v15_0_3_bootloader_load_ipkeymgr_drv,
+	.bootloader_load_iovm_drv = psp_v15_0_3_bootloader_load_iovm_drv,
 	.bootloader_load_sos = psp_v15_0_3_bootloader_load_sos,
 	.ring_create = psp_v15_0_3_ring_create,
 	.ring_stop = psp_v15_0_3_ring_stop,
-- 
2.34.1

