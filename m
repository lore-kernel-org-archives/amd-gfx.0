Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F9E606A333
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VnBMvzVA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC7AF10E9CD;
	Mon, 21 Dec 2026 06:49:56 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012005.outbound.protection.outlook.com
 [40.93.195.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D10010E969
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:49:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I38Q4LlQkWqBTevfewLkHy1vkvYiyzwahvQuJrK0Lv0mEyeYw9/G1HC3XG1cklhE2PB8h9tvTobn1JzwDc3sCPvGyx82FowwuEyZy7G6cwK2R3JlzelryuZo/r9AOK17ZzAjtypsW2GPgDVFDT2pUGYVrfRS7RsHF10tPWGtGTamv6eMaYwdQ2Bt15yjw6vtv2JpVTFLnwzKtwa5vg7Ft2WZ418DZLuYCrqrM5kqeyaw+W8ynWgh6NviHgOezT8OcPBQ1/ZR3RU5kFqpJB2xN7aNCQ/iquEr6+rrJD0eDCNd6ySZTeucBGPm8Apna8mZkHHGjscQSqSbWUcH7UfMiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jmjB93V3atRgwumZP89XXru67hMlazjczPizvU0/V7s=;
 b=hgzozdQMyDSrvxufIIJ+KL8XzTkmOq+1bPQ0JhN4H9j5kTOttWP4g7cGc0493rg3odMZhACQZVFnd9RjoAvsU/B4JuPR4q9pOhvhjCT5AjOCSkrqPK1jHsEcYPvXJQnHslseWP4+tWqFqTDV7evMVrAT0QlHkF4ZJ2Aeri55pH6cGlzhnIjN8L+WDFIXMAXBNJ/ym6k1V8z1yABMSAogsuL3Q6ZOtUiQICrnXM7PiIbe/758qCK8iNBrIwkczwvqsfQ3nz0DhYLmaadl8M5oos9m3St+XvUu1bDewm4cXpUwVmJfJS+X/m2vsr9hIlb77QV7gSyeOaCyu2LtyMnA+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jmjB93V3atRgwumZP89XXru67hMlazjczPizvU0/V7s=;
 b=VnBMvzVAsLQjhTCkRwbFpbkJtuhmGmRuMvJoBiL3KCRhJnlPsN6/xitLFoQTbGbBIbCx+moFOQbg0P/gWHZW5JPgx+eAHMuWBG0Uyvk1ZQ8DykzsPwRboNQX7egtsnRmMUXRb3pkYj+WFNJWoFk+7hZXAd40QdCtRaAYnmVIN3g=
Received: from DS7PR03CA0239.namprd03.prod.outlook.com (2603:10b6:5:3ba::34)
 by SJ2PR12MB8689.namprd12.prod.outlook.com (2603:10b6:a03:53d::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 06:49:42 +0000
Received: from DS2PEPF00007107.namprd05.prod.outlook.com
 (2603:10b6:5:3ba:cafe::68) by DS7PR03CA0239.outlook.office365.com
 (2603:10b6:5:3ba::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 06:49:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00007107.mail.protection.outlook.com (10.167.23.70) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:49:42 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:49:39 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>, Xiang Liu <xiang.liu@amd.com>
Subject: [PATCH 26/30] drm/amd/ras: decode GPU banks in BERT processor
 sections as ACA banks
Date: Mon, 21 Dec 2026 14:47:58 +0800
Message-ID: <20261221064803.1501415-26-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00007107:EE_|SJ2PR12MB8689:EE_
X-MS-Office365-Filtering-Correlation-Id: 18343387-eacd-4329-880d-08df5f2e9774
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261009223027099003|261102123227099003|261021135927099003|261021133027099003|261022115727099003|261021123027099003|261022105027099003|261022075727099003|261022113327099003|261021130227099003|261021121427099003|261028144727099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: Csh9DbcVrlJQCnMzE+b3S0QQQDfSiUswDq2rkFBeG7423vepQORo9WvpZWc7TsNUqYvzFJSYOnp9OlQnZbw+FH7KzzGsR2vCDc4u6YOoK6i3M9tVgZ2vUwH2xbvVQmL9gbd5aukNqHAHCAoEeHkupVzYTBKN9Bf0YdV3BBzZVK1ltvHjFVDkTnOXXUBgmp214aUlBAExyThaLx5AiHK8jI0gnFQ3/2IyF9jIlDGhBCft5J8sq/dr5jHVv8+CoIrqhBiXDM4qe3D7SnLXDISrRPRbSwYCMDkbRSOf/dHrkbirYtiRlGXHpqVAwshrzQ74r7OU7jSHJnsHkUHvZ9WJfS4gkhGk+7eirV6PsQq9uvaOPg10Rpxz1WaA800l4eKRFVLi6lm8f1Iy7lmUvnxuDb3A+zokp15R27VcYQZB+0lMBOUUpUGjxSo0oP78LVCzSPGyJ+TepoKyWxPL9WqDO0uhKFos9zklqMaRieeLt6hU51NSLv9iedNSmGoJR53I9nReKP7aBRp9YFBZlPq49ygliRAU82wgqXyPQlUc/4G7f3bojkyWYw0hAqnixUtBctWcyQyYT1JWvTWkFEBOWfqghunSQGsZgkyYIxDKjFxfmLjABWj0xFwxRSv5FYI7w9H5bDKpUK+OnHDMKlfMLE3ydxnIn2joJjM0H0o7UXP4dEQQjHXslUuuqxOytE2dfiFVc/BlY2dpsv8VwW8sZw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261009223027099003)(261102123227099003)(261021135927099003)(261021133027099003)(261022115727099003)(261021123027099003)(261022105027099003)(261022075727099003)(261022113327099003)(261021130227099003)(261021121427099003)(261028144727099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: MrIHNDAvNo85Hibo+cAuEs387PmY/D8YLpvfQBY+/DP7HCI5f5uOygHmX9Feabi8JToHVyHRMusS2NqhMduP38sl7iKGdMMLM4UoKgA6juCSs/OuzVNlNgs47jiRi23Ko0xzRreWmpjBYJAx+d4Eggzupz8J/JRYpVN8y9bFhbMGPDcxzlWLL0LiBn4VbVyY6UqCNEXgeMtkhiqOP3WzQ9L5RI5/e6kwbOm1xCkJ4LHgtMgn/zTh2NEVWDb1A+YzKcwFlUmOkNeLE4nTz6xf6iCreTu/jQ0dnvo770jC3dytH4gx1uBND4RbcrbqjYIRB7BaRBRWqxwHvURQ/FRe9FUrYGTvR0wwojnl9DFFRuMRIBq0DuCqLcvUnX0MDxL0CaMVKbf3gkSf7ioyJg3RByRpg6UB+Vjde7ZBTRny5FdDL7XTIgRVAMqvtPtuAAwA
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:49:42.3273 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 18343387-eacd-4329-880d-08df5f2e9774
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007107.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8689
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

Platform firmware can report GPU MCA banks inside processor error
sections of the BERT. Parse SMCA contexts that fall in the GPU bank
range as ACA banks and log them as GPU boot errors on the device whose
socket matches, so they produce GPU CPER records. Other banks are still
logged as processor errors by the platform owner only.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_bert.c | 38 ++++++++++++++++++++++---
 1 file changed, 34 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_bert.c b/drivers/gpu/drm/amd/ras/core/ras_bert.c
index f00b0c46ad5a..df72a34720eb 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_bert.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_bert.c
@@ -385,6 +385,34 @@ static int ras_bert_record_section(struct ras_core_context *ras_core,
 	return 0;
 }
 
+static void ras_bert_log_gpu_bank(struct ras_core_context *ras_core,
+				  struct ras_bert_hest_generic_data *gdata,
+				  const struct ras_bert_ia_proc_ctx *ctx_info)
+{
+	struct aca_bank_ecc err = { 0 };
+	struct aca_bank_reg bank = { 0 };
+	struct device_system_info dev_info = { 0 };
+	struct ras_boot_err_ctx ctx = { 0 };
+	u32 data_size;
+
+	bank.bank_type = MCE_BANK_TYPE_GPU;
+	data_size = min_t(u32, ctx_info->reg_arr_size,
+			  sizeof(bank.regs) - sizeof(bank.regs[0]));
+	memcpy(&bank.regs[ACA_REG_IDX__STATUS], ctx_info + 1, data_size);
+	if (ras_aca_parse_bank(ras_core, &bank, &err) ||
+	    ras_core_get_device_system_info(ras_core, &dev_info) ||
+	    err.bank_info.socket_id != dev_info.socket_id)
+		return;
+
+	memcpy(ctx.section_type, ras_bert_guid_crashdump.b, sizeof(ctx.section_type));
+	ctx.error_severity = gdata->error_severity;
+	ctx.reg_ctx_type = CPER_CTX_TYPE__BOOT;
+	ctx.reg_arr_size = data_size + sizeof(bank.regs[0]);
+	memcpy(ctx.regs, bank.regs, sizeof(ctx.regs));
+
+	ras_log_ring_add_log_event(ras_core, RAS_LOG_EVENT_BOOT, &ctx, sizeof(ctx), NULL);
+}
+
 static int ras_bert_record_proc_ia_section(struct ras_core_context *ras_core,
 					   struct ras_bert_hest_generic_data *gdata)
 {
@@ -399,9 +427,6 @@ static int ras_bert_record_proc_ia_section(struct ras_core_context *ras_core,
 	if (gdata->error_data_length < sizeof(*proc))
 		return -EINVAL;
 
-	if (!ras_core->bert_platform_owner)
-		return 0;
-
 	proc = ras_bert_get_payload(gdata);
 	section_end = (u8 *)proc + gdata->error_data_length;
 	err_count = RAS_BERT_ERR_INFO_COUNT(proc->validation_bits);
@@ -435,7 +460,12 @@ static int ras_bert_record_proc_ia_section(struct ras_core_context *ras_core,
 		if (ctx_info->reg_arr_size < sizeof(u64))
 			goto next_ctx;
 
-		ras_bert_log_processor_section(ras_core, gdata, proc, ctx_info);
+		if (ras_mce_check_bank(ras_core, MCE_BANK_TYPE_GPU,
+				       (ctx_info->msr_addr - CPER_SMCA_MC0_STATUS_MSR) /
+				       CPER_SMCA_BANK_STRIDE))
+			ras_bert_log_gpu_bank(ras_core, gdata, ctx_info);
+		else if (ras_core->bert_platform_owner)
+			ras_bert_log_processor_section(ras_core, gdata, proc, ctx_info);
 
 next_ctx:
 		ctx_info = (struct ras_bert_ia_proc_ctx *)((u8 *)ctx_info + ctx_size);
-- 
2.43.0

