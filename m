Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C7F606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Oa+p0W8z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4995610F291;
	Thu, 31 Dec 2026 07:14:13 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011037.outbound.protection.outlook.com [52.101.52.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DAD0B10F285
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E3LZXPhuzATjo78J9yTkomiy7kxZ2sHyCwzqyKxJQ79qwpK/NX5ELlJpkMnMA9lQxzieZIsgz4Ia8sq83GHmdNsxBlLamvT7/TV7vHub/UKgaYNNwwuL8OY4kDi0SsbiSA5w6W1wTN1BO0pvF4sKNFJbfsIrmpMnE9+0ctcfaV6ho86ECgBiqL+rhh6RlViXbzgWsCUan/P4FsM0gYoc1uWYgt6zfk+MVRXQ4PYPwmax77PseFqKpFzjyGJF9m9Hu8lrMW7QHjNjg+nVMJLusIHu+V24aDNvvZoR0O/jFXxW64ux5jpIAPkUWGbnnZRySe1ahFIKzD5L+It0w8FTVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FNS1bU3wb1UgcW5IdIkB+3GUtplH3XvlUSfeT2XnMQE=;
 b=g57kRCfQkDdHJmUh9U5jd9QQVf1lyMTQ/YUrq2xwZ3J2VOsiYKlowP8jxJdLUyy8aezV0J64MreLVT8o7kLr2GC1gAljilC++98AO4/283IzLhz3vu40687jxYzi69oA+LbOOrf1iK2mYeVn8T+H7lZrGylLFLWZVLJlLEYN4F0XuVm1Yba8DYZe6LC1ZamNkUVeYZjiqRDXJsXc8h/I6vq8sZveY3T03fAqhC6femE04lgMXkrN2ZGoytSsjnYWpSQizwlBI93IgO+fDZmdwWSoWXLyB+FUM3zTx+qLBVO/SwwwAeX/urCDZmrLU8Mgb88sOpP5VhVl3Xq+UC4NLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FNS1bU3wb1UgcW5IdIkB+3GUtplH3XvlUSfeT2XnMQE=;
 b=Oa+p0W8zBKX6ydt/SKXgfQmiBoQbyao14kxe3jJn9CdcbL4an4PL+7TFzTl6FEsXX2ZJ0ePBTNWOMtgkG3szF9hELm5ZYozRBhzbLT955JnN4vzJ2lpCU+SFKVY1sCna7QmYXXkhvAZ6Jf07L7SzsOOD9b6IyeGVzOMik3CS6Yo=
Received: from PH8P223CA0002.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:2db::8)
 by MW3PR12MB4441.namprd12.prod.outlook.com (2603:10b6:303:59::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 07:13:58 +0000
Received: from CY4PEPF000392DD.namprd03.prod.outlook.com
 (2603:10b6:510:2db:cafe::4a) by PH8P223CA0002.outlook.office365.com
 (2603:10b6:510:2db::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:13:58 +0000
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
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:13:58 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:13:45 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 08/46] drm/amd/ras: remove unused umc v15 helpers
Date: Thu, 31 Dec 2026 15:10:44 +0800
Message-ID: <20261231071122.3105806-8-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY4PEPF000392DD:EE_|MW3PR12MB4441:EE_
X-MS-Office365-Filtering-Correlation-Id: be65082a-8594-4eef-e2d3-08df670da34a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|36860700016|82310400026|23010399003|1800799024|11063799006|56012099006|261009223027099003|6133799003|3023799007|18002099003|22082099003|261022105027099003|261022075727099003|261102123227099003|261026121527099003|261021123027099003|261026140227099003|261021121427099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: csKLxc032n1zDpDZ7amZ1KZqLDwHOb0XBgfsbGgb7qderc64YDLLKW+wAWRFyYiojVQUwEeGrnRXWSpq0+wI/9JIOafAllpZKqIpugf6j7Dg20ARgUidROyOPOyOHITaOjCdW6D56hSNSMNmFra5nVYxEko106B2J8CpT8q4X9OZt9usowmLwKGyVhU53234a/NQ3F7luM5iJt3I3a86FekSfYVREnIvcEeDdv00VOPeXddKme1H/72uhdRjEfq/waYlwrjdifbuV7vfOPbJZU9eD1DpeQqKzPz59k9KwzQOq2T1x9L3wuM2leyrN+GwZV3U5vck9iNoDTPYam25csgVlu2QS8CFjf4kRv49gARogkK1myl85NI3I+wGhF24cMc+26+PY9F128uBb/H1Tdbu1VxfITngElFeqz09ontlZBUG1ccABz3ONfdHK8AUnm8sUczygCJE+Cng1sAz/LHyfa9ARyc2K89cURIL+hCs+DrmYCxeNgHWFyKRV0IskeXad3CyjRHsjnvYK1eP+QAKYACUDg9jYFWMWJi6OVNDi0gOJ1xmEu95xmDfRDacAKdrtCsSMu3w5koqMEKIMawYbX4hucLj1d212j45b7nGI0L8/Gv9y1KqykxNfw9RtJOmez2gj6jUKsbJAiXeUBl3CctRcBOhPiwknavqxoCRd5lSQzRbldkoMe4lCf8aGqQ/1bwBQHBLySzuypsjhg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(36860700016)(82310400026)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261022105027099003)(261022075727099003)(261102123227099003)(261026121527099003)(261021123027099003)(261026140227099003)(261021121427099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: gcMrStuazkco7j1SDtumL1tTKWs776gptObCYGoC9MUibnyVDSqGiJRvQ7cy1zRuNgWOX9CzeFpyGCV9NGesx53gU8LGiSiCbm1e6kMjuusYfmhFihJlPEAxJ/N0kvuKbSBP73YPOIfifT9J5px8TAj4nlJupnBXXmgNfuy3/RGyMhl6OcrmJxOdfttfs+cGGfMCyIhi4Ze/arhxOXDw4euTbg38g/aEAcARGJHXdYr1ued5jHmTwat9uHnPVRF+X7GgIpjIY4wPUCC9OrAfxde+F3JLW6wCZoCeN+mw6hB1luGkyT9wOt45NG/Ii+IuZNBdJjzQfc9r+/Ww2qVG0dzudWrhMziDWe1C85NjBLAgovG94ljlkJd3oMY/cL7znVKxe5tWbmrUXzKYutDZw/gbMODJolLVUfzcrgMWcSrAoZ6Tt0hFBWSop/ri7jI+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:13:58.0838 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: be65082a-8594-4eef-e2d3-08df670da34a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY4PEPF000392DD.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4441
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

Drop the v15 address-conversion helpers and the soc_pa stubs that
the row-cluster path no longer calls.
ras_umc_translate_soc_pa_and_bank returns -EOPNOTSUPP when those
ops are absent, instead of calling a NULL pointer.
Bank conversion still returns 0 after printing the row.

Signed-off-by: Tao Zhou <tao.zhou1@amd.com>
Reviewed-by: YiPeng Chai <YiPeng.Chai@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_umc.c       |  12 +-
 drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c | 132 ++++---------------
 2 files changed, 36 insertions(+), 108 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.c b/drivers/gpu/drm/amd/ras/core/ras_umc.c
index 98d6ae4f0c6e..6b75a958ed50 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.c
@@ -1361,10 +1361,18 @@ int ras_umc_translate_soc_pa_and_bank(struct ras_core_context *ras_core,
 	struct ras_umc *ras_umc = &ras_core->ras_umc;
 	int ret = 0;
 
-	if (bank_to_pa)
+	if (!ras_umc->ip_func)
+		return -EOPNOTSUPP;
+
+	if (bank_to_pa) {
+		if (!ras_umc->ip_func->bank_to_soc_pa)
+			return -EOPNOTSUPP;
 		ret = ras_umc->ip_func->bank_to_soc_pa(ras_core, *bank_addr, soc_pa);
-	else
+	} else {
+		if (!ras_umc->ip_func->soc_pa_to_bank)
+			return -EOPNOTSUPP;
 		ret = ras_umc->ip_func->soc_pa_to_bank(ras_core, *soc_pa, bank_addr);
+	}
 
 	return ret;
 }
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c b/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
index 604b1f54fdd4..65953988c28a 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
@@ -27,12 +27,11 @@
 #include "ras_umc_v15_0.h"
 
 static int lookup_bad_pages_in_a_row(struct ras_core_context *ras_core,
-		struct ras_ta_addr_output *addr_out,
-		uint64_t *pfns, uint32_t num, uint64_t seq_no, bool dump)
+		struct ras_ta_addr_output *addr_out, uint64_t seq_no)
 {
-	uint32_t i, nr;
 	struct ras_ta_addr_cluster_para *cluster_para;
 	struct ras_ta_addr_row_cluster *cluster;
+	uint32_t i, nr;
 
 	if (!ras_core || !addr_out || !addr_out->row_cluster)
 		return -EINVAL;
@@ -42,61 +41,14 @@ static int lookup_bad_pages_in_a_row(struct ras_core_context *ras_core,
 	nr = min_t(uint32_t,
 		   cluster_para->actual_pgnum,
 		   ras_core->ras_umc.max_pages_per_row);
-	/* pfns is optional; num is the caller buffer length when it is set */
-	if (pfns)
-		nr = min_t(uint32_t, nr, num);
-
-	for (i = 0; i < nr; i++) {
-		if (dump)
-			RAS_DEV_INFO(ras_core->dev,
-				"{%llu} Error Address(PA):0x%-10llx Row:0x%-4x Col:0x%-2x Bank:0x%x Channel:0x%x\n",
-				seq_no, cluster[i].pa, cluster[i].row, cluster[i].col,
-				addr_out->para.ma_bank, addr_out->para.ch_idx);
-
-		if (pfns)
-			pfns[i] = RAS_ADDR_TO_PFN(cluster[i].pa);
-	}
-
-	return nr;
-}
-
-static int umc_v15_convert_ma_to_pa(struct ras_core_context *ras_core,
-	struct ras_ta_addr_input *addr_in, struct ras_ta_addr_output *addr_out)
-{
-
-	return -EOPNOTSUPP;
-}
-
-static int convert_ma_to_pa(struct ras_core_context *ras_core,
-	struct ras_ta_addr_input *addr_in, struct ras_ta_addr_output *addr_out)
-{
-	int ret;
-
-	if (ras_psp_check_supported_cmd(ras_core, RAS_TA_CMD_ID__QUERY_ADDRESS2))
-		ret = ras_psp_query_address2(ras_core, addr_in, addr_out);
-	else
-		ret = umc_v15_convert_ma_to_pa(ras_core, addr_in, addr_out);
-
-	return ret;
-}
-
-static int convert_bank_to_nps_addr(struct ras_core_context *ras_core,
-			struct ras_bank_ecc *bank, struct ras_ta_addr_output *addr_out,
-			uint32_t nps)
-{
-	struct ras_ta_addr_input addr_in;
-	int ret;
-
-	memset(&addr_in, 0, sizeof(addr_in));
-	addr_in.ma = ACA_V5_ADDR_2_ERR_ADDR(bank->addr);
-	addr_in.para.ipid = bank->ipid;
-	addr_in.nps_out = nps;
-	/* ACA banks carry an IPID, so the channel fields are not used. */
-	addr_in.addr_type = RAS_TA_ADDR_MA_IPID;
 
-	ret = convert_ma_to_pa(ras_core, &addr_in, addr_out);
+	for (i = 0; i < nr; i++)
+		RAS_DEV_INFO(ras_core->dev,
+			"{%llu} Error Address(PA):0x%-10llx Row:0x%-4x Col:0x%-2x Bank:0x%x Channel:0x%x\n",
+			seq_no, cluster[i].pa, cluster[i].row, cluster[i].col,
+			addr_out->para.ma_bank, addr_out->para.ch_idx);
 
-	return ret;
+	return 0;
 }
 
 static int umc_v15_0_bank_to_eeprom_record(struct ras_core_context *ras_core,
@@ -104,6 +56,7 @@ static int umc_v15_0_bank_to_eeprom_record(struct ras_core_context *ras_core,
 {
 	struct ras_ta_addr_output *saved = record->addr_out;
 	struct ras_ta_addr_output *addr_out = NULL;
+	struct ras_ta_addr_input addr_in;
 	int ret;
 
 	/*
@@ -118,8 +71,14 @@ static int umc_v15_0_bank_to_eeprom_record(struct ras_core_context *ras_core,
 		record->addr_out = addr_out;
 	}
 
-	ret = convert_bank_to_nps_addr(ras_core, bank, record->addr_out,
-				       bank->nps);
+	memset(&addr_in, 0, sizeof(addr_in));
+	addr_in.ma = ACA_V5_ADDR_2_ERR_ADDR(bank->addr);
+	addr_in.para.ipid = bank->ipid;
+	addr_in.nps_out = bank->nps;
+	/* ACA banks carry an IPID, so the channel fields are not used. */
+	addr_in.addr_type = RAS_TA_ADDR_MA_IPID;
+
+	ret = ras_psp_query_address2(ras_core, &addr_in, record->addr_out);
 	if (ret)
 		goto out;
 
@@ -134,13 +93,8 @@ static int umc_v15_0_bank_to_eeprom_record(struct ras_core_context *ras_core,
 	if (bank->timestamp)
 		record->ts = bank->timestamp;
 
-	ret = lookup_bad_pages_in_a_row(ras_core, record->addr_out, NULL, 0,
-					bank->seq_no, true);
-	if (ret < 0)
-		goto out;
-
-	/* Page count is not a status. Success must return 0. */
-	ret = 0;
+	ret = lookup_bad_pages_in_a_row(ras_core, record->addr_out,
+					bank->seq_no);
 
 out:
 	if (!saved) {
@@ -150,8 +104,8 @@ static int umc_v15_0_bank_to_eeprom_record(struct ras_core_context *ras_core,
 	return ret;
 }
 
-static int convert_eeprom_record_to_nps_addr(struct ras_core_context *ras_core,
-	struct eeprom_umc_record *record, uint64_t *pa, uint64_t *pa_flip_mask, uint32_t nps)
+static int umc_v15_0_eeprom_record_to_nps_record(struct ras_core_context *ras_core,
+		struct eeprom_umc_record *record, uint32_t nps)
 {
 	struct device_system_info dev_info = {0};
 	struct ras_ta_addr_input addr_in;
@@ -173,31 +127,13 @@ static int convert_eeprom_record_to_nps_addr(struct ras_core_context *ras_core,
 	addr_in.para.socket_id = dev_info.socket_id;
 	addr_in.nps_out = nps;
 	addr_in.addr_type = RAS_TA_ADDR_MA_CH_IDX;
-	ret = convert_ma_to_pa(ras_core, &addr_in, record->addr_out);
-	if (!ret) {
-		/* v15 retires the TA cluster, not a PA flip mask. */
-		*pa_flip_mask = 0;
-		*pa = record->addr_out->pa_out;
-	}
-
-	return ret;
-}
 
-static int umc_v15_0_eeprom_record_to_nps_record(struct ras_core_context *ras_core,
-				struct eeprom_umc_record *record, uint32_t nps)
-{
-	uint64_t pa = 0, flip_mask = 0;
-	int ret = 0;
-
-	/*
-	 * Always query the TA. A same-NPS shortcut does not fill the
-	 * row cluster this path retires from.
-	 */
-	ret = convert_eeprom_record_to_nps_addr(ras_core,
-			record, &pa, &flip_mask, nps);
+	ret = ras_psp_query_address2(ras_core, &addr_in, record->addr_out);
 	if (!ret) {
-		record->cur_nps_retired_row_pfn = RAS_ADDR_TO_PFN(pa);
-		record->cur_nps_pa_flip_mask = flip_mask;
+		/* v15 retires the TA cluster, not a PA flip mask. */
+		record->cur_nps_pa_flip_mask = 0;
+		record->cur_nps_retired_row_pfn =
+			RAS_ADDR_TO_PFN(record->addr_out->pa_out);
 	}
 
 	record->cur_nps = nps;
@@ -205,23 +141,7 @@ static int umc_v15_0_eeprom_record_to_nps_record(struct ras_core_context *ras_co
 	return ret;
 }
 
-static int umc_v15_0_soc_pa_to_bank(struct ras_core_context *ras_core,
-			uint64_t soc_pa,
-			struct umc_bank_addr *bank_addr)
-{
-	return -EOPNOTSUPP;
-}
-
-static int umc_v15_0_bank_to_soc_pa(struct ras_core_context *ras_core,
-			struct umc_bank_addr bank_addr,
-			uint64_t *soc_pa)
-{
-	return -EOPNOTSUPP;
-}
-
 const struct ras_umc_ip_func ras_umc_func_v15_0 = {
 	.bank_to_eeprom_record = umc_v15_0_bank_to_eeprom_record,
 	.eeprom_record_to_nps_record = umc_v15_0_eeprom_record_to_nps_record,
-	.bank_to_soc_pa = umc_v15_0_bank_to_soc_pa,
-	.soc_pa_to_bank = umc_v15_0_soc_pa_to_bank,
 };
-- 
2.43.0

