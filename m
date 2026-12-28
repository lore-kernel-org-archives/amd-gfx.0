Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D141E606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fli35zjG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 664CA10ECDA;
	Mon, 28 Dec 2026 02:54:28 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010002.outbound.protection.outlook.com [52.101.46.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F22A210EB22
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:54:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eTbm8x1mTqsk8XNDFo/vrc57MT0oTJp8mVSH8dGVS+/MrKO718uC945VcY3mZCBwer22nKabrml+o5zIZIRNO0sm+4W2Bfphqgw3EZlVE4QCh+J5YA8TEExAcZfZQLY062GZgaZAaggyNT64+7EB5u36zRJgdYfHV4VopHRVTErMvD6lV4PymJk6Vb7Y4JPbFQGGIPlbZpstXTvZk2QvizC08zDM4Qhl8DMYg2OExrtLBXG5xt6pigIk4YNGcjatlJhSNjY/jiTrxZ1IM/NN05LaBKW7CAuCQO6ccqFoavwNLM2TOrPaSXqdLHDuikJUHUO12G3cW3k1DRP/LzPROg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PGzlTmg08KJxG+3UrW82fEcsU3kDj7gHdyfn1bRqh/s=;
 b=TvPlJb2DcBeNMyY68+oKNjOnv5j84mHO5KhDuPBhkefLt5OFJqziQgP4tIr9wGLdt4RWordcGYzxoP8eHbibcdb6/YaRo8FvnAyMA2O6D6BSJOdpHOFNatRNkikrXMtecuyusO45DpNfFzPPObLH0QjBSMnJZ57TpYUNzg62S5M7CoNZRqnF29h1WjipTUfsBom/Q5bKjvfU8Z5zW+5gfKN6AAuLg3AMYKJZ/wBwn9Tvx1sbeurnLQs1bSTRZrPKyQLhfPORjXIsMYyry6C/Dw7F/V2gEqUlxNosrdQ/NPE5a0kqVzayxDktgxN9iZ/nGxYE5iymUIRNt2KpBflVOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PGzlTmg08KJxG+3UrW82fEcsU3kDj7gHdyfn1bRqh/s=;
 b=fli35zjG4LFYzalU0kD0zYeopQkwei0op6UDV5iMuXM95zUSOVSKdhwP2+gItEzRFTh7VFP4zd7NSGq7vSjiU0arrHkEdLqZOxmaEL/fOZCUq58OpBy6rnknEcY4ABJMAVaS+e+CXzz/PPID9UiIDskDD4iUc/8MYD5SZ0CdY1s=
Received: from MW4PR04CA0112.namprd04.prod.outlook.com (2603:10b6:303:83::27)
 by DS5PPFA3734E4BA.namprd12.prod.outlook.com (2603:10b6:f:fc00::65c)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:54:15 +0000
Received: from MW3PEPF00001656.namprd21.prod.outlook.com
 (2603:10b6:303:83:cafe::9e) by MW4PR04CA0112.outlook.office365.com
 (2603:10b6:303:83::27) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:54:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001656.mail.protection.outlook.com (10.167.249.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:54:14 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:54:12 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 26/38] drm/amd/ras: track PMFW EEPROM record progress
 separately
Date: Mon, 28 Dec 2026 10:51:24 +0800
Message-ID: <20261228025136.2488454-26-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001656:EE_|DS5PPFA3734E4BA:EE_
X-MS-Office365-Filtering-Correlation-Id: 57e3e7d4-7a30-4bf8-15a4-08df648ddb95
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|261223233116899003|36860700016|23010399003|1800799024|11063799006|56012099006|6133799003|18002099003|22082099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261009221227099003|261022105027099003|261009223027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: rHvpegeIw6ZAD5hxoSxtPvw4tjRJWSgapmtjBM5GUGrGdhvdjtuSZaO57/91EHWRxhKrgn2Lmb+iu9/2sm0VVn1XOnCkVwq5ku54ellr7QYUZI0QFaAxBNzeD3xhWD8FrNqxv5B79Tu80qp79P6I50S+Jke5le2tQ5px+dUZMpCs/7wt0bIPFGPkgiV7jV5tTKRed2cZy8bNakT+vpBmwa8T24qLz3zivB3DPLK0btAAAonHJaS+eTIAQPj8ahTVkILREHGejL/OdfoAJ+SlrSeuWwaNwqbMW5efeyDd4R/Ran8dZ1tvk5jlEXIhLrQ/Y7RdLYYjaQuf8d6tYhZ0MMVXEc98ja3wkwJ5T6nH7k+S76XwCvyY/8uN2wHYfUilk380sLG2L9pEdFlfEIkD4TIkw11W5+O9259HfHkbBC8z2CsgS+7NvgB7uuRJiO8NqVK/shWT6jlv7JGtq+P2MmpyAjjom8fAtXCl4HE5JbtFLovzJUkg8fiBNqK3Gi14mKOcMTu/IM3dW2lDtfaW6cP141YAfqNmzIWmGowTP5vOn+kmApAtvW4dy76ByOsudG+1k6j7Qfn07OHQkDHjtl/d2ZA+T/YzhCjOHImiHnst0pHadajLzpspJhOX0P9HCLTDwPkWcTUN88NgLX2kR5DdFv/NCADvbN8x8UMX8XAWvzHUAYkYeG8xdnzCfZXKF//1BioE5y61ZkBfp3a2RQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(261223233116899003)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009221227099003)(261022105027099003)(261009223027099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: YIGXPjygFMe3Uc2wrgpA3HNhYmDPRe4JnQgPXgOw5m2N5sPEcNPvYseePA1V/S7X0Pr2n/T6chHmg7DLB3suiRtZjHjUInmsqgb9/ttrwrYIKOaMHJuN8RdLzlQV+VcczF7oWvcGEOmpDhMegsrBtq1b7qEAM2o+9OWI/Hah0DvmmVGb8iHxKiq82gqr6jZo34YPnpvZB/tgDjdclYA21iuCHL7wFiee0QKaTnzOQAN1FkrmzJWehlcIZ2ocLCAmfWSnAxieWQOJsRL3WzlvT8lpidcszz9v1SVrmrY9b3SdGYQ+6QD9a3cAEiGkMvi3GT3ODQ3L3CHz/0VS6gHHWt16EX99RPwuNTO3CJRmRiaP6HPLEfVq7kERjM05TnEh9qvS7GnqWFFQPwqe7lHMV7xqwQaUOqVHNeQxKIsS9QcjQPTKujF7QZqu58kCo3rn
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:54:14.6247 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 57e3e7d4-7a30-4bf8-15a4-08df648ddb95
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001656.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPFA3734E4BA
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

ras_umc_dump_fw_records() starts reading from the number of records
saved in the driver table. A PMFW record whose row is already retired
is skipped and never increases that count, so the same record is
fetched and its bad page addresses are printed on every RAS event.

Keep a separate count of PMFW records already processed and advance
it for every record read, including duplicates.

Compare the processed PMFW record count with the deduplicated count
after loading and warn on mismatch, so missing cluster-level dedup in
PMFW stays visible.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_umc.c | 36 +++++++++++++++++++-------
 drivers/gpu/drm/amd/ras/core/ras_umc.h |  1 +
 2 files changed, 28 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.c b/drivers/gpu/drm/amd/ras/core/ras_umc.c
index db4a0d525091..c79c981a001f 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.c
@@ -772,6 +772,17 @@ int ras_umc_add_bad_pages(struct ras_core_context *ras_core,
 	return ret;
 }
 
+static void ras_umc_check_fw_record_count(struct ras_core_context *ras_core)
+{
+	u32 fw_count = ras_core->ras_umc.umc_err_data.fw_record_count;
+	int saved_count = ras_umc_get_saved_eeprom_count(ras_core);
+
+	if (ras_eeprom_mgr_fw_record_enabled(ras_core) && saved_count != fw_count)
+		RAS_DEV_WARN(ras_core->dev,
+			     "PMFW EEPROM has %u records but %d unique bad rows\n",
+			     fw_count, saved_count);
+}
+
 /*
  * read error record array in eeprom and reserve enough space for
  * storing new bad pages
@@ -791,11 +802,15 @@ int ras_umc_load_bad_pages(struct ras_core_context *ras_core)
 		return -ENOMEM;
 
 	ret = ras_eeprom_mgr_get_records(ras_core, 0, bps, ras_num_recs);
-	if (ret)
+	if (ret) {
 		RAS_DEV_ERR(ras_core->dev,
 			"Failed to load EEPROM table records! ret:%d\n", ret);
-	else
+	} else {
+		ras_core->ras_umc.umc_err_data.fw_record_count = ras_num_recs;
 		ret = ras_umc_add_bad_pages(ras_core, bps, ras_num_recs, &c);
+		if (!ret)
+			ras_umc_check_fw_record_count(ras_core);
+	}
 
 	kfree(bps);
 	return ret;
@@ -1115,8 +1130,9 @@ int ras_umc_record_to_nps_record(struct ras_core_context *ras_core,
 
 int ras_umc_dump_fw_records(struct ras_core_context *ras_core)
 {
+	u32 *fw_count = &ras_core->ras_umc.umc_err_data.fw_record_count;
 	struct eeprom_umc_record rec;
-	int eeprom_count, umc_count, new_count = 0;
+	int eeprom_count, new_count = 0;
 	uint32_t c;
 	int i, ret;
 
@@ -1125,26 +1141,28 @@ int ras_umc_dump_fw_records(struct ras_core_context *ras_core)
 	if (eeprom_count <= 0)
 		return eeprom_count;
 
-	umc_count = ras_umc_get_saved_eeprom_count(ras_core);
-	if (umc_count == eeprom_count) {
+	if (*fw_count == eeprom_count) {
 		return 0;
-	} else if (umc_count > eeprom_count) {
-		RAS_DEV_ERR(ras_core->dev, "Invalid error count: eeprom:%d, umc:%d\n",
-			eeprom_count, umc_count);
+	} else if (*fw_count > eeprom_count) {
+		RAS_DEV_ERR(ras_core->dev, "Invalid error count: eeprom:%d, umc:%u\n",
+			eeprom_count, *fw_count);
 		return 0;
 	}
 
-	for (i = umc_count; i < eeprom_count; i++) {
+	for (i = *fw_count; i < eeprom_count; i++) {
 		memset(&rec, 0, sizeof(rec));
 		ret = ras_eeprom_mgr_get_records(ras_core, i, &rec, 1);
 		if (ret)
 			return 0;
 
+		*fw_count = i + 1;
 		c = 0;
 		ret = ras_umc_add_bad_pages(ras_core, &rec, 1, &c);
 		if (!ret)
 			new_count += c;
 	}
 
+	ras_umc_check_fw_record_count(ras_core);
+
 	return new_count;
 }
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.h b/drivers/gpu/drm/amd/ras/core/ras_umc.h
index c65f2d89f291..dd4bf1141b30 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.h
@@ -158,6 +158,7 @@ struct eeprom_store_record {
 struct ras_umc_err_data {
 	struct eeprom_store_record rom_data;
 	struct eeprom_store_record ram_data;
+	u32 fw_record_count;
 };
 
 struct ras_umc {
-- 
2.43.0

