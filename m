Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0A8606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WgTQfgzN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 46B6410EC9C;
	Mon, 28 Dec 2026 02:54:12 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013004.outbound.protection.outlook.com
 [40.93.201.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E09110EB22
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:54:05 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zKLMsuFCy7k6pzD7mtTOchL9y1TdnWXsuxT3NA1Wu7eoBjifkwzq2fxp+yITiEm2aCJRRO6LZ+2YsiSjiOmurFC8fsqNkuRgiyA2PA6xRE4xNwJu/ga3YtHvgDCx9IwhgQ/gHtt8Qx+qvG3XGpGhN8DuCjGFimjs3U/0G/gGFnjN9Ku0ajPseR4QJ9rPJO6ka5BWn+xhsmxA2yA+yRK07YrKq8eBRhqZLfJ53xXlKcvIg7NGT6PCNsBAGi7jpUTyb6aPaZBf4+mwSZFH7OO5vu0Lr94pE5PdUlRYavj1OrGA2bkt9s0hfX8oUlCn6uSpf2swowFc67t1+A8Nerd5iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jVf42W4uPevarjY3z9Op4ZpHeOGoHH4K4FuIWAjHtWA=;
 b=e3l6N2TOZTGYL9K+oeuXjp6eX3VXocQcQRNRxc2BUD0sZUPTwWOTxmaXsUvdxbyor0zjsqoziyn4ze9lkBZoeb42r39aR/tkgE7iJ8w/mfhJn0Ndb3melHaPy+2CQdnXQRu0atxSwHy0aQvUVPJKNSk7lS0QmUvQ/ZKsN2iYcBGqLH67Q/7CqhqVV0B1cY6++R/RfO/81Dl1YXhacYq1oufTIxRX8kqYcnxpAJylRyMX3WKCvLBj3nB03Q0SIkoIDCEn1R+ZWumU1LWB8GjF9D091ZHQJj10ux69SNXRB0BuOC6KuVhK8Y35jD3ezWvESqTbZY0PF+CJqfYWPY42tg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jVf42W4uPevarjY3z9Op4ZpHeOGoHH4K4FuIWAjHtWA=;
 b=WgTQfgzNrqk+XCyMJXTHnmkk8oIVX8L61C744Cg9r8WdYmhG9KI1AxpDYAaRryQYjjKEoNUpr0dJCtAaVWVpCM4mdr4SSkGzUVVf6S5pcb34T4BHq9EBIt00qzWa3qO5KXgcI6tKJPKjZJ07VoSrP/Fd51o5mu8nvB+DSG1AyTs=
Received: from MW4PR04CA0094.namprd04.prod.outlook.com (2603:10b6:303:83::9)
 by SJ1PR12MB6266.namprd12.prod.outlook.com (2603:10b6:a03:457::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:53:56 +0000
Received: from MW3PEPF00001656.namprd21.prod.outlook.com
 (2603:10b6:303:83:cafe::4c) by MW4PR04CA0094.outlook.office365.com
 (2603:10b6:303:83::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:53:56 +0000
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
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:53:56 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:53:53 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 17/38] drm/amd/ras: restore aggregated GFX MCA banks on ACA v5
Date: Mon, 28 Dec 2026 10:51:15 +0800
Message-ID: <20261228025136.2488454-17-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001656:EE_|SJ1PR12MB6266:EE_
X-MS-Office365-Filtering-Correlation-Id: fa5bf250-fb69-4358-c9dd-08df648dd0f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|23010399003|82310400026|261223233116899003|1800799024|22082099003|18002099003|10067099003|261021121427099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261026135527099003|261026121527099003|261026140227099003|261022075727099003|261026130827099003|261022115727099003|261022113327099003|261009223027099003|261022105027099003|261028144727099003|261102123227099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: y82Y51EVEYzneT3Iicy/iTEHq21G6HreFWma0OU69vZJV3IlSz8BHIg6JQYXMd62Z8PpRDi29TnBbSbfajgEKDh+a2kh9XoQCjEu/a0DZaSQtDunte4Bu9XctxY9S+3apeB+RCHu4LrzyiaL5ipt0hRcu4flakIhj7tX6988XdSFvIfrBGsHfiBPxmzpnZJ523UezTuOHFPy0IxcosHbRlJgPO/9CV2NBSU3BHseOIrEla1dbA3tcLTE92lHeEHmY4aPST11Dz228V0rXxcMFMh+8xeMsBfoqV4SO7zcnEl8/SLQXFdVOJ459HedIQ40CGAfmZMPxpwX1cW+2bTjTaWwkVTcfBxR39EMd+TjSdUbkyyJtmAs26hVTmu1RsCEfS8i8DCSE6SiO66ARKx32XRAKdtgg4zxsqubZ1iObyjcic1JX/Y2tXzjAI2A1bYPDVioGw0W6XjYnyKHTlffCUdQwmrQ4OkELzNlfrQt+WJF9i+vs3t55ZsMqqE+FlgpFR3OKGT3JGNrlM7yh39zEj1/P/DAGwzKJdv4W2n+TQxHxdI+a6A6gjZGnrFmjKIDuCWZpfAruxNb38z4w1335UYVoxhaeImmRGPtjMJI0cwlB5DnOhMb4QDxi57ULvuP3e0/74Pag0MzvJF8y/GYzO3cBFgLtXhlv8TBH8yhpHeU4R/6lbOb2h26nkfFJgxuDnyhRluQFcD0ZuFCJD8IJA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(23010399003)(82310400026)(261223233116899003)(1800799024)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261026135527099003)(261026121527099003)(261026140227099003)(261022075727099003)(261026130827099003)(261022115727099003)(261022113327099003)(261009223027099003)(261022105027099003)(261028144727099003)(261102123227099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: kAoYEmdwOY1k16dw86PIZRkl0T+ACj8kgGcPWoPRRuaBfGqDjXCXeXLjFNVvdWP8HYVBQDvaI6Yr4CbbigSsicuk8JQEyD2gUL+5v+l5P5sz2zmTe9VTFw6e/u/efvP06w36ry/tIjYmgzA7J1y/TYo1H8kKz4oAVcwAxOo2G5NumjvFkalX8awgmI5hoVZc06l9nS/sfrWOBKwRpk9L5Xii9zWWfdOyCchgFOTEdX81Gl74oiVGDw3rqouLlrU4xWUN1X39xmJlJxKUp8Ai/m24W5ZP9c0OTLg1OwqufG1We8nosCBOLOAEZYNrmHDCpkzrbHCtZqGP/Aa1n7Q4bqp3d0ImvI7wTINU/fE584ZaGPhYwOBCu/lbDkdLwv4dk0Z4zUmEunzMjd4GGD76QnE/82XjyFVo0V6ABGKvHfYZo/1DcNP++KxJqwShO6vG
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:53:56.8163 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fa5bf250-fb69-4358-c9dd-08df648dd0f6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001656.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6266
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

GFX MCA errors are reported through a shared MP5 bank whose SYND and
IPID carry aggregation data, with the original GFX values kept in SYND1
and SYND2. Restore them as described in the soc v1_0 RAS spec so the CPER
carries the GFX register values, and count the error against the GFX or
SDMA block that raised it.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Acked-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/aca_v5_0.c      | 55 ++++++++++++++++++--
 drivers/gpu/drm/amd/ras/core/aca_v5_0.h      |  1 +
 drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c | 14 +++++
 3 files changed, 67 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/aca_v5_0.c b/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
index 76a189c60f7c..8e71af46aadf 100644
--- a/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
+++ b/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
@@ -30,6 +30,13 @@
 	{ACA_ECC_HWIP__##ip, hwid, acatypes, ARRAY_SIZE(acatypes)}
 
 #define ACA_GFX_XCD_HWID  0x2E2
+#define ACA_MP5_HWID      0x01
+#define ACA_AGGR_ERRCODEEXT  0x3E
+#define ACA_AGGR_SYND_CODE   0x0018
+#define ACA_AGGR_DIE_AID     1
+#define ACA_AGGR_DIE_XCD     2
+#define ACA_AGGR_SDMA_TYPE   0x11
+
 struct ras_aca_hwip_v5 {
 	enum aca_ecc_hwip hwip;
 	const u32 hwid;
@@ -74,13 +81,52 @@ static struct ras_aca_hwip_v5 aca_hwip_maps[] = {
 	ACA_HWIP_MAP(MPRAS,    0x12,  mpras_aca_types),
 };
 
+/*
+ * Firmware aggregates GFX MCA errors into a shared MP5 bank and overwrites
+ * SYND/IPID with aggregation data, so the bank looks like an MP5 error. The
+ * original GFX SYND and IPID fields are kept in SYND1/SYND2; restore them so
+ * the error is reported and counted against the GFX IP that raised it.
+ */
+bool aca_v5_0_restore_aggr_bank(const u64 *regs, u64 *synd, u64 *ipid)
+{
+	u64 status = regs[ACA_REG_IDX__STATUS];
+	u64 synd2 = regs[ACA_REG_IDX__SYND2];
+
+	if (ACA_V5_REG_IPID_HARDWAREID(regs[ACA_REG_IDX__IPID]) != ACA_MP5_HWID ||
+	    ACA_V5_REG_STATUS_ERRORCODEEXT(status) != ACA_AGGR_ERRCODEEXT ||
+	    !ACA_V5_REG_STATUS_SYNDV(status) ||
+	    (regs[ACA_REG_IDX__SYND] & 0xffff) != ACA_AGGR_SYND_CODE)
+		return false;
+
+	*synd = regs[ACA_REG_IDX__SYND1];
+	*ipid = (regs[ACA_REG_IDX__IPID] &
+		 ~(GENMASK_ULL(55, 48) | GENMASK_ULL(31, 8))) |
+		((synd2 & 0xff) << 48) | (synd2 & GENMASK_ULL(31, 8));
+
+	return true;
+}
+
+static enum aca_ecc_hwip aca_get_aggr_bank_hwip(u64 ipid)
+{
+	switch (ACA_V5_REG_IPID_INSTANCEIDHI(ipid)) {
+	case ACA_AGGR_DIE_AID:
+		return ACA_ECC_HWIP__GFX;
+	case ACA_AGGR_DIE_XCD:
+		return ACA_V5_REG_IPID_ACATYPE(ipid) == ACA_AGGR_SDMA_TYPE ?
+		       ACA_ECC_HWIP__SDMA : ACA_ECC_HWIP__GFX;
+	default:
+		return ACA_ECC_HWIP__MP5;
+	}
+}
+
 static void aca_decode_bank_info(struct aca_block *aca_blk,
 			struct aca_bank_reg *bank, struct aca_ecc_info *info)
 {
-	u64 ipid;
+	u64 ipid, synd;
 	u32 instidhi, instidlo;
 
-	ipid = bank->regs[ACA_REG_IDX__IPID];
+	if (!aca_v5_0_restore_aggr_bank(bank->regs, &synd, &ipid))
+		ipid = bank->regs[ACA_REG_IDX__IPID];
 	info->hwid = ACA_V5_REG_IPID_HARDWAREID(ipid);
 	info->mcatype = ACA_V5_REG_IPID_ACATYPE(ipid);
 
@@ -96,12 +142,15 @@ static bool aca_check_bank_hwip(struct aca_bank_reg *bank, enum aca_ecc_hwip typ
 {
 	struct ras_aca_hwip_v5 *hwip = NULL;
 	u32 hwid, acatype;
-	u64 ipid;
+	u64 ipid, synd;
 	int i, t;
 
 	if (!bank || (type == ACA_ECC_HWIP__UNKNOWN))
 		return false;
 
+	if (aca_v5_0_restore_aggr_bank(bank->regs, &synd, &ipid))
+		return aca_get_aggr_bank_hwip(ipid) == type;
+
 	ipid = bank->regs[ACA_REG_IDX__IPID];
 	hwid = ACA_V5_REG_IPID_HARDWAREID(ipid);
 	acatype = ACA_V5_REG_IPID_ACATYPE(ipid);
diff --git a/drivers/gpu/drm/amd/ras/core/aca_v5_0.h b/drivers/gpu/drm/amd/ras/core/aca_v5_0.h
index 06917dc95bce..9de3bb434238 100644
--- a/drivers/gpu/drm/amd/ras/core/aca_v5_0.h
+++ b/drivers/gpu/drm/amd/ras/core/aca_v5_0.h
@@ -61,4 +61,5 @@
 #define ACA_V5_REG_IDX__MISC1			10
 
 extern const struct ras_aca_ip_func ras_aca_func_v5_0;
+bool aca_v5_0_restore_aggr_bank(const u64 *regs, u64 *synd, u64 *ipid);
 #endif
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
index b177c8812247..3766058e0872 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
@@ -23,6 +23,7 @@
  */
 #include "ras.h"
 #include "ras_cper_v5_0.h"
+#include "aca_v5_0.h"
 
 #define CPER_V5_0_SEC_FLAG_LATENT_ERR	BIT(5)
 
@@ -149,6 +150,17 @@ static void cper_v5_0_fill_section_hdr(struct ras_core_context *ras_core,
 		section->error_info.valid_bits |= CPER_V5_0_ERR_INFO_VALID_FRU_PN;
 }
 
+static void cper_v5_0_restore_aggr_regs(u64 *reg_dump, const u64 *bank_regs)
+{
+	u64 synd, ipid;
+
+	if (!aca_v5_0_restore_aggr_bank(bank_regs, &synd, &ipid))
+		return;
+
+	reg_dump[ACA_REG_IDX__SYND - ACA_REG_IDX__STATUS] = synd;
+	reg_dump[ACA_REG_IDX__IPID - ACA_REG_IDX__STATUS] = ipid;
+}
+
 static int cper_v5_0_fill_section(struct ras_core_context *ras_core,
 		void *section, struct ras_log_info *log, enum ras_cper_severity sev)
 {
@@ -169,6 +181,7 @@ static int cper_v5_0_fill_section(struct ras_core_context *ras_core,
 	sec->context.reg_arr_size = sizeof(sec->context.reg_dump);
 	memcpy(sec->context.reg_dump, &regs[ACA_REG_IDX__STATUS],
 	       sizeof(sec->context.reg_dump));
+	cper_v5_0_restore_aggr_regs(sec->context.reg_dump, regs);
 
 	return 0;
 }
@@ -207,6 +220,7 @@ static void cper_v5_0_fill_bank_ctx(struct ras_boot_err_ctx *ctx,
 	ctx->reg_ctx_type = CPER_CTX_TYPE__CRASH;
 	ctx->reg_arr_size = CPER_V5_0_REG_COUNT * sizeof(u64);
 	memcpy(ctx->regs, &bank_regs[ACA_REG_IDX__STATUS], ctx->reg_arr_size);
+	cper_v5_0_restore_aggr_regs(ctx->regs, bank_regs);
 }
 
 static enum ras_log_event cper_v5_0_get_bank_event(const u64 *bank_regs)
-- 
2.43.0

