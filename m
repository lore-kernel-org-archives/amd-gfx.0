Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 183DB606A32D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 14:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Hg+FrDys
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A661410ED56;
	Mon,  7 Dec 2026 14:25:25 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011011.outbound.protection.outlook.com [52.101.52.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8527410E5B0
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 14:25:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VtdT7WnsKTfbQ3oS777LsRGM0fMHpkLpmUg/jiwfXhH6/gnnUpGswQEypvs5jXZNQnepfOz3oiMj+bOmcCOqE59HgroCzw7ZE+hX28LZMrRvMCqRZg41Cyc5VTRSohZT8lA0cCULFhqYGNpJHvIwHZJ7GFiG4nB4aKp/ll6tEbFJIt0fsOcCaQZKlQkCvRqx+Nl2b+/weQm6INA8ZRQynYHRbSn2wGUdIxjXm7eAm72CVB7cMkTgI7cAIljJVreBFRQZwvy6pHuzK0xXuLm0UxMkI60wCiz6OkzuX6G6arifB0aRKaokbvtFUyLWpM6sobNLzNQtEms2x4K81nj/LQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0bYRu61+tOEbZkuxDCNMnMVHs0VCtBPzSFzuNIp5QsU=;
 b=Nk11u4+uc5XZ/4KaDwpj4naeue9M4TwWD9C0//MG1JVz0eFSWF3O+4IcMDAgI15iIY9Q5nJpN59NrSq02kilnbaizf6I5o9HzHvbKDvT4a/Wr89Q58aKz77YWBLbzlwioaTIzj8AURVSMCT/17+C34rRL21fPkEF6Gv4SSIYdevfWQ03WBDjQufk8qy0ISAK54VgLdVVBNkbhRGilTvgp10RdrK731vnl4IuoAiZwfvpq+/d/0Ymd/dbY0gBPF1z8+MFjOLXha5me0BRAqAjJtBXXQ2wGxk4K9OnJhMwNVrYSAkxsX7pX+5z3mkXVcW9s1yyz4eAwTxwBB8P65B36Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0bYRu61+tOEbZkuxDCNMnMVHs0VCtBPzSFzuNIp5QsU=;
 b=Hg+FrDysngEmJn+7kkzPmIkO8VsNAJUZIdr4qotDKa9Ep27qgxJiWoc8gLDJvSARmWJyEjLLnAR9ZOojUDoiTlw6fMB8BGsdrGbk66qMoEgQNBUaI6rEyiXKfeFqMFzo+3SYed1zj9UtFJxKDv0deCWar1qe926JWRtwPv6n2Do=
Received: from CY5PR19CA0043.namprd19.prod.outlook.com (2603:10b6:930:1a::33)
 by DM6PR12MB4284.namprd12.prod.outlook.com (2603:10b6:5:21a::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 14:25:15 +0000
Received: from CY5PEPF00000E83.namprd05.prod.outlook.com
 (2603:10b6:930:1a:cafe::1c) by CY5PR19CA0043.outlook.office365.com
 (2603:10b6:930:1a::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 14:25:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY5PEPF00000E83.mail.protection.outlook.com (10.167.247.182) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 14:25:14 +0000
Received: from liuxiang-mlse-vm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 08:25:12 -0600
From: Xiang Liu <xiang.liu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Stanley.Yang@amd.com>,
 <YiPeng.Chai@amd.com>, Xiang Liu <xiang.liu@amd.com>
Subject: [PATCH] drm/amd/ras: tag the SOC PA lookup record with the current NPS
Date: Mon, 7 Dec 2026 22:24:48 +0800
Message-ID: <20261207142448.22792-1-xiang.liu@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E83:EE_|DM6PR12MB4284:EE_
X-MS-Office365-Filtering-Correlation-Id: 99570f69-50e2-464c-d3a3-08df546de914
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|18002099003|10067099003|56012099006|261021123027099003|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: saX3wa4qREBwEKe37qlKj4kIHskpBuFiwvgXgpqQsZmOMk7KviA8uSgYa89+5jO1t48pplAoOTgXDQhfM0N34xmmDOxPFno3OT69xtIEsu9AN+UvhOwTtKaCl6/NDLMUlUsG+dK9XdX2ahnpEWSXLx6yGqAOMJMiMNVpy0ULf/XnMXP0+QgsJFDpsigkvsTxlEq1dp9Ece73fgW/L/q6DBzDbd64ZQ0BuM86bYFmTAxlzIn/1SuWbkL8dYiQZSfLUzcqcJoLk48s+GFueffW5fpvmUtimw/ZT3hpI59tUOboxRSSfUj/IHifET/JPO0isW7fwf2ctvBJ4caBF0sN3XymzBmFcw2zY2VRwPZGBxMG2atdxb9DT6UlfjLjfizGv3UsmSO3gvHzBMXYMDtadkDaPy4xCkEp2OyLgt2EMuZ1VWngWUiAyHTwVjq4YuOfI/i0Huh7wiueS7DSNWLLFs/5+mK2JNbQtL9PcscKT1qG0wNMhTc1QU9MdGNkJoHPsn38cHXoXGr6M7LHxqWKr+jwft/5E+hEQyWC51E/uPEcuRHFGp9E25HWk0y3aFEfj0Ml6nOaWcFxIwaRLwxC7oE4nkgtBXXwk7hAN4PyHI5ebMq4DlBWrrPn0BqGeqNbOa0m3aTqpodRwqIzo2d+W5XWzIPDEwvYE/dAZQwUzjd3NC1bWszdjD18mI6FvBEaes/PuVaG1rtaXeLR+FFSTw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(10067099003)(56012099006)(261021123027099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: C2Ku66NMDGbaVUMD+DxWUIj93MHefpQs6Jj0Hc5PLEihC7YqIBnDCc5lCDymYxDJuE36xSjC58CLq3AzCibSpFj9u2g5i4VMbBdw1vyUYHLCS7RkpN1GFH/NRqXHdCzYBZQEI7nxCsKr3H8tIqL0gsf9+EcIWtPiTkPkx0owOQ+u3LwmE0zclDDqUpoaiQrfxUC7t0EdZ3Zq5OTzk10+O5nXnuv2AaMa5S5NsyBKj63ORDgMl9L8gj3Y0/syVa6gwzTlTrhVjjGHGI9RDTW/2ErVo9CuEjlom/c1XFQ0dxd8gHg+EXg7RHnZsW31aMX3FjNCTxq//GTQ9W2Lz9jtP0zjEvhzu7evKqZuiDH4Fqm3ID0uoTAjneFNA5MHLB6FuFByHBwbpQHxWNsadwe4CcdsDkTmOuyFNGeC/p40FQTUtyjPF3SzPxaY9YOS2ycr
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:25:14.7897 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 99570f69-50e2-464c-d3a3-08df546de914
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E83.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4284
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The address check wraps a bare SOC PA in an EEPROM record. Without an
NPS in retired_row_pfn the record looks like an EEPROM entry with no MCA
address, so the TA is asked to translate PA 0 and the check fails.

Store the PA and current NPS in retired_row_pfn so the UMC block expands
the row from the PA itself, using the NPS flip mask on UMC v12.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: YiPeng Chai YiPeng.Chai@amd.com
---
 drivers/gpu/drm/amd/ras/core/core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/ras/core/core.c b/drivers/gpu/drm/amd/ras/core/core.c
index 34353ac12b92..68757ce5b2df 100644
--- a/drivers/gpu/drm/amd/ras/core/core.c
+++ b/drivers/gpu/drm/amd/ras/core/core.c
@@ -745,7 +745,8 @@ int ras_core_convert_soc_pa_to_cur_nps_pages(struct ras_core_context *ras_core,
 		return -EINVAL;
 
 	memset(&record, 0, sizeof(record));
-	record.cur_nps_retired_row_pfn = RAS_ADDR_TO_PFN(soc_pa);
+	EEPROM_RECORD_SETUP_UMC_ADDR_AND_NPS(&record, RAS_ADDR_TO_PFN(soc_pa),
+					     ras_core_get_curr_nps_mode(ras_core));
 
 	return ras_umc_convert_record_to_row_pages(ras_core, &record, page_pfn, max_pages);
 }
-- 
2.34.1

