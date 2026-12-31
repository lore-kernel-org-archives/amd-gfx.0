Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12401606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qE9IHijD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A422B10F29F;
	Thu, 31 Dec 2026 07:14:25 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011039.outbound.protection.outlook.com [40.107.208.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB30910F29A
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i9pmOa1VP8ATjiq/xBjBi/q9ByPQHSLiyz4ioJ45ihk6MsF8v9lw/1dSVlS8Ljy9XtRcEctkg2mWT26z84+YT8/y5UtU0+R1dSjDXOG43aMwYa7KyHlJzHI1BKeYtUAeg+j7P0oJG6kVtzR2KBhMdYeVauAUmW4OatkcEHnigAVtEOXF6UnT4Dwg9Lopbj6xJVmeVnj9NvnIFA7XQ2UIV5M9kPwrpQr0/eC8rfu7cOAjQIKV6xEijtxGROAiGI5rDpB3Fevu66wM8v+E0UbthGzUimKnR9j0i68U55pQClkIbwtHOPvdUpNBouP2UEnGOKF43VepebGw5O35Ca3SEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wsyyQh4B8tRtQhmJ93CgZitiv6dSSFG7lgqnJ0z9BUk=;
 b=Rh1VKSbBevD2GeTXLbI6ZlFf7WA5qQHVUWhgOPONZNAQi06P+CF/plQWA+y3B6rnAvVgnbFamjQaxGt8+yxRsUiHnYBlz0yVCclmKv1Of1umNePb+2kS5EAO2/lxjOFVpslRNnYKztaqhVns9QxA2KIXMeAONJR48pEIdUOlep7xGZ2ryhDKzuUMRymEDjcegt7moop8KwMbpKyMjcsIYrSOeJNJ4G9QbpoHnK19/0lLBivLA15GK+55/GlI54HGwBMOsbgqKVnR1SyeGoympVi9qGXEgI31wcxbmU2j03yUK6tHfz+NhgDGe1aPU1Xy8ojIQ+/XCdtdoF+HnRo4qA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wsyyQh4B8tRtQhmJ93CgZitiv6dSSFG7lgqnJ0z9BUk=;
 b=qE9IHijDgU/DOyZuT1llAwD+6OnFI5uCkOzscknX5zZipWxyHo3NpAGHDB+qkuiMSWT8y8nnKOZE02UxnoD6E3B9Zueg9T92KytUwE+i3Lkl5KkwPzi/nbsCadT6IbpN9w+INECYxaVy6aZd9ezxnvJGlu6lX3+UsollqGSdwOQ=
Received: from PH8P223CA0015.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:2db::34)
 by DM4PR12MB6615.namprd12.prod.outlook.com (2603:10b6:8:8d::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9; Thu, 31 Dec 2026 07:14:04 +0000
Received: from CY4PEPF000392DD.namprd03.prod.outlook.com
 (2603:10b6:510:2db:cafe::4c) by PH8P223CA0015.outlook.office365.com
 (2603:10b6:510:2db::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:14:04 +0000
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
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:14:04 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:00 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 15/46] drm/amd/ras: set flags for page reserved in early init
 stage
Date: Thu, 31 Dec 2026 15:10:51 +0800
Message-ID: <20261231071122.3105806-15-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY4PEPF000392DD:EE_|DM4PR12MB6615:EE_
X-MS-Office365-Filtering-Correlation-Id: bf80d70c-ff72-4692-d193-08df670da6dc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|82310400026|36860700016|376014|23010399003|1800799024|11063799006|56012099006|3023799007|18002099003|22082099003|261028144727099003|261009223027099003|261021121427099003|261021123027099003|261022105027099003|261102123227099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: fSVKYJUAJCopBMr3cChfQq75GQAmQzEH8s2FiJXKBxzWvKh4HHw96sCE6NmJSuUaxlR4vg3QJDIl4xWVelY9zAhBvnhmmHXDSAgp4Ej/we+2gBEOv3LNBptjusJcp08dEPv8cwQx8h1gXrgg7zhOjutjNo4ZMcC1rnPTIsx5ISViLDBXNTKWgz8lSbeWzuQc3VlIrce/XPZKNzZvrxCUOGSeEy1xILPHvZ4Bzo0PvlPQqBk3enMYJPrvf1+OgnazSrZD0UuerIa3BjcU2ZISy24DF40fjTecgsB0lmmmkz9xKb4G/gRPCK4umhTdgMo+LfZuEZckF/eVORSuj7gRuLT4ajZb6X5HqPl1mBg8AMcD8nkStzzFz7NPJUdtJzZ8Movx+WxSngcp2uhDvYVQweUTkoRsUorQ3XRbi55/jsiBShiFGZDzV6KGTZY3M8UCmaKnVZGy8SB1YAtm34qWoQuGPRf0HFcN9fKjU48DAfWuKww0zH4D9+cZ0/OUDWwb/MxljhK+wu3+gXMT6hPMKR11EStd4uJzVtzEAKdpXTY30o0KJSF4AWqLiOwOvH+z9vvvWxpzF6zIOElDkrtoBWzhlBW2pwxbULc0LE5J+Sj2qr5UhbuZvGae/JtmJgakLiOvVzD9v27sN6jWnbf6/DHCDEB90RMxnLJwEC3LOPgiwL9aDIr3Cxft+yNEeRvNeIudx9laBe9WYoc9lHdJrw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(261223233116899003)(82310400026)(36860700016)(376014)(23010399003)(1800799024)(11063799006)(56012099006)(3023799007)(18002099003)(22082099003)(261028144727099003)(261009223027099003)(261021121427099003)(261021123027099003)(261022105027099003)(261102123227099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XNQitC5GQkTC+vVi0K58ftyC5sd8jX6KBsd7CLF1qF7KsX7xTIS12u/aU8k94WJKzFzXX9ztrCiBF79chepcjAOfsT1ZrJiWbmpXNaaG5LTqSg4oXNZKUlbkBV0/6kJxVnDBEBMY1rrHItjm2hJMm6PETQ5nkNDnPB+eR3dcAl19iVQeErtRIKNEIbCk3QPTJnKDuAGK24dnJ4ODsH7MGMRJIlYEuoa5lj+qDEHn3pelVfy13thJNuTuOWWyBFCNH9sZaKwd/ihxBEMaeZqbAoQezhHfMcom88DQIIvAj1dWP6iojbpWh10ZPVIBn/YtSgK+YgdnbVTRC8cYADj4vD/dAtueLyXoLrOR0BL0Vd50dcNfqy4hT1taHTLjc5JhjHLuVbepEs+PtxfRBPx2ag24uHB8x4PGDcJm6oiHnZLGbVnutQ97TTjqKxdVa3B6
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:04.1002 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bf80d70c-ff72-4692-d193-08df670da6dc
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY4PEPF000392DD.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6615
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

No need to check this type of page from vram manager, since they are
allocated directly instead of reserved.

Signed-off-by: Tao Zhou <tao.zhou1@amd.com>
Reviewed-by: YiPeng Chai <YiPeng.Chai@amd.com>
---
 drivers/gpu/drm/amd/ras/core/cmd.c     |  1 +
 drivers/gpu/drm/amd/ras/core/cmd.h     |  4 +++-
 drivers/gpu/drm/amd/ras/core/eeprom.h  |  9 +++++++++
 drivers/gpu/drm/amd/ras/core/ras_umc.c | 10 +++++++++-
 4 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/cmd.c b/drivers/gpu/drm/amd/ras/core/cmd.c
index 9f874800f38d..5cd2bccd4f8a 100644
--- a/drivers/gpu/drm/amd/ras/core/cmd.c
+++ b/drivers/gpu/drm/amd/ras/core/cmd.c
@@ -66,6 +66,7 @@ static void ras_cmd_update_bad_page_info(struct ras_cmd_bad_page_record *ras_cmd
 	ras_cmd_record->mcumc_id = record->mcumc_id;
 	ras_cmd_record->address = record->address;
 	ras_cmd_record->bank = record->bank;
+	ras_cmd_record->flags = record->flags;
 	ras_cmd_record->valid = 1;
 }
 
diff --git a/drivers/gpu/drm/amd/ras/core/cmd.h b/drivers/gpu/drm/amd/ras/core/cmd.h
index d3f5ec3c8e5c..6e8d0f022770 100644
--- a/drivers/gpu/drm/amd/ras/core/cmd.h
+++ b/drivers/gpu/drm/amd/ras/core/cmd.h
@@ -245,7 +245,9 @@ struct ras_cmd_bad_page_record {
 	unsigned char mcumc_id;
 
 	unsigned char valid;
-	unsigned char reserved[8];
+	/* save bad page status */
+	uint32_t flags;
+	unsigned char reserved[4];
 };
 
 struct ras_cmd_bad_pages_info_req {
diff --git a/drivers/gpu/drm/amd/ras/core/eeprom.h b/drivers/gpu/drm/amd/ras/core/eeprom.h
index 9d9147937e05..9a932d5c4a86 100644
--- a/drivers/gpu/drm/amd/ras/core/eeprom.h
+++ b/drivers/gpu/drm/amd/ras/core/eeprom.h
@@ -61,6 +61,13 @@ enum ras_eeprom_err_type {
 	RAS_EEPROM_ERR_COUNT,
 };
 
+enum ras_eeprom_bad_page_reservation {
+	RAS_EEPROM_BAD_PAGE_RESERVED,
+	RAS_EEPROM_BAD_PAGE_PENDING,
+	RAS_EEPROM_BAD_PAGE_FAULT,
+	RAS_EEPROM_BAD_PAGE_EARLY_RESERVED,
+};
+
 struct ras_eeprom_ip_func {
 	int (*init)(struct ras_core_context *ras_core, struct ras_eeprom_param *param);
 	int (*fini)(struct ras_core_context *ras_core);
@@ -141,6 +148,8 @@ struct eeprom_umc_record {
 	uint32_t cur_nps_bank;
 	uint32_t cur_nps;
 	uint64_t ipid;
+	/* save bad page status */
+	uint32_t flags;
 	/*
 	 * Host-only TA address output for this conversion. Not saved to
 	 * EEPROM. Cleared on copies stored in the radix tree or rom/ram.
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.c b/drivers/gpu/drm/amd/ras/core/ras_umc.c
index eaba512cbac1..2af8db57af78 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.c
@@ -396,17 +396,25 @@ static void ras_umc_reserve_row_pages(struct ras_core_context *ras_core,
 	struct eeprom_umc_record *record, uint64_t *pages, uint32_t nr_pages)
 {
 	struct ras_umc *ras_umc = &ras_core->ras_umc;
+	bool is_early_init;
 	int i;
 
 	if (!pages || !nr_pages ||
 		(nr_pages > ras_umc->max_pages_per_row))
 		return;
 
+	is_early_init = ras_core_in_early_init(ras_core);
 	/* Reserve memory */
 	for (i = 0; i < nr_pages; i++)
-		ras_core_event_notify(ras_core, ras_core_in_early_init(ras_core) ?
+		ras_core_event_notify(ras_core, is_early_init ?
 			RAS_EVENT_ID__EARLY_INIT_RESERVE_PAGE : RAS_EVENT_ID__RESERVE_BAD_PAGE,
 			&pages[i]);
+
+	/* rma status will be set if RAS_EVENT_ID__EARLY_INIT_RESERVE_PAGE
+	 * fails, so we set EARLY_RESERVED unconditionally.
+	 */
+	if (is_early_init)
+		record->flags = RAS_EEPROM_BAD_PAGE_EARLY_RESERVED;
 }
 
 /* When gpu reset is ongoing, ecc logging operations will be pended.
-- 
2.43.0

