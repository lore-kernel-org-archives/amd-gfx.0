Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00FB606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lUwX1zCx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 64D6010E307;
	Mon, 21 Dec 2026 06:49:04 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012027.outbound.protection.outlook.com
 [40.93.195.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7BD1810E322
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:48:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UCZRe1ZErWi2lOaO8CVCdy4QYAeCrf+d3YcPzPYM5HOxyPU+fs5HLrkTjNOZY+ksvOhxz4yC8GA2uy5yItW6puQnGNPxtUaNLvz2La6MTBPqKHd7jpvBftvjihtpK0oL/9fBWsfb5W+ryNGch0TM/+XHZPgrYTxUDLRZG0UZLuFob9AVMN1PV5hVGbXGXS4UYFuBVpYt3Mp9IJVUs9oreGALnD1c2q9xeV8F3mZEQaHqCUjjYeuSSQHYjraxxfm0BPqT4Q6wCKMeazGXl/f50hrq50yDo6QyvHMyxIWttE/F7PXzAoem8fieLcZD/JkMOmjiAbzsRmksA65g4Rt/LQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HIWKAqMaP2FgoH035qzhk+wnptbZ69acd69jp3D5fgc=;
 b=JPIXK9IqJQoyFnlA4PN8wDMMzH+YGzkccsi+etE1MH0I3DU84ZveTt7U+kfNTf6HmcFTky7OUjKCPnGaACevzeBNqf4XfzbK8HLFIF7bdx5JIbF9uf5ysLevBr/DgJlMwaaHJjEr7aEqfHiQeD+VkOl+n3bGI54Rh1nQbe+iU9yEu4+DhmGTh67oPUzgg800qQ/+YX0A8uc36USUod3ANvngdpMpXngHdNiZilZbBhhtt+S+3PiLdCcNJX262UrNrimx8bOPljvcjEuXuWUu94d/RdErN0IIC3og9yWdQhW8QCXpT+eC4n6MDzAqxNCBJEtZ0o9+68Db30GGCc0g1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HIWKAqMaP2FgoH035qzhk+wnptbZ69acd69jp3D5fgc=;
 b=lUwX1zCxvuIch4h2mK01BJ4Da4IBU8SgaRg4UDwA9X/HyG7FEDLKicwfbVCTfPkrM705rQbP2nHpsrCIfHGSSHDuPoEsW6Kmk7jFxwwVJVIue/Wr4CRRlCf23aOkpqXVtfsDD7Q/bwhv52e6KNdX4s6PNUPKUkCA8GTqstTA1yc=
Received: from DS7PR03CA0237.namprd03.prod.outlook.com (2603:10b6:5:3ba::32)
 by CH9PR12MB388294.namprd12.prod.outlook.com (2603:10b6:610:313::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 06:48:50 +0000
Received: from DS2PEPF00007107.namprd05.prod.outlook.com
 (2603:10b6:5:3ba:cafe::2b) by DS7PR03CA0237.outlook.office365.com
 (2603:10b6:5:3ba::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 06:48:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00007107.mail.protection.outlook.com (10.167.23.70) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:48:49 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:48:47 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>, Tao Zhou <tao.zhou1@amd.com>
Subject: [PATCH 02/30] drm/amd/ras: split legacy eeprom ras table handling
 into eeprom_v3.c
Date: Mon, 21 Dec 2026 14:47:34 +0800
Message-ID: <20261221064803.1501415-2-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221064803.1501415-1-YiPeng.Chai@amd.com>
References: <20261221064803.1501415-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00007107:EE_|CH9PR12MB388294:EE_
X-MS-Office365-Filtering-Correlation-Id: 35f431fe-df0d-49d0-7908-08df5f2e7823
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|10067099003|261021135927099003|261021130227099003|261021121427099003|261021133027099003|261021123027099003|261026135527099003|261026130827099003|261026121527099003|261026140227099003|261022075727099003|261022113327099003|261022115727099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: jryABehO4BNWHdp3SwqGG2ziDe7De00AW6f1Wr7k7sXw08OlKKXu+T4xi3oyZ2KSNdQWslIRDmP+zBoiLuO/QXZc6Bdp3GAMCzVfooI7VW1uuofsY01XKwnTghepGIHfiTYAtZPN2Ygc8IGc+b8kBLcumSvNebws23pOcohgTD6HEx2DGKE06yYomhqx0/pt6HaCQJovfO00187ek5hq4fVRnPttUOeZhZACFRVCjL2skQ4Y6GoWTjXA1z9RyfDoZHzVrO3sv944gwdM7SoYHj5ZHW74B3e23eBDkxnOxQqmSpkxeOZho5Yoik5TD9CcZ6fVbAdxDbZf+nFKMtUv0hDAFFcm2oZFRsncn4JYTFp8DTKxzlmNIUEPQ1ch1uXnn7NVcGHBoMWlhusOD8/9imw1M9UZooiys/gH6Cio+x5omJb1hrq7G47GL1DZVnXs///pk9htQdtQ27O3ehf8z0hnkINoygxLx0PrnSg0o/m4VkPZCZp+YhqU0/eMgFwWihcg+nmmf+uXw0BlRATw0BB7J2tfcMGL/1iazoK4PjmY2QLym56FECKpQLaM/T8a3BiwMTivSBpuHlrV7608KsKDS1WIW55+E/J5AidHopogp2qvvk3z6ZocTp7C50asxXNYzzrUJYCjkExcs5u0FQZj8lPdVn8eoXOaMTGEx3SzBxXLOsshIrCDmY0UGPoDYcmC7NqWpb5na4z+MsbcNg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(261021135927099003)(261021130227099003)(261021121427099003)(261021133027099003)(261021123027099003)(261026135527099003)(261026130827099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022113327099003)(261022115727099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(6133799003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: UaS5eN7icPm6kGFTOPDYnn8R3iK4+2vFVBl5wn6uX+HvBNWjhbnFRQUZwO9tBPiggGwde17YvvgNu+XMTBznRnD8cYOq5FD/s/VEjgL5HvwQLeK4KsRZnFfmkEKlyPZKNPf1+cv7YG/bxWVnfcGENNhNpg7vaVyOAefEaCxw1eUyhRDxe5F9XO46bJjOUEkLZyu7/AdXRPBYw8x0+uB49zClLlB+tYh0JgibBu9zLlQzNgGowvW6VQCdxweoVkrfHGhdBIpyEwF1huk/1JkwkiIp+O7AJem5i4OlJbTNLItom0Nkc7hYhb91a4WzJBx0Vlz+6nz1pI88CnFGX1RKfHpBEzL86GHcvqAsBb+L0amI0mjkOrkAkaEMZsd2FRyaWS7sgG+0+9ArxX5pSSMHs3+j7xydFYOAm4NqttehXeVCAxtfx0prcYHs1cgSY9OI
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:48:49.7819 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 35f431fe-df0d-49d0-7908-08df5f2e7823
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007107.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR12MB388294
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

Split legacy eeprom ras table handling into eeprom_v3.c.

No functional change; this is code movement to support multiple
EEPROM table format versions side by side.

Signed-off-by: YiPeng Chai <YiPeng.Chai@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/Makefile    |    1 +
 drivers/gpu/drm/amd/ras/core/eeprom.c    |    5 +
 drivers/gpu/drm/amd/ras/core/eeprom_v3.c | 1137 ++++++++++++++++++++++
 drivers/gpu/drm/amd/ras/core/eeprom_v3.h |   86 ++
 4 files changed, 1229 insertions(+)
 create mode 100644 drivers/gpu/drm/amd/ras/core/eeprom_v3.c
 create mode 100644 drivers/gpu/drm/amd/ras/core/eeprom_v3.h

diff --git a/drivers/gpu/drm/amd/ras/core/Makefile b/drivers/gpu/drm/amd/ras/core/Makefile
index 49bac67cb09f..3142d5aadb46 100644
--- a/drivers/gpu/drm/amd/ras/core/Makefile
+++ b/drivers/gpu/drm/amd/ras/core/Makefile
@@ -28,6 +28,7 @@ RAS_CORE_FILES = core.o \
 			aca_v5_0.o \
 			ras_eeprom_mgr.o \
 			eeprom.o \
+			eeprom_v3.o \
 			ras_umc.o \
 			ras_umc_v12_0.o \
 			ras_umc_v13_0.o \
diff --git a/drivers/gpu/drm/amd/ras/core/eeprom.c b/drivers/gpu/drm/amd/ras/core/eeprom.c
index 170442a674a8..c10ca4b14d60 100644
--- a/drivers/gpu/drm/amd/ras/core/eeprom.c
+++ b/drivers/gpu/drm/amd/ras/core/eeprom.c
@@ -23,6 +23,7 @@
  */
 
 #include "eeprom.h"
+#include "eeprom_v3.h"
 #include "ras.h"
 
 /* Number of bytes used to address a byte within the EEPROM device. */
@@ -34,6 +35,10 @@ static const struct ras_eeprom_ip_func *ras_eeprom_get_ip_func(
 			struct ras_core_context *ras_core, uint32_t ip_version)
 {
 	switch (ip_version) {
+	case IP_VERSION(13, 0, 6):
+	case IP_VERSION(13, 0, 14):
+	case IP_VERSION(13, 0, 12):
+		return &ras_drv_eeprom_ops_v3;
 	default:
 		RAS_DEV_ERR(ras_core->dev,
 			"EEPROM ip version(0x%x) is not supported!\n", ip_version);
diff --git a/drivers/gpu/drm/amd/ras/core/eeprom_v3.c b/drivers/gpu/drm/amd/ras/core/eeprom_v3.c
new file mode 100644
index 000000000000..ba8e1f8c28fb
--- /dev/null
+++ b/drivers/gpu/drm/amd/ras/core/eeprom_v3.c
@@ -0,0 +1,1137 @@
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
+#include "eeprom_v3.h"
+#include "ras.h"
+
+#define EEPROM_PAGE_BITS   8
+#define EEPROM_PAGE_SIZE   (1U << EEPROM_PAGE_BITS)
+#define EEPROM_PAGE_MASK   (EEPROM_PAGE_SIZE - 1)
+
+#define EEPROM_OFFSET_SIZE 2
+#define MAKE_I2C_ADDR(_aa) ((0xA << 3) | (((_aa) >> 16) & 0xF))
+
+/*
+ * The 2 macros bellow represent the actual size in bytes that
+ * those entities occupy in the EEPROM memory.
+ * RAS_TABLE_RECORD_SIZE is different than sizeof(eeprom_umc_record) which
+ * uses uint64 to store 6b fields such as retired_page.
+ */
+#define RAS_TABLE_HEADER_SIZE   20
+#define RAS_TABLE_RECORD_SIZE   24
+
+/* Table hdr is 'AMDR' */
+#define RAS_TABLE_HDR_VAL       0x414d4452
+
+/* Bad GPU tag ‘BADG’ */
+#define RAS_TABLE_HDR_BAD       0x42414447
+
+/*
+ * EEPROM Table structure v1
+ * ---------------------------------
+ * |                               |
+ * |     EEPROM TABLE HEADER       |
+ * |      ( size 20 Bytes )        |
+ * |                               |
+ * ---------------------------------
+ * |                               |
+ * |    BAD PAGE RECORD AREA       |
+ * |                               |
+ * ---------------------------------
+ */
+
+/* Assume 2-Mbit size EEPROM and take up the whole space. */
+#define RAS_TBL_SIZE_BYTES      (256 * 1024)
+#define RAS_TABLE_START         0
+#define RAS_HDR_START           RAS_TABLE_START
+#define RAS_RECORD_START        (RAS_HDR_START + RAS_TABLE_HEADER_SIZE)
+#define RAS_MAX_RECORD_COUNT    ((RAS_TBL_SIZE_BYTES - RAS_TABLE_HEADER_SIZE) \
+				 / RAS_TABLE_RECORD_SIZE)
+
+/*
+ * EEPROM Table structrue v2.1
+ * ---------------------------------
+ * |                               |
+ * |     EEPROM TABLE HEADER       |
+ * |      ( size 20 Bytes )        |
+ * |                               |
+ * ---------------------------------
+ * |                               |
+ * |     EEPROM TABLE RAS INFO     |
+ * | (available info size 4 Bytes) |
+ * |  ( reserved size 252 Bytes )  |
+ * |                               |
+ * ---------------------------------
+ * |                               |
+ * |     BAD PAGE RECORD AREA      |
+ * |                               |
+ * ---------------------------------
+ */
+
+/* EEPROM Table V2_1 */
+#define RAS_TABLE_V2_1_INFO_SIZE       256
+#define RAS_TABLE_V2_1_INFO_START      RAS_TABLE_HEADER_SIZE
+#define RAS_RECORD_START_V2_1          (RAS_HDR_START + RAS_TABLE_HEADER_SIZE + \
+					RAS_TABLE_V2_1_INFO_SIZE)
+#define RAS_MAX_RECORD_COUNT_V2_1      ((RAS_TBL_SIZE_BYTES - RAS_TABLE_HEADER_SIZE - \
+					RAS_TABLE_V2_1_INFO_SIZE) \
+					/ RAS_TABLE_RECORD_SIZE)
+
+/* Given a zero-based index of an EEPROM RAS record, yields the EEPROM
+ * offset off of RAS_TABLE_START.  That is, this is something you can
+ * add to control->i2c_address, and then tell I2C layer to read
+ * from/write to there. _N is the so called absolute index,
+ * because it starts right after the table header.
+ */
+#define RAS_INDEX_TO_OFFSET(_C, _N) ((_C)->ras_record_offset + \
+				     (_N) * RAS_TABLE_RECORD_SIZE)
+
+#define RAS_OFFSET_TO_INDEX(_C, _O) (((_O) - \
+				      (_C)->ras_record_offset) / RAS_TABLE_RECORD_SIZE)
+
+/* Given a 0-based relative record index, 0, 1, 2, ..., etc., off
+ * of "fri", return the absolute record index off of the end of
+ * the table header.
+ */
+#define RAS_RI_TO_AI(_C, _I) (((_I) + (_C)->ras_fri) % \
+			      (_C)->ras_max_record_count)
+
+#define RAS_NUM_RECS(_tbl_hdr) \
+	(((_tbl_hdr)->tbl_size < RAS_TABLE_HEADER_SIZE) ? 0u : \
+	 (((_tbl_hdr)->tbl_size - RAS_TABLE_HEADER_SIZE) / RAS_TABLE_RECORD_SIZE))
+
+#define RAS_NUM_RECS_V2_1(_tbl_hdr) \
+	(((_tbl_hdr)->tbl_size < RAS_TABLE_HEADER_SIZE + \
+	  RAS_TABLE_V2_1_INFO_SIZE) ? 0u : \
+	 (((_tbl_hdr)->tbl_size - RAS_TABLE_HEADER_SIZE - \
+	   RAS_TABLE_V2_1_INFO_SIZE) / RAS_TABLE_RECORD_SIZE))
+
+#define to_ras_core_context(x) (container_of(x, struct ras_core_context, eeprom_mgr))
+
+static int __check_ras_table(struct ras_core_context *ras_core,
+			struct ras_eeprom_control *control);
+
+static void
+__encode_table_header_to_buf(struct ras_eeprom_v3_table_header *hdr,
+			     unsigned char *buf)
+{
+	__le32 *pp = (__le32 *)buf;
+
+	pp[0] = cpu_to_le32(hdr->header);
+	pp[1] = cpu_to_le32(hdr->version);
+	pp[2] = cpu_to_le32(hdr->first_rec_offset);
+	pp[3] = cpu_to_le32(hdr->tbl_size);
+	pp[4] = cpu_to_le32(hdr->checksum);
+}
+
+static void
+__decode_table_header_from_buf(struct ras_eeprom_v3_table_header *hdr,
+			       unsigned char *buf)
+{
+	__le32 *pp = (__le32 *)buf;
+
+	hdr->header	      = le32_to_cpu(pp[0]);
+	hdr->version	      = le32_to_cpu(pp[1]);
+	hdr->first_rec_offset = le32_to_cpu(pp[2]);
+	hdr->tbl_size	      = le32_to_cpu(pp[3]);
+	hdr->checksum	      = le32_to_cpu(pp[4]);
+}
+
+static int __write_table_header(struct ras_eeprom_control *control)
+{
+	u8 buf[RAS_TABLE_HEADER_SIZE];
+	struct ras_core_context *ras_core = to_ras_core_context(control->mgr);
+	struct ras_eeprom_v3_ctx *ctx = control->eeprom_ip_ctx;
+	int res;
+
+	memset(buf, 0, sizeof(buf));
+	__encode_table_header_to_buf(&ctx->tbl_hdr, buf);
+
+	/* i2c may be unstable in gpu reset */
+	res = ras_eeprom_xfer_write(ras_core,
+				ctx->ras_header_offset,
+				buf, RAS_TABLE_HEADER_SIZE);
+	if (res < 0) {
+		RAS_DEV_ERR(ras_core->dev,
+			"Failed to write EEPROM table header:%d\n", res);
+	} else if (res < RAS_TABLE_HEADER_SIZE) {
+		RAS_DEV_ERR(ras_core->dev,
+			"Short write:%d out of %d\n", res, RAS_TABLE_HEADER_SIZE);
+		res = -EIO;
+	} else {
+		res = 0;
+	}
+
+	return res;
+}
+
+static void
+__encode_table_ras_info_to_buf(struct ras_eeprom_v3_table_ras_info *rai,
+			       unsigned char *buf)
+{
+	__le32 *pp = (__le32 *)buf;
+	u32 tmp;
+
+	tmp = ((uint32_t)(rai->rma_status) & 0xFF) |
+	      (((uint32_t)(rai->health_percent) << 8) & 0xFF00) |
+	      (((uint32_t)(rai->ecc_page_threshold) << 16) & 0xFFFF0000);
+	pp[0] = cpu_to_le32(tmp);
+}
+
+static int __write_table_ras_info(struct ras_eeprom_control *control)
+{
+	struct ras_core_context *ras_core = to_ras_core_context(control->mgr);
+	struct ras_eeprom_v3_ctx *ctx = control->eeprom_ip_ctx;
+	u8 *buf;
+	int res;
+
+	buf = kzalloc(RAS_TABLE_V2_1_INFO_SIZE, GFP_KERNEL);
+	if (!buf) {
+		RAS_DEV_ERR(ras_core->dev,
+			"Failed to alloc buf to write table ras info\n");
+		return -ENOMEM;
+	}
+
+	__encode_table_ras_info_to_buf(&ctx->tbl_rai, buf);
+
+	/* i2c may be unstable in gpu reset */
+	res = ras_eeprom_xfer_write(ras_core,
+				ctx->ras_info_offset,
+				buf, RAS_TABLE_V2_1_INFO_SIZE);
+	if (res < 0) {
+		RAS_DEV_ERR(ras_core->dev,
+			"Failed to write EEPROM table ras info:%d\n", res);
+	} else if (res < RAS_TABLE_V2_1_INFO_SIZE) {
+		RAS_DEV_ERR(ras_core->dev,
+			"Short write:%d out of %d\n", res, RAS_TABLE_V2_1_INFO_SIZE);
+		res = -EIO;
+	} else {
+		res = 0;
+	}
+
+	kfree(buf);
+
+	return res;
+}
+
+static u8 __calc_hdr_byte_sum(const struct ras_eeprom_control *control)
+{
+	struct ras_eeprom_v3_ctx *ctx = control->eeprom_ip_ctx;
+	int ii;
+	u8  *pp, csum;
+	u32 sz;
+
+	/* Header checksum, skip checksum field in the calculation */
+	sz = sizeof(ctx->tbl_hdr) - sizeof(ctx->tbl_hdr.checksum);
+	pp = (u8 *) &ctx->tbl_hdr;
+	csum = 0;
+	for (ii = 0; ii < sz; ii++, pp++)
+		csum += *pp;
+
+	return csum;
+}
+
+static u8 __calc_ras_info_byte_sum(const struct ras_eeprom_control *control)
+{
+	struct ras_eeprom_v3_ctx *ctx = control->eeprom_ip_ctx;
+	int ii;
+	u8  *pp, csum;
+	u32 sz;
+
+	sz = sizeof(ctx->tbl_rai);
+	pp = (u8 *) &ctx->tbl_rai;
+	csum = 0;
+	for (ii = 0; ii < sz; ii++, pp++)
+		csum += *pp;
+
+	return csum;
+}
+
+static int ras_eeprom_v3_correct_header_tag(
+	struct ras_eeprom_control *control,
+	uint32_t header)
+{
+	struct ras_eeprom_v3_ctx *ctx = control->eeprom_ip_ctx;
+	struct ras_eeprom_v3_table_header *hdr = &ctx->tbl_hdr;
+	u8 *hh;
+	int res;
+	u8 csum;
+
+	csum = -hdr->checksum;
+
+	hh = (void *) &hdr->header;
+	csum -= (hh[0] + hh[1] + hh[2] + hh[3]);
+	hh = (void *) &header;
+	csum += hh[0] + hh[1] + hh[2] + hh[3];
+	csum = -csum;
+	mutex_lock(&ctx->ras_tbl_mutex);
+	hdr->header = header;
+	hdr->checksum = csum;
+	res = __write_table_header(control);
+	mutex_unlock(&ctx->ras_tbl_mutex);
+
+	return res;
+}
+
+static int ras_eeprom_v3_reset_table(struct ras_core_context *ras_core)
+{
+	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
+	struct ras_eeprom_v3_ctx *ctx = control->eeprom_ip_ctx;
+	struct ras_eeprom_v3_table_header *hdr = &ctx->tbl_hdr;
+	struct ras_eeprom_v3_table_ras_info *rai = &ctx->tbl_rai;
+	u8 csum;
+	int res;
+
+	mutex_lock(&ctx->ras_tbl_mutex);
+
+	hdr->header = RAS_TABLE_HDR_VAL;
+	hdr->version = RAS_TABLE_VER_V3;
+
+	if (hdr->version >= RAS_TABLE_VER_V2_1) {
+		hdr->first_rec_offset = RAS_RECORD_START_V2_1;
+		hdr->tbl_size = RAS_TABLE_HEADER_SIZE +
+				RAS_TABLE_V2_1_INFO_SIZE;
+		rai->rma_status = RAS_GPU_HEALTH_USABLE;
+		/**
+		 * GPU health represented as a percentage.
+		 * 0 means worst health, 100 means fully health.
+		 */
+		rai->health_percent = 100;
+		/* ecc_page_threshold = 0 means disable bad page retirement */
+		rai->ecc_page_threshold = control->record_threshold_count;
+	} else {
+		hdr->first_rec_offset = RAS_RECORD_START;
+		hdr->tbl_size = RAS_TABLE_HEADER_SIZE;
+	}
+
+	csum = __calc_hdr_byte_sum(control);
+	if (hdr->version >= RAS_TABLE_VER_V2_1)
+		csum += __calc_ras_info_byte_sum(control);
+	csum = -csum;
+	hdr->checksum = csum;
+	res = __write_table_header(control);
+	if (!res && hdr->version > RAS_TABLE_VER_V1)
+		res = __write_table_ras_info(control);
+
+	ctx->ras_num_recs = 0;
+	ctx->ras_fri = 0;
+
+	control->bad_channel_bitmap = 0;
+	ras_core_event_notify(ras_core, RAS_EVENT_ID__UPDATE_BAD_PAGE_NUM,
+		&ctx->ras_num_recs);
+	ras_core_event_notify(ras_core, RAS_EVENT_ID__UPDATE_BAD_CHANNEL_BITMAP,
+		&control->bad_channel_bitmap);
+	control->update_channel_flag = false;
+
+	mutex_unlock(&ctx->ras_tbl_mutex);
+
+	return res;
+}
+
+static void
+__encode_table_record_to_buf(struct ras_eeprom_control *control,
+			     struct eeprom_umc_record *record,
+			     unsigned char *buf)
+{
+	__le64 tmp = 0;
+	int i = 0;
+
+	/* Next are all record fields according to EEPROM page spec in LE foramt */
+	buf[i++] = record->err_type;
+
+	buf[i++] = record->bank;
+
+	tmp = cpu_to_le64(record->ts);
+	memcpy(buf + i, &tmp, 8);
+	i += 8;
+
+	tmp = cpu_to_le64((record->offset & 0xffffffffffff));
+	memcpy(buf + i, &tmp, 6);
+	i += 6;
+
+	buf[i++] = record->mem_channel;
+	buf[i++] = record->mcumc_id;
+
+	tmp = cpu_to_le64((record->retired_row_pfn & 0xffffffffffff));
+	memcpy(buf + i, &tmp, 6);
+}
+
+static void
+__decode_table_record_from_buf(struct ras_eeprom_control *control,
+			       struct eeprom_umc_record *record,
+			       unsigned char *buf)
+{
+	__le64 tmp = 0;
+	int i =  0;
+
+	/* Next are all record fields according to EEPROM page spec in LE foramt */
+	record->err_type = buf[i++];
+
+	record->bank = buf[i++];
+
+	memcpy(&tmp, buf + i, 8);
+	record->ts = le64_to_cpu(tmp);
+	i += 8;
+
+	memcpy(&tmp, buf + i, 6);
+	record->offset = (le64_to_cpu(tmp) & 0xffffffffffff);
+	i += 6;
+
+	record->mem_channel = buf[i++];
+	record->mcumc_id = buf[i++];
+
+	memcpy(&tmp, buf + i,  6);
+	record->retired_row_pfn = (le64_to_cpu(tmp) & 0xffffffffffff);
+}
+
+/**
+ * __ras_eeprom_v3_write -- write indexed from buffer to EEPROM
+ * @control: pointer to control structure
+ * @buf: pointer to buffer containing data to write
+ * @fri: start writing at this index
+ * @num: number of records to write
+ *
+ * The caller must hold the table mutex in @control.
+ * Return 0 on success, -errno otherwise.
+ */
+static int __ras_eeprom_v3_write(struct ras_eeprom_control *control,
+			      u8 *buf, const u32 fri, const u32 num)
+{
+	struct ras_core_context *ras_core = to_ras_core_context(control->mgr);
+	struct ras_eeprom_v3_ctx *ctx = control->eeprom_ip_ctx;
+	u32 buf_size;
+	int res;
+
+	/* i2c may be unstable in gpu reset */
+	buf_size = num * RAS_TABLE_RECORD_SIZE;
+	res = ras_eeprom_xfer_write(ras_core,
+				RAS_INDEX_TO_OFFSET(ctx, fri),
+				buf, buf_size);
+	if (res < 0) {
+		RAS_DEV_ERR(ras_core->dev,
+			"Writing %d EEPROM table records error:%d\n", num, res);
+	} else if (res < buf_size) {
+		/* Short write, return error.*/
+		RAS_DEV_ERR(ras_core->dev,
+			"Wrote %d records out of %d\n",
+			(res/RAS_TABLE_RECORD_SIZE), num);
+		res = -EIO;
+	} else {
+		res = 0;
+	}
+
+	return res;
+}
+
+static int ras_eeprom_v3_append_table(struct ras_eeprom_control *control,
+				   struct eeprom_umc_record *record,
+				   const u32 num)
+{
+	struct ras_eeprom_v3_ctx *ctx = control->eeprom_ip_ctx;
+	u32 a, b, i;
+	u8 *buf, *pp;
+	int res;
+
+	buf = kcalloc(num, RAS_TABLE_RECORD_SIZE, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+
+	/* Encode all of them in one go.
+	 */
+	pp = buf;
+	for (i = 0; i < num; i++, pp += RAS_TABLE_RECORD_SIZE) {
+		__encode_table_record_to_buf(control, &record[i], pp);
+
+		/* update bad channel bitmap */
+		if ((record[i].mem_channel < BITS_PER_TYPE(control->bad_channel_bitmap)) &&
+		    !(control->bad_channel_bitmap & (1 << record[i].mem_channel))) {
+			control->bad_channel_bitmap |= 1 << record[i].mem_channel;
+			control->update_channel_flag = true;
+		}
+	}
+
+	/* a, first record index to write into.
+	 * b, last record index to write into.
+	 * a = first index to read (fri) + number of records in the table,
+	 * b = a + @num - 1.
+	 * Let N = control->ras_max_num_record_count, then we have,
+	 * case 0: 0 <= a <= b < N,
+	 *   just append @num records starting at a;
+	 * case 1: 0 <= a < N <= b,
+	 *   append (N - a) records starting at a, and
+	 *   append the remainder,  b % N + 1, starting at 0.
+	 * case 2: 0 <= fri < N <= a <= b, then modulo N we get two subcases,
+	 * case 2a: 0 <= a <= b < N
+	 *   append num records starting at a; and fix fri if b overwrote it,
+	 *   and since a <= b, if b overwrote it then a must've also,
+	 *   and if b didn't overwrite it, then a didn't also.
+	 * case 2b: 0 <= b < a < N
+	 *   write num records starting at a, which wraps around 0=N
+	 *   and overwrite fri unconditionally. Now from case 2a,
+	 *   this means that b eclipsed fri to overwrite it and wrap
+	 *   around 0 again, i.e. b = 2N+r pre modulo N, so we unconditionally
+	 *   set fri = b + 1 (mod N).
+	 * Now, since fri is updated in every case, except the trivial case 0,
+	 * the number of records present in the table after writing, is,
+	 * num_recs - 1 = b - fri (mod N), and we take the positive value,
+	 * by adding an arbitrary multiple of N before taking the modulo N
+	 * as shown below.
+	 */
+	a = ctx->ras_fri + ctx->ras_num_recs;
+	b = a + num  - 1;
+	if (b < ctx->ras_max_record_count) {
+		res = __ras_eeprom_v3_write(control, buf, a, num);
+	} else if (a < ctx->ras_max_record_count) {
+		u32 g0, g1;
+
+		g0 = ctx->ras_max_record_count - a;
+		g1 = b % ctx->ras_max_record_count + 1;
+		res = __ras_eeprom_v3_write(control, buf, a, g0);
+		if (res)
+			goto Out;
+		res = __ras_eeprom_v3_write(control,
+						buf + g0 * RAS_TABLE_RECORD_SIZE,
+						0, g1);
+		if (res)
+			goto Out;
+		if (g1 > ctx->ras_fri)
+			ctx->ras_fri = g1 % ctx->ras_max_record_count;
+	} else {
+		a %= ctx->ras_max_record_count;
+		b %= ctx->ras_max_record_count;
+
+		if (a <= b) {
+			/* Note that, b - a + 1 = num. */
+			res = __ras_eeprom_v3_write(control, buf, a, num);
+			if (res)
+				goto Out;
+			if (b >= ctx->ras_fri)
+				ctx->ras_fri = (b + 1) % ctx->ras_max_record_count;
+		} else {
+			u32 g0, g1;
+
+			/* b < a, which means, we write from
+			 * a to the end of the table, and from
+			 * the start of the table to b.
+			 */
+			g0 = ctx->ras_max_record_count - a;
+			g1 = b + 1;
+			res = __ras_eeprom_v3_write(control, buf, a, g0);
+			if (res)
+				goto Out;
+			res = __ras_eeprom_v3_write(control,
+						 buf + g0 * RAS_TABLE_RECORD_SIZE, 0, g1);
+			if (res)
+				goto Out;
+			ctx->ras_fri = g1 % ctx->ras_max_record_count;
+		}
+	}
+	ctx->ras_num_recs = 1 +
+		(ctx->ras_max_record_count + b - ctx->ras_fri)
+		% ctx->ras_max_record_count;
+Out:
+	kfree(buf);
+	return res;
+}
+
+static int ras_eeprom_v3_update_header(struct ras_eeprom_control *control)
+{
+	struct ras_core_context *ras_core = to_ras_core_context(control->mgr);
+	struct ras_eeprom_v3_ctx *ctx = control->eeprom_ip_ctx;
+	u8 *buf, *pp, csum;
+	u32 buf_size;
+	int record_count;
+	int res;
+
+	record_count = ras_umc_get_saved_eeprom_count(ras_core);
+	/* Modify the header if it exceeds.
+	 */
+	if (record_count > control->record_threshold_count) {
+		ctx->tbl_hdr.header = RAS_TABLE_HDR_BAD;
+		if (ctx->tbl_hdr.version >= RAS_TABLE_VER_V2_1) {
+			ctx->tbl_rai.rma_status = RAS_GPU_RETIRED__ECC_REACH_THRESHOLD;
+			ctx->tbl_rai.health_percent = 0;
+		}
+	}
+
+	if (ctx->tbl_hdr.version >= RAS_TABLE_VER_V2_1)
+		ctx->tbl_hdr.tbl_size = RAS_TABLE_HEADER_SIZE +
+					    RAS_TABLE_V2_1_INFO_SIZE +
+					    ctx->ras_num_recs * RAS_TABLE_RECORD_SIZE;
+	else
+		ctx->tbl_hdr.tbl_size = RAS_TABLE_HEADER_SIZE +
+					    ctx->ras_num_recs * RAS_TABLE_RECORD_SIZE;
+	ctx->tbl_hdr.checksum = 0;
+
+	buf_size = ctx->ras_num_recs * RAS_TABLE_RECORD_SIZE;
+	buf = kcalloc(ctx->ras_num_recs, RAS_TABLE_RECORD_SIZE, GFP_KERNEL);
+	if (!buf) {
+		RAS_DEV_ERR(ras_core->dev,
+			"allocating memory for table of size %d bytes failed\n",
+			ctx->tbl_hdr.tbl_size);
+		res = -ENOMEM;
+		goto Out;
+	}
+
+	res = ras_eeprom_xfer_read(ras_core,
+			ctx->ras_record_offset,
+			buf, buf_size);
+	if (res < 0) {
+		RAS_DEV_ERR(ras_core->dev,
+			"EEPROM failed reading records:%d\n", res);
+		goto Out;
+	} else if (res < buf_size) {
+		RAS_DEV_ERR(ras_core->dev,
+			"EEPROM read %d out of %d bytes\n", res, buf_size);
+		res = -EIO;
+		goto Out;
+	}
+
+	/**
+	 * bad page records have been stored in eeprom,
+	 * now calculate gpu health percent
+	 */
+	if (ctx->tbl_hdr.version >= RAS_TABLE_VER_V2_1 &&
+	    record_count <= control->record_threshold_count)
+		ctx->tbl_rai.health_percent = ((control->record_threshold_count -
+			record_count) * 100) / control->record_threshold_count;
+
+	/* Recalc the checksum.
+	 */
+	csum = 0;
+	for (pp = buf; pp < buf + buf_size; pp++)
+		csum += *pp;
+
+	csum += __calc_hdr_byte_sum(control);
+	if (ctx->tbl_hdr.version >= RAS_TABLE_VER_V2_1)
+		csum += __calc_ras_info_byte_sum(control);
+	/* avoid sign extension when assigning to "checksum" */
+	csum = -csum;
+	ctx->tbl_hdr.checksum = csum;
+	res = __write_table_header(control);
+	if (!res && ctx->tbl_hdr.version > RAS_TABLE_VER_V1)
+		res = __write_table_ras_info(control);
+Out:
+	kfree(buf);
+	return res;
+}
+
+/**
+ * ras_eeprom_v3_append -- append records to the EEPROM RAS table
+ * @ras_core: pointer to ras core context
+ * @record: array of records to append
+ * @num: number of records in @record array
+ *
+ * Append @num records to the table, calculate the checksum and write
+ * the table back to EEPROM. The maximum number of records that
+ * can be appended is between 1 and control->ras_max_record_count,
+ * regardless of how many records are already stored in the table.
+ *
+ * Return 0 on success or if EEPROM is not supported, -errno on error.
+ */
+static int ras_eeprom_v3_append(struct ras_core_context *ras_core,
+			   struct eeprom_umc_record *record, const u32 num)
+{
+	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
+	struct ras_eeprom_v3_ctx *ctx;
+	int res;
+
+	if (!control)
+		return -EINVAL;
+
+	ctx = control->eeprom_ip_ctx;
+	if (!ctx)
+		return -EINVAL;
+
+	if (num == 0) {
+		RAS_DEV_ERR(ras_core->dev, "will not append 0 records\n");
+		return -EINVAL;
+	} else if ((num + ctx->ras_num_recs) > ctx->ras_max_record_count) {
+		RAS_DEV_ERR(ras_core->dev,
+			"cannot append %d records than the size of table %d\n",
+			num, ctx->ras_max_record_count);
+		return -EINVAL;
+	}
+
+	mutex_lock(&ctx->ras_tbl_mutex);
+	res = ras_eeprom_v3_append_table(control, record, num);
+	if (!res)
+		res = ras_eeprom_v3_update_header(control);
+
+	mutex_unlock(&ctx->ras_tbl_mutex);
+
+	if (!res)
+		res = __check_ras_table(ras_core, control);
+
+	return res;
+}
+
+/**
+ * __ras_eeprom_v3_read -- read indexed from EEPROM into buffer
+ * @control: pointer to control structure
+ * @buf: pointer to buffer to read into
+ * @fri: first record index, start reading at this index, absolute index
+ * @num: number of records to read
+ *
+ * The caller must hold the table mutex in @control.
+ * Return 0 on success, -errno otherwise.
+ */
+static int __ras_eeprom_v3_read(struct ras_eeprom_control *control,
+			     u8 *buf, const u32 fri, const u32 num)
+{
+	struct ras_core_context *ras_core = to_ras_core_context(control->mgr);
+	struct ras_eeprom_v3_ctx *ctx = control->eeprom_ip_ctx;
+	u32 buf_size;
+	int res;
+
+	/* i2c may be unstable in gpu reset */
+	buf_size = num * RAS_TABLE_RECORD_SIZE;
+	res = ras_eeprom_xfer_read(ras_core,
+				RAS_INDEX_TO_OFFSET(ctx, fri),
+				buf, buf_size);
+	if (res < 0) {
+		RAS_DEV_ERR(ras_core->dev,
+			"Reading %d EEPROM table records error:%d\n", num, res);
+	} else if (res < buf_size) {
+		/* Short read, return error.
+		 */
+		RAS_DEV_ERR(ras_core->dev,
+			"Read %d records out of %d\n",
+			(res/RAS_TABLE_RECORD_SIZE), num);
+		res = -EIO;
+	} else {
+		res = 0;
+	}
+
+	return res;
+}
+
+static int ras_eeprom_v3_read(struct ras_core_context *ras_core,
+			struct eeprom_umc_record *record, u32 num)
+{
+	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
+	struct ras_eeprom_v3_ctx *ctx;
+	int i, res;
+	u8 *buf, *pp;
+	u32 g0, g1;
+
+	if (!control)
+		return -EINVAL;
+
+	ctx = control->eeprom_ip_ctx;
+	if (!ctx)
+		return -EINVAL;
+
+	if (num == 0) {
+		RAS_DEV_ERR(ras_core->dev, "will not read 0 records\n");
+		return -EINVAL;
+	} else if (num > ctx->ras_num_recs) {
+		RAS_DEV_ERR(ras_core->dev,
+			"too many records to read:%d available:%d\n",
+			num, ctx->ras_num_recs);
+		return -EINVAL;
+	}
+
+	buf = kcalloc(num, RAS_TABLE_RECORD_SIZE, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+
+	/* Determine how many records to read, from the first record
+	 * index, fri, to the end of the table, and from the beginning
+	 * of the table, such that the total number of records is
+	 * @num, and we handle wrap around when fri > 0 and
+	 * fri + num > RAS_MAX_RECORD_COUNT.
+	 *
+	 * First we compute the index of the last element
+	 * which would be fetched from each region,
+	 * g0 is in [fri, fri + num - 1], and
+	 * g1 is in [0, RAS_MAX_RECORD_COUNT - 1].
+	 * Then, if g0 < RAS_MAX_RECORD_COUNT, the index of
+	 * the last element to fetch, we set g0 to _the number_
+	 * of elements to fetch, @num, since we know that the last
+	 * indexed to be fetched does not exceed the table.
+	 *
+	 * If, however, g0 >= RAS_MAX_RECORD_COUNT, then
+	 * we set g0 to the number of elements to read
+	 * until the end of the table, and g1 to the number of
+	 * elements to read from the beginning of the table.
+	 */
+	g0 = ctx->ras_fri + num - 1;
+	g1 = g0 % ctx->ras_max_record_count;
+	if (g0 < ctx->ras_max_record_count) {
+		g0 = num;
+		g1 = 0;
+	} else {
+		g0 = ctx->ras_max_record_count - ctx->ras_fri;
+		g1 += 1;
+	}
+
+	mutex_lock(&ctx->ras_tbl_mutex);
+	res = __ras_eeprom_v3_read(control, buf, ctx->ras_fri, g0);
+	if (res)
+		goto Out;
+	if (g1) {
+		res = __ras_eeprom_v3_read(control,
+				buf + g0 * RAS_TABLE_RECORD_SIZE, 0, g1);
+		if (res)
+			goto Out;
+	}
+
+	res = 0;
+
+	/* Read up everything? Then transform.
+	 */
+	pp = buf;
+	for (i = 0; i < num; i++, pp += RAS_TABLE_RECORD_SIZE) {
+		__decode_table_record_from_buf(control, &record[i], pp);
+
+		/* update bad channel bitmap */
+		if ((record[i].mem_channel < BITS_PER_TYPE(control->bad_channel_bitmap)) &&
+		    !(control->bad_channel_bitmap & (1 << record[i].mem_channel))) {
+			control->bad_channel_bitmap |= 1 << record[i].mem_channel;
+			control->update_channel_flag = true;
+		}
+	}
+Out:
+	kfree(buf);
+	mutex_unlock(&ctx->ras_tbl_mutex);
+
+	return res;
+}
+
+/**
+ * __verify_ras_table_checksum -- verify the RAS EEPROM table checksum
+ * @control: pointer to control structure
+ *
+ * Check the checksum of the stored in EEPROM RAS table.
+ *
+ * Return 0 if the checksum is correct,
+ * positive if it is not correct, and
+ * -errno on I/O error.
+ */
+static int __verify_ras_table_checksum(struct ras_eeprom_control *control)
+{
+	struct ras_core_context *ras_core = to_ras_core_context(control->mgr);
+	struct ras_eeprom_v3_ctx *ctx = control->eeprom_ip_ctx;
+	int buf_size, res;
+	u8  csum, *buf, *pp;
+
+	if (!ctx)
+		return -EINVAL;
+
+	if (ctx->tbl_hdr.version >= RAS_TABLE_VER_V2_1)
+		buf_size = RAS_TABLE_HEADER_SIZE +
+			   RAS_TABLE_V2_1_INFO_SIZE +
+			   ctx->ras_num_recs * RAS_TABLE_RECORD_SIZE;
+	else
+		buf_size = RAS_TABLE_HEADER_SIZE +
+			   ctx->ras_num_recs * RAS_TABLE_RECORD_SIZE;
+
+	buf = kzalloc(buf_size, GFP_KERNEL);
+	if (!buf) {
+		RAS_DEV_ERR(ras_core->dev,
+			"Out of memory checking RAS table checksum.\n");
+		return -ENOMEM;
+	}
+
+	res = ras_eeprom_xfer_read(ras_core,
+				ctx->ras_header_offset,
+				buf, buf_size);
+	if (res < buf_size) {
+		RAS_DEV_ERR(ras_core->dev,
+			"Partial read for checksum, res:%d\n", res);
+		/* On partial reads, return -EIO.
+		 */
+		if (res >= 0)
+			res = -EIO;
+		goto Out;
+	}
+
+	csum = 0;
+	for (pp = buf; pp < buf + buf_size; pp++)
+		csum += *pp;
+Out:
+	kfree(buf);
+	return res < 0 ? res : csum;
+}
+
+static int __ras_table_init(struct ras_core_context *ras_core)
+{
+	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
+	struct ras_eeprom_v3_ctx *ctx;
+	unsigned char buf[RAS_TABLE_HEADER_SIZE] = { 0 };
+	struct ras_eeprom_v3_table_header *hdr;
+	int res;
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
+	hdr = &ctx->tbl_hdr;
+
+	ctx->ras_header_offset = RAS_HDR_START;
+	ctx->ras_info_offset = RAS_TABLE_V2_1_INFO_START;
+
+	/* Read the table header from EEPROM address */
+	res = ras_eeprom_xfer_read(ras_core,
+				ctx->ras_header_offset,
+				buf, RAS_TABLE_HEADER_SIZE);
+	if (res < RAS_TABLE_HEADER_SIZE) {
+		RAS_DEV_ERR(ras_core->dev,
+			"Failed to read EEPROM table header, res:%d\n", res);
+		return res >= 0 ? -EIO : res;
+	}
+
+	__decode_table_header_from_buf(hdr, buf);
+
+	if (hdr->header != RAS_TABLE_HDR_VAL &&
+	    hdr->header != RAS_TABLE_HDR_BAD) {
+		RAS_DEV_INFO(ras_core->dev, "Creating a new EEPROM table");
+		return ras_eeprom_v3_reset_table(ras_core);
+	}
+
+	switch (hdr->version) {
+	case RAS_TABLE_VER_V2_1:
+	case RAS_TABLE_VER_V3:
+		if (hdr->tbl_size < RAS_TABLE_HEADER_SIZE + RAS_TABLE_V2_1_INFO_SIZE) {
+			RAS_DEV_ERR(ras_core->dev,
+				"RAS header invalid, tbl_size %u smaller than minimum %u, resetting table\n",
+				hdr->tbl_size,
+				RAS_TABLE_HEADER_SIZE + RAS_TABLE_V2_1_INFO_SIZE);
+			return ras_eeprom_v3_reset_table(ras_core);
+		}
+		ctx->ras_num_recs = RAS_NUM_RECS_V2_1(hdr);
+		ctx->ras_record_offset = RAS_RECORD_START_V2_1;
+		ctx->ras_max_record_count = RAS_MAX_RECORD_COUNT_V2_1;
+		break;
+	case RAS_TABLE_VER_V1:
+		if (hdr->tbl_size < RAS_TABLE_HEADER_SIZE) {
+			RAS_DEV_ERR(ras_core->dev,
+				"RAS header invalid, tbl_size %u smaller than minimum %u, resetting table\n",
+				hdr->tbl_size, RAS_TABLE_HEADER_SIZE);
+			return ras_eeprom_v3_reset_table(ras_core);
+		}
+		ctx->ras_num_recs = RAS_NUM_RECS(hdr);
+		ctx->ras_record_offset = RAS_RECORD_START;
+		ctx->ras_max_record_count = RAS_MAX_RECORD_COUNT;
+		break;
+	default:
+		RAS_DEV_ERR(ras_core->dev,
+			"RAS header invalid, unsupported version: %u",
+			hdr->version);
+		return -EINVAL;
+	}
+
+	if (ctx->ras_num_recs > ctx->ras_max_record_count) {
+		RAS_DEV_ERR(ras_core->dev,
+			"RAS header invalid, records in header: %u max allowed :%u",
+			ctx->ras_num_recs, ctx->ras_max_record_count);
+		return -EINVAL;
+	}
+
+	ctx->ras_fri = RAS_OFFSET_TO_INDEX(ctx, hdr->first_rec_offset);
+	if (hdr->first_rec_offset < ctx->ras_record_offset ||
+	    ctx->ras_fri >= ctx->ras_max_record_count) {
+		RAS_DEV_ERR(ras_core->dev,
+			"RAS header invalid, ras_fri: %u, first_rec_offset:0x%x",
+			ctx->ras_fri, hdr->first_rec_offset);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static int ras_eeprom_v3_init(struct ras_core_context *ras_core,
+		   struct ras_eeprom_param *param)
+{
+	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
+	int ret;
+
+	if (!control)
+		return -EINVAL;
+
+	ret = __ras_table_init(ras_core);
+	if (ret)
+		return ret;
+
+	ret = __check_ras_table(ras_core, control);
+	if (ret)
+		RAS_DEV_WARN(ras_core->dev, "Invalid eeprom ras table! ret: %d\n", ret);
+
+	return 0;
+}
+
+static int ras_eeprom_v3_fini(struct ras_core_context *ras_core)
+{
+	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
+	struct ras_eeprom_v3_ctx *ctx;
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
+static int ras_eeprom_v3_get_record_count(struct ras_core_context *ras_core)
+{
+	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
+	struct ras_eeprom_v3_ctx *ctx;
+
+	if (!control)
+		return -EINVAL;
+
+	ctx = control->eeprom_ip_ctx;
+	if (!ctx)
+		return -EINVAL;
+
+	return ctx->ras_num_recs;
+}
+
+static int ras_eeprom_v3_get_records(struct ras_core_context *ras_core, u32 start,
+		struct eeprom_umc_record *record, u32 num)
+{
+	if (!record)
+		return -EINVAL;
+
+	return ras_eeprom_v3_read(ras_core, record, num);
+}
+
+static int __check_ras_table(struct ras_core_context *ras_core,
+			struct ras_eeprom_control *control)
+{
+	struct ras_eeprom_v3_ctx *ctx = control->eeprom_ip_ctx;
+	int res = 0;
+
+	if (!ctx)
+		return -EINVAL;
+
+	mutex_lock(&ctx->ras_tbl_mutex);
+	res = __verify_ras_table_checksum(control);
+	/* Update RAS table status only after an actual table
+	 * validation has been performed.
+	 */
+	if (res >= 0)
+		ctx->ras_tbl_status_ok = res ? false : true;
+	mutex_unlock(&ctx->ras_tbl_mutex);
+	if (res) {
+		RAS_DEV_ERR(ras_core->dev,
+			"RAS table validation failed! ret: %d\n", res);
+
+		if (res > 0)
+			res = -EFAULT;
+	}
+
+	return res;
+}
+
+static void __get_eeprom_status(struct ras_core_context *ras_core,
+		u32 *status, bool fast_mode)
+{
+	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
+	struct ras_eeprom_v3_ctx *ctx;
+	struct ras_eeprom_v3_table_header *hdr;
+
+	if (!control)
+		return;
+
+	ctx = control->eeprom_ip_ctx;
+	if (!ctx)
+		return;
+
+	hdr = &ctx->tbl_hdr;
+	if (!ctx->ras_tbl_status_ok)
+		*status = RAS_EEPROM_FAULT;
+	else if (hdr->header == RAS_TABLE_HDR_VAL)
+		*status = RAS_EEPROM_OK;
+	else if (hdr->header == RAS_TABLE_HDR_BAD)
+		*status = RAS_EEPROM_LOCKED;
+	else
+		*status = RAS_EEPROM_UNKNOWN;
+}
+
+static int ras_eeprom_v3_get_eeprom_info(struct ras_core_context *ras_core,
+		struct ras_eeprom_info *eeprom_info, bool fast_mode)
+{
+	struct ras_eeprom_control *ctl = ras_core->eeprom_mgr.ras_eeprom;
+	struct ras_eeprom_v3_ctx *ctx;
+	struct ras_eeprom_v3_table_header *hdr;
+
+	if (!ctl || !eeprom_info)
+		return -EINVAL;
+
+	ctx = ctl->eeprom_ip_ctx;
+	if (!ctx)
+		return -EINVAL;
+
+	hdr = &ctx->tbl_hdr;
+	__get_eeprom_status(ras_core, &eeprom_info->eeprom_status, fast_mode);
+	eeprom_info->record_format_version = hdr->version;
+	eeprom_info->record_count = ctx->ras_num_recs;
+	eeprom_info->max_record_count = ctx->ras_max_record_count;
+	eeprom_info->bad_channel_bitmap = ctl->bad_channel_bitmap;
+
+	return 0;
+}
+
+static int ras_eeprom_v3_unlock(struct ras_core_context *ras_core)
+{
+	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
+	int ret;
+
+	if (!control)
+		return -EINVAL;
+
+	ret = __check_ras_table(ras_core, control);
+	if (ret)
+		return ret;
+
+	return ras_eeprom_v3_correct_header_tag(control, RAS_TABLE_HDR_VAL);
+}
+
+struct ras_eeprom_ip_func ras_drv_eeprom_ops_v3 = {
+	.init = ras_eeprom_v3_init,
+	.fini = ras_eeprom_v3_fini,
+	.reset_table = ras_eeprom_v3_reset_table,
+	.get_records = ras_eeprom_v3_get_records,
+	.append_records = ras_eeprom_v3_append,
+	.get_record_count = ras_eeprom_v3_get_record_count,
+	.get_eeprom_info = ras_eeprom_v3_get_eeprom_info,
+	.unlock_eeprom = ras_eeprom_v3_unlock,
+};
diff --git a/drivers/gpu/drm/amd/ras/core/eeprom_v3.h b/drivers/gpu/drm/amd/ras/core/eeprom_v3.h
new file mode 100644
index 000000000000..a4dbdb80f80d
--- /dev/null
+++ b/drivers/gpu/drm/amd/ras/core/eeprom_v3.h
@@ -0,0 +1,86 @@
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
+#ifndef __EEPROM_V3_H__
+#define __EEPROM_V3_H__
+#include "eeprom.h"
+
+#define RAS_TABLE_VER_V1           0x00010000
+#define RAS_TABLE_VER_V2_1         0x00021000
+#define RAS_TABLE_VER_V3           0x00030000
+
+struct ras_eeprom_v3_table_header {
+	uint32_t header;
+	uint32_t version;
+	uint32_t first_rec_offset;
+	uint32_t tbl_size;
+	uint32_t checksum;
+} __packed;
+
+struct ras_eeprom_v3_table_ras_info {
+	u8  rma_status;
+	u8  health_percent;
+	u16 ecc_page_threshold;
+	u32 padding[64 - 1];
+} __packed;
+
+struct ras_eeprom_v3_ctx {
+	struct ras_eeprom_v3_table_header tbl_hdr;
+	struct ras_eeprom_v3_table_ras_info tbl_rai;
+
+	/* The byte offset off of @i2c_address
+	 * where the table header is found,
+	 * and where the records start--always
+	 * right after the header.
+	 */
+	u32 ras_header_offset;
+	u32 ras_info_offset;
+	u32 ras_record_offset;
+
+	/* Number of records in the table.
+	 */
+	u32 ras_num_recs;
+
+	/* Maximum possible number of records
+	 * we could store, i.e. the maximum capacity
+	 * of the table.
+	 */
+	u32 ras_max_record_count;
+
+	/* First record index to read, 0-based.
+	 * Range is [0, num_recs-1]. This is
+	 * an absolute index, starting right after
+	 * the table header.
+	 */
+	u32 ras_fri;
+
+	/* Protect table access via this mutex.
+	 */
+	struct mutex ras_tbl_mutex;
+
+	bool ras_tbl_status_ok;
+};
+
+extern struct ras_eeprom_ip_func ras_drv_eeprom_ops_v3;
+#endif
-- 
2.43.0

