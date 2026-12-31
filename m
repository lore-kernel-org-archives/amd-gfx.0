Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C9EC606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KtpmoAJX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B8D310F289;
	Thu, 31 Dec 2026 07:14:12 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011049.outbound.protection.outlook.com [52.101.52.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4DEB510F277
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:06 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PIO23M8+k5ouhDqmCZ/w//XWQZZm3B7dcLbS02E9X5sLO6bkdxujndcq702stJb5UtSjo/wRG9bV/5i6H3mOFKvcYQsn5gPaz00j/dTQeTU6yMp/Ix+mcEIh/nO7B8KjKzm012213LUJqOmwBTuFBif98pCNJEateWaDvBP7MDy/CrSaTqOJgLmxoyog33sPD5v5N7X5bW8PDSdmGs1Kr8Avc1kmg6j1sjLp+QSpkG03uAMY0nvRDbtNpDKb3zu+63BjFda48ACT1AmTGokW+aP7E9ub+S3xLGZGeyPv9/+1Uj0lCp7udo0h3cZVL0KZ+gAzB4wiafQPP7xOI6zCjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5/Fh0XsK8hR9MCteTOUm4pModgMuKeeSKg3JQZ0OXWs=;
 b=FFBZcJxFia+fRB00EYEqNp3FVRiVo8jURKE0YYLpfLrcwibE1oh5YmpH2Y87H+amODkPHOGlMWoofIhxXncg//LJfDOu1K0Z/uIPDzr05BWbVeOayP51fjDnNPKsMNXmvE5+IcNSXKJ5qKDNuagsARQDfZug6IXEL+TdFZnVF6n3bJFVcZBy1fqE2+zgi/Qj0wgVaYjrlqDGKiCkzBMEX0SMjOGVWXW/ZyJg2qy+RBV4CpaanKGUdADs9xAk2j8gWBytHIRrQhU7FqlNHaVkkSx7EUyHkCMZwDQosfABXHHzcJtfSiUPmqHCx7VV9uS3/QQ5epj+9cy2eQIaKqvtnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5/Fh0XsK8hR9MCteTOUm4pModgMuKeeSKg3JQZ0OXWs=;
 b=KtpmoAJXIKBWQduHUWnKbzPuyyXDplXcq8+E21A9qHVZycqSoBa2GFB9aaUVeC9NXRDy05AFIEBU3o444YC5sMZdWU58sggcrFwUbk/KaqWGR+04iJW2N7hwjbYxkNGbjFamc0/0jNPFFvpDDZMhFhxz9qiXCntRUmxc+Fi08Ig=
Received: from PH8P223CA0010.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:2db::20)
 by SA1PR12MB7296.namprd12.prod.outlook.com (2603:10b6:806:2ba::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 07:13:57 +0000
Received: from CY4PEPF000392DD.namprd03.prod.outlook.com
 (2603:10b6:510:2db:cafe::7b) by PH8P223CA0010.outlook.office365.com
 (2603:10b6:510:2db::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:13:57 +0000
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
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:13:56 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:13:42 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 07/46] drm/amd/ras: retire UMC rows from the per-call TA
 cluster
Date: Thu, 31 Dec 2026 15:10:43 +0800
Message-ID: <20261231071122.3105806-7-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY4PEPF000392DD:EE_|SA1PR12MB7296:EE_
X-MS-Office365-Filtering-Correlation-Id: b042f360-1333-415d-508b-08df670da273
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|261223233116899003|18002099003|22082099003|10067099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003|261009223027099003|261009221227099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: AkQJBRNynFapqh5xldaYcZH4CS51eRaq8cqsh4W8mqV9tvLO0s2ijkxzyxgqq8N8tkonLhSAy1+UhgY51cE94U+UjJ0PBaHK8vcBvLCVJdfYbFmHeeLKnweoearIS3lVd8YRdrKnlana6I7rAT7XLvm3vTP51BE1+ohzfnPPWGI5tYP4W0N4VQq8/lp2d/wckJOi2ZcjRO4hfIf8Ay6jwolVbD7/rvRWndxfMco4qhUT/385FKuXiOrHFua31vNY7bRnHjTu6N6MGEW4NBozf1RwLe8X/ICrPYgtmq0Qaav0qgutPvJ+lU2/2uIQIH4/Nd2SPz3BgYyQ5vMUw8YAfmgMJwX3nDPQBX1rVv7FIBY9qpASFFaLM5o97zGfv2Q+/jj80p0IL+01mGEdc0E8toLiUy1Xk6dEqZN+/skDd5cJ2WGAAEcZ6/N52+AKmkvA0Wsax6eWM5Ml/3JEmKKzKxwKTUzV+JIOWDmRbSwTp0yS8VBHJJ4lFEqyJwlO2zEkky4oxsNfd/cGOX1vtD11vEXmT7+FQQiGA+I3FE8jXRuO0FZQjLzrRA0+B3SY1qtev2gzNGNw+KIKZfF1jJ83uH1l2yjBtFQHNxpGyIWoWTY4Y7XX3fbb3VwgNlfUjK2CnvW60ZSUcPYmD1UlGpcsfit8Wb3pxevmECDSHdy9G10lEhQMrSda2dy/Z2sWZ5+pZzyc7tvr+1W4wwHQQ1OU2A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(261223233116899003)(18002099003)(22082099003)(10067099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261009223027099003)(261009221227099003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 05MxPVl3lWJvyZ8pODSqV3xAeoNjlhAPX6hQFWbwT2cLheUoNVgMr6UT+Ur/BnAvoZoYiZZTOky6mPnr3YiwzQ3B0cS1CMzFpJv2V55BBRZYW7HjFZUwszoF7/YDeMn0wBWrfmKbzqy9eaqqpKy2wflhyMj2DdIwR1kuP8oZ8MoPSz+F29hLAckmjvY61UeU/QQzWEE+jqa3hu0g2IEZP1kwlhVjBsvDl7Gvth23RBrufIEv/VhObWhn+jr3FjKpx8MWWfxukx8/DlGDun70R26OgDhtNYEtenOLEj3ngg7w94eo0G+XAQyc1WEf2fMJt0lvqM4Sl+xydm7ef/FAMZgGgj6iTgkPP6fAfGT2z9F5IZVQOTLOHQSyQVu6o1Fo93AKK4Zj43zewXzD9DUTLgS38PHSScjDAxEWEqcie+8ZZ9dsSV96Od9xR/7m8iDU
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:13:56.6721 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b042f360-1333-415d-508b-08df670da273
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY4PEPF000392DD.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7296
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

When a record has no PA flip mask, retire the pages the TA returned
in its row cluster. The caller owns that cluster: log_bad_bank and
add_bad_pages allocate it with the page list and attach it to the
records being converted. A reused scratch output drops the previous
record's page count before the next record is translated. Older UMC
versions keep the flip-mask path.

An empty cluster is not treated as already retired. Page logging
stops on the first error and drops related pages.

Signed-off-by: Tao Zhou <tao.zhou1@amd.com>
Reviewed-by: YiPeng Chai <YiPeng.Chai@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_umc.c       | 300 ++++++++++++++++---
 drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c |  19 +-
 2 files changed, 268 insertions(+), 51 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.c b/drivers/gpu/drm/amd/ras/core/ras_umc.c
index 8af267a07311..98d6ae4f0c6e 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.c
@@ -277,27 +277,49 @@ static int ras_umc_expand_row_pages(struct ras_core_context *ras_core,
 	uint64_t row_pa, addr;
 	uint32_t count = 0;
 
-	if (!retired_addr || !flip_mask || !page_pfns || !nr_page_pfns)
+	if (!page_pfns || !nr_page_pfns)
 		return -ENOEXEC;
 
-	row_pa = retired_addr & ~(flip_mask);
+	/* Legacy path: the driver derives the row from the PA flip mask. */
+	if (flip_mask) {
+		if (!retired_addr)
+			return -ENOEXEC;
 
-	if ((count < nr_page_pfns) &&
-	    !ras_core_check_address_sanity(ras_core, row_pa))
-		page_pfns[count++] = RAS_ADDR_TO_PFN(row_pa);
+		row_pa = retired_addr & ~(flip_mask);
 
-	subset = flip_mask;
-	while (subset) {
-		addr = row_pa ^ subset;
+		if ((count < nr_page_pfns) &&
+		    !ras_core_check_address_sanity(ras_core, row_pa))
+			page_pfns[count++] = RAS_ADDR_TO_PFN(row_pa);
 
-		if (count >= nr_page_pfns)
-			break;
+		subset = flip_mask;
+		while (subset) {
+			addr = row_pa ^ subset;
+
+			if (count >= nr_page_pfns)
+				break;
+
+			if (!ras_core_check_address_sanity(ras_core, addr))
+				page_pfns[count++] = RAS_ADDR_TO_PFN(addr);
+
+			subset = (subset - 1) & flip_mask;
+		}
+	} else {
+		struct ras_ta_addr_output *addr_out = record->addr_out;
+		uint32_t i, nr = nr_page_pfns;
 
-		if (!ras_core_check_address_sanity(ras_core, addr))
-			page_pfns[count++] = RAS_ADDR_TO_PFN(addr);
+		/* Pages come from the TA row cluster on this record. */
+		if (!addr_out || !addr_out->row_cluster)
+			return -EINVAL;
 
-		subset = (subset - 1) & flip_mask;
-	};
+		nr = min3(nr, ras_core->ras_umc.max_pages_per_row,
+			  addr_out->cluster_para.actual_pgnum);
+
+		for (i = 0; i < nr; i++) {
+			addr = addr_out->row_cluster[i].pa;
+			if (!ras_core_check_address_sanity(ras_core, addr))
+				page_pfns[count++] = RAS_ADDR_TO_PFN(addr);
+		}
+	}
 
 	return count;
 }
@@ -305,26 +327,49 @@ static int ras_umc_expand_row_pages(struct ras_core_context *ras_core,
 int ras_umc_convert_record_to_row_pages(struct ras_core_context *ras_core,
 	struct eeprom_umc_record *record, uint64_t *page_pfns, uint32_t nr_page_pfns)
 {
-	uint32_t new_nps;
-	int ret, count = 0;
+	struct ras_ta_addr_output *addr_out = NULL;
+	bool allocated = false;
+	int ret = 0, count = 0;
 
 	if (!page_pfns || !nr_page_pfns || !record ||
 	    (record->cur_nps > UMC_MEMORY_PARTITION_MODE_NPS8))
 		return -EINVAL;
 
-	if (!record->cur_nps || !record->cur_nps_retired_row_pfn ||
-	    !record->cur_nps_pa_flip_mask) {
-		new_nps = record->cur_nps ?
+	/*
+	 * Direct callers (for example soc_pa conversion) do not attach an
+	 * output. Give this call one and release it before returning.
+	 * add_bad_pages attaches its own and keeps ownership.
+	 */
+	if (!record->addr_out) {
+		ret = ras_umc_alloc_row_pages(ras_core, NULL, NULL, &addr_out);
+		if (ret)
+			return ret;
+		record->addr_out = addr_out;
+		allocated = true;
+	}
+
+	if ((!record->cur_nps || !record->cur_nps_retired_row_pfn) &&
+	    !record->addr_out->cluster_para.actual_pgnum) {
+		uint32_t new_nps = record->cur_nps ?
 			record->cur_nps : ras_core_get_curr_nps_mode(ras_core);
+
 		ret = ras_umc_record_to_nps_record(ras_core, record, new_nps);
 		if (ret)
-			return ret;
+			goto out;
 	}
 
-	count = ras_umc_expand_row_pages(ras_core, record, page_pfns, nr_page_pfns);
+	count = ras_umc_expand_row_pages(ras_core, record, page_pfns,
+					 nr_page_pfns);
 	if (count >= 0)
 		record->cur_nps_valid_page_num = count;
 
+out:
+	if (allocated) {
+		record->addr_out = NULL;
+		ras_umc_free_row_pages(ras_core, NULL, &addr_out);
+	}
+	if (ret)
+		return ret;
 	return count;
 }
 
@@ -422,9 +467,20 @@ int ras_umc_log_bad_bank(struct ras_core_context *ras_core, struct ras_bank_ecc
 {
 	struct ras_umc *ras_umc = &ras_core->ras_umc;
 	struct eeprom_umc_record umc_rec = {0};
+	struct ras_ta_addr_output *addr_out = NULL;
 	uint32_t c = 0;
 	int ret;
 
+	/*
+	 * Bank conversion and the retirement check share this cluster.
+	 * add_bad_pages allocates its own page list under umc_lock.
+	 */
+	ret = ras_umc_alloc_row_pages(ras_core, NULL, NULL, &addr_out);
+	if (ret)
+		return ret;
+
+	umc_rec.addr_out = addr_out;
+
 	mutex_lock(&ras_umc->bank_log_lock);
 	ret = ras_umc_bank_to_umc_record(ras_core, bank, &umc_rec);
 	if (ret)
@@ -442,6 +498,8 @@ int ras_umc_log_bad_bank(struct ras_core_context *ras_core, struct ras_bank_ecc
 
 out:
 	mutex_unlock(&ras_umc->bank_log_lock);
+	umc_rec.addr_out = NULL;
+	ras_umc_free_row_pages(ras_core, NULL, &addr_out);
 	return ret;
 }
 
@@ -622,18 +680,47 @@ static bool ras_umc_check_logged_record(struct ras_core_context *ras_core,
 static bool ras_umc_check_retired_record(struct ras_core_context *ras_core,
 				struct eeprom_umc_record *record)
 {
-	uint32_t nps = 0;
+	struct ras_ta_addr_output *addr_out = record->addr_out;
+	uint32_t nps;
 	int ret;
 
 	nps = ras_core_get_curr_nps_mode(ras_core);
 	ret = ras_umc_record_to_nps_record(ras_core, record, nps);
 	if (ret) {
-		RAS_DEV_ERR(ras_core->dev, "Failed to translate nps record! ret:%d\n", ret);
+		RAS_DEV_ERR(ras_core->dev,
+			    "Failed to translate nps record! ret:%d\n", ret);
 		return true;
 	}
 
-	if (ras_umc_check_logged_record(ras_core, record))
-		return true;
+	if (record->cur_nps_pa_flip_mask) {
+		if (ras_umc_check_logged_record(ras_core, record))
+			return true;
+	} else {
+		uint64_t saved_pfn;
+		uint32_t i, nr;
+		bool retired = true;
+
+		/* An empty cluster is not a retired row. */
+		if (!addr_out || !addr_out->row_cluster ||
+		    !addr_out->cluster_para.actual_pgnum)
+			return false;
+
+		nr = min_t(uint32_t,
+			   addr_out->cluster_para.actual_pgnum,
+			   ras_core->ras_umc.max_pages_per_row);
+
+		saved_pfn = record->cur_nps_retired_row_pfn;
+		for (i = 0; i < nr; i++) {
+			record->cur_nps_retired_row_pfn =
+				RAS_ADDR_TO_PFN(addr_out->row_cluster[i].pa);
+			if (!ras_umc_check_logged_record(ras_core, record)) {
+				retired = false;
+				break;
+			}
+		}
+		record->cur_nps_retired_row_pfn = saved_pfn;
+		return retired;
+	}
 
 	return false;
 }
@@ -647,22 +734,97 @@ static void ras_umc_copy_record(struct eeprom_umc_record *dst,
 }
 
 static int ras_umc_log_record(struct ras_core_context *ras_core,
-				struct eeprom_umc_record *record)
+				struct eeprom_umc_record *record,
+				uint64_t *page_pfns, uint32_t nr_page_pfns)
 {
 	struct eeprom_umc_record *rec;
 	int ret;
 
-	rec = kzalloc_obj(*rec);
-	if (!rec)
-		return -ENOMEM;
+	if (!record || !page_pfns || !nr_page_pfns)
+		return -EINVAL;
 
-	ras_umc_copy_record(rec, record);
+	if (record->cur_nps_pa_flip_mask) {
+		rec = kzalloc_obj(*rec);
+		if (!rec)
+			return -ENOMEM;
 
-	ret = ras_umc_log_ecc(ras_core, rec->cur_nps_retired_row_pfn, rec);
-	if (ret)
-		kfree(rec);
+		ras_umc_copy_record(rec, record);
 
-	return ret;
+		ret = ras_umc_log_ecc(ras_core, rec->cur_nps_retired_row_pfn, rec);
+		if (ret)
+			kfree(rec);
+
+		return ret;
+	}
+
+	/*
+	 * Allocate every page record before inserting any of them.
+	 * The retirement check skips a cluster only when every PFN is
+	 * already logged, so a mixed cluster reaches this loop. An
+	 * existing PFN stays logged and the missing pages are retired.
+	 * A later failure removes only the pages inserted by this call.
+	 */
+	{
+		struct ras_umc *ras_umc = &ras_core->ras_umc;
+		struct eeprom_umc_record **recs;
+		uint32_t i;
+
+		recs = kcalloc(nr_page_pfns, sizeof(*recs), GFP_KERNEL);
+		if (!recs)
+			return -ENOMEM;
+
+		for (i = 0; i < nr_page_pfns; i++) {
+			recs[i] = kzalloc_obj(*recs[i]);
+			if (!recs[i]) {
+				ret = -ENOMEM;
+				goto free_unlogged;
+			}
+			ras_umc_copy_record(recs[i], record);
+			recs[i]->cur_nps_retired_row_pfn = page_pfns[i];
+		}
+
+		ret = 0;
+		for (i = 0; i < nr_page_pfns; i++) {
+			ret = ras_umc_log_ecc(ras_core,
+				recs[i]->cur_nps_retired_row_pfn, recs[i]);
+			if (ret == -EEXIST) {
+				kfree(recs[i]);
+				recs[i] = NULL;
+				ret = 0;
+				continue;
+			}
+			if (ret)
+				break;
+		}
+
+		if (ret) {
+			void *slot;
+			uint32_t j;
+
+			kfree(recs[i]);
+			recs[i] = NULL;
+			for (j = i + 1; j < nr_page_pfns; j++)
+				kfree(recs[j]);
+			for (j = 0; j < i; j++) {
+				if (!recs[j])
+					continue;
+
+				mutex_lock(&ras_umc->tree_lock);
+				slot = radix_tree_delete(&ras_umc->root,
+					recs[j]->cur_nps_retired_row_pfn);
+				mutex_unlock(&ras_umc->tree_lock);
+				kfree(slot);
+			}
+		}
+		kfree(recs);
+		return ret;
+
+free_unlogged:
+		while (i--)
+			kfree(recs[i]);
+		kfree(recs);
+		return ret;
+	}
 }
 
 /* alloc/realloc bps array */
@@ -766,29 +928,71 @@ int ras_umc_add_bad_pages(struct ras_core_context *ras_core,
 	struct eeprom_umc_record *bps, uint32_t bps_sz, uint32_t *valid_sz)
 {
 	struct ras_umc *ras_umc = &ras_core->ras_umc;
+	struct ras_ta_addr_output *addr_out = NULL;
 	uint64_t *page_pfns = NULL;
 	uint32_t nr_page_pfns = 0;
+	uint32_t pages_cap = 0;
 	int nr_valid_pfns = 0;
 	uint32_t i, c = 0;
+	bool need_addr = false;
 	int ret = 0;
 
 	if (!bps || !bps_sz || !valid_sz)
 		return -EINVAL;
 
-	ret = ras_umc_alloc_row_pages(ras_core, &page_pfns, &nr_page_pfns, NULL);
+	for (i = 0; i < bps_sz; i++) {
+		if (!bps[i].addr_out) {
+			need_addr = true;
+			break;
+		}
+	}
+
+	/*
+	 * One cluster for the records that do not already have one.
+	 * The loop runs under umc_lock, so the buffer is not shared
+	 * across callers. A pre-attached output is left to its owner.
+	 */
+	ret = ras_umc_alloc_row_pages(ras_core, &page_pfns, &nr_page_pfns,
+				      need_addr ? &addr_out : NULL);
 	if (ret)
 		return ret;
 
+	pages_cap = nr_page_pfns;
+
 	mutex_lock(&ras_umc->umc_lock);
 	for (i = 0; i < bps_sz; i++) {
-		if (ras_umc_check_retired_record(ras_core, &bps[i]))
+		bool attached = false;
+		uint32_t row_nr = pages_cap;
+
+		if (!bps[i].addr_out) {
+			/* Scratch output is reused. Drop the previous page count. */
+			addr_out->cluster_para.actual_pgnum = 0;
+			bps[i].addr_out = addr_out;
+			attached = true;
+		}
+
+		if (ras_umc_check_retired_record(ras_core, &bps[i])) {
+			if (attached)
+				bps[i].addr_out = NULL;
 			continue;
+		}
+
+		/*
+		 * Flip-mask records expand inside the full page buffer.
+		 * A TA cluster is only actual_pgnum entries long.
+		 */
+		if (!bps[i].cur_nps_pa_flip_mask && bps[i].addr_out) {
+			row_nr = min_t(uint32_t,
+				       bps[i].addr_out->cluster_para.actual_pgnum,
+				       pages_cap);
+		}
 
 		nr_valid_pfns = ras_umc_convert_record_to_row_pages(ras_core,
-					&bps[i], page_pfns, nr_page_pfns);
+					&bps[i], page_pfns, row_nr);
 		if (nr_valid_pfns < 0) {
 			RAS_DEV_ERR(ras_core->dev,
-				"Failed to lookup record bad pages! %d\n", nr_valid_pfns);
+				"Failed to lookup record bad pages! %d\n",
+				nr_valid_pfns);
 			ret = nr_valid_pfns;
 			goto out;
 		}
@@ -797,7 +1001,8 @@ int ras_umc_add_bad_pages(struct ras_core_context *ras_core,
 		if (ret)
 			goto out;
 
-		ret = ras_umc_log_record(ras_core, &bps[i]);
+		ret = ras_umc_log_record(ras_core, &bps[i], page_pfns,
+					 nr_valid_pfns);
 		if (ret)
 			goto out;
 
@@ -808,6 +1013,9 @@ int ras_umc_add_bad_pages(struct ras_core_context *ras_core,
 				&bps[i], page_pfns, nr_valid_pfns);
 		if (ret)
 			goto out;
+
+		if (attached)
+			bps[i].addr_out = NULL;
 		c++;
 	}
 
@@ -820,8 +1028,15 @@ int ras_umc_add_bad_pages(struct ras_core_context *ras_core,
 	}
 
 out:
+	for (i = 0; i < bps_sz; i++) {
+		if (addr_out && bps[i].addr_out == addr_out)
+			bps[i].addr_out = NULL;
+	}
 	mutex_unlock(&ras_umc->umc_lock);
-	ras_umc_free_row_pages(ras_core, page_pfns, NULL);
+	if (need_addr)
+		ras_umc_free_row_pages(ras_core, page_pfns, &addr_out);
+	else
+		ras_umc_free_row_pages(ras_core, page_pfns, NULL);
 	return ret;
 }
 
@@ -1205,6 +1420,11 @@ int ras_umc_record_to_nps_record(struct ras_core_context *ras_core,
 	if (!save_nps && !ch_idx_v2)
 		return ras_umc_eeprom_rec2nps_rec(ras_core, record, nps);
 
+	/* QUERY_ADDRESS2 already filled this record's row cluster. */
+	if (record->addr_out &&
+	    record->addr_out->cluster_para.actual_pgnum)
+		return 0;
+
 	if (!ras_umc->ip_func || !ras_umc->ip_func->eeprom_record_to_nps_record)
 		return -EOPNOTSUPP;
 
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c b/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
index 25c381fa0fb5..604b1f54fdd4 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
@@ -155,16 +155,14 @@ static int convert_eeprom_record_to_nps_addr(struct ras_core_context *ras_core,
 {
 	struct device_system_info dev_info = {0};
 	struct ras_ta_addr_input addr_in;
-	struct ras_ta_addr_output *addr_out = NULL;
 	int ret;
 
 	/*
-	 * This conversion only needs the TA output. The caller that
-	 * retires the row owns the page list.
+	 * The caller owns the TA output. This conversion must not
+	 * allocate another page list.
 	 */
-	ret = ras_umc_alloc_row_pages(ras_core, NULL, NULL, &addr_out);
-	if (ret)
-		return ret;
+	if (!record || !record->addr_out || !record->addr_out->row_cluster)
+		return -EINVAL;
 
 	memset(&addr_in, 0, sizeof(addr_in));
 	ras_core_get_device_system_info(ras_core, &dev_info);
@@ -175,14 +173,13 @@ static int convert_eeprom_record_to_nps_addr(struct ras_core_context *ras_core,
 	addr_in.para.socket_id = dev_info.socket_id;
 	addr_in.nps_out = nps;
 	addr_in.addr_type = RAS_TA_ADDR_MA_CH_IDX;
-	ret = convert_ma_to_pa(ras_core, &addr_in, addr_out);
+	ret = convert_ma_to_pa(ras_core, &addr_in, record->addr_out);
 	if (!ret) {
-		/* pa_mask is the flip mask. The retired PA includes those bits. */
-		*pa_flip_mask = addr_out->cluster_para.pa_mask;
-		*pa = addr_out->pa_out | addr_out->cluster_para.pa_mask;
+		/* v15 retires the TA cluster, not a PA flip mask. */
+		*pa_flip_mask = 0;
+		*pa = record->addr_out->pa_out;
 	}
 
-	ras_umc_free_row_pages(ras_core, NULL, &addr_out);
 	return ret;
 }
 
-- 
2.43.0

