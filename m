Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A11606A682
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3IWaDieK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CF8B010EB22;
	Mon, 28 Dec 2026 02:54:51 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012042.outbound.protection.outlook.com [52.101.43.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E185210ECE6
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:54:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DTyHwK9jXrk/QZeyYVzUvvV7OOFkHTxyHkUexWvKkZ2FsRh6TQWi0940yv0I1fqmF1SX8v0K1TYWWp8xCyE7GYf3IgqNmG1vd7ILBDAo7nXpkd+NWiC6M6rJ03jXHEEmQf79/xc6peIi5BXX8oYTJ3WE3Vzk6nO2PfTS5UQ/h3lvtv9nO9PK2hpWz3CpAVudMTFEfo1lgv0ekFmWpGPNnO1qm+oW/LSODe/cujU0KBrL8HUzMT1uJ9El4W2wgFOucnpyv9JVpKnISRNTfIvzXQpHGBjRDNZv+7W0P7ainSLl4czcmPiW5/FnV923QSdSR0xo+hCCfle3FinMiDUvug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Lkxxj1qFRdsZVxvZ+0MyZSDgib1YC0Ap08cxZkK/yDc=;
 b=yIeY0VhkYMlVwCPRVZbO2Y3LdCT/dg32ZfzlOY8Rqs2ji5jUeXZF+cpix0H510Coa6aw6KSbpXfwykBSYsCyU3lFCKZF/KIPZJb4pXwb604PPg9czT/hojkJ+TI/L8iM3ypXc2cHzYEfO0v/3ZvFJPtmviOGO6b2EH/FH8td7K9udITdiTma9MWrGh5f7H68SzQrY6hoNPhbqbiw9KJ6aw3FsPOytEos5zmBxmS9d9OjMw8a34fhQiGHc28ucm5a98hiqxoog6D/Z06iFQa2TOnDF/kRUwB6OsV7F0NR/b0HJecxeBn+KB3WhYynWB3EuWQg2AelJp86bRtqbtDCdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Lkxxj1qFRdsZVxvZ+0MyZSDgib1YC0Ap08cxZkK/yDc=;
 b=3IWaDieK3/jNHlXhnBp2Zij0kyLWEgvmELC/wDOCHNTNrnsX1djs4l3XNbTsIQlOWkbGgCy53Dielx8ebE0LGCmFKNSGcNo+YBjkV38KZSZMtiVg1jEmhmkwxyslunaspmevq26yRtTTdLxpxjpFrkH6EWe0qysALOjXD472pm8=
Received: from SJ0PR03CA0274.namprd03.prod.outlook.com (2603:10b6:a03:39e::9)
 by SA1PR12MB7149.namprd12.prod.outlook.com (2603:10b6:806:29c::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:54:38 +0000
Received: from MW3PEPF00001658.namprd21.prod.outlook.com
 (2603:10b6:a03:39e:cafe::4) by SJ0PR03CA0274.outlook.office365.com
 (2603:10b6:a03:39e::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:54:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001658.mail.protection.outlook.com (10.167.249.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:54:37 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:54:35 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>
Subject: [PATCH 37/38] drm/amd/ras: Stop restoring aggregated GFX MCA banks on
 ACA v5
Date: Mon, 28 Dec 2026 10:51:35 +0800
Message-ID: <20261228025136.2488454-37-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001658:EE_|SA1PR12MB7149:EE_
X-MS-Office365-Filtering-Correlation-Id: e1a5c6b9-42f1-4066-15e9-08df648de937
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|261223233116899003|376014|23010399003|82310400026|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|6133799003|56012099006|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info: 1S166hDAGqSFGDMBe0ubr2MAPVAh8T+mOiDjrEpiWjTZvBbSnh6p8w7Zf+YbS9wwpFZIH+FTVUVtRKvXTkIaNV1ZxqXoy6H2JmB+irbsmSyQQzJJppzznolXKVrbKlQAp1qbe18349rzO8rBzxuX7Y+Jb8D3AnBEov12JjSYKezCYBanm027ND53Qg+7VtM8p9wmIeeDRqngauOIMvoHvepZTWSGcOuwRV89yrwvY7iMkqpd/isQYr8sCOGUMuuKKRKKE7u9pb3RXUABgcMS4weQdx3Z3uH3JQMGnOoi8UMTRS2azROutwfmiUcT9Vg52F8XGOK/DmV7kdddbZBChJ+X8AACtjZMg4G1YRcEX1dus5oqJQ9A76xnPCRSSLKsgTKEtODpipXl7bUwX+ilQN0AO3U2VVHOalFsUJSrdgbpL6U3CJ09YbPplmzfdIi3MOPv6HTRHf2Fi+NYe8g9vcDkZwRzwhYm0/EZKzJJfS1I8OW0eXbVQUrw2BjA2FlSlr4eadBKu69tIN7lyb6oebrPIO/RA6LZzZgIe+yKjRY9SwYoK7nf6vroFbn8urTMx2BrsdXBBgqU0HXQ4Rjn4N0gUa74QIi1yiUVxhr/MZwP2sqnWrFfmdGS5OxmXJXsvLkonL8Mmz/1QMPwW2T0M8Qu+4i6hjKnyYEW+AAJu5Mx+/0Jl9qyJbnQmdZjyKxgXCkX60MrGoYda5h/uteCFA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(261223233116899003)(376014)(23010399003)(82310400026)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(6133799003)(56012099006)(5023799004)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Juu/dfutnqVhOW3mrGoQt8qM1H6RAavF58Icwv+i2QwQWfg1LVrmdZctaQMCXrty3PHGkxzEpVzmoxAl8dRsd/q1bnjMpvQnKF5yVDeN3Xl3+c2lQYTtxoBLB9o3AT715o+oxMxJJ8dvyVCglbhpnARZEhApOtOBQ6oK6wc0zbdmB0H+v1RDb9S6lrdqvWkKDQ2P9EnNKAUF0ArhwxTxX0hsqIobV8cAY4Uqt8zoQdFOnhPpi+i9JAPWkcdKmVZPB/AIXtKyaWtAy5su9BTGXEa63F3sjIZIyvJ6LN7EDYwR4ESNfoKsnzG3mi/8Ib8O0tz5Sq5rTMrJLQidsw62zJlsyIvc00+5RWHVj2ErSKek70DcZCgVtwYMxeKt4g63G6VActMLuVtlWjjuKKwTNORWHMnz4OfNo/cs2XmH8lD6YF+OgQvjBDd1MINUEgtv
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:54:37.4379 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e1a5c6b9-42f1-4066-15e9-08df648de937
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001658.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7149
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

Don't restore aggregated ACA v5 GFX MCA banks, let user space app
decode aggregtated GFX MCA bank info, decode SDMA errors separate from GFX.

Signed-off-by: Stanley.Yang <Stanley.Yang@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/aca_v5_0.c      | 62 ++++++++++----------
 drivers/gpu/drm/amd/ras/core/aca_v5_0.h      |  1 -
 drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c | 16 +----
 3 files changed, 32 insertions(+), 47 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/aca_v5_0.c b/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
index 8e71af46aadf..5deb258c4119 100644
--- a/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
+++ b/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
@@ -31,11 +31,14 @@
 
 #define ACA_GFX_XCD_HWID  0x2E2
 #define ACA_MP5_HWID      0x01
+#define ACA_MP5_ACATYPE   0x02
 #define ACA_AGGR_ERRCODEEXT  0x3E
 #define ACA_AGGR_SYND_CODE   0x0018
-#define ACA_AGGR_DIE_AID     1
-#define ACA_AGGR_DIE_XCD     2
 #define ACA_AGGR_SDMA_TYPE   0x11
+/* An AID maps the SMN space of its XCD n at TWIX window n (aid_smn_addr_map) */
+#define ACA_AID_TWIX_BASE    0x30000000
+#define ACA_AID_TWIX_SIZE    0x02000000
+#define ACA_AID_TWIX_NUM     4
 
 struct ras_aca_hwip_v5 {
 	enum aca_ecc_hwip hwip;
@@ -82,51 +85,43 @@ static struct ras_aca_hwip_v5 aca_hwip_maps[] = {
 };
 
 /*
- * Firmware aggregates GFX MCA errors into a shared MP5 bank and overwrites
- * SYND/IPID with aggregation data, so the bank looks like an MP5 error. The
- * original GFX SYND and IPID fields are kept in SYND1/SYND2; restore them so
- * the error is reported and counted against the GFX IP that raised it.
+ * GFX MCA errors are logged in the MP5 bank of their XCD or AID with the GFX ACA
+ * type in SYND2[7:0] (GFX MCA Decode with MP5 Aggregation); count them against
+ * the GFX block, or the SDMA block for SDMA in an XCD.
  */
-bool aca_v5_0_restore_aggr_bank(const u64 *regs, u64 *synd, u64 *ipid)
+static bool aca_get_aggr_bank_hwip(const u64 *regs, enum aca_ecc_hwip *hwip)
 {
+	u64 ipid = regs[ACA_REG_IDX__IPID];
 	u64 status = regs[ACA_REG_IDX__STATUS];
-	u64 synd2 = regs[ACA_REG_IDX__SYND2];
+	u32 instidlo = ACA_V5_REG_IPID_INSTANCEIDLO(ipid);
+	bool xcd;
 
-	if (ACA_V5_REG_IPID_HARDWAREID(regs[ACA_REG_IDX__IPID]) != ACA_MP5_HWID ||
+	if (ACA_V5_REG_IPID_HARDWAREID(ipid) != ACA_MP5_HWID ||
+	    ACA_V5_REG_IPID_ACATYPE(ipid) != ACA_MP5_ACATYPE ||
 	    ACA_V5_REG_STATUS_ERRORCODEEXT(status) != ACA_AGGR_ERRCODEEXT ||
 	    !ACA_V5_REG_STATUS_SYNDV(status) ||
 	    (regs[ACA_REG_IDX__SYND] & 0xffff) != ACA_AGGR_SYND_CODE)
 		return false;
 
-	*synd = regs[ACA_REG_IDX__SYND1];
-	*ipid = (regs[ACA_REG_IDX__IPID] &
-		 ~(GENMASK_ULL(55, 48) | GENMASK_ULL(31, 8))) |
-		((synd2 & 0xff) << 48) | (synd2 & GENMASK_ULL(31, 8));
+	/* XCD MP5s sit in their AID's TWIX windows, the AID MP5 outside them */
+	xcd = instidlo >= ACA_AID_TWIX_BASE &&
+	      instidlo < ACA_AID_TWIX_BASE + ACA_AID_TWIX_NUM * ACA_AID_TWIX_SIZE;
 
-	return true;
-}
+	if (xcd && (regs[ACA_REG_IDX__SYND2] & 0xff) == ACA_AGGR_SDMA_TYPE)
+		*hwip = ACA_ECC_HWIP__SDMA;
+	else
+		*hwip = ACA_ECC_HWIP__GFX;
 
-static enum aca_ecc_hwip aca_get_aggr_bank_hwip(u64 ipid)
-{
-	switch (ACA_V5_REG_IPID_INSTANCEIDHI(ipid)) {
-	case ACA_AGGR_DIE_AID:
-		return ACA_ECC_HWIP__GFX;
-	case ACA_AGGR_DIE_XCD:
-		return ACA_V5_REG_IPID_ACATYPE(ipid) == ACA_AGGR_SDMA_TYPE ?
-		       ACA_ECC_HWIP__SDMA : ACA_ECC_HWIP__GFX;
-	default:
-		return ACA_ECC_HWIP__MP5;
-	}
+	return true;
 }
 
 static void aca_decode_bank_info(struct aca_block *aca_blk,
 			struct aca_bank_reg *bank, struct aca_ecc_info *info)
 {
-	u64 ipid, synd;
+	u64 ipid;
 	u32 instidhi, instidlo;
 
-	if (!aca_v5_0_restore_aggr_bank(bank->regs, &synd, &ipid))
-		ipid = bank->regs[ACA_REG_IDX__IPID];
+	ipid = bank->regs[ACA_REG_IDX__IPID];
 	info->hwid = ACA_V5_REG_IPID_HARDWAREID(ipid);
 	info->mcatype = ACA_V5_REG_IPID_ACATYPE(ipid);
 
@@ -141,15 +136,16 @@ static void aca_decode_bank_info(struct aca_block *aca_blk,
 static bool aca_check_bank_hwip(struct aca_bank_reg *bank, enum aca_ecc_hwip type)
 {
 	struct ras_aca_hwip_v5 *hwip = NULL;
+	enum aca_ecc_hwip aggr_hwip;
 	u32 hwid, acatype;
-	u64 ipid, synd;
+	u64 ipid;
 	int i, t;
 
 	if (!bank || (type == ACA_ECC_HWIP__UNKNOWN))
 		return false;
 
-	if (aca_v5_0_restore_aggr_bank(bank->regs, &synd, &ipid))
-		return aca_get_aggr_bank_hwip(ipid) == type;
+	if (aca_get_aggr_bank_hwip(bank->regs, &aggr_hwip))
+		return aggr_hwip == type;
 
 	ipid = bank->regs[ACA_REG_IDX__IPID];
 	hwid = ACA_V5_REG_IPID_HARDWAREID(ipid);
@@ -522,6 +518,8 @@ static const struct aca_reg_name aca_v5_0_regs[] = {
 	{"DESTAT",		ACA_REG_IDX__DESTAT},
 	{"DEADDR",		ACA_REG_IDX__DEADDR},
 	{"MISC1",		ACA_V5_REG_IDX__MISC1},
+	{"SYND1",		ACA_REG_IDX__SYND1},
+	{"SYND2",		ACA_REG_IDX__SYND2},
 };
 
 const struct ras_aca_ip_func ras_aca_func_v5_0 = {
diff --git a/drivers/gpu/drm/amd/ras/core/aca_v5_0.h b/drivers/gpu/drm/amd/ras/core/aca_v5_0.h
index 9de3bb434238..06917dc95bce 100644
--- a/drivers/gpu/drm/amd/ras/core/aca_v5_0.h
+++ b/drivers/gpu/drm/amd/ras/core/aca_v5_0.h
@@ -61,5 +61,4 @@
 #define ACA_V5_REG_IDX__MISC1			10
 
 extern const struct ras_aca_ip_func ras_aca_func_v5_0;
-bool aca_v5_0_restore_aggr_bank(const u64 *regs, u64 *synd, u64 *ipid);
 #endif
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
index 1e380e581b64..7c3467935d67 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
@@ -162,18 +162,6 @@ static void cper_v5_0_pack_regs(u64 *reg_dump, const u64 *bank_regs)
 	reg_dump[11] = bank_regs[ACA_REG_IDX__SYND2];
 }
 
-static void cper_v5_0_fill_reg_dump(u64 *reg_dump, const u64 *bank_regs)
-{
-	u64 synd, ipid;
-
-	cper_v5_0_pack_regs(reg_dump, bank_regs);
-	if (!aca_v5_0_restore_aggr_bank(bank_regs, &synd, &ipid))
-		return;
-
-	reg_dump[ACA_REG_IDX__SYND] = synd;
-	reg_dump[ACA_REG_IDX__IPID] = ipid;
-}
-
 static int cper_v5_0_fill_section(struct ras_core_context *ras_core,
 		void *section, struct ras_log_info *log, enum ras_cper_severity sev)
 {
@@ -192,7 +180,7 @@ static int cper_v5_0_fill_section(struct ras_core_context *ras_core,
 
 	sec->context.reg_ctx_type = CPER_CTX_TYPE__CRASH;
 	sec->context.reg_arr_size = sizeof(sec->context.reg_dump);
-	cper_v5_0_fill_reg_dump(sec->context.reg_dump, regs);
+	cper_v5_0_pack_regs(sec->context.reg_dump, regs);
 
 	return 0;
 }
@@ -231,7 +219,7 @@ static void cper_v5_0_fill_bank_ctx(struct ras_boot_err_ctx *ctx,
 {
 	ctx->reg_ctx_type = CPER_CTX_TYPE__CRASH;
 	ctx->reg_arr_size = CPER_V5_0_REG_COUNT * sizeof(u64);
-	cper_v5_0_fill_reg_dump(ctx->regs, bank_regs);
+	cper_v5_0_pack_regs(ctx->regs, bank_regs);
 }
 
 static enum ras_log_event cper_v5_0_get_bank_event(const u64 *bank_regs)
-- 
2.43.0

