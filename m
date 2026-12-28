Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF3D606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wUIBzs7z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B8BC310EA87;
	Mon, 28 Dec 2026 02:53:46 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012018.outbound.protection.outlook.com
 [40.107.200.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 90BE210EA87
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:53:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AnwtClNKsgzEbVAq6HNt63twna6DOUOo3NqJ0D3dFPtC4PrM6XDibSIhZKxWuzSBizVHt/nykME7iQhH1eEMVwCkPOEnXMkZcrHgV6mfEc7gf3mtJrho5hUAPvb1s21pYDJfLREcTkGw3UsAuU8wfBYrcVLkir04GBaOelVyzkTFoVTUMfF08SL31DwETMRoK5dFQUSN4tqmwtrL+oaDIPs9tV5VzOLQFDg7xGhhqdYH2K2YWjcILndjbkCLqY3m8GxbB38Hqz4LAXt8M3KJx6v3X+L04YdzJzIHVJjuPxE5s6529WNnzuu8nF25cynwMruf0WfaG7r7a5wvlCErwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iHKLU/2StzVRjoz6NHEQpgswZUPiESp1TyNxN8+8cLY=;
 b=UePbaxy/8/lJb9Gjkbwdb9UwrbIeGXbysOXzPghJJabUMZhEyvicUyGakRD6zE1O4+ECVSzQx3UXxehi7pFg6L3PIt4v/Wuqk7Csb1woaihUHYcM+Ea/q7cUDGb+nHMePxdKVB/f0ztDj10JZiakbXkPQS+fyAGo18zZxZOeAe4ZnPd405Mf3HcgY+DbGwpoBhF48R5AG8Dw2U4vGhNZi1lQ7ne0+kQsC3jQ3oKlyhr79KeUVGo5EwYBMGV2xR2UxbynCTJeoQAUqERnU2HEcZyC2MjkNfq2kzGKhjX0gQAEYWSGGPfebkHPH6uIxenN6t+AR9ovd/JMgb62k48O5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iHKLU/2StzVRjoz6NHEQpgswZUPiESp1TyNxN8+8cLY=;
 b=wUIBzs7z4K9K8pJA1Xq89e94+46AiYdeyXCJusLMD7G/Kokc6T5yWfwuvqyKCzPp94mcR4MWoGtdwBZK4pzZmpNlL9pFHlH0iOIRFgdupHKHvgjgK1+rgbZ+bz+c518nMH48auDY6IY5hEXYgcVMlyhSpsJ3LkqFeDZrYoWj7r0=
Received: from SJ0PR05CA0044.namprd05.prod.outlook.com (2603:10b6:a03:33f::19)
 by CH8PR12MB735095.namprd12.prod.outlook.com (2603:10b6:610:32c::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:53:35 +0000
Received: from MW3PEPF00001653.namprd21.prod.outlook.com
 (2603:10b6:a03:33f:cafe::30) by SJ0PR05CA0044.outlook.office365.com
 (2603:10b6:a03:33f::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.6 via Frontend
 Transport; Mon, 28 Dec 2026 02:53:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001653.mail.protection.outlook.com (10.167.249.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:53:35 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:53:31 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 07/38] drm/amd/ras: use soc v1_0 CPER section layout on ACA v5
Date: Mon, 28 Dec 2026 10:51:05 +0800
Message-ID: <20261228025136.2488454-7-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001653:EE_|CH8PR12MB735095:EE_
X-MS-Office365-Filtering-Correlation-Id: 084737fa-ba6a-47a8-32ed-08df648dc41d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|261223233116899003|376014|36860700016|1800799024|11063799006|56012099006|6133799003|22082099003|18002099003|261021135927099003|261021133027099003|261021123027099003|261028144727099003|261102123227099003|261022115727099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261021121427099003|261022113327099003|261022105027099003|261022075727099003|261009223027099003|261021130227099003|10067099003;
X-Microsoft-Antispam-Message-Info: SOEpsNo3dMY2wXByMCFeMsH/txYhoDxmT0svvuOxV5vpC8m/8y4XVhK3p7Bv+6TPqG8dkB/HlMPxlZeG4ERCieZOQoxkyIK+DPLinWCpyUCMPmmk0xV4L++B2nrnRCSD+SJJS6tmVT1rZ3r+9nXJ77P/ZA9EdGhtYxssT05lVZQO2HWq6BQVq1bNPgilxOUbgZM9CJt/65h+ee2VwB6sq/SiTquUssh2boMJs+SZma9KY2+vLW/NDqiBMRtj2E2t34c6fUVfujYO2R9Iks7u/gTOyIKbrimn9FIx5XVj0GAIZdxBLHdaPQYdJ4CvA7lgYnzmJ393l1kvXEjiK9lNuTRx3GBY/jyJEsSb335GGvoNDgfBOOiAcJgm7q8Gte6Q2nUq+s1bk4GwOc2xsPvv7idURnL392AQIQlBKcKgcN3COeO/Gqv88wG0y+yPH6Xc1L/Gzp+BcILk2otLoCEVIwxBzitJLdRJpfJZ4AKPolb872VW9MQa+orZwK656yZZmDJSwcuYBFgcnAh4fnYkm3yNgqfD7DLb9knXYcrWu4qgbmdVmuLEcpscBhDWxTRcTr7T+3vVYQWca/l+mp66jQ9HR9UBBeXJTo7mm6jPCzBMiRNpuXhPqTlSBiq8ZJt24nYGH1RaTfD+o60BQkcWpB3a6QtqJYExyoqVaeK0kYCqqUJ9fzSWoCRIHlRb7rA7yZkkyNDq16w6NqyHUN8pbw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(261223233116899003)(376014)(36860700016)(1800799024)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261021135927099003)(261021133027099003)(261021123027099003)(261028144727099003)(261102123227099003)(261022115727099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261021121427099003)(261022113327099003)(261022105027099003)(261022075727099003)(261009223027099003)(261021130227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /iQPbG6MzeGclAjHNuc2BuERVN84Hreo/zwtNI2cNaRmvurjmpXJWi/ihjBQ2RL4drVpRYvnKxiN/iANiDCWN6GVzItILcHm2yuvTiDGJ6mAkdbnMfAUoqn5QlgmXO41+vosc6o3w5JbJfUVjFcznq6cgsQvetPDVhdeux00ThC/vEjiU29e7Ot+jpqZqWxjJEbe8C0/TnZC0sFz7fzjbMXq2zxurjwoFytbt3rtC+WPM/VTbs2r020B/vtW1eWd52tOXDbkKulP3uvvs6Qu13JCpErHt9hFGivat1wE6RItvxxQzCovUr5DMOCvrH/x00DQrqqCwO/SD6F1IvvNKAyhudF+Dw6eo27kw6H1/V0f675sSItgp6u2bT9jwXJ0DGiL2w/32887RarIS9jQwlga+nMtqOvYZ+AjZ9xDn/CdOy8AQzXAbmZAv+GhDVRv
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:53:35.2586 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 084737fa-ba6a-47a8-32ed-08df648dc41d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001653.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB735095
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

Fill GPU CPER sections on ACA v5 with the contiguous MCA register block
starting at MCA_STATUS, report the MS check info derived from MCA_STATUS,
and encode PCIe_DEVID as ASCII hex with its valid bit. Fatal, runtime,
RMA and boot sections share this layout. Other ACA versions keep their
existing sections.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Acked-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_cper.c      | 24 ++++--
 drivers/gpu/drm/amd/ras/core/ras_cper.h      |  2 +
 drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c | 82 ++++++++++++++++++++
 drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.h | 20 +++++
 4 files changed, 120 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper.c b/drivers/gpu/drm/amd/ras/core/ras_cper.c
index e6ed02ce842d..8c73128fdce2 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper.c
@@ -245,15 +245,11 @@ static int fill_section_boot(struct ras_core_context *ras_core, void *section,
 	return 0;
 }
 
-static void fill_processor_error_info(struct cper_processor_error_info *error_info,
-		u64 status)
+u64 ras_cper_ms_check_info(u64 status)
 {
 	u64 check_info = CPER_MS_CHECK_VALID_ERR_TYPE |
 		CPER_MS_CHECK_ERR_TYPE_INTERNAL;
 
-	error_info->error_type = PROC_ERR__MS_CHECK_TYPE;
-	error_info->valid_bits = CPER_PROC_INFO_VALID_CHECK_INFO;
-
 	if (status & CPER_MCA_STATUS_PCC)
 		check_info |= CPER_MS_CHECK_VALID_PCC | CPER_MS_CHECK_PCC;
 	if (status & CPER_MCA_STATUS_UNCORRECTED)
@@ -263,7 +259,15 @@ static void fill_processor_error_info(struct cper_processor_error_info *error_in
 		check_info |= CPER_MS_CHECK_VALID_OVERFLOW |
 			CPER_MS_CHECK_OVERFLOW;
 
-	error_info->check_info = check_info;
+	return check_info;
+}
+
+static void fill_processor_error_info(struct cper_processor_error_info *error_info,
+		u64 status)
+{
+	error_info->error_type = PROC_ERR__MS_CHECK_TYPE;
+	error_info->valid_bits = CPER_PROC_INFO_VALID_CHECK_INFO;
+	error_info->check_info = ras_cper_ms_check_info(status);
 }
 
 static int fill_section_processor(struct cper_section_processor *processor,
@@ -871,9 +875,13 @@ int ras_cper_sw_init(struct ras_core_context *ras_core)
 	mutex_init(&cper->profile_mutex);
 
 	for (i = 0; i < ARRAY_SIZE(ras_event_profile_maps); i++) {
+		struct ras_cper_profile profile = *ras_event_profile_maps[i].profile;
+
+		if (cper->ip_func && cper->ip_func->init_profile)
+			cper->ip_func->init_profile(&profile);
+
 		ret = ras_cper_register_profile(ras_core,
-				ras_event_profile_maps[i].event,
-				ras_event_profile_maps[i].profile);
+				ras_event_profile_maps[i].event, &profile);
 		if (ret) {
 			RAS_DEV_ERR(ras_core->dev,
 				"Failed to register %u profile. ret:%d\n",
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper.h b/drivers/gpu/drm/amd/ras/core/ras_cper.h
index 2a8eec656aab..a21713c14724 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper.h
@@ -416,6 +416,7 @@ struct ras_cper_ip_func {
 	void (*fill_fru_text)(char *fru_text, size_t len, u32 socket_id);
 	void (*set_latent_err)(struct cper_section_desc *descriptor, bool latent);
 	bool (*boot_notify_kept)(const struct ras_log_info *log);
+	void (*init_profile)(struct ras_cper_profile *profile);
 };
 
 struct ras_cper {
@@ -451,4 +452,5 @@ int ras_cper_register_profile(struct ras_core_context *ras_core,
 	enum ras_log_event event, struct ras_cper_profile *profile);
 int ras_cper_unregister_profile(struct ras_core_context *ras_core,
 	enum ras_log_event event);
+u64 ras_cper_ms_check_info(u64 status);
 #endif
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
index ddb30a086014..960cdff3b783 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
@@ -26,6 +26,11 @@
 
 #define CPER_V5_0_SEC_FLAG_LATENT_ERR	BIT(5)
 
+#define CPER_V5_0_VALID_PCIE_DEVID		BIT_ULL(14)
+#define CPER_V5_0_ERR_INFO_VALID_CHECK_INFO	BIT_ULL(0)
+#define CPER_V5_0_ERR_INFO_VALID_FRU_PN		BIT_ULL(5)
+#define CPER_V5_0_MS_CHECK_ERR_TYPE_UNCLASSIFIED	(1ULL << 16)
+
 static const struct ras_cper_guid processor_section_type =
 	PROC_ERR__SECTION_TYPE;
 
@@ -55,9 +60,86 @@ static bool cper_v5_0_boot_notify_kept(const struct ras_log_info *log)
 	return log->body.boot_err_ctx.reg_ctx_type == CPER_CTX_TYPE__BOOT;
 }
 
+static void cper_v5_0_fill_section_hdr(struct ras_core_context *ras_core,
+		struct cper_v5_0_section *section)
+{
+	struct device_system_info dev_info = {0};
+	char devid[5];
+
+	section->hdr.valid_bits = CPER_AMD_ERR_INFO_COUNT(1) |
+		CPER_AMD_CONTEXT_COUNT(1);
+	section->error_info.error_type = GPU__NONSTANDARD_ERROR;
+
+	if (ras_core_get_device_system_info(ras_core, &dev_info))
+		return;
+
+	snprintf(devid, sizeof(devid), "%04X", dev_info.device_id & 0xffff);
+	memcpy(&section->hdr.pcie_device_id, devid,
+	       sizeof(section->hdr.pcie_device_id));
+	section->hdr.valid_bits |= CPER_V5_0_VALID_PCIE_DEVID;
+
+	memcpy(section->error_info.fru_part_number, dev_info.fru_part_number,
+	       sizeof(section->error_info.fru_part_number));
+	if (dev_info.fru_part_number[0])
+		section->error_info.valid_bits |= CPER_V5_0_ERR_INFO_VALID_FRU_PN;
+}
+
+static int cper_v5_0_fill_section(struct ras_core_context *ras_core,
+		void *section, struct ras_log_info *log, enum ras_cper_severity sev)
+{
+	struct cper_v5_0_section *sec = section;
+	const u64 *regs = log->body.aca_reg.regs;
+
+	cper_v5_0_fill_section_hdr(ras_core, sec);
+	sec->error_info.valid_bits |= CPER_V5_0_ERR_INFO_VALID_CHECK_INFO;
+	if (sev == RAS_CPER_SEV_RMA)
+		sec->error_info.check_info = CPER_MS_CHECK_VALID_ERR_TYPE |
+			CPER_V5_0_MS_CHECK_ERR_TYPE_UNCLASSIFIED |
+			CPER_MS_CHECK_VALID_PCC | CPER_MS_CHECK_PCC;
+	else
+		sec->error_info.check_info =
+			ras_cper_ms_check_info(regs[ACA_REG_IDX__STATUS]);
+
+	sec->context.reg_ctx_type = CPER_CTX_TYPE__CRASH;
+	sec->context.reg_arr_size = sizeof(sec->context.reg_dump);
+	memcpy(sec->context.reg_dump, &regs[ACA_REG_IDX__STATUS],
+	       sizeof(sec->context.reg_dump));
+
+	return 0;
+}
+
+static int cper_v5_0_fill_boot_section(struct ras_core_context *ras_core,
+		void *section, struct ras_log_info *log, enum ras_cper_severity sev)
+{
+	struct cper_v5_0_section *sec = section;
+	const struct ras_boot_err_ctx *ctx = &log->body.boot_err_ctx;
+
+	cper_v5_0_fill_section_hdr(ras_core, sec);
+	if (ctx->reg_ctx_type == CPER_CTX_TYPE__CRASH &&
+	    ctx->reg_arr_size >= sizeof(u64)) {
+		sec->error_info.valid_bits |= CPER_V5_0_ERR_INFO_VALID_CHECK_INFO;
+		sec->error_info.check_info = ras_cper_ms_check_info(ctx->regs[0]);
+	}
+
+	sec->context.reg_ctx_type = ctx->reg_ctx_type;
+	sec->context.reg_arr_size = min_t(u16, ctx->reg_arr_size,
+					  sizeof(sec->context.reg_dump));
+	memcpy(sec->context.reg_dump, ctx->regs, sec->context.reg_arr_size);
+
+	return 0;
+}
+
+static void cper_v5_0_init_profile(struct ras_cper_profile *profile)
+{
+	profile->section_size = sizeof(struct cper_v5_0_section);
+	profile->fill_section = profile->cper_type == RAS_CPER_TYPE_BOOT ?
+		cper_v5_0_fill_boot_section : cper_v5_0_fill_section;
+}
+
 const struct ras_cper_ip_func ras_cper_func_v5_0 = {
 	.get_sec_rev_major = cper_v5_0_get_sec_rev_major,
 	.fill_fru_text = cper_v5_0_fill_fru_text,
 	.set_latent_err = cper_v5_0_set_latent_err,
 	.boot_notify_kept = cper_v5_0_boot_notify_kept,
+	.init_profile = cper_v5_0_init_profile,
 };
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.h b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.h
index 10574903d15a..5750447d844e 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.h
@@ -26,6 +26,26 @@
 #define __RAS_CPER_V5_0_H__
 #include "ras_cper.h"
 
+#define CPER_V5_0_REG_COUNT	(RAS_CPER_ACA_REG_COUNT - RAS_CPER_ACA_REG_STATUS)
+
+#pragma pack(push, 1)
+
+struct cper_v5_0_context {
+	u16 reg_ctx_type;
+	u16 reg_arr_size;
+	u32 msr_addr;
+	u64 mm_reg_addr;
+	u64 reg_dump[CPER_V5_0_REG_COUNT];
+};
+
+struct cper_v5_0_section {
+	struct crashdump_hdr hdr;
+	struct crashdump_error_info error_info;
+	struct cper_v5_0_context context;
+};
+
+#pragma pack(pop)
+
 extern const struct ras_cper_ip_func ras_cper_func_v5_0;
 
 #endif
-- 
2.43.0

