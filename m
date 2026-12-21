Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78568606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WYDUvemc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1310610E4FA;
	Mon, 21 Dec 2026 06:49:26 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012035.outbound.protection.outlook.com [52.101.43.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5951E10E4FA
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:49:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gdPuLSjMvSiHdUN42UQ9cBVDXomq3TuNf/f9lYEQ2a5aFqogYCNFM4VxISQfOtgfM1iUfXrOtGlKcr6EU4482FXfHS3PwLB3yFTScu2DvZaFSs5vpGpf5mgRxU2ALZ7GhSS+Pn6KhCI/fpbaObVqkxLZgF+L7JldIJyY+cUenWAmtyrT/D54REYeXC4JFXsJQKpv8WBUq73vz46Hh394d8rzv4QnXRkZtYV14LAVj4gx59zVltk83dZnDSEoA0RyAHttGgRFp95sYbLsdMod8T32UyY9E/o6XbGnYA/myZNNb4fZZa/c6snndi/AKtmvDPRSOtI4+zPArKfeUa9TLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3nEpYCIiVMDg0SmDp+zchD3/xgFc46eE74dFZJubClA=;
 b=d0Qe2x/+760PFcsQ0egi/YIUhtIeWT3N/Q6F7dKYQzZ6y2fZjpS9xzSLxhFEhXKjhEv/5zvyZ6SP0cY4Rmub8HqJ/5OY2SHedA0xi4S9AH9m/UGdI0WfHkXxdfCeyOMo6lKcpu4Zb5xa+lWFjPI8qLGRIjPAzN4HJzn+0ELgPofoIQgeCwjqm8xV2iTMLGhf1Ao0gixt58aTlPKLjXLREpBpXCDM2oUYNWURd9ecJAQOBlQUZueHWxo1eUwiUcb3vNhnJNdHydikctClFdRx7Ir1QU6sLpX2ZiszhvDxPoLdY7vBquihXzbGS0692dt3N9vqGsPYs23pWvGH++LsAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3nEpYCIiVMDg0SmDp+zchD3/xgFc46eE74dFZJubClA=;
 b=WYDUvemcGEzGQ+p3J9VjUFck8EO59/AeYYYbvznU2xUeMOhlT12lK2WRJfzOSkS67CBxZjhsyClS/C5i5fVsF/bpXiDF9e2Frg1L2cT8tSY3fHN9cJxtw/+opC4fjvN/Mmj8dudIVmUnvn8I8Gz0K3+zlk6wE0De2o+juCLkd0g=
Received: from DM6PR10CA0018.namprd10.prod.outlook.com (2603:10b6:5:60::47) by
 BL3PR12MB6380.namprd12.prod.outlook.com (2603:10b6:208:38d::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 06:49:11 +0000
Received: from DS2PEPF0000710A.namprd05.prod.outlook.com
 (2603:10b6:5:60:cafe::14) by DM6PR10CA0018.outlook.office365.com
 (2603:10b6:5:60::47) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 06:49:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF0000710A.mail.protection.outlook.com (10.167.23.73) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:49:10 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:49:05 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>, Tao Zhou <tao.zhou1@amd.com>
Subject: [PATCH 10/30] drm/drm/ras: Add ras address translation support for
 umc v15_0
Date: Mon, 21 Dec 2026 14:47:42 +0800
Message-ID: <20261221064803.1501415-10-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221064803.1501415-1-YiPeng.Chai@amd.com>
References: <20261221064803.1501415-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF0000710A:EE_|BL3PR12MB6380:EE_
X-MS-Office365-Filtering-Correlation-Id: be1e94f7-7cd6-48d5-44ef-08df5f2e84ae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|10067099003|261028144727099003|261021121427099003|261021123027099003|261022075727099003|261022105027099003|261009223027099003|261026135527099003|261026140227099003|261102123227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: EUkOSvPD8YEE4izA0bV8d2tTuMbgvwalb5XCelbL2+GxsZwuwJitcdG0yHcDktqMk3um9aeIBTylnwcLXwejgDT16zDuhHBitE7cfiQ5VYJHmH1Jl0Rv0KI1WN7etTcCcLQGSe/BT+0pXf321U4Zkd9/uusQsLpwe9rAAg74NKR2WCx1s9PwSXgZ/KgoAhLglsL1tWU2caGv3GybSRjHRTfYDcL3YZmeGheSPJ9TOLQ8h+FuST6cO6uwFFgJtXuFR0McgMz8/a0McpGlvYUXCJ4sSDi9oEISJ1mLd/Q+4Qn87itQy61BIs6FExg1ymGbWPRsoybKyi0xuEK+w4xr9dbyw4OigTHU4Xu1YBS30jcJhvVTZVF30rTLM+FnARQUNsUta7285AZsNaLvsp4cVZybCi5MLNAsf0fkHsheL8zh5nRTyX7S4cdxAz6sMcqCv+IktuTT+jBfDt1RSu8/maWPFXPy3ziRuxPWkQ+hVR9/B7cNK6mtVJOM4wXvu7NQqKV5till2OR0jk2UnWjSf2NztqlvrwykN7iO6Jz2JxDTR5BfIMgpa+vALpl3UVCp+FnH1h3R2aluhEQE71X4/KtxN/8oh5r8kKXY1YplwOr28LKtO24YeYqMUtU+aoJR14akAJMM1/h7rBoskOxqaD43x3/beHpVgWZ0ULWqsseGodVV4KkWbj8W3+D6KNKrE6vi90Y2ybrx4E2HHgLykQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(261009223027099003)(261026135527099003)(261026140227099003)(261102123227099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: F+7yHHRcjuEFQB717zVLZvuTCy1d/YF6NzOBOV12TlvhukTnSCeeqk4c+QfKkbEfvQhyWOKTJ+kYTnljb0o7RLljmb9yCT3j9UN+Q/rRum1lCOZYWAdSJ28K52DH9HvflSRrqGLWwlBCm3i0an/BTROWdyfUiSwh0d2oClXLdJAzPIgldvdfYvj1lRhzgi/dA1NK5zkVYqG/A56R4wpQYQzc1zL9lL0Pn7ydxl/NsEOfg5cV0L+5kmoGXWejORjP0jpF+Xi8+kcKAkbTQ4m/0BnN/p1HovpNanFuL/CU4iV8Lst3616/eej9LAAWoIsPbmI1iO3tYu/aRgmdEjPQyrYa+AqNZios3Y8fa1hGPoLrn5EUbwuTMIyg4GXnD2hL50cvHmBlsSZ3F/CIdCawBw2iJE0lKkLAwGa3bTS/neFuX6DjPrSvP99odA2lgK/E
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:49:10.8587 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: be1e94f7-7cd6-48d5-44ef-08df5f2e84ae
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF0000710A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6380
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add ras address translation support for umc v15_0.

Signed-off-by: YiPeng Chai <YiPeng.Chai@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_umc.h       |   2 +-
 drivers/gpu/drm/amd/ras/core/ras_umc_v12_0.c |   2 +-
 drivers/gpu/drm/amd/ras/core/ras_umc_v12_0.h |   1 +
 drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c | 106 +++++++++++++++++--
 drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.h |  58 +++++++---
 5 files changed, 143 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.h b/drivers/gpu/drm/amd/ras/core/ras_umc.h
index b014e531bec5..c65f2d89f291 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.h
@@ -71,7 +71,7 @@
 /* three column bits and one row bit in MCA address flip
  * in bad page retirement
  */
-#define UMC_PA_FLIP_BITS_NUM 4
+#define UMC_PA_FLIP_BITS_NUM 8
 /* bits [63:58] of pa carry the nps mode for RAS_TA_PA_TO_MCA,
  * RAS TA will use it to get the nps related to pa
  */
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc_v12_0.c b/drivers/gpu/drm/amd/ras/core/ras_umc_v12_0.c
index 256782daa1b1..4a15816ae7e1 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc_v12_0.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc_v12_0.c
@@ -224,7 +224,7 @@ static int lookup_bad_pages_in_a_row(struct ras_core_context *ras_core,
 		col = ((column & 0x7) << 2) | col_lower;
 
 		/* add row bit 13 */
-		if (flip_bits.bit_num == UMC_PA_FLIP_BITS_NUM)
+		if (flip_bits.bit_num == UMC_V12_PA_FLIP_BITS_NUM)
 			row = ((column >> 3) << flip_bits.flip_row_bit) | row_lower;
 
 		if (dump)
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc_v12_0.h b/drivers/gpu/drm/amd/ras/core/ras_umc_v12_0.h
index 6bddb8d94d43..463c05763a0e 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc_v12_0.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc_v12_0.h
@@ -262,6 +262,7 @@
 /* offset in 256B block */
 #define OFFSET_IN_256B_BLOCK(addr)		((addr) & 0xffULL)
 
+#define UMC_V12_PA_FLIP_BITS_NUM  4
 
 #define UMC_V12_ADDR_MASK_BAD_COLS(addr) \
 	((addr) & ~((0x3ULL << UMC_V12_0_PA_C2_BIT) | \
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c b/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
index 8f3bba2621f8..790e4a0d9315 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
@@ -30,7 +30,43 @@ static void __get_nps_pa_flip_bits(struct ras_core_context *ras_core,
 			enum umc_memory_partition_mode nps,
 			struct umc_flip_bits *flip_bits)
 {
+	int idx = 0;
+
+	if (!flip_bits)
+		return;
+
+	memset(flip_bits, 0, sizeof(*flip_bits));
+
+	flip_bits->flip_bits_in_pa[idx++] = UMC_V15_0_SPA_BIT12; /* 0x1000 (4KB)  */
+	flip_bits->flip_bits_in_pa[idx++] = UMC_V15_0_SPA_BIT13; /* 0x2000 (8KB)  */
+	flip_bits->flip_bits_in_pa[idx++] = UMC_V15_0_SPA_BIT14; /* 0x4000 (16KB) */
+	flip_bits->flip_row_bit = 12;
+	flip_bits->r13_in_pa = UMC_V15_0_PA_R12_BIT;
+
+	switch (nps) {
+	case UMC_MEMORY_PARTITION_MODE_NPS1:
+		flip_bits->flip_bits_in_pa[idx++] = UMC_V15_0_PA_C2_BIT;
+		flip_bits->flip_bits_in_pa[idx++] = UMC_V15_0_PA_C3_BIT;
+		flip_bits->flip_bits_in_pa[idx++] = UMC_V15_0_PA_C4_BIT;
+		flip_bits->flip_bits_in_pa[idx++] = UMC_V15_0_PA_R12_BIT;
+		break;
+	default:
+		RAS_DEV_WARN(ras_core->dev,
+			"Unknown NPS mode (%u), falling back to NPS1 cluster flips\n",
+			nps);
+		flip_bits->flip_bits_in_pa[idx++] = UMC_V15_0_PA_C2_BIT;
+		flip_bits->flip_bits_in_pa[idx++] = UMC_V15_0_PA_C3_BIT;
+		flip_bits->flip_bits_in_pa[idx++] = UMC_V15_0_PA_C4_BIT;
+		flip_bits->flip_bits_in_pa[idx++] = UMC_V15_0_PA_R12_BIT;
+		break;
+	}
+
+	/* TBD: add condition to shift the Row flip bit by 1 for 12Hi high-density HBM4 (432GB) */
+	flip_bits->flip_bits_in_pa[idx - 1] += 1;
+	flip_bits->r13_in_pa += 1;
+	flip_bits->flip_row_bit += 1;
 
+	flip_bits->bit_num = idx;
 }
 
 static uint64_t  __get_nps_pa_flip_mask(struct ras_core_context *ras_core,
@@ -53,7 +89,57 @@ static int lookup_bad_pages_in_a_row(struct ras_core_context *ras_core,
 		uint64_t *pfns, uint32_t num,
 		uint64_t seq_no, bool dump)
 {
-	return 0;
+	uint32_t col, col_lower, row, row_lower, idx;
+	uint64_t soc_pa, row_pa, column, err_addr;
+	uint64_t retired_addr;
+	uint64_t flip_mask = 0;
+	struct umc_flip_bits flip_bits = {0};
+	uint32_t retire_unit;
+	uint32_t i;
+
+	if (!ras_core || !record)
+		return -EINVAL;
+
+	retired_addr = RAS_PFN_TO_ADDR(record->cur_nps_retired_row_pfn);
+	__get_nps_pa_flip_bits(ras_core, nps, &flip_bits);
+
+	flip_mask = __get_nps_pa_flip_mask(ras_core, nps);
+	row_pa = retired_addr & ~(flip_mask);
+	err_addr = record->address;
+
+	col_lower = (err_addr >> 1) & 0x3ULL;
+
+	row_lower = (err_addr >> UMC_V15_0_MCA_R0_BIT) & 0x3fffULL;
+	row_lower &= ~BIT_ULL(flip_bits.flip_row_bit);
+
+	idx = 0;
+	row = 0;
+	retire_unit = 0x1 << flip_bits.bit_num;
+
+	/* loop for all possibilities of retire bits */
+	for (column = 0; column < retire_unit; column++) {
+		soc_pa = row_pa;
+		for (i = 0; i < flip_bits.bit_num; i++)
+			soc_pa |= (((column >> i) & 0x1ULL) << flip_bits.flip_bits_in_pa[i]);
+
+		col = (((column >> 3) & 0x7) << 2) | col_lower;
+
+		if (flip_bits.bit_num == UMC_V15_CLUSTER_FLIP_BITS_NUM)
+			row = (((column >> 6) & 0x1) << flip_bits.flip_row_bit) | row_lower;
+
+		if (dump)
+			RAS_DEV_INFO(ras_core->dev,
+				"{%llu} Error Address(PA):0x%-10llx Row:0x%-4x Col:0x%-2x Bank:0x%x Channel:0x%x\n",
+				seq_no, soc_pa, row, col,
+				record->cur_nps_bank, record->mem_channel);
+
+		if (pfns && (idx < num))
+			pfns[idx++] = RAS_ADDR_TO_PFN(soc_pa);
+		else if (!pfns)
+			idx++;
+	}
+
+	return idx;
 }
 
 static int umc_v15_convert_ma_to_pa(struct ras_core_context *ras_core,
@@ -61,7 +147,7 @@ static int umc_v15_convert_ma_to_pa(struct ras_core_context *ras_core,
 			uint32_t nps)
 {
 
-	return 0;
+	return -EOPNOTSUPP;
 }
 
 static int convert_ma_to_pa(struct ras_core_context *ras_core,
@@ -95,11 +181,11 @@ static int convert_bank_to_nps_addr(struct ras_core_context *ras_core,
 	memset(&addr_in, 0, sizeof(addr_in));
 	memset(&addr_out, 0, sizeof(addr_out));
 
-	addr_in.err_addr = ACA_ADDR_2_ERR_ADDR(bank->addr);
-	addr_in.ch_inst = ACA_IPID_2_UMC_CH(bank->ipid);
-	addr_in.umc_inst = ACA_IPID_2_UMC_INST(bank->ipid);
-	addr_in.node_inst = ACA_IPID_2_DIE_ID(bank->ipid);
-	addr_in.socket_id = ACA_IPID_2_SOCKET_ID(bank->ipid);
+	addr_in.err_addr = ACA_V5_ADDR_2_ERR_ADDR(bank->addr);
+	addr_in.ch_inst = ACA_V5_IPID_2_UMC_CH(bank->ipid);
+	addr_in.umc_inst = ACA_V5_IPID_2_UMC_INST(bank->ipid);
+	addr_in.node_inst = ACA_V5_IPID_2_DIE_ID(bank->ipid);
+	addr_in.socket_id = ACA_V5_IPID_2_SOCKET_ID(bank->ipid);
 	addr_in.mca_addr = bank->addr;
 	addr_in.ipid = bank->ipid;
 
@@ -128,7 +214,7 @@ static int umc_v15_0_bank_to_eeprom_record(struct ras_core_context *ras_core,
 		return ret;
 
 	ras_umc_fill_eeprom_record(ras_core,
-		ACA_ADDR_2_ERR_ADDR(bank->addr), ACA_IPID_2_UMC_INST(bank->ipid),
+		ACA_V5_ADDR_2_ERR_ADDR(bank->addr), ACA_V5_IPID_2_UMC_INST(bank->ipid),
 		&nps_addr, bank->nps, record);
 
 	/* If the bank being converted already has a timestamp,
@@ -202,14 +288,14 @@ static int umc_v15_0_soc_pa_to_bank(struct ras_core_context *ras_core,
 			uint64_t soc_pa,
 			struct umc_bank_addr *bank_addr)
 {
-	return 0;
+	return -EOPNOTSUPP;
 }
 
 static int umc_v15_0_bank_to_soc_pa(struct ras_core_context *ras_core,
 			struct umc_bank_addr bank_addr,
 			uint64_t *soc_pa)
 {
-	return 0;
+	return -EOPNOTSUPP;
 }
 
 const struct ras_umc_ip_func ras_umc_func_v15_0 = {
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.h b/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.h
index 5c3a79a48ec0..00fa6cd44763 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.h
@@ -30,40 +30,70 @@
 #define MCA_UMC_UMC0_MCUMC_ADDRT0__Reserved__SHIFT                 0x38
 #define MCA_UMC_UMC0_MCUMC_ADDRT0__ErrorAddr_MASK                  0x00FFFFFFFFFFFFFFL
 #define MCA_UMC_UMC0_MCUMC_ADDRT0__Reserved_MASK                   0xFF00000000000000L
-
 /* MCMP1_IPIDT0 */
 #define MCMP1_IPIDT0__InstanceIdLo__SHIFT                          0x0
 #define MCMP1_IPIDT0__HardwareID__SHIFT                            0x20
 #define MCMP1_IPIDT0__InstanceIdHi__SHIFT                          0x2c
 #define MCMP1_IPIDT0__McaType__SHIFT                               0x30
-
 #define MCMP1_IPIDT0__InstanceIdLo_MASK                            0x00000000FFFFFFFFL
 #define MCMP1_IPIDT0__HardwareID_MASK                              0x00000FFF00000000L
 #define MCMP1_IPIDT0__InstanceIdHi_MASK                            0x0000F00000000000L
 #define MCMP1_IPIDT0__McaType_MASK                                 0xFFFF000000000000L
 
-#define ACA_IPID_HI_2_UMC_AID(_ipid_hi) (((_ipid_hi) >> 2) & 0x3)
-#define ACA_IPID_LO_2_UMC_CH(_ipid_lo)  \
+#define ACA_V5_IPID_LO_2_UMC_CH(_ipid_lo)  \
 	(((((_ipid_lo) >> 20) & 0x1) * 4) + (((_ipid_lo) >> 12) & 0xF))
-#define ACA_IPID_LO_2_UMC_INST(_ipid_lo) (((_ipid_lo) >> 21) & 0x7)
 
-#define ACA_IPID_2_DIE_ID(ipid)  ((REG_GET_FIELD(ipid, MCMP1_IPIDT0, InstanceIdHi) >> 2) & 0x03)
-#define ACA_IPID_2_UMC_CH(ipid) \
-	(ACA_IPID_LO_2_UMC_CH(REG_GET_FIELD(ipid, MCMP1_IPIDT0, InstanceIdLo)))
+#define ACA_V5_IPID_LO_2_UMC_INST(_ipid_lo) \
+	((((_ipid_lo) >> 21) - 0x24) & 0x1F)
+
+#define ACA_V5_IPID_2_DIE_ID(ipid) \
+	(REG_GET_FIELD(ipid, MCMP1_IPIDT0, InstanceIdHi) & 0x0F)
 
-#define ACA_IPID_2_UMC_INST(ipid) \
-	(ACA_IPID_LO_2_UMC_INST(REG_GET_FIELD(ipid, MCMP1_IPIDT0, InstanceIdLo)))
+#define ACA_V5_IPID_2_UMC_CH(ipid) \
+	(ACA_V5_IPID_LO_2_UMC_CH(REG_GET_FIELD(ipid, MCMP1_IPIDT0, InstanceIdLo)))
 
-#define ACA_IPID_2_SOCKET_ID(ipid) \
-	(((REG_GET_FIELD(ipid, MCMP1_IPIDT0, InstanceIdLo) & 0x1) << 2) | \
-	 (REG_GET_FIELD(ipid, MCMP1_IPIDT0, InstanceIdHi) & 0x03))
+#define ACA_V5_IPID_2_UMC_INST(ipid) \
+	(ACA_V5_IPID_LO_2_UMC_INST(REG_GET_FIELD(ipid, MCMP1_IPIDT0, InstanceIdLo)))
 
-#define ACA_ADDR_2_ERR_ADDR(addr) \
+#define ACA_V5_IPID_2_SOCKET_ID(ipid) \
+	(REG_GET_FIELD(ipid, MCMP1_IPIDT0, InstanceIdLo) & 0xFF)
+
+#define ACA_V5_ADDR_2_ERR_ADDR(addr) \
 	REG_GET_FIELD(addr, MCA_UMC_UMC0_MCUMC_ADDRT0, ErrorAddr)
 
 /* invalid node instance value */
 #define UMC_INV_AID_NODE 0xffff
 
+#define UMC_V15_0_PA_C2_BIT         15
+#define UMC_V15_0_PA_C3_BIT         16
+#define UMC_V15_0_PA_C4_BIT         21
+#define UMC_V15_0_PA_B0_BIT         19
+#define UMC_V15_0_PA_B1_BIT         20
+#define UMC_V15_0_PA_B2_BIT         17
+#define UMC_V15_0_PA_B3_BIT         18
+#define UMC_V15_0_PA_CH4_BIT        12
+#define UMC_V15_0_PA_CH5_BIT        13
+#define UMC_V15_0_PA_CH6_BIT        14
+#define UMC_V15_0_PA_R10_BIT        32
+#define UMC_V15_0_PA_R11_BIT        33
+#define UMC_V15_0_PA_R12_BIT        34
+#define UMC_V15_0_PA_R13_BIT        35
+
+#define UMC_V15_0_SPA_BIT12         12
+#define UMC_V15_0_SPA_BIT13         13
+#define UMC_V15_0_SPA_BIT14         14
+
+
+#define UMC_V15_CLUSTER_FLIP_BITS_NUM   7
+
+/* bank bits in MCA error address */
+#define UMC_V15_0_MCA_B0_BIT 6
+#define UMC_V15_0_MCA_B1_BIT 7
+#define UMC_V15_0_MCA_B2_BIT 8
+#define UMC_V15_0_MCA_B3_BIT 9
+/* row bits in MCA address */
+#define UMC_V15_0_MCA_R0_BIT 10
+
 extern const struct ras_umc_ip_func ras_umc_func_v15_0;
 
 #endif
-- 
2.43.0

