Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 807FA606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=W1VMLa7+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F05E10E322;
	Mon, 21 Dec 2026 06:48:59 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011056.outbound.protection.outlook.com [40.107.208.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D146E10E307
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:48:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hJTfDQEgEeaUP27w4akjUGru+vsZThIuOdGCTWJNkCvpMkC701NpwBCzBgMEjlozlc+TPKjou5qwFLEZKaK734NZZcgizuXqgZuMLzcJ6UXv466WqnUKQfP3sEfKMRsj+3yTAUDxuNkGb2Tv+EZ9wHveYbE4NjDTPsRMm2231rTFjFwRSGMl6k959HBA0aS2x8AcD4Jk9nlTiiihBgAe5SFFTFXipR4pf6fiuHeRkZcnk9/KjVuN1F6Nz9bBcYk5A120gMX/uUfB6GSFv78SOlSF9Uv9bIB7IxwoYJvnzGxDyhcfW6T22WDsGGov61PqZJegGXdXZm/OE/L20nNMbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NwyOOF3dcdEdw6NGi6m9DHtAPpNEY/BoTEEIBFNdiUo=;
 b=MLAwnAZWM23Td5z4hzObJF8kaQGQpj4V92C4WKdn/AgHlrxSit/lxAgVJX07nfiEvOj0K3WQ4NGCfe7ulH87zp6pTEpnxSc6fhPoisiGvWIuwV/duzVFwZXRm/iIqpkWn8hoSvdxrAXZ+T1oEL/ETUyx938IhgqVahbiYKGVQUO5ppSZAP7LtNlM3I3DV0HycJw7US1I/zYszA/Wef3FFWwSJvAiqkN4HGQhg10pAQM2IrCOsANcfckS2ArdhjK+3VjPk0WLJfsXaYPnqcdyam3Wf9pA6WRO4nZzLxBazFGyVanqXrqaQeVLR8BrrlzgQ6h6sHSMIcpob03pdcWBvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NwyOOF3dcdEdw6NGi6m9DHtAPpNEY/BoTEEIBFNdiUo=;
 b=W1VMLa7+gs9Wcpxm6/5KbPMQC70sJZc7oERL2iKeg5S0hfQNeP+0I5CcuFye+ocwaRRwr2EwzgNk3NuuyQpB+78K2h4/Z98MahtgeTTrCXR0wcw4OxLJfDY1JrzIvdCHQQjG40OeERi5MdfYqic4A5EFBU+FYcWctBiluBJmEhg=
Received: from DM6PR03CA0099.namprd03.prod.outlook.com (2603:10b6:5:333::32)
 by DM6PR12MB4281.namprd12.prod.outlook.com (2603:10b6:5:21e::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 06:48:47 +0000
Received: from DS2PEPF00007105.namprd05.prod.outlook.com
 (2603:10b6:5:333:cafe::2a) by DM6PR03CA0099.outlook.office365.com
 (2603:10b6:5:333::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 06:48:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00007105.mail.protection.outlook.com (10.167.23.68) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:48:47 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:48:44 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>, Tao Zhou <tao.zhou1@amd.com>
Subject: [PATCH 01/30] drm/amd/ras: Refactor EEPROM table ops to support
 multiple layouts
Date: Mon, 21 Dec 2026 14:47:33 +0800
Message-ID: <20261221064803.1501415-1-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00007105:EE_|DM6PR12MB4281:EE_
X-MS-Office365-Filtering-Correlation-Id: c5cafd0d-cfc9-451d-6002-08df5f2e769a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|18002099003|10067099003|261021123027099003|261021121427099003|261021130227099003|261026140227099003|261021135927099003|261026121527099003|261026130827099003|261026135527099003|261022105027099003|261022075727099003|261022115727099003|261009221227099003|261009223027099003|261022113327099003|261021133027099003|261028144727099003|261102123227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 0LevKlxdZOXZRjNyFDF1KMIW1KSK8NFJ15NRIGB2dN4SecwLDQWO+9to+a3YsAKarfQlCsQu1z81vXOrAmOv+s51Zn8mPeHXCMZ6npuQBQ8/UB82jFadR+N+10LjM7F20V+oKcATH3UcHa6O3yDLfhnAndls90kiPwnPj7pA0mOdA7fmux3HZRzXa7lysnceHaCeZsMcdgYWcabViYxn4ZcyMTNG7OvwalYLwYbjkg4v/QQa7ZQxDemE8LTFsT/WCctfol5aHCv2PpFTIzdGqZn9WNZJUlpQaBk9rGDcnLf8HjEEe5dNkR7BRLon+Z8s3PJ4F485bSarmkknVBQ0xzbkEkZYjkKxFg3QDDT09jqZrhrVyjOLnLMOLcbORGFL/hM2LBHUXnje7vFNXjrNSFqC3hsSoyNxUhQM7m3Ws3NiRNO/y050J7PpZzu2he4oD6KFkYWcXux6LxBSjmVrLZ5jTwSUmtTK4aMy5jCMoBNfhG1kpret7nsIzhrnuBee0GNcHG9Qqgw8zXmygLDALP8BcrLh39Sz2+8WCfXT0kX7VVYNwPB4rVwru3ZvSMigYMHR7qe4xSKry9pFMANZ3HMlld6cfwXeXLCLAjnOuqcjELpp6cXjm3oztlkqi1apj7xOxdRKaq7O4wL/rDd7CFWX1vfI68OqIbEBSxmMdhEKoPszMmbil/c2gDz4cr3hfNumZEjpXHtV4Bkx6NDdoA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261021130227099003)(261026140227099003)(261021135927099003)(261026121527099003)(261026130827099003)(261026135527099003)(261022105027099003)(261022075727099003)(261022115727099003)(261009221227099003)(261009223027099003)(261022113327099003)(261021133027099003)(261028144727099003)(261102123227099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ImQJyVnjv8rA5qU89bF9CjFrIKxUxHs3oJ9OutxVeSSu+zEhY9fg81xqjnotjp27RmIZaP8LssMoOMIJjS63pIxPyrO8BGQKbMpWK2hitINI6Hp+B0oYjRcvNS0g5sDbmguGtqAsitLh0kKwTmjz6V/Kcb+xayTcVPO+Vq7krdUJEpGb6dLIO6a6kMt4DFIC9biVoN1asfhyzyOjseIFZ4KSL+Z6M+MEBwpe9oRdFpwyAfMJBHRgUiDAl/NBZQGFoAeJx1Mv6LxhV/znljHpA8ZHD94Xgw1DZy26gRGQ0XMTLFDZT1HJ7Y+1o6JOOnY2ktE8oVHmxS2RXTO+xi39UT4qcx2anq46T55WM+rfTwsR2XQDyIPjWmBqwRODTY9CdoWLucPYwra/VTJZTiiEVQDpu93jOUgYe8j8/Pqd7eebrsJAK0mNPCUsa9XG+9/d
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:48:47.2051 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c5cafd0d-cfc9-451d-6002-08df5f2e769a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007105.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4281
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

Refactor and split the existing EEPROM RAS table implementation by
defining a set of IP operation interfaces.

Signed-off-by: YiPeng Chai <YiPeng.Chai@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 .../gpu/drm/amd/amdgpu/amdgpu_ras_eeprom.c    |   74 +-
 drivers/gpu/drm/amd/ras/core/eeprom.c         | 1104 ++---------------
 drivers/gpu/drm/amd/ras/core/eeprom.h         |   72 +-
 3 files changed, 96 insertions(+), 1154 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras_eeprom.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras_eeprom.c
index f078e6ebfa50..b9417c89029a 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras_eeprom.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras_eeprom.c
@@ -1265,79 +1265,7 @@ amdgpu_ras_debugfs_table_read_uniras(struct amdgpu_device *adev,
 				     char __user *buf,
 				     size_t size, loff_t *pos)
 {
-	struct amdgpu_ras_mgr *ras_mgr = amdgpu_ras_mgr_get_context(adev);
-	struct ras_core_context *ras_core = ras_mgr ? ras_mgr->ras_core : NULL;
-	struct eeprom_umc_record *records = NULL;
-	struct ras_eeprom_control *control;
-	size_t bufsz, len = 0;
-	u32 num_recs;
-	char *kbuf;
-	ssize_t res;
-	int i;
-
-	if (!ras_core)
-		return 0;
-
-	/* pmfw manages eeprom data by itself */
-	if (ras_eeprom_mgr_fw_record_enabled(ras_core))
-		return 0;
-
-	control = ras_core->eeprom_mgr.ras_eeprom;
-	num_recs = ras_eeprom_mgr_get_record_count(ras_core);
-
-	bufsz = strlen(tbl_hdr_str) + tbl_hdr_fmt_size +
-		strlen(rec_hdr_str) + (size_t)rec_hdr_fmt_size * num_recs + 1;
-
-	kbuf = kvmalloc(bufsz, GFP_KERNEL);
-	if (!kbuf)
-		return -ENOMEM;
-
-	if (num_recs) {
-		records = kvcalloc(num_recs, sizeof(*records), GFP_KERNEL);
-		if (!records) {
-			res = -ENOMEM;
-			goto out;
-		}
-
-		res = ras_eeprom_mgr_get_records(ras_core, 0, records, num_recs);
-		if (res)
-			goto out;
-	}
-
-	len += scnprintf(kbuf + len, bufsz - len, "%s", tbl_hdr_str);
-	len += scnprintf(kbuf + len, bufsz - len, tbl_hdr_fmt,
-				 control->tbl_hdr.header,
-				 control->tbl_hdr.version,
-				 control->tbl_hdr.first_rec_offset,
-				 control->tbl_hdr.tbl_size,
-				 control->tbl_hdr.checksum);
-	len += scnprintf(kbuf + len, bufsz - len, "%s", rec_hdr_str);
-
-	for (i = 0; i < num_recs; i++) {
-		u32 ai = RAS_RI_TO_AI(control, i);
-		int et = records[i].err_type;
-		const char *ets = (et >= 0 && et < AMDGPU_RAS_EEPROM_ERR_COUNT) ?
-				  record_err_type_str[et] : "na";
-
-		len += scnprintf(kbuf + len, bufsz - len, rec_hdr_fmt,
-				 i,
-				 RAS_INDEX_TO_OFFSET(control, ai),
-				 ets,
-				 records[i].bank,
-				 records[i].ts,
-				 records[i].offset,
-				 records[i].mem_channel,
-				 records[i].mcumc_id,
-				 records[i].retired_row_pfn);
-	}
-
-	res = simple_read_from_buffer(buf, size, pos, kbuf, len);
-
-out:
-	kvfree(records);
-	kvfree(kbuf);
-
-	return res;
+	return 0;
 }
 
 static ssize_t
diff --git a/drivers/gpu/drm/amd/ras/core/eeprom.c b/drivers/gpu/drm/amd/ras/core/eeprom.c
index cfefbe848033..170442a674a8 100644
--- a/drivers/gpu/drm/amd/ras/core/eeprom.c
+++ b/drivers/gpu/drm/amd/ras/core/eeprom.c
@@ -25,138 +25,25 @@
 #include "eeprom.h"
 #include "ras.h"
 
-/* These are memory addresses as would be seen by one or more EEPROM
- * chips strung on the I2C bus, usually by manipulating pins 1-3 of a
- * set of EEPROM devices. They form a continuous memory space.
- *
- * The I2C device address includes the device type identifier, 1010b,
- * which is a reserved value and indicates that this is an I2C EEPROM
- * device. It also includes the top 3 bits of the 19 bit EEPROM memory
- * address, namely bits 18, 17, and 16. This makes up the 7 bit
- * address sent on the I2C bus with bit 0 being the direction bit,
- * which is not represented here, and sent by the hardware directly.
- *
- * For instance,
- *   50h = 1010000b => device type identifier 1010b, bits 18:16 = 000b, address 0.
- *   54h = 1010100b => --"--, bits 18:16 = 100b, address 40000h.
- *   56h = 1010110b => --"--, bits 18:16 = 110b, address 60000h.
- * Depending on the size of the I2C EEPROM device(s), bits 18:16 may
- * address memory in a device or a device on the I2C bus, depending on
- * the status of pins 1-3.
- *
- * The RAS table lives either at address 0 or address 40000h of EEPROM.
- */
-#define EEPROM_I2C_MADDR_0      0x0
-#define EEPROM_I2C_MADDR_4      0x40000
-
-#define EEPROM_PAGE_BITS   8
-#define EEPROM_PAGE_SIZE   (1U << EEPROM_PAGE_BITS)
-#define EEPROM_PAGE_MASK   (EEPROM_PAGE_SIZE - 1)
-
+/* Number of bytes used to address a byte within the EEPROM device. */
 #define EEPROM_OFFSET_SIZE 2
-#define MAKE_I2C_ADDR(_aa) ((0xA << 3) | (((_aa) >> 16) & 0xF))
-
-/*
- * The 2 macros bellow represent the actual size in bytes that
- * those entities occupy in the EEPROM memory.
- * RAS_TABLE_RECORD_SIZE is different than sizeof(eeprom_umc_record) which
- * uses uint64 to store 6b fields such as retired_page.
- */
-#define RAS_TABLE_HEADER_SIZE   20
-#define RAS_TABLE_RECORD_SIZE   24
-
-/* Table hdr is 'AMDR' */
-#define RAS_TABLE_HDR_VAL       0x414d4452
-
-/* Bad GPU tag ‘BADG’ */
-#define RAS_TABLE_HDR_BAD       0x42414447
-
-/*
- * EEPROM Table structure v1
- * ---------------------------------
- * |                               |
- * |     EEPROM TABLE HEADER       |
- * |      ( size 20 Bytes )        |
- * |                               |
- * ---------------------------------
- * |                               |
- * |    BAD PAGE RECORD AREA       |
- * |                               |
- * ---------------------------------
- */
-
-/* Assume 2-Mbit size EEPROM and take up the whole space. */
-#define RAS_TBL_SIZE_BYTES      (256 * 1024)
-#define RAS_TABLE_START         0
-#define RAS_HDR_START           RAS_TABLE_START
-#define RAS_RECORD_START        (RAS_HDR_START + RAS_TABLE_HEADER_SIZE)
-#define RAS_MAX_RECORD_COUNT    ((RAS_TBL_SIZE_BYTES - RAS_TABLE_HEADER_SIZE) \
-				 / RAS_TABLE_RECORD_SIZE)
-
-/*
- * EEPROM Table structrue v2.1
- * ---------------------------------
- * |                               |
- * |     EEPROM TABLE HEADER       |
- * |      ( size 20 Bytes )        |
- * |                               |
- * ---------------------------------
- * |                               |
- * |     EEPROM TABLE RAS INFO     |
- * | (available info size 4 Bytes) |
- * |  ( reserved size 252 Bytes )  |
- * |                               |
- * ---------------------------------
- * |                               |
- * |     BAD PAGE RECORD AREA      |
- * |                               |
- * ---------------------------------
- */
-
-/* EEPROM Table V2_1 */
-#define RAS_TABLE_V2_1_INFO_SIZE       256
-#define RAS_TABLE_V2_1_INFO_START      RAS_TABLE_HEADER_SIZE
-#define RAS_RECORD_START_V2_1          (RAS_HDR_START + RAS_TABLE_HEADER_SIZE + \
-					RAS_TABLE_V2_1_INFO_SIZE)
-#define RAS_MAX_RECORD_COUNT_V2_1      ((RAS_TBL_SIZE_BYTES - RAS_TABLE_HEADER_SIZE - \
-					RAS_TABLE_V2_1_INFO_SIZE) \
-					/ RAS_TABLE_RECORD_SIZE)
-
-/* Given a zero-based index of an EEPROM RAS record, yields the EEPROM
- * offset off of RAS_TABLE_START.  That is, this is something you can
- * add to control->i2c_address, and then tell I2C layer to read
- * from/write to there. _N is the so called absolute index,
- * because it starts right after the table header.
- */
-#define RAS_INDEX_TO_OFFSET(_C, _N) ((_C)->ras_record_offset + \
-				     (_N) * RAS_TABLE_RECORD_SIZE)
-
-#define RAS_OFFSET_TO_INDEX(_C, _O) (((_O) - \
-				      (_C)->ras_record_offset) / RAS_TABLE_RECORD_SIZE)
-
-/* Given a 0-based relative record index, 0, 1, 2, ..., etc., off
- * of "fri", return the absolute record index off of the end of
- * the table header.
- */
-#define RAS_RI_TO_AI(_C, _I) (((_I) + (_C)->ras_fri) % \
-			      (_C)->ras_max_record_count)
-
-#define RAS_NUM_RECS(_tbl_hdr) \
-	(((_tbl_hdr)->tbl_size < RAS_TABLE_HEADER_SIZE) ? 0u : \
-	 (((_tbl_hdr)->tbl_size - RAS_TABLE_HEADER_SIZE) / RAS_TABLE_RECORD_SIZE))
-
-#define RAS_NUM_RECS_V2_1(_tbl_hdr) \
-	(((_tbl_hdr)->tbl_size < RAS_TABLE_HEADER_SIZE + \
-	  RAS_TABLE_V2_1_INFO_SIZE) ? 0u : \
-	 (((_tbl_hdr)->tbl_size - RAS_TABLE_HEADER_SIZE - \
-	   RAS_TABLE_V2_1_INFO_SIZE) / RAS_TABLE_RECORD_SIZE))
 
 #define to_ras_core_context(x) (container_of(x, struct ras_core_context, eeprom_mgr))
 
-static int __check_ras_table(struct ras_core_context *ras_core,
-			struct ras_eeprom_control *control);
+static const struct ras_eeprom_ip_func *ras_eeprom_get_ip_func(
+			struct ras_core_context *ras_core, uint32_t ip_version)
+{
+	switch (ip_version) {
+	default:
+		RAS_DEV_ERR(ras_core->dev,
+			"EEPROM ip version(0x%x) is not supported!\n", ip_version);
+		break;
+	}
 
-static bool __get_eeprom_i2c_addr(struct ras_core_context *ras_core,
+	return NULL;
+}
+
+static bool check_eeprom_i2c_config(struct ras_core_context *ras_core,
 				  struct ras_eeprom_control *control)
 {
 	if (!control->i2c_address) {
@@ -242,839 +129,22 @@ static int __eeprom_xfer(struct ras_core_context *ras_core, u32 eeprom_addr,
 	return res;
 }
 
-static int __eeprom_read(struct ras_core_context *ras_core,
-			      u32 eeprom_addr, u8 *eeprom_buf, u32 bytes)
-{
-	return __eeprom_xfer(ras_core, eeprom_addr,
-			   eeprom_buf, bytes, true);
-}
-
-static int __eeprom_write(struct ras_core_context *ras_core,
-			       u32 eeprom_addr, u8 *eeprom_buf, u32 bytes)
-{
-	return __eeprom_xfer(ras_core, eeprom_addr,
-			   eeprom_buf, bytes, false);
-}
-
-static void
-__encode_table_header_to_buf(struct ras_eeprom_table_header *hdr,
-			     unsigned char *buf)
-{
-	__le32 *pp = (__le32 *)buf;
-
-	pp[0] = cpu_to_le32(hdr->header);
-	pp[1] = cpu_to_le32(hdr->version);
-	pp[2] = cpu_to_le32(hdr->first_rec_offset);
-	pp[3] = cpu_to_le32(hdr->tbl_size);
-	pp[4] = cpu_to_le32(hdr->checksum);
-}
-
-static void
-__decode_table_header_from_buf(struct ras_eeprom_table_header *hdr,
-			       unsigned char *buf)
-{
-	__le32 *pp = (__le32 *)buf;
-
-	hdr->header	      = le32_to_cpu(pp[0]);
-	hdr->version	      = le32_to_cpu(pp[1]);
-	hdr->first_rec_offset = le32_to_cpu(pp[2]);
-	hdr->tbl_size	      = le32_to_cpu(pp[3]);
-	hdr->checksum	      = le32_to_cpu(pp[4]);
-}
-
-static int __write_table_header(struct ras_eeprom_control *control)
-{
-	u8 buf[RAS_TABLE_HEADER_SIZE];
-	struct ras_core_context *ras_core = to_ras_core_context(control->mgr);
-	int res;
-
-	memset(buf, 0, sizeof(buf));
-	__encode_table_header_to_buf(&control->tbl_hdr, buf);
-
-	/* i2c may be unstable in gpu reset */
-	res = __eeprom_write(ras_core,
-				  control->i2c_address +
-				  control->ras_header_offset,
-				  buf, RAS_TABLE_HEADER_SIZE);
-
-	if (res < 0) {
-		RAS_DEV_ERR(ras_core->dev,
-			"Failed to write EEPROM table header:%d\n", res);
-	} else if (res < RAS_TABLE_HEADER_SIZE) {
-		RAS_DEV_ERR(ras_core->dev,
-			"Short write:%d out of %d\n", res, RAS_TABLE_HEADER_SIZE);
-		res = -EIO;
-	} else {
-		res = 0;
-	}
-
-	return res;
-}
-
-static void
-__encode_table_ras_info_to_buf(struct ras_eeprom_table_ras_info *rai,
-			       unsigned char *buf)
-{
-	__le32 *pp = (__le32 *)buf;
-	u32 tmp;
-
-	tmp = ((uint32_t)(rai->rma_status) & 0xFF) |
-	      (((uint32_t)(rai->health_percent) << 8) & 0xFF00) |
-	      (((uint32_t)(rai->ecc_page_threshold) << 16) & 0xFFFF0000);
-	pp[0] = cpu_to_le32(tmp);
-}
-
-static int __write_table_ras_info(struct ras_eeprom_control *control)
-{
-	struct ras_core_context *ras_core = to_ras_core_context(control->mgr);
-	u8 *buf;
-	int res;
-
-	buf = kzalloc(RAS_TABLE_V2_1_INFO_SIZE, GFP_KERNEL);
-	if (!buf) {
-		RAS_DEV_ERR(ras_core->dev,
-			"Failed to alloc buf to write table ras info\n");
-		return -ENOMEM;
-	}
-
-	__encode_table_ras_info_to_buf(&control->tbl_rai, buf);
-
-	/* i2c may be unstable in gpu reset */
-	res = __eeprom_write(ras_core,
-				  control->i2c_address +
-				  control->ras_info_offset,
-				  buf, RAS_TABLE_V2_1_INFO_SIZE);
-
-	if (res < 0) {
-		RAS_DEV_ERR(ras_core->dev,
-			"Failed to write EEPROM table ras info:%d\n", res);
-	} else if (res < RAS_TABLE_V2_1_INFO_SIZE) {
-		RAS_DEV_ERR(ras_core->dev,
-			"Short write:%d out of %d\n", res, RAS_TABLE_V2_1_INFO_SIZE);
-		res = -EIO;
-	} else {
-		res = 0;
-	}
-
-	kfree(buf);
-
-	return res;
-}
-
-static u8 __calc_hdr_byte_sum(const struct ras_eeprom_control *control)
-{
-	int ii;
-	u8  *pp, csum;
-	u32 sz;
-
-	/* Header checksum, skip checksum field in the calculation */
-	sz = sizeof(control->tbl_hdr) - sizeof(control->tbl_hdr.checksum);
-	pp = (u8 *) &control->tbl_hdr;
-	csum = 0;
-	for (ii = 0; ii < sz; ii++, pp++)
-		csum += *pp;
-
-	return csum;
-}
-
-static u8 __calc_ras_info_byte_sum(const struct ras_eeprom_control *control)
-{
-	int ii;
-	u8  *pp, csum;
-	u32 sz;
-
-	sz = sizeof(control->tbl_rai);
-	pp = (u8 *) &control->tbl_rai;
-	csum = 0;
-	for (ii = 0; ii < sz; ii++, pp++)
-		csum += *pp;
-
-	return csum;
-}
-
-static int ras_eeprom_correct_header_tag(
-	struct ras_eeprom_control *control,
-	uint32_t header)
-{
-	struct ras_eeprom_table_header *hdr = &control->tbl_hdr;
-	u8 *hh;
-	int res;
-	u8 csum;
-
-	csum = -hdr->checksum;
-
-	hh = (void *) &hdr->header;
-	csum -= (hh[0] + hh[1] + hh[2] + hh[3]);
-	hh = (void *) &header;
-	csum += hh[0] + hh[1] + hh[2] + hh[3];
-	csum = -csum;
-	mutex_lock(&control->ras_tbl_mutex);
-	hdr->header = header;
-	hdr->checksum = csum;
-	res = __write_table_header(control);
-	mutex_unlock(&control->ras_tbl_mutex);
-
-	return res;
-}
-
-static void ras_set_eeprom_table_version(struct ras_eeprom_control *control)
-{
-	struct ras_eeprom_table_header *hdr = &control->tbl_hdr;
-
-	hdr->version = RAS_TABLE_VER_V3;
-}
-
-static int ras_eeprom_reset_table(struct ras_core_context *ras_core)
+int ras_eeprom_xfer_read(struct ras_core_context *ras_core,
+			      u32 eeprom_addr, void *eeprom_buf, u32 bytes)
 {
 	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
-	struct ras_eeprom_table_header *hdr = &control->tbl_hdr;
-	struct ras_eeprom_table_ras_info *rai = &control->tbl_rai;
-	u8 csum;
-	int res;
-
-	mutex_lock(&control->ras_tbl_mutex);
-
-	hdr->header = RAS_TABLE_HDR_VAL;
-	ras_set_eeprom_table_version(control);
-
-	if (hdr->version >= RAS_TABLE_VER_V2_1) {
-		hdr->first_rec_offset = RAS_RECORD_START_V2_1;
-		hdr->tbl_size = RAS_TABLE_HEADER_SIZE +
-				RAS_TABLE_V2_1_INFO_SIZE;
-		rai->rma_status = RAS_GPU_HEALTH_USABLE;
-		/**
-		 * GPU health represented as a percentage.
-		 * 0 means worst health, 100 means fully health.
-		 */
-		rai->health_percent = 100;
-		/* ecc_page_threshold = 0 means disable bad page retirement */
-		rai->ecc_page_threshold = control->record_threshold_count;
-	} else {
-		hdr->first_rec_offset = RAS_RECORD_START;
-		hdr->tbl_size = RAS_TABLE_HEADER_SIZE;
-	}
-
-	csum = __calc_hdr_byte_sum(control);
-	if (hdr->version >= RAS_TABLE_VER_V2_1)
-		csum += __calc_ras_info_byte_sum(control);
-	csum = -csum;
-	hdr->checksum = csum;
-	res = __write_table_header(control);
-	if (!res && hdr->version > RAS_TABLE_VER_V1)
-		res = __write_table_ras_info(control);
-
-	control->ras_num_recs = 0;
-	control->ras_fri = 0;
-
-	control->bad_channel_bitmap = 0;
-	ras_core_event_notify(ras_core, RAS_EVENT_ID__UPDATE_BAD_PAGE_NUM,
-		&control->ras_num_recs);
-	ras_core_event_notify(ras_core, RAS_EVENT_ID__UPDATE_BAD_CHANNEL_BITMAP,
-		&control->bad_channel_bitmap);
-	control->update_channel_flag = false;
-
-	mutex_unlock(&control->ras_tbl_mutex);
-
-	return res;
-}
-
-static void
-__encode_table_record_to_buf(struct ras_eeprom_control *control,
-			     struct eeprom_umc_record *record,
-			     unsigned char *buf)
-{
-	__le64 tmp = 0;
-	int i = 0;
-
-	/* Next are all record fields according to EEPROM page spec in LE foramt */
-	buf[i++] = record->err_type;
-
-	buf[i++] = record->bank;
-
-	tmp = cpu_to_le64(record->ts);
-	memcpy(buf + i, &tmp, 8);
-	i += 8;
-
-	tmp = cpu_to_le64((record->offset & 0xffffffffffff));
-	memcpy(buf + i, &tmp, 6);
-	i += 6;
-
-	buf[i++] = record->mem_channel;
-	buf[i++] = record->mcumc_id;
-
-	tmp = cpu_to_le64((record->retired_row_pfn & 0xffffffffffff));
-	memcpy(buf + i, &tmp, 6);
-}
-
-static void
-__decode_table_record_from_buf(struct ras_eeprom_control *control,
-			       struct eeprom_umc_record *record,
-			       unsigned char *buf)
-{
-	__le64 tmp = 0;
-	int i =  0;
-
-	/* Next are all record fields according to EEPROM page spec in LE foramt */
-	record->err_type = buf[i++];
-
-	record->bank = buf[i++];
-
-	memcpy(&tmp, buf + i, 8);
-	record->ts = le64_to_cpu(tmp);
-	i += 8;
-
-	memcpy(&tmp, buf + i, 6);
-	record->offset = (le64_to_cpu(tmp) & 0xffffffffffff);
-	i += 6;
-
-	record->mem_channel = buf[i++];
-	record->mcumc_id = buf[i++];
-
-	memcpy(&tmp, buf + i,  6);
-	record->retired_row_pfn = (le64_to_cpu(tmp) & 0xffffffffffff);
-}
-
-/**
- * __ras_eeprom_write -- write indexed from buffer to EEPROM
- * @control: pointer to control structure
- * @buf: pointer to buffer containing data to write
- * @fri: start writing at this index
- * @num: number of records to write
- *
- * The caller must hold the table mutex in @control.
- * Return 0 on success, -errno otherwise.
- */
-static int __ras_eeprom_write(struct ras_eeprom_control *control,
-			      u8 *buf, const u32 fri, const u32 num)
-{
-	struct ras_core_context *ras_core = to_ras_core_context(control->mgr);
-	u32 buf_size;
-	int res;
-
-	/* i2c may be unstable in gpu reset */
-	buf_size = num * RAS_TABLE_RECORD_SIZE;
-	res = __eeprom_write(ras_core,
-			       control->i2c_address + RAS_INDEX_TO_OFFSET(control, fri),
-			       buf, buf_size);
-	if (res < 0) {
-		RAS_DEV_ERR(ras_core->dev,
-			"Writing %d EEPROM table records error:%d\n", num, res);
-	} else if (res < buf_size) {
-		/* Short write, return error.*/
-		RAS_DEV_ERR(ras_core->dev,
-			"Wrote %d records out of %d\n",
-			(res/RAS_TABLE_RECORD_SIZE), num);
-		res = -EIO;
-	} else {
-		res = 0;
-	}
-
-	return res;
-}
-
-static int ras_eeprom_append_table(struct ras_eeprom_control *control,
-				   struct eeprom_umc_record *record,
-				   const u32 num)
-{
-	u32 a, b, i;
-	u8 *buf, *pp;
-	int res;
-
-	buf = kcalloc(num, RAS_TABLE_RECORD_SIZE, GFP_KERNEL);
-	if (!buf)
-		return -ENOMEM;
-
-	/* Encode all of them in one go.
-	 */
-	pp = buf;
-	for (i = 0; i < num; i++, pp += RAS_TABLE_RECORD_SIZE) {
-		__encode_table_record_to_buf(control, &record[i], pp);
-
-		/* update bad channel bitmap */
-		if ((record[i].mem_channel < BITS_PER_TYPE(control->bad_channel_bitmap)) &&
-		    !(control->bad_channel_bitmap & (1 << record[i].mem_channel))) {
-			control->bad_channel_bitmap |= 1 << record[i].mem_channel;
-			control->update_channel_flag = true;
-		}
-	}
-
-	/* a, first record index to write into.
-	 * b, last record index to write into.
-	 * a = first index to read (fri) + number of records in the table,
-	 * b = a + @num - 1.
-	 * Let N = control->ras_max_num_record_count, then we have,
-	 * case 0: 0 <= a <= b < N,
-	 *   just append @num records starting at a;
-	 * case 1: 0 <= a < N <= b,
-	 *   append (N - a) records starting at a, and
-	 *   append the remainder,  b % N + 1, starting at 0.
-	 * case 2: 0 <= fri < N <= a <= b, then modulo N we get two subcases,
-	 * case 2a: 0 <= a <= b < N
-	 *   append num records starting at a; and fix fri if b overwrote it,
-	 *   and since a <= b, if b overwrote it then a must've also,
-	 *   and if b didn't overwrite it, then a didn't also.
-	 * case 2b: 0 <= b < a < N
-	 *   write num records starting at a, which wraps around 0=N
-	 *   and overwrite fri unconditionally. Now from case 2a,
-	 *   this means that b eclipsed fri to overwrite it and wrap
-	 *   around 0 again, i.e. b = 2N+r pre modulo N, so we unconditionally
-	 *   set fri = b + 1 (mod N).
-	 * Now, since fri is updated in every case, except the trivial case 0,
-	 * the number of records present in the table after writing, is,
-	 * num_recs - 1 = b - fri (mod N), and we take the positive value,
-	 * by adding an arbitrary multiple of N before taking the modulo N
-	 * as shown below.
-	 */
-	a = control->ras_fri + control->ras_num_recs;
-	b = a + num  - 1;
-	if (b < control->ras_max_record_count) {
-		res = __ras_eeprom_write(control, buf, a, num);
-	} else if (a < control->ras_max_record_count) {
-		u32 g0, g1;
-
-		g0 = control->ras_max_record_count - a;
-		g1 = b % control->ras_max_record_count + 1;
-		res = __ras_eeprom_write(control, buf, a, g0);
-		if (res)
-			goto Out;
-		res = __ras_eeprom_write(control,
-						buf + g0 * RAS_TABLE_RECORD_SIZE,
-						0, g1);
-		if (res)
-			goto Out;
-		if (g1 > control->ras_fri)
-			control->ras_fri = g1 % control->ras_max_record_count;
-	} else {
-		a %= control->ras_max_record_count;
-		b %= control->ras_max_record_count;
-
-		if (a <= b) {
-			/* Note that, b - a + 1 = num. */
-			res = __ras_eeprom_write(control, buf, a, num);
-			if (res)
-				goto Out;
-			if (b >= control->ras_fri)
-				control->ras_fri = (b + 1) % control->ras_max_record_count;
-		} else {
-			u32 g0, g1;
-
-			/* b < a, which means, we write from
-			 * a to the end of the table, and from
-			 * the start of the table to b.
-			 */
-			g0 = control->ras_max_record_count - a;
-			g1 = b + 1;
-			res = __ras_eeprom_write(control, buf, a, g0);
-			if (res)
-				goto Out;
-			res = __ras_eeprom_write(control,
-						 buf + g0 * RAS_TABLE_RECORD_SIZE, 0, g1);
-			if (res)
-				goto Out;
-			control->ras_fri = g1 % control->ras_max_record_count;
-		}
-	}
-	control->ras_num_recs = 1 +
-		(control->ras_max_record_count + b - control->ras_fri)
-		% control->ras_max_record_count;
-Out:
-	kfree(buf);
-	return res;
-}
-
-static int ras_eeprom_update_header(struct ras_eeprom_control *control)
-{
-	struct ras_core_context *ras_core = to_ras_core_context(control->mgr);
-	u8 *buf, *pp, csum;
-	u32 buf_size;
-	int record_count;
-	int res;
-
-	record_count = ras_umc_get_saved_eeprom_count(ras_core);
-	/* Modify the header if it exceeds.
-	 */
-	if (record_count > control->record_threshold_count) {
-		control->tbl_hdr.header = RAS_TABLE_HDR_BAD;
-		if (control->tbl_hdr.version >= RAS_TABLE_VER_V2_1) {
-			control->tbl_rai.rma_status = RAS_GPU_RETIRED__ECC_REACH_THRESHOLD;
-			control->tbl_rai.health_percent = 0;
-		}
-	}
 
-	if (control->tbl_hdr.version >= RAS_TABLE_VER_V2_1)
-		control->tbl_hdr.tbl_size = RAS_TABLE_HEADER_SIZE +
-					    RAS_TABLE_V2_1_INFO_SIZE +
-					    control->ras_num_recs * RAS_TABLE_RECORD_SIZE;
-	else
-		control->tbl_hdr.tbl_size = RAS_TABLE_HEADER_SIZE +
-					    control->ras_num_recs * RAS_TABLE_RECORD_SIZE;
-	control->tbl_hdr.checksum = 0;
-
-	buf_size = control->ras_num_recs * RAS_TABLE_RECORD_SIZE;
-	buf = kcalloc(control->ras_num_recs, RAS_TABLE_RECORD_SIZE, GFP_KERNEL);
-	if (!buf) {
-		RAS_DEV_ERR(ras_core->dev,
-			"allocating memory for table of size %d bytes failed\n",
-			control->tbl_hdr.tbl_size);
-		res = -ENOMEM;
-		goto Out;
-	}
-
-	res = __eeprom_read(ras_core,
-			      control->i2c_address +
-			      control->ras_record_offset,
-			      buf, buf_size);
-	if (res < 0) {
-		RAS_DEV_ERR(ras_core->dev,
-			"EEPROM failed reading records:%d\n", res);
-		goto Out;
-	} else if (res < buf_size) {
-		RAS_DEV_ERR(ras_core->dev,
-			"EEPROM read %d out of %d bytes\n", res, buf_size);
-		res = -EIO;
-		goto Out;
-	}
-
-	/**
-	 * bad page records have been stored in eeprom,
-	 * now calculate gpu health percent
-	 */
-	if (control->tbl_hdr.version >= RAS_TABLE_VER_V2_1 &&
-	    record_count <= control->record_threshold_count)
-		control->tbl_rai.health_percent = ((control->record_threshold_count -
-			record_count) * 100) / control->record_threshold_count;
-
-	/* Recalc the checksum.
-	 */
-	csum = 0;
-	for (pp = buf; pp < buf + buf_size; pp++)
-		csum += *pp;
-
-	csum += __calc_hdr_byte_sum(control);
-	if (control->tbl_hdr.version >= RAS_TABLE_VER_V2_1)
-		csum += __calc_ras_info_byte_sum(control);
-	/* avoid sign extension when assigning to "checksum" */
-	csum = -csum;
-	control->tbl_hdr.checksum = csum;
-	res = __write_table_header(control);
-	if (!res && control->tbl_hdr.version > RAS_TABLE_VER_V1)
-		res = __write_table_ras_info(control);
-Out:
-	kfree(buf);
-	return res;
-}
-
-/**
- * ras_eeprom_append -- append records to the EEPROM RAS table
- * @ras_core: pointer to ras core context
- * @record: array of records to append
- * @num: number of records in @record array
- *
- * Append @num records to the table, calculate the checksum and write
- * the table back to EEPROM. The maximum number of records that
- * can be appended is between 1 and control->ras_max_record_count,
- * regardless of how many records are already stored in the table.
- *
- * Return 0 on success or if EEPROM is not supported, -errno on error.
- */
-static int ras_eeprom_append(struct ras_core_context *ras_core,
-			   struct eeprom_umc_record *record, const u32 num)
-{
-	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
-	int res;
-
-	if (!control)
-		return -EINVAL;
-
-	if (num == 0) {
-		RAS_DEV_ERR(ras_core->dev, "will not append 0 records\n");
-		return -EINVAL;
-	} else if ((num + control->ras_num_recs) > control->ras_max_record_count) {
-		RAS_DEV_ERR(ras_core->dev,
-			"cannot append %d records than the size of table %d\n",
-			num, control->ras_max_record_count);
-		return -EINVAL;
-	}
-
-	mutex_lock(&control->ras_tbl_mutex);
-	res = ras_eeprom_append_table(control, record, num);
-	if (!res)
-		res = ras_eeprom_update_header(control);
-
-	mutex_unlock(&control->ras_tbl_mutex);
-
-	if (!res)
-		res = __check_ras_table(ras_core, control);
-
-	return res;
-}
-
-/**
- * __ras_eeprom_read -- read indexed from EEPROM into buffer
- * @control: pointer to control structure
- * @buf: pointer to buffer to read into
- * @fri: first record index, start reading at this index, absolute index
- * @num: number of records to read
- *
- * The caller must hold the table mutex in @control.
- * Return 0 on success, -errno otherwise.
- */
-static int __ras_eeprom_read(struct ras_eeprom_control *control,
-			     u8 *buf, const u32 fri, const u32 num)
-{
-	struct ras_core_context *ras_core = to_ras_core_context(control->mgr);
-	u32 buf_size;
-	int res;
-
-	/* i2c may be unstable in gpu reset */
-	buf_size = num * RAS_TABLE_RECORD_SIZE;
-	res = __eeprom_read(ras_core,
-			      control->i2c_address +
-			      RAS_INDEX_TO_OFFSET(control, fri),
-			      buf, buf_size);
-	if (res < 0) {
-		RAS_DEV_ERR(ras_core->dev,
-			"Reading %d EEPROM table records error:%d\n", num, res);
-	} else if (res < buf_size) {
-		/* Short read, return error.
-		 */
-		RAS_DEV_ERR(ras_core->dev,
-			"Read %d records out of %d\n",
-			(res/RAS_TABLE_RECORD_SIZE), num);
-		res = -EIO;
-	} else {
-		res = 0;
-	}
-
-	return res;
-}
-
-static int ras_eeprom_read(struct ras_core_context *ras_core,
-			struct eeprom_umc_record *record, u32 num)
-{
-	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
-	int i, res;
-	u8 *buf, *pp;
-	u32 g0, g1;
-
-	if (!control)
-		return -EINVAL;
-
-	if (num == 0) {
-		RAS_DEV_ERR(ras_core->dev, "will not read 0 records\n");
-		return -EINVAL;
-	} else if (num > control->ras_num_recs) {
-		RAS_DEV_ERR(ras_core->dev,
-			"too many records to read:%d available:%d\n",
-			num, control->ras_num_recs);
-		return -EINVAL;
-	}
-
-	buf = kcalloc(num, RAS_TABLE_RECORD_SIZE, GFP_KERNEL);
-	if (!buf)
-		return -ENOMEM;
-
-	/* Determine how many records to read, from the first record
-	 * index, fri, to the end of the table, and from the beginning
-	 * of the table, such that the total number of records is
-	 * @num, and we handle wrap around when fri > 0 and
-	 * fri + num > RAS_MAX_RECORD_COUNT.
-	 *
-	 * First we compute the index of the last element
-	 * which would be fetched from each region,
-	 * g0 is in [fri, fri + num - 1], and
-	 * g1 is in [0, RAS_MAX_RECORD_COUNT - 1].
-	 * Then, if g0 < RAS_MAX_RECORD_COUNT, the index of
-	 * the last element to fetch, we set g0 to _the number_
-	 * of elements to fetch, @num, since we know that the last
-	 * indexed to be fetched does not exceed the table.
-	 *
-	 * If, however, g0 >= RAS_MAX_RECORD_COUNT, then
-	 * we set g0 to the number of elements to read
-	 * until the end of the table, and g1 to the number of
-	 * elements to read from the beginning of the table.
-	 */
-	g0 = control->ras_fri + num - 1;
-	g1 = g0 % control->ras_max_record_count;
-	if (g0 < control->ras_max_record_count) {
-		g0 = num;
-		g1 = 0;
-	} else {
-		g0 = control->ras_max_record_count - control->ras_fri;
-		g1 += 1;
-	}
-
-	mutex_lock(&control->ras_tbl_mutex);
-	res = __ras_eeprom_read(control, buf, control->ras_fri, g0);
-	if (res)
-		goto Out;
-	if (g1) {
-		res = __ras_eeprom_read(control,
-					buf + g0 * RAS_TABLE_RECORD_SIZE, 0, g1);
-		if (res)
-			goto Out;
-	}
-
-	res = 0;
-
-	/* Read up everything? Then transform.
-	 */
-	pp = buf;
-	for (i = 0; i < num; i++, pp += RAS_TABLE_RECORD_SIZE) {
-		__decode_table_record_from_buf(control, &record[i], pp);
-
-		/* update bad channel bitmap */
-		if ((record[i].mem_channel < BITS_PER_TYPE(control->bad_channel_bitmap)) &&
-		    !(control->bad_channel_bitmap & (1 << record[i].mem_channel))) {
-			control->bad_channel_bitmap |= 1 << record[i].mem_channel;
-			control->update_channel_flag = true;
-		}
-	}
-Out:
-	kfree(buf);
-	mutex_unlock(&control->ras_tbl_mutex);
-
-	return res;
-}
-
-/**
- * __verify_ras_table_checksum -- verify the RAS EEPROM table checksum
- * @control: pointer to control structure
- *
- * Check the checksum of the stored in EEPROM RAS table.
- *
- * Return 0 if the checksum is correct,
- * positive if it is not correct, and
- * -errno on I/O error.
- */
-static int __verify_ras_table_checksum(struct ras_eeprom_control *control)
-{
-	struct ras_core_context *ras_core = to_ras_core_context(control->mgr);
-	int buf_size, res;
-	u8  csum, *buf, *pp;
-
-	if (control->tbl_hdr.version >= RAS_TABLE_VER_V2_1)
-		buf_size = RAS_TABLE_HEADER_SIZE +
-			   RAS_TABLE_V2_1_INFO_SIZE +
-			   control->ras_num_recs * RAS_TABLE_RECORD_SIZE;
-	else
-		buf_size = RAS_TABLE_HEADER_SIZE +
-			   control->ras_num_recs * RAS_TABLE_RECORD_SIZE;
-
-	buf = kzalloc(buf_size, GFP_KERNEL);
-	if (!buf) {
-		RAS_DEV_ERR(ras_core->dev,
-			"Out of memory checking RAS table checksum.\n");
-		return -ENOMEM;
-	}
-
-	res = __eeprom_read(ras_core,
-				 control->i2c_address +
-				 control->ras_header_offset,
-				 buf, buf_size);
-	if (res < buf_size) {
-		RAS_DEV_ERR(ras_core->dev,
-			"Partial read for checksum, res:%d\n", res);
-		/* On partial reads, return -EIO.
-		 */
-		if (res >= 0)
-			res = -EIO;
-		goto Out;
-	}
-
-	csum = 0;
-	for (pp = buf; pp < buf + buf_size; pp++)
-		csum += *pp;
-Out:
-	kfree(buf);
-	return res < 0 ? res : csum;
+	return __eeprom_xfer(ras_core, control->i2c_address + eeprom_addr,
+			   eeprom_buf, bytes, true);
 }
 
-static int __ras_table_init(struct ras_core_context *ras_core)
+int ras_eeprom_xfer_write(struct ras_core_context *ras_core,
+			       u32 eeprom_addr, void *eeprom_buf, u32 bytes)
 {
 	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
-	unsigned char buf[RAS_TABLE_HEADER_SIZE] = { 0 };
-	struct ras_eeprom_table_header *hdr;
-	int res;
-
-	if (!control)
-		return -EINVAL;
-
-	if (!__get_eeprom_i2c_addr(ras_core, control))
-		return -EINVAL;
 
-	hdr = &control->tbl_hdr;
-
-	control->ras_header_offset = RAS_HDR_START;
-	control->ras_info_offset = RAS_TABLE_V2_1_INFO_START;
-
-	/* Read the table header from EEPROM address */
-	res = __eeprom_read(ras_core,
-			      control->i2c_address + control->ras_header_offset,
-			      buf, RAS_TABLE_HEADER_SIZE);
-	if (res < RAS_TABLE_HEADER_SIZE) {
-		RAS_DEV_ERR(ras_core->dev,
-			"Failed to read EEPROM table header, res:%d\n", res);
-		return res >= 0 ? -EIO : res;
-	}
-
-	__decode_table_header_from_buf(hdr, buf);
-
-	if (hdr->header != RAS_TABLE_HDR_VAL &&
-	    hdr->header != RAS_TABLE_HDR_BAD) {
-		RAS_DEV_INFO(ras_core->dev, "Creating a new EEPROM table");
-		return ras_eeprom_reset_table(ras_core);
-	}
-
-	switch (hdr->version) {
-	case RAS_TABLE_VER_V2_1:
-	case RAS_TABLE_VER_V3:
-		if (hdr->tbl_size < RAS_TABLE_HEADER_SIZE + RAS_TABLE_V2_1_INFO_SIZE) {
-			RAS_DEV_ERR(ras_core->dev,
-				"RAS header invalid, tbl_size %u smaller than minimum %u, resetting table\n",
-				hdr->tbl_size,
-				RAS_TABLE_HEADER_SIZE + RAS_TABLE_V2_1_INFO_SIZE);
-			return ras_eeprom_reset_table(ras_core);
-		}
-		control->ras_num_recs = RAS_NUM_RECS_V2_1(hdr);
-		control->ras_record_offset = RAS_RECORD_START_V2_1;
-		control->ras_max_record_count = RAS_MAX_RECORD_COUNT_V2_1;
-		break;
-	case RAS_TABLE_VER_V1:
-		if (hdr->tbl_size < RAS_TABLE_HEADER_SIZE) {
-			RAS_DEV_ERR(ras_core->dev,
-				"RAS header invalid, tbl_size %u smaller than minimum %u, resetting table\n",
-				hdr->tbl_size, RAS_TABLE_HEADER_SIZE);
-			return ras_eeprom_reset_table(ras_core);
-		}
-		control->ras_num_recs = RAS_NUM_RECS(hdr);
-		control->ras_record_offset = RAS_RECORD_START;
-		control->ras_max_record_count = RAS_MAX_RECORD_COUNT;
-		break;
-	default:
-		RAS_DEV_ERR(ras_core->dev,
-			"RAS header invalid, unsupported version: %u",
-			hdr->version);
-		return -EINVAL;
-	}
-
-	if (control->ras_num_recs > control->ras_max_record_count) {
-		RAS_DEV_ERR(ras_core->dev,
-			"RAS header invalid, records in header: %u max allowed :%u",
-			control->ras_num_recs, control->ras_max_record_count);
-		return -EINVAL;
-	}
-
-	control->ras_fri = RAS_OFFSET_TO_INDEX(control, hdr->first_rec_offset);
-	if (hdr->first_rec_offset < control->ras_record_offset ||
-	    control->ras_fri >= control->ras_max_record_count) {
-		RAS_DEV_ERR(ras_core->dev,
-			"RAS header invalid, ras_fri: %u, first_rec_offset:0x%x",
-			control->ras_fri, hdr->first_rec_offset);
-		return -EINVAL;
-	}
-
-	return 0;
+	return __eeprom_xfer(ras_core, control->i2c_address + eeprom_addr,
+			   eeprom_buf, bytes, false);
 }
 
 static int ras_eeprom_sw_init(struct ras_core_context *ras_core,
@@ -1086,7 +156,7 @@ static int ras_eeprom_sw_init(struct ras_core_context *ras_core,
 	if (!param)
 		return -EINVAL;
 
-	control = kzalloc(sizeof(*control), GFP_KERNEL);
+	control = kzalloc_obj(*control);
 	if (!control)
 		return -ENOMEM;
 
@@ -1103,8 +173,6 @@ static int ras_eeprom_sw_init(struct ras_core_context *ras_core,
 
 	control->update_channel_flag = false;
 
-	mutex_init(&control->ras_tbl_mutex);
-
 	return 0;
 }
 
@@ -1115,8 +183,6 @@ static int ras_eeprom_sw_fini(struct ras_core_context *ras_core)
 	if (!control)
 		return -EINVAL;
 
-	mutex_destroy(&control->ras_tbl_mutex);
-
 	kfree(control);
 	ras_core->eeprom_mgr.ras_eeprom = NULL;
 
@@ -1127,7 +193,6 @@ static int ras_eeprom_hw_init(struct ras_core_context *ras_core,
 		struct ras_eeprom_param *param)
 {
 	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
-	int ret;
 
 	if (!control)
 		return -EINVAL;
@@ -1138,117 +203,98 @@ static int ras_eeprom_hw_init(struct ras_core_context *ras_core,
 	control->i2c_port = param->eeprom_i2c_port;
 	control->i2c_address = param->eeprom_i2c_addr;
 
-	ret = __ras_table_init(ras_core);
-	if (ret)
-		return ret;
+	if (!check_eeprom_i2c_config(ras_core, control))
+		return -EINVAL;
 
-	ret = __check_ras_table(ras_core, control);
-	if (ret)
-		RAS_DEV_WARN(ras_core->dev, "Invalid eeprom ras table! ret: %d\n", ret);
+	control->ip_func = ras_eeprom_get_ip_func(ras_core,
+			ras_core->eeprom_mgr.eeprom_ip_version);
+	if (!control->ip_func)
+		return -ENODEV;
 
-	return 0;
+	return control->ip_func->init(ras_core, param);
 }
 
 static int ras_eeprom_hw_fini(struct ras_core_context *ras_core)
 {
-	return 0;
+	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
+	int ret = 0;
+
+	if (!control)
+		return 0;
+
+	if (control->ip_func && control->ip_func->fini)
+		ret = control->ip_func->fini(ras_core);
+
+	return ret;
 }
 
-static int ras_eeprom_get_record_count(struct ras_core_context *ras_core)
+static int ras_eeprom_reset_table(struct ras_core_context *ras_core)
 {
 	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
+	int ret = -EOPNOTSUPP;
 
-	if (!control)
-		return -EINVAL;
+	if (control->ip_func && control->ip_func->reset_table)
+		ret = control->ip_func->reset_table(ras_core);
 
-	return control->ras_num_recs;
+	return ret;
 }
 
-static int ras_eeprom_get_records(struct ras_core_context *ras_core, u32 start,
-		struct eeprom_umc_record *record, u32 num)
+static int ras_eeprom_get_record_count(struct ras_core_context *ras_core)
 {
-	if (!record)
-		return -EINVAL;
+	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
+	int ret = -EOPNOTSUPP;
 
-	return ras_eeprom_read(ras_core, record, num);
+	if (control->ip_func && control->ip_func->get_record_count)
+		ret = control->ip_func->get_record_count(ras_core);
+
+	return ret;
 }
 
-static int __check_ras_table(struct ras_core_context *ras_core,
-			struct ras_eeprom_control *control)
+static int ras_eeprom_get_records(struct ras_core_context *ras_core, u32 start,
+		struct eeprom_umc_record *record, u32 num)
 {
-	int res = 0;
-
-	mutex_lock(&control->ras_tbl_mutex);
-	res = __verify_ras_table_checksum(control);
-	/* Update RAS table status only after an actual table
-	 * validation has been performed.
-	 */
-	if (res >= 0)
-		control->ras_tbl_status_ok = res ? false : true;
-	mutex_unlock(&control->ras_tbl_mutex);
-	if (res) {
-		RAS_DEV_ERR(ras_core->dev,
-			"RAS table validation failed! ret: %d\n", res);
+	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
+	int ret = -EOPNOTSUPP;
 
-		if (res > 0)
-			res = -EFAULT;
-	}
+	if (control->ip_func && control->ip_func->get_records)
+		ret = control->ip_func->get_records(ras_core, start, record, num);
 
-	return res;
+	return ret;
 }
 
-static void __get_eeprom_status(struct ras_core_context *ras_core,
-		u32 *status, bool fast_mode)
+static int ras_eeprom_append(struct ras_core_context *ras_core,
+		struct eeprom_umc_record *record, const u32 num)
 {
 	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
-	struct ras_eeprom_table_header *hdr;
+	int ret = -EOPNOTSUPP;
 
-	if (!control)
-		return;
-
-	hdr = &control->tbl_hdr;
-	if (!control->ras_tbl_status_ok)
-		*status = RAS_EEPROM_FAULT;
-	else if (hdr->header == RAS_TABLE_HDR_VAL)
-		*status = RAS_EEPROM_OK;
-	else if (hdr->header == RAS_TABLE_HDR_BAD)
-		*status = RAS_EEPROM_LOCKED;
-	else
-		*status = RAS_EEPROM_UNKNOWN;
+	if (control->ip_func && control->ip_func->append_records)
+		ret = control->ip_func->append_records(ras_core, record, num);
+
+	return ret;
 }
 
 static int ras_eeprom_get_eeprom_info(struct ras_core_context *ras_core,
 		struct ras_eeprom_info *eeprom_info, bool fast_mode)
 {
-	struct ras_eeprom_control *ctl = ras_core->eeprom_mgr.ras_eeprom;
-	struct ras_eeprom_table_header *hdr;
-
-	if (!ctl || !eeprom_info)
-		return -EINVAL;
+	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
+	int ret = -EOPNOTSUPP;
 
-	hdr = &ctl->tbl_hdr;
-	__get_eeprom_status(ras_core, &eeprom_info->eeprom_status, fast_mode);
-	eeprom_info->record_format_version = hdr->version;
-	eeprom_info->record_count = ctl->ras_num_recs;
-	eeprom_info->max_record_count = ctl->ras_max_record_count;
-	eeprom_info->bad_channel_bitmap = ctl->bad_channel_bitmap;
+	if (control->ip_func && control->ip_func->get_eeprom_info)
+		ret = control->ip_func->get_eeprom_info(ras_core, eeprom_info, fast_mode);
 
-	return 0;
+	return ret;
 }
 
 static int ras_eeprom_unlock(struct ras_core_context *ras_core)
 {
 	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
-	int ret;
+	int ret = -EOPNOTSUPP;
 
-	if (!control)
-		return -EINVAL;
-
-	ret = __check_ras_table(ras_core, control);
-	if (ret)
-		return ret;
+	if (control->ip_func && control->ip_func->unlock_eeprom)
+		ret = control->ip_func->unlock_eeprom(ras_core);
 
-	return ras_eeprom_correct_header_tag(control, RAS_TABLE_HDR_VAL);
+	return ret;
 }
 
 struct ras_eeprom_ops ras_drv_eeprom_ops = {
diff --git a/drivers/gpu/drm/amd/ras/core/eeprom.h b/drivers/gpu/drm/amd/ras/core/eeprom.h
index 1482450c2781..c2ec5fc77e9a 100644
--- a/drivers/gpu/drm/amd/ras/core/eeprom.h
+++ b/drivers/gpu/drm/amd/ras/core/eeprom.h
@@ -27,10 +27,6 @@
 #include "ras_sys.h"
 #include "ras_eeprom_mgr.h"
 
-#define RAS_TABLE_VER_V1           0x00010000
-#define RAS_TABLE_VER_V2_1         0x00021000
-#define RAS_TABLE_VER_V3           0x00030000
-
 #define NONSTOP_OVER_THRESHOLD              -2
 #define WARN_NONSTOP_OVER_THRESHOLD         -1
 #define DISABLE_RETIRE_PAGE                 0
@@ -65,25 +61,25 @@ enum ras_eeprom_err_type {
 	RAS_EEPROM_ERR_COUNT,
 };
 
-struct ras_eeprom_table_header {
-	uint32_t header;
-	uint32_t version;
-	uint32_t first_rec_offset;
-	uint32_t tbl_size;
-	uint32_t checksum;
-} __packed;
-
-struct ras_eeprom_table_ras_info {
-	u8  rma_status;
-	u8  health_percent;
-	u16 ecc_page_threshold;
-	u32 padding[64 - 1];
-} __packed;
+struct ras_eeprom_ip_func {
+	int (*init)(struct ras_core_context *ras_core, struct ras_eeprom_param *param);
+	int (*fini)(struct ras_core_context *ras_core);
+	int (*reset_table)(struct ras_core_context *ras_core);
+	int (*get_records)(struct ras_core_context *ras_core, u32 start,
+		struct eeprom_umc_record *records, u32 num);
+	int (*append_records)(struct ras_core_context *ras_core,
+		struct eeprom_umc_record *records, u32 num);
+	int (*get_record_count)(struct ras_core_context *ras_core);
+	int (*get_eeprom_info)(struct ras_core_context *ras_core,
+		struct ras_eeprom_info *eeprom_info, bool fast_mode);
+	int (*unlock_eeprom)(struct ras_core_context *ras_core);
+};
 
 struct ras_eeprom_control {
 	void *mgr;
-	struct ras_eeprom_table_header tbl_hdr;
-	struct ras_eeprom_table_ras_info tbl_rai;
+	void *eeprom_ip_ctx;
+
+	const struct ras_eeprom_ip_func *ip_func;
 
 	/* record threshold */
 	uint32_t record_threshold_count;
@@ -101,41 +97,9 @@ struct ras_eeprom_control {
 	 */
 	u32 i2c_address;
 
-	/* The byte offset off of @i2c_address
-	 * where the table header is found,
-	 * and where the records start--always
-	 * right after the header.
-	 */
-	u32 ras_header_offset;
-	u32 ras_info_offset;
-	u32 ras_record_offset;
-
-	/* Number of records in the table.
-	 */
-	u32 ras_num_recs;
-
-	/* First record index to read, 0-based.
-	 * Range is [0, num_recs-1]. This is
-	 * an absolute index, starting right after
-	 * the table header.
-	 */
-	u32 ras_fri;
-
-	/* Maximum possible number of records
-	 * we could store, i.e. the maximum capacity
-	 * of the table.
-	 */
-	u32 ras_max_record_count;
-
-	/* Protect table access via this mutex.
-	 */
-	struct mutex ras_tbl_mutex;
-
 	/* Record channel info which occurred bad pages
 	 */
 	u32 bad_channel_bitmap;
-
-	bool ras_tbl_status_ok;
 };
 
 /*
@@ -183,5 +147,9 @@ int ras_eeprom_check_storage_status(struct ras_core_context *ras_core);
 enum ras_gpu_health_status
 	ras_eeprom_check_gpu_status(struct ras_core_context *ras_core);
 
+int ras_eeprom_xfer_read(struct ras_core_context *ras_core,
+		u32 eeprom_addr, void *eeprom_buf, u32 bytes);
+int ras_eeprom_xfer_write(struct ras_core_context *ras_core,
+		u32 eeprom_addr, void *eeprom_buf, u32 bytes);
 extern struct ras_eeprom_ops ras_drv_eeprom_ops;
 #endif
-- 
2.43.0

