Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A17606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ziLg5j7V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA14D10EA3D;
	Mon, 28 Dec 2026 02:53:53 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012015.outbound.protection.outlook.com [40.107.209.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CCA8610E963
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:53:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iQH1CqmWxB9Ij9eBpFVK+7wpelyYk2tw/mYXMBK2SHLnuj3gGSKi25Ah/dkjUGiIdMHURDJ4c9aTpQRufNZ+TyuAHeLOqbjvIyp2hDBrEsrlJ5/H5EFvb8EJl4wzhXG+oiIglAlLOM6U9luYYJ052qEOy+t8AGKAr0mHpl22lfD0bUJoTtdKQHPt8hhkyAp46aKt7y1TxLGxg+kVIdhl2Koui7lm7xIKBKJOGOxPsXySf6dXgnWTrpCqUqbtt6eyvAVk4zt19Y9amyFF4c1cCEVN9zEs0KCrPkkmBUKQndA5ORS3LgtOxFgBPV396CLXuNLVNaPoCjcl57PaiTumZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ESwg8c2CDVWq4J3ceBZCfxAfbCoZmTRE26J6Wd3kx9U=;
 b=guKqrYO+u9axqoOIR1ZERF79OadWGBcTXaR1aGE3WjOYI/AgYr9N11LZUY+ljWrCFcBk841fiXqllPGBMB8TwSlprMJcZikrA4C+FIbnpaMEgFW7yRWoqt+WPDoM/ky2XIKI1HgtOtz26bhXHuS0f/QsVzFTcPfRDPB3FlYOuOWdny6pf5ulbNgoY0EYS295++acAjFRO9K70TM+e/91SvBGaIsqprxPWMNLfjWwF6NBcHXGZ4EuKZ/1ja+IuOaPVan5BdfkqIP+KaF6ld7kw1IgeOCYkbfA4JEZ1RPi1pydsAmrPITGRn387KaUA05hhB1vYgThG0z7BIVrK7C8jg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ESwg8c2CDVWq4J3ceBZCfxAfbCoZmTRE26J6Wd3kx9U=;
 b=ziLg5j7VptXWJOI8RbcnZx6du8atvlSR1jDkyPgFyM/HH/2RTGs9Qz26oOD/QRrCxBUIiFEp+xsf6CMKvNiWW5DwBrS0yuyOVBCsPvIS7aesA/ldWZiisWfvMSaKIdrcfKHo3JaDS/pg8ZQRmKpetw2q56wB4rpHCe0Q+dmdXio=
Received: from PH7PR17CA0011.namprd17.prod.outlook.com (2603:10b6:510:324::20)
 by CY5PR12MB6060.namprd12.prod.outlook.com (2603:10b6:930:2f::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Mon, 28 Dec
 2026 02:53:42 +0000
Received: from MW3PEPF00001654.namprd21.prod.outlook.com
 (2603:10b6:510:324:cafe::94) by PH7PR17CA0011.outlook.office365.com
 (2603:10b6:510:324::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:53:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001654.mail.protection.outlook.com (10.167.249.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:53:42 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:53:40 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 11/38] drm/amd/ras: report BERT GPU banks as crash contexts on
 ACA v5
Date: Mon, 28 Dec 2026 10:51:09 +0800
Message-ID: <20261228025136.2488454-11-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001654:EE_|CY5PR12MB6060:EE_
X-MS-Office365-Filtering-Correlation-Id: 256ebda1-7ada-48cc-92dd-08df648dc878
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|1800799024|82310400026|23010399003|36860700016|11063799006|56012099006|6133799003|22082099003|18002099003|261026135527099003|261026121527099003|261021123027099003|261026140227099003|261022075727099003|261021130227099003|261026130827099003|261021135927099003|261102123227099003|261022113327099003|261022105027099003|261021121427099003|261009223027099003|261022115727099003|261021133027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: K4qce3rf9J7ZIDV21s7z0EY8OZFAyXdAcw+vszzLww2ackl08uJIJlw4h5CJFeXFZ1nwVTGN8QG2DdIlyi/7tFUP13tl3ucT9Zo9Tgq9a+FlSQfENq+PosFzDTNRO8CEkKqFgR0woQeNPfD9W9w/yeSyka0JYTCbHkFtzT/Xwf/omjS+jmq/h0hK40kdHp9IFrGJeek2zXTkZEmev1dpVzZwWbkVczx/zgWYYdWGHJRfZsKYHD2qCCYfMTaMCk9I9cyxw1kH0tB62UiMljN+X34UKZZdxAzYfa6K7pS8BemaPAVet6lqnhWShFIfjQNnQyKrK9FQgjBuODxFHVIFsJOQlM91/81AOWFCPX1R5R3SHyC8mb6x48rLzwHIHit3Cw/hTyEC8ACGIIqittZgXR+jEfvhc9H1FQEtrevM1fij87T58GN5dGsz9aLKK1YHBEBBy4ug0UhqhWKfPLppCRRtsMLOMZTtpM1ZITG5CWNeDCGj0mFeivhKy2TCR4+2I3SVJMiqjna/jrtZBh2nFmP/3hj93FqEWp+LkuN558PZ7q/pHu5j6OkMptlx/n54wIU7NV9ZhV236b3D5hj2nlN1VM0Edrn+xe6AWKF2j+2PSbkhmVgUq12PBCQatkaSVkZDpN5t205mK0PLOsz/2jUcWaJRCmBsmzS8iPFHqE1YciR62GFqLMPYKt3jagscEhBKHpf/Yab1rP6i/pl+lQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(1800799024)(82310400026)(23010399003)(36860700016)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261026135527099003)(261026121527099003)(261021123027099003)(261026140227099003)(261022075727099003)(261021130227099003)(261026130827099003)(261021135927099003)(261102123227099003)(261022113327099003)(261022105027099003)(261021121427099003)(261009223027099003)(261022115727099003)(261021133027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: KxXX/JKGCjuTxhgU/AZJla36iaOjT8gb3QIxY8IKe/AVWbj3y2oSaylEOmIXeqWJSBsXCM20I79MYimTfO+FZ1z2mM4IkHE0ZIAB8PiDsPbjCbl2fotT+C/3KKsiX8lqJhMm1kq7PX558eV4lITult/qbTXgE7rA4HDP2mHpeZZUMH8DLZrLxci65AIqITL8Hgp2wDss0WsRLjTMLxcOZthIs/d0qmJwXUOEeIFq+Xrq0bkZfBzcuWR9ducQT8H4OnpHFXgOWyFsp+jzAxcNZ4rUvcOSWys21EnoFhbPZl2BnfwFjXTzMn3VTCFgQceQSJcGxhTFa24+wcyazNONi6kPu9XAT3X1rUD04od+aw8LujmqQNd39BmWBA99XR7zW2I0NKxBFAW2ioxE+XdNBJy2k+g8olvtp8V95nNNRDkpOziEsvigxG2jsSejBidn
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:53:42.5287 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 256ebda1-7ada-48cc-92dd-08df648dc878
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001654.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6060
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

On ACA v5, record non-fatal BERT GPU banks with the crash context type
and the register block starting at MCA_STATUS, matching the runtime GPU
sections. The boot status context type is kept for boot messages only.
Other ACA versions are unchanged.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Acked-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_bert.c      | 18 +++++++++++-------
 drivers/gpu/drm/amd/ras/core/ras_cper.c      | 12 ++++++++++++
 drivers/gpu/drm/amd/ras/core/ras_cper.h      |  5 +++++
 drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c |  9 +++++++++
 4 files changed, 37 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_bert.c b/drivers/gpu/drm/amd/ras/core/ras_bert.c
index 280db0abf899..a77d6bd7780e 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_bert.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_bert.c
@@ -381,10 +381,12 @@ static int ras_bert_record_section(struct ras_core_context *ras_core,
 	}
 
 	ras_bert_fill_boot_ctx(&ctx, gdata);
-	ctx.reg_ctx_type = CPER_CTX_TYPE__BOOT;
-	data_size = min_t(u32, data_size, sizeof(ctx.regs));
-	ctx.reg_arr_size = data_size;
-	memcpy(ctx.regs, regs, data_size);
+	if (!ras_cper_fill_bank_ctx(ras_core, &ctx, bank.regs)) {
+		ctx.reg_ctx_type = CPER_CTX_TYPE__BOOT;
+		data_size = min_t(u32, data_size, sizeof(ctx.regs));
+		ctx.reg_arr_size = data_size;
+		memcpy(ctx.regs, regs, data_size);
+	}
 
 	ras_log_ring_add_log_event(ras_core, RAS_LOG_EVENT_BOOT, &ctx, sizeof(ctx), NULL);
 
@@ -418,9 +420,11 @@ static void ras_bert_log_gpu_bank(struct ras_core_context *ras_core,
 
 	memcpy(ctx.section_type, ras_bert_guid_crashdump.b, sizeof(ctx.section_type));
 	ctx.error_severity = gdata->error_severity;
-	ctx.reg_ctx_type = CPER_CTX_TYPE__BOOT;
-	ctx.reg_arr_size = data_size + sizeof(bank.regs[0]);
-	memcpy(ctx.regs, bank.regs, sizeof(ctx.regs));
+	if (!ras_cper_fill_bank_ctx(ras_core, &ctx, bank.regs)) {
+		ctx.reg_ctx_type = CPER_CTX_TYPE__BOOT;
+		ctx.reg_arr_size = data_size + sizeof(bank.regs[0]);
+		memcpy(ctx.regs, bank.regs, sizeof(ctx.regs));
+	}
 
 	ras_log_ring_add_log_event(ras_core, RAS_LOG_EVENT_BOOT, &ctx, sizeof(ctx), NULL);
 }
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper.c b/drivers/gpu/drm/amd/ras/core/ras_cper.c
index 29390326283f..ef89ceede7a2 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper.c
@@ -264,6 +264,18 @@ u64 ras_cper_ms_check_info(u64 status)
 	return check_info;
 }
 
+bool ras_cper_fill_bank_ctx(struct ras_core_context *ras_core,
+		struct ras_boot_err_ctx *ctx, const u64 *bank_regs)
+{
+	const struct ras_cper_ip_func *ip_func = ras_core->ras_cper.ip_func;
+
+	if (!ip_func || !ip_func->fill_bank_ctx)
+		return false;
+
+	ip_func->fill_bank_ctx(ctx, bank_regs);
+	return true;
+}
+
 bool ras_cper_get_bank_event(struct ras_core_context *ras_core,
 			     const u64 *bank_regs, enum ras_log_event *event)
 {
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper.h b/drivers/gpu/drm/amd/ras/core/ras_cper.h
index fa5ab0f594c8..8adaeddbbc42 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper.h
@@ -411,12 +411,15 @@ struct ras_event_profile_map {
 	struct ras_cper_profile *profile;
 };
 
+struct ras_boot_err_ctx;
+
 struct ras_cper_ip_func {
 	u8 (*get_sec_rev_major)(const struct ras_cper_guid *sec_type);
 	void (*fill_fru_text)(char *fru_text, size_t len, u32 socket_id);
 	void (*set_latent_err)(struct cper_section_desc *descriptor, bool latent);
 	bool (*boot_notify_kept)(const struct ras_log_info *log);
 	void (*init_profile)(struct ras_cper_profile *profile);
+	void (*fill_bank_ctx)(struct ras_boot_err_ctx *ctx, const u64 *bank_regs);
 	enum ras_log_event (*get_bank_event)(const u64 *bank_regs);
 };
 
@@ -454,6 +457,8 @@ int ras_cper_register_profile(struct ras_core_context *ras_core,
 int ras_cper_unregister_profile(struct ras_core_context *ras_core,
 	enum ras_log_event event);
 u64 ras_cper_ms_check_info(u64 status);
+bool ras_cper_fill_bank_ctx(struct ras_core_context *ras_core,
+	struct ras_boot_err_ctx *ctx, const u64 *bank_regs);
 bool ras_cper_get_bank_event(struct ras_core_context *ras_core,
 			     const u64 *bank_regs, enum ras_log_event *event);
 #endif
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
index 2a4bcdbad470..4587d832f2c6 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
@@ -136,6 +136,14 @@ static void cper_v5_0_init_profile(struct ras_cper_profile *profile)
 		cper_v5_0_fill_boot_section : cper_v5_0_fill_section;
 }
 
+static void cper_v5_0_fill_bank_ctx(struct ras_boot_err_ctx *ctx,
+		const u64 *bank_regs)
+{
+	ctx->reg_ctx_type = CPER_CTX_TYPE__CRASH;
+	ctx->reg_arr_size = CPER_V5_0_REG_COUNT * sizeof(u64);
+	memcpy(ctx->regs, &bank_regs[ACA_REG_IDX__STATUS], ctx->reg_arr_size);
+}
+
 static enum ras_log_event cper_v5_0_get_bank_event(const u64 *bank_regs)
 {
 	u64 status = bank_regs[ACA_REG_IDX__STATUS];
@@ -156,5 +164,6 @@ const struct ras_cper_ip_func ras_cper_func_v5_0 = {
 	.set_latent_err = cper_v5_0_set_latent_err,
 	.boot_notify_kept = cper_v5_0_boot_notify_kept,
 	.init_profile = cper_v5_0_init_profile,
+	.fill_bank_ctx = cper_v5_0_fill_bank_ctx,
 	.get_bank_event = cper_v5_0_get_bank_event,
 };
-- 
2.43.0

