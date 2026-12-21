Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5916606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aeqXAumh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 651B510E97D;
	Mon, 21 Dec 2026 06:49:48 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011013.outbound.protection.outlook.com [52.101.57.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B7B3610E914
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:49:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nY2S7o7DrtVFd33++XY6kVBwZydL2WmIQc3TW7FpbCZKlohim16S6NXCyr/ReM8vu2TDzTbOO6WMlS2SaRWRpU/0h8eF+S3bZUnI4lBKi9IoiaeMdU9+PfLFOcY5fhk9YsiwkYR2ZY2AD+EigU3mXFnkLRYtd11/sVFhUg/71zaN2hTkI9RhWjQlpBLx2cM/CEIBmVE6OpSrB6OqJ64l/FbMi3iSrOw+o4in27zdR2fTnwYN2HvLSLvYmIJHeIDK55wMnf8OoTvi2unSDDq5AV2ayzcLJ+hJ3a/dJYy1IP2guqmewqxtF1KqNfpj7CoSNAWQHs08b0G5e6Ffz3OMkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OEqDwhQathq7GPm/6Bcqp0DtIMWdxgsZfP2XrK/8IO0=;
 b=YDTbl+jUWHIy5166Cj2ugsD/RD+7wwasJnMNQgAKcy7aJ4WeY6dro8v29CavOOJeN8oGLB44w2k5XbFXEPOLToclGghINPGWeJJzaFpqKCvmdLwUecccP/s5qBFb9xyo2KjcaPnOAOKQjJ4XW585dyMu+Rn93IhbUyBuypMn6exlZ4zx+s1kAkx/ce1Z19y1swTclgEGmEIgVYUK5jkGelzLlUEcJuMjeiCFQlOwtMNxViObg5h7vcUCMIFOcEp7ffOMJk3fQCY1fWYVXF/aqdW1APIEcGt5beoHmU8V47Rjv1zB2gG3y0No0KOTi79syR2M0UmNtaNg5hlrYl4TZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OEqDwhQathq7GPm/6Bcqp0DtIMWdxgsZfP2XrK/8IO0=;
 b=aeqXAumhpmzVNB7JtK2rogs2J/DVTXIvb2T9nGXUQ8i+cULdsg5NTb/eOlOQZuXlu3ldGA68TyOFP8RBRMlqRYM033O9IK1HSatTn78AUAewurHeZVTAvlnIWX/HsmCEizW7gHC29XYt7p8vWosQhAuN/jSOtlY0pOjIcndK8bI=
Received: from DM6PR03CA0081.namprd03.prod.outlook.com (2603:10b6:5:333::14)
 by MN0PR12MB5763.namprd12.prod.outlook.com (2603:10b6:208:376::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 06:49:33 +0000
Received: from DS2PEPF00007105.namprd05.prod.outlook.com
 (2603:10b6:5:333:cafe::11) by DM6PR03CA0081.outlook.office365.com
 (2603:10b6:5:333::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 06:49:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00007105.mail.protection.outlook.com (10.167.23.68) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:49:33 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:49:31 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>, Xiang Liu <xiang.liu@amd.com>
Subject: [PATCH 22/30] drm/amd/ras: Report BERT processor context from the
 bank CTL register
Date: Mon, 21 Dec 2026 14:47:54 +0800
Message-ID: <20261221064803.1501415-22-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00007105:EE_|MN0PR12MB5763:EE_
X-MS-Office365-Filtering-Correlation-Id: cc6159c9-72e6-43a4-b130-08df5f2e922b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|56012099006|11063799006|6133799003|18002099003|22082099003|261028144727099003|261026121527099003|261026135527099003|261026140227099003|261022113327099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261021130227099003|261021135927099003|261021133027099003|261102123227099003|261022115727099003|261009223027099003|261026130827099003|10067099003;
X-Microsoft-Antispam-Message-Info: BcSrcwgqD1tHgnn1glYZZD43Vkor7Ju4j0W6TstDvRWBNED+SwdaeXnJPn1hxu0Oa+1Cky4vSN0O9mmKK9aBWtfjVZL9T8b3NlyzhG7xC+UBOs9+p40w2tGxQSwWk0cUiJzE32+LA6YV2/ukNvCnd73pogpQZ2ehTBOk/9iTCDp+J8SJrpMPiCMZZri1fMj/+CjJe7rNG90QU6+ZulLTGVCtBQExUjcQA+/gIB8Vp1f+aili0efc9nrXdbN821BPPp3uxY7F71Y7vCgybBO6Bpi8kkLthBy8C5Ax7ZQ+97ycx32NtwoDM2Cb22eTU1+LvSg3dejIfvkNoiU7X3dKDDB3cig2ljm6G5+KqEYnjXQkf04Jl81qoP7nojpJrwXKBd9tmqjS0JmG78Juqxcrxx/F4qRAlDSnv4vPwKdiCN871DZjZRtkOgej1VOrLWM95oDDoR8H0A9SW7SRHxUpH3tNji8YS7yPkmfiJwZlsj9/urPQO4a8+jlP1uTMv2iPWYxktaYH06Av99jHQ8ZmGNNwyTrw/YR6eR89Zwhw0xAVRVzwujy1ISNw6orHiRpe11Dk9iQC6TBukA/vDWR16HTtZstcZTfaZoiEb1lvrW0hZuDgIFOZA8rN8nyd+Zy9OfahzM61Sby8PvOjQc8c/d5qcdbgaqikBS/+YBdNsxx1/urWm37MYEMHiTjv9x0Q2epOyJEYPjkx75ael7Njuw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261026135527099003)(261026140227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261021130227099003)(261021135927099003)(261021133027099003)(261102123227099003)(261022115727099003)(261009223027099003)(261026130827099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: klMbiIv/nFa1AIKJW3f1s8qbH9W/jJ1naNxhq3liEI48C/dKU2XwtLyo1RpR+L7OL4Yv5sneIb0INLR6KxlW9gIdDfmUzP3s/UtJjZ6g5HElhgmFxcGc27WP275z6QQJmGmDveqLEHOjd2P64DLkI9HHtZq8mKUBXBXcuim9wqTpS69q0xw0EqXR44/CiZj9awUzncs74vxXTX7mL3CoPzi9uWwFeIrD5LiGTb8FbVoXokWaE8639lmfPUVlWUhFZ9dq2zD3pYqjz/BP2W6wjfq0nPWI1NV78d9ybyGVBmEXuEwObYz04rLYEI960oySRx4uqtuPWzxgaizGPFKV5p386sBdP+HHMCEzZqJQdPMjmYGG0vopm5c2xmxEf87W1pSu0BXsAr3/lGs0M6S8wXjt+CrCfxMe34UOVKnOsEOISszU+M2juN7PqHjX+eoC
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:49:33.4600 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cc6159c9-72e6-43a4-b130-08df5f2e922b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007105.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5763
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xiang Liu <xiang.liu@amd.com>

BERT processor contexts start at the SMCA STATUS MSR. Shift them so the
CPER context starts at the bank CTL MSR and covers the full register
dump, matching runtime CPU CPERs.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/ras/core/log_ring.h |  2 +-
 drivers/gpu/drm/amd/ras/core/ras_cper.c | 38 +++++++++++++++++++------
 2 files changed, 30 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/log_ring.h b/drivers/gpu/drm/amd/ras/core/log_ring.h
index 190786c238d1..9dca61bd8afc 100644
--- a/drivers/gpu/drm/amd/ras/core/log_ring.h
+++ b/drivers/gpu/drm/amd/ras/core/log_ring.h
@@ -77,7 +77,7 @@ struct ras_boot_err_ctx {
 	u8 fru_text[20];
 	u8 cpuid[48];
 	union {
-		u64 regs[CPER_OAM_MAX_COUNT];
+		u64 regs[RAS_CPER_ACA_REG_COUNT];
 		u8 raw_data[RAS_CPER_BOOT_RAW_DATA_SIZE];
 	};
 };
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper.c b/drivers/gpu/drm/amd/ras/core/ras_cper.c
index 3bfb1a3dabaf..fa86d160ac1d 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper.c
@@ -239,6 +239,23 @@ static int fill_section_processor(struct cper_section_processor *processor,
 	return 0;
 }
 
+static bool cper_boot_status_first(const struct ras_boot_err_ctx *ctx)
+{
+	return ctx->reg_ctx_type == CPER_CTX_TYPE__CRASH &&
+		ctx->reg_arr_size >= sizeof(u64) &&
+		ctx->msr_addr >= CPER_SMCA_MC0_STATUS_MSR &&
+		!((ctx->msr_addr - CPER_SMCA_MC0_STATUS_MSR) % CPER_SMCA_BANK_STRIDE);
+}
+
+static u16 cper_boot_reg_arr_size(const struct ras_boot_err_ctx *ctx)
+{
+	if (cper_boot_status_first(ctx))
+		return sizeof_field(struct cper_processor_context, reg_dump);
+
+	return min_t(u16, ctx->reg_arr_size,
+		     sizeof_field(struct cper_processor_context, reg_dump));
+}
+
 static int fill_section_boot_processor(struct cper_section_processor *processor,
 		struct ras_log_info *log)
 {
@@ -257,12 +274,18 @@ static int fill_section_boot_processor(struct cper_section_processor *processor,
 	processor->processor.apic_id = ctx->apic_id;
 	fill_processor_error_info(&processor->error_info, status);
 	processor->context.reg_ctx_type = ctx->reg_ctx_type;
-	processor->context.reg_arr_size = ctx->reg_arr_size;
+	processor->context.reg_arr_size = cper_boot_reg_arr_size(ctx);
 	processor->context.msr_addr = ctx->msr_addr;
 	processor->context.mm_reg_addr = ctx->mm_reg_addr;
-	memcpy(processor->context.reg_dump, ctx->regs,
-		min_t(size_t, ctx->reg_arr_size,
-		      sizeof(processor->context.reg_dump)));
+	if (cper_boot_status_first(ctx)) {
+		processor->context.msr_addr--;
+		memcpy(&processor->context.reg_dump[1], ctx->regs,
+		       min_t(size_t, ctx->reg_arr_size,
+			     sizeof(processor->context.reg_dump) - sizeof(u64)));
+	} else {
+		memcpy(processor->context.reg_dump, ctx->regs,
+		       processor->context.reg_arr_size);
+	}
 
 	return 0;
 }
@@ -389,8 +412,7 @@ static int cper_generate_boot_processor_records(struct ras_core_context *ras_cor
 	for (i = 0; i < nr_batch_logs; i++) {
 		const struct ras_boot_err_ctx *ctx = &batch_logs[i].body.boot_err_ctx;
 		struct ras_cper_processor_record record = { 0 };
-		u16 data_size = min_t(u16, ctx->reg_arr_size,
-					 sizeof(record.processor.context.reg_dump));
+		u16 data_size = cper_boot_reg_arr_size(ctx);
 		u32 section_size = offsetof(struct cper_section_processor,
 					    context.reg_dump) + data_size;
 		u32 record_size = RAS_HDR_LEN + RAS_SEC_DESC_LEN + section_size;
@@ -522,9 +544,7 @@ static int cper_generate_processor_records(struct ras_core_context *ras_core,
 		    !cper_is_processor_record(&batch_logs[i]))
 			return -EINVAL;
 
-		data_size = min_t(u16, ctx->reg_arr_size,
-				  sizeof(struct cper_processor_context) -
-				  offsetof(struct cper_processor_context, reg_dump));
+		data_size = cper_boot_reg_arr_size(ctx);
 		size = RAS_HDR_LEN + RAS_SEC_DESC_LEN +
 			offsetof(struct cper_section_processor, context.reg_dump) +
 			data_size;
-- 
2.43.0

