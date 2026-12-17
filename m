Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6307606A68F
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 15:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=q4XxsSAX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 56D3A10E9C8;
	Thu, 17 Dec 2026 15:49:20 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012028.outbound.protection.outlook.com [40.107.209.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 27D7210E9C8
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 15:49:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EZNQejA7KXUxeBWD4s9b48TAoEIjcbyFTyUndvNfnsKazf9hYcodM0OWR+HzyPIzcyWJam8oOP2lTOXmsmEbI8tGN3c5o5POgmHkXu6UzO1F2GAGwJgQg8Z9Neb7N7BUHVTvMbMKupPaRUAuD1w5d3ZmC/RiDW5IwSAwMJNmOUjPPRQo7r4kRc66v+SEZVG939XDZ+Rf72o++OrYAGUDnujgQvHpIKhFd1cTE5T0jhhH1LYwz33zxATvhf2cqCbHuiDBX0OYYwhpnPbGeE4SmenJCLYpH/FPd9wVCZimDxyzgZwfvm9CgUYTjAr/xaXPRDsTCa3xkEwpxCEwpQ30jQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LeShIDPTtkt2WXNM6i0JdZXrkRVAMiOPDVYw69RgP/A=;
 b=PlWy5xKoWSZYl3MdtMohCNKMDW+PrM8tHGMe9fH/NTlR6Qv3adFoRvnbjN9c5LW25todAJaFSe1JoZjpu02ZG1aQYBbPfuXIJcnssaY6a1OCEgrzdDSWg8dmsPmu3kv+u86e6t+GaUi4hfJmhwFZ/N+NJ2OENCCO6v87Y/oFSK8XOhdkIprsCWIubjVbGZ+y3eqOWq3AOeWZajg5IhZNj25bICJOsgMok+a+nr8d3q7KV3xOzdHXbelEf8fRq/WcLS7RI27QddwQ7FKJaiS7AmtH6yM7bUc1bZ+qjNqQdXgak1lqztZrZNRFrdTVLDBp5c8NWRwQDis5HotnjuuCyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LeShIDPTtkt2WXNM6i0JdZXrkRVAMiOPDVYw69RgP/A=;
 b=q4XxsSAXK7oiBb75422HgJhj2KiuyVXu1xoTmVvFew6CX1U7kKpfbEkixuvrnTQ4xpNvhPmW3wd7vjKJfNGyfC8J/ewYYnbCcvB12NKigU5msA2rIYuRwO018lu/soTiyPxqvLlhsr+s8skgztKJru1VEeOc/9lVEZOtR0gQpw0=
Received: from DM5PR07CA0028.namprd07.prod.outlook.com (2603:10b6:4:ad::26) by
 IA1PR12MB7592.namprd12.prod.outlook.com (2603:10b6:208:428::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.17; Thu, 17 Dec 2026 15:49:08 +0000
Received: from DS8PEPF000000E4.namprd05.prod.outlook.com
 (2603:10b6:4:ad:cafe::6a) by DM5PR07CA0028.outlook.office365.com
 (2603:10b6:4:ad::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 15:49:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS8PEPF000000E4.mail.protection.outlook.com (10.167.23.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 15:49:07 +0000
Received: from 0yonsun-linux-dev.amd.com (10.180.168.240) by
 satlexmb10.amd.com (10.181.42.219) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 17 Dec 2026 09:49:03 -0600
From: Yongqiang Sun <Yongqiang.Sun@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <shaoyun.liu@amd.com>, Yongqiang Sun <Yongqiang.Sun@amd.com>
Subject: [PATCH] drm/amdgpu: Print mes_dbgext at log level
Date: Thu, 17 Dec 2026 10:48:12 -0500
Message-ID: <20261217154812.905884-1-Yongqiang.Sun@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E4:EE_|IA1PR12MB7592:EE_
X-MS-Office365-Filtering-Correlation-Id: 5241e548-61b1-433a-51d2-08df5c55491c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|56012099006|11063799006|6133799003|3023799007|18002099003|261021121427099003|261026121527099003|261026140227099003|261022115727099003|261022105027099003|261009223027099003|261022075727099003|261021123027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 1HVh01mGkI/DekmAsXMlTvbqt38MnKOulu0AF8NDxeUK5naYMYodYnJNNhfXJ/gT9hi8SV/dnk0EQ7+2wTbshv7026kNe3HCuR/y3cJypTgOe+7jsUDTl2ajsF8GFf/hKsSLT0uUk9EDfGTmVQa/hFc+NCazKGcjFSSySMSurU7ZbfoKFcNoP7kFMsq9pQKlrRBn2XvZhTBc1EgUmSMhorGn2LRHvl2sGBs1+VFTess22Y+szuStBudnwWHcAH1QvRRo21ww8NRHckITe5dA5jST1T/tlbqIlkxMgmiBPtXZhlM0ojKhzbu+jj1usAi1p5TyZcSqiWqieWGWnjGNYpKTIxki2OZlfXqtZR7qvcq/lR1es+PYhURzQ8Af9DGN8y0k+WLbd9o94g7oo5juAtlEs71ZPNkvGO/+4VS53/uiAJRMnN58YQnJvz3aZdRVIieI1qwX4725WKyDN88F49dzDcPRPxZzrxD0xRwcSeg3TdCfFewf2EBHxllJ1ld/wJE7lsGExL9sww7eEbWEXrfPXk7qiobvImNgzGSnOQins07yxipdxrV5rfofai1xHvK2WFQmcG1bt5ilMl7x0J/m2Tq+kUeyKOzvKRnDT4UWsdWlz5ft0re2XxkwoWi1CDAnvphIFQqqJSZyMBCJTnQEtROkuBICmx5L7wz0zT5E1wK4ew91VFLjKzx3bFENw44E+8CKW246CZJFYGyG1g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(56012099006)(11063799006)(6133799003)(3023799007)(18002099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022115727099003)(261022105027099003)(261009223027099003)(261022075727099003)(261021123027099003)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: dLeWMj5eNnjAw8T4IPSQexzWQkU50UV75geiqku1je2u3qq8tA3Scdz57yFJse4mg6PYOM3h4ZSZbI3KwwsyfmYHSV5MbBjeibz2imHccZaw2mKVIVVLz76jV6e/GaWrbJkDMNbTJ/E41zQyZWfgMoTL8srsEjf7+T+yF7wzeFOS3o0kiIg2QkG+3kaYek56IICP0EYKMbSgRzjqFHotHflXr9Zny+wy4cI15WlBWyEObamY0gUESbXVX53JFRj/JKyYWKUYefW86RCJEEvMvvbG0f63zKhvUB89Q8jan5LyHKiVKNb6XOsPUD5EK4hkrNBGNvRfJC9n0fmsRayOGv2J6j8nWcGEaENdiH/IYZRMW8rHFQjRnPmUR+6BC/qWKrqpX7oak6Yys5Wd3AfUN18rSiQElV4J4LAwd4PfaMpzomfUlJxC1JhZm4fG/kWc
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 15:49:07.7532 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5241e548-61b1-433a-51d2-08df5c55491c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS8PEPF000000E4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7592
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MES firmware debug extension now sends a severity with each text
message. The driver printed every item at info, so firmware errors and
warnings looked the same as routine trace.

Byte 7 of the 8-byte log item header holds 0x80 | LOGLEVEL_* (0 emerg
through 7 debug). The driver prints each text item with dev_printk() at
that level, so dmesg shows the firmware severity.

Items whose level is at or above console_loglevel are dropped before
they are printed, so they never enter the kernel log buffer. This is the
same cutoff the console uses. With the default console_loglevel of 4,
only emerg through err are logged. Because the drop happens in the
driver, raising console_loglevel later does not bring back lines that
were already drained and dropped.

Items from firmware that predates byte 7 leave it clear. For those,
the driver falls back to the record type: ASSERT is printed as err, HALT
as crit, and other text as info. With the default console_loglevel,
those info lines are dropped.

Byte 7 is not covered by the item signature, so item validation is
unchanged. Update the item layout comment to describe byte 7 and what
the signature covers.

Requires the matching mes_aux firmware change that sets byte 7. Without
it, the fallback above applies to all items.

Signed-off-by: Yongqiang Sun <Yongqiang.Sun@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c | 79 ++++++++++++++++++-------
 1 file changed, 59 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
index 504cfa0229464..85030afde9ba8 100644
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
@@ -1390,8 +1390,13 @@ void amdgpu_mes_userq_queue_unmapped(struct amdgpu_device *adev)
  * relative to the zone start and wrap from buffer_size back to header_size.
  * Every log item begins with an 8-byte header: type, xor-signature, a 24-bit
  * big-endian length (total item size including the header, in bytes[2..4]),
- * then level, seq and a reserved byte.  Zone 0 carries human-readable text
- * (printed to dmesg); other zones carry binary event/interrupt/api records
+ * then call-stack depth, sequence, and a kernel log-level byte.  Byte 7 is
+ * 0x80 | LOGLEVEL_* (0 emerg ... 7 debug), the same value Linux dmesg uses.
+ * The driver prints the line at that level if it is more severe than
+ * console_loglevel (level < console_loglevel).  Older firmware leaves byte 7
+ * clear; those lines fall back to the record type.  The signature covers
+ * bytes 0 and 2..6 only, so byte 7 does not affect it.  Zone 0 carries
+ * human-readable text; other zones carry binary event/interrupt/api records
  * (types 0x93..0x95) that are not text and are skipped.
  *
  * The driver seeds only the total buffer size in the first dword; the firmware
@@ -1399,6 +1404,8 @@ void amdgpu_mes_userq_queue_unmapped(struct amdgpu_device *adev)
  */
 #define MES_DBGEXT_ITEM_HDR_SIZE	8
 #define MES_DBGEXT_MAX_ZONES		8
+/* Byte 7: 0x80 | LOGLEVEL_*.  Bits 2:0 are the dmesg level, untranslated. */
+#define MES_DBGEXT_KLOG_VALID		0x80
 
 /*
  * mes_aux option word (struct MesExtConfig) layout, which differs from the
@@ -1441,12 +1448,51 @@ static const char *mes_dbgext_pipe_name(u32 pipe)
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
 
+	/* Drop lines that would be suppressed at the current console_loglevel. */
+	if (level >= READ_ONCE(console_loglevel))
+		return;
+
+	n = strlen(text);
+
 	/* Normalize to exactly one trailing newline: the gfx11 firmware appends
 	 * one to the text, the gfx12/mes_aux firmware does not.
 	 */
@@ -1457,22 +1503,15 @@ static void mes_dbgext_print_item(struct amdgpu_device *adev, int xcc,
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
@@ -1517,7 +1556,7 @@ static void mes_dbgext_process_zone(struct amdgpu_device *adev, u8 *zbase,
 		type = hb[0];
 		len = ((u32)hb[2] << 16) | ((u32)hb[3] << 8) | hb[4];
 
-		/* sign = xor of all header bytes except the sign byte itself. */
+		/* sign = type ^ len ^ depth ^ seq.  Byte 7 (kernel log level) is not covered. */
 		if ((u8)(hb[0] ^ hb[2] ^ hb[3] ^ hb[4] ^ hb[5] ^ hb[6]) != hb[1] ||
 		    len <= MES_DBGEXT_ITEM_HDR_SIZE ||
 		    len > MES_DBGEXT_MAX_ITEM_SIZE ||
@@ -1543,7 +1582,7 @@ static void mes_dbgext_process_zone(struct amdgpu_device *adev, u8 *zbase,
 			mes_dbgext_buf_read(zbase, buffer_size, hdr_size, rptr,
 					    item, len);
 			item[len] = '\0';
-			mes_dbgext_print_item(adev, xcc, pipe, type,
+			mes_dbgext_print_item(adev, xcc, pipe, type, hb[7],
 				(char *)item + MES_DBGEXT_ITEM_HDR_SIZE);
 		}
 
-- 
2.43.0

