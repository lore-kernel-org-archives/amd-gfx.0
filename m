Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84DEB606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VXbw4k0V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B2EF10F260;
	Thu, 31 Dec 2026 07:13:54 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013071.outbound.protection.outlook.com
 [40.93.196.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B323E10F26D
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:13:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ou4YwF4X+N0jcLncY8/82XK2Tpa8iqFgKi5WeT+cKVwwDJouW8tf+hy4BD7s+sszQ88L0zuGOfeTV3SPS1/kz4Bqo63BnNGw0TOH7WfEjDftvkJsB69Lsblm+2ceOSGxOD7UVXkzZBQkuNDhDwe0C/uGDDZJsHfr6dqViRDQ19t7EM7eCidPXv/CBYNWExvT+H8aYieUUQQfV5u8S3kMrMfUILgKSv+iyfAHUwwNz3iJ7/K9vAI87NeH9SICWmY75KUym6iCBTIGUQcf7jlpp0WRGpUZX+QEeFuPtnlrm32GWUX0+mEqAaa6Jk0qeziuQ1tcphgLNkT4uf8Sme8wZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mtwbGjUNFGbQzYIwy3Sp3VvybwcBdjzBHL83o6TMqNU=;
 b=dp5hmxEiLu4wCC5EvYjV0DKDCicOkUCSQhAg384NaztR8GsNbsBDoKr9Q13+OVkZ2CZRxNM1fkAtFRSPbrE6Su8jbeOgrodX0FWw+Fa4XdOu9XW85hMCMI29yzFYzE0bOCCw7B0hyLgWuRoR1maS1OkVUokefgdQPajXhYE5B7yDBweeihaUIlj4BOeYHqRgTnjaWC1mGuyUKrMBNERnncpdvl8X5kO29+NB1Fivn2cqJAhpPD4AoLT2TJ0rkmD/w4ZewJL/blewOW09UdS5oSNA+nkkAB7prj4hrTKhtqP9K4HiVH0kvN4NQvUWolQMiOW/OeuTnvm9XDWMiYASAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mtwbGjUNFGbQzYIwy3Sp3VvybwcBdjzBHL83o6TMqNU=;
 b=VXbw4k0VAR5jTa3N1pZ/HIJ93TMlrvAD9yvT0bgdR5KG8a107zHD1peGsEsTeGp4RslRNBEVleM7BrnSX9JRBIZVDZbBDVrGIfmJp9fr3o6wM5L2MZOw77EyYfNEtliC4qwynS8BopTNAvboaSOjEDnMCS+U9RhA1JFvkLO1qyk=
Received: from MW4PR04CA0372.namprd04.prod.outlook.com (2603:10b6:303:81::17)
 by SJ2PR12MB7919.namprd12.prod.outlook.com (2603:10b6:a03:4cc::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 07:13:41 +0000
Received: from SJ1PEPF000037BB.namprd05.prod.outlook.com
 (2603:10b6:303:81:cafe::3a) by MW4PR04CA0372.outlook.office365.com
 (2603:10b6:303:81::17) with Microsoft SMTP Server (version=TLS1_3,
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
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:13:40 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:13:38 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 05/46] drm/amd/ras: add TA address output to the UMC record
Date: Thu, 31 Dec 2026 15:10:41 +0800
Message-ID: <20261231071122.3105806-5-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037BB:EE_|SJ2PR12MB7919:EE_
X-MS-Office365-Filtering-Correlation-Id: 272b32c9-ff23-4f73-6bae-08df670d98fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|261223233116899003|23010399003|1800799024|82310400026|376014|22082099003|18002099003|10067099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261022075727099003|261009223027099003|261026121527099003|261028144727099003|261026140227099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: PhWVSdkcwx6qJJRwGTnmZcFGvg6x1J7ZZU3wOuY1tVHo28SKKvXCjSdXMcD3aA02jC4isyGXyB8TvFhi2h6jXRIJyWIJjhojdUDwA/FZNSJ90LrkP0e7RwoLQZMmd1V3Eiwytm48tB6a+Vp9xl4TkwtPRpEbJqkAhUK+Tzw35fejJpaiz5vvPcufwlbNkRQxvNShwi5snxxXjeQCz0/G7wDlU6EaGjDmuki0kps+Vd5MQacjXqLD4agsQQV4azJpeOQelySfpkX6K/xr9tsAwT6Uj2R9WsFEzhfrAetGdZtLfWVXPmnOGgPK5scWp2mjAQiYeA81OJgE3C7VQRPvNZMd8XJCoWm/x2OK2/gxoQybGurz+odnFMNfakedX5kWDVbd020D7j69c4f7IHS4F8MwBkYe1ewcxvl3AKKTDfp5Zt8+P0ITtfz4K1cuhnXKKsL5EfhlblkViaOEZPfWA2WscVPT0gRcYxZUIjoHoP28ITDKKux0JKG9AXFjaYXqgo2xNy7S32gKXRpSvD/2Cdjycl1RYNKQy4BSVYGWNR9XTvMd07fhYN62QHWQklhCSgtEoMYzd/+d+sB+K8J1ciYiRzdQugipreICujw8VTiTZmFWacMwiUNrcYuiX4X/vy/Rjk8Ee2abbrhJpLWlrIqXDXtjMWcQdjIuNAnxaRscbdzbXfprCfwPoNGL9BXFVUrTkC9c7XyFfed6S95duQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(261223233116899003)(23010399003)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022075727099003)(261009223027099003)(261026121527099003)(261028144727099003)(261026140227099003)(6133799003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: RLz9/Um4U6xTT/wHil1UvVTkFNywj4HlqO3NKprn9TxGebGVQi4f2Q4yt66pGOi3astnxXZgPaqiqsNT38GnJEwCTGuSh3H8GT13UiAKiOTOHfsSREiiQ/JCjbpa640UNhFOEozHdWJqpxnetmORLbIW4f3ruJjRcDxlJ02YLmzpJgZK57myp/mBi4veZW1AYi6Q2eCCieb03pYqTUcqDu+OGiFQzwFN+EnqG18VErws03B6jy6dEhBFF6lQvWu41rh2nS5eNJWihPf/Qz+s2gZrRYsPWSfVTY7P/MskGkOkvp5LyJRZOVpKM9fVe93F5oUKYTT8X7U/KrXN1XYAsa3FeIaf5g8FW2R8BsC/gPb3EOiRELypuqSJODiTo/yTEDag494nVNUxlR1gKqjC4cd+jkZfr6Ukn6f3zSdq6oVmanRQ+bNHQC5BD0VCRQpH
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:13:40.7599 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 272b32c9-ff23-4f73-6bae-08df670d98fd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037BB.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7919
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

eeprom_umc_record gains a host-only pointer for the QUERY_ADDRESS2
output. ras_umc_alloc_row_pages() and ras_umc_free_row_pages()
allocate and release that output and its row cluster with the page
list. Callers that only need pages pass NULL.

Signed-off-by: Tao Zhou <tao.zhou1@amd.com>
Reviewed-by: YiPeng Chai <YiPeng.Chai@amd.com>
---
 drivers/gpu/drm/amd/ras/core/eeprom.h  |  7 +++
 drivers/gpu/drm/amd/ras/core/ras_umc.c | 66 +++++++++++++++++++++-----
 drivers/gpu/drm/amd/ras/core/ras_umc.h |  5 +-
 3 files changed, 64 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/eeprom.h b/drivers/gpu/drm/amd/ras/core/eeprom.h
index 31c9eca95310..9d9147937e05 100644
--- a/drivers/gpu/drm/amd/ras/core/eeprom.h
+++ b/drivers/gpu/drm/amd/ras/core/eeprom.h
@@ -104,6 +104,8 @@ struct ras_eeprom_control {
 	u32 bad_channel_bitmap;
 };
 
+struct ras_ta_addr_output;
+
 /*
  * Represents single table record. Packed to be easily serialized into byte
  * stream.
@@ -139,6 +141,11 @@ struct eeprom_umc_record {
 	uint32_t cur_nps_bank;
 	uint32_t cur_nps;
 	uint64_t ipid;
+	/*
+	 * Host-only TA address output for this conversion. Not saved to
+	 * EEPROM. Cleared on copies stored in the radix tree or rom/ram.
+	 */
+	struct ras_ta_addr_output *addr_out;
 };
 
 struct ras_core_context;
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.c b/drivers/gpu/drm/amd/ras/core/ras_umc.c
index 68b7773b6844..a059c7123386 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.c
@@ -189,13 +189,25 @@ int ras_umc_clear_logged_ecc(struct ras_core_context *ras_core)
 }
 
 int ras_umc_alloc_row_pages(struct ras_core_context *ras_core,
-		uint64_t **page_pfns, uint32_t *nr_page_pfns)
+		uint64_t **page_pfns, uint32_t *nr_page_pfns,
+		struct ras_ta_addr_output **addr_out)
 {
 	struct ras_umc *ras_umc = &ras_core->ras_umc;
-	uint64_t *address;
+	struct ras_ta_addr_output *out = NULL;
+	uint64_t *address = NULL;
 	uint64_t page_num;
 
-	if (!page_pfns || !nr_page_pfns)
+	/*
+	 * Allocate a page list, a TA address output (with row cluster), or
+	 * both. Callers that only need one pass NULL for the other.
+	 */
+	if ((!page_pfns || !nr_page_pfns) && !addr_out)
+		return -EINVAL;
+	if ((page_pfns && !nr_page_pfns) || (!page_pfns && nr_page_pfns))
+		return -EINVAL;
+
+	/* Caller already owns an output; do not replace it. */
+	if (addr_out && *addr_out)
 		return -EINVAL;
 
 	if (!ras_umc->max_pages_per_row) {
@@ -205,24 +217,54 @@ int ras_umc_alloc_row_pages(struct ras_core_context *ras_core,
 
 	page_num = ras_umc->max_pages_per_row;
 
-	address = kcalloc(page_num, sizeof(*address), GFP_KERNEL);
-	if (!address)
-		return -ENOMEM;
+	if (page_pfns) {
+		address = kcalloc(page_num, sizeof(*address), GFP_KERNEL);
+		if (!address)
+			return -ENOMEM;
+	}
+
+	if (addr_out) {
+		out = kzalloc_obj(*out);
+		if (!out)
+			goto free_pages;
 
-	*page_pfns = address;
-	*nr_page_pfns = page_num;
+		out->row_cluster = kcalloc(page_num, sizeof(*out->row_cluster),
+					   GFP_KERNEL);
+		if (!out->row_cluster)
+			goto free_out;
+
+		*addr_out = out;
+	}
+
+	if (page_pfns) {
+		*page_pfns = address;
+		*nr_page_pfns = page_num;
+	}
 
 	return 0;
+
+free_out:
+	kfree(out);
+free_pages:
+	kfree(address);
+	return -ENOMEM;
 }
 
 int ras_umc_free_row_pages(struct ras_core_context *ras_core,
-		uint64_t *page_pfns)
+		uint64_t *page_pfns, struct ras_ta_addr_output **addr_out)
 {
-	if (!page_pfns)
+	if (!page_pfns && !(addr_out && *addr_out))
 		return -EINVAL;
 
 	kfree(page_pfns);
 
+	if (addr_out && *addr_out) {
+		kfree((*addr_out)->row_cluster);
+		(*addr_out)->row_cluster = NULL;
+		kfree(*addr_out);
+		*addr_out = NULL;
+	}
+
 	return 0;
 }
 
@@ -725,7 +767,7 @@ int ras_umc_add_bad_pages(struct ras_core_context *ras_core,
 	if (!bps || !bps_sz || !valid_sz)
 		return -EINVAL;
 
-	ret = ras_umc_alloc_row_pages(ras_core, &page_pfns, &nr_page_pfns);
+	ret = ras_umc_alloc_row_pages(ras_core, &page_pfns, &nr_page_pfns, NULL);
 	if (ret)
 		return ret;
 
@@ -771,7 +813,7 @@ int ras_umc_add_bad_pages(struct ras_core_context *ras_core,
 
 out:
 	mutex_unlock(&ras_umc->umc_lock);
-	ras_umc_free_row_pages(ras_core, page_pfns);
+	ras_umc_free_row_pages(ras_core, page_pfns, NULL);
 	return ret;
 }
 
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.h b/drivers/gpu/drm/amd/ras/core/ras_umc.h
index d9fb56f159d7..9bfd00949fdf 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.h
@@ -240,7 +240,8 @@ int ras_umc_record_to_nps_record(struct ras_core_context *ras_core,
 int ras_umc_dump_fw_records(struct ras_core_context *ras_core);
 void ras_umc_report_badpage_info(struct ras_core_context *ras_core);
 int ras_umc_alloc_row_pages(struct ras_core_context *ras_core,
-		uint64_t **page_pfns, uint32_t *nr_page_pfns);
+		uint64_t **page_pfns, uint32_t *nr_page_pfns,
+		struct ras_ta_addr_output **addr_out);
 int ras_umc_free_row_pages(struct ras_core_context *ras_core,
-		uint64_t *page_pfns);
+		uint64_t *page_pfns, struct ras_ta_addr_output **addr_out);
 #endif
-- 
2.43.0

