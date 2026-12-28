Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BCCD606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zX5u7TM/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2A6AF10EC0C;
	Mon, 28 Dec 2026 02:54:22 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010008.outbound.protection.outlook.com [52.101.46.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4D40710EB22
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:54:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KMMJMQ1/GW0BVNZ63Nvzkej6r1HRiXapl64UH0PpGS+VHgJw8zJmwqngrZ9JTXVrx11epQs6pN/tQApvW/mwIXNE5o5Cu2fGqhSWyCjwFZWvkj3ipbwN5+Kp6hzeWjjV+wMAC7SPXXqI7iOlkcEZHDML9NvwwFZZXPu5o/C3NK1Hy5/waTV3LAELxaOiz4SL6GgHg/1ZPDorkRSIalTrS4ckRknQtlu+SQVTFOYNybPEB9KDlTcEFTcDAxsZ1wssBJbMuJ5szixO0nolrx6QwmbewzL1uKE50z7ew8dQDPowN4+UOhdGmhf6a4+vuQdJSex5UpLaMeTXM+D0qiXKJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zulwQImRZLk8tA4M4CQnsMT3V0vN2gK/0NV9XK7II0g=;
 b=BKoQpCeuKUHpucXlMvMcPtQqc9it09tgPlvLIb5wCeJugMgC0Byc/aIJqGtaISbDz2ZqHtOKvIvLiylM2gY/oznBrVxg//okbLT1AySdjF+p678TBu9dAnIYenkB9AVXDHtrmXiqUZyjuCxAiaaLVsfNqrzJDj5uddi2WqudV/ELKu8VZpRwKLJKNTW7OuH3SQHYXTKlVR+ns/m1F1f4akbKAZwtZtkdr9tIjI0in8MW8qvoDfIetyiOJYtZFYwyUc0lB/riCwYSCD79c2EWi+5uAWSvBevKhRLiNrdoOOWc2mivFWYc3aKiVomfbXcyd1CCDzMHkUsdQDzop43kgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zulwQImRZLk8tA4M4CQnsMT3V0vN2gK/0NV9XK7II0g=;
 b=zX5u7TM/4T+K+875eaM0Eb4niEeQAa3ZeYw37A4ZEBXKeWftBcsOiSapulIUxtvytV7sGjE4uGbwoW3cLGfzhrjb/k3yTd1l86D1dLHFuZVF4Ef0CZo+3hOlrm/j47CnAaBPpAgzWg1Axr0WjSl/MbTufD7bjSEaQo2LaRI+BBc=
Received: from MW4PR04CA0109.namprd04.prod.outlook.com (2603:10b6:303:83::24)
 by SJ5PPF0170DF9F2.namprd12.prod.outlook.com
 (2603:10b6:a0f:fc02::985) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:54:07 +0000
Received: from MW3PEPF00001656.namprd21.prod.outlook.com
 (2603:10b6:303:83:cafe::80) by MW4PR04CA0109.outlook.office365.com
 (2603:10b6:303:83::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:54:06 +0000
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
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:54:06 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:54:01 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 21/38] drm/amd/ras: lay out ACA v5 CPER registers starting at
 CTL
Date: Mon, 28 Dec 2026 10:51:19 +0800
Message-ID: <20261228025136.2488454-21-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001656:EE_|SJ5PPF0170DF9F2:EE_
X-MS-Office365-Filtering-Correlation-Id: e63fa869-cee1-4cb6-fbf4-08df648dd6df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|261223233116899003|376014|36860700016|23010399003|1800799024|11063799006|56012099006|261009223027099003|6133799003|3023799007|18002099003|22082099003|261022113327099003|261022105027099003|261022075727099003|261102123227099003|261028144727099003|261026130827099003|261021135927099003|261021123027099003|261022115727099003|261026135527099003|261026121527099003|261026140227099003|261021133027099003|261021130227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 0zsRNBJJUdvKVpAv2TZD8Pjv99BRSvGR3zFBxNHPvqLFQTsbAAn/4gvdbWSQeBKUYjFFUOnN8KBprgSqN0DEkPU/jz0xmQHMBBJUKi2wBjcMEkz5Qo5cQ/z8ranbRBp7CIJYR+T7EkriaNPcNWhaljrh6piZ8K69DDt+2j/3rwWqY5Q9l8Z5kVQLeXJYjhDH/4RTlDWdbdBs7aGk8R0F5OYMc87zNSY76EhDqYq6Ka/SyraULahmeywrZ3a5xx4RhR8uL/nIY0W/NUt3u9xv+cxOcYCeaRTJJJnd9V5yru3EUUQ3t954ugjtx3X9TN2P9DSB8P/tLCClLAXX7tY8RBBNeHgvixKlAgFOry5Yk31oucaTJmbyhzu1JRB81yC0Z3gQAmifF+6vIwXoKDtEm4TBp7/W2gxU+Q3aLOek5p0nn5zgD5YA+zEv8zaCvHf8BYcylsvo4Z2ml361XMJKIu+H15JRer2ZAymwLHtsfq7Rk+++pHpentDfQnc3d6v6WXF+UFEVU4Dy/8AzeQaCK6owsieGvDlFjpBXsh+aN+KW7jcgRJgpTtIS4U98K+8vREZZkDn4x/jwTeNHtR2nYlyh5TvkPf5rEm9OslJ8S7KcsfKhUYWT6S4CXYcnUdOZx018QMgPNtsadBgR/ZPEYNTgVEStzgu5mANyo6FfRHhvz6Gaa4+kyI0KlayqnpIL+RPDh2/Rp04U7a037pc4dw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(261223233116899003)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261022113327099003)(261022105027099003)(261022075727099003)(261102123227099003)(261028144727099003)(261026130827099003)(261021135927099003)(261021123027099003)(261022115727099003)(261026135527099003)(261026121527099003)(261026140227099003)(261021133027099003)(261021130227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: yikEy1B4vUA+21ETwuNARUxzr2i3j5zOfgaPeArRfiRTxnfRFBfrrtVU6dDWR5jHteLooO41KjkZIg+OrWhCZqeY3oAWGl8uAq5B7/+2OFyWBOSMk8y6by7lHNENcQGDp2VOeH1Ubw1rcY3aNeB/cMwf3DvPed5cbLDg7JdFl6p9Gq0AGCqTSyAK58iV6kCqtLpn/oyaO8HJo4rPk/3+vzHxJyofG2zivwrBubge1eQNVUpsHwSLq3Nu6QiTexwzRBaqHTcaqvGzdHsBv5bcwcd0DDil6hJJTiL0Uxf66vfh+UWlL4fY//YbmFQcjxo2Zj/i0Z7YrbAeVo2r+4VqIqBFUnCQZWo5x6yZ40+L3Swn7rPVeM4WmSKarbt7VNvYRiaQQDxYFOreeRyI58viLuAHHkmoVJhr2hSTGT+7+IU6VCopjeUUmy50kc6uTOvh
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:54:06.6692 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e63fa869-cee1-4cb6-fbf4-08df648dd6df
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001656.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF0170DF9F2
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

Fill the ACA v5 CPER register array with 16 entries starting at CTL:
CTL, STATUS, ADDR, MISC0, CONFIG, IPID, SYND, DESTAT, DEADDR, MISC1,
SYND1 and SYND2, with the remaining slots zeroed, so CPER decoders can
parse the bank without a version-specific layout. ACA v1 CPER output is
unchanged.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Acked-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c | 27 ++++++++++++--------
 drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.h |  2 +-
 2 files changed, 18 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
index 3766058e0872..bd573df39938 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
@@ -150,15 +150,24 @@ static void cper_v5_0_fill_section_hdr(struct ras_core_context *ras_core,
 		section->error_info.valid_bits |= CPER_V5_0_ERR_INFO_VALID_FRU_PN;
 }
 
-static void cper_v5_0_restore_aggr_regs(u64 *reg_dump, const u64 *bank_regs)
+/* CTL_MASK and the TRANS* slots after SYND2 have no ACA v5 source */
+static void cper_v5_0_fill_reg_dump(u64 *reg_dump, const u64 *bank_regs)
 {
 	u64 synd, ipid;
 
+	memset(reg_dump, 0, CPER_V5_0_REG_COUNT * sizeof(u64));
+	memcpy(reg_dump, bank_regs, (ACA_REG_IDX__SYND + 1) * sizeof(u64));
+	reg_dump[7] = bank_regs[ACA_REG_IDX__DESTAT];
+	reg_dump[8] = bank_regs[ACA_REG_IDX__DEADDR];
+	reg_dump[9] = bank_regs[ACA_V5_REG_IDX__MISC1];
+	reg_dump[10] = bank_regs[ACA_REG_IDX__SYND1];
+	reg_dump[11] = bank_regs[ACA_REG_IDX__SYND2];
+
 	if (!aca_v5_0_restore_aggr_bank(bank_regs, &synd, &ipid))
 		return;
 
-	reg_dump[ACA_REG_IDX__SYND - ACA_REG_IDX__STATUS] = synd;
-	reg_dump[ACA_REG_IDX__IPID - ACA_REG_IDX__STATUS] = ipid;
+	reg_dump[ACA_REG_IDX__SYND] = synd;
+	reg_dump[ACA_REG_IDX__IPID] = ipid;
 }
 
 static int cper_v5_0_fill_section(struct ras_core_context *ras_core,
@@ -179,9 +188,7 @@ static int cper_v5_0_fill_section(struct ras_core_context *ras_core,
 
 	sec->context.reg_ctx_type = CPER_CTX_TYPE__CRASH;
 	sec->context.reg_arr_size = sizeof(sec->context.reg_dump);
-	memcpy(sec->context.reg_dump, &regs[ACA_REG_IDX__STATUS],
-	       sizeof(sec->context.reg_dump));
-	cper_v5_0_restore_aggr_regs(sec->context.reg_dump, regs);
+	cper_v5_0_fill_reg_dump(sec->context.reg_dump, regs);
 
 	return 0;
 }
@@ -194,9 +201,10 @@ static int cper_v5_0_fill_boot_section(struct ras_core_context *ras_core,
 
 	cper_v5_0_fill_section_hdr(ras_core, sec);
 	if (ctx->reg_ctx_type == CPER_CTX_TYPE__CRASH &&
-	    ctx->reg_arr_size >= sizeof(u64)) {
+	    ctx->reg_arr_size > ACA_REG_IDX__STATUS * sizeof(u64)) {
 		sec->error_info.valid_bits |= CPER_V5_0_ERR_INFO_VALID_CHECK_INFO;
-		sec->error_info.check_info = ras_cper_ms_check_info(ctx->regs[0]);
+		sec->error_info.check_info =
+			ras_cper_ms_check_info(ctx->regs[ACA_REG_IDX__STATUS]);
 	}
 
 	sec->context.reg_ctx_type = ctx->reg_ctx_type;
@@ -219,8 +227,7 @@ static void cper_v5_0_fill_bank_ctx(struct ras_boot_err_ctx *ctx,
 {
 	ctx->reg_ctx_type = CPER_CTX_TYPE__CRASH;
 	ctx->reg_arr_size = CPER_V5_0_REG_COUNT * sizeof(u64);
-	memcpy(ctx->regs, &bank_regs[ACA_REG_IDX__STATUS], ctx->reg_arr_size);
-	cper_v5_0_restore_aggr_regs(ctx->regs, bank_regs);
+	cper_v5_0_fill_reg_dump(ctx->regs, bank_regs);
 }
 
 static enum ras_log_event cper_v5_0_get_bank_event(const u64 *bank_regs)
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.h b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.h
index 5750447d844e..62226d213e45 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.h
@@ -26,7 +26,7 @@
 #define __RAS_CPER_V5_0_H__
 #include "ras_cper.h"
 
-#define CPER_V5_0_REG_COUNT	(RAS_CPER_ACA_REG_COUNT - RAS_CPER_ACA_REG_STATUS)
+#define CPER_V5_0_REG_COUNT	RAS_CPER_ACA_REG_COUNT
 
 #pragma pack(push, 1)
 
-- 
2.43.0

