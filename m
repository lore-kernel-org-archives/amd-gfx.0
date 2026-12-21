Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9D81606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CXbL+qfi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4194A10E39C;
	Mon, 21 Dec 2026 06:49:03 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013033.outbound.protection.outlook.com
 [40.93.201.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F04510E389
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:48:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lWqSXz5FtizmjWT+502zHe0vg0Nj/GX27KGN8Kgq2ykEGs9n84db/8sEv6HaaHX7pbNqGY4biXwsiDzKvBn2/EeQFpcbwCjFfkTINllvoN3XesVc8vneD6eu4x3/H4rylO6aMAW40mX1nzLEftzoj0kZUC8z74aEUFM8TRu7fdBVaF0dRBqHmCCV5KvOSVraV1BsSApBSCaS445ivp/ru4X7O0S4CG4hKmMbtQuV18XU4q8IkN+l8nKOg+ALocsefn9qfKzx6tA1q/R6tOzFwN/10ePbSDk9oCz0umzwFxVDquWFPy3/ImNN2nB12t8RQmIeFhSYXhr755ExmtIkXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lca7XDwrMPPimkHp38Gaf6+PumiARatxdGfdDQ8hTEA=;
 b=wWLskAUvxnBWpeNRDx+6oCfWGVSu4Shm9V71P6yZmvbA1HuMQAkU4bD4i5clpYp/Y3htRzfUscO62zNS3AKYxrsjSsZbx7QmHmTSq4PJeJRe9HnM75if+eHHr5m2M11WbPt5R5zAovLgoJxWGbu9ygPQ/UK83wkaAZstL518j7CtZHx26t+GgIgA1BAmOEkEAqhybAqrWyzCYuI4J2BftaMUhLcNRtRJUWEhbFZJrpu0n/FhP/c/s8AhRHtsv76mk6AW8JVmEhwZlbKcZYrxJr57B+BcWLVRiUrHbGML9a6m8uIfhRnvLia13wVf5j2NyvbEv9EnTroZAe+5YRrn7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lca7XDwrMPPimkHp38Gaf6+PumiARatxdGfdDQ8hTEA=;
 b=CXbL+qfisDXH/pdya6611HpJz3CgmzLk/eJ8g7csVAMW+/k84B32c9vgqrq+PyNHvYCGgfoW/o3hBHlPxePoBOommfFYwygc359svvuG/cUwyL7/Ax9wYbRAy3jG/kEKxV2T1VB3g9BfOldy6wGvZvtWCjU6L52gkcjR0n2fDns=
Received: from DS7PR05CA0089.namprd05.prod.outlook.com (2603:10b6:8:56::6) by
 DS2PR12MB432622.namprd12.prod.outlook.com (2603:10b6:8:70b::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 06:48:52 +0000
Received: from DS2PEPF00007106.namprd05.prod.outlook.com
 (2603:10b6:8:56:cafe::ae) by DS7PR05CA0089.outlook.office365.com
 (2603:10b6:8:56::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Mon, 21
 Dec 2026 06:48:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00007106.mail.protection.outlook.com (10.167.23.69) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:48:52 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:48:49 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>, Tao Zhou <tao.zhou1@amd.com>
Subject: [PATCH 03/30] drm/amd/ras: add eeprom ras table format v5 support
Date: Mon, 21 Dec 2026 14:47:35 +0800
Message-ID: <20261221064803.1501415-3-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00007106:EE_|DS2PR12MB432622:EE_
X-MS-Office365-Filtering-Correlation-Id: cfa4a4bd-3ebd-405e-6652-08df5f2e797c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|10067099003|3023799007|6133799003|261028144727099003|261026140227099003|261026121527099003|261026130827099003|261026135527099003|261022115727099003|261022105027099003|261022075727099003|261022113327099003|261021135927099003|261009223027099003|261021133027099003|261021130227099003|261021121427099003|261021123027099003|261102123227099003|56012099006|11063799006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: PgmE+y0kNrezgktQ7zLjNEbxtkejvXHUB7mg10DZylIFeqSP91qYEfNJhn9euxO6onsYgPLDs+9oe9/343/RIigtjJVkq09uwS6JLZdSMTHdAC8bDDwKs8qX9w/RsyB7BK8JnJu3SaMDWpCUOHYyhSK9KrnbZxpm4d1vCLdggjY3weQXwpzL2OWlMcwX20fopOoCc+B89TpFZKwyu4/9/jSLFXhd4hnI8SBxAa+Yx4DnDNQeIL0NL9Jdyy6ANGlzDJ3YfRmALiul3d669w08ED+bkDMYiZ8LsQnm1gB7/sNBt7P00OYa2sj9/C9dg/654pv2qEtpY5K4mcw7rMgTxPHKvmHo0PQX/BtgAfWuPvP9i1N8ypIApVWNf2Bh1G++x1zFd5cj2bVzJW0btlz7ZRzBrQn7IrefIpimRczBoaV03Mwm/fAVBq0obuTpKz6QH+v/5nA96DUc++wMG+eAupntGR5oMDmQ3OpSiPKIh/cEEKFjSnkh7qkriaZurkMi2fhUFfSrA6NJKs6ZiIo+8R/hDh73/CjoJEn3d4/wxz+m9iRCBpF9nRO1Y7l3RlXX51OuINF7Ctvmcr6H44KYP3gbH6UatPVCfgPxOCOJFA/Ps1pf6wH0jf+4fNCaU4v2QT6Is05vtB29uY/gSpnZJvLt34K0aBnGoJ03KTLwtMw6PyMCApcppBnQBSKa0eEy0NH/rMThC4atYzzsCY9yOQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(10067099003)(3023799007)(6133799003)(261028144727099003)(261026140227099003)(261026121527099003)(261026130827099003)(261026135527099003)(261022115727099003)(261022105027099003)(261022075727099003)(261022113327099003)(261021135927099003)(261009223027099003)(261021133027099003)(261021130227099003)(261021121427099003)(261021123027099003)(261102123227099003)(56012099006)(11063799006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: lGSIIBRAQRcAU75VcunksUMJu9qY6ZxjaWyacLcNHEqDS5qPl857vyJjRln2yo032yx24kJN1zjCJ78MjT5J8Za9zSMpbdSKzeZ/LdthKXgFzkg1fVMrEgz6zZTc+iDk1u2j3roiD+R27jb2+T+f4BKTYW3HEIBKgQM6w19fYEm8Mx2aZ90SI3GFepR57CebZQL9715iQtPIB58WGtenVo7yLcZpdPwwDfkIvrG32LBI6R6DV9AtScvCok9GyPYiiapa3qLbF1OPW9vTK6yBXr6QrOz7SQD26HgeW1FERekEQrQmLR06PAE3gvqRzAzMOBX8ytm7Yy1NAGiZ5i+b/Fa092MALxvE1Svx/d1HZm45NYN0Xl4VNSxUskFmzl8YWgcVDXcH2ej2DJUSQqLpgL8gHDgS5QDAzjCuJ17FaS3GTBiN0n+TWQQFfo50V8R7
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:48:52.0385 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cfa4a4bd-3ebd-405e-6652-08df5f2e797c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007106.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB432622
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

Add eeprom ras table format v5 support for A + A.

v2:
  Add mutex lock for helpers.

Signed-off-by: YiPeng Chai <YiPeng.Chai@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/Makefile    |   1 +
 drivers/gpu/drm/amd/ras/core/eeprom.c    |   3 +
 drivers/gpu/drm/amd/ras/core/eeprom_v5.c | 757 +++++++++++++++++++++++
 drivers/gpu/drm/amd/ras/core/eeprom_v5.h | 127 ++++
 4 files changed, 888 insertions(+)
 create mode 100644 drivers/gpu/drm/amd/ras/core/eeprom_v5.c
 create mode 100644 drivers/gpu/drm/amd/ras/core/eeprom_v5.h

diff --git a/drivers/gpu/drm/amd/ras/core/Makefile b/drivers/gpu/drm/amd/ras/core/Makefile
index 3142d5aadb46..4ecde525cc90 100644
--- a/drivers/gpu/drm/amd/ras/core/Makefile
+++ b/drivers/gpu/drm/amd/ras/core/Makefile
@@ -29,6 +29,7 @@ RAS_CORE_FILES = core.o \
 			ras_eeprom_mgr.o \
 			eeprom.o \
 			eeprom_v3.o \
+			eeprom_v5.o \
 			ras_umc.o \
 			ras_umc_v12_0.o \
 			ras_umc_v13_0.o \
diff --git a/drivers/gpu/drm/amd/ras/core/eeprom.c b/drivers/gpu/drm/amd/ras/core/eeprom.c
index c10ca4b14d60..cb8bd68094b7 100644
--- a/drivers/gpu/drm/amd/ras/core/eeprom.c
+++ b/drivers/gpu/drm/amd/ras/core/eeprom.c
@@ -24,6 +24,7 @@
 
 #include "eeprom.h"
 #include "eeprom_v3.h"
+#include "eeprom_v5.h"
 #include "ras.h"
 
 /* Number of bytes used to address a byte within the EEPROM device. */
@@ -39,6 +40,8 @@ static const struct ras_eeprom_ip_func *ras_eeprom_get_ip_func(
 	case IP_VERSION(13, 0, 14):
 	case IP_VERSION(13, 0, 12):
 		return &ras_drv_eeprom_ops_v3;
+	case IP_VERSION(15, 0, 8):
+		return &ras_drv_eeprom_ops_v5;
 	default:
 		RAS_DEV_ERR(ras_core->dev,
 			"EEPROM ip version(0x%x) is not supported!\n", ip_version);
diff --git a/drivers/gpu/drm/amd/ras/core/eeprom_v5.c b/drivers/gpu/drm/amd/ras/core/eeprom_v5.c
new file mode 100644
index 000000000000..9b1795b61cff
--- /dev/null
+++ b/drivers/gpu/drm/amd/ras/core/eeprom_v5.c
@@ -0,0 +1,757 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2025 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+
+#include "eeprom.h"
+#include "eeprom_v5.h"
+#include "ras.h"
+
+/*
+ * EEPROM Table structure v5
+ * --------------------------------- 0x00000
+ * |                               |
+ * |      RAS TABLE HEADER         |
+ * |      (Size 0x40 Bytes)        |
+ * |                               |
+ * --------------------------------- 0x00040
+ * |                               |
+ * |      RAS STATUS BANK A        |
+ * |     (Size 0x60 Bytes)         |
+ * |                               |
+ * --------------------------------- 0x000A0
+ * |                               |
+ * |     RAS STATUS BANK B         |
+ * |     (Size 0x60 Bytes )        |
+ * |                               |
+ * --------------------------------- 0x00100
+ * |                               |
+ * |     BAD PAGE RECORD AREA      |
+ * |     (Max 4096 records)        |
+ * |                               |
+ * |                               |
+ * ---------------------------------
+ */
+#define RAS_TABLE_V5_HDR_SIZE            0x40
+#define RAS_TABLE_V5_STATUS_SIZE         0x60
+#define RAS_TABLE_V5_BAD_PAGE_RECORD_SIZE \
+		sizeof(struct ras_eeprom_v5_bad_page_record)
+#define RAS_TABLE_V5_MAX_RECORD_NUM       4096
+
+#define RAS_TABLE_V5_START           0
+#define RAS_TABLE_V5_HDR_START       RAS_TABLE_V5_START
+#define RAS_TABLE_V5_STATUS_A_START  \
+	(RAS_TABLE_V5_HDR_START + RAS_TABLE_V5_HDR_SIZE)
+#define RAS_TABLE_V5_STATUS_B_START  \
+	(RAS_TABLE_V5_STATUS_A_START + RAS_TABLE_V5_STATUS_SIZE)
+#define RAS_TABLE_V5_RECORD_START    \
+	(RAS_TABLE_V5_STATUS_B_START + RAS_TABLE_V5_STATUS_SIZE)
+
+#define RAS_TABLE_V5_MAJOR_VER  5
+
+static struct ras_eeprom_v5_ctx *ras_eeprom_v5_get_ctx(
+		struct ras_core_context *ras_core)
+{
+	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
+
+	if (!control)
+		return NULL;
+
+	return (struct ras_eeprom_v5_ctx *)control->eeprom_ip_ctx;
+}
+
+static void ras_eeprom_v5_add_checksum(void *data, u32 data_sz)
+{
+	u8 *buf = data;
+	u8 csum = 0;
+	u32 i;
+
+	for (i = 1; i < data_sz; i++)
+		csum += buf[i];
+
+	buf[0] = csum;
+}
+
+static bool ras_eeprom_v5_verify_checksum(void *data, u32 data_sz)
+{
+	u8 *buf = data;
+	u8 csum = 0;
+	u32 i;
+
+	for (i = 1; i < data_sz; i++)
+		csum += buf[i];
+
+	return buf[0] == csum;
+}
+
+static int ras_eeprom_v5_read_table_header(struct ras_core_context *ras_core,
+		struct ras_eeprom_v5_table_header *hdr)
+{
+	return ras_eeprom_xfer_read(ras_core, RAS_TABLE_V5_HDR_START,
+			hdr, sizeof(*hdr));
+}
+
+static int ras_eeprom_v5_write_table_header(struct ras_core_context *ras_core,
+		struct ras_eeprom_v5_table_header *hdr)
+{
+	ras_eeprom_v5_add_checksum(hdr, sizeof(*hdr));
+
+	return ras_eeprom_xfer_write(ras_core, RAS_TABLE_V5_HDR_START,
+			hdr, sizeof(*hdr));
+}
+
+static int ras_eeprom_v5_reset_table_header(struct ras_core_context *ras_core,
+		struct ras_eeprom_v5_hdr *hdr)
+{
+	memset(hdr, 0, sizeof(*hdr));
+
+	hdr->hdr.major_ver = RAS_TABLE_V5_MAJOR_VER;
+	hdr->hdr.minor_ver = 0;
+	/* only the used struct size is written; see the header's comment */
+	hdr->hdr.size = sizeof(hdr->hdr);
+	hdr->hdr.bad_page_table.addr = RAS_TABLE_V5_RECORD_START;
+
+	return ras_eeprom_v5_write_table_header(ras_core, &hdr->hdr);
+}
+
+static int ras_eeprom_v5_read_status_bank_a(struct ras_core_context *ras_core,
+		struct ras_eeprom_v5_status_bank *bank)
+{
+	return ras_eeprom_xfer_read(ras_core, RAS_TABLE_V5_STATUS_A_START,
+			bank, sizeof(*bank));
+}
+
+static int ras_eeprom_v5_write_status_bank_a(struct ras_core_context *ras_core,
+		struct ras_eeprom_v5_status_bank *bank)
+{
+	ras_eeprom_v5_add_checksum(bank, sizeof(*bank));
+
+	return ras_eeprom_xfer_write(ras_core, RAS_TABLE_V5_STATUS_A_START,
+			bank, sizeof(*bank));
+}
+
+static int ras_eeprom_v5_read_status_bank_b(struct ras_core_context *ras_core,
+		struct ras_eeprom_v5_status_bank *bank)
+{
+	return ras_eeprom_xfer_read(ras_core, RAS_TABLE_V5_STATUS_B_START,
+			bank, sizeof(*bank));
+}
+
+static int ras_eeprom_v5_write_status_bank_b(struct ras_core_context *ras_core,
+		struct ras_eeprom_v5_status_bank *bank)
+{
+	ras_eeprom_v5_add_checksum(bank, sizeof(*bank));
+
+	return ras_eeprom_xfer_write(ras_core, RAS_TABLE_V5_STATUS_B_START,
+			bank, sizeof(*bank));
+}
+
+static bool bank_a_is_newer(struct ras_eeprom_v5_status_bank *a,
+	struct ras_eeprom_v5_status_bank *b)
+{
+	return (u16)(a->seqno - b->seqno) < S16_MAX;
+}
+
+/*
+ * The status block is stored redundantly at two EEPROM locations (A/B),
+ * so that a power loss while writing one copy cannot corrupt both. Of
+ * the two copies with a valid checksum, the one with the higher
+ * sequence number (mod 65536) is the most recent and authoritative one.
+ */
+static int ras_eeprom_v5_read_status_bank(struct ras_core_context *ras_core,
+		struct ras_eeprom_v5_status_bank *bank)
+{
+	struct ras_eeprom_v5_status_bank bank_a = {0};
+	struct ras_eeprom_v5_status_bank bank_b = {0};
+	bool ok_a, ok_b;
+	int ret_a, ret_b;
+
+	ret_a = ras_eeprom_v5_read_status_bank_a(ras_core, &bank_a);
+	ok_a = !ret_a && ras_eeprom_v5_verify_checksum(&bank_a, sizeof(bank_a));
+
+	ret_b = ras_eeprom_v5_read_status_bank_b(ras_core, &bank_b);
+	ok_b = !ret_b && ras_eeprom_v5_verify_checksum(&bank_b, sizeof(bank_b));
+
+	if (!ok_a && !ok_b)
+		return ret_a ? ret_a : (ret_b ? ret_b : -EINVAL);
+
+	if (ok_a && (!ok_b || bank_a_is_newer(&bank_a, &bank_b)))
+		memcpy(bank, &bank_a, sizeof(*bank));
+	else
+		memcpy(bank, &bank_b, sizeof(*bank));
+
+	return 0;
+}
+
+static int ras_eeprom_v5_update_table_status(struct ras_core_context *ras_core,
+		struct ras_eeprom_v5_bank_state *tbl_sts)
+{
+	struct ras_eeprom_v5_status_bank bank_a = {0};
+	struct ras_eeprom_v5_status_bank bank_b = {0};
+	bool ok_a, ok_b;
+	int ret;
+
+	ret = ras_eeprom_v5_read_status_bank_a(ras_core, &bank_a);
+	ok_a = !ret && ras_eeprom_v5_verify_checksum(&bank_a, sizeof(bank_a));
+
+	ret = ras_eeprom_v5_read_status_bank_b(ras_core, &bank_b);
+	ok_b = !ret && ras_eeprom_v5_verify_checksum(&bank_b, sizeof(bank_b));
+
+	if (!ok_a && !ok_b) {
+		RAS_DEV_ERR(ras_core->dev, "Invalid RAS EEPROM Status Banks\n");
+		return -EIO;
+	}
+
+	if (ok_a && (!ok_b || bank_a_is_newer(&bank_a, &bank_b))) {
+		tbl_sts->bank.seqno = bank_a.seqno + 1;
+		ret = ras_eeprom_v5_write_status_bank_b(ras_core, &tbl_sts->bank);
+	} else {
+		tbl_sts->bank.seqno = bank_b.seqno + 1;
+		ret = ras_eeprom_v5_write_status_bank_a(ras_core, &tbl_sts->bank);
+	}
+
+	if (ret) {
+		RAS_DEV_ERR(ras_core->dev,
+			"Failed to write ras status bank! ret:%d\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static int ras_eeprom_v5_reset_ras_status_bank(struct ras_core_context *ras_core,
+		struct ras_eeprom_v5_bank_state *tbl_sts)
+{
+	int ret;
+
+	memset(&tbl_sts->bank, 0, sizeof(tbl_sts->bank));
+	tbl_sts->bank.health_status = RAS_TABLE_HEALTH_OK;
+	tbl_sts->dirty_region = 0;
+
+	tbl_sts->bank.seqno = 0;
+	ret = ras_eeprom_v5_write_status_bank_a(ras_core, &tbl_sts->bank);
+	if (ret) {
+		RAS_DEV_ERR(ras_core->dev,
+			"Failed to reset RAS table status A, ret:%d\n", ret);
+		return ret;
+	}
+
+	tbl_sts->bank.seqno = 1;
+	ret = ras_eeprom_v5_write_status_bank_b(ras_core, &tbl_sts->bank);
+	if (ret) {
+		RAS_DEV_ERR(ras_core->dev,
+			"Failed to reset RAS table status B, ret:%d\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static int ras_eeprom_v5_read_record(struct ras_core_context *ras_core,
+		u32 idx, struct ras_eeprom_v5_bad_page_record *record)
+{
+	int ret;
+
+	ret = ras_eeprom_xfer_read(ras_core,
+			RAS_TABLE_V5_RECORD_START +
+			idx * RAS_TABLE_V5_BAD_PAGE_RECORD_SIZE,
+			record, sizeof(*record));
+	if (ret)
+		return ret;
+
+	if (!ras_eeprom_v5_verify_checksum(record, sizeof(*record))) {
+		RAS_DEV_ERR(ras_core->dev,
+			"Bad checksum for RAS bad page record[%u]\n", idx);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static int ras_eeprom_v5_write_record(struct ras_core_context *ras_core,
+		u32 idx, struct ras_eeprom_v5_bad_page_record *record)
+{
+	ras_eeprom_v5_add_checksum(record, sizeof(*record));
+
+	return ras_eeprom_xfer_write(ras_core,
+			RAS_TABLE_V5_RECORD_START +
+			idx * RAS_TABLE_V5_BAD_PAGE_RECORD_SIZE,
+			record, sizeof(*record));
+}
+
+static int ras_eeprom_v5_read_records(struct ras_core_context *ras_core,
+		u32 start, struct eeprom_umc_record *records,
+		u32 nr_records, u32 *real_count)
+{
+	struct ras_eeprom_v5_ctx *ctx = ras_eeprom_v5_get_ctx(ras_core);
+	struct ras_eeprom_v5_record_ctx *tbl;
+	struct ras_eeprom_v5_bad_page_record ep_rec;
+	struct ras_bank_ecc bank;
+	u32 idx, count;
+	int ret;
+
+	if (!ctx)
+		return -EINVAL;
+
+	tbl = &ctx->record_tbl;
+	*real_count = 0;
+
+	if (!tbl->record_count || start >= tbl->record_count)
+		return 0;
+
+	for (idx = start, count = 0;
+	     idx < tbl->record_count && count < nr_records;
+	     idx++, count++) {
+		memset(&ep_rec, 0, sizeof(ep_rec));
+		ret = ras_eeprom_v5_read_record(ras_core, idx, &ep_rec);
+		if (ret)
+			return ret;
+
+		memset(&bank, 0, sizeof(bank));
+		bank.timestamp = ep_rec.timestamp;
+		bank.status = 0;
+		bank.ipid = ep_rec.ipid;
+		bank.addr = ep_rec.addr;
+		bank.nps = ras_core_get_curr_nps_mode(ras_core);
+		ret = ras_umc_bank_to_umc_record(ras_core, &bank, &records[count]);
+		if (ret)
+			return ret;
+	}
+
+	*real_count = count;
+
+	return 0;
+}
+
+static void ras_eeprom_v5_mark_dirty(struct ras_core_context *ras_core,
+			u32 region)
+{
+	struct ras_eeprom_v5_ctx *ctx = ras_eeprom_v5_get_ctx(ras_core);
+
+	ctx->tbl_sts.dirty_region |= region;
+}
+
+static int ras_eeprom_v5_write_records(struct ras_core_context *ras_core,
+		struct eeprom_umc_record *records, u32 nr_records)
+{
+	struct ras_eeprom_v5_ctx *ctx = ras_eeprom_v5_get_ctx(ras_core);
+	struct ras_eeprom_v5_record_ctx *tbl;
+	struct ras_eeprom_v5_bad_page_record ep_rec;
+	u32 idx, i;
+	int ret;
+
+	if (!ctx)
+		return -EINVAL;
+
+	tbl = &ctx->record_tbl;
+	if ((nr_records + tbl->record_count) > tbl->max_record_count) {
+		RAS_DEV_ERR(ras_core->dev,
+			"EEPROM does not have enough space to append %u records! limit:%u\n",
+			nr_records, tbl->max_record_count);
+		return -ENOSPC;
+	}
+
+	idx = tbl->record_count;
+	for (i = 0; i < nr_records && idx < tbl->max_record_count; i++, idx++) {
+		memset(&ep_rec, 0, sizeof(ep_rec));
+		ep_rec.timestamp = records[i].ts;
+		ep_rec.ipid = records[i].ipid;
+		ep_rec.addr = records[i].address;
+
+		ret = ras_eeprom_v5_write_record(ras_core, idx, &ep_rec);
+		if (ret)
+			return ret;
+	}
+
+	tbl->record_count = idx;
+
+	ras_eeprom_v5_mark_dirty(ras_core, RAS_EEPROM_REGION_RECORD);
+	return 0;
+}
+
+/*
+ * Refresh the GPU health status (RMA / bad-page-threshold-exceeded) and,
+ * if anything changed, flush the status block to the EEPROM.
+ * Caller must hold ctx->ras_tbl_mutex.
+ */
+static int ras_eeprom_v5_flush_status(struct ras_core_context *ras_core)
+{
+	struct ras_eeprom_v5_ctx *ctx = ras_eeprom_v5_get_ctx(ras_core);
+	struct ras_eeprom_v5_bank_state *tbl_sts;
+	struct ras_eeprom_v5_record_ctx *record_tbl;
+	int ret;
+
+	if (!ctx)
+		return -EINVAL;
+
+	tbl_sts = &ctx->tbl_sts;
+	record_tbl = &ctx->record_tbl;
+
+	if (ras_core_gpu_is_rma(ras_core) &&
+	    tbl_sts->bank.health_status != RAS_TABLE_HEALTH_RMA) {
+		tbl_sts->bank.health_status = RAS_TABLE_HEALTH_RMA;
+		ras_eeprom_v5_mark_dirty(ras_core, RAS_EEPROM_REGION_STATUS);
+	} else if (record_tbl->record_count >= record_tbl->threshold_record_count &&
+		   tbl_sts->bank.health_status != RAS_TABLE_HEALTH_BAD) {
+		tbl_sts->bank.health_status = RAS_TABLE_HEALTH_BAD;
+		ras_eeprom_v5_mark_dirty(ras_core, RAS_EEPROM_REGION_STATUS);
+	}
+
+	if (tbl_sts->dirty_region & RAS_EEPROM_REGION_RECORD)
+		tbl_sts->bank.record_count = record_tbl->record_count;
+
+	if (!tbl_sts->dirty_region)
+		return 0;
+
+	ret = ras_eeprom_v5_update_table_status(ras_core, tbl_sts);
+	if (ret)
+		return ret;
+
+	tbl_sts->dirty_region = 0;
+
+	return 0;
+}
+
+static bool check_ras_table_hdr(struct ras_core_context *ras_core)
+{
+	struct ras_eeprom_v5_table_header hdr = {0};
+
+	return (!ras_eeprom_v5_read_table_header(ras_core, &hdr) &&
+			ras_eeprom_v5_verify_checksum(&hdr, sizeof(hdr)));
+}
+
+static bool check_status_bank_region(struct ras_core_context *ras_core)
+{
+	struct ras_eeprom_v5_status_bank bank = {0};
+	bool ok_a, ok_b;
+
+	ok_a = !ras_eeprom_v5_read_status_bank_a(ras_core, &bank) &&
+	       ras_eeprom_v5_verify_checksum(&bank, sizeof(bank));
+
+	ok_b = !ras_eeprom_v5_read_status_bank_b(ras_core, &bank) &&
+	       ras_eeprom_v5_verify_checksum(&bank, sizeof(bank));
+
+	return ok_a && ok_b;
+}
+
+static bool check_record_region_last_record(struct ras_core_context *ras_core)
+{
+	struct ras_eeprom_v5_ctx *ctx = ras_eeprom_v5_get_ctx(ras_core);
+	struct ras_eeprom_v5_bad_page_record ep_rec = {0};
+
+	if (!ctx->record_tbl.record_count)
+		return true;
+
+	return !ras_eeprom_v5_read_record(ras_core,
+			ctx->record_tbl.record_count - 1, &ep_rec);
+}
+
+static int ras_eeprom_v5_verify_region_locked(struct ras_core_context *ras_core,
+		u32 regions)
+{
+	struct ras_eeprom_v5_ctx *ctx = ras_eeprom_v5_get_ctx(ras_core);
+	bool valid = true;
+
+	if ((regions & RAS_EEPROM_REGION_HDR) && !check_ras_table_hdr(ras_core)) {
+		RAS_DEV_ERR(ras_core->dev, "Failed to verify RAS EEPROM table header\n");
+		valid = false;
+	}
+
+	if ((regions & RAS_EEPROM_REGION_STATUS) && !check_status_bank_region(ras_core)) {
+		RAS_DEV_ERR(ras_core->dev, "Failed to verify RAS EEPROM status bank\n");
+		valid = false;
+	}
+
+	if (valid && (regions & RAS_EEPROM_REGION_RECORD) &&
+	    !check_record_region_last_record(ras_core)) {
+		RAS_DEV_ERR(ras_core->dev, "Failed to verify RAS EEPROM record data\n");
+		valid = false;
+	}
+
+	ctx->ras_tbl_status_ok = valid;
+
+	return valid ? 0 : -EFAULT;
+}
+
+static int ras_eeprom_v5_reset_ras_table(struct ras_core_context *ras_core)
+{
+	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
+	struct ras_eeprom_v5_ctx *ctx = ras_eeprom_v5_get_ctx(ras_core);
+	int ret = 0;
+
+	if (!control || !ctx)
+		return -EINVAL;
+
+	mutex_lock(&ctx->ras_tbl_mutex);
+
+	ret = ras_eeprom_v5_reset_table_header(ras_core, &ctx->tbl_hdr);
+	if (ret) {
+		RAS_DEV_ERR(ras_core->dev,
+			"Failed to reset ras table header! ret:%d\n", ret);
+		goto out;
+	}
+	ret = ras_eeprom_v5_reset_ras_status_bank(ras_core, &ctx->tbl_sts);
+	if (ret) {
+		RAS_DEV_ERR(ras_core->dev,
+			"Failed to reset ras status bank! ret:%d\n", ret);
+		goto out;
+	}
+
+	ret = ras_eeprom_v5_verify_region_locked(ras_core,
+			RAS_EEPROM_REGION_HDR | RAS_EEPROM_REGION_STATUS);
+	if (ret) {
+		RAS_DEV_ERR(ras_core->dev,
+			"RAS EEPROM table HDR or STATUS is incorrect!\n");
+		goto out;
+	}
+
+	memset(&ctx->record_tbl, 0, sizeof(ctx->record_tbl));
+	ctx->record_tbl.max_record_count = RAS_TABLE_V5_MAX_RECORD_NUM;
+	ctx->record_tbl.threshold_record_count = control->record_threshold_count;
+
+	control->bad_channel_bitmap = 0;
+	control->update_channel_flag = false;
+	ras_core_event_notify(ras_core, RAS_EVENT_ID__UPDATE_BAD_PAGE_NUM,
+			&ctx->record_tbl.record_count);
+	ras_core_event_notify(ras_core, RAS_EVENT_ID__UPDATE_BAD_CHANNEL_BITMAP,
+			&control->bad_channel_bitmap);
+
+out:
+	mutex_unlock(&ctx->ras_tbl_mutex);
+	return ret;
+}
+
+static int ras_eeprom_v5_append_records(struct ras_core_context *ras_core,
+		struct eeprom_umc_record *records, const u32 nr_records)
+{
+	struct ras_eeprom_v5_ctx *ctx = ras_eeprom_v5_get_ctx(ras_core);
+	int ret;
+
+	if (!records || !nr_records)
+		return -EINVAL;
+
+	if (!ctx)
+		return -EINVAL;
+
+	mutex_lock(&ctx->ras_tbl_mutex);
+	ret = ras_eeprom_v5_write_records(ras_core, records, nr_records);
+	if (!ret)
+		ret = ras_eeprom_v5_flush_status(ras_core);
+
+	if (!ret)
+		ret = ras_eeprom_v5_verify_region_locked(ras_core,
+				RAS_EEPROM_REGION_STATUS | RAS_EEPROM_REGION_RECORD);
+	mutex_unlock(&ctx->ras_tbl_mutex);
+
+	return ret;
+}
+
+static int ras_eeprom_v5_init(struct ras_core_context *ras_core,
+		struct ras_eeprom_param *param)
+{
+	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
+	struct ras_eeprom_v5_ctx *ctx;
+	struct ras_eeprom_v5_table_header hdr = {0};
+	int ret;
+
+	if (!control)
+		return -EINVAL;
+
+	if (control->eeprom_ip_ctx) {
+		ctx = control->eeprom_ip_ctx;
+	} else {
+		ctx = kzalloc_obj(*ctx);
+		if (!ctx)
+			return -ENOMEM;
+		mutex_init(&ctx->ras_tbl_mutex);
+		control->eeprom_ip_ctx = ctx;
+	}
+
+	ret = ras_eeprom_v5_read_table_header(ras_core, &hdr);
+	if (ret) {
+		RAS_DEV_ERR(ras_core->dev,
+			"Failed to read RAS EEPROM table header, ret:%d\n", ret);
+		return ret;
+	}
+
+	if (!ras_eeprom_v5_verify_checksum(&hdr, sizeof(hdr)) ||
+	    hdr.major_ver != RAS_TABLE_V5_MAJOR_VER) {
+		ret = ras_eeprom_v5_reset_ras_table(ras_core);
+		if (!ret)
+			RAS_DEV_INFO(ras_core->dev, "Creating a new RAS EEPROM table\n");
+		return ret;
+	}
+
+	ctx->tbl_hdr.hdr = hdr;
+
+	ret = ras_eeprom_v5_read_status_bank(ras_core, &ctx->tbl_sts.bank);
+	if (ret) {
+		RAS_DEV_ERR(ras_core->dev,
+			"Invalid RAS EEPROM table status!, ret:%d\n", ret);
+		return ret;
+	}
+	ctx->tbl_sts.dirty_region = 0;
+
+	ctx->record_tbl.max_record_count = RAS_TABLE_V5_MAX_RECORD_NUM;
+	ctx->record_tbl.threshold_record_count = control->record_threshold_count;
+	ctx->record_tbl.record_count = ctx->tbl_sts.bank.record_count;
+
+	if (ctx->record_tbl.record_count > ctx->record_tbl.max_record_count) {
+		RAS_DEV_ERR(ras_core->dev,
+			"RAS table invalid, record count %u exceeds max %u\n",
+			ctx->record_tbl.record_count, ctx->record_tbl.max_record_count);
+		return -EINVAL;
+	}
+
+	/* hdr checksum and status bank have already been validated above. */
+	ctx->ras_tbl_status_ok = true;
+
+	return 0;
+}
+
+static int ras_eeprom_v5_fini(struct ras_core_context *ras_core)
+{
+	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
+	struct ras_eeprom_v5_ctx *ctx;
+
+	if (!control)
+		return -EINVAL;
+
+	ctx = control->eeprom_ip_ctx;
+	if (ctx)
+		mutex_destroy(&ctx->ras_tbl_mutex);
+
+	kfree(control->eeprom_ip_ctx);
+	control->eeprom_ip_ctx = NULL;
+
+	return 0;
+}
+
+static int ras_eeprom_v5_get_record_count(struct ras_core_context *ras_core)
+{
+	struct ras_eeprom_v5_ctx *ctx = ras_eeprom_v5_get_ctx(ras_core);
+	int count;
+
+	if (!ctx)
+		return -EINVAL;
+
+	mutex_lock(&ctx->ras_tbl_mutex);
+	count = ctx->record_tbl.record_count;
+	mutex_unlock(&ctx->ras_tbl_mutex);
+
+	return count;
+}
+
+static int ras_eeprom_v5_get_records(struct ras_core_context *ras_core, u32 start,
+		struct eeprom_umc_record *records, u32 nr_records)
+{
+	struct ras_eeprom_v5_ctx *ctx = ras_eeprom_v5_get_ctx(ras_core);
+	u32 real_count = 0;
+	int ret;
+
+	if (!records || !ctx)
+		return -EINVAL;
+
+	mutex_lock(&ctx->ras_tbl_mutex);
+	ret = ras_eeprom_v5_read_records(ras_core, start, records,
+			nr_records, &real_count);
+	mutex_unlock(&ctx->ras_tbl_mutex);
+
+	return ret;
+}
+
+static void ras_eeprom_v5_get_status_locked(struct ras_eeprom_v5_ctx *ctx,
+		u32 *status, bool fast_mode)
+{
+	struct ras_eeprom_v5_status_bank *bank = &ctx->tbl_sts.bank;
+
+	if (!fast_mode && !ctx->ras_tbl_status_ok)
+		*status = RAS_EEPROM_FAULT;
+	else if (bank->health_status == RAS_TABLE_HEALTH_BAD ||
+		 bank->health_status == RAS_TABLE_HEALTH_RMA)
+		*status = RAS_EEPROM_LOCKED;
+	else if (bank->health_status == RAS_TABLE_HEALTH_OK)
+		*status = RAS_EEPROM_OK;
+	else
+		*status = RAS_EEPROM_UNKNOWN;
+}
+
+static int ras_eeprom_v5_get_eeprom_info(struct ras_core_context *ras_core,
+		struct ras_eeprom_info *eeprom_info, bool fast_mode)
+{
+	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
+	struct ras_eeprom_v5_ctx *ctx = ras_eeprom_v5_get_ctx(ras_core);
+	struct ras_eeprom_v5_table_header *hdr;
+
+	if (!eeprom_info || !ctx || !control)
+		return -EINVAL;
+
+	hdr = &ctx->tbl_hdr.hdr;
+
+	mutex_lock(&ctx->ras_tbl_mutex);
+	ras_eeprom_v5_get_status_locked(ctx, &eeprom_info->eeprom_status, fast_mode);
+	eeprom_info->record_format_version = (hdr->major_ver << 8) | hdr->minor_ver;
+	eeprom_info->rma_status = ctx->tbl_sts.bank.rma_status;
+	eeprom_info->record_count = ctx->record_tbl.record_count;
+	eeprom_info->max_record_count = ctx->record_tbl.max_record_count;
+	eeprom_info->bad_channel_bitmap = control->bad_channel_bitmap;
+	mutex_unlock(&ctx->ras_tbl_mutex);
+
+	return 0;
+}
+
+static int ras_eeprom_v5_reset_health_status(struct ras_core_context *ras_core,
+		u32 health_status)
+{
+	struct ras_eeprom_v5_ctx *ctx = ras_eeprom_v5_get_ctx(ras_core);
+	int ret;
+
+	if (!ctx)
+		return -EINVAL;
+
+	mutex_lock(&ctx->ras_tbl_mutex);
+	ctx->tbl_sts.bank.health_status = health_status;
+	ras_eeprom_v5_mark_dirty(ras_core, RAS_EEPROM_REGION_STATUS);
+	ret = ras_eeprom_v5_flush_status(ras_core);
+	if (!ret)
+		ret = ras_eeprom_v5_verify_region_locked(ras_core,
+				RAS_EEPROM_REGION_STATUS);
+	mutex_unlock(&ctx->ras_tbl_mutex);
+
+	return ret;
+}
+
+static int ras_eeprom_v5_unlock(struct ras_core_context *ras_core)
+{
+	return ras_eeprom_v5_reset_health_status(ras_core, RAS_TABLE_HEALTH_OK);
+}
+
+struct ras_eeprom_ip_func ras_drv_eeprom_ops_v5 = {
+	.init = ras_eeprom_v5_init,
+	.fini = ras_eeprom_v5_fini,
+	.reset_table = ras_eeprom_v5_reset_ras_table,
+	.get_records = ras_eeprom_v5_get_records,
+	.append_records = ras_eeprom_v5_append_records,
+	.get_record_count = ras_eeprom_v5_get_record_count,
+	.get_eeprom_info = ras_eeprom_v5_get_eeprom_info,
+	.unlock_eeprom = ras_eeprom_v5_unlock,
+};
diff --git a/drivers/gpu/drm/amd/ras/core/eeprom_v5.h b/drivers/gpu/drm/amd/ras/core/eeprom_v5.h
new file mode 100644
index 000000000000..954eee608ce9
--- /dev/null
+++ b/drivers/gpu/drm/amd/ras/core/eeprom_v5.h
@@ -0,0 +1,127 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright 2025 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+
+#ifndef __EEPROM_V5_H__
+#define __EEPROM_V5_H__
+#include "eeprom.h"
+
+#define RAS_EEPROM_REGION_HDR       BIT(0)
+#define RAS_EEPROM_REGION_STATUS    BIT(1)
+#define RAS_EEPROM_REGION_RECORD    BIT(2)
+
+struct ras_eeprom_v5_bad_page_record {
+	u8 checksum;
+	union {
+		struct {
+			u8 severity : 4;
+			u8 inj      : 1;
+			u8 ver      : 3;
+		};
+		u8 record_bits;
+	};
+
+	union {
+		struct {
+			u16 entity_id : 12;
+			u16 nps       : 4;
+		};
+		u16 umc_bits;
+	};
+	u32 reserved;
+	u64 ipid;
+	u64 addr;
+	u64 timestamp;
+	u32 rsv[2];
+} __packed;
+
+union ras_eeprom_v5_record_table {
+	struct {
+		u32 addr  : 20;
+		u32 count : 12;
+	};
+	u32 table_addr;
+} __packed;
+
+/* size is set to sizeof(this struct), not RAS_TABLE_V5_HDR_SIZE: the
+ * gap up to the 0x40 region boundary is left unwritten/uninitialized
+ * on EEPROM and reserved for future fields.
+ */
+struct ras_eeprom_v5_table_header {
+	u8  checksum;
+	u8  minor_ver;
+	u8  major_ver;
+	u8  size;
+	u32 reserved0[2];
+	union ras_eeprom_v5_record_table bad_page_table;
+	union ras_eeprom_v5_record_table err_record_table;
+	union ras_eeprom_v5_record_table ue_dump_table;
+	union ras_eeprom_v5_record_table de_dump_table;
+	union ras_eeprom_v5_record_table consump_err_table;
+	union ras_eeprom_v5_record_table ce_dump_table;
+	u32 reserved1[2];
+} __packed;
+
+/* Good GPU tag is 'AMDR' */
+#define RAS_TABLE_HEALTH_OK   0x414d4452
+/* Bad GPU tag 'BADG' */
+#define RAS_TABLE_HEALTH_BAD  0x42414447
+/* RMA GPU tag 'RMAG' */
+#define RAS_TABLE_HEALTH_RMA  0x524d4147
+
+struct ras_eeprom_v5_status_bank {
+	u8  checksum;
+	u8  version;
+	u16 seqno;
+	u32 health_status;
+	u16 record_count;
+	u16 rma_status;
+} __packed;
+
+struct ras_eeprom_v5_hdr {
+	struct ras_eeprom_v5_table_header hdr;
+};
+
+struct ras_eeprom_v5_bank_state {
+	u32 dirty_region;
+	struct ras_eeprom_v5_status_bank bank;
+};
+
+struct ras_eeprom_v5_record_ctx {
+	u32 max_record_count;
+	u32 threshold_record_count;
+	u32 record_count;
+};
+
+struct ras_eeprom_v5_ctx {
+	struct ras_eeprom_v5_hdr tbl_hdr;
+	struct ras_eeprom_v5_bank_state tbl_sts;
+	struct ras_eeprom_v5_record_ctx record_tbl;
+
+	/* Protect table access via this mutex. */
+	struct mutex ras_tbl_mutex;
+	bool ras_tbl_status_ok;
+};
+
+extern struct ras_eeprom_ip_func ras_drv_eeprom_ops_v5;
+#endif
-- 
2.43.0

