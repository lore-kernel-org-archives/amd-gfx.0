Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 262B1606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YaoCKzpD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B0B8C10E942;
	Mon, 28 Dec 2026 02:53:41 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011067.outbound.protection.outlook.com [52.101.57.67])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ABE8C10E963
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:53:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C1DJOVrXGxcuPX9YN5ru9ubFLCm5psgxifuCSPHQIHiCqIS5Ph3Yt316JVVPDhIfT3EgY1I8b2W74lT/e5c4flUb0ShEoYLFA+OhOHF90U0IirxtfwHipiEj/iWhUDMO7CS91OzclXBfRY1eDIbxwE0gLA6lKFqonMriQurTCDyPkPE2r7f9VzuxDY2svyP8WfSrqUQZCB6dcuvMAvudQ3U3y6Y4HJQT/MIMEBf7S+mTjbt+/6W0QX4VjQhEkioVE4+NgDS74CCJz3/QLv8O9VdWUdO0042NsJBWpUNSXGzQuRE0jJ04SKmaJbopoTs0Y5fNChuu125mxbvM/sHuGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TSeSbLDlY8qsVi2RSRE4ASqhClO7UumN51HJ8AvoI8g=;
 b=ICUrVJ8llfb27jcKm/wBbWJzFRnspD1ro6u1eqyIqJRG3U5DzxAHBK29a0hzsCcpF1wIMMYf8wxGam32qS8FMo3hqKj2e5b2/s3BUS32m4Qwk8exD6m3yOudsXjZDcXc+cDognDGyzT2ksWkgOgp+K9eYC7FRMWQlRAEVb1iN8ckBk6CV5Bb6eq0TfWIBhF9+WjGXhLtdnzVmnFtvWR/znlMU2Q9W1h/YN2iqKq9e+WZt+H1WZcuKv9W0vAyd/lMiPYDYl4t2A7BNroG6Yhq6ko1yl1rTHzbUPG9upzrHoJXAGinN6Tggvcxi7D9lQI8pPYNsXKuZruh62tqR6M83g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TSeSbLDlY8qsVi2RSRE4ASqhClO7UumN51HJ8AvoI8g=;
 b=YaoCKzpDn+LVCxWKhCeX54k9BL63F2ySTWSbW5vLXyjubaEHvMFC1t38ma7JkkA9ae9ibqpR9g9XxKxtKMS4D8oFUBk+c77P0/vHd6C/9M9/1eat6GymR5cYS8zcNd2YL8jnI5iv+Chfwv0Mtp7BNDIfdX3oozzC25wZ7829HBc=
Received: from PH0PR07CA0087.namprd07.prod.outlook.com (2603:10b6:510:f::32)
 by DS0PR12MB7827.namprd12.prod.outlook.com (2603:10b6:8:146::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:53:27 +0000
Received: from MW3PEPF00001657.namprd21.prod.outlook.com
 (2603:10b6:510:f:cafe::93) by PH0PR07CA0087.outlook.office365.com
 (2603:10b6:510:f::32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:53:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001657.mail.protection.outlook.com (10.167.249.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:53:27 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:53:24 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 04/38] drm/amd/ras: name ACA v5 bank registers per soc v1_0
 layout
Date: Mon, 28 Dec 2026 10:51:02 +0800
Message-ID: <20261228025136.2488454-4-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001657:EE_|DS0PR12MB7827:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a4ddbab-8915-41e6-7526-08df648dbf48
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|261223233116899003|376014|36860700016|1800799024|11063799006|56012099006|6133799003|3023799007|22082099003|18002099003|260925022911599003|260925021911599003|260925021311599003|261021123027099003|261102123227099003|261021121427099003|261022075727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: XI7+fLQyt8+WEZwUNrWNVUE/c9Qc3+A0HPX2kbemvg6ifXJok/npjtCWCph7oubdrkN0BWFsY8BQ3DH9rAhdaG/syljPTha5nahkAtht0nMOYFF8XGJOL4hj1ZuLnqcQHMr+0laAyI/xLjiW+ZxffKTcrINddEF2/c1xtAel9kmjOeqGADXzswoES7TjttTzuna0FDwKO0OxYS2Zb02UdjAsJflI4daQSIvrjY6Pf1Mbx6VHCT7Sw2n/ISdGWP1571AsF/pBMVxCKS+5F7b3gE2RGPfcTnsj0ybq3cH5VB5YEc+/DzxRYM4ocXPFdzPrJ0o+EjiPPzxyks1tZeEQnTGVGxC2X4OVPM7efPGiiUp2NEF8HC9mP65v92upKC8HM55d7wc7+4TGfsMnUumoNZ7o17zZNbDuPIQxvgO3vhsqVHaLWrI9jEyYaYS/3BEo/E6Hb7YSFrUEW+vg3iYv8yvVE+SAoY4SUt5OTSlELyf8Uxh75MqAToMwg3dsFVVa5H6oGZtjW+APulRprZiMVVJSD0iLxmg2ve48B9ro8khGIIF+4S9F4YRjBkh/6TjVc2T59AOJZjsFf4lvT7+InXd+7Kujc6uSWSLq3w6M9oJgI3Jjx/8j1raMPeXaYZ7GIBNsh/0IMWkfBnOZVjPMCpiCwo35GcxvFly2qcV3uFTf2NzZbA9oykqdXnGeE1X2AIa38VMtJp+eb1pbtxrfnA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(261223233116899003)(376014)(36860700016)(1800799024)(11063799006)(56012099006)(6133799003)(3023799007)(22082099003)(18002099003)(260925022911599003)(260925021911599003)(260925021311599003)(261021123027099003)(261102123227099003)(261021121427099003)(261022075727099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /ba6lj/JgKNjTt8gwYV+jRDvjcp7eqmj3kAS4Bmff5mrn7qaXJL0Hnw7ogoWtGwfxe6K1zMByzs9r+sRKgBrMMA6NoGeIvNw5Hk1cmwSSVc4pPk7b/5aHbpkhe6a47FLeVaduU+U7pEX0tUULHS/XvqpOUHBHq5lNuMaEzqb6bri3KrPOMFy/uhmVhyvPjMIcWXVPHKKM7QLAjdublIBiRQCQ4QcMSzHGjWiuGsrONadxaEwdZgO6tw4LljAKFhIhAP+WUaSnhdvEra1zmmeYEK7l5EMap/ob1l5TlA0g8563vYZYUfzE5CyEA8zg7OolH6mIqgQWgnjLtq2uilCq1yBNYIIuJ7J9chSgj7BJULV+aFHXMQZ/UsdKS8SYTdfa/G70uh0cuR7XUR9LqK6mZgdOmQc74FfKWuj76S12RPmIqXt2Hkdgk01KP2cmfDm
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:53:27.0879 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a4ddbab-8915-41e6-7526-08df648dbf48
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001657.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7827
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

On ACA v5 bank register offset 10 is MISC1, not the control mask. Let
the ACA IP provide its own register name table for bank logging and
use it on v5 so the logged register names match the bank layout.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Acked-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/aca.c      | 17 +++++++++++------
 drivers/gpu/drm/amd/ras/core/aca.h      |  7 +++++++
 drivers/gpu/drm/amd/ras/core/aca_v5_0.c | 15 +++++++++++++++
 drivers/gpu/drm/amd/ras/core/aca_v5_0.h |  2 ++
 4 files changed, 35 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/aca.c b/drivers/gpu/drm/amd/ras/core/aca.c
index dafb9816905e..cfd687dd0217 100644
--- a/drivers/gpu/drm/amd/ras/core/aca.c
+++ b/drivers/gpu/drm/amd/ras/core/aca.c
@@ -33,10 +33,7 @@
 
 #define blk_name(block_id) ras_core_get_ras_block_name(block_id)
 
-static struct aca_regs_dump {
-	const char *name;
-	int reg_idx;
-} aca_regs[] = {
+static const struct aca_reg_name aca_regs[] = {
 	{"CONTROL",		ACA_REG_IDX__CTL},
 	{"STATUS",		ACA_REG_IDX__STATUS},
 	{"ADDR",		ACA_REG_IDX__ADDR},
@@ -112,8 +109,16 @@ static void aca_bank_log(struct ras_core_context *ras_core,
 			 int idx, int total, struct aca_bank_reg *bank,
 			 struct aca_bank_ecc *bank_ecc)
 {
+	const struct ras_aca_ip_func *ip_func = ras_core->ras_aca.ip_func;
+	const struct aca_reg_name *regs = aca_regs;
+	u32 nr_regs = ARRAY_SIZE(aca_regs);
 	int i;
 
+	if (ip_func && ip_func->reg_names) {
+		regs = ip_func->reg_names;
+		nr_regs = ip_func->reg_name_num;
+	}
+
 	if (ras_core_is_ce_log_disabled(ras_core) &&
 	   bank->ecc_type == RAS_ERR_TYPE__CE &&
 	   !bank_ecc->de_count)
@@ -123,11 +128,11 @@ static void aca_bank_log(struct ras_core_context *ras_core,
 		"{%llu}" RAS_HW_ERR "Accelerator Check Architecture events logged\n",
 		bank->seq_no);
 	/* plus 1 for output format, e.g: ACA[08/08]: xxxx */
-	for (i = 0; i < ARRAY_SIZE(aca_regs); i++)
+	for (i = 0; i < nr_regs; i++)
 		RAS_DEV_INFO(ras_core->dev,
 			"{%llu}" RAS_HW_ERR "ACA[%02d/%02d].%s=0x%016llx\n",
 			bank->seq_no, idx + 1, total,
-			aca_regs[i].name, bank->regs[aca_regs[i].reg_idx]);
+			regs[i].name, bank->regs[regs[i].reg_idx]);
 
 	if (ACA_REG_STATUS_SCRUB(bank->regs[ACA_REG_IDX__STATUS]))
 		RAS_DEV_INFO(ras_core->dev,
diff --git a/drivers/gpu/drm/amd/ras/core/aca.h b/drivers/gpu/drm/amd/ras/core/aca.h
index 3d356fc1a2f2..a2d64c4f20c1 100644
--- a/drivers/gpu/drm/amd/ras/core/aca.h
+++ b/drivers/gpu/drm/amd/ras/core/aca.h
@@ -152,11 +152,18 @@ struct aca_block {
 	struct aca_block_ecc ecc;
 };
 
+struct aca_reg_name {
+	const char *name;
+	int reg_idx;
+};
+
 struct ras_aca_ip_func {
 	uint32_t block_num;
 	const struct aca_block_info **block_info;
 	u64 (*aca_parse_ras_caps)(struct ras_core_context *ras_core);
 	int (*fill_rma_bank)(struct ras_core_context *ras_core, struct aca_bank_reg *bank);
+	const struct aca_reg_name *reg_names;
+	u32 reg_name_num;
 };
 
 struct ras_aca {
diff --git a/drivers/gpu/drm/amd/ras/core/aca_v5_0.c b/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
index 5740974943cb..76a189c60f7c 100644
--- a/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
+++ b/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
@@ -462,9 +462,24 @@ static int aca_fill_rma_bank_v5_0(struct ras_core_context *ras_core, struct aca_
 	return 0;
 }
 
+static const struct aca_reg_name aca_v5_0_regs[] = {
+	{"CONTROL",		ACA_REG_IDX__CTL},
+	{"STATUS",		ACA_REG_IDX__STATUS},
+	{"ADDR",		ACA_REG_IDX__ADDR},
+	{"MISC",		ACA_REG_IDX__MISC0},
+	{"CONFIG",		ACA_REG_IDX__CONFG},
+	{"IPID",		ACA_REG_IDX__IPID},
+	{"SYND",		ACA_REG_IDX__SYND},
+	{"DESTAT",		ACA_REG_IDX__DESTAT},
+	{"DEADDR",		ACA_REG_IDX__DEADDR},
+	{"MISC1",		ACA_V5_REG_IDX__MISC1},
+};
+
 const struct ras_aca_ip_func ras_aca_func_v5_0 = {
 	.block_num = ARRAY_SIZE(aca_block_info_v5_0),
 	.block_info = aca_block_info_v5_0,
 	.aca_parse_ras_caps = aca_parse_ras_caps_v5_0,
 	.fill_rma_bank = aca_fill_rma_bank_v5_0,
+	.reg_names = aca_v5_0_regs,
+	.reg_name_num = ARRAY_SIZE(aca_v5_0_regs),
 };
diff --git a/drivers/gpu/drm/amd/ras/core/aca_v5_0.h b/drivers/gpu/drm/amd/ras/core/aca_v5_0.h
index 7f2c296de0b2..06917dc95bce 100644
--- a/drivers/gpu/drm/amd/ras/core/aca_v5_0.h
+++ b/drivers/gpu/drm/amd/ras/core/aca_v5_0.h
@@ -58,5 +58,7 @@
 
 #define ACA_V5_REG_SYND_ERRORINFORMATION(x)	ACA_V5_REG__FIELD(x, 17, 0)
 
+#define ACA_V5_REG_IDX__MISC1			10
+
 extern const struct ras_aca_ip_func ras_aca_func_v5_0;
 #endif
-- 
2.43.0

