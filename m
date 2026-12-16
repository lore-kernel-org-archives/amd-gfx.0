Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B6E606A33B
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 16:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=z+NMukL0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3531710E9CA;
	Wed, 16 Dec 2026 16:04:01 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012032.outbound.protection.outlook.com [52.101.53.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E2BC9112A76
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 16:03:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=blwCiTq+o6IDPDwjRJHoHcZfRZk1wwuVq1cA2CxBMqjtfHaucQ1wG9YqWGX4dIQOhu343TQYbp+0I1RC42ba34udQmkvnsAm5/kn13EUVk+iuHTINSVSKA372Hfl2pCGqHDywxmY2uWv2tBBzwZQliyIcPXGRUX3kgD336DrOknneuUjWIaHo6yP+VcuXS1rQNY7k/r4zBMdoB9N3kbyFg/w2gIMY1gO76XS5W6upeIARTCH93yd1nYYWv8BnHAypbPrwH7hRs6Mp1qOVZyM3yR8WW/DARPywGqG+Kuz14yo+dQfQgGkWJNhXrCQht52Jha+cAD/py4QbAqUkbinXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fPXZmBp2oaadZIIbZTi44LK8FWcNxIVHSkpk9RP1Y9U=;
 b=nj+pZeJOZiKxUDBte0gptXXHnsVXvScpatU/sXqw1oV2BsmtMrmcuiXjYnLbCDoJQDGi9oEHSz/Wn/LthQrvmxNlHMKuGIqqfBnpC97N3+rEi5yP+v/wPvfoQjCO2s1pcV2oH6bYM/3+ZQDw/6dbktY015gOzuwHor7rRVTD689EfHIgcmd3tsExBvJRznS5LyNyBxRP1DbhaR3x5FjwoVQyTRTTaGKqP4Fex2o7kv2FkuGLvF4NXV62in9oos1JowwaHaQFB+VpzAh4bs6IaMLu3USmQgLkH5b0VKzGO+1ihyfk+oVUb+TX27q5CABBdxPqcfzp6jqJLxj+xjdlGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fPXZmBp2oaadZIIbZTi44LK8FWcNxIVHSkpk9RP1Y9U=;
 b=z+NMukL03DjZqR0r16zFQxaID0FaAlo3TflO8GPh+5EeI12NSHfYqZP4uSNuyUC2O71kqjjUFvlx+BtNYxbRXiVL31J1Noxi2/uTTC3IcRJFb6U+A/RrgNw4E91vqmz34OY7vwhcJrlCHS5HxYBPArWVd6t968wIzqosaL9xLtk=
Received: from DSSP220CA0008.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:3d3::19) by
 CY1PR12MB9604.namprd12.prod.outlook.com (2603:10b6:930:108::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Wed, 16 Dec
 2026 16:03:47 +0000
Received: from DM3PEPF000265BB.namprd04.prod.outlook.com
 (2603:10b6:8:3d3:cafe::43) by DSSP220CA0008.outlook.office365.com
 (2603:10b6:8:3d3::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 16:03:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DM3PEPF000265BB.mail.protection.outlook.com (10.167.23.248) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 16:03:46 +0000
Received: from 0yonsun-linux-dev.amd.com (10.180.168.240) by
 satlexmb10.amd.com (10.181.42.219) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 16 Dec 2026 10:03:46 -0600
From: Yongqiang Sun <Yongqiang.Sun@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Yongqiang Sun <Yongqiang.Sun@amd.com>
Subject: [PATCH] drm/amdgpu: Print mes_dbgext at firmware level
Date: Wed, 16 Dec 2026 11:03:09 -0500
Message-ID: <20261216160309.443768-1-Yongqiang.Sun@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265BB:EE_|CY1PR12MB9604:EE_
X-MS-Office365-Filtering-Correlation-Id: 9507d605-0f09-495f-06ba-08df5b8e2a92
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|18002099003|261021123027099003|10067099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261022115727099003|261102123227099003|261021121427099003|261028144727099003|261009223027099003|6133799003|56012099006|5023799004|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: G48AwNG5AaHAeKITeH1OlcZITLRVBVy3RIiKtZl/E6fXh4l0RyU/aRiApTpZduGi2SIFs/pY/ML7r0kbdtO8P8FbTflset0NXY9djDDyT0XvmK978b71duol/lvz/oYmPEo8P/fjTpjSQ4wcMhndh5Kfcq/sq1Io7QBCZnqs8gIqCWomoRyx83LlUp+lEw8UGq3ohJi2HabcyA1/vQpJ/t/Myyk46SDxpveb7DEBJwFeo/yYXMVO7eb7+BpO49EnTJWKVjYtYQcXcKtCNPbHzqKlOK6oThEKvxWbXmgH39yOuUGrqYSJjnwwccws0wig61jFQUcZi+kptlK8PwCPCYlUTYNqQAJlW8ZUx+T1GvzWOvxYXDqL5QzLR5sJKUNmurzjxJzNF00VkgnpNdqYm4YkaYkFB45v9hOZONh3dNuRgqAH9NoXG3z3/YiVOmQcmzJy17IKtHZHWXQyYYMmE7JrxbxXUjaMeaKuEv4Gf26XCpNqOp3G3kkqSa/g6W/EZTAnNXl1y7yliQnqctKe0BEIChkKUrbygAvd+KtPO1UkQnvdBA2GlM/CKvzSwHL1ryirzwaVEMZhTHq6NOmLEA+d/29xIYkKClcvds7xH+LXPkDZ6tYK5lbWyZynTQkzOrXCcm+Ft+/OHbKcbZOUPZw7iPwWx2HT8TqnQyb4UbfwHLxt7kQQuSSY5NTLdR905DdT4+Qh2UVq3EyWBhZ67g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(18002099003)(261021123027099003)(10067099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261022115727099003)(261102123227099003)(261021121427099003)(261028144727099003)(261009223027099003)(6133799003)(56012099006)(5023799004)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: EaGPsTWlbvzCeNT8xVVg2DlpUGdhKokmZkJ3MC8jooivhF6t71J0NUYMIWwk9I8rwoJRyU6+Ojex6tf+MfmhVA9fjTnirWtufPOqAuCw47gKuqvkpXc3fL6WZrK7pF+nJxu9v+2ljENYW4nTsBjcVXcgWDM9QCM/Bm0loTSYDYFOr9J+agsB0II5bXKQwnZDRlyaKM+e2SyliYtMfYKIKpA4WDpK4qrgbvK6Td+SHXuAHcQWD0Hn2wAAWo54+GnziSeo0TgDxf54pKz9OKeIpa50Yspj0KvQyKtBQFkENNyWO/62hpaOnASggMclZE0fZ2vN4y+b/rX1UxuxmMJcV/LbrywvR0DNnlmQ0D90ky7oGAjC7DGCDmPM+XxCGKcUhI92l4rupOhJsy6w9FS8HGSscWAIkFr1E/i/BbcEbe6Esm6I6NjDUYwqPb+KaofU
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:03:46.7024 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9507d605-0f09-495f-06ba-08df5b8e2a92
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265BB.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY1PR12MB9604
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MES firmware debug extension now sends a severity with each text
message. The driver printed every item at info, so firmware errors and
warnings looked the same as routine trace.

Byte 7 of the 8-byte log item header holds 0x80 | LOGLEVEL_* (0 emerg
through 7 debug). The driver passes that level to dev_printk_emit().

Add a driver-side threshold, amdgpu_mes_dbgext_loglevel, which defaults
to LOGLEVEL_ERR. Lines less severe than the threshold are dropped before
they reach dev_printk_emit(), so the default shows emerg through err.
The threshold is read and written through the debugfs file
amdgpu_mes_dbgext_loglevel. It accepts 0-7 or the names emerg, alert,
crit, err, warn (or warning), notice, info and debug. It resets to err
when the driver is reloaded. The firmware still writes every level into
the buffer, so raising the threshold shows lines that were already
logged.

Items from firmware that predates byte 7 leave it clear. For those,
the driver falls back to the record type: ASSERT is printed as err, HALT
as crit, and other text as info. With the default threshold those info
lines are hidden until the threshold is raised. Byte 7 is not covered
by the item signature, so item validation is unchanged.

Update the item layout comment to describe byte 7 and what the signature
covers. No new module parameter is added.

Requires the matching mes_aux firmware change that sets byte 7. Without
it, the fallback above applies to all items.

Signed-off-by: Yongqiang Sun <Yongqiang.Sun@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c | 173 +++++++++++++++++++++---
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h |   7 +
 2 files changed, 160 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
index 504cfa0229464..96dfdf41b664e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
@@ -22,6 +22,7 @@
  */
 
 #include <linux/firmware.h>
+#include <linux/kern_levels.h>
 #include <linux/kthread.h>
 #include <linux/pm_runtime.h>
 #include <linux/delay.h>
@@ -110,7 +111,6 @@ static inline u32 amdgpu_mes_get_hqd_mask(u32 num_pipe,
 
 static void amdgpu_mes_userq_notify_unmap_work_handler(struct work_struct *work);
 static void amdgpu_mes_dbgext_work_fn(struct work_struct *work);
-
 static int get_num_queues_per_xcp(struct amdgpu_device *adev, int num_xcps)
 {
 	int i, num_xcc = adev->gfx.xcc_mask ? NUM_XCC(adev->gfx.xcc_mask) : 1;
@@ -152,6 +152,7 @@ int amdgpu_mes_init(struct amdgpu_device *adev)
 	spin_lock_init(&adev->mes.dbgext_notify_lock);
 	/* stopping the debug extension cancels it, even if it never started */
 	INIT_WORK(&adev->mes.dbgext_work, amdgpu_mes_dbgext_work_fn);
+	adev->mes.dbgext_loglevel = LOGLEVEL_ERR;
 
 	for (i = 0; i < AMDGPU_MAX_MES_PIPES * num_xcc; i++)
 		spin_lock_init(&adev->mes.ring_lock[i]);
@@ -1390,8 +1391,13 @@ void amdgpu_mes_userq_queue_unmapped(struct amdgpu_device *adev)
  * relative to the zone start and wrap from buffer_size back to header_size.
  * Every log item begins with an 8-byte header: type, xor-signature, a 24-bit
  * big-endian length (total item size including the header, in bytes[2..4]),
- * then level, seq and a reserved byte.  Zone 0 carries human-readable text
- * (printed to dmesg); other zones carry binary event/interrupt/api records
+ * then call-stack depth, sequence, and a kernel log-level byte.  Byte 7 is
+ * 0x80 | LOGLEVEL_* (0 emerg ... 7 debug), the same value Linux dmesg uses.
+ * The driver prints the line at that level if it is at or above the
+ * dbgext_loglevel threshold (default err).  Older firmware leaves byte 7
+ * clear; those lines fall back to the record type.  The signature covers
+ * bytes 0 and 2..6 only, so byte 7 does not affect it.  Zone 0 carries
+ * human-readable text; other zones carry binary event/interrupt/api records
  * (types 0x93..0x95) that are not text and are skipped.
  *
  * The driver seeds only the total buffer size in the first dword; the firmware
@@ -1399,6 +1405,8 @@ void amdgpu_mes_userq_queue_unmapped(struct amdgpu_device *adev)
  */
 #define MES_DBGEXT_ITEM_HDR_SIZE	8
 #define MES_DBGEXT_MAX_ZONES		8
+/* Byte 7: 0x80 | LOGLEVEL_*.  Bits 2:0 are the dmesg level, untranslated. */
+#define MES_DBGEXT_KLOG_VALID		0x80
 
 /*
  * mes_aux option word (struct MesExtConfig) layout, which differs from the
@@ -1441,12 +1449,51 @@ static const char *mes_dbgext_pipe_name(u32 pipe)
 	return pipe == AMDGPU_MES_SCHED_PIPE ? "0" : "1";
 }
 
+/*
+ * Byte 7 is 0x80 | LOGLEVEL_*.  The low bits are the dmesg level and are
+ * printed as-is.  Images that predate that byte leave it clear; fall back
+ * to the record type so those lines stay visible.
+ */
+static int mes_dbgext_kern_level(u32 type, u8 level_byte)
+{
+	if (level_byte & MES_DBGEXT_KLOG_VALID)
+		return level_byte & LOGLEVEL_DEBUG;
+
+	switch (type) {
+	case MES_DBGEXT_MSG_ASSERT:
+		return LOGLEVEL_ERR;
+	case MES_DBGEXT_MSG_HALT:
+		return LOGLEVEL_CRIT;
+	default:
+		return LOGLEVEL_INFO;
+	}
+}
+
+/* KERN_* string for each LOGLEVEL_*, indexed by level (0 emerg ... 7 debug). */
+static const char * const mes_dbgext_kern_levels[] = {
+	[LOGLEVEL_EMERG]   = KERN_EMERG,
+	[LOGLEVEL_ALERT]   = KERN_ALERT,
+	[LOGLEVEL_CRIT]    = KERN_CRIT,
+	[LOGLEVEL_ERR]     = KERN_ERR,
+	[LOGLEVEL_WARNING] = KERN_WARNING,
+	[LOGLEVEL_NOTICE]  = KERN_NOTICE,
+	[LOGLEVEL_INFO]    = KERN_INFO,
+	[LOGLEVEL_DEBUG]   = KERN_DEBUG,
+};
+
 static void mes_dbgext_print_item(struct amdgpu_device *adev, int xcc,
-				  int pipe, u32 type, char *text)
+				  int pipe, u32 type, u8 level_byte, char *text)
 {
-	size_t n = strlen(text);
+	size_t n;
+	int level = mes_dbgext_kern_level(type, level_byte);
 	char pfx[12] = "";
 
+	/* Drop lines less severe than the runtime threshold (default err). */
+	if (level > READ_ONCE(adev->mes.dbgext_loglevel))
+		return;
+
+	n = strlen(text);
+
 	/* Normalize to exactly one trailing newline: the gfx11 firmware appends
 	 * one to the text, the gfx12/mes_aux firmware does not.
 	 */
@@ -1457,22 +1504,15 @@ static void mes_dbgext_print_item(struct amdgpu_device *adev, int xcc,
 	 * one region is being logged, so single-region output is unchanged.
 	 */
 	if (adev->mes.dbgext_num_pipes > 1)
-		snprintf(pfx, sizeof(pfx), "(%d,%s)", xcc,
+		snprintf(pfx, sizeof(pfx), "(%d,%s) ", xcc,
 			 mes_dbgext_pipe_name(pipe));
 	else if (adev->mes.dbgext_num_xcc > 1)
-		snprintf(pfx, sizeof(pfx), "(%d)", xcc);
+		snprintf(pfx, sizeof(pfx), "(%d) ", xcc);
 
-	switch (type) {
-	case MES_DBGEXT_MSG_ASSERT:
-		dev_err(adev->dev, "[mes_dbgext] %s ASSERT %s\n", pfx, text);
-		break;
-	case MES_DBGEXT_MSG:
-		dev_info(adev->dev, "[mes_dbgext] %s %s\n", pfx, text);
-		break;
-	default:
-		dev_warn(adev->dev, "[mes_dbgext] %s %s\n", pfx, text);
-		break;
-	}
+	/* Unlike dev_printk_emit(), dev_printk() adds the "amdgpu <bdf>:" prefix. */
+	dev_printk(mes_dbgext_kern_levels[level], adev->dev,
+		   "[mes_dbgext] %s%s%s\n", pfx,
+		   type == MES_DBGEXT_MSG_ASSERT ? "ASSERT " : "", text);
 }
 
 /*
@@ -1517,7 +1557,7 @@ static void mes_dbgext_process_zone(struct amdgpu_device *adev, u8 *zbase,
 		type = hb[0];
 		len = ((u32)hb[2] << 16) | ((u32)hb[3] << 8) | hb[4];
 
-		/* sign = xor of all header bytes except the sign byte itself. */
+		/* sign = type ^ len ^ depth ^ seq.  Byte 7 (kernel log level) is not covered. */
 		if ((u8)(hb[0] ^ hb[2] ^ hb[3] ^ hb[4] ^ hb[5] ^ hb[6]) != hb[1] ||
 		    len <= MES_DBGEXT_ITEM_HDR_SIZE ||
 		    len > MES_DBGEXT_MAX_ITEM_SIZE ||
@@ -1543,7 +1583,7 @@ static void mes_dbgext_process_zone(struct amdgpu_device *adev, u8 *zbase,
 			mes_dbgext_buf_read(zbase, buffer_size, hdr_size, rptr,
 					    item, len);
 			item[len] = '\0';
-			mes_dbgext_print_item(adev, xcc, pipe, type,
+			mes_dbgext_print_item(adev, xcc, pipe, type, hb[7],
 				(char *)item + MES_DBGEXT_ITEM_HDR_SIZE);
 		}
 
@@ -2278,6 +2318,97 @@ static const struct file_operations amdgpu_debugfs_mes_dbgext_fops = {
 	.release = single_release,
 };
 
+/*
+ * Runtime print threshold for mes_dbgext text.
+ *
+ *   cat  <debugfs>/amdgpu_mes_dbgext_loglevel      -> current level
+ *   echo err   > <debugfs>/amdgpu_mes_dbgext_loglevel
+ *   echo 7     > <debugfs>/amdgpu_mes_dbgext_loglevel
+ *
+ * Only lines at this level or more severe are printed.  The default is err (3),
+ * so emerg, alert, crit and err are shown.  Accepts 0-7 or one of the names
+ * below.  This filters the driver's output only; the firmware still logs
+ * every level.  A new value applies to lines drained after the write.  Lines
+ * already drained below the old threshold were dropped and are not replayed,
+ * including any logged before debugfs exists when mes_dbgext starts at boot.
+ */
+static const char * const mes_dbgext_loglevel_names[] = {
+	[LOGLEVEL_EMERG]   = "emerg",
+	[LOGLEVEL_ALERT]   = "alert",
+	[LOGLEVEL_CRIT]    = "crit",
+	[LOGLEVEL_ERR]     = "err",
+	[LOGLEVEL_WARNING] = "warn",
+	[LOGLEVEL_NOTICE]  = "notice",
+	[LOGLEVEL_INFO]    = "info",
+	[LOGLEVEL_DEBUG]   = "debug",
+};
+
+static int amdgpu_debugfs_mes_dbgext_loglevel_show(struct seq_file *m,
+						   void *unused)
+{
+	struct amdgpu_device *adev = m->private;
+	u32 level = READ_ONCE(adev->mes.dbgext_loglevel);
+
+	seq_printf(m, "%u (%s)\n", level, mes_dbgext_loglevel_names[level]);
+
+	return 0;
+}
+
+static int amdgpu_debugfs_mes_dbgext_loglevel_open(struct inode *inode,
+						   struct file *file)
+{
+	return single_open(file, amdgpu_debugfs_mes_dbgext_loglevel_show,
+			   inode->i_private);
+}
+
+static ssize_t amdgpu_debugfs_mes_dbgext_loglevel_write(struct file *file,
+							const char __user *ubuf,
+							size_t count,
+							loff_t *ppos)
+{
+	struct amdgpu_device *adev =
+		((struct seq_file *)file->private_data)->private;
+	char buf[16];
+	char *s;
+	u32 level;
+	int r;
+
+	if (!count || count >= sizeof(buf))
+		return -EINVAL;
+	if (copy_from_user(buf, ubuf, count))
+		return -EFAULT;
+	buf[count] = '\0';
+
+	/* strim() returns the string past any leading whitespace. */
+	s = strim(buf);
+
+	r = kstrtouint(s, 0, &level);
+	if (r) {
+		/* dmesg spells the level "warn"; accept the kernel name too. */
+		if (!strcmp(s, "warning"))
+			s = "warn";
+		r = sysfs_match_string(mes_dbgext_loglevel_names, s);
+		if (r < 0)
+			return -EINVAL;
+		level = r;
+	}
+	if (level > LOGLEVEL_DEBUG)
+		return -EINVAL;
+
+	WRITE_ONCE(adev->mes.dbgext_loglevel, level);
+
+	return count;
+}
+
+static const struct file_operations amdgpu_debugfs_mes_dbgext_loglevel_fops = {
+	.owner = THIS_MODULE,
+	.open = amdgpu_debugfs_mes_dbgext_loglevel_open,
+	.read = seq_read,
+	.write = amdgpu_debugfs_mes_dbgext_loglevel_write,
+	.llseek = seq_lseek,
+	.release = single_release,
+};
+
 #endif
 
 void amdgpu_debugfs_mes_init(struct amdgpu_device *adev)
@@ -2295,5 +2426,7 @@ void amdgpu_debugfs_mes_init(struct amdgpu_device *adev)
 
 	debugfs_create_file("amdgpu_mes_dbgext", 0644, root,
 			    adev, &amdgpu_debugfs_mes_dbgext_fops);
+	debugfs_create_file("amdgpu_mes_dbgext_loglevel", 0644, root,
+			    adev, &amdgpu_debugfs_mes_dbgext_loglevel_fops);
 #endif
 }
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
index b29633ede051b..fccb305f12999 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
@@ -192,6 +192,13 @@ struct amdgpu_mes {
 	/* runtime-requested size (KB); 0 = follow module param */
 	uint32_t			dbgext_runtime_kb;
 
+	/*
+	 * Highest LOGLEVEL_* (numerically) that mes_dbgext text is printed
+	 * at.  Lines less severe than this are dropped.  Defaults to
+	 * LOGLEVEL_ERR; set through debugfs amdgpu_mes_dbgext_loglevel.
+	 */
+	uint32_t			dbgext_loglevel;
+
 	/* ip specific functions */
 	const struct amdgpu_mes_funcs   *funcs;
 
-- 
2.43.0

