Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7EC8606A683
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OXHkE5mz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7898A10F2B0;
	Thu, 31 Dec 2026 07:14:59 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010051.outbound.protection.outlook.com [52.101.46.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7160810F2B0
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w7yycr5nLlrbDcVt6FkUkxR/P4W2RO8f9SCb7WqqaRGg/0L6DBpZoRshyczwN51Etlcw2OmzY6qJGCw9C7m0Fwj/wpAFtvsS47/9VuKa1L2YOmfyJWWDSj+pACYbzFOrT6OfrDCpqeiCtHLY8Maaq0DPYtpp4wKqhh/C+nraOxcz6wGkt9ekID+6sKUnaBR25NhaW+0QnX9GNuYzESWTiaTDAhwHu0esnS5ZqibhVhQSM9LQujmXESxhxqJQw1vrBX/RFs69U8CGVe6uL9QWk5hkdyFiiUgzrEYd4XQ7zW2VzN7RTvRiwimKwPt8lSo0XI9W71dCTHw5OvbJ8LvZ7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Dk9N3Jsuo29aVQ7qlSiyF9015PZGetV1THz2U1/lZZI=;
 b=TOy4zItdLhPJGfrEF94Ub2s3T8SNcqVYrnyorBKqHaneyM/kwa2lUGY/ECWnbUbcMT7VEEbVbNz7CSwGVXcKXLtcBn78nMBvCTxtMBfmqxZWOo+W+e2GzCcVwHxRHObk9Tf5fHtjjy4eerg/lJSQjOrPYqxCd83CPeO+WFc+K4T33UoKMLVM1Ak3TaR0V+t9jrwuSDts7MrxKZuQ2yOik6zYTaYELiVq2fcEWU4MjCIXNS8nmhsR9hvIYW3q+by/EdryJlbBNdJ4Br4jUtx9MTNMZclWGZOGXzxvSBFUhuVUM5xAkqqFghLdq1OQR4EnNjX1wbqYPGSvO/OT6mBCTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Dk9N3Jsuo29aVQ7qlSiyF9015PZGetV1THz2U1/lZZI=;
 b=OXHkE5mzrhFCj5AOcdcpWy/CqCV5Xffszc90iYU/EwQWbcWDjHaXJNRWMEQHTNduMVO5/zS6dyKfojqSNEKv5GtFMJMNvk1DOdyNusijPjGv2eMthJh+PaLDYBueJG1jgN1wmk6clZbPmV3HRZ7Zx/nlZ68OKTC9rxV2OeCZqcw=
Received: from SJ0PR03CA0096.namprd03.prod.outlook.com (2603:10b6:a03:333::11)
 by BN3PR12MB9569.namprd12.prod.outlook.com (2603:10b6:408:2ca::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 07:14:39 +0000
Received: from SJ1PEPF000037B9.namprd05.prod.outlook.com
 (2603:10b6:a03:333:cafe::a8) by SJ0PR03CA0096.outlook.office365.com
 (2603:10b6:a03:333::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 31 Dec 2026 07:14:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037B9.mail.protection.outlook.com (10.167.244.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:14:38 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:36 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>
Subject: [PATCH 32/46] drm/amd/ras: Add VCN and SSBDCI banks to ACA v5
Date: Thu, 31 Dec 2026 15:11:08 +0800
Message-ID: <20261231071122.3105806-32-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
References: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B9:EE_|BN3PR12MB9569:EE_
X-MS-Office365-Filtering-Correlation-Id: dfe930e4-42f2-4d2c-0f78-08df670dbb8e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|261223233116899003|82310400026|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 3SHxGUsnPfmG7FHMz6H+7Je2/KF4XT0JEhwewKmJGgIKLZQcFaz+B+hHWYX9f3Ridaatj3KmCk/deFWDEiRe0DB8vdeFIR09dOniSpQ7QPsXK5IDia6mZaC5uvPtWfaIH4JwxWeyiU8EpX6juIiJjAVLwRoNG83W6HiFolNOoUFg9IeW1pNn+U0v7DxUpkraVaUD+20zuq2u6N3emvucpvV9puh1kIMDA5Av+bH7t2T+zuVpVr3oj83CsQMSgRda12HK4AZenH2OL8Yuz3uXleOhpoGYawoJ0UgcZJEqMGXJZK/AZ8AnYL4Ta2gAtl72UNxzWg4pptX+8jRUawAcgxyZoPTiVIT0tFNXOy+tXdh0jzAfpjy5l1PER2R6yyxDKR0CXgCIH2UBl9P4uVLOi2r6eLAZd6XgIO/S9MGn7acY6JAlZTdgiNSi46O7HfM/lY8Ko7nqSA3ak1GZd3wZGd1XfhNqRlC6ij/LhhxRwIzyBktGQNuJpCPtkTjjSV6W03bEKydcedNkqiKGYgrEcb5hNUqpgjNsqEGJafp0p2ZL0YB1MbQF5vjWe31PXjJYO+GKuG9ut2mqmcFJOXOeQkROXqElPhFzIpMB+AJ/5/dYFubofm/8rwHIGZ915aXNd48JWufpUT07jQeKvH/89lto/IBNV9HSGtk6yEz52Dm/wnrILcs9OIjfRCHUGeoNkrE5dtt/QjMhasTEZjPkcg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(261223233116899003)(82310400026)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: YkubUXp8EQBPBAK3Z1xQiH8oU3NBW1Owk4+yt3grjAgr0JrZHOELFCLc81V28AOo70sbFImpKpEvNZ/bbnsGKP1KYJMYohrET6eZ/YQZrAK7K5ZRaTp5RcIQ6Caw0CfTuUKFe6zVvAU8rD4MR7MCcfUFYXKiDE1Vg08f7OngREJpJte6e2HsulRRrwUH56+AtD5I56UIMDEZV6QqxxlF6lQsvXjdSLifsa3mrrgIviIBaJ0n/CKLGf970LS84+0GnOz5Uq+YjpPFzWLCt7Li7w110XT3BzzrjQyOoxbzJUloXB30ojThwt9upqUix00kQQcfup7s8QdjcUUHhN1Jg9UzWlELQilPM0sB3opO0a6tLKiEhlnnbLKX4pGtepM8V1It9sD9fm96tOjHHSBM1IlIWkrF4+WaKz20KZ5+AaOO2oWBo/gRf4Byv54INJSD
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:38.7755 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dfe930e4-42f2-4d2c-0f78-08df670dbb8e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B9.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN3PR12MB9569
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

Match the VCN (HWID 0x160) and SSBDCI (HWID 0x5C) banks to their RAS
blocks, so their errors are counted and their GPU MCEs are no longer
dropped as unrecognized without a CPER record.

Rename aca_parse_pcs_xgmi_bank to aca_parse_bank_errcnt, make function
common, update aca_parse_bank_errcnt parsing mechanism.

Signed-off-by: Stanley.Yang <Stanley.Yang@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/aca.h      |  2 ++
 drivers/gpu/drm/amd/ras/core/aca_v5_0.c | 42 ++++++++++++++++++++++---
 2 files changed, 39 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/aca.h b/drivers/gpu/drm/amd/ras/core/aca.h
index b55305e38daa..9e74c19b0995 100644
--- a/drivers/gpu/drm/amd/ras/core/aca.h
+++ b/drivers/gpu/drm/amd/ras/core/aca.h
@@ -83,6 +83,8 @@ enum aca_ecc_hwip {
 	ACA_ECC_HWIP__LSDMA,
 	ACA_ECC_HWIP__MP5,
 	ACA_ECC_HWIP__MPRAS,
+	ACA_ECC_HWIP__VCN,
+	ACA_ECC_HWIP__SSBDCI,
 	ACA_ECC_HWIP_COUNT,
 };
 
diff --git a/drivers/gpu/drm/amd/ras/core/aca_v5_0.c b/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
index ebea1738e543..6f19d3792ce4 100644
--- a/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
+++ b/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
@@ -66,6 +66,8 @@ static const u32 ucie_pcs_aca_types[] = {0x00};
 static const u32 lsdma_aca_types[] = {0x00};
 static const u32 mp5_aca_types[] = {0x02};
 static const u32 mpras_aca_types[] = {0x00};
+static const u32 vcn_aca_types[] = {0x00};
+static const u32 ssbdci_aca_types[] = {0x00};
 
 static struct ras_aca_hwip_v5 aca_hwip_maps[] = {
 	ACA_HWIP_MAP(SMU,      0x01,  smu_aca_types),
@@ -83,6 +85,8 @@ static struct ras_aca_hwip_v5 aca_hwip_maps[] = {
 	ACA_HWIP_MAP(UCIE_PCS, 0x16C, ucie_pcs_aca_types),
 	ACA_HWIP_MAP(LSDMA,    0x346, lsdma_aca_types),
 	ACA_HWIP_MAP(MPRAS,    0x12,  mpras_aca_types),
+	ACA_HWIP_MAP(VCN,      0x160, vcn_aca_types),
+	ACA_HWIP_MAP(SSBDCI,   0x5C,  ssbdci_aca_types),
 };
 
 /*
@@ -305,9 +309,9 @@ static int aca_parse_bank_default(struct ras_core_context *ras_core,
 	return 0;
 }
 
-static int aca_parse_pcs_xgmi_bank(struct ras_core_context *ras_core,
-				   struct aca_block *aca_blk,
-				   void *data, void *buf)
+static int aca_parse_bank_errcnt(struct ras_core_context *ras_core,
+				 struct aca_block *aca_blk,
+				 void *data, void *buf)
 {
 	struct aca_bank_reg *bank = (struct aca_bank_reg *)data;
 	struct aca_bank_ecc *err = (struct aca_bank_ecc *)buf;
@@ -331,7 +335,11 @@ static int aca_parse_pcs_xgmi_bank(struct ras_core_context *ras_core,
 	else
 		count = 1;
 
-	if (bank->ecc_type == RAS_ERR_TYPE__UE) {
+	/* Only blocks with a DE type count POISON or deferred banks as DE */
+	if ((aca_blk->blk_info->mask & ACA_ERROR__DE_MASK) &&
+	    aca_check_bank_is_de(ras_core, status)) {
+		err->de_count = 1;
+	} else if (bank->ecc_type == RAS_ERR_TYPE__UE) {
 		err->ue_count = 1;
 	} else if (bank->ecc_type == RAS_ERR_TYPE__CE) {
 		err->ce_count = count;
@@ -441,7 +449,7 @@ static const struct aca_block_info aca_v5_0_pcs_xgmi = {
 	.mask = ACA_ERROR__UE_MASK | ACA_ERROR__CE_MASK,
 	.bank_ops = {
 		.bank_match = aca_match_bank_default,
-		.bank_parse = aca_parse_pcs_xgmi_bank,
+		.bank_parse = aca_parse_bank_errcnt,
 	},
 };
 
@@ -467,6 +475,28 @@ static const struct aca_block_info aca_v5_0_mpras = {
 	},
 };
 
+static const struct aca_block_info aca_v5_0_vcn = {
+	.name = "vcn",
+	.ras_block_id = RAS_BLOCK_ID__VCN,
+	.hwip = ACA_ECC_HWIP__VCN,
+	.mask = ACA_ERROR__UE_MASK | ACA_ERROR__CE_MASK | ACA_ERROR__DE_MASK,
+	.bank_ops = {
+		.bank_match = aca_match_bank_default,
+		.bank_parse = aca_parse_bank_errcnt,
+	},
+};
+
+static const struct aca_block_info aca_v5_0_ssbdci = {
+	.name = "ssbdci",
+	.ras_block_id = RAS_BLOCK_ID__SSBDCI,
+	.hwip = ACA_ECC_HWIP__SSBDCI,
+	.mask = ACA_ERROR__UE_MASK,
+	.bank_ops = {
+		.bank_match = aca_match_bank_default,
+		.bank_parse = aca_parse_bank_errcnt,
+	},
+};
+
 static const struct aca_block_info *aca_block_info_v5_0[] = {
 	&aca_v5_0_umc,
 	&aca_v5_0_gfx,
@@ -479,6 +509,8 @@ static const struct aca_block_info *aca_block_info_v5_0[] = {
 	&aca_v5_0_pcs_xgmi,
 	&aca_v5_0_mp5,
 	&aca_v5_0_mpras,
+	&aca_v5_0_vcn,
+	&aca_v5_0_ssbdci,
 };
 
 static u64 aca_parse_ras_caps_v5_0(struct ras_core_context *ras_core)
-- 
2.43.0

