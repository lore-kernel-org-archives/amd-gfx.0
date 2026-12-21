Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C45B4606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SkUlmHLP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3AEE910E940;
	Mon, 21 Dec 2026 06:49:38 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011022.outbound.protection.outlook.com
 [40.93.194.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C3DA10E5E8
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:49:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MAPGrN1er8KIwT0rxkjpf6ZLS38p5UJK3Dmdh4lF6whZeabriMQ2bB4YpSJ40ZXvipRxd3l6rvutIRf+F1IP6ThZwHVBIxYjG1N2aezfSOtDNUKfV+yTqmGQ1Xzk+EiBQMOMzhlIz2rVlMyHmVde850pbsJ/zog+UsbxonzNOvOrGoGMYnaCY/ej754A5ReH8I8oTekWKsQwBvsievH1KHAuQuT424Yd1JXhLuCga3Ctq1Y65tRrkJMo+3KmKr0bDs++38XTEThV7qtRcSQb2uvJZcfDJMFkfbg8Z25Vu5u7LutbnlnVSLFKthkLrT18sIDgqy4IWJNPD0+nQWCk7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xIaPYS/Ud9XZWxScva9L6UsGOq23Rk2RF/38/pwgSG0=;
 b=EjZa1jPaLkofwsGylqagsuRP/pWNpQAsimiHRGQVv++dkFimlLAlRZaBMErS6oxAKGjO011EBQGnv0vu0/pHUzb1HNojQDU525mc293z3DZNn+YH7HE67srihkEIAER/HZMbRbt10C0f9k7tk3c2HsWj9wQrmR5eGgD0r/HCx11eHkPLB1rJQrcmXAPfC8UmRD0M6y+5AA3IckkyYhCtI30Pkn11vcmhrWCRJ/34Vto/SwrD945bsaRSfLwIJEmlEp6Jx0WYkX6b2Rz1xxk1kjzN5Bmt9gSazw/0XElSq8yQsIn+YnM6ZnYHJT5iakCFLkz4DDmly9yVJzETczf/9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xIaPYS/Ud9XZWxScva9L6UsGOq23Rk2RF/38/pwgSG0=;
 b=SkUlmHLPE+8IRYYiLMsmV0j74fSj/2Pl9k9ghLLyt8cdQL7IatLuDYK/rsrPdONxORwBg2dOu34Gqqfk8sRwJJ04/bMVo4tRAWEwvuOxHiZ3zwhtoVCp7LK8h7c9/IVNtB6TXrp4O0feK0GhI5C/+gelUmyEn1i2WjZksqkDR5w=
Received: from DM6PR10CA0018.namprd10.prod.outlook.com (2603:10b6:5:60::47) by
 CY0PR12MB388677.namprd12.prod.outlook.com (2603:10b6:930:132::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 06:49:27 +0000
Received: from DS2PEPF0000710A.namprd05.prod.outlook.com
 (2603:10b6:5:60:cafe::17) by DM6PR10CA0018.outlook.office365.com
 (2603:10b6:5:60::47) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 06:49:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF0000710A.mail.protection.outlook.com (10.167.23.73) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:49:27 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:49:24 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>, Xiang Liu <xiang.liu@amd.com>
Subject: [PATCH 19/30] drm/amd/ras: Populate CPU CPER platform and FRU data
Date: Mon, 21 Dec 2026 14:47:51 +0800
Message-ID: <20261221064803.1501415-19-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221064803.1501415-1-YiPeng.Chai@amd.com>
References: <20261221064803.1501415-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF0000710A:EE_|CY0PR12MB388677:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b8e08a9-f1fd-46ab-8bf9-08df5f2e8e5c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|10067099003|6133799003|261028144727099003|261026140227099003|261026121527099003|261026130827099003|261026135527099003|261022115727099003|261022105027099003|261022075727099003|261022113327099003|261021135927099003|261009223027099003|261021133027099003|261021130227099003|261021121427099003|261021123027099003|261102123227099003|56012099006|5023799004|11063799006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: LsE0On4GuLQN6YmwVtL+OGeH1xHOE1ufrN/DeWvzg1kjvOZo1n+S/ydmCmMbyC9kV6QvarF/uwH6w78JuocRTNOXC/ICfHxaBtwYuZuNE32BSaKGLI71yQhV1ETaV0+vpm7QDpX2E6tFG/wFX0HCp7GRPUOtY+iyVayDUCbpk+mKTfCMABMrxgzctFJcAmHDh+WEvQmA3nU+ePdmr/Mi2Nnf93rk7vssuza5/3ZMasbzTuVeB1Bf4Q+3dd2W3I2mkGqMnj19VIPtpu4m11H/B/VaJ+i/3kaFodpePLw+XSjILLv9t/A+oIQdRMa8K4oCP5BHq01QJHZgpaIZ07xPG6JB655ARPSp0jopxN1aSdxpRz/AdmPH69x7+HmTae5kCIbTDqHoevZJJSaJ4ImlytZHsudmLn8cWWAbV1bAFgNcEVCWh0AxUY2X2L6MHB4makdd8GJvxjhV2rUHIaKXH+kiCIOuABLy00L5Li41zpSh09VNrzcRjJguJBKRiHTgyP4ruDRgTF78F346HebAeClUSv8JCHbmmRbbZ4HzzZVlBxettBmqmhje57tjHSO7eCqhHcx9orNNFqmviOPQMDvU5IplU+XXU47/LUyl4vTDmMqeBVs/7292VGe8MWphaOzj8FoXHTkZjXOfabr9q2CA0FQTPDOb/dd4VwT9euwFlS8ME/zedT6VqRe1pcBlGTh0I1T5OmVh52BDNx2psQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(10067099003)(6133799003)(261028144727099003)(261026140227099003)(261026121527099003)(261026130827099003)(261026135527099003)(261022115727099003)(261022105027099003)(261022075727099003)(261022113327099003)(261021135927099003)(261009223027099003)(261021133027099003)(261021130227099003)(261021121427099003)(261021123027099003)(261102123227099003)(56012099006)(5023799004)(11063799006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wPcju9E/ywB+amkiQoW0sYTe6EPgjf9Y8eYozVtptJ5feKn0GWH/GqErvcrLaZCiDG7xHlD8+Fm6gg5/xHsnqDgsmF5aXBS3XWZwjYuRLJ7sOMUIjqnL9sHEuyMt+0/rLHrX9d+ZzE+++QCVqIuKmXejJtGv8TvUh0HNR1NmUzM39IamkAR5ixg/goZk4yY/oDKWSSDJVIo6vEzt09sqKx5KN+PHA+jpmOufLaePb83gXmohtRxvmYd5bXJCpS8P0jA8y4jfcJ0kVnSkTPHCCoW5E0RwbvpArjhcj3kni0Wumzm77B7LPidchz6YTO7SOc7dma9NX/ICVXh7pvdq4DM1u9BAFb/NKIzlikVyZVJbaz1Dg3TEmNeJKMIB7PeLkuFCguyF2pasa1R17WVPGBZyyCWHDdH8N8wb1rqz9wxlJ741qLtIa/wEUoHWy52K
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:49:27.0649 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b8e08a9-f1fd-46ab-8bf9-08df5f2e8e5c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF0000710A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY0PR12MB388677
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xiang Liu <xiang.liu@amd.com>

Carry FRU text from MCE and BERT into CPU CPER records and use the
SMBIOS UUID for the platform ID. Set ACA 5.0 section revisions and
serialize the complete processor register context.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/ras/core/aca.h            |  2 +
 drivers/gpu/drm/amd/ras/core/log_ring.h       |  4 ++
 drivers/gpu/drm/amd/ras/core/ras.h            |  2 +
 drivers/gpu/drm/amd/ras/core/ras_bert.c       |  4 ++
 drivers/gpu/drm/amd/ras/core/ras_cper.c       | 58 ++++++++++++++-----
 drivers/gpu/drm/amd/ras/core/ras_cper.h       |  4 +-
 drivers/gpu/drm/amd/ras/core/ras_mce.c        |  2 +
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c  | 24 ++++++++
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c  |  9 +++
 9 files changed, 94 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/aca.h b/drivers/gpu/drm/amd/ras/core/aca.h
index 18ea2b6af451..f681f792024f 100644
--- a/drivers/gpu/drm/amd/ras/core/aca.h
+++ b/drivers/gpu/drm/amd/ras/core/aca.h
@@ -57,6 +57,8 @@ struct aca_bank_reg {
 	u32 apic_id;
 	u32 bank;
 	u64 seq_no;
+	u8 mce_fru_text[16];
+	bool mce_fru_text_valid;
 	u64 regs[ACA_REG_MAX_COUNT];
 };
 
diff --git a/drivers/gpu/drm/amd/ras/core/log_ring.h b/drivers/gpu/drm/amd/ras/core/log_ring.h
index 2d8e40c97106..3f93df94664a 100644
--- a/drivers/gpu/drm/amd/ras/core/log_ring.h
+++ b/drivers/gpu/drm/amd/ras/core/log_ring.h
@@ -53,10 +53,13 @@ struct ras_cpu_mce {
 	u32 apic_id;
 	u16 bank;
 	u16 reserved;
+	u8 fru_text[16];
+	bool fru_text_valid;
 };
 
 #define RAS_CPER_BOOT_RAW_DATA_SIZE	80
 #define RAS_BOOT_CTX_VALID_APIC_ID	BIT(0)
+#define RAS_BOOT_CTX_VALID_FRU_TEXT	BIT(1)
 
 struct ras_boot_err_ctx {
 	u8 section_type[16];
@@ -68,6 +71,7 @@ struct ras_boot_err_ctx {
 	u16 flags;
 	u64 apic_id;
 	u64 mm_reg_addr;
+	u8 fru_text[20];
 	union {
 		u64 regs[CPER_OAM_MAX_COUNT];
 		u8 raw_data[RAS_CPER_BOOT_RAW_DATA_SIZE];
diff --git a/drivers/gpu/drm/amd/ras/core/ras.h b/drivers/gpu/drm/amd/ras/core/ras.h
index d006d7f55910..d62637465141 100644
--- a/drivers/gpu/drm/amd/ras/core/ras.h
+++ b/drivers/gpu/drm/amd/ras/core/ras.h
@@ -256,6 +256,8 @@ struct device_system_info {
 	uint32_t vendor_id;
 	uint32_t socket_id;
 	uint64_t unique_id;
+	u8 smbios_uuid[16];
+	bool smbios_uuid_valid;
 };
 
 enum gpu_mem_type {
diff --git a/drivers/gpu/drm/amd/ras/core/ras_bert.c b/drivers/gpu/drm/amd/ras/core/ras_bert.c
index cc4140bb9761..fe009fd00de2 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_bert.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_bert.c
@@ -281,6 +281,10 @@ static void ras_bert_log_processor_section(struct ras_core_context *ras_core,
 	ctx.apic_id = proc->lapic_id;
 	if (proc->validation_bits & CPER_PROC_VALID_APIC_ID)
 		ctx.flags |= RAS_BOOT_CTX_VALID_APIC_ID;
+	if (gdata->validation_bits & RAS_BERT_VALID_FRU_STRING) {
+		ctx.flags |= RAS_BOOT_CTX_VALID_FRU_TEXT;
+		memcpy(ctx.fru_text, gdata->fru_text, sizeof(ctx.fru_text));
+	}
 	ctx.reg_ctx_type = ctx_info->reg_ctx_type;
 	ctx.msr_addr = ctx_info->msr_addr;
 	ctx.mm_reg_addr = ctx_info->mm_reg_addr;
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper.c b/drivers/gpu/drm/amd/ras/core/ras_cper.c
index c8506f695d60..4ab2668ddae1 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper.c
@@ -90,9 +90,15 @@ static int fill_section_descriptor(struct ras_core_context *ras_core,
 		struct ras_cper_guid sec_type, uint32_t sec_offset, uint32_t sec_len)
 {
 	struct device_system_info dev_info = {0};
+	u32 aca_ip_version = 0;
 
 	descriptor->revision_minor		= CPER_SEC__MINOR_REV_1;
 	descriptor->revision_major		= CPER_SEC__MAJOR_REV_22;
+	if (!ras_core_get_ip_version(ras_core, RAS_UNIT_ID_ACA, &aca_ip_version) &&
+	    aca_ip_version == IP_VERSION(5, 0, 0))
+		descriptor->revision_major =
+			!memcmp(sec_type.b, processor_section_type.b, sizeof(sec_type)) ?
+			CPER_SEC__MAJOR_REV_31 : CPER_SEC__MAJOR_REV_32;
 	descriptor->sec_offset		= sec_offset;
 	descriptor->sec_length		= sec_len;
 	descriptor->valid_bits.fru_text = 1;
@@ -214,7 +220,6 @@ static int fill_section_processor(struct cper_section_processor *processor,
 {
 	const struct ras_cpu_mce *mce = &log->body.cpu_mce;
 	u64 status = mce->regs[RAS_CPER_ACA_REG_STATUS];
-	u64 *reg_dump = processor->context.reg_dump;
 
 	processor->processor.valid_bits = CPER_PROC_VALID_APIC_ID |
 		CPER_PROC_ERR_INFO_COUNT(1) | CPER_PROC_CONTEXT_COUNT(1);
@@ -222,18 +227,9 @@ static int fill_section_processor(struct cper_section_processor *processor,
 	fill_processor_error_info(&processor->error_info, status);
 	processor->context.reg_ctx_type = CPER_CTX_TYPE__CRASH;
 	processor->context.reg_arr_size = sizeof(processor->context.reg_dump);
-	processor->context.msr_addr = CPER_SMCA_MC0_STATUS_MSR +
+	processor->context.msr_addr = CPER_SMCA_MC0_CTL_MSR +
 		(mce->bank * CPER_SMCA_BANK_STRIDE);
-	/* The IA processor register array starts at MCA_STATUS. */
-	reg_dump[0] = mce->regs[ACA_REG_IDX__STATUS];
-	reg_dump[1] = mce->regs[ACA_REG_IDX__ADDR];
-	reg_dump[2] = mce->regs[ACA_REG_IDX__MISC0];
-	reg_dump[3] = mce->regs[ACA_REG_IDX__CONFG];
-	reg_dump[4] = mce->regs[ACA_REG_IDX__IPID];
-	reg_dump[5] = mce->regs[ACA_REG_IDX__SYND];
-	reg_dump[7] = mce->regs[ACA_REG_IDX__DESTAT];
-	reg_dump[8] = mce->regs[ACA_REG_IDX__DEADDR];
-	reg_dump[9] = mce->regs[ACA_REG_IDX__CTL_MASK];
+	memcpy(processor->context.reg_dump, mce->regs, sizeof(mce->regs));
 
 	return 0;
 }
@@ -374,9 +370,12 @@ static int cper_build_multiple_records(struct ras_core_context *ras_core,
 static int cper_generate_boot_processor_records(struct ras_core_context *ras_core,
 		u8 *buffer, struct ras_log_info *batch_logs, u32 nr_batch_logs)
 {
+	struct device_system_info dev_info = {0};
 	u32 offset = 0;
 	u32 i;
 
+	ras_core_get_device_system_info(ras_core, &dev_info);
+
 	for (i = 0; i < nr_batch_logs; i++) {
 		const struct ras_boot_err_ctx *ctx = &batch_logs[i].body.boot_err_ctx;
 		struct ras_cper_processor_record record = { 0 };
@@ -389,12 +388,25 @@ static int cper_generate_boot_processor_records(struct ras_core_context *ras_cor
 
 		fill_section_hdr(ras_core, &record.hdr, BOOT__TYPE, sev,
 				 &batch_logs[i]);
+		record.hdr.valid_bits.platform_id = dev_info.smbios_uuid_valid;
+		memset(record.hdr.platform_id, 0, sizeof(record.hdr.platform_id));
+		if (dev_info.smbios_uuid_valid)
+			memcpy(record.hdr.platform_id, dev_info.smbios_uuid,
+			       sizeof(dev_info.smbios_uuid));
 		record.hdr.record_length = record_size;
 		record.hdr.sec_cnt = 1;
 		fill_section_descriptor(ras_core, &record.descriptor, sev,
 				PROC_ERR__SECTION_TYPE,
 				offsetof(struct ras_cper_processor_record, processor),
 				section_size);
+		if (ctx->flags & RAS_BOOT_CTX_VALID_FRU_TEXT) {
+			memcpy(record.descriptor.fru_text, ctx->fru_text,
+			       sizeof(ctx->fru_text));
+		} else {
+			record.descriptor.valid_bits.fru_text = 0;
+			memset(record.descriptor.fru_text, 0,
+			       sizeof(record.descriptor.fru_text));
+		}
 		fill_section_boot_processor(&record.processor, &batch_logs[i]);
 		memcpy(buffer + offset, &record, record_size);
 		offset += record_size;
@@ -406,8 +418,14 @@ static int cper_generate_boot_processor_records(struct ras_core_context *ras_cor
 static int cper_generate_runtime_processor_records(struct ras_core_context *ras_core,
 		u8 *buffer, struct ras_log_info *batch_logs, u32 nr_batch_logs)
 {
+	struct device_system_info dev_info = {0};
+	int ret;
 	u32 i;
 
+	ret = ras_core_get_device_system_info(ras_core, &dev_info);
+	if (ret)
+		RAS_DEV_ERR(ras_core->dev, "CPU CPER system info unavailable: %d\n", ret);
+
 	for (i = 0; i < nr_batch_logs; i++) {
 		struct ras_cper_processor_record record = { 0 };
 		u64 status = batch_logs[i].body.cpu_mce.regs[ACA_REG_IDX__STATUS];
@@ -424,6 +442,11 @@ static int cper_generate_runtime_processor_records(struct ras_core_context *ras_
 
 		fill_section_hdr(ras_core, &record.hdr, CPER_NOTIFY__MCE, sev,
 				 &batch_logs[i]);
+		record.hdr.valid_bits.platform_id = dev_info.smbios_uuid_valid;
+		memset(record.hdr.platform_id, 0, sizeof(record.hdr.platform_id));
+		if (dev_info.smbios_uuid_valid)
+			memcpy(record.hdr.platform_id, dev_info.smbios_uuid,
+			       sizeof(dev_info.smbios_uuid));
 		record.hdr.revision = CPER_HDR__REV_AMD_CPU;
 		record.hdr.record_length = sizeof(record);
 		record.hdr.sec_cnt = 1;
@@ -431,10 +454,17 @@ static int cper_generate_runtime_processor_records(struct ras_core_context *ras_
 				PROC_ERR__SECTION_TYPE,
 				offsetof(struct ras_cper_processor_record, processor),
 				RAS_PROC_SEC_LEN);
+		if (batch_logs[i].body.cpu_mce.fru_text_valid) {
+			memcpy(record.descriptor.fru_text,
+			       batch_logs[i].body.cpu_mce.fru_text,
+			       sizeof(batch_logs[i].body.cpu_mce.fru_text));
+		} else {
+			record.descriptor.valid_bits.fru_text = 0;
+			memset(record.descriptor.fru_text, 0,
+			       sizeof(record.descriptor.fru_text));
+		}
 		record.descriptor.flag_bits.latent_err =
 			!!(status & CPER_MCA_STATUS_DEFERRED);
-		record.descriptor.revision_minor = CPER_SEC__REV_AMD_CPU & 0xff;
-		record.descriptor.revision_major = CPER_SEC__REV_AMD_CPU >> 8;
 		fill_section_processor(&record.processor, &batch_logs[i]);
 		memcpy(buffer + (i * sizeof(record)), &record, sizeof(record));
 	}
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper.h b/drivers/gpu/drm/amd/ras/core/ras_cper.h
index 58d2955ec08d..0b8ae6f42050 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper.h
@@ -41,7 +41,8 @@ struct ras_cper_guid {
 #define CPER_HDR__REV_AMD_CPU    (0x101)
 #define CPER_SEC__MINOR_REV_1    (0x01)
 #define CPER_SEC__MAJOR_REV_22   (0x22)
-#define CPER_SEC__REV_AMD_CPU    (0x0100)
+#define CPER_SEC__MAJOR_REV_31   (0x31)
+#define CPER_SEC__MAJOR_REV_32   (0x32)
 #define CPER_OAM_MAX_COUNT      (8)
 
 #define CPER_CTX_TYPE__CRASH     (1)
@@ -105,6 +106,7 @@ struct ras_cper_guid {
 #define CPER_MCA_STATUS_PCC		BIT_ULL(57)
 #define CPER_MCA_STATUS_DEFERRED	BIT_ULL(44)
 
+#define CPER_SMCA_MC0_CTL_MSR		(0xc0002000U)
 #define CPER_SMCA_MC0_STATUS_MSR	(0xc0002001U)
 #define CPER_SMCA_BANK_STRIDE		(0x10U)
 
diff --git a/drivers/gpu/drm/amd/ras/core/ras_mce.c b/drivers/gpu/drm/amd/ras/core/ras_mce.c
index 71281917b132..2b9b2c799e41 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_mce.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_mce.c
@@ -84,6 +84,8 @@ static int ras_mce_log_cpu_bank(struct ras_core_context *ras_core,
 	};
 
 	memcpy(cpu_mce.regs, aca_bank->regs, sizeof(cpu_mce.regs));
+	memcpy(cpu_mce.fru_text, aca_bank->mce_fru_text, sizeof(cpu_mce.fru_text));
+	cpu_mce.fru_text_valid = aca_bank->mce_fru_text_valid;
 	ras_log_ring_add_log_event(ras_core,
 		RAS_LOG_EVENT_CPU_RAS, &cpu_mce, sizeof(cpu_mce), NULL);
 
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
index c9674574c748..555685ba1d03 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
@@ -169,6 +169,30 @@ static void __fill_mce_to_aca_bank(struct amdgpu_device *adev,
 	aca_bank->regs[ACA_REG_IDX__MISC0] = m->misc;
 	aca_bank->regs[ACA_REG_IDX__IPID] = m->ipid;
 	aca_bank->regs[ACA_REG_IDX__SYND] = m->synd;
+	if (bank_type == MCE_BANK_TYPE_CPU) {
+		struct mce_hw_err *err;
+		u32 ctl_lo, ctl_hi;
+		u32 config_lo, config_hi;
+
+		if (!rdmsr_safe_on_cpu(m->extcpu, MSR_AMD64_SMCA_MCx_CTL(m->bank),
+				&ctl_lo, &ctl_hi))
+			aca_bank->regs[ACA_REG_IDX__CTL] =
+				(u64)ctl_hi << 32 | ctl_lo;
+		if (!rdmsr_safe_on_cpu(m->extcpu, MSR_AMD64_SMCA_MCx_CONFIG(m->bank),
+				&config_lo, &config_hi)) {
+			aca_bank->regs[ACA_REG_IDX__CONFG] =
+				(u64)config_hi << 32 | config_lo;
+			if ((m->status & MCI_STATUS_SYNDV) &&
+			    (config_lo & MCI_CONFIG_FRUTEXT)) {
+				err = to_mce_hw_err(m);
+				memcpy(aca_bank->mce_fru_text,
+				       &err->vendor.amd.synd1, 8);
+				memcpy(aca_bank->mce_fru_text + 8,
+				       &err->vendor.amd.synd2, 8);
+				aca_bank->mce_fru_text_valid = true;
+			}
+		}
+	}
 }
 
 static int amdgpu_ras_mce_notifier_v1(struct amdgpu_device *adev,
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
index f9c5cbd1d595..a94d68d78a21 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
@@ -21,6 +21,8 @@
  * OTHER DEALINGS IN THE SOFTWARE.
  *
  */
+#include <linux/dmi.h>
+#include <linux/uuid.h>
 #include "ras_sys.h"
 #include "amdgpu_ras_mgr.h"
 #include "amdgpu_ras.h"
@@ -219,6 +221,8 @@ static int amdgpu_ras_sys_get_device_system_info(struct ras_core_context *ras_co
 			struct device_system_info *dev_info)
 {
 	struct amdgpu_device *adev = (struct amdgpu_device *)ras_core->dev;
+	const char *uuid;
+	guid_t smbios_uuid;
 
 	if (!adev->smuio.funcs || !adev->smuio.funcs->get_socket_id)
 		return -ENOENT;
@@ -227,6 +231,11 @@ static int amdgpu_ras_sys_get_device_system_info(struct ras_core_context *ras_co
 	dev_info->vendor_id = adev->pdev->vendor;
 	dev_info->socket_id = adev->smuio.funcs->get_socket_id(adev);
 	dev_info->unique_id = adev->unique_id;
+	uuid = dmi_get_system_info(DMI_PRODUCT_UUID);
+	dev_info->smbios_uuid_valid = uuid && !guid_parse(uuid, &smbios_uuid);
+	memset(dev_info->smbios_uuid, 0, sizeof(dev_info->smbios_uuid));
+	if (dev_info->smbios_uuid_valid)
+		memcpy(dev_info->smbios_uuid, &smbios_uuid, sizeof(smbios_uuid));
 
 	return 0;
 }
-- 
2.43.0

