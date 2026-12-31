Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CDFF606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1jNeE/bY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 445C610F28F;
	Thu, 31 Dec 2026 07:14:14 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010049.outbound.protection.outlook.com [52.101.61.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B4FDF10F28D
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SLy6HdFkX1mXJ7cDvT2lcTg5Ng7ogrm3+6QapQ7wkhd99c2o/VylkF6y5pUxmDyxRHRb75HVBMhkdFRsOPUypD9I3M+yV8J+5jS2DrVOOD5BKXKeiAAPNu+oPi4h4Q95QmlLvruZEjLfrLSj2kfEU6kqF7CGOwmDOx8vW7PN+IGp+Yw3tehJfe6Z2q3iRkeSWuVZnLKq4+wXr5Sd/8fgBixiZ6kjsrLJCavIyp+mmyTckwWRoZng1w2QPyNH5KK8FweG7SKtJod/xXBSB6tMN5UuHa3jtQ6wy2ZAaPFHSGXCfkFlPd6icW6fIdhoO6RrRCbiCcRekHVvtLzn1EaABw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7U5W0Szfz/aC5n1h/WueOQRlnHfWWk6XeepKZcrpcsk=;
 b=nB07RP46pfBdgV2tq9lriz61m14N2CUALpEzoMkPaE12KJHpf0SIKwoOwS1ourJinG+0u2OlTx7mv0s6dG+glueID3j/thd/+NzBZ2CKFLU1Up5KyDP+b7IJOt8KnIjdkUio9iihmFKS0+7XJGfs4SUx50XzeV+0goKpjh9VLVsdXcHqekxTbv/w++NKp+UCe2N1kWqcqSZeGn4fzgGOGbEizo+H7ewyWt1goiTJnDnXaf4NpyO3U0i7TzbXG7WqxFv98SW4zNcTJFlRTWLrplsmkt86yqZWPdO9vkiq2uBiC12zq9+A1Y1QFCSH3HJCS/amH7/n34sb6zsnxLMZxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7U5W0Szfz/aC5n1h/WueOQRlnHfWWk6XeepKZcrpcsk=;
 b=1jNeE/bYvzs9aaijSZY5KzGzESXkwk31WnXTnj6wgkaoVe5MDDborPxcPp8WRvLPN3fEspOMImXFgJeGFjvfJaL9v5wq/sP6UxsZBKjCCX9uWqRvIhHwmjhx1bXwd4oYff3gTODO4/MjNgOvjAgtw9d7fSm7+2Hnm2SVMuBFiDs=
Received: from PH8P223CA0014.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:2db::33)
 by MW4PR12MB5627.namprd12.prod.outlook.com (2603:10b6:303:16a::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 07:14:02 +0000
Received: from CY4PEPF000392DD.namprd03.prod.outlook.com
 (2603:10b6:510:2db:cafe::15) by PH8P223CA0014.outlook.office365.com
 (2603:10b6:510:2db::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:14:02 +0000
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
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:14:01 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:13:55 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 13/46] drm/amd/ras: encapsulate UMC flip and cluster helpers
Date: Thu, 31 Dec 2026 15:10:49 +0800
Message-ID: <20261231071122.3105806-13-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY4PEPF000392DD:EE_|MW4PR12MB5627:EE_
X-MS-Office365-Filtering-Correlation-Id: fceed17f-0c50-4385-fefb-08df670da59f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|36860700016|23010399003|1800799024|82310400026|376014|18002099003|22082099003|10067099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|261022105027099003|261028144727099003|261021123027099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: yYSIRDrpI0YNAf9fLGSmeezQTXf+hnJA6cudngzuAVb2oaDyvP+xMwgmdiSLvYRczrwsoMIN7zANnszOohoOyuXHJ5wkdgJq/FaOxCEm85C/A6Or+MWDRySyrZqocDUJg0WpAmLb02WCnMlAgSAGbcZnJjllN6dkJB829h/9vfgF30CTmtYTHVBIeTY90zk7iDEJHW2xPumw4H+WgkFJ6mgUEin6HojUE47oz7LH+7Ai5nZPZudIA0z0Buoez49kJvoBJj3leCXq2lC1/TKEqDhvuxle67iMAlCAL+NYmFVDWbZI7sIqn8PSvU2Qs+fEd3IRIHfKXM8g8uVoQD/cHVzTYM3mzOBCJEanVlOSPEecWmlmE+VWq4TNFkQS59lXDrKGBwnepyWXAQz9ohCEJhX4Dz2DBfFHcmMFh7hmYJzhcbfqG/bsQXqoRV/uM5iKWmQ1NqiZ2qPxZePI1LP6XNaL6kCnX/WPrGpVwGH/Yl5P66rKikoFW+HbsnXS7gzux6mXv/4UNsqIEQdIAHCt5QIKUPBeesM+32STPN7u7Xfe0O8tJG3t3KpiObdnPJZS8XFfqsW8xxlXp/wU1E1iJx9jH9r8yBdpgTIE44PBAuS1UIKvzD5SfcwyuQTO4AD1LilGIMO28Id4i8XdybyINKPbLhKvdoM3lou0MPJHy45gbRC6Q2r7lr8yzsJdweVaJFZW3iXbl9hChZ7gb5NOGA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(261223233116899003)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022105027099003)(261028144727099003)(261021123027099003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: esyNSRjbzPGkG6603GvZ8cAiAXtclDHdaz0cFCrMeYyCSbKcdEvQe8LqJpzIbviqNqBB4UfsEoKh2KO4vZqxQeYg3Uj9AYSMPfbMIE7iGY1mn41mDDUxDdJWb/r6Hh/cPIVfrKpv9JXN/zx0povssbyfglnRuhrjBLKd+RrNHtKHSbO7FKX2qvOrFxZqbArvr9fCMrE909sMj7Y71lsadsF9wRHK4AznMTFsjFthgPRvnTucWQ7cKJhlNRbiluO4AH1icYj0As7WBR1y9ar2kHyRYZxIej1/+ew01ZTNxEzM2xDIg4y3LdXh6Oy9qZeILsgrlwCFHV8exkWkkLCfnc19ZPWYGCSdATCn665+PzWpfYhv3QYF3BqoFwXhCFA0azENoy1v7iD7oO0jN2liixeCo4g/PS6gONLzQMhYJgVWKSBdYQR8seWOJxLjLGG4
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:01.9977 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fceed17f-0c50-4385-fefb-08df670da59f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY4PEPF000392DD.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB5627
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

The flip-mask path and the TA cluster path each get their own helper
for page expansion, retirement checks, and page logging. The callers
only choose which path to use.

Signed-off-by: Tao Zhou <tao.zhou1@amd.com>
Reviewed-by: YiPeng Chai <YiPeng.Chai@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_umc.c | 310 ++++++++++++++-----------
 1 file changed, 172 insertions(+), 138 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.c b/drivers/gpu/drm/amd/ras/core/ras_umc.c
index f0fe775c775d..eaba512cbac1 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.c
@@ -268,8 +268,10 @@ int ras_umc_free_row_pages(struct ras_core_context *ras_core,
 	return 0;
 }
 
-static int ras_umc_expand_row_pages(struct ras_core_context *ras_core,
-	struct eeprom_umc_record *record, uint64_t *page_pfns, uint32_t nr_page_pfns)
+/* Legacy path: the driver derives the row from the PA flip mask. */
+static int ras_umc_expand_flip_pages(struct ras_core_context *ras_core,
+	struct eeprom_umc_record *record, uint64_t *page_pfns,
+	uint32_t nr_page_pfns)
 {
 	uint64_t retired_addr = RAS_PFN_TO_ADDR(record->cur_nps_retired_row_pfn);
 	uint64_t flip_mask = record->cur_nps_pa_flip_mask;
@@ -277,53 +279,70 @@ static int ras_umc_expand_row_pages(struct ras_core_context *ras_core,
 	uint64_t row_pa, addr;
 	uint32_t count = 0;
 
-	if (!page_pfns || !nr_page_pfns)
+	if (!retired_addr)
 		return -ENOEXEC;
 
-	/* Legacy path: the driver derives the row from the PA flip mask. */
-	if (flip_mask) {
-		if (!retired_addr)
-			return -ENOEXEC;
+	row_pa = retired_addr & ~(flip_mask);
 
-		row_pa = retired_addr & ~(flip_mask);
+	if ((count < nr_page_pfns) &&
+	    !ras_core_check_address_sanity(ras_core, row_pa))
+		page_pfns[count++] = RAS_ADDR_TO_PFN(row_pa);
 
-		if ((count < nr_page_pfns) &&
-		    !ras_core_check_address_sanity(ras_core, row_pa))
-			page_pfns[count++] = RAS_ADDR_TO_PFN(row_pa);
+	subset = flip_mask;
+	while (subset) {
+		addr = row_pa ^ subset;
 
-		subset = flip_mask;
-		while (subset) {
-			addr = row_pa ^ subset;
+		if (count >= nr_page_pfns)
+			break;
 
-			if (count >= nr_page_pfns)
-				break;
+		if (!ras_core_check_address_sanity(ras_core, addr))
+			page_pfns[count++] = RAS_ADDR_TO_PFN(addr);
 
-			if (!ras_core_check_address_sanity(ras_core, addr))
-				page_pfns[count++] = RAS_ADDR_TO_PFN(addr);
+		subset = (subset - 1) & flip_mask;
+	}
 
-			subset = (subset - 1) & flip_mask;
-		}
-	} else {
-		struct ras_ta_addr_output *addr_out = record->addr_out;
-		uint32_t i, nr = nr_page_pfns;
+	return count;
+}
+
+/* Pages come from the TA row cluster on this record. */
+static int ras_umc_expand_cluster_pages(struct ras_core_context *ras_core,
+	struct eeprom_umc_record *record, uint64_t *page_pfns,
+	uint32_t nr_page_pfns)
+{
+	struct ras_ta_addr_output *addr_out = record->addr_out;
+	uint64_t addr;
+	uint32_t i, count = 0;
+	uint32_t nr = nr_page_pfns;
 
-		/* Pages come from the TA row cluster on this record. */
-		if (!addr_out || !addr_out->row_cluster)
-			return -EINVAL;
+	if (!addr_out || !addr_out->row_cluster)
+		return -EINVAL;
 
-		nr = min3(nr, ras_core->ras_umc.max_pages_per_row,
-			  addr_out->cluster_para.actual_pgnum);
+	nr = min3(nr, ras_core->ras_umc.max_pages_per_row,
+		  addr_out->cluster_para.actual_pgnum);
 
-		for (i = 0; i < nr; i++) {
-			addr = addr_out->row_cluster[i].pa;
-			if (!ras_core_check_address_sanity(ras_core, addr))
-				page_pfns[count++] = RAS_ADDR_TO_PFN(addr);
-		}
+	for (i = 0; i < nr; i++) {
+		addr = addr_out->row_cluster[i].pa;
+		if (!ras_core_check_address_sanity(ras_core, addr))
+			page_pfns[count++] = RAS_ADDR_TO_PFN(addr);
 	}
 
 	return count;
 }
 
+static int ras_umc_expand_row_pages(struct ras_core_context *ras_core,
+	struct eeprom_umc_record *record, uint64_t *page_pfns, uint32_t nr_page_pfns)
+{
+	if (!page_pfns || !nr_page_pfns)
+		return -ENOEXEC;
+
+	if (record->cur_nps_pa_flip_mask)
+		return ras_umc_expand_flip_pages(ras_core, record, page_pfns,
+						 nr_page_pfns);
+
+	return ras_umc_expand_cluster_pages(ras_core, record, page_pfns,
+					    nr_page_pfns);
+}
+
 int ras_umc_convert_record_to_row_pages(struct ras_core_context *ras_core,
 	struct eeprom_umc_record *record, uint64_t *page_pfns, uint32_t nr_page_pfns)
 {
@@ -677,10 +696,40 @@ static bool ras_umc_check_logged_record(struct ras_core_context *ras_core,
 	return res ? true : false;
 }
 
-static bool ras_umc_check_retired_record(struct ras_core_context *ras_core,
+/* An empty cluster is not a retired row. */
+static bool ras_umc_check_retired_cluster(struct ras_core_context *ras_core,
 				struct eeprom_umc_record *record)
 {
 	struct ras_ta_addr_output *addr_out = record->addr_out;
+	uint64_t saved_pfn;
+	uint32_t i, nr;
+	bool retired = true;
+
+	if (!addr_out || !addr_out->row_cluster ||
+	    !addr_out->cluster_para.actual_pgnum)
+		return false;
+
+	nr = min_t(uint32_t,
+		   addr_out->cluster_para.actual_pgnum,
+		   ras_core->ras_umc.max_pages_per_row);
+
+	saved_pfn = record->cur_nps_retired_row_pfn;
+	for (i = 0; i < nr; i++) {
+		record->cur_nps_retired_row_pfn =
+			RAS_ADDR_TO_PFN(addr_out->row_cluster[i].pa);
+		if (!ras_umc_check_logged_record(ras_core, record)) {
+			retired = false;
+			break;
+		}
+	}
+	record->cur_nps_retired_row_pfn = saved_pfn;
+
+	return retired;
+}
+
+static bool ras_umc_check_retired_record(struct ras_core_context *ras_core,
+				struct eeprom_umc_record *record)
+{
 	uint32_t nps;
 	int ret;
 
@@ -692,37 +741,10 @@ static bool ras_umc_check_retired_record(struct ras_core_context *ras_core,
 		return true;
 	}
 
-	if (record->cur_nps_pa_flip_mask) {
-		if (ras_umc_check_logged_record(ras_core, record))
-			return true;
-	} else {
-		uint64_t saved_pfn;
-		uint32_t i, nr;
-		bool retired = true;
-
-		/* An empty cluster is not a retired row. */
-		if (!addr_out || !addr_out->row_cluster ||
-		    !addr_out->cluster_para.actual_pgnum)
-			return false;
-
-		nr = min_t(uint32_t,
-			   addr_out->cluster_para.actual_pgnum,
-			   ras_core->ras_umc.max_pages_per_row);
+	if (record->cur_nps_pa_flip_mask)
+		return ras_umc_check_logged_record(ras_core, record);
 
-		saved_pfn = record->cur_nps_retired_row_pfn;
-		for (i = 0; i < nr; i++) {
-			record->cur_nps_retired_row_pfn =
-				RAS_ADDR_TO_PFN(addr_out->row_cluster[i].pa);
-			if (!ras_umc_check_logged_record(ras_core, record)) {
-				retired = false;
-				break;
-			}
-		}
-		record->cur_nps_retired_row_pfn = saved_pfn;
-		return retired;
-	}
-
-	return false;
+	return ras_umc_check_retired_cluster(ras_core, record);
 }
 
 static void ras_umc_copy_record(struct eeprom_umc_record *dst,
@@ -733,98 +755,110 @@ static void ras_umc_copy_record(struct eeprom_umc_record *dst,
 	dst->addr_out = NULL;
 }
 
-static int ras_umc_log_record(struct ras_core_context *ras_core,
-				struct eeprom_umc_record *record,
-				uint64_t *page_pfns, uint32_t nr_page_pfns)
+static int ras_umc_log_flip_record(struct ras_core_context *ras_core,
+				struct eeprom_umc_record *record)
 {
 	struct eeprom_umc_record *rec;
 	int ret;
 
-	if (!record || !page_pfns || !nr_page_pfns)
-		return -EINVAL;
-
-	if (record->cur_nps_pa_flip_mask) {
-		rec = kzalloc_obj(*rec);
-		if (!rec)
-			return -ENOMEM;
+	rec = kzalloc_obj(*rec);
+	if (!rec)
+		return -ENOMEM;
 
-		ras_umc_copy_record(rec, record);
+	ras_umc_copy_record(rec, record);
 
-		ret = ras_umc_log_ecc(ras_core, rec->cur_nps_retired_row_pfn, rec);
-		if (ret)
-			kfree(rec);
+	ret = ras_umc_log_ecc(ras_core, rec->cur_nps_retired_row_pfn, rec);
+	if (ret)
+		kfree(rec);
 
-		return ret;
-	}
+	return ret;
+}
 
-	/*
-	 * Allocate every page record before inserting any of them.
-	 * The retirement check skips a cluster only when every PFN is
-	 * already logged, so a mixed cluster reaches this loop. An
-	 * existing PFN stays logged and the missing pages are retired.
-	 * A later failure removes only the pages inserted by this call.
-	 */
-	{
-		struct ras_umc *ras_umc = &ras_core->ras_umc;
-		struct eeprom_umc_record **recs;
-		uint32_t i;
+/*
+ * Allocate every page record before inserting any of them.
+ * The retirement check skips a cluster only when every PFN is
+ * already logged, so a mixed cluster reaches this loop. An
+ * existing PFN stays logged and the missing pages are retired.
+ * A later failure removes only the pages inserted by this call.
+ */
+static int ras_umc_log_cluster_pages(struct ras_core_context *ras_core,
+	struct eeprom_umc_record *record, uint64_t *page_pfns,
+	uint32_t nr_page_pfns)
+{
+	struct ras_umc *ras_umc = &ras_core->ras_umc;
+	struct eeprom_umc_record **recs;
+	uint32_t i;
+	int ret;
 
-		recs = kcalloc(nr_page_pfns, sizeof(*recs), GFP_KERNEL);
-		if (!recs)
-			return -ENOMEM;
+	recs = kcalloc(nr_page_pfns, sizeof(*recs), GFP_KERNEL);
+	if (!recs)
+		return -ENOMEM;
 
-		for (i = 0; i < nr_page_pfns; i++) {
-			recs[i] = kzalloc_obj(*recs[i]);
-			if (!recs[i]) {
-				ret = -ENOMEM;
-				goto free_unlogged;
-			}
-			ras_umc_copy_record(recs[i], record);
-			recs[i]->cur_nps_retired_row_pfn = page_pfns[i];
+	for (i = 0; i < nr_page_pfns; i++) {
+		recs[i] = kzalloc_obj(*recs[i]);
+		if (!recs[i]) {
+			ret = -ENOMEM;
+			goto free_unlogged;
 		}
+		ras_umc_copy_record(recs[i], record);
+		recs[i]->cur_nps_retired_row_pfn = page_pfns[i];
+	}
 
-		ret = 0;
-		for (i = 0; i < nr_page_pfns; i++) {
-			ret = ras_umc_log_ecc(ras_core,
-				recs[i]->cur_nps_retired_row_pfn, recs[i]);
-			if (ret == -EEXIST) {
-				kfree(recs[i]);
-				recs[i] = NULL;
-				ret = 0;
-				continue;
-			}
-			if (ret)
-				break;
+	ret = 0;
+	for (i = 0; i < nr_page_pfns; i++) {
+		ret = ras_umc_log_ecc(ras_core,
+			recs[i]->cur_nps_retired_row_pfn, recs[i]);
+		if (ret == -EEXIST) {
+			kfree(recs[i]);
+			recs[i] = NULL;
+			ret = 0;
+			continue;
 		}
+		if (ret)
+			break;
+	}
 
-		if (ret) {
-			void *slot;
-			uint32_t j;
+	if (ret) {
+		void *slot;
+		uint32_t j;
+
+		kfree(recs[i]);
+		recs[i] = NULL;
+		for (j = i + 1; j < nr_page_pfns; j++)
+			kfree(recs[j]);
+		for (j = 0; j < i; j++) {
+			if (!recs[j])
+				continue;
 
-			kfree(recs[i]);
-			recs[i] = NULL;
-			for (j = i + 1; j < nr_page_pfns; j++)
-				kfree(recs[j]);
-			for (j = 0; j < i; j++) {
-				if (!recs[j])
-					continue;
-
-				mutex_lock(&ras_umc->tree_lock);
-				slot = radix_tree_delete(&ras_umc->root,
-					recs[j]->cur_nps_retired_row_pfn);
-				mutex_unlock(&ras_umc->tree_lock);
-				kfree(slot);
-			}
+			mutex_lock(&ras_umc->tree_lock);
+			slot = radix_tree_delete(&ras_umc->root,
+				recs[j]->cur_nps_retired_row_pfn);
+			mutex_unlock(&ras_umc->tree_lock);
+			kfree(slot);
 		}
-		kfree(recs);
-		return ret;
+	}
+	kfree(recs);
+	return ret;
 
 free_unlogged:
-		while (i--)
-			kfree(recs[i]);
-		kfree(recs);
-		return ret;
-	}
+	while (i--)
+		kfree(recs[i]);
+	kfree(recs);
+	return ret;
+}
+
+static int ras_umc_log_record(struct ras_core_context *ras_core,
+				struct eeprom_umc_record *record,
+				uint64_t *page_pfns, uint32_t nr_page_pfns)
+{
+	if (!record || !page_pfns || !nr_page_pfns)
+		return -EINVAL;
+
+	if (record->cur_nps_pa_flip_mask)
+		return ras_umc_log_flip_record(ras_core, record);
+
+	return ras_umc_log_cluster_pages(ras_core, record, page_pfns,
+					 nr_page_pfns);
 }
 
 /* alloc/realloc bps array */
-- 
2.43.0

