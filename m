Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B15A1606A683
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tlwb/7IF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4220110F28A;
	Thu, 31 Dec 2026 07:14:12 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012040.outbound.protection.outlook.com
 [40.93.195.40])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBEF910F288
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:05 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WC7vF7omYsrzLhKy004RZABjQrRECgR4v9i/ONBPG3RZpqgZOqRjo4J/ChKBkXgBrKVj1jFGyINbtX1mBu9U8G81w1ANx0/Y+Ge04PAA0JYdH+YMsyd+tqEq1v0gG6GDmQ1UnlPZ4m1O6ByGVOSpTosVQQLDeWN6mPQDHOPyxpY9n8lWMUwP0uxnIcbDQQRUoYr5UvI4cFE5+A1biTRG6Fh7/VBPYIFJuw5Y/mUJwqQzCKIvUvA6+7M/ynuH9pnixPRmA6tHk0SI1wy5lrcbZtXkBBTNYGkD6nJmeHTuumWHbyuMgcP/3SYe70Mc61pMd/h9YnWTaDD8rLjwZbOixg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5MAN7IVFwImXN6RsvxZTE7v/37fgQ/+fjMVu5vZbcUc=;
 b=UgnITiW1lx8GA8Avhm8DsI0zfyl5xCEGdJDWrSQl5emxyu71setL2d4jFbTkytn0oenlblHKJrmIYYG5hMLDLakg1Rf5C5Qgn1MtkcmhRV/+BymHfdwOaS8HP3eKAKfFPfEBtDjTQXs+vAN6X3yVaH66dERIeOkMaMHYeGcyK0MHrZ8CjZSf7FZTZVi06Gj/bZUk5a7evENRpFH14+pNAWrlqiBmYWpZM5slrHnoF6YFs6NVstiJDvtYb6CrHpliUYA70wdXZrol/giRxMyN38lMw+oQpKmLKlae/9Zve1I129Bngnqtl/wYwMOqxc+WiZfCw+X/8ZRFisS8CSFGhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5MAN7IVFwImXN6RsvxZTE7v/37fgQ/+fjMVu5vZbcUc=;
 b=tlwb/7IFQRfFfN4bdo2P9OQErxDZVjsaMMUfzibIrXso4lQw2M1GGP3WaQjlDg7pUrGH3VeDjaPvWJaUMoODUDgDzU+TJurh/vRkYtyUZnPvwQXVQnaDKHPIMrjsKJMsvPS0sfOD/ngwfgJ1HoXSTND4jEXLuk0vqjLQNKWWUKo=
Received: from PH8P223CA0023.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:2db::11)
 by SAWPR12MB999140.namprd12.prod.outlook.com (2603:10b6:806:4e2::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 07:13:59 +0000
Received: from CY4PEPF000392DD.namprd03.prod.outlook.com
 (2603:10b6:510:2db:cafe::3f) by PH8P223CA0023.outlook.office365.com
 (2603:10b6:510:2db::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:13:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY4PEPF000392DD.mail.protection.outlook.com (10.167.247.123) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:13:59 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:13:49 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 10/46] drm/amd/ras: query PMFW records by IPID
Date: Thu, 31 Dec 2026 15:10:46 +0800
Message-ID: <20261231071122.3105806-10-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY4PEPF000392DD:EE_|SAWPR12MB999140:EE_
X-MS-Office365-Filtering-Correlation-Id: 34d26883-c957-48d4-17c9-08df670da422
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|376014|261223233116899003|82310400026|1800799024|18002099003|22082099003|10067099003|261021123027099003|261026140227099003|261028144727099003|261022105027099003|261026121527099003|261102123227099003|261021121427099003|261009223027099003|261009221227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: /sRCNqW28NQR+SfBNck1MfxLHbYOV5yvkxLwKvrCMiuT7XWUM0beN7Bq2m+b5UNCVOnxeiXWnf9ogmpZYj9D5PF2enixA08+wV5smQGq/nC720jysxhIOvNaC35l623KmhQNYXDzAdOsMC02TQbZ7DnrKg/CZJkEnZYacNMHTCmHCaI7YRTN5zPBTEClt+l120WjngS2pkEZcRHdyiLVlMrKbCihGx9sj+/r1AyNpRESLG1xm5ROfhEJY5I1DgpD/Xf8ou9mLRas+XEaJmj/dteyb5QF/eOsoyldGr4dZLbJNIfJ3ZOUnSZBrwNQu0ytKiCWx/nRWs25951yHvPiO8BmHXgoqnedhVjfrJv28U5faVJgCWRQH0aJLbtsuCLWi/4sMP0ISxAykXPLKtGdRMsuXt6AugecMBGBhu+fUC55YS1aBXVli+TKt4O5euY2ILz/+de33oYZFJjmvUkX6jheWAs+0UodPva9FummWN6UcSxONkpA2SFsDCUWnJu55IWe1KKzz1vyRZRMhqsFLBAe38NMhWVyRgkBLwwfr3V3tMJtxDN7vCwYX/4RI4vIrZBJcyFkStH/eoT7AnN/uhvcWjyeVmfArbox0IIoK8XUDq+ps7kSk6zN0nm7Pj6XePfTP8yGi2uMomLc7phtxrGa9OOYMrLOu80MBUdEhkvF02X3INTeN1d3ijV7mbCRpICLoGH1xuQhMgovz+YNxg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(376014)(261223233116899003)(82310400026)(1800799024)(18002099003)(22082099003)(10067099003)(261021123027099003)(261026140227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261102123227099003)(261021121427099003)(261009223027099003)(261009221227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Xmf6hOaKOuCM4D34Lopa23FR3poMgbII6GmnUv/NYhqXBEFPenYr6cN8Ds+trzKb9JyOF7xctg1Jq+J4dtsZr7OdjjYq2jx+vd85HcnfCyF6qWeAbTukKMfSzelN58QZOhNSIhEnXfPNLeY+ij0641fGn43QOSfiJCKDbs8QNJJdy45qYhixN5OJWzIxD+ID9c1zLNuGOqv0+MmaUD7IZlaOQOyk+4dB3cMzYZtL/JRE38jtiSuAtXd4Jmt/3NWt8YRQZczBOeSyzurikWp4y24tvH/3AbxBCAqOV1gyRL59m4vuSpNBBhkbB2WR7HAZzMffaakcE04235BpFzOkV0U+WMFychThN1dpZJzI5TN023EC4QpSkXAhWmYM8P7Ei6Vz6JTno6tT+31IhTyWvgjEeb90/eQRdRYIz6FPAJukS1LVQjgq0Dmx/88S6dDy
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:13:59.4948 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 34d26883-c957-48d4-17c9-08df670da422
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY4PEPF000392DD.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR12MB999140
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

From: Tao Zhou <tao.zhou1@amd.com>

PMFW EEPROM records do not use the legacy NPS conversion. Convert
them with QUERY_ADDRESS2, using the saved IPID when it is present
and the channel index otherwise.
If pmfw managed eeprom is enabled, we still get the record info from aca
bank.

Signed-off-by: Tao Zhou <tao.zhou1@amd.com>
Reviewed-by: YiPeng Chai <YiPeng.Chai@amd.com>
---
 drivers/gpu/drm/amd/ras/core/aca.c           |  2 --
 drivers/gpu/drm/amd/ras/core/ras_umc.c       |  7 ++++++-
 drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c | 14 ++++++++++----
 3 files changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/aca.c b/drivers/gpu/drm/amd/ras/core/aca.c
index d4c945f9ee78..cf71e25a9359 100644
--- a/drivers/gpu/drm/amd/ras/core/aca.c
+++ b/drivers/gpu/drm/amd/ras/core/aca.c
@@ -268,9 +268,7 @@ static int aca_log_bad_bank(struct ras_core_context *ras_core,
 	ecc_err->total_de_count += bank_ecc->de_count;
 	mutex_unlock(&ras_core->ras_aca.aca_lock);
 
-	/* Log ACA bad bank when FW management EEPROM is disabled. */
 	if (ras_core_retire_page_supported(ras_core) &&
-	    !ras_eeprom_mgr_fw_record_enabled(ras_core) &&
 	    (aca_blk->blk_info->ras_block_id == RAS_BLOCK_ID__UMC) &&
 	    bank_ecc->de_count) {
 		struct ras_bank_ecc  ras_ecc = {0};
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.c b/drivers/gpu/drm/amd/ras/core/ras_umc.c
index 6b75a958ed50..07b028301216 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.c
@@ -1425,7 +1425,12 @@ int ras_umc_record_to_nps_record(struct ras_core_context *ras_core,
 
 	save_nps = EEPROM_RECORD_UMC_NPS_MODE(record);
 	ch_idx_v2 = record->retired_row_pfn & UMC_CHANNEL_IDX_V2;
-	if (!save_nps && !ch_idx_v2)
+	/*
+	 * PMFW records have no legacy NPS encoding, so QUERY_ADDRESS2
+	 * converts them.
+	 */
+	if (!save_nps && !ch_idx_v2 &&
+	    !ras_eeprom_mgr_fw_record_enabled(ras_core))
 		return ras_umc_eeprom_rec2nps_rec(ras_core, record, nps);
 
 	/* QUERY_ADDRESS2 already filled this record's row cluster. */
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c b/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
index 65953988c28a..1176805fa07e 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
@@ -122,11 +122,17 @@ static int umc_v15_0_eeprom_record_to_nps_record(struct ras_core_context *ras_co
 	ras_core_get_device_system_info(ras_core, &dev_info);
 
 	addr_in.ma = record->address;
-	addr_in.para.ch_idx = record->mem_channel;
-	addr_in.para.node_inst = record->mcumc_id;
-	addr_in.para.socket_id = dev_info.socket_id;
 	addr_in.nps_out = nps;
-	addr_in.addr_type = RAS_TA_ADDR_MA_CH_IDX;
+	/* Saved IPID when it is present, otherwise the channel index. */
+	if (record->ipid) {
+		addr_in.para.ipid = record->ipid;
+		addr_in.addr_type = RAS_TA_ADDR_MA_IPID;
+	} else {
+		addr_in.para.ch_idx = record->mem_channel;
+		addr_in.para.node_inst = record->mcumc_id;
+		addr_in.para.socket_id = dev_info.socket_id;
+		addr_in.addr_type = RAS_TA_ADDR_MA_CH_IDX;
+	}
 
 	ret = ras_psp_query_address2(ras_core, &addr_in, record->addr_out);
 	if (!ret) {
-- 
2.43.0

