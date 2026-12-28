Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219FD606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1EGEYH7U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9AD9210EADD;
	Mon, 28 Dec 2026 02:54:21 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012039.outbound.protection.outlook.com [52.101.43.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3CF0810ECD6
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:54:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QleKuW4VmGhM34cMwYd15QEzjxh41lsh0AoJsYQjdr8dNUljmvyYF6qHeWAW4HNWUlay6TKKvQwMBVqQRv6vPIcsJbCtK0xVZBmX+TJH4OulU4A77+htSJsbDoywsd3/ZS+dGyb9KtDmFl3dt8vijuuzfzVofvVLnwCbkRR78IWzgMdS2cE4DdKxZp+PDMVhTaz25xpmgXb3Y0gqiIFBFFIsOibsJCcd4pp1wj7DIQ5RmnBtcbPBHYvhV8YMFOSrI175KuS+jKIZXrvST+7tTmcTqnd+RyfRWAvsI++BJTIu1Jn/PUNuhNWV6gqf4ySyHnhSG4yRJRf2TdPKX1KNgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yj+/fs/C4PqDVIYgbi5QhhHo0BVz6pJtctm05Lda3+c=;
 b=f1ioEO+NkalQTD4lZy7GhDkRJXCW1GRY6FmjOBpcW2+B15nitoDrj0aq40u15lw6GdDoBy17yVxY9dghDKsYUbm2CfkdFI+BHLM7P6VRvG70bclsKGaEzH6LYZMnJyyCzjZMgUY6GD7dZ/bV15rZXKO3IXQNgBgwcbLXPfUQWggBAXy8fKb0+HO2kw1n50i7QTitUhClV/n3QR4Y6veJF9/8mR0Mw4kxg56QMvGmp5uPNtxbF8dH8Lz8w6l/ZLVi9B7+iqyFKN14UnFyFEwydyGpitu1XC+c/v1n/4lAh9oLd7HiTe4ShdCgy6n4roCbeYfO9EsxybmBBedeQlC59w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yj+/fs/C4PqDVIYgbi5QhhHo0BVz6pJtctm05Lda3+c=;
 b=1EGEYH7U0cfswq7WVqtHtsh8kPnnrTt58WM1/eZsODcATksLHRPhCMuY3EymLoGbcV6IItIPFlmvdlQU+8xai2jEHD1EezfXn79+iF3CJFOu++Pl5fPF9SUku3SWG4iuC25TrXSIaIXUcayMj4Hr7YjpoZfdZVgp2jJWygK8wsk=
Received: from MW4PR04CA0105.namprd04.prod.outlook.com (2603:10b6:303:83::20)
 by SN7PR12MB8791.namprd12.prod.outlook.com (2603:10b6:806:32a::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:54:08 +0000
Received: from MW3PEPF00001656.namprd21.prod.outlook.com
 (2603:10b6:303:83:cafe::98) by MW4PR04CA0105.outlook.office365.com
 (2603:10b6:303:83::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:54:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001656.mail.protection.outlook.com (10.167.249.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:54:07 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:54:03 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 22/38] drm/amd/ras: lay out ACA v5 CPU CPER registers starting
 at CTL
Date: Mon, 28 Dec 2026 10:51:20 +0800
Message-ID: <20261228025136.2488454-22-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001656:EE_|SN7PR12MB8791:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c3d53aa-1844-481d-f2db-08df648dd78e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|36860700016|376014|261223233116899003|82310400026|22082099003|18002099003|10067099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261022115727099003|261028144727099003|261021135927099003|261021133027099003|261021130227099003|261021121427099003|261021123027099003|261022075727099003|261022113327099003|261022105027099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: G3g/3pjnt9HMyFbS//3P38JnkCB4q77dzMIm0K2TQ9hO3EjL0Bjs4zSqupAt6dVcDintyUt79oUvZ3oYy0Nj47iwFq9taixPAzyKxwZ6cS8zlaswH1SiVrd5mZ55YIfYKPpE0R9ISiiHpYiBWUw2X4Ji3g0h0SZO0uo4nXliYnNkfbuYk7PbR/0Y8/WWEYBifo/5/RhmmYBJZzr8XjJf673rplmUCaOZjlo1reKLqU1AsvWrV8CRupi3ZxUvKWi52nMKejyiwqhSUNpQCybo87+w34OSIZsbjcWPeU8Q3B+hQUCyhQNZ0kDzOjUu1dMEthR6l1YwnZr0KCkEqVhdLVeRpPf2poVPDRnaL5CD3/+tma/D6XDZUscehAaCOZIw79O64mf3sx9yCl+7ce1IrFnNmvh+VzjIkMapz+DiknLq0dWDdHiSF3ZOyHKKlOakZ2sXhRbBG/iUO7A6A7KPUp+s3A3pvwARoGmD265TPy2r1nBSIU+ziye03gshX+yP/2W1cT2NiOyJCCvJI/qBfg4v34Enj3Vba8tLzoDUxIb+t8oIa3NLuc9JgRQDQnpMNZTjh8e8Au0xAQENX5scqBWZ+YfC4zJ5A9HjrmwiigSDo/G71aLAGJm8x4LJ1lpNTD0+TpNMdF69w3KKttJmyEdgxEOjSTZkGhTZwfX6QY/L8atZI2GP7kOMXTY6PnjVZ+0jeZBF+m+r4uJ5KhdWpQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(36860700016)(376014)(261223233116899003)(82310400026)(22082099003)(18002099003)(10067099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261022115727099003)(261028144727099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022113327099003)(261022105027099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 0clvZXMQX0nrfyBpTxzfcilOq5Zazn08iGYZYcBorVvYsiRsTTMEGo+nGeDaN2LbRT1SN2DeIt8mliQnRapDeJofARhxcLuJzZY6lbISz8L7FcBHgy0s9dnmDhFn74qsSxRMy7itjBCjD1wDLbPk7TUbvQSdX1SaJGclqnam7+U5gzkXdZQJmIS/YehqIbOg+MqkV7i+XBSW7h0AcAGwK/PnOMx1vgtaKbE1O6SQ+FX8X2+tf7JCRLSFA5IYPVAGqr2exL+C/gfyTgqX0Fx7FUgEuQgXsvGT9FYS7gyxjmDwnaOY2Blx0/StHJEefz4DMuvQ9Fm/LvYde5Dh4vBzejxcjA2bvPGuP3qsVPe2zqKezP2+PPOs4FxaN6rliz8SHRVjP433RKVQA3UcAzsj73vgn+NuZZLx2QLiRsv6bLXI5T1F4bNCKBO6jhEyjZt+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:54:07.8714 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c3d53aa-1844-481d-f2db-08df648dd78e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001656.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8791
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

Fill the processor section register array of runtime and BERT CPU
records with the same 16-entry order as the ACA v5 GPU sections: CTL,
STATUS, ADDR, MISC0, CONFIG, IPID, SYND, DESTAT, DEADDR, MISC1, SYND1
and SYND2, with the remaining slots zeroed. ACA v1 CPER output is
unchanged.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Acked-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_cper.c      | 31 ++++++++++++++------
 drivers/gpu/drm/amd/ras/core/ras_cper.h      |  1 +
 drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c | 11 +++++--
 3 files changed, 31 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper.c b/drivers/gpu/drm/amd/ras/core/ras_cper.c
index 6b196d6604cf..1fe4caad9faf 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper.c
@@ -341,8 +341,19 @@ static void fill_processor_error_info(struct cper_processor_error_info *error_in
 	error_info->check_info = ras_cper_ms_check_info(status);
 }
 
-static int fill_section_processor(struct cper_section_processor *processor,
-		struct ras_log_info *log)
+static void cper_fill_proc_reg_dump(struct ras_core_context *ras_core,
+		u64 *reg_dump, const u64 *bank_regs)
+{
+	const struct ras_cper_ip_func *ip_func = ras_core->ras_cper.ip_func;
+
+	if (ip_func && ip_func->fill_proc_reg_dump)
+		ip_func->fill_proc_reg_dump(reg_dump, bank_regs);
+	else
+		memcpy(reg_dump, bank_regs, RAS_CPER_ACA_REG_COUNT * sizeof(u64));
+}
+
+static int fill_section_processor(struct ras_core_context *ras_core,
+		struct cper_section_processor *processor, struct ras_log_info *log)
 {
 	const struct ras_cpu_mce *mce = &log->body.cpu_mce;
 	u64 status = mce->regs[RAS_CPER_ACA_REG_STATUS];
@@ -360,7 +371,7 @@ static int fill_section_processor(struct cper_section_processor *processor,
 	processor->context.reg_arr_size = sizeof(processor->context.reg_dump);
 	processor->context.msr_addr = CPER_SMCA_MC0_CTL_MSR +
 		(mce->bank * CPER_SMCA_BANK_STRIDE);
-	memcpy(processor->context.reg_dump, mce->regs, sizeof(mce->regs));
+	cper_fill_proc_reg_dump(ras_core, processor->context.reg_dump, mce->regs);
 
 	return 0;
 }
@@ -382,10 +393,11 @@ static u16 cper_boot_reg_arr_size(const struct ras_boot_err_ctx *ctx)
 		     sizeof_field(struct cper_processor_context, reg_dump));
 }
 
-static int fill_section_boot_processor(struct cper_section_processor *processor,
-		struct ras_log_info *log)
+static int fill_section_boot_processor(struct ras_core_context *ras_core,
+		struct cper_section_processor *processor, struct ras_log_info *log)
 {
 	const struct ras_boot_err_ctx *ctx = &log->body.boot_err_ctx;
+	u64 regs[RAS_CPER_ACA_REG_COUNT] = { 0 };
 	u64 status = ctx->regs[0];
 
 	processor->processor.valid_bits = CPER_PROC_ERR_INFO_COUNT(1) |
@@ -405,9 +417,10 @@ static int fill_section_boot_processor(struct cper_section_processor *processor,
 	processor->context.mm_reg_addr = ctx->mm_reg_addr;
 	if (cper_boot_status_first(ctx)) {
 		processor->context.msr_addr--;
-		memcpy(&processor->context.reg_dump[1], ctx->regs,
+		memcpy(&regs[ACA_REG_IDX__STATUS], ctx->regs,
 		       min_t(size_t, ctx->reg_arr_size,
-			     sizeof(processor->context.reg_dump) - sizeof(u64)));
+			     sizeof(regs) - sizeof(regs[0])));
+		cper_fill_proc_reg_dump(ras_core, processor->context.reg_dump, regs);
 	} else {
 		memcpy(processor->context.reg_dump, ctx->regs,
 		       processor->context.reg_arr_size);
@@ -576,7 +589,7 @@ static int cper_generate_boot_processor_records(struct ras_core_context *ras_cor
 			memset(record.descriptor.fru_text, 0,
 			       sizeof(record.descriptor.fru_text));
 		}
-		fill_section_boot_processor(&record.processor, &batch_logs[i]);
+		fill_section_boot_processor(ras_core, &record.processor, &batch_logs[i]);
 		memcpy(buffer + offset, &record, record_size);
 		offset += record_size;
 	}
@@ -641,7 +654,7 @@ static int cper_generate_runtime_processor_records(struct ras_core_context *ras_
 		}
 		cper_desc_set_latent(ras_core, &record.descriptor,
 				     status & CPER_MCA_STATUS_DEFERRED);
-		fill_section_processor(&record.processor, &batch_logs[i]);
+		fill_section_processor(ras_core, &record.processor, &batch_logs[i]);
 		memcpy(buffer + (i * sizeof(record)), &record, sizeof(record));
 	}
 
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper.h b/drivers/gpu/drm/amd/ras/core/ras_cper.h
index f1fa07f52aa1..7815e3a30983 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper.h
@@ -425,6 +425,7 @@ struct ras_cper_ip_func {
 	void (*init_profile)(struct ras_cper_profile *profile);
 	void (*fill_bank_ctx)(struct ras_boot_err_ctx *ctx, const u64 *bank_regs);
 	enum ras_log_event (*get_bank_event)(const u64 *bank_regs);
+	void (*fill_proc_reg_dump)(u64 *reg_dump, const u64 *bank_regs);
 };
 
 struct ras_cper {
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
index bd573df39938..1e380e581b64 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
@@ -151,10 +151,8 @@ static void cper_v5_0_fill_section_hdr(struct ras_core_context *ras_core,
 }
 
 /* CTL_MASK and the TRANS* slots after SYND2 have no ACA v5 source */
-static void cper_v5_0_fill_reg_dump(u64 *reg_dump, const u64 *bank_regs)
+static void cper_v5_0_pack_regs(u64 *reg_dump, const u64 *bank_regs)
 {
-	u64 synd, ipid;
-
 	memset(reg_dump, 0, CPER_V5_0_REG_COUNT * sizeof(u64));
 	memcpy(reg_dump, bank_regs, (ACA_REG_IDX__SYND + 1) * sizeof(u64));
 	reg_dump[7] = bank_regs[ACA_REG_IDX__DESTAT];
@@ -162,7 +160,13 @@ static void cper_v5_0_fill_reg_dump(u64 *reg_dump, const u64 *bank_regs)
 	reg_dump[9] = bank_regs[ACA_V5_REG_IDX__MISC1];
 	reg_dump[10] = bank_regs[ACA_REG_IDX__SYND1];
 	reg_dump[11] = bank_regs[ACA_REG_IDX__SYND2];
+}
+
+static void cper_v5_0_fill_reg_dump(u64 *reg_dump, const u64 *bank_regs)
+{
+	u64 synd, ipid;
 
+	cper_v5_0_pack_regs(reg_dump, bank_regs);
 	if (!aca_v5_0_restore_aggr_bank(bank_regs, &synd, &ipid))
 		return;
 
@@ -254,4 +258,5 @@ const struct ras_cper_ip_func ras_cper_func_v5_0 = {
 	.init_profile = cper_v5_0_init_profile,
 	.fill_bank_ctx = cper_v5_0_fill_bank_ctx,
 	.get_bank_event = cper_v5_0_get_bank_event,
+	.fill_proc_reg_dump = cper_v5_0_pack_regs,
 };
-- 
2.43.0

