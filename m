Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E64606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=y28Ui8lz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6CDA110F26E;
	Thu, 31 Dec 2026 07:13:59 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012051.outbound.protection.outlook.com [52.101.53.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8977010F260
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:13:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vSNk8swY9bwwK8ELpdpq1+U0zUPtRIdYfwuTu/F6Xx+k3cQzHPrDQj50vSWQisKSmP29x04DJ3okPPt6UclP37Ou+UiNJhPfGa7iFoiio9y2rWKISDP+AjwUqzFn9PyoxQT9Uhjoy2WxaAWLcD7JZkvypO0Z3jLaqP2rtPzun4EE+bdMjQ9Llm8L1ykH+97FDQoodUVGAKUeGWb80S8RHplK1YCcuMunUnA0TAeaRgn/0O5v8yMGbH7eako0Vz5tdW7NjjL62KzTJaNdodljTGYJ2UchLcRAG+ANncdEJPQyKiFwOMDCH5eAKlPxN5P9Nsz8CGN0ixECNgqcfJY/IQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=te/ZXiiPExrIlWZmqQBkZJ6bITs0TIYQa6/85TLc0pg=;
 b=E92ob83RHcg/hdYwssKXQZlBd/rloAIRIDISxjcVBr97vkGt47vD2S5dM/pP1w0ElAo1StGjO/jSl6TPOQWXXlRwOUkpHHfWDiiAcZwmpo6sDnccPqBZf97YLT6VM3SPvejvN5SztvM+Yg7ozV31WHPSNSYdltl+DVmIRmy/yjZjINj1y3oFPn3r2SyiVwHg1fQVzuZka/ynMa++5BgzkwiO0Ulwc2lQAJL+rBhQ35cJq6kyUiwFGa8x8QGOMG7qBKyLvmwjVBKoNZl/suZFlhMys5gv8aVfxXnhSBM3DsLjPJ5KIo34XHgcEfbxojvRi9zMIApWFQNsCdivLDyrVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=te/ZXiiPExrIlWZmqQBkZJ6bITs0TIYQa6/85TLc0pg=;
 b=y28Ui8lzDKq58SHZMqZvN52ixTQ8kWz3MbW0Po6t4gNGtu2q40gbM/HobDiZDL4TihAiTHvXPrqFX7AgPH8HOfF6DpPuVxBDH3Zjh6eCOf/b6tjni3H2mhSE+qY/mBV63o6+/cMHjN2nmlF0bah6AYeX+WZ3Gq0GYWl2k4/mKUo=
Received: from MW4PR04CA0374.namprd04.prod.outlook.com (2603:10b6:303:81::19)
 by IA0PR12MB7580.namprd12.prod.outlook.com (2603:10b6:208:43b::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 07:13:40 +0000
Received: from SJ1PEPF000037BB.namprd05.prod.outlook.com
 (2603:10b6:303:81:cafe::2c) by MW4PR04CA0374.outlook.office365.com
 (2603:10b6:303:81::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:13:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037BB.mail.protection.outlook.com (10.167.244.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:13:39 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:13:36 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 04/46] drm/amd/ras: support RAS TA QUERY_ADDRESS2 cmd for umc
 v15_0
Date: Thu, 31 Dec 2026 15:10:40 +0800
Message-ID: <20261231071122.3105806-4-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037BB:EE_|IA0PR12MB7580:EE_
X-MS-Office365-Filtering-Correlation-Id: ef24d27c-ce13-454c-0c1c-08df670d97f3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|261223233116899003|23010399003|1800799024|376014|36860700016|11063799006|56012099006|6133799003|3023799007|22082099003|18002099003|261022075727099003|261009223027099003|261028144727099003|261026135527099003|261026140227099003|261021123027099003|261026121527099003|261021121427099003|261102123227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: f+mVLsDN6fXop6y0SWgHdKgz8ePiykGNqYhmmbiEvzRycIFFitAQC9HWFt7L7zkC3bNj/xEQhvePTv70OGX4MPIgLbbAxZ7qm+yQvZmH1uxNmPpB/Rg/3WWK0XjY9sDbqTvN5TZjC7FTlWXynn5yTb3+RZCIpiUTHa4Tvghge2sK05O/iG2BNBQW76EWe3CFBUEkBQqoqoxgMggV3n6BuGNmij5qGG1l6kGmrDc35+qlHoOGkyCmedjFBGYnKhMa7XdmZ+Yhw5IZyCkBhkRcAMgFNaUuDjvoaN7cUgmJ35HDzEKYKh+P6T73EyQNlJpLNio36ZdYth2IUL+iTlkYAWFwID8uHHfLUgOPc5omJQ1yaNFX8kP5Ixku3T9nPBk4wKj9Y2TJ9xU7en0FOhVO3VJb1ML8pPNyNhcigFEZ47nOqLRMP/eLsAKFt3pkpw1WEYBEQq06nhc2VtOg+wtt2WdnqK4Fx0FPoj2UZER67H9L22XabQqXLmglk9ZaCk+SNMqtZ0FtBzRYKR5kTy5S6Zy4fNpeK4/+hqtvK/gGi3BZW4tgmi+Qi5b/FC6gga8fqqpVb2kikeYbp17zON/ZyMC1ESswv7cy4jjS2PEne6qhfyB2fzXI14jkSomsthk4az6HiFOR63biz2ZL+ANk/O1khTSh2KwNrp6TlsrZskHN+2Oey1WliFvV0dq/mSp5D2eJON8G8HkFCEnyRsearg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(261223233116899003)(23010399003)(1800799024)(376014)(36860700016)(11063799006)(56012099006)(6133799003)(3023799007)(22082099003)(18002099003)(261022075727099003)(261009223027099003)(261028144727099003)(261026135527099003)(261026140227099003)(261021123027099003)(261026121527099003)(261021121427099003)(261102123227099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Hoj9mbZ1hn/orQlp3vVbj/JCRLghQH6PBihboBBhVozIn7/+e0dt0sQeSUg0s/MvEQzz2vx/IWhUV5JkS0UTXBZ1z4v32CAHEIL5cAjHRKpvIt3fONwcId8KXadw9Gt14Bz5iKu+nKvEHhFtfy5Ryg51JYpn8oDrckg4cDoWAv5xgqlfX8zjFzBnk/s4VcLUmMRaz1LDnKmvpl6ScJzpkQ5daKD0vo20Zxe2IbA5skTYH7Ilv5hB7pojJUWgpK0A1AJPCghfpbYSvt8miE/sRt/xd6pmHuYqdTac4x2hJAKnaMPP7k7heezK8u5728ogjDEPfMR/8+kq3+ln6yGqfO7BAdKPSdlYyv4vL06NGSlAZIcD5k2dDX4oE8n5gipXR2EYbwhb8ldI32oowN0/oj5GKgO2vNrfiQZA61goaKgBAY/MWAKF3izFN7VA8DL1
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:13:39.0134 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ef24d27c-ce13-454c-0c1c-08df670d97f3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037BB.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7580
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

And RAS can benefit from rich functions of QUERY_ADDRESS2 cmd.

Free the per-call row cluster buffer if address conversion fails, and
keep the page lookup inside the allocated cluster.

Signed-off-by: Tao Zhou <tao.zhou1@amd.com>
Reviewed-by: YiPeng Chai <YiPeng.Chai@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_umc.c       |  24 ++
 drivers/gpu/drm/amd/ras/core/ras_umc.h       |   3 +
 drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c | 252 ++++++-------------
 3 files changed, 104 insertions(+), 175 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.c b/drivers/gpu/drm/amd/ras/core/ras_umc.c
index 4667db2b46cd..68b7773b6844 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.c
@@ -1016,6 +1016,30 @@ int ras_umc_fill_eeprom_record(struct ras_core_context *ras_core,
 	return 0;
 }
 
+int ras_umc_fill_eeprom_record2(struct ras_core_context *ras_core,
+	struct ras_ta_addr_output *addr_out, struct eeprom_umc_record *record)
+{
+	struct eeprom_umc_record *err_rec = record;
+
+	/* Set bad page pfn and nps mode */
+	EEPROM_RECORD_SETUP_UMC_ADDR_AND_NPS(err_rec,
+			RAS_ADDR_TO_PFN(addr_out->pa_out), addr_out->nps_out);
+
+	err_rec->address = addr_out->ma;
+	err_rec->ts = ras_umc_get_eeprom_timestamp(ras_core);
+	err_rec->err_type = RAS_EEPROM_ERR_NON_RECOVERABLE;
+	err_rec->cu = 0;
+	err_rec->mem_channel = addr_out->para.ch_idx;
+	err_rec->mcumc_id = addr_out->para.node_inst;
+	err_rec->cur_nps_retired_row_pfn = RAS_ADDR_TO_PFN(addr_out->pa_out);
+	/* pa flip mask is useless if QUERY_ADDRESS2 is used */
+	err_rec->cur_nps_pa_flip_mask = 0;
+	err_rec->cur_nps_bank = addr_out->para.ma_bank;
+	err_rec->cur_nps = addr_out->nps_out;
+
+	return 0;
+}
+
 int ras_umc_get_saved_eeprom_count(struct ras_core_context *ras_core)
 {
 	struct ras_umc_err_data *err_data = &ras_core->ras_umc.umc_err_data;
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.h b/drivers/gpu/drm/amd/ras/core/ras_umc.h
index dd4bf1141b30..d9fb56f159d7 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.h
@@ -27,6 +27,7 @@
 #include "ras.h"
 #include "eeprom.h"
 #include "cmd.h"
+#include "ta_if.h"
 
 #define UMC_VRAM_TYPE_UNKNOWN 0
 #define UMC_VRAM_TYPE_GDDR1   1
@@ -218,6 +219,8 @@ int ras_umc_clean_badpage_data(struct ras_core_context *ras_core);
 int ras_umc_fill_eeprom_record(struct ras_core_context *ras_core,
 		uint64_t err_addr, uint32_t umc_inst, struct umc_phy_addr *cur_nps_addr,
 		enum umc_memory_partition_mode cur_nps, struct eeprom_umc_record *record);
+int ras_umc_fill_eeprom_record2(struct ras_core_context *ras_core,
+		struct ras_ta_addr_output *addr_out, struct eeprom_umc_record *record);
 
 int ras_umc_get_badpage_count(struct ras_core_context *ras_core);
 int ras_umc_get_badpage_record(struct ras_core_context *ras_core, uint32_t index, void *record);
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c b/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
index 790e4a0d9315..3e4babbaf6a5 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
@@ -26,176 +26,75 @@
 #include "core_status.h"
 #include "ras_umc_v15_0.h"
 
-static void __get_nps_pa_flip_bits(struct ras_core_context *ras_core,
-			enum umc_memory_partition_mode nps,
-			struct umc_flip_bits *flip_bits)
-{
-	int idx = 0;
-
-	if (!flip_bits)
-		return;
-
-	memset(flip_bits, 0, sizeof(*flip_bits));
-
-	flip_bits->flip_bits_in_pa[idx++] = UMC_V15_0_SPA_BIT12; /* 0x1000 (4KB)  */
-	flip_bits->flip_bits_in_pa[idx++] = UMC_V15_0_SPA_BIT13; /* 0x2000 (8KB)  */
-	flip_bits->flip_bits_in_pa[idx++] = UMC_V15_0_SPA_BIT14; /* 0x4000 (16KB) */
-	flip_bits->flip_row_bit = 12;
-	flip_bits->r13_in_pa = UMC_V15_0_PA_R12_BIT;
-
-	switch (nps) {
-	case UMC_MEMORY_PARTITION_MODE_NPS1:
-		flip_bits->flip_bits_in_pa[idx++] = UMC_V15_0_PA_C2_BIT;
-		flip_bits->flip_bits_in_pa[idx++] = UMC_V15_0_PA_C3_BIT;
-		flip_bits->flip_bits_in_pa[idx++] = UMC_V15_0_PA_C4_BIT;
-		flip_bits->flip_bits_in_pa[idx++] = UMC_V15_0_PA_R12_BIT;
-		break;
-	default:
-		RAS_DEV_WARN(ras_core->dev,
-			"Unknown NPS mode (%u), falling back to NPS1 cluster flips\n",
-			nps);
-		flip_bits->flip_bits_in_pa[idx++] = UMC_V15_0_PA_C2_BIT;
-		flip_bits->flip_bits_in_pa[idx++] = UMC_V15_0_PA_C3_BIT;
-		flip_bits->flip_bits_in_pa[idx++] = UMC_V15_0_PA_C4_BIT;
-		flip_bits->flip_bits_in_pa[idx++] = UMC_V15_0_PA_R12_BIT;
-		break;
-	}
-
-	/* TBD: add condition to shift the Row flip bit by 1 for 12Hi high-density HBM4 (432GB) */
-	flip_bits->flip_bits_in_pa[idx - 1] += 1;
-	flip_bits->r13_in_pa += 1;
-	flip_bits->flip_row_bit += 1;
-
-	flip_bits->bit_num = idx;
-}
-
-static uint64_t  __get_nps_pa_flip_mask(struct ras_core_context *ras_core,
-		enum umc_memory_partition_mode nps)
-{
-	struct umc_flip_bits flip_bits = {0};
-	uint64_t flip_mask = 0;
-	int i;
-
-	__get_nps_pa_flip_bits(ras_core, nps, &flip_bits);
-
-	for (i = 0; i < flip_bits.bit_num; i++)
-		flip_mask |= BIT_ULL(flip_bits.flip_bits_in_pa[i]);
-
-	return flip_mask;
-}
-
 static int lookup_bad_pages_in_a_row(struct ras_core_context *ras_core,
-		struct eeprom_umc_record *record, uint32_t nps,
-		uint64_t *pfns, uint32_t num,
-		uint64_t seq_no, bool dump)
+		struct ras_ta_addr_output *addr_out,
+		uint64_t *pfns, uint32_t num, uint64_t seq_no, bool dump)
 {
-	uint32_t col, col_lower, row, row_lower, idx;
-	uint64_t soc_pa, row_pa, column, err_addr;
-	uint64_t retired_addr;
-	uint64_t flip_mask = 0;
-	struct umc_flip_bits flip_bits = {0};
-	uint32_t retire_unit;
-	uint32_t i;
-
-	if (!ras_core || !record)
-		return -EINVAL;
-
-	retired_addr = RAS_PFN_TO_ADDR(record->cur_nps_retired_row_pfn);
-	__get_nps_pa_flip_bits(ras_core, nps, &flip_bits);
-
-	flip_mask = __get_nps_pa_flip_mask(ras_core, nps);
-	row_pa = retired_addr & ~(flip_mask);
-	err_addr = record->address;
-
-	col_lower = (err_addr >> 1) & 0x3ULL;
-
-	row_lower = (err_addr >> UMC_V15_0_MCA_R0_BIT) & 0x3fffULL;
-	row_lower &= ~BIT_ULL(flip_bits.flip_row_bit);
-
-	idx = 0;
-	row = 0;
-	retire_unit = 0x1 << flip_bits.bit_num;
-
-	/* loop for all possibilities of retire bits */
-	for (column = 0; column < retire_unit; column++) {
-		soc_pa = row_pa;
-		for (i = 0; i < flip_bits.bit_num; i++)
-			soc_pa |= (((column >> i) & 0x1ULL) << flip_bits.flip_bits_in_pa[i]);
+	uint32_t i, nr;
+	struct ras_ta_addr_cluster_para *cluster_para;
+	struct ras_ta_addr_row_cluster *cluster;
 
-		col = (((column >> 3) & 0x7) << 2) | col_lower;
+	if (!ras_core || !addr_out || !addr_out->row_cluster)
+		return -EINVAL;
 
-		if (flip_bits.bit_num == UMC_V15_CLUSTER_FLIP_BITS_NUM)
-			row = (((column >> 6) & 0x1) << flip_bits.flip_row_bit) | row_lower;
+	cluster_para = &addr_out->cluster_para;
+	cluster = addr_out->row_cluster;
+	nr = min_t(uint32_t,
+		   cluster_para->actual_pgnum,
+		   ras_core->ras_umc.max_pages_per_row);
+	/* pfns is optional; num is the caller buffer length when it is set */
+	if (pfns)
+		nr = min_t(uint32_t, nr, num);
 
+	for (i = 0; i < nr; i++) {
 		if (dump)
 			RAS_DEV_INFO(ras_core->dev,
 				"{%llu} Error Address(PA):0x%-10llx Row:0x%-4x Col:0x%-2x Bank:0x%x Channel:0x%x\n",
-				seq_no, soc_pa, row, col,
-				record->cur_nps_bank, record->mem_channel);
+				seq_no, cluster[i].pa, cluster[i].row, cluster[i].col,
+				addr_out->para.ma_bank, addr_out->para.ch_idx);
 
-		if (pfns && (idx < num))
-			pfns[idx++] = RAS_ADDR_TO_PFN(soc_pa);
-		else if (!pfns)
-			idx++;
+		if (pfns)
+			pfns[i] = RAS_ADDR_TO_PFN(cluster[i].pa);
 	}
 
-	return idx;
+	return nr;
 }
 
 static int umc_v15_convert_ma_to_pa(struct ras_core_context *ras_core,
-			struct umc_mca_addr *addr_in, struct umc_phy_addr *addr_out,
-			uint32_t nps)
+	struct ras_ta_addr_input *addr_in, struct ras_ta_addr_output *addr_out)
 {
 
 	return -EOPNOTSUPP;
 }
 
 static int convert_ma_to_pa(struct ras_core_context *ras_core,
-			struct umc_mca_addr *addr_in, struct umc_phy_addr *addr_out,
-			uint32_t nps)
+	struct ras_ta_addr_input *addr_in, struct ras_ta_addr_output *addr_out)
 {
 	int ret;
 
-	ret = ras_umc_psp_translate_addr(ras_core,
-				addr_in, addr_out, nps);
-	if (ret != -EOPNOTSUPP)
-		return ret;
-
-	if (ras_psp_check_supported_cmd(ras_core, RAS_TA_CMD_ID__QUERY_ADDRESS))
-		ret = ras_umc_ras_ta_translate_addr(ras_core,
-				addr_in, addr_out, nps);
+	if (ras_psp_check_supported_cmd(ras_core, RAS_TA_CMD_ID__QUERY_ADDRESS2))
+		ret = ras_psp_query_address2(ras_core, addr_in, addr_out);
 	else
-		ret = umc_v15_convert_ma_to_pa(ras_core,
-				addr_in, addr_out, nps);
+		ret = umc_v15_convert_ma_to_pa(ras_core, addr_in, addr_out);
 
 	return ret;
 }
 
 static int convert_bank_to_nps_addr(struct ras_core_context *ras_core,
-			struct ras_bank_ecc *bank, struct umc_phy_addr *pa_addr, uint32_t nps)
+			struct ras_bank_ecc *bank, struct ras_ta_addr_output *addr_out,
+			uint32_t nps)
 {
-	struct umc_mca_addr addr_in;
-	struct umc_phy_addr addr_out;
+	struct ras_ta_addr_input addr_in;
 	int ret;
 
 	memset(&addr_in, 0, sizeof(addr_in));
-	memset(&addr_out, 0, sizeof(addr_out));
+	addr_in.ma = ACA_V5_ADDR_2_ERR_ADDR(bank->addr);
+	addr_in.para.ipid = bank->ipid;
+	addr_in.nps_out = nps;
+	/* ACA banks carry an IPID, so the channel fields are not used. */
+	addr_in.addr_type = RAS_TA_ADDR_MA_IPID;
 
-	addr_in.err_addr = ACA_V5_ADDR_2_ERR_ADDR(bank->addr);
-	addr_in.ch_inst = ACA_V5_IPID_2_UMC_CH(bank->ipid);
-	addr_in.umc_inst = ACA_V5_IPID_2_UMC_INST(bank->ipid);
-	addr_in.node_inst = ACA_V5_IPID_2_DIE_ID(bank->ipid);
-	addr_in.socket_id = ACA_V5_IPID_2_SOCKET_ID(bank->ipid);
-	addr_in.mca_addr = bank->addr;
-	addr_in.ipid = bank->ipid;
-
-	ret = convert_ma_to_pa(ras_core, &addr_in, &addr_out, nps);
-	if (!ret) {
-		pa_addr->pa_flip_mask = addr_out.pa_flip_mask;
-		pa_addr->pa = addr_out.pa | pa_addr->pa_flip_mask;
-		pa_addr->channel_idx = addr_out.channel_idx;
-		pa_addr->bank = addr_out.bank;
-	}
+	ret = convert_ma_to_pa(ras_core, &addr_in, addr_out);
 
 	return ret;
 }
@@ -203,19 +102,21 @@ static int convert_bank_to_nps_addr(struct ras_core_context *ras_core,
 static int umc_v15_0_bank_to_eeprom_record(struct ras_core_context *ras_core,
 		struct ras_bank_ecc *bank, struct eeprom_umc_record *record)
 {
-	struct umc_phy_addr nps_addr;
+	struct ras_ta_addr_output addr_out;
 	int ret;
 
-	memset(&nps_addr, 0, sizeof(nps_addr));
+	memset(&addr_out, 0, sizeof(addr_out));
+	/* Host buffer for the page list that follows the fixed TA output. */
+	addr_out.row_cluster = kcalloc(ras_core->ras_umc.max_pages_per_row,
+			sizeof(struct ras_ta_addr_row_cluster), GFP_KERNEL);
+	if (!addr_out.row_cluster)
+		return -ENOMEM;
 
-	ret = convert_bank_to_nps_addr(ras_core, bank,
-			&nps_addr, bank->nps);
+	ret = convert_bank_to_nps_addr(ras_core, bank, &addr_out, bank->nps);
 	if (ret)
-		return ret;
+		goto out;
 
-	ras_umc_fill_eeprom_record(ras_core,
-		ACA_V5_ADDR_2_ERR_ADDR(bank->addr), ACA_V5_IPID_2_UMC_INST(bank->ipid),
-		&nps_addr, bank->nps, record);
+	ras_umc_fill_eeprom_record2(ras_core, &addr_out, record);
 
 	/* If the bank being converted already has a timestamp,
 	 * then use the bank's timestamp.
@@ -223,60 +124,61 @@ static int umc_v15_0_bank_to_eeprom_record(struct ras_core_context *ras_core,
 	if (bank->timestamp)
 		record->ts = bank->timestamp;
 
-	lookup_bad_pages_in_a_row(ras_core, record,
-		bank->nps, NULL, 0, bank->seq_no, true);
+	lookup_bad_pages_in_a_row(ras_core, &addr_out, NULL, 0, bank->seq_no, true);
 
-	return 0;
+out:
+	kfree(addr_out.row_cluster);
+	return ret;
 }
 
 static int convert_eeprom_record_to_nps_addr(struct ras_core_context *ras_core,
 	struct eeprom_umc_record *record, uint64_t *pa, uint64_t *pa_flip_mask, uint32_t nps)
 {
 	struct device_system_info dev_info = {0};
-	struct umc_mca_addr addr_in;
-	struct umc_phy_addr addr_out;
+	struct ras_ta_addr_input addr_in;
+	struct ras_ta_addr_output addr_out;
 	int ret;
 
 	memset(&addr_in, 0, sizeof(addr_in));
 	memset(&addr_out, 0, sizeof(addr_out));
+	addr_out.row_cluster = kcalloc(ras_core->ras_umc.max_pages_per_row,
+			sizeof(struct ras_ta_addr_row_cluster), GFP_KERNEL);
+	if (!addr_out.row_cluster)
+		return -ENOMEM;
 
 	ras_core_get_device_system_info(ras_core, &dev_info);
 
-	addr_in.err_addr = record->address;
-	addr_in.ch_inst = record->mem_channel;
-	addr_in.umc_inst = record->mcumc_id;
-	addr_in.node_inst = UMC_INV_AID_NODE;
-	addr_in.socket_id = dev_info.socket_id;
-
-	ret = convert_ma_to_pa(ras_core, &addr_in, &addr_out, nps);
-	if (ret)
-		return ret;
-
-	*pa_flip_mask = addr_out.pa_flip_mask;
-	*pa = addr_out.pa | addr_out.pa_flip_mask;
+	addr_in.ma = record->address;
+	addr_in.para.ch_idx = record->mem_channel;
+	addr_in.para.node_inst = record->mcumc_id;
+	addr_in.para.socket_id = dev_info.socket_id;
+	addr_in.nps_out = nps;
+	addr_in.addr_type = RAS_TA_ADDR_MA_CH_IDX;
+	ret = convert_ma_to_pa(ras_core, &addr_in, &addr_out);
+	if (!ret) {
+		*pa_flip_mask = addr_out.cluster_para.pa_mask;
+		*pa = addr_out.pa_out | addr_out.cluster_para.pa_mask;
+	}
 
-	return 0;
+	kfree(addr_out.row_cluster);
+	return ret;
 }
 
 static int umc_v15_0_eeprom_record_to_nps_record(struct ras_core_context *ras_core,
 				struct eeprom_umc_record *record, uint32_t nps)
 {
 	uint64_t pa = 0, flip_mask = 0;
-	uint64_t row_pfn;
 	int ret = 0;
 
-	if (nps == EEPROM_RECORD_UMC_NPS_MODE(record)) {
-		record->cur_nps_pa_flip_mask = __get_nps_pa_flip_mask(ras_core, nps);
-		row_pfn = EEPROM_RECORD_UMC_ADDR_PFN(record);
-		record->cur_nps_retired_row_pfn =
-			RAS_ADDR_TO_PFN(RAS_PFN_TO_ADDR(row_pfn) | record->cur_nps_pa_flip_mask);
-	} else {
-		ret = convert_eeprom_record_to_nps_addr(ras_core,
-				record, &pa, &flip_mask, nps);
-		if (!ret) {
-			record->cur_nps_retired_row_pfn = RAS_ADDR_TO_PFN(pa);
-			record->cur_nps_pa_flip_mask = flip_mask;
-		}
+	/*
+	 * Always query the TA. A same-NPS shortcut does not fill the
+	 * row cluster this path retires from.
+	 */
+	ret = convert_eeprom_record_to_nps_addr(ras_core,
+			record, &pa, &flip_mask, nps);
+	if (!ret) {
+		record->cur_nps_retired_row_pfn = RAS_ADDR_TO_PFN(pa);
+		record->cur_nps_pa_flip_mask = flip_mask;
 	}
 
 	record->cur_nps = nps;
-- 
2.43.0

