Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3FDE606A683
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qCNbRl3p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5444610F2C7;
	Thu, 31 Dec 2026 07:15:06 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011061.outbound.protection.outlook.com [52.101.57.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6E82910F2B8
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=os7p2jPAqI7xUNJLJVaRF7oLhKKJZ5sZTKU99iuR6qJG6kf5pNcPfjmsquAAScUjDQD7YzLzwxGWwuhht91MABos6r4RbZMZk8udX0Ph2z1OBfAuj2jIydkYCiOBJORHc32zOP+yfL6aY4Bz6K+FbtAKIpWQeQwGNaoTfykGxQ0Mc4TKGx5P3oztHi+JPubuBEYa7XCqLGBF2jk1Uol41g2ObMg5vN7Ztu50v/X7WWLMKmZTxU4bt656ee0Zr9M3oYUMcLKc1IVyg60IXCSfIQRUykenf+C/Ccq6tqXf3Za40nHy9OFzupybF8YE7tbHHBUBt/O2qSY6DRxC3bQ+7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XvrBMqke4hPPIg+pL0ISu+cHDL4WS+uLbUxx9/kdFeE=;
 b=yzI57TUl3++wrpPbiq+3xyZIgaFVKTvWRlqCW+qsTYKnnXckpEETA61X5Myq/z+zo/SgZ+bVWJXU16k0ZcQZgWyClG5p3ldWPi5iiZvGL5I0np4R2441SDOHvss46kGL+TGylDX7bWYdNAs1/sFZSouyUe2lzpkgVc0EkPVcm7DC2hcqXjtYqWsd3PK8WjdSQ7JD/N14bpupQxWXirAXEmvGR5ntP0MfMsfImirmxljfXCgK8T02bgAS5445PQFljuHe2L57FCldllEfneY0gtrLmphwbeloXz5+/Xfj+iREJ647+sng7LbentBQj9yW/HxBvtO0wzv6oqowA+Mujg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XvrBMqke4hPPIg+pL0ISu+cHDL4WS+uLbUxx9/kdFeE=;
 b=qCNbRl3p4AtgYgvL4vgyjpx5PpH1/6zP9l1Qj47Yf4qkPfTOmo9tcjjhYpMbMS1VYWLJW6lQyRRKbxmQK2B/6ezxyJAjAY0cFvygvMG+Ldb+XcON3lEHcSe3fDVKusLB35A/oN+hP2usMAGRv8S5ax39E4we4mGxSGLXSBh1bzw=
Received: from MW4PR04CA0246.namprd04.prod.outlook.com (2603:10b6:303:88::11)
 by LY0PR12MB281605.namprd12.prod.outlook.com (2603:10b6:404:21d::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 07:14:49 +0000
Received: from SJ1PEPF000037B7.namprd05.prod.outlook.com
 (2603:10b6:303:88:cafe::3c) by MW4PR04CA0246.outlook.office365.com
 (2603:10b6:303:88::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:14:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037B7.mail.protection.outlook.com (10.167.244.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:14:48 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:46 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, YiPeng Chai <YiPeng.Chai@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 37/46] drm/amd/ras: Fix reloading EEPROM records when
 duplicates exist
Date: Thu, 31 Dec 2026 15:11:13 +0800
Message-ID: <20261231071122.3105806-37-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B7:EE_|LY0PR12MB281605:EE_
X-MS-Office365-Filtering-Correlation-Id: 48284499-42c8-442f-70ea-08df670dc1a8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|261223233116899003|1800799024|23010399003|82310400026|376014|18002099003|22082099003|261022105027099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261009223027099003|261102123227099003|261026140227099003|261028144727099003|261022075727099003|261021123027099003|261021121427099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 9fU70eS+WyaEnXQGB/dej0NoX80BA9hZRJDUnidj+T5ySL4qRtjpIDKCVc24zQc0XXBX+3ynnF49WdbLhlqdjs9T4WeOZznZgIP9zruVTjkuPLwcB74e6zsei5RtmgguxjbIXW8n3DxaSMELpdO7lO9fWDYKSJfPb/su5681FeKdo6G/bsrjxYCOT10byQ1gCC4CkV9UOQa+eWDQjP1kwHTRHNx0IQlter2enl1Al9DldO/FOIqjrUgrEc0tjIewAH7oCdeEcu3nmedcGuvqeB5wolZUYPEIUvDpEutOZtiBlGT07K4i9Z7FeZ8xCe29UeCuxh34a1XJfZZiYj6XwRmI8iBtSkzPT+B6FNGZqriJNmbMc8n40hXmuwcvJASggGq1NpO0+IhRprlhYLSehYUvCShyGRABTczWyL2oyDSfmlGuAFL17dFeWSfx4V0W9BkbjNRLZ8CHRJ2BREbaqDGRExX8Dv60OfGNyllHLDCguyb3cnDJ+2ZN1xwiTpCY5HLFsOb3Zki/lOa3LZq+p4Kq0aeDdzuPow8R6mySx6uqctVYBBqgeYv1t+nYmxCbqAlw7sJTCd2YEoUNv6jVuzbXvgY+09NxvpGKAYoSYXG/RiTm0WyKRvAZnW4nMppBNqCMablxmmJGBMKx+Tb5sfMius/yJPSZjhYAezpsiLRmVKE9SxcnpRLx5ZTA5ps0wR47nA6j5CQ7vnPHEw0BYA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(261223233116899003)(1800799024)(23010399003)(82310400026)(376014)(18002099003)(22082099003)(261022105027099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261009223027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261022075727099003)(261021123027099003)(261021121427099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: c7JrB5MXMHXOThFTsBMe6zCY7VyrW1A0JwfPTGY+Cu8MOhKYGuC9zzYFi/VIlP8mTJ13CaDGp7BpveJG2fyH2drbErAYRTqF+5Flob8/VONjl5Ym73MKl+vV3yaxpU2MY+GKvuQJVVyp+Fig20KxVr3a+xHhQlfpzH+AhB8rcCBHV+RnAdcfaDKGDCg+zo63JbobIBL9VsVrPHCt9FSgB48GXsVLuJsHQ4K5HdLlmGGIIA4F0c1yTW/j0u0nPnYSCKLefdUvmoC0YF0AJQv8XeNx16SRX7F5WjE30ptuv2SrZdnggbC8IPivehPB9xucKiki+TrX0tVWPu2PICze2YjiuKmErFmW+w+cmZJdo+Ig4cF5psxwCO2K4LH0nHLYu23pPn2gH2m6X3MRurRWbmAY7rAXlnjOE0QzW2FTFgZ4FI/GukfbjzJCKHa/3l9q
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:48.9932 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 48284499-42c8-442f-70ea-08df670dc1a8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB281605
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

ras_core_eeprom_recovery() skips the reload when saved_count reaches
the EEPROM record count. saved_count counts the unique entries in
rom_data, while the EEPROM may contain duplicate records, so the check
can fail and the EEPROM records are loaded again. The reload also sets
saved_count to rom_data.count, which can mark runtime records that are
not saved yet as saved, and they are never written to the EEPROM.

Rename fw_record_count to eeprom_loaded_count and use it for the
recovery check. It counts the raw EEPROM records loaded by the driver,
including duplicates, plus the records the driver appends when it owns
the EEPROM. For PMFW-owned EEPROM, ras_umc_dump_fw_records() keeps
updating it. It is now set only after the loaded records are added
successfully.

V2:
  Skip counting saved records only when bad pages are read back
  from EEPROM (aca_from_eeprom).

Signed-off-by: YiPeng Chai <YiPeng.Chai@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/core.c    |  2 +-
 drivers/gpu/drm/amd/ras/core/ras_umc.c | 18 +++++++++++++-----
 drivers/gpu/drm/amd/ras/core/ras_umc.h |  4 +++-
 3 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/core.c b/drivers/gpu/drm/amd/ras/core/core.c
index c8cea7a9970d..aa0e51dc1dd3 100644
--- a/drivers/gpu/drm/amd/ras/core/core.c
+++ b/drivers/gpu/drm/amd/ras/core/core.c
@@ -301,7 +301,7 @@ static int ras_core_eeprom_recovery(struct ras_core_context *ras_core)
 		return count;
 
 	/* Avoid bad page to be loaded again after gpu reset */
-	if (ras_umc_get_saved_eeprom_count(ras_core) >= count)
+	if (ras_umc_get_eeprom_loaded_count(ras_core) >= count)
 		return 0;
 
 	ret = ras_umc_load_bad_pages(ras_core);
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.c b/drivers/gpu/drm/amd/ras/core/ras_umc.c
index e449eef8a2ac..9726240465f5 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.c
@@ -1116,7 +1116,7 @@ int ras_umc_add_bad_pages(struct ras_core_context *ras_core,
 
 static void ras_umc_check_fw_record_count(struct ras_core_context *ras_core)
 {
-	u32 fw_count = ras_core->ras_umc.umc_err_data.fw_record_count;
+	u32 fw_count = ras_core->ras_umc.umc_err_data.eeprom_loaded_count;
 	int saved_count = ras_umc_get_saved_eeprom_count(ras_core);
 
 	if (ras_eeprom_mgr_fw_record_enabled(ras_core) && saved_count != fw_count)
@@ -1131,6 +1131,7 @@ static void ras_umc_check_fw_record_count(struct ras_core_context *ras_core)
  */
 int ras_umc_load_bad_pages(struct ras_core_context *ras_core)
 {
+	struct ras_umc_err_data *err_data = &ras_core->ras_umc.umc_err_data;
 	struct eeprom_umc_record *bps;
 	uint32_t c = 0;
 	int ras_num_recs, ret;
@@ -1148,11 +1149,10 @@ int ras_umc_load_bad_pages(struct ras_core_context *ras_core)
 		RAS_DEV_ERR(ras_core->dev,
 			"Failed to load EEPROM table records! ret:%d\n", ret);
 	} else {
-		ras_core->ras_umc.umc_err_data.fw_record_count = ras_num_recs;
 		ret = ras_umc_add_bad_pages(ras_core, bps, ras_num_recs, &c);
 		if (!ret) {
-			ras_core->ras_umc.umc_err_data.rom_data.saved_count =
-				ras_core->ras_umc.umc_err_data.rom_data.count;
+			err_data->eeprom_loaded_count = ras_num_recs;
+			err_data->rom_data.saved_count = err_data->rom_data.count;
 			ras_umc_check_fw_record_count(ras_core);
 		}
 	}
@@ -1208,6 +1208,9 @@ static int ras_umc_save_bad_pages(struct ras_core_context *ras_core)
 			ras_umc_count_valid_pages(ras_core,
 				&data->bps[data->saved_count], save_count));
 		data->saved_count += save_count;
+		/* Records read back from EEPROM are counted by ras_umc_dump_fw_records(). */
+		if (!ras_eeprom_mgr_is_aca_from_eeprom(ras_core))
+			ras_umc->umc_err_data.eeprom_loaded_count += save_count;
 
 		/* The table is only tagged as over threshold while the new
 		 * records are written out, so the status has to be
@@ -1404,6 +1407,11 @@ int ras_umc_get_saved_eeprom_count(struct ras_core_context *ras_core)
 	return err_data->rom_data.count;
 }
 
+int ras_umc_get_eeprom_loaded_count(struct ras_core_context *ras_core)
+{
+	return ras_core->ras_umc.umc_err_data.eeprom_loaded_count;
+}
+
 int ras_umc_get_badpage_count(struct ras_core_context *ras_core)
 {
 	struct eeprom_store_record *data = &ras_core->ras_umc.umc_err_data.ram_data;
@@ -1532,7 +1540,7 @@ int ras_umc_record_to_nps_record(struct ras_core_context *ras_core,
 
 int ras_umc_dump_fw_records(struct ras_core_context *ras_core)
 {
-	u32 *fw_count = &ras_core->ras_umc.umc_err_data.fw_record_count;
+	u32 *fw_count = &ras_core->ras_umc.umc_err_data.eeprom_loaded_count;
 	struct eeprom_umc_record rec;
 	int eeprom_count, new_count = 0;
 	uint32_t c;
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.h b/drivers/gpu/drm/amd/ras/core/ras_umc.h
index bd34d3580a0b..b6711e3f7ef1 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.h
@@ -171,7 +171,8 @@ struct eeprom_store_record {
 struct ras_umc_err_data {
 	struct eeprom_store_record rom_data;
 	struct eeprom_store_record ram_data;
-	u32 fw_record_count;
+	/* EEPROM records loaded, or appended by the driver; may include duplicates */
+	u32 eeprom_loaded_count;
 };
 
 struct ras_umc {
@@ -230,6 +231,7 @@ int ras_umc_load_bad_pages(struct ras_core_context *ras_core);
 int ras_umc_add_bad_pages(struct ras_core_context *ras_core,
 	struct eeprom_umc_record *bps, uint32_t bps_sz, uint32_t *valid_sz);
 int ras_umc_get_saved_eeprom_count(struct ras_core_context *ras_core);
+int ras_umc_get_eeprom_loaded_count(struct ras_core_context *ras_core);
 int ras_umc_clean_badpage_data(struct ras_core_context *ras_core);
 int ras_umc_fill_eeprom_record(struct ras_core_context *ras_core,
 		uint64_t err_addr, uint32_t umc_inst, struct umc_phy_addr *cur_nps_addr,
-- 
2.43.0

