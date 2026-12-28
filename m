Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1869C606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=P+ksbyqg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A9D0E10EA82;
	Mon, 28 Dec 2026 02:53:38 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011007.outbound.protection.outlook.com [40.107.208.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C38F210E6DC
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:53:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GHdL38OYNApo+7X9hSNsAwmagdDyoW47Us7zDsks/mWUuA+QoppSbazTfHoLiAtLrhbPZjC3KQYA+DSkTNtRuI7eOfo01EOWC5rKL7N60SGJzjDLoLa3VAmOAnZwvYuR7hmxuZE4qD3CJv0xiaZmVnd+iKekKIdoNktTH3cK2C9h+zvmEGTjlc7GsoMOlAXyUMEG6UXJOUImYBUmIVMdgv1WQLvM0nad3VSjUK2kaDX8mYOpJuNoN7JEr1h1KkMoCSdsssT7FpM6bCV1YgiaEeZ8thGGIa3NddgL0ia0QEOo231PvyhGJ3pA/oxJioqOud9HWpYrlPyMVxaev38XeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L0UbbSYhLBwCkuN6AeosfV4LClWDEdgY9/CPpPhws7M=;
 b=DMGlQc7vzIu1qsiQf8q7UrdoK+I80GA60CkvbKonpiH93i9LhSbTADZ1yCUAhCCf9oOoKEg31fnj9ROh0nH+cOp9qW7VZovFJ7HbvtVbR6SIgv7Prkkg0gPb9BK5xhv4BbTPU/H7b3xbxuwzJ8F8nMSIK5zvqEhJffnkC8/LW6PJB/S4R2CAuxHyjCG7HUPuC1armHqAYImekcujKqKBscPmmro0+W6pUI1c/593TSfBir5A+R5pBRHG7beo9p+/kYnLDYwX8BnZP31+qJQs+/s3x1DBvXQrlbEOptOYAnvjNbdD5UoUtJgJPcAf6LSdnNfR56eLyg//wN0R2lfbqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L0UbbSYhLBwCkuN6AeosfV4LClWDEdgY9/CPpPhws7M=;
 b=P+ksbyqgKVi+Bw5Sb5XoFiDnUnQxYxeYCG2xCN3hmvTJHq1K3pqYfLDdgUKJMRDL8BVoy54h+FnevkdvabwZkdJT/MCJI97/EblJhaQANwk74hFQF0XwjH1tRtd5Av8UR2oaaQ7U91fmBCXkaycn2YCAm7DxrAhEvZ0egYnmm6U=
Received: from PH5P220CA0012.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:34a::9)
 by SJ2PR12MB9116.namprd12.prod.outlook.com (2603:10b6:a03:557::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:53:23 +0000
Received: from MW3PEPF00001652.namprd21.prod.outlook.com
 (2603:10b6:510:34a:cafe::7d) by PH5P220CA0012.outlook.office365.com
 (2603:10b6:510:34a::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend
 Transport; Mon, 28 Dec 2026 02:53:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001652.mail.protection.outlook.com (10.167.249.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:53:23 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:53:20 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>
Subject: [PATCH 02/38] drm/amd/ras: Remove duplicate ACA v5 xgmi block
Date: Mon, 28 Dec 2026 10:51:00 +0800
Message-ID: <20261228025136.2488454-2-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001652:EE_|SJ2PR12MB9116:EE_
X-MS-Office365-Filtering-Correlation-Id: 0959a3e2-36ee-463d-2612-08df648dbcfa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|261223233116899003|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: qqICjpoXoQYrPZMr00b+Z+abpDhVBn+OTUeDjQGCIO6GHpYpL7VMBonpEcZTwwMh9Ru3+DhxIFJRomwPY85+fiEnsJ8WThpHgiYj95kfobvOi4rt8PKIyjaRK5QHpTSZW7mbZGigQOHSRgcZsI/tkIYEIaABaSen3F5FMwjmIzVD5lIF9fLFy0syhav7/gOsgo7TgtOnzsF2yz1vr//csSIyGLeF2B3NTJgr68g9I3m/qpxjMMOcTPlqN1hG8039AmBKX71wAwlKy6iJ9l3IIDZAr1NAuabnklsVWWNd0cxAC15+ZGQnmZqEYO+J5t74dOQ9gb3WviR8R3QuR8hTzjTyUnTGj3r25uU9W20gaFf4q3R9VNu8jPfYju2LUkxl7KoZjnVgWpKUIvfiYv0YYCpDCoFqXcVF6vj93hOuzG4b0aIrOrSBm395msEqIT0fIDu12prr9W6wN597YyvHkUtNHUP2NMZXqUVvWb95/ovYjIJD49LpouYxdF9//U+AkUxEPwL+140GG0wk3c5c7bRtihOK7AABM4U82dh18/phTx4/DSVoWq3uVyf9LvVC7C7R/hZ91JzOB6mLZ94o09U2TCpGQRVbap7gxv97sii897vqeY+CnigANX51uqU2xHzS8mNqAR+wNaZSo+YjaWzY82smJwoKTQAYLve3xNMUsZYf4Z0PQenTNqrky3twqK+wFJ5mIuVOPhpI1+PB7A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 9r1PrY4He/qG46a8aRIKzB8OPUEcQCfOP+mlIFGw+HoUJrz2xWuoxCN0F+BbGRbRI+WBDnhk+k4M07T1NdkNDoUJllj3CvnPBEIe5Hsy2y+/COtyK8iBiss+Aaica9UozQ2kksg+/075eSP4PZjMKjKNbyqU9BQst57dqiSN4EuD4ET6UzPk6okV/wT+JmC/ZaNZHdjVcJsPrfkrNwqWVyYIcVRwbGMHKqa5tghY2EEBQnOjx1uuv76xOpS7MLuZifL6tXg6hgaj8TuqgzN0mBe4Z7XNNr4nXxX6D5QT+a4CPCLtavfErGpoSUSdt+jqeF6JwiPT5xMdgJxwivzrIUG5cClf1pE6EE4pUM58yKBbbDhUPmV/Mc0uv7bWlvYD9ls9BeOv/y1jxCfR2a3ctaAEVtNGw6DYAyK3aHkVRj4AHV9A7o+LVFRs+PT2KuZI
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:53:23.2195 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0959a3e2-36ee-463d-2612-08df648dbcfa
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001652.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9116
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

From: "Stanley.Yang" <Stanley.Yang@amd.com>

Drop duplicate ACA v5 xgmi block, update parse PCS_XGMI banks with
the new aca_parse_pcs_xgmi_bank.

Signed-off-by: Stanley.Yang <Stanley.Yang@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/aca_v5_0.c | 46 +++++++++++--------------
 1 file changed, 20 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/aca_v5_0.c b/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
index 0bc5e375cf12..754ab5762c68 100644
--- a/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
+++ b/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
@@ -251,14 +251,14 @@ static int aca_parse_bank_default(struct ras_core_context *ras_core,
 	return 0;
 }
 
-static int aca_parse_xgmi_bank(struct ras_core_context *ras_core,
-			       struct aca_block *aca_blk,
-			       void *data, void *buf)
+static int aca_parse_pcs_xgmi_bank(struct ras_core_context *ras_core,
+				   struct aca_block *aca_blk,
+				   void *data, void *buf)
 {
 	struct aca_bank_reg *bank = (struct aca_bank_reg *)data;
 	struct aca_bank_ecc *err = (struct aca_bank_ecc *)buf;
-	u64 status, count;
-	int ext_error_code;
+	u64 status;
+	u32 count;
 
 	if (!ras_core || !aca_blk || !data || !buf)
 		return -EINVAL;
@@ -270,17 +270,23 @@ static int aca_parse_xgmi_bank(struct ras_core_context *ras_core,
 	err->bank_info.addr = bank->regs[ACA_REG_IDX__ADDR];
 
 	status = bank->regs[ACA_REG_IDX__STATUS];
-	ext_error_code = ACA_V5_REG_STATUS_ERRORCODEEXT(status);
 
-	count = ACA_V5_REG_MISC0_ERRCNT(bank->regs[ACA_REG_IDX__MISC0]);
+	/* MISC0 is only captured when MISCV is set, count at least one error */
+	if (ACA_V5_REG_STATUS_MISCV(status))
+		count = ACA_V5_REG_MISC0_ERRCNT(bank->regs[ACA_REG_IDX__MISC0]) ?: 1;
+	else
+		count = 1;
+
 	if (bank->ecc_type == RAS_ERR_TYPE__UE) {
-		if (ext_error_code != 0 && ext_error_code != 1 && ext_error_code != 9)
-			count = 0ULL;
-		err->ue_count = count;
-	} else if ((bank->ecc_type == RAS_ERR_TYPE__CE) ||
-		(bank->ecc_type == RAS_ERR_TYPE__MCE)) {
-		count = ext_error_code == 6 ? count : 0ULL;
+		err->ue_count = 1;
+	} else if (bank->ecc_type == RAS_ERR_TYPE__CE) {
 		err->ce_count = count;
+	} else if (bank->ecc_type == RAS_ERR_TYPE__MCE) {
+		if (ACA_V5_REG_STATUS_UC(status) || ACA_V5_REG_STATUS_PCC(status) ||
+		    ACA_V5_REG_STATUS_TCC(status))
+			err->ue_count = 1;
+		else
+			err->ce_count = count;
 	}
 
 	return 0;
@@ -330,17 +336,6 @@ static const struct aca_block_info aca_v5_0_mmhub = {
 	},
 };
 
-static const struct aca_block_info aca_v5_0_xgmi = {
-	.name = "xgmi",
-	.ras_block_id = RAS_BLOCK_ID__XGMI_WAFL,
-	.hwip = ACA_ECC_HWIP__PCS_XGMI,
-	.mask = ACA_ERROR__UE_MASK | ACA_ERROR__CE_MASK,
-	.bank_ops = {
-		.bank_match = aca_match_bank_default,
-		.bank_parse = aca_parse_xgmi_bank,
-	},
-};
-
 static const struct aca_block_info aca_v5_0_pcie_pl = {
 	.name = "pcie_pl",
 	.ras_block_id = RAS_BLOCK_ID__PCIE_PL,
@@ -392,7 +387,7 @@ static const struct aca_block_info aca_v5_0_pcs_xgmi = {
 	.mask = ACA_ERROR__UE_MASK | ACA_ERROR__CE_MASK,
 	.bank_ops = {
 		.bank_match = aca_match_bank_default,
-		.bank_parse = aca_parse_bank_default,
+		.bank_parse = aca_parse_pcs_xgmi_bank,
 	},
 };
 
@@ -412,7 +407,6 @@ static const struct aca_block_info *aca_block_info_v5_0[] = {
 	&aca_v5_0_gfx,
 	&aca_v5_0_sdma,
 	&aca_v5_0_mmhub,
-	&aca_v5_0_xgmi,
 	&aca_v5_0_pcie_pl,
 	&aca_v5_0_dacc_be,
 	&aca_v5_0_ucie_pcs,
-- 
2.43.0

