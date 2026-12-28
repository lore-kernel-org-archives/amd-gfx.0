Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 570DD606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:54:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Z/AA07xF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E239610EB0A;
	Mon, 28 Dec 2026 02:54:03 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012001.outbound.protection.outlook.com [40.107.209.1])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B0D5210EA35
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:53:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A71EwKPBTiZdkDO5JUpR7G5Uce6RZX7JTU2GHQA7MZj63f0XOgydtIqWW+RSNndg+X1mW3l/TgD+XASgOMaIeR6Vdu7Kp1CsBOX/7+kg4OrVUufoJwSW27eJB1mpIzP63sAwtnZ1YGf0cfAsfMgNBy5JhNGeOoGDPrMLSpQ0Vb10eu5UploKu5j3lusX8dqDftRO/J+oVCPCNOLeyPBX26SvWYTunRvW1TxkCOs9OeNf7hSwMymd9J6VUY2bpgTqK7lpru/7uWNMKWRIFqf28p/6jZDduXeaqvqGe+9Bd5TA9IPv0iYT3nXZukYNJdMr9ioc85J88GxMguQmZP81pA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z7hII5qShQ8OalCvPigcZX2IlIguvx9FnxLpUZAsGyA=;
 b=LMydkNU38BDZfEq4UWji7rTApTArwFz2R/9RWbVW7Z0HYDdJoErB4FcapujKAuisC1yzKOVnIXIFAgHdOG5+NPL18/uLP9MV00GEi8txYRiDa9PO3FiUzrP6TaQz1eaIa4twFID4GxTShDPfhUE7+dKfyLl3TPzK8TMdVyql+a8cbDxbM5TllTajeI8RyNmUxdQ4f460CMLdMnO/vTA94P2+4o+LzCd8E8ingisFuJ3Qw9Hrmnhd7q9upY559Me1jsCpy1hw9K1j2ttX4T303AYTOjLbCeguB5X1OpQPvB51mbW0AL5jVmHLIQ/KJRKweD0kqGGecUttDJoCn00LNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z7hII5qShQ8OalCvPigcZX2IlIguvx9FnxLpUZAsGyA=;
 b=Z/AA07xFua0C3AHswri20g9YPHKgVYTuy7mFFlWXu1h7zzCPy6lSUuTHvFGS998nXolqcAFbbya1E25TpQIt9uN/3W3GbEOj5IHZQmqjD0H9S/TRYJwc3MClXbkBEUh0AMBrUyPK6G2PPMxK15sXbd39TnUzQnZkSzSi2Vt5JkE=
Received: from MW4PR04CA0117.namprd04.prod.outlook.com (2603:10b6:303:83::32)
 by SJ0PR12MB6781.namprd12.prod.outlook.com (2603:10b6:a03:44b::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:53:54 +0000
Received: from MW3PEPF00001656.namprd21.prod.outlook.com
 (2603:10b6:303:83:cafe::36) by MW4PR04CA0117.outlook.office365.com
 (2603:10b6:303:83::32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:53:54 +0000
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
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:53:54 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:53:46 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 14/38] drm/amd/ras: take BERT FRU text from the MCA bank on
 ACA v5
Date: Mon, 28 Dec 2026 10:51:12 +0800
Message-ID: <20261228025136.2488454-14-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001656:EE_|SJ0PR12MB6781:EE_
X-MS-Office365-Filtering-Correlation-Id: 229c6655-47ef-42f4-7e9b-08df648dcf55
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|261223233116899003|1800799024|23010399003|82310400026|376014|22082099003|18002099003|10067099003|261022105027099003|261021121427099003|261021123027099003|261021135927099003|261021133027099003|261021130227099003|261022075727099003|261009223027099003|261102123227099003|261026130827099003|261026121527099003|261026135527099003|261026140227099003|261022115727099003|261028144727099003|261022113327099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: pFnxQJLVGc3e1LhoSgP3xKXwsSK/tnAZwusk6W2OV2WfyL1TNcN70Qp+lj7v6kOy2ZXcC7bkEhxjLXNagVCFoN2iNwZNG/jzh13yKCAg7m5jBzo7SE1Wugma3hZ/80kfVckGfBed2d3SUfbitvsAhAyIa4VSVAgZ1aG77WjGDYSBnXGChQEKHD3BeWeP8TzDDm35WkIKKoXRhFxit/ojYhqIMnKFvKibDwi5toyxsUSLZfq5LBM4d9bX5GYW+9O9e5ArGcTrAhV9Fa1sYRpPsKdurzDMVeUK8/6NqiyEcKu7CHa1flthvA+mcy+WDIhQxlMOq5zpMaySgkODzBd0lcovLMsFMX1gxzhh3Kd3RfNQaA8h9lXuK9JVZXjJuS6Vck2iEIyPNjgGRhuk6oncZhYjeZi2VsFmhS5mSKfl4ZQPNnamcqqCm9AAVJsppFOykP5Oy4I6Qq8WfgbGKB224o1L/nJRLZV4V0i3FntB+xiDMRiSZMV6kK5ZickK2YRw23h2X09s+8HlQQIGVAU+cKjohdkvvfiFbyDWFbEPZ5h+xKytgvQWfrv64jDXkz0mmC02ZEvvmnnqTtz4/8o8TLQIiMCHP+ft6hBEc5t5sasNPXPWtuYhW0SpOZJMpUTAMB+VOZp+TNRAtoOtVxvkcprKaoRji7pWfwDq+FeLKK4X53A75RA2TKAMEPMoClQdwwSMDMwQCIvTQttfhecvxg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(261223233116899003)(1800799024)(23010399003)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(261022105027099003)(261021121427099003)(261021123027099003)(261021135927099003)(261021133027099003)(261021130227099003)(261022075727099003)(261009223027099003)(261102123227099003)(261026130827099003)(261026121527099003)(261026135527099003)(261026140227099003)(261022115727099003)(261028144727099003)(261022113327099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hK82ywsmh5h9rvLihs4SeKiPFYu4dUMhRyVH1XEftNB36vkkO0OcXBpCahHw9UR0lkUQ0KrC0u11KTlpq7TLcxYrN1e8eE5mtTt5sfmO/L6a3KZlYRiPT+CZFJY/AtB2owmOwkjcsdvy2fNCF1F0Q7MYJJBr9ocDn0Nu4+bVgYac0Wvm2qKt+9aF7jRMP1TjXjrRK7vTC0zX82UAaZP2flPDP4VbZrURLn+Iep9GkPWcDluNikS8iMMX2kvpfExryol9FRcfJU93/8GKED9/RextxzmYNl5qJq2njAe8AFlV+9XFPj0yt+HrQi/tODSMraczzajHZasXbCNkvCj1ethxwBZIilCgLquXkiLtDGWmdRXn+R+kQve6cXAx4dT6Ha+oVU7BmiiRBpXa4QFrJzQ6B0nGHIUxSf1kfL7djq4c0LFddX7zDV50jkmYCztg
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:53:54.0154 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 229c6655-47ef-42f4-7e9b-08df648dcf55
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001656.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6781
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

The FRU string in a BERT generic data entry is firmware text and does
not identify the owning device, so BERT section ownership is decided by
the bank IPID socket only.

On ACA v5, derive the FRU text of BERT GPU and processor contexts from
the bank SYND1/SYND2 registers and resolve the processor socket from
its APIC id, so boot CPERs use the same SKT<socket> fallback as runtime
records.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Acked-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_bert.c | 133 ++++++------------------
 1 file changed, 29 insertions(+), 104 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_bert.c b/drivers/gpu/drm/amd/ras/core/ras_bert.c
index bdf169ffb19f..cbc5e30834cf 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_bert.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_bert.c
@@ -35,7 +35,6 @@
 #define CPER_MEM_VALID_RESPONDER_ID    0x1000
 #define CPER_MEM_VALID_TARGET_ID       0x2000
 #define CPER_MEM_VALID_ERROR_TYPE      0x4000
-#define AMD_CPER_BODY_VALID_MASK       GENMASK_ULL(15, 1)
 #define RAS_BERT_VALID_FRU_STRING       BIT(1)
 #define RAS_BERT_PROC_CTX_TYPE_MSR      1
 
@@ -206,17 +205,6 @@ static const struct ras_cper_guid ras_bert_guid_platform_mem = PLATFORM_MEM__SEC
 static const struct ras_cper_guid ras_bert_guid_pcie = PCIE_ERR__SECTION_TYPE;
 static const struct ras_cper_guid ras_bert_guid_smn = SMN_ERR__SECTION_TYPE;
 
-static u64 ras_bert_read_le64(const u8 *data)
-{
-	u64 value = 0;
-	size_t i;
-
-	for (i = 0; i < sizeof(value); i++)
-		value |= (u64)data[i] << (i * 8);
-
-	return value;
-}
-
 static void ras_bert_fill_boot_ctx(struct ras_boot_err_ctx *ctx,
 				   struct ras_bert_hest_generic_data *gdata)
 {
@@ -224,49 +212,18 @@ static void ras_bert_fill_boot_ctx(struct ras_boot_err_ctx *ctx,
 	ctx->error_severity = gdata->error_severity;
 }
 
-static bool ras_bert_amd_body_valid(const u8 *body, u32 body_len)
+static bool ras_bert_apic_to_socket(u64 apic_id, u32 *socket_id)
 {
-	u64 valid_bits;
-	u32 context_count;
-	u32 error_count;
-	u32 min_size;
-
-	if (body_len < sizeof(struct crashdump_hdr))
-		return false;
-
-	valid_bits = ras_bert_read_le64(body);
-	if (valid_bits & ~AMD_CPER_BODY_VALID_MASK)
-		return false;
-	error_count = RAS_BERT_ERR_INFO_COUNT(valid_bits);
-	context_count = RAS_BERT_CONTEXT_COUNT(valid_bits);
-	if (!error_count && !context_count)
-		return false;
-
-	min_size = sizeof(struct crashdump_hdr) +
-		(error_count * sizeof(struct crashdump_error_info)) +
-		(context_count * sizeof(struct ras_bert_ia_proc_ctx));
-
-	return min_size <= body_len;
-}
+	unsigned int cpu;
 
-static bool ras_bert_fru_matches_device(struct ras_core_context *ras_core,
-					struct ras_bert_hest_generic_data *gdata)
-{
-	struct device_system_info dev_info = { 0 };
-	char fru_text[sizeof(gdata->fru_text) + 1] = { 0 };
-	unsigned int socket_id;
-
-	if (!(gdata->validation_bits & RAS_BERT_VALID_FRU_STRING))
-		return false;
-	if (ras_core_get_device_system_info(ras_core, &dev_info))
-		return false;
-
-	memcpy(fru_text, gdata->fru_text, sizeof(gdata->fru_text));
-	if (sscanf(fru_text, "OAM%u", &socket_id) != 1 &&
-	    sscanf(fru_text, "EAM%u", &socket_id) != 1)
-		return false;
+	for_each_possible_cpu(cpu) {
+		if (per_cpu(x86_cpu_to_apicid, cpu) == apic_id) {
+			*socket_id = topology_physical_package_id(cpu);
+			return true;
+		}
+	}
 
-	return socket_id == dev_info.socket_id;
+	return false;
 }
 
 static void ras_bert_log_processor_section(struct ras_core_context *ras_core,
@@ -275,12 +232,16 @@ static void ras_bert_log_processor_section(struct ras_core_context *ras_core,
 					   const struct ras_bert_ia_proc_ctx *ctx_info)
 {
 	struct ras_boot_err_ctx ctx = { 0 };
+	u64 regs[ACA_REG_MAX_COUNT] = { 0 };
 	u16 data_size;
 
 	ras_bert_fill_boot_ctx(&ctx, gdata);
 	ctx.apic_id = proc->lapic_id;
-	if (proc->validation_bits & CPER_PROC_VALID_APIC_ID)
+	if (proc->validation_bits & CPER_PROC_VALID_APIC_ID) {
 		ctx.flags |= RAS_BOOT_CTX_VALID_APIC_ID;
+		if (ras_bert_apic_to_socket(proc->lapic_id, &ctx.socket_id))
+			ctx.flags |= RAS_BOOT_CTX_VALID_SOCKET_ID;
+	}
 	if ((proc->validation_bits & CPER_PROC_VALID_CPUID) &&
 	    ras_mce_check_bank(ras_core, MCE_BANK_TYPE_CPU,
 			       (ctx_info->msr_addr - CPER_SMCA_MC0_STATUS_MSR) /
@@ -288,7 +249,15 @@ static void ras_bert_log_processor_section(struct ras_core_context *ras_core,
 		ctx.flags |= RAS_BOOT_CTX_VALID_CPUID;
 		memcpy(ctx.cpuid, proc->cpuid, sizeof(ctx.cpuid));
 	}
-	if (gdata->validation_bits & RAS_BERT_VALID_FRU_STRING) {
+	if (ras_core->ras_cper.ip_func) {
+		memcpy(&regs[ACA_REG_IDX__STATUS], ctx_info + 1,
+		       min_t(u32, ctx_info->reg_arr_size,
+			     sizeof(regs) - sizeof(regs[0])));
+		if (ras_cper_get_bank_fru_text(ras_core, regs,
+					       (char *)ctx.fru_text,
+					       sizeof(ctx.fru_text)))
+			ctx.flags |= RAS_BOOT_CTX_VALID_FRU_TEXT;
+	} else if (gdata->validation_bits & RAS_BERT_VALID_FRU_STRING) {
 		ctx.flags |= RAS_BOOT_CTX_VALID_FRU_TEXT;
 		memcpy(ctx.fru_text, gdata->fru_text, sizeof(ctx.fru_text));
 	}
@@ -302,48 +271,6 @@ static void ras_bert_log_processor_section(struct ras_core_context *ras_core,
 	ras_log_ring_add_log_event(ras_core, RAS_LOG_EVENT_BOOT, &ctx, sizeof(ctx), NULL);
 }
 
-static int ras_bert_record_amd_contexts(struct ras_core_context *ras_core,
-					struct ras_bert_hest_generic_data *gdata,
-					const u8 *body)
-{
-	const struct ras_bert_ia_proc_ctx *context;
-	u64 valid_bits = ras_bert_read_le64(body);
-	u32 error_count = RAS_BERT_ERR_INFO_COUNT(valid_bits);
-	u32 context_count = RAS_BERT_CONTEXT_COUNT(valid_bits);
-	u32 offset = sizeof(struct crashdump_hdr) +
-		(error_count * sizeof(struct crashdump_error_info));
-	u32 i;
-
-	for (i = 0; i < context_count; i++) {
-		struct ras_boot_err_ctx ctx = { 0 };
-		u32 context_size;
-		u16 data_size;
-
-		if (offset > gdata->error_data_length ||
-		    sizeof(*context) > gdata->error_data_length - offset)
-			return -EINVAL;
-
-		context = (const struct ras_bert_ia_proc_ctx *)(body + offset);
-		context_size = ALIGN(sizeof(*context) + context->reg_arr_size, 16);
-		if (context_size > gdata->error_data_length - offset)
-			return -EINVAL;
-
-		ras_bert_fill_boot_ctx(&ctx, gdata);
-		ctx.reg_ctx_type = context->reg_ctx_type;
-		ctx.msr_addr = context->msr_addr;
-		ctx.mm_reg_addr = context->mm_reg_addr;
-		data_size = min_t(u16, context->reg_arr_size, sizeof(ctx.regs));
-		ctx.reg_arr_size = data_size;
-		memcpy(ctx.regs, context + 1, data_size);
-		ras_log_ring_add_log_event(ras_core, RAS_LOG_EVENT_BOOT,
-					   &ctx, sizeof(ctx), NULL);
-
-		offset += context_size;
-	}
-
-	return 0;
-}
-
 static int ras_bert_record_section(struct ras_core_context *ras_core,
 				   struct ras_bert_hest_generic_data *gdata)
 {
@@ -355,14 +282,6 @@ static int ras_bert_record_section(struct ras_core_context *ras_core,
 	u32 data_size;
 	int ret;
 
-	if (ras_bert_amd_body_valid((u8 *)regs, gdata->error_data_length)) {
-		if (!ras_bert_fru_matches_device(ras_core, gdata))
-			return 0;
-
-		return ras_bert_record_amd_contexts(ras_core, gdata,
-						    (const u8 *)regs);
-	}
-
 	if (gdata->error_data_length < sizeof(u64) * (RAS_CPER_ACA_REG_IPID + 1))
 		return 0;
 
@@ -381,6 +300,9 @@ static int ras_bert_record_section(struct ras_core_context *ras_core,
 	}
 
 	ras_bert_fill_boot_ctx(&ctx, gdata);
+	if (ras_cper_get_bank_fru_text(ras_core, bank.regs, (char *)ctx.fru_text,
+				       sizeof(ctx.fru_text)))
+		ctx.flags |= RAS_BOOT_CTX_VALID_FRU_TEXT;
 	if (!ras_cper_fill_bank_ctx(ras_core, &ctx, bank.regs)) {
 		ctx.reg_ctx_type = CPER_CTX_TYPE__BOOT;
 		data_size = min_t(u32, data_size, sizeof(ctx.regs));
@@ -427,6 +349,9 @@ static void ras_bert_log_gpu_bank(struct ras_core_context *ras_core,
 
 	memcpy(ctx.section_type, ras_bert_guid_crashdump.b, sizeof(ctx.section_type));
 	ctx.error_severity = gdata->error_severity;
+	if (ras_cper_get_bank_fru_text(ras_core, bank.regs, (char *)ctx.fru_text,
+				       sizeof(ctx.fru_text)))
+		ctx.flags |= RAS_BOOT_CTX_VALID_FRU_TEXT;
 	if (!ras_cper_fill_bank_ctx(ras_core, &ctx, bank.regs)) {
 		ctx.reg_ctx_type = CPER_CTX_TYPE__BOOT;
 		ctx.reg_arr_size = data_size + sizeof(bank.regs[0]);
-- 
2.43.0

