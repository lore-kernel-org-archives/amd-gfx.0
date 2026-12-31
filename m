Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA30606A683
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=whOP3q+G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0350E10F2BC;
	Thu, 31 Dec 2026 07:14:50 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012054.outbound.protection.outlook.com [52.101.43.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2610210F2AB
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=liOZqOrRtS1M29AwHvi4jDmD6bQv2R88SGkiUrA8+rzc6BgdLFBw6iywYIaVsXlHrYWVY/xAZthA6RUjE5wGo6UhGj9GPkTShthpQ+CBIYnrrAEBkBjmmAt3WN50xOz5s2IBOi+ygw/kTq5SXFqjprO5D4p1MkxPVnzHxtRlcVyTKrwZkdrGuwN3xjj66yestQQ88XyMELZHFtz6BCBNLFFZwnWafHanI8W3IulpYY/SAKDyeJ/Ym+TT5PTe/uGJKgNHGRhBl9fLqpvduOqOy3MXzp4t0YLzwBLHz7fjevxpGHi8aXV5klfG7suZQalfZ+jK2kWduReUi2jLVXykiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ShakgZqUdgLD8H2KIC8zEkAo0irnCDQgAR+bR1EeEf4=;
 b=PtZgueOThIbTdAiqOH0KPVJMeuLN8edYWFL1DE/XtmEfAEOFP+NAuJKhEq3IcqybyBWYyCBkVa7oh+zSbfl/aDJtTjx3bAJnjvEHEts/j3pkBAUvkXaaNoEpDovLo8pK27KNRP2BN0zOfDfPv52DblNTg1C5QW46fsHnAqv+qxFuQ6ivfUPA52r/e5obP+DdEvv8eYBKY5r0LkSPOTXhPLgQNnRGUlrFVxOLoJgEGJlzbL62/LZkVT5YteTkxd9B7w5hH8aFJeIUvehzCLGTwceUG/te+X6IbCbwI8mBIKHA57dhE1ImRRgR2jUWeL3+USR9LKR7jUgQDbhvS2ezeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ShakgZqUdgLD8H2KIC8zEkAo0irnCDQgAR+bR1EeEf4=;
 b=whOP3q+G3ykYjLiTkUJRRvg098xn0ftxgwCH2bBPmB6YtvmO4BQ+NZxOTL75BH4Ihj39Uj3ITTBtwMk9n9Osmt4SquthERjqwwKHrLrlSfjYMSZTeuqCs+5zU71SC2xYX6z9DquJIhz+oogiPs+mcFR6jNLq2TrPwD7aFbtnCQE=
Received: from SJ0PR03CA0108.namprd03.prod.outlook.com (2603:10b6:a03:333::23)
 by PH7PR12MB8794.namprd12.prod.outlook.com (2603:10b6:510:27d::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 07:14:38 +0000
Received: from SJ1PEPF000037B9.namprd05.prod.outlook.com
 (2603:10b6:a03:333:cafe::67) by SJ0PR03CA0108.outlook.office365.com
 (2603:10b6:a03:333::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 31 Dec 2026 07:14:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037B9.mail.protection.outlook.com (10.167.244.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:14:36 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:34 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 31/46] drm/amd/ras: track hbm stack number
Date: Thu, 31 Dec 2026 15:11:07 +0800
Message-ID: <20261231071122.3105806-31-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B9:EE_|PH7PR12MB8794:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b8cd5ba-8650-4e82-b1a3-08df670dba64
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|261223233116899003|82310400026|22082099003|18002099003|10067099003|261102123227099003|261022105027099003|261026140227099003|261021121427099003|261028144727099003|261009221227099003|261009220027099003|261009221727099003|261009223027099003|261009223327099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: lZg0NzBiDwao9qWHyFKL9WVpBfmBpxXH8QvVlcZG8ypluBbaFntLvoTYl65pXmbdXqNTdROQp03K0/oNUpSyvUn6BAMIsKb8dXWrxS1g+HMtnT1vDbHOWVA2K/ClJhjT56ZjplNbJwwFKDY56jRy5tx/X89hSyfebYrfD/kt7XFFTfSl0k4sz7IKkw2jkez4oCfKj+4ic2yGDdbIg36OCqaqxaE5ljSI9ZYDRv9M2HtGxXU0+wtBdU1D5TX+ln4E4Wh7N5+vvRgFWoVmqruKknl5B7NBC2KjguDah1m7zxdPFWt6CKnmR9fwvqduycIfWKZ3HTmchh3i1Sm7x+TmLUD/j9RIuqsW++wzMpQOl4LtrxINYzyXV4IiWVN7cy0oRcauPXC4KcySJOJ/VG+o0nSpBRQVUmw8M/gJJ+l9gwU0SbHXZLVh0VCbeBnLvk/BcwxTKW3ZwnY9gD7GgRBeuh7eA/SbjjyjF2MayLKFcWAuZXAMweu+hkV9s0cKBIpBbwh/gl1RxdjVcBUzqJjHvXT5RnH07IwtOwf4lvRtAVepKfMnzw14z91yUDO3dmpBz4FD3Xprp7SGoG1fBMAW0H/DXDtjfpkaeZEiKdrN+x1woGq1L5KTxGI7ndPOyRvCmiw/N17H5JH21CR5p0Lo5Tfz89MdAtAk6hHVbz4D9rP+DbPlziNRght5JQa+/KyMkqRwNpfjGRiWEMmGynIFRQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(261223233116899003)(82310400026)(22082099003)(18002099003)(10067099003)(261102123227099003)(261022105027099003)(261026140227099003)(261021121427099003)(261028144727099003)(261009221227099003)(261009220027099003)(261009221727099003)(261009223027099003)(261009223327099003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: pxfPkJ7RV6LxGkQ44q+CmodXdQ7TzPlxlgv8GeltX271Lg1GFV7YY0mUBC3Q05N+ilUe5Ofycp7HXa+ATJEvYzwf4+xEOI/olJdfgVTK88eNCR4FiMP5LwSRdjM47whSyW1RzVRFUVEr3t+YUmXLV5NXEu51UwH3ZIV37HNop4zBHrbbtcdH35qOJcCFN73qa7HguNJ+qoHaFLrbAEzlf3tG0ys858U+6dkLGn7W6Z7RQlrLyOeoDLH/WJoQTDNaBhZsrwuTu2vo+a/tR2KuKzpS7J5fXAP3XqrnRCK1jswed+9E5bsLYtvNluwgvlTF8unBtydmi6zHm4fJimlpXSvA1zIezsbVuZiPNJjd0tBFjbPOu+0lLx4o6FjdFoO3W8HjGirQ9qcxNErYiLD/dGO88YWcZGUF67YWyHB+2wPscSvYenAaJIL7NJsiVv8i
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:36.8020 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b8cd5ba-8650-4e82-b1a3-08df670dba64
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B9.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8794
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

Keep the HBM stack from QUERY_ADDRESS2 on the UMC record when filling
from the TA address output. Track per-stack error counts in ras_umc so
new records can be tallied by HBM stack. The field is host-only and is
not written to EEPROM.

Signed-off-by: Tao Zhou <tao.zhou1@amd.com>
Reviewed-by: YiPeng Chai <YiPeng.Chai@amd.com>
---
 drivers/gpu/drm/amd/ras/core/eeprom.h  |  1 +
 drivers/gpu/drm/amd/ras/core/ras_umc.c | 24 ++++++++++++++++++++++++
 drivers/gpu/drm/amd/ras/core/ras_umc.h |  8 ++++++++
 3 files changed, 33 insertions(+)

diff --git a/drivers/gpu/drm/amd/ras/core/eeprom.h b/drivers/gpu/drm/amd/ras/core/eeprom.h
index 9a932d5c4a86..45ffcaf687ea 100644
--- a/drivers/gpu/drm/amd/ras/core/eeprom.h
+++ b/drivers/gpu/drm/amd/ras/core/eeprom.h
@@ -148,6 +148,7 @@ struct eeprom_umc_record {
 	uint32_t cur_nps_bank;
 	uint32_t cur_nps;
 	uint64_t ipid;
+	uint32_t hbm_stack;
 	/* save bad page status */
 	uint32_t flags;
 	/*
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.c b/drivers/gpu/drm/amd/ras/core/ras_umc.c
index f57af921ca93..700949a664cf 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.c
@@ -972,6 +972,27 @@ void ras_umc_report_badpage_info(struct ras_core_context *ras_core)
 		ras_core_event_notify(ras_core, RAS_EVENT_ID__DEVICE_RMA, NULL);
 }
 
+static void ras_umc_update_hbm_stack(struct ras_core_context *ras_core,
+				     const struct eeprom_umc_record *bps)
+{
+	struct ras_umc *ras_umc = &ras_core->ras_umc;
+	uint32_t hstk = bps->hbm_stack;
+
+	if ((hstk >= UMC_HBM_STACK_MAX_NUM) ||
+	    (hstk == UMC_INV_HBM_STACK) ||
+	    !ras_psp_check_supported_cmd(ras_core, RAS_TA_CMD_ID__QUERY_ADDRESS2))
+		return;
+
+	ras_umc->hbm_stack_err_num[hstk]++;
+
+	if (ras_umc->hbm_stack_err_num[hstk] >
+	    ras_umc->hbm_stack_err_max_num) {
+		ras_umc->bad_hbm_stack = hstk;
+		ras_umc->hbm_stack_err_max_num =
+			ras_umc->hbm_stack_err_num[hstk];
+	}
+}
+
 int ras_umc_add_bad_pages(struct ras_core_context *ras_core,
 	struct eeprom_umc_record *bps, uint32_t bps_sz, uint32_t *valid_sz)
 {
@@ -1062,6 +1083,8 @@ int ras_umc_add_bad_pages(struct ras_core_context *ras_core,
 		if (ret)
 			goto out;
 
+		ras_umc_update_hbm_stack(ras_core, &bps[i]);
+
 		if (attached)
 			bps[i].addr_out = NULL;
 		c++;
@@ -1366,6 +1389,7 @@ int ras_umc_fill_eeprom_record2(struct ras_core_context *ras_core,
 	err_rec->cur_nps_pa_flip_mask = 0;
 	err_rec->cur_nps_bank = addr_out->para.ma_bank;
 	err_rec->cur_nps = addr_out->nps_out;
+	err_rec->hbm_stack = addr_out->para.hbm_stack;
 
 	return 0;
 }
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.h b/drivers/gpu/drm/amd/ras/core/ras_umc.h
index 674501cac163..bd34d3580a0b 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.h
@@ -48,6 +48,11 @@
 #define UMC_INV_MEM_PFN  (0xFFFFFFFFFFFFFFFF)
 /* invalid node instance value */
 #define UMC_INV_AID_NODE 0xffff
+/* UMC_INV_HBM_STACK means the stack calc is unspported on this ASIC */
+#define UMC_INV_HBM_STACK U32_MAX
+/* Maximum HBM stack count across supported ASICs */
+#define UMC_HBM_STACK_MAX_NUM  12
+#define UMC_HBM_STACK_ERR_THRESHOLD 2
 
 /*
  * a flag to indicate v2 format channel index stored in eeprom
@@ -193,6 +198,9 @@ struct ras_umc {
 	u64 last_channel_bitmap;
 
 	u32 max_pages_per_row;
+	u32 hbm_stack_err_num[UMC_HBM_STACK_MAX_NUM];
+	u32 bad_hbm_stack;
+	u32 hbm_stack_err_max_num;
 };
 
 /*
-- 
2.43.0

