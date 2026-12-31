Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98792606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EvA/05+q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 32BAA10F28B;
	Thu, 31 Dec 2026 07:14:07 +0000 (UTC)
Received: from DM5PR21CU001.outbound.protection.outlook.com
 (mail-centralusazon11011066.outbound.protection.outlook.com [52.101.62.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C7A4510F277
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=caeug9mBms5TLAgfppgPElfzh5RkpghcoWR7Oq/7BTf+kAFayEiaNfifxpW3Uje8vQ6KWi2iQEwJcVYh5u82QCTt7EeSpQlJKHT0r2szbYEpvC1X/n1HU1sMj92zJuZIZ3QQWAGoHHQ6eUpl/8CO35thMjrhhyRrdEV0RCNcsAR1LJkXJkgYaY+XE+Ygaq0wy+GSBrS+R4csI87jJSS96juYf17ujccGB1ERGGt5zPiV2TWKNs02y/GPe4/3BgUStS0ZOF22e26s95BqxdwuaF/zF7629WBVnp/OWxOEFr/a21tyjFJgz13hl/jQ0/bEYqaEVN4wlfAA16AjRZz1Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OxhifXg+k6UpqS9BYCFxHfXfPLx4S5YpGe0VXnMQ/mI=;
 b=oKTbZ6skhcXNKltwC8YbV4nJViDUn8HAtqUbcRG1PeTLHvkB/AtCwh/k/lGyaPN5K82do1YbILIeIfvEsut3xlnMU0wrqLjubfGZADGJN1/3Rxx03R/OIA5OUugxfewUzB0MTWerTc2f7VzVcP0xseJevJk82ir3/LTn53UOpBWgrWQKfv3Uqqt0Dopmo7ysjoUPFxXSVMsbRIiia+VkVU9/K5FM02dhAvts0e2fVVEjWyyXn3RvvkJWZJA6+XrRP6Bx7NKeC13XkkIXmkeMw37n0wD/67xLWpmrbdhrCpx3OanQLRnUay65W4tibzq+7/F8zI2/9+gZzogIsHhOQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OxhifXg+k6UpqS9BYCFxHfXfPLx4S5YpGe0VXnMQ/mI=;
 b=EvA/05+qTWME0YfnLtMHgXiYWNoJ7J4b0iKsPuaTcgL8RllcLv0J4mZESV5CElXCKG9r3jHh3mZwWBskS8hbF3pnmetY7sSulV5/0yF4gmh/KgMBGtRNSyW+IZHUUfoEPNEQbSco3v2ejlKMvfQvR/Vj2Iujl4KEu4IWR2KFyqM=
Received: from PH8P223CA0001.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:2db::32)
 by PH7PR12MB9065.namprd12.prod.outlook.com (2603:10b6:510:1f7::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 31 Dec
 2026 07:13:56 +0000
Received: from CY4PEPF000392DD.namprd03.prod.outlook.com
 (2603:10b6:510:2db:cafe::60) by PH8P223CA0001.outlook.office365.com
 (2603:10b6:510:2db::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:13:56 +0000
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
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:13:55 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:13:40 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 06/46] drm/amd/ras: keep TA address output on the UMC record
Date: Thu, 31 Dec 2026 15:10:42 +0800
Message-ID: <20261231071122.3105806-6-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY4PEPF000392DD:EE_|PH7PR12MB9065:EE_
X-MS-Office365-Filtering-Correlation-Id: bdf18759-d34f-4988-a703-08df670da1cb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|23010399003|1800799024|261223233116899003|36860700016|11063799006|56012099006|3023799007|22082099003|261022113327099003|18002099003|261026140227099003|261022075727099003|261028144727099003|261026135527099003|261021121427099003|261026121527099003|261021135927099003|261021123027099003|261026130827099003|261021133027099003|261022115727099003|261009223027099003|261102123227099003|261022105027099003|261021130227099003|10067099003;
X-Microsoft-Antispam-Message-Info: kjQSvDb3c0H9WREnaRMRPzJUKnP7l+3+KzMJUJTTGrnP82hNEeDUFNe228qqRwO8I8Y6kMD/nv8QC55yoT4bl+RibR5dCtYFrjLgoUkyY++RjMo1laPmV9Fe8TXeJfqdAnPup1jo/BIP+RKz0FQAD8VWZ5/eXt19x8s1b8GosGgwPh1oPBc+vwPumUXqDSoju6YU0MIPDxBXVG9RFC/CAiR/VBWjXsrZhgxpp+f6D3pYf8ue+qFc3Fh4jR+ARCHXBvx9s6vuXrvhLqvJDwd3hkzPgGcwKfQtOpTJs/5o27raagcp+n14XWyWZD/wGct/tpIMhhW7PF4eGlFg9BGRaSQ5c7XdLtgDCQalnrxxsWY3WYT/s0hDkeBaHZWnd7uGreRPUqEqKUrCFrxYPJputi6QcGdpraNIrLn34vGjt3fgd68e6xhZqioC0XiCx15An+l/ac7O8ruN5XuioKPWWXwnp7xPtjLBG5iSImoraUB6Uf/Z7e6wHtxqnXVgR2LcDQER3spGU3P1S7qeXAapB+BDdjt5d5ljRe2k8FyQeAuyuIYD1V9hdh9wqn6GT7ePfTsHsfaGer8aBfopL1K/O7m+Yjl/Vz8j/a0UC9K8+a5NpujKm8kc7zWcm7MoieMX5QOpU8Xeten4S0KKQlToC7hPUto46EMoJc2UqXoi25KdK8J+61ie4YYVTSUyiNP+acBYGaz+oxBN41VbwyIM9g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(23010399003)(1800799024)(261223233116899003)(36860700016)(11063799006)(56012099006)(3023799007)(22082099003)(261022113327099003)(18002099003)(261026140227099003)(261022075727099003)(261028144727099003)(261026135527099003)(261021121427099003)(261026121527099003)(261021135927099003)(261021123027099003)(261026130827099003)(261021133027099003)(261022115727099003)(261009223027099003)(261102123227099003)(261022105027099003)(261021130227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: AyGY8DY3FMxmrbKZAGJG5Rn2KOn7x9pMQVSVipBxq3qTpY6tK7CTyIZ2T8g77jX6N+P/MI/ApgjqXWAAvhLH2hGnP8ApfnXFARuQyaOyAlyMR83WE0Uy5VTJU87f05BuIbMzpFuzoe5VSvgSxzlwUvmHTj93LL21nffmY06fVoLveFRv2WmLD/FLnjRu1yKyMYFfYvKD776NXTQ0qXfocaktsXLyL50A8cs8WLXLtxdCaWZhSrUL9XtqAYjKGZaSpGFM8M3E1SgRUZgFALdNASLQqeveAkfM9evC9Z5j7eh/bQkbKIFEoU3SDjzOuqwgDJi487S3RZNbjnlZeQDf3oc7JUXvHU1PrrjYiZGt5ysShyvj9N5RG3hhfB+cnHs1QC49kYE/fGcejbtK7vYRugHp4J2naJoocC+eQIRbPqy7Ox1fX0hoPImNFu9MH+q8
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:13:55.5729 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bdf18759-d34f-4988-a703-08df670da1cb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY4PEPF000392DD.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9065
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

Store the QUERY_ADDRESS2 result on the record instead of a stack
buffer. Copies kept in the radix tree or rom/ram clear the pointer
so they do not own the buffer. A successful v15 bank conversion
returns 0.

Signed-off-by: Tao Zhou <tao.zhou1@amd.com>
Reviewed-by: YiPeng Chai <YiPeng.Chai@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_umc.c       | 24 +++++--
 drivers/gpu/drm/amd/ras/core/ras_umc.h       |  2 +-
 drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c | 68 +++++++++++++-------
 3 files changed, 65 insertions(+), 29 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.c b/drivers/gpu/drm/amd/ras/core/ras_umc.c
index a059c7123386..8af267a07311 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.c
@@ -638,17 +638,25 @@ static bool ras_umc_check_retired_record(struct ras_core_context *ras_core,
 	return false;
 }
 
+static void ras_umc_copy_record(struct eeprom_umc_record *dst,
+				const struct eeprom_umc_record *src)
+{
+	memcpy(dst, src, sizeof(*dst));
+	/* Host context only; stored records do not own the TA output. */
+	dst->addr_out = NULL;
+}
+
 static int ras_umc_log_record(struct ras_core_context *ras_core,
 				struct eeprom_umc_record *record)
 {
 	struct eeprom_umc_record *rec;
 	int ret;
 
-	rec = kzalloc(sizeof(*rec), GFP_KERNEL);
+	rec = kzalloc_obj(*rec);
 	if (!rec)
 		return -ENOMEM;
 
-	memcpy(rec, record, sizeof(*rec));
+	ras_umc_copy_record(rec, record);
 
 	ret = ras_umc_log_ecc(ras_core, rec->cur_nps_retired_row_pfn, rec);
 	if (ret)
@@ -690,7 +698,7 @@ static int ras_umc_update_eeprom_rom_data(struct ras_core_context *ras_core,
 		return	-ENOMEM;
 	}
 
-	memcpy(&data->bps[data->count], bps, sizeof(*data->bps));
+	ras_umc_copy_record(&data->bps[data->count], bps);
 	data->count++;
 	data->space_left--;
 
@@ -721,7 +729,7 @@ static int ras_umc_update_eeprom_ram_data(struct ras_core_context *ras_core,
 
 	for (j = 0; j < nr_page_pfns; j++) {
 		bps->cur_nps_retired_row_pfn = page_pfns[j];
-		memcpy(&data->bps[data->count], bps, sizeof(*data->bps));
+		ras_umc_copy_record(&data->bps[data->count], bps);
 		data->count++;
 		data->space_left--;
 	}
@@ -1059,10 +1067,16 @@ int ras_umc_fill_eeprom_record(struct ras_core_context *ras_core,
 }
 
 int ras_umc_fill_eeprom_record2(struct ras_core_context *ras_core,
-	struct ras_ta_addr_output *addr_out, struct eeprom_umc_record *record)
+		struct eeprom_umc_record *record)
 {
+	struct ras_ta_addr_output *addr_out;
 	struct eeprom_umc_record *err_rec = record;
 
+	if (!record || !record->addr_out)
+		return -EINVAL;
+
+	addr_out = record->addr_out;
+
 	/* Set bad page pfn and nps mode */
 	EEPROM_RECORD_SETUP_UMC_ADDR_AND_NPS(err_rec,
 			RAS_ADDR_TO_PFN(addr_out->pa_out), addr_out->nps_out);
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.h b/drivers/gpu/drm/amd/ras/core/ras_umc.h
index 9bfd00949fdf..f17da59fbacf 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.h
@@ -220,7 +220,7 @@ int ras_umc_fill_eeprom_record(struct ras_core_context *ras_core,
 		uint64_t err_addr, uint32_t umc_inst, struct umc_phy_addr *cur_nps_addr,
 		enum umc_memory_partition_mode cur_nps, struct eeprom_umc_record *record);
 int ras_umc_fill_eeprom_record2(struct ras_core_context *ras_core,
-		struct ras_ta_addr_output *addr_out, struct eeprom_umc_record *record);
+		struct eeprom_umc_record *record);
 
 int ras_umc_get_badpage_count(struct ras_core_context *ras_core);
 int ras_umc_get_badpage_record(struct ras_core_context *ras_core, uint32_t index, void *record);
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c b/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
index 3e4babbaf6a5..25c381fa0fb5 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
@@ -102,32 +102,51 @@ static int convert_bank_to_nps_addr(struct ras_core_context *ras_core,
 static int umc_v15_0_bank_to_eeprom_record(struct ras_core_context *ras_core,
 		struct ras_bank_ecc *bank, struct eeprom_umc_record *record)
 {
-	struct ras_ta_addr_output addr_out;
+	struct ras_ta_addr_output *saved = record->addr_out;
+	struct ras_ta_addr_output *addr_out = NULL;
 	int ret;
 
-	memset(&addr_out, 0, sizeof(addr_out));
-	/* Host buffer for the page list that follows the fixed TA output. */
-	addr_out.row_cluster = kcalloc(ras_core->ras_umc.max_pages_per_row,
-			sizeof(struct ras_ta_addr_row_cluster), GFP_KERNEL);
-	if (!addr_out.row_cluster)
-		return -ENOMEM;
+	/*
+	 * Keep a caller-provided output. Otherwise allocate one for this
+	 * call and drop it before returning. Its row cluster is the host
+	 * buffer for the page list that follows the fixed TA output.
+	 */
+	if (!saved) {
+		ret = ras_umc_alloc_row_pages(ras_core, NULL, NULL, &addr_out);
+		if (ret)
+			return ret;
+		record->addr_out = addr_out;
+	}
 
-	ret = convert_bank_to_nps_addr(ras_core, bank, &addr_out, bank->nps);
+	ret = convert_bank_to_nps_addr(ras_core, bank, record->addr_out,
+				       bank->nps);
 	if (ret)
 		goto out;
 
-	ras_umc_fill_eeprom_record2(ras_core, &addr_out, record);
+	ret = ras_umc_fill_eeprom_record2(ras_core, record);
+	if (ret)
+		goto out;
 
-	/* If the bank being converted already has a timestamp,
+	/*
+	 * If the bank being converted already has a timestamp,
 	 * then use the bank's timestamp.
 	 */
 	if (bank->timestamp)
 		record->ts = bank->timestamp;
 
-	lookup_bad_pages_in_a_row(ras_core, &addr_out, NULL, 0, bank->seq_no, true);
+	ret = lookup_bad_pages_in_a_row(ras_core, record->addr_out, NULL, 0,
+					bank->seq_no, true);
+	if (ret < 0)
+		goto out;
+
+	/* Page count is not a status. Success must return 0. */
+	ret = 0;
 
 out:
-	kfree(addr_out.row_cluster);
+	if (!saved) {
+		record->addr_out = NULL;
+		ras_umc_free_row_pages(ras_core, NULL, &addr_out);
+	}
 	return ret;
 }
 
@@ -136,16 +155,18 @@ static int convert_eeprom_record_to_nps_addr(struct ras_core_context *ras_core,
 {
 	struct device_system_info dev_info = {0};
 	struct ras_ta_addr_input addr_in;
-	struct ras_ta_addr_output addr_out;
+	struct ras_ta_addr_output *addr_out = NULL;
 	int ret;
 
-	memset(&addr_in, 0, sizeof(addr_in));
-	memset(&addr_out, 0, sizeof(addr_out));
-	addr_out.row_cluster = kcalloc(ras_core->ras_umc.max_pages_per_row,
-			sizeof(struct ras_ta_addr_row_cluster), GFP_KERNEL);
-	if (!addr_out.row_cluster)
-		return -ENOMEM;
+	/*
+	 * This conversion only needs the TA output. The caller that
+	 * retires the row owns the page list.
+	 */
+	ret = ras_umc_alloc_row_pages(ras_core, NULL, NULL, &addr_out);
+	if (ret)
+		return ret;
 
+	memset(&addr_in, 0, sizeof(addr_in));
 	ras_core_get_device_system_info(ras_core, &dev_info);
 
 	addr_in.ma = record->address;
@@ -154,13 +175,14 @@ static int convert_eeprom_record_to_nps_addr(struct ras_core_context *ras_core,
 	addr_in.para.socket_id = dev_info.socket_id;
 	addr_in.nps_out = nps;
 	addr_in.addr_type = RAS_TA_ADDR_MA_CH_IDX;
-	ret = convert_ma_to_pa(ras_core, &addr_in, &addr_out);
+	ret = convert_ma_to_pa(ras_core, &addr_in, addr_out);
 	if (!ret) {
-		*pa_flip_mask = addr_out.cluster_para.pa_mask;
-		*pa = addr_out.pa_out | addr_out.cluster_para.pa_mask;
+		/* pa_mask is the flip mask. The retired PA includes those bits. */
+		*pa_flip_mask = addr_out->cluster_para.pa_mask;
+		*pa = addr_out->pa_out | addr_out->cluster_para.pa_mask;
 	}
 
-	kfree(addr_out.row_cluster);
+	ras_umc_free_row_pages(ras_core, NULL, &addr_out);
 	return ret;
 }
 
-- 
2.43.0

