Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D488606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cIoooy3H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 207A210EAF2;
	Mon, 28 Dec 2026 02:54:01 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010013.outbound.protection.outlook.com [52.101.85.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9152B10EA3D
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:53:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sCYIs/N6AM6ejKCNM9YT8t1SpWnOwubUIXJ6BBV7ROFHrr99FmZDbEE8uTApV3s5Z2IhNAzn3d4U2Qi4qBiMS/iIzaE5Cy3tRR33cYEj1DVKaQj+CC6Liyqm/4q3eWKMtDrMStweE/kYUcIYOSyPUYxSTnkVAzcbTQxhMdVTPcP4Dj6VW0++OWei2+fOLgsW4I7JxXXyO6oiTUio1Hqj1ldVM8AkXRTGglASETRUgANcVoUjSxaGtMvgquTDxu7FOsVN1tXUf+iYhjJSf6Qc9fTtxTNhJ6mXhxYzJAwx9eVXQKFPZZJgxr9vUKs427ZDM0RKYjKMGw9gW8eeq/xaLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bi/d7ChgTKFKg97hReSyngZKYuEdch0CW0+shudY75U=;
 b=urjvuFxMV/HCUu2l07FquQ/QaSxEj/E8w/K5helQqeeGS1Gi0ItdycxLEIRLrDZYXcyznk9Tug5jiOCL3b5n7tqFBneZrGF/5mEHvaBGUjnabAM0EKqzgiPfMPo/XenAsApktrtZ6O8DWoMnRppbnxMmNWpQaMVPud/00A/G+rFTHE64O3nVcPlMXk6oX5uDg1NkBf4Tg5FtzUSTA5uY1GjG+J9WomJOPvn6jDyD7eOjUs1kNfylH4W5wH/xJFjkF6DR0c9s+uMkgbkNOn7FmDS1GGlThLTr9HwghKWY/+uJzvDaYUywmwk52s3G/w8nTFc2ymJd24npRUTtJi7D4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bi/d7ChgTKFKg97hReSyngZKYuEdch0CW0+shudY75U=;
 b=cIoooy3HGbwxOR8u0J+qaK3tcGY0mD1r78G1xpEhS5mNa31ulORV0uMGbMB9nbOUB8s5VECSgh37RFLa31lrGzkRGupO1kAMlFP7i8DajrBu9ze1pjcCRiEiasoveQltz6pRON1txXJoI6leRYVg5G1WLqILcsZYlUrr6OCHcN8=
Received: from BY1P220CA0010.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:59d::12)
 by DS4PR12MB9585.namprd12.prod.outlook.com (2603:10b6:8:27e::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:53:41 +0000
Received: from MW3PEPF00001655.namprd21.prod.outlook.com
 (2603:10b6:a03:59d:cafe::37) by BY1P220CA0010.outlook.office365.com
 (2603:10b6:a03:59d::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:53:40 +0000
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
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:53:40 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:53:37 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 10/38] drm/amd/ras: report BERT SMN error sections as boot CPER
Date: Mon, 28 Dec 2026 10:51:08 +0800
Message-ID: <20261228025136.2488454-10-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001655:EE_|DS4PR12MB9585:EE_
X-MS-Office365-Filtering-Correlation-Id: a20c323d-40b9-4df6-db0b-08df648dc741
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|261223233116899003|376014|1800799024|36860700016|11063799006|56012099006|6133799003|18002099003|22082099003|261021121427099003|261021135927099003|261021133027099003|261102123227099003|261028144727099003|261009223027099003|261026130827099003|261021130227099003|261021123027099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261026135527099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: s7Y/fwsBE84i9pkMMBILKNx5plPMMBCb1y2zP5utbi1A1juhAy5BI6DyQMFO+UXQ/74SjRxVq+aXr0KJ1D7ifwKj2tsD8RH4DCpvrQnbE/bqZboFa6x1wHqDp5tRZrIdBU0pp66Al25Ph2+vDhOI8laIyKKSou7IuU4OIz4T+dxB5HZCzC8gxa8sRvDw27j9Aly7OB4EyDJAeS9BWhFTLGUayyU7cfacY+OHAiqx5X1g+8xHXTEI1MFXeuC9r+dp/BBB+U8VESudJqroEbc0zppt+IGh+KvlQq5BnZ8ybg6MbDtrF+ju4UNGR6hdogW8Syv0GhIw8osUPwNWRwgo/Z17AOu+0yb2q+NbepBevvYZWCGvsTFGXMGbUPp4SGIgYH0OZaG828X2AIohK/yUOfdmj48Eu2LyhloHOH8rFz7LaPZ8IQ8fi0xNod2wEEDrOyQRll1D2NqBUlfLfSmhmZTEn/cQ2sXS67IWD7We6TGgaWsWSeeVbyV4H49ZUCg6vNPoYmrbvft5euR+ZTjJg0T0jkjQdCJlWhFS4XKKC6ZCh/50T8GBavsgaLWaY0xEknOSaWKiCho5vPHB4hPhYVifs8G2YS+TyM+3k3ien+4BDeXr4bgclUiCqd7d4omk1vX9I0fg4OnWJlcruNvaQaDFoeS/VEFsVhukaQvTImK8g5ZLg1CqnC9+1b9g/OrFFphceyYulled6M3MH+5sJg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(261223233116899003)(376014)(1800799024)(36860700016)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261021121427099003)(261021135927099003)(261021133027099003)(261102123227099003)(261028144727099003)(261009223027099003)(261026130827099003)(261021130227099003)(261021123027099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261026135527099003)(261026121527099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: e9rQ+qTQcYDSWoVPctsck9iaCtUV5gXrXw2vfUb/fsMp5KYD4rYESE52gVrj+D0xOPyIJ8WGOKhr8wurqCCjYmjjW+FL3wxzGXnWlEVglp3q86r3isVTOTkubDkDVCTWsiA2Rmvi+hFeOOrpdymcBaXz12CAhg0gob/adRRuwUkVMT9MDHEVJHuI2gFtHmpbyLCFDGcXzMNoiquFdfcm/UxHF9Ifkum+y29o90b7Or9kMpXBeGUA6+MRowseWPE/lSoEoArHU62swjsn1vC5tdsXouAXP4H2TMDs4Wkt6v5f8wQipharqS+qA9f+mjdJjBHQ6IbIwyOGdbVCme5tD5uz4ygAzkwIrcqPOV0qrxzknZ50I88FsUXYFss29BrbOUnTet/09Sy2ZHiEOrOKl/6r8bSOkubytnZ2fq9zYSYDE9W+hyv8kqKdohx7w2yk
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:53:40.4665 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a20c323d-40b9-4df6-db0b-08df648dc741
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001655.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9585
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

SMN error sections in BERT carry a short raw payload and no OAM
identity, so they cannot be decoded as crashdump or ACA bank data.

Record them as raw boot logs from the platform owner, together with the
section FRU text, and emit them as boot CPER records using the original
section type.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Acked-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_bert.c | 48 +++++++++++++++++--------
 drivers/gpu/drm/amd/ras/core/ras_cper.c | 25 ++++++++-----
 2 files changed, 50 insertions(+), 23 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_bert.c b/drivers/gpu/drm/amd/ras/core/ras_bert.c
index 605900cc411e..280db0abf899 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_bert.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_bert.c
@@ -486,38 +486,56 @@ static int ras_bert_record_proc_ia_section(struct ras_core_context *ras_core,
 	return 0;
 }
 
-static int ras_bert_record_platform_mem_section(struct ras_core_context *ras_core,
-						struct ras_bert_hest_generic_data *gdata)
+static int ras_bert_record_raw_section(struct ras_core_context *ras_core,
+				       struct ras_bert_hest_generic_data *gdata,
+				       bool use_fru_text)
 {
 	struct ras_boot_err_ctx ctx = { 0 };
-	struct ras_bert_sec_mem_err *mem;
-	u16 data_size;
 
-	if (gdata->error_data_length != sizeof(struct ras_bert_sec_mem_err_old) &&
-	    gdata->error_data_length != sizeof(struct ras_bert_sec_mem_err))
+	if (!gdata->error_data_length)
 		return -EINVAL;
-
-	if (!ras_core->bert_platform_owner)
-		return 0;
-
-	mem = ras_bert_get_payload(gdata);
 	if (gdata->error_data_length > sizeof(ctx.raw_data))
 		return -EOVERFLOW;
 
 	ras_bert_fill_boot_ctx(&ctx, gdata);
-	data_size = gdata->error_data_length;
-	ctx.raw_data_size = data_size;
-	memcpy(ctx.raw_data, mem, data_size);
+	if (use_fru_text && (gdata->validation_bits & RAS_BERT_VALID_FRU_STRING)) {
+		ctx.flags |= RAS_BOOT_CTX_VALID_FRU_TEXT;
+		memcpy(ctx.fru_text, gdata->fru_text, sizeof(ctx.fru_text));
+	}
+	ctx.raw_data_size = gdata->error_data_length;
+	memcpy(ctx.raw_data, ras_bert_get_payload(gdata), ctx.raw_data_size);
 
 	ras_log_ring_add_log_event(ras_core, RAS_LOG_EVENT_BOOT, &ctx, sizeof(ctx), NULL);
 
 	return 0;
 }
 
+static int ras_bert_record_platform_mem_section(struct ras_core_context *ras_core,
+						struct ras_bert_hest_generic_data *gdata)
+{
+	if (gdata->error_data_length != sizeof(struct ras_bert_sec_mem_err_old) &&
+	    gdata->error_data_length != sizeof(struct ras_bert_sec_mem_err))
+		return -EINVAL;
+
+	if (!ras_core->bert_platform_owner)
+		return 0;
+
+	return ras_bert_record_raw_section(ras_core, gdata, false);
+}
+
+static int ras_bert_record_smn_section(struct ras_core_context *ras_core,
+				       struct ras_bert_hest_generic_data *gdata)
+{
+	if (!ras_core->bert_platform_owner)
+		return 0;
+
+	return ras_bert_record_raw_section(ras_core, gdata, true);
+}
+
 static const struct ras_bert_section_dispatch ras_bert_section_dispatch[] = {
 	{ ras_bert_guid_crashdump.b, ras_bert_record_section },
 	{ ras_bert_guid_pcie.b, ras_bert_record_section },
-	{ ras_bert_guid_smn.b, ras_bert_record_section },
+	{ ras_bert_guid_smn.b, ras_bert_record_smn_section },
 	{ ras_bert_guid_proc_ia.b, ras_bert_record_proc_ia_section },
 	{ ras_bert_guid_platform_mem.b, ras_bert_record_platform_mem_section },
 };
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper.c b/drivers/gpu/drm/amd/ras/core/ras_cper.c
index f8419400dfc0..29390326283f 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper.c
@@ -32,6 +32,8 @@ static const struct ras_cper_guid processor_section_type =
 	PROC_ERR__SECTION_TYPE;
 static const struct ras_cper_guid platform_memory_section_type =
 	PLATFORM_MEM__SECTION_TYPE;
+static const struct ras_cper_guid smn_section_type =
+	SMN_ERR__SECTION_TYPE;
 
 static int ras_cper_get_profile(struct ras_core_context *ras_core,
 		enum ras_log_event event, struct ras_cper_profile **profile);
@@ -633,14 +635,16 @@ static int cper_generate_processor_records(struct ras_core_context *ras_core,
 	return 0;
 }
 
-static bool cper_is_platform_memory_record(struct ras_log_info *log)
+static bool cper_is_raw_boot_record(struct ras_log_info *log)
 {
+	const u8 *sec_type = log->body.boot_err_ctx.section_type;
+
 	return log->event == RAS_LOG_EVENT_BOOT &&
-		!memcmp(log->body.boot_err_ctx.section_type,
-			platform_memory_section_type.b, CPER_UUID_MAX_SIZE);
+		(!memcmp(sec_type, platform_memory_section_type.b, CPER_UUID_MAX_SIZE) ||
+		 !memcmp(sec_type, smn_section_type.b, CPER_UUID_MAX_SIZE));
 }
 
-static int cper_generate_platform_memory_records(struct ras_core_context *ras_core,
+static int cper_generate_raw_boot_records(struct ras_core_context *ras_core,
 		struct ras_log_info *batch_logs, u32 nr_batch_logs,
 		u8 *buffer, u32 buf_len, u32 *real_data_len)
 {
@@ -652,7 +656,7 @@ static int cper_generate_platform_memory_records(struct ras_core_context *ras_co
 		const struct ras_boot_err_ctx *ctx = &batch_logs[i].body.boot_err_ctx;
 		u32 size;
 
-		if (!cper_is_platform_memory_record(&batch_logs[i]) ||
+		if (!cper_is_raw_boot_record(&batch_logs[i]) ||
 		    !ctx->raw_data_size ||
 		    ctx->raw_data_size > sizeof(ctx->raw_data))
 			return -EINVAL;
@@ -670,9 +674,11 @@ static int cper_generate_platform_memory_records(struct ras_core_context *ras_co
 		const struct ras_boot_err_ctx *ctx = &batch_logs[i].body.boot_err_ctx;
 		struct cper_section_desc *descriptor;
 		struct cper_section_hdr *hdr;
+		struct ras_cper_guid sec_type;
 		u32 size = ALIGN(RAS_HDR_LEN + RAS_SEC_DESC_LEN +
 				 ctx->raw_data_size, sizeof(u32));
 
+		memcpy(sec_type.b, ctx->section_type, sizeof(sec_type.b));
 		hdr = (struct cper_section_hdr *)(buffer + offset);
 		descriptor = (struct cper_section_desc *)(buffer + offset +
 						  RAS_HDR_LEN);
@@ -681,9 +687,12 @@ static int cper_generate_platform_memory_records(struct ras_core_context *ras_co
 		hdr->record_length = size;
 		hdr->sec_cnt = 1;
 		fill_section_descriptor(ras_core, descriptor, ctx->error_severity,
-				PLATFORM_MEM__SECTION_TYPE,
+				sec_type,
 				RAS_HDR_LEN + RAS_SEC_DESC_LEN,
 				ctx->raw_data_size);
+		if (ctx->flags & RAS_BOOT_CTX_VALID_FRU_TEXT)
+			memcpy(descriptor->fru_text, ctx->fru_text,
+			       sizeof(ctx->fru_text));
 		memcpy(buffer + offset + RAS_HDR_LEN + RAS_SEC_DESC_LEN,
 		       ctx->raw_data, ctx->raw_data_size);
 		memset(buffer + offset + RAS_HDR_LEN + RAS_SEC_DESC_LEN +
@@ -738,8 +747,8 @@ int ras_cper_generate_batch_cper(struct ras_core_context *ras_core,
 	if (cper_is_processor_record(&batch_logs[0]))
 		return cper_generate_processor_records(ras_core, batch_logs,
 			nr_batch_logs, buf, buf_len, real_data_len);
-	if (cper_is_platform_memory_record(&batch_logs[0]))
-		return cper_generate_platform_memory_records(ras_core, batch_logs,
+	if (cper_is_raw_boot_record(&batch_logs[0]))
+		return cper_generate_raw_boot_records(ras_core, batch_logs,
 			nr_batch_logs, buf, buf_len, real_data_len);
 
 	event = batch_logs[0].event;
-- 
2.43.0

