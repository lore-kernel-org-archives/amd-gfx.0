Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 136B8606A682
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qmrletEj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A26EE10E6DC;
	Mon, 28 Dec 2026 02:53:35 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010043.outbound.protection.outlook.com [52.101.201.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 425AB10E942
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:53:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vRT2JhIosvtWuCNUNnYgqEevJGl458va1JOmWHyqcWT0AGKtj3ipbg+h29LTCXhZK7lOxqkx0WgJtWr8/CPMXQng8MiH+CCWnwr8/ONSYbgyKEPZC48pIb9wTQrpNlK2ypjqkvs7EE6e9PZMfNezN+a1MDcsApkoQmXQtzkJ+plaBrNAp/VCE1UZVhz/l6lVWa39AdcuZ3TGfQc7MjAEHLWMEjjhUuTG9NBSx3DCRCCoWJnJGWUjcAw3G6m5/yTMJtQCwlHwvMw3874NpalXySK/Q5ELd2Ra/1lAnxGAwoG6E/+baz9mLs4fdruKu2OnOhsWKwN85Qsiy+ogRUHZLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GiuzczTyFHZ2FTNOg+36L6SgUXSJJZ3XTYKEwmJaNpQ=;
 b=QR12ijN4iUZPOoIvT8TvgiGD5zUV5FEOfomznAClldH6/I9fRu+/bf5zSXQ4Iye7FUXyBtAwyFMr0IGkiJ73+q7D3XithRRNPfjQ9QiQSCWU4LqJblJ2dcTkjAoskVeyw8dFbPtjHRrXMunD+QEpskQW2ACk7gZ7yHIrfLaOzWmaJh80dZ0KJb3fBRmnpASxb0CgNuI5lN3aUHKHIxBWsEVWcfcBoqfEFay8u74j6LDk+SDyndIgcZODy8ik3CqHLbJIEPhub1WtyxRe0ZY5QfrfariJ7tCvCGL4I6wuL6/XZpte9vrh5YItjobzt6at0qPaW9/cE9elMO8hA/2y4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GiuzczTyFHZ2FTNOg+36L6SgUXSJJZ3XTYKEwmJaNpQ=;
 b=qmrletEjaSgMk6QL39cNirEQJbt/RJCfgzDz5I29JieTrIrE5dm32SW6ssJ9tAVn3AR9cJDKLkNQQe+8t3ebkLtQknilG+5VKhRhcROjPeO+vlieowMaPKGsYEszaqyFPkBBbiy9AvwHoW/gVpljd2QPGQOOiHBu718vhvPzG10=
Received: from PH0PR07CA0070.namprd07.prod.outlook.com (2603:10b6:510:f::15)
 by IA0PR12MB8205.namprd12.prod.outlook.com (2603:10b6:208:400::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:53:26 +0000
Received: from MW3PEPF00001657.namprd21.prod.outlook.com
 (2603:10b6:510:f:cafe::89) by PH0PR07CA0070.outlook.office365.com
 (2603:10b6:510:f::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:53:26 +0000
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
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:53:26 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:53:22 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>
Subject: [PATCH 03/38] drm/amd/ras: add MPRAS bank support for ACA v5
Date: Mon, 28 Dec 2026 10:51:01 +0800
Message-ID: <20261228025136.2488454-3-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001657:EE_|IA0PR12MB8205:EE_
X-MS-Office365-Filtering-Correlation-Id: aa1a2043-6a0f-49e4-1025-08df648dbead
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|82310400026|261223233116899003|36860700016|11063799006|56012099006|18002099003|22082099003|261021121427099003|260925021911599003|260925021311599003|260925022911599003|261102123227099003|261028144727099003|261022105027099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: yKgSv+RRVl6BstjmETagStSGPQUOXCT/KKGSveoJ5h5G4xyy7/JtH8vhCy4R+yxYRRn3f16vfbOlmmCSqwcDeX98Uc9T9mLYu4CQ/R++GRMZqMINSXXYwDeEyX4QAHDrhyTviXryoBybcq70vslCDROZxDrEpKSQFM0U9wnQ9e6+Eq/ngtjTC2lvXhlzwaA9rJy6639FMxSB9c3OpsJKmncXfnsLUcySoCgi2nyduC9qv20xUdp6uUw4ZpyuBhBi+71tBMeqY30yjErHqt9+FlspeXR01aiQYb3NVlblaMQJu0AW3orMGSjn0i399x1xoKkD4FkFD98jzhU3UtqOAkTvGfJWI/ZvIPZQc3b6BKsDlhi+EKx9z/wLMtTcdNPkYbS0JEuIIw2TewMCLfDl6anTFujsRsNievi4FRgzzO1U/zshHVm6zh8XC1TuPqpPF8xbUwuuqxuupWl3QIm61sOtqtzJt4NSXSJXU9jneIvkUGbfsBTIJDOmqs0yVynRzdmwD3kMmV4uar2jkOfSGgxl8PW3gg7oWj2oy21pUHcPbvTnjZjeYwHiVWCpMMZ+ociHbG+b00QTLlkvCkuSdt+ySSEJD8IZQEQFwPI/N5XtfOBmPC3dyOdSbx5ZRgjJQqn+EuJZvg89vtETr2vUy1kogJnMx4xfQt9ufZdvmqE24+EvG3W+EBe3i+164YSrDY8M3Y+7cvvd2+nBav3i2A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(82310400026)(261223233116899003)(36860700016)(11063799006)(56012099006)(18002099003)(22082099003)(261021121427099003)(260925021911599003)(260925021311599003)(260925022911599003)(261102123227099003)(261028144727099003)(261022105027099003)(261009223027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: YpGbsngz7lojeDipwJdVa9vgf32RKDp6KB7Z+mqpyxlhNy9rI9kZRVNfL+QN6jw3B7PMnzseeGdP0MM4utLojpzj9vae81dpleMPVSnEs7SEE2ZzDGmiE1GxYDL80yKa49V3GFwANeLowNi+EbmifzIkh3JkDZTKnvbKmFIfnfjqAvgMyrAzRgOq8ZnpEQhNxNSnOhD7I/lG/Nap/3QDS872+ulKCemXGgZRLxCFYZhb6rDHKDe5xv4WT9tUDqv6of91lZo3WZyFOg3PDzpf5Mya7kD4K6R9dTzM6uz6rIbtb9UfZYuoZ4XwLCccL0Fsr1yOfGo8yRFBvfcMm+F1f52+AyUkI39IXTVEtZif9xFT9aD3ABo+c8qigHfbe5BAbhKOSfiBQtsRfdV5oJRG6R29XMfiRjqaXQVZruQSzv2qx5xrmTV8DHjGlWx/fLkm
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:53:26.0702 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: aa1a2043-6a0f-49e4-1025-08df648dbead
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001657.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8205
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

Platform firmware can report fatal errors in MPRAS banks (HWID 0x12)
in the GPU bank range. Without a matching ACA block these banks fail
to parse and are dropped, so no CPER is generated for them.

Add an MPRAS block to the ACA v5 table so these banks are attributed
to the owning socket and logged.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
---
 drivers/gpu/drm/amd/ras/core/aca.h      |  1 +
 drivers/gpu/drm/amd/ras/core/aca_v5_0.c | 14 ++++++++++++++
 2 files changed, 15 insertions(+)

diff --git a/drivers/gpu/drm/amd/ras/core/aca.h b/drivers/gpu/drm/amd/ras/core/aca.h
index c29e47adab70..3d356fc1a2f2 100644
--- a/drivers/gpu/drm/amd/ras/core/aca.h
+++ b/drivers/gpu/drm/amd/ras/core/aca.h
@@ -79,6 +79,7 @@ enum aca_ecc_hwip {
 	ACA_ECC_HWIP__UCIE_PCS,
 	ACA_ECC_HWIP__LSDMA,
 	ACA_ECC_HWIP__MP5,
+	ACA_ECC_HWIP__MPRAS,
 	ACA_ECC_HWIP_COUNT,
 };
 
diff --git a/drivers/gpu/drm/amd/ras/core/aca_v5_0.c b/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
index 754ab5762c68..5740974943cb 100644
--- a/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
+++ b/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
@@ -54,6 +54,7 @@ static const u32 dacc_be_aca_types[] = {0x00};
 static const u32 ucie_pcs_aca_types[] = {0x00};
 static const u32 lsdma_aca_types[] = {0x00};
 static const u32 mp5_aca_types[] = {0x02};
+static const u32 mpras_aca_types[] = {0x00};
 
 static struct ras_aca_hwip_v5 aca_hwip_maps[] = {
 	ACA_HWIP_MAP(SMU,      0x01,  smu_aca_types),
@@ -70,6 +71,7 @@ static struct ras_aca_hwip_v5 aca_hwip_maps[] = {
 	ACA_HWIP_MAP(DACC_BE,  0x164, dacc_be_aca_types),
 	ACA_HWIP_MAP(UCIE_PCS, 0x16C, ucie_pcs_aca_types),
 	ACA_HWIP_MAP(LSDMA,    0x346, lsdma_aca_types),
+	ACA_HWIP_MAP(MPRAS,    0x12,  mpras_aca_types),
 };
 
 static void aca_decode_bank_info(struct aca_block *aca_blk,
@@ -402,6 +404,17 @@ static const struct aca_block_info aca_v5_0_mp5 = {
 	},
 };
 
+static const struct aca_block_info aca_v5_0_mpras = {
+	.name = "mpras",
+	.ras_block_id = RAS_BLOCK_ID__MPRAS,
+	.hwip = ACA_ECC_HWIP__MPRAS,
+	.mask = ACA_ERROR__UE_MASK | ACA_ERROR__CE_MASK,
+	.bank_ops = {
+		.bank_match = aca_match_bank_default,
+		.bank_parse = aca_parse_bank_default,
+	},
+};
+
 static const struct aca_block_info *aca_block_info_v5_0[] = {
 	&aca_v5_0_umc,
 	&aca_v5_0_gfx,
@@ -413,6 +426,7 @@ static const struct aca_block_info *aca_block_info_v5_0[] = {
 	&aca_v5_0_lsdma,
 	&aca_v5_0_pcs_xgmi,
 	&aca_v5_0_mp5,
+	&aca_v5_0_mpras,
 };
 
 static u64 aca_parse_ras_caps_v5_0(struct ras_core_context *ras_core)
-- 
2.43.0

