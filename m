Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59FA606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OHIcbzcd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 482E610E492;
	Mon, 21 Dec 2026 06:49:09 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010037.outbound.protection.outlook.com [52.101.46.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9277010E39B
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:49:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mbZx1ecCN2iXsOKAHFwZZDax/yTlYL+bgI4jUm/YUlh8MB0YoPs3MB+bCTAMPec8pghXp9xLRPtIFVWqCtYVASVZ4KSa4Z3jEU8jU6jC+Vy/oY28Jw6PBVLlK5Ju6pmpgfIE0i5oLZxTey9OMOvWOkBeONpxVeHg25X4YuEE373HsldbHZ9tP+9pA4/96WjiLb8PZV6cpBuSktrxDWsMCRBiZpCEBiBWk+3VaHLuMpD2p1i/5hQj8DrgvKI68yWCX8GYh7vm0bmnctod1Ap3Xel6xQekjZCHwwlu5HdyRJu2yI+ZvlA8scuNy3vlMe0IZoKD/eOsBKUzfbZeRuFGQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fGS7NeZydshJ3Rm/Icwfot+HoFf31X/EVrR/6rwURlk=;
 b=Sfg5u27dzXMw42jsFDlF2h6ExptT11IWOCHHl6hBa9d4Kk8AQWe15Tc+8jQXFEV3Nt14hK6Huj0oVLR5ngT4L4eC5LlxmuqnnZAU96TwQZDbmCY7B3E4hxCs8UvG5EI/2/avxNai/T3mxTRhGokO2L44yAj6FBaN1cTyOqCrqrdFZk4gUWEgvWt8uwaA7Zs6ZhouNyGnDgll9nbEXYYcDQ0qEOuO0T6L3pcI4Ug+1wxzPG9TNcBRYvrNovhxV2KvojsZh162nquHaqrjdg/7leSz9MIAs6R5GWtPDltHMXzH17GTb/x8jGQkqjEsR8XlfwFeYkg8Wpi/WLoiCV/eFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fGS7NeZydshJ3Rm/Icwfot+HoFf31X/EVrR/6rwURlk=;
 b=OHIcbzcdClWeaAMURTX0aESdyvfjBsUYYJvYIz6/lj0pX/b+9iDz1Er0sPVu27cvfrni69FMf/AQjhN1d2W9+/uwr6TevNsYVZvTu3tjQo20X+Xs4HjjXtcYzolVv0vxdr5JRJhyq1LbrFa51wfLsV8NKijkHbq7e+KztSTDouk=
Received: from DM6PR03CA0074.namprd03.prod.outlook.com (2603:10b6:5:333::7) by
 DSVPR12MB999284.namprd12.prod.outlook.com (2603:10b6:8:41d::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13; Mon, 21 Dec 2026 06:48:56 +0000
Received: from DS2PEPF00007105.namprd05.prod.outlook.com
 (2603:10b6:5:333:cafe::25) by DM6PR03CA0074.outlook.office365.com
 (2603:10b6:5:333::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 06:48:56 +0000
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
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:48:56 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:48:54 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>, Tao Zhou <tao.zhou1@amd.com>
Subject: [PATCH 05/30] drm/amdgpu/ras: Add interface to dump EEPROM RAS table
 across layouts
Date: Mon, 21 Dec 2026 14:47:37 +0800
Message-ID: <20261221064803.1501415-5-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00007105:EE_|DSVPR12MB999284:EE_
X-MS-Office365-Filtering-Correlation-Id: 5e2306a6-78dc-4d5a-b187-08df5f2e7c31
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|56012099006|11063799006|6133799003|18002099003|22082099003|261102123227099003|261028144727099003|261022075727099003|261021123027099003|261009223027099003|261009221227099003|261021121427099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: mvqV1detJP1vwttsZSbNdy/c0r2Ng4wv7BzCdubb3GZs6CDb9A2Jwcvt5OLCuy5LUOywEnldBczYca3RofmASY7kbAmtmZXcJQ8d/Oey2nciQX9z+t0qYqu9lSJ7fX7NmDW83IWyfhGUwSvSa+I+4CqAwHh3dpfWHXi1lPEhwJpzZfV9i0P/H+t+M49ml2M2YRqET768Aj7xNDIqgwc/sPjVYBG2DSLWAWZFaiYIVOGjxitPhjZl6RiQt3HWmLbuZqwwruf9Rur3Ztmspa/zWtWRss/yTgJt1h9zCwNA8ivkM6uCltSMLaxmeAr7gAopI3kTGUdjQ/bY7MeKngsJpYngT5mZ2jcBp+rLC7uJJKYVf42lhSOKghxPpsgGlMxUFWFWmbpWFhtWFc2Jdow3X2T6pVrDrUOKWo01WbvazRsWG7vmZio9Oy2W+pskvnHYOalOFlGVC6a1OvhohvnXyDFwcwTrp/RB+hstKTP8nAmJUu6bSGGDwrXoSEMfCCSPHAregUH5Mwl3bRjBGZEOs4iKjQwzRPNpKdDNePC6pZQADRBMmA938eCso5Ul4I2Bm+QWNWnjPx4Dt10O+LWXM0E03i1ugSGcHatT903ka2Mj6cV/wRXsiTNuw3dOCRCHt7I0BigOs26Ayfih0bfOjns+PHeZKoIAKz7uSMkcUxN65tLttqaCzkTURxeI8Et5CIajRAKvjA0Y4mIIyKzbEA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261022075727099003)(261021123027099003)(261009223027099003)(261009221227099003)(261021121427099003)(261022105027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XEEhmhSOapyv8lx2ssbnP/ajzI0u2XGdojphdv5t+dnKcEiJ6r/kAZxpPCAOVR7N8tMJA0ri+0oqm+sV/RJqZJCwcZM/fzfu+OqI5s58Nv/LuR0sOTOPZOIIbCIkcNDQFIPYfi8sMIUCC3xDR3ZpYHLuYJ1+wKSMucL6mXSCc3uoy37vgaIa16t7qW3Fopi5DFJd703pO3Dxou6AdBHiyot0SmclVYoY/RIvhtC1C+8rC0Hchmm1roeAu/k2c7gXx5/pCEqJ0mwruOneExgBtEd7JGoEImNKxcWNpxbhqY2EBB0x7Hz9RFWV0Ji9KPfocx7oTfHNjjtDFaTxnxdtG9QGggM/18msRNB1Lg5sN0uXZOaQ3XaCwVVbuAZeJuGkc+MCg5aaRvRVvIf4zWjMt751R9Ai0lVC2/2M22Mz+BB7QwdY5uiEuE2BG7tzMbMz
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:48:56.6031 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e2306a6-78dc-4d5a-b187-08df5f2e7c31
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007105.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR12MB999284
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

Add interface to dump EEPROM RAS table across layouts.

Signed-off-by: YiPeng Chai <YiPeng.Chai@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 .../gpu/drm/amd/amdgpu/amdgpu_ras_eeprom.c    |  59 +++-
 drivers/gpu/drm/amd/ras/core/eeprom.c         |  14 +
 drivers/gpu/drm/amd/ras/core/eeprom.h         |   2 +
 drivers/gpu/drm/amd/ras/core/eeprom_v3.c      |  84 +++++
 drivers/gpu/drm/amd/ras/core/eeprom_v5.c      | 287 +++++++++++++++++-
 drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.c |  15 +
 drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.h |   4 +
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c  |  18 ++
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h  |   2 +
 9 files changed, 468 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras_eeprom.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras_eeprom.c
index b9417c89029a..3f7c57aca206 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras_eeprom.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras_eeprom.c
@@ -155,6 +155,11 @@
 
 #define to_amdgpu_device(x) ((container_of(x, struct amdgpu_ras, eeprom_control))->adev)
 
+struct amdgpu_ras_eeprom_uniras_dump {
+	char *buf;
+	u32 size;
+};
+
 static bool __is_ras_eeprom_supported(struct amdgpu_device *adev)
 {
 	if (amdgpu_sriov_vf(adev))
@@ -1262,9 +1267,59 @@ static ssize_t amdgpu_ras_debugfs_table_read(struct file *f, char __user *buf,
 
 static ssize_t
 amdgpu_ras_debugfs_table_read_uniras(struct amdgpu_device *adev,
+				     struct file *f,
 				     char __user *buf,
 				     size_t size, loff_t *pos)
 {
+	const u32 kbuf_size = 1024 * 1024;
+	struct amdgpu_ras_eeprom_uniras_dump *dump = f->private_data;
+	u32 valid_size = 0;
+	char *kbuf = NULL;
+	int ret;
+
+	if (!dump) {
+		kbuf = kvmalloc(kbuf_size, GFP_KERNEL);
+		if (!kbuf)
+			return -ENOMEM;
+
+		ret = amdgpu_ras_mgr_dump_raw_eeprom_table(adev,
+				kbuf, kbuf_size, &valid_size);
+		if (ret) {
+			kvfree(kbuf);
+			return ret;
+		}
+
+		dump = kzalloc(sizeof(*dump), GFP_KERNEL);
+		if (!dump) {
+			kvfree(kbuf);
+			return -ENOMEM;
+		}
+
+		dump->buf = kbuf;
+		dump->size = valid_size;
+		f->private_data = dump;
+	}
+
+	return simple_read_from_buffer(buf, size, pos, dump->buf, dump->size);
+}
+
+static int
+amdgpu_ras_debugfs_eeprom_table_open(struct inode *inode, struct file *f)
+{
+	f->private_data = NULL;
+	return 0;
+}
+
+static int
+amdgpu_ras_debugfs_eeprom_table_release(struct inode *inode, struct file *f)
+{
+	struct amdgpu_ras_eeprom_uniras_dump *dump = f->private_data;
+
+	if (dump) {
+		kvfree(dump->buf);
+		kfree(dump);
+	}
+
 	return 0;
 }
 
@@ -1282,7 +1337,7 @@ amdgpu_ras_debugfs_eeprom_table_read(struct file *f, char __user *buf,
 		return size;
 
 	if (amdgpu_uniras_enabled(adev))
-		return amdgpu_ras_debugfs_table_read_uniras(adev, buf,
+		return amdgpu_ras_debugfs_table_read_uniras(adev, f, buf,
 						    size, pos);
 
 	if (!ras || !control) {
@@ -1306,9 +1361,11 @@ amdgpu_ras_debugfs_eeprom_table_read(struct file *f, char __user *buf,
 
 const struct file_operations amdgpu_ras_debugfs_eeprom_table_ops = {
 	.owner = THIS_MODULE,
+	.open = amdgpu_ras_debugfs_eeprom_table_open,
 	.read = amdgpu_ras_debugfs_eeprom_table_read,
 	.write = NULL,
 	.llseek = default_llseek,
+	.release = amdgpu_ras_debugfs_eeprom_table_release,
 };
 
 /**
diff --git a/drivers/gpu/drm/amd/ras/core/eeprom.c b/drivers/gpu/drm/amd/ras/core/eeprom.c
index 8e4d6b053410..b8c196de20b7 100644
--- a/drivers/gpu/drm/amd/ras/core/eeprom.c
+++ b/drivers/gpu/drm/amd/ras/core/eeprom.c
@@ -341,6 +341,19 @@ static int ras_eeprom_unlock(struct ras_core_context *ras_core)
 	return ret;
 }
 
+static int ras_eeprom_dump_raw_eeprom_table(struct ras_core_context *ras_core,
+		u8 *buf, u32 buf_size, u32 *valid_size)
+{
+	struct ras_eeprom_control *control = ras_core->eeprom_mgr.ras_eeprom;
+	int ret = -EOPNOTSUPP;
+
+	if (control->ip_func && control->ip_func->dump_raw_eeprom_table)
+		ret = control->ip_func->dump_raw_eeprom_table(ras_core,
+					buf, buf_size, valid_size);
+
+	return ret;
+}
+
 struct ras_eeprom_ops ras_drv_eeprom_ops = {
 	.sw_init = ras_eeprom_sw_init,
 	.sw_fini = ras_eeprom_sw_fini,
@@ -352,4 +365,5 @@ struct ras_eeprom_ops ras_drv_eeprom_ops = {
 	.get_record_count = ras_eeprom_get_record_count,
 	.get_eeprom_info = ras_eeprom_get_eeprom_info,
 	.unlock_eeprom = ras_eeprom_unlock,
+	.dump_raw_eeprom_table = ras_eeprom_dump_raw_eeprom_table,
 };
diff --git a/drivers/gpu/drm/amd/ras/core/eeprom.h b/drivers/gpu/drm/amd/ras/core/eeprom.h
index c2ec5fc77e9a..31c9eca95310 100644
--- a/drivers/gpu/drm/amd/ras/core/eeprom.h
+++ b/drivers/gpu/drm/amd/ras/core/eeprom.h
@@ -73,6 +73,8 @@ struct ras_eeprom_ip_func {
 	int (*get_eeprom_info)(struct ras_core_context *ras_core,
 		struct ras_eeprom_info *eeprom_info, bool fast_mode);
 	int (*unlock_eeprom)(struct ras_core_context *ras_core);
+	int (*dump_raw_eeprom_table)(struct ras_core_context *ras_core,
+		u8 *buf, u32 buf_size, u32 *valid_size);
 };
 
 struct ras_eeprom_control {
diff --git a/drivers/gpu/drm/amd/ras/core/eeprom_v3.c b/drivers/gpu/drm/amd/ras/core/eeprom_v3.c
index 2cc940ea8611..a5fcf5bc2f07 100644
--- a/drivers/gpu/drm/amd/ras/core/eeprom_v3.c
+++ b/drivers/gpu/drm/amd/ras/core/eeprom_v3.c
@@ -130,6 +130,21 @@
 
 #define to_ras_core_context(x) (container_of(x, struct ras_core_context, eeprom_mgr))
 
+static const char *tbl_hdr_str = " Signature    Version  FirstOffs       Size   Checksum\n";
+static const char *tbl_hdr_fmt = "0x%08X 0x%08X 0x%08X 0x%08X 0x%08X\n";
+#define tbl_hdr_fmt_size (5 * (2+8) + 4 + 1)
+static const char *rec_hdr_str =
+"Index  Offset ErrType Bank/CU          TimeStamp      Offs/Addr MemChl MCUMCID    RetiredPage\n";
+static const char *rec_hdr_fmt =
+	"%5d 0x%05X %7s    0x%02X 0x%016llX 0x%012llX   0x%02X    0x%02X 0x%012llX\n";
+#define rec_hdr_fmt_size (5 + 1 + 7 + 1 + 7 + 1 + 7 + 1 + 18 + 1 + 14 + 1 + 6 + 1 + 7 + 1 + 14 + 1)
+
+static const char *record_err_type_str[RAS_EEPROM_ERR_COUNT] = {
+	"ignore",
+	"re",
+	"ue",
+};
+
 static int __check_ras_table(struct ras_core_context *ras_core,
 			struct ras_eeprom_control *control);
 
@@ -1103,6 +1118,74 @@ static int ras_eeprom_v3_unlock(struct ras_core_context *ras_core)
 	return ras_eeprom_v3_correct_header_tag(control, RAS_TABLE_HDR_VAL);
 }
 
+static int ras_eeprom_v3_dump_raw_table(struct ras_core_context *ras_core,
+		u8 *buf, u32 buf_size, u32 *valid_size)
+{
+	struct ras_eeprom_control *ctl = ras_core->eeprom_mgr.ras_eeprom;
+	struct ras_eeprom_v3_ctx *ctx;
+	u8 tmp_buf[RAS_TABLE_RECORD_SIZE] = {0};
+	struct eeprom_umc_record record = {0};
+	int nr_recs, i, ret = 0;
+	u32 data_sz, len = 0, ai;
+
+	if (!ctl || !valid_size)
+		return -EINVAL;
+
+	ctx = ctl->eeprom_ip_ctx;
+	if (!ctx)
+		return -EINVAL;
+
+	mutex_lock(&ctx->ras_tbl_mutex);
+	nr_recs = ras_eeprom_v3_get_record_count(ras_core);
+	nr_recs = (nr_recs >= 0 && nr_recs < RAS_MAX_RECORD_COUNT) ?
+				nr_recs : RAS_MAX_RECORD_COUNT;
+
+	data_sz = strlen(tbl_hdr_str) + tbl_hdr_fmt_size +
+		strlen(rec_hdr_str) + (size_t)rec_hdr_fmt_size * nr_recs + 1;
+
+	if (buf_size < data_sz) {
+		ret = -EINVAL;
+		goto Out;
+	}
+
+	len += scnprintf(buf, data_sz, "%s", tbl_hdr_str);
+	len += scnprintf(buf + len, data_sz - len, tbl_hdr_fmt,
+				 ctx->tbl_hdr.header,
+				 ctx->tbl_hdr.version,
+				 ctx->tbl_hdr.first_rec_offset,
+				 ctx->tbl_hdr.tbl_size,
+				 ctx->tbl_hdr.checksum);
+	len += scnprintf(buf + len, data_sz - len, "%s", rec_hdr_str);
+
+	for (i = 0; i < nr_recs; i++) {
+		memset(tmp_buf, 0, sizeof(tmp_buf));
+		ai = RAS_RI_TO_AI(ctx, i);
+		ret = __ras_eeprom_v3_read(ctl, tmp_buf, ai, 1);
+		if (ret)
+			break;
+
+		__decode_table_record_from_buf(ctl, &record, tmp_buf);
+
+		len += scnprintf(buf + len, data_sz - len, rec_hdr_fmt,
+			i, RAS_INDEX_TO_OFFSET(ctx, ai),
+			(record.err_type < RAS_EEPROM_ERR_COUNT) ?
+				record_err_type_str[record.err_type] : "na",
+			record.bank,
+			record.ts,
+			record.offset,
+			record.mem_channel,
+			record.mcumc_id,
+			record.retired_row_pfn);
+	}
+Out:
+	mutex_unlock(&ctx->ras_tbl_mutex);
+
+	if (!ret)
+		*valid_size = len;
+
+	return ret;
+}
+
 struct ras_eeprom_ip_func ras_drv_eeprom_ops_v3 = {
 	.init = ras_eeprom_v3_init,
 	.fini = ras_eeprom_v3_fini,
@@ -1112,4 +1195,5 @@ struct ras_eeprom_ip_func ras_drv_eeprom_ops_v3 = {
 	.get_record_count = ras_eeprom_v3_get_record_count,
 	.get_eeprom_info = ras_eeprom_v3_get_eeprom_info,
 	.unlock_eeprom = ras_eeprom_v3_unlock,
+	.dump_raw_eeprom_table = ras_eeprom_v3_dump_raw_table,
 };
diff --git a/drivers/gpu/drm/amd/ras/core/eeprom_v5.c b/drivers/gpu/drm/amd/ras/core/eeprom_v5.c
index ec965cd772b6..026c4f0d6675 100644
--- a/drivers/gpu/drm/amd/ras/core/eeprom_v5.c
+++ b/drivers/gpu/drm/amd/ras/core/eeprom_v5.c
@@ -68,6 +68,25 @@
 
 #define RAS_TABLE_V5_MAJOR_VER  5
 
+#define RAS_TABLE_V5_DUMP_FALLBACK_REC_NUM	128
+
+static const char *ras_eeprom_v5_dump_hdr_title_str = "RAS Table Header:\n";
+static const char *ras_eeprom_v5_dump_hdr_info_fmt =
+	"  Major: %u    minor: %u   size: %u  checksum: 0x%02x   status: %s\n";
+static const char *ras_eeprom_v5_dump_hdr_field_fmt = "  %-14s: 0x%05x, %u\n";
+
+static const char *ras_eeprom_v5_dump_bank_title_str = "\nBank Status:\n";
+static const char *ras_eeprom_v5_dump_bank_hdr_fmt =
+	"  %-4s | %-8s | %-6s | %-10s | %-6s | %-4s | %-8s | %s\n";
+static const char *ras_eeprom_v5_dump_bank_row_fmt =
+	"  %-4c | %-8u | %-6u | %-10s | %-6u | %-4u | %-8s | %s\n";
+
+static const char *ras_eeprom_v5_dump_rec_title_str = "\nBad page record:\n";
+static const char *ras_eeprom_v5_dump_rec_hdr_fmt =
+	"  %-6s | %-20s | %-18s | %-18s | %-11s | %-9s | %-8s | %s\n";
+static const char *ras_eeprom_v5_dump_rec_row_fmt =
+	"  %-6u | %-20llu | %-18s | %-18s | %-11s | %-9s | %-8s | %s\n";
+
 static struct ras_eeprom_v5_ctx *ras_eeprom_v5_get_ctx(
 		struct ras_core_context *ras_core)
 {
@@ -103,11 +122,32 @@ static bool ras_eeprom_v5_verify_checksum(void *data, u32 data_sz)
 	return buf[0] == csum;
 }
 
+static u8 ras_eeprom_v5_calc_checksum(void *data, u32 data_sz)
+{
+	u8 *buf = data;
+	u8 csum = 0;
+	u32 i;
+
+	for (i = 1; i < data_sz; i++)
+		csum += buf[i];
+
+	return csum;
+}
+
+static int xfer_op_check(u32 expected, int ret)
+{
+	if (ret < 0)
+		return ret;
+
+	return (ret < expected) ? -EIO : 0;
+}
+
 static int ras_eeprom_v5_read_table_header(struct ras_core_context *ras_core,
 		struct ras_eeprom_v5_table_header *hdr)
 {
-	return ras_eeprom_xfer_read(ras_core, RAS_TABLE_V5_HDR_START,
-			hdr, sizeof(*hdr));
+	return xfer_op_check(sizeof(*hdr),
+		ras_eeprom_xfer_read(ras_core, RAS_TABLE_V5_HDR_START,
+			hdr, sizeof(*hdr)));
 }
 
 static int ras_eeprom_v5_write_table_header(struct ras_core_context *ras_core,
@@ -115,8 +155,9 @@ static int ras_eeprom_v5_write_table_header(struct ras_core_context *ras_core,
 {
 	ras_eeprom_v5_add_checksum(hdr, sizeof(*hdr));
 
-	return ras_eeprom_xfer_write(ras_core, RAS_TABLE_V5_HDR_START,
-			hdr, sizeof(*hdr));
+	return xfer_op_check(sizeof(*hdr),
+		ras_eeprom_xfer_write(ras_core, RAS_TABLE_V5_HDR_START,
+			hdr, sizeof(*hdr)));
 }
 
 static int ras_eeprom_v5_reset_table_header(struct ras_core_context *ras_core,
@@ -136,8 +177,9 @@ static int ras_eeprom_v5_reset_table_header(struct ras_core_context *ras_core,
 static int ras_eeprom_v5_read_status_bank_a(struct ras_core_context *ras_core,
 		struct ras_eeprom_v5_status_bank *bank)
 {
-	return ras_eeprom_xfer_read(ras_core, RAS_TABLE_V5_STATUS_A_START,
-			bank, sizeof(*bank));
+	return xfer_op_check(sizeof(*bank),
+		ras_eeprom_xfer_read(ras_core, RAS_TABLE_V5_STATUS_A_START,
+			bank, sizeof(*bank)));
 }
 
 static int ras_eeprom_v5_write_status_bank_a(struct ras_core_context *ras_core,
@@ -145,15 +187,17 @@ static int ras_eeprom_v5_write_status_bank_a(struct ras_core_context *ras_core,
 {
 	ras_eeprom_v5_add_checksum(bank, sizeof(*bank));
 
-	return ras_eeprom_xfer_write(ras_core, RAS_TABLE_V5_STATUS_A_START,
-			bank, sizeof(*bank));
+	return xfer_op_check(sizeof(*bank),
+		ras_eeprom_xfer_write(ras_core, RAS_TABLE_V5_STATUS_A_START,
+			bank, sizeof(*bank)));
 }
 
 static int ras_eeprom_v5_read_status_bank_b(struct ras_core_context *ras_core,
 		struct ras_eeprom_v5_status_bank *bank)
 {
-	return ras_eeprom_xfer_read(ras_core, RAS_TABLE_V5_STATUS_B_START,
-			bank, sizeof(*bank));
+	return xfer_op_check(sizeof(*bank),
+		ras_eeprom_xfer_read(ras_core, RAS_TABLE_V5_STATUS_B_START,
+			bank, sizeof(*bank)));
 }
 
 static int ras_eeprom_v5_write_status_bank_b(struct ras_core_context *ras_core,
@@ -161,8 +205,9 @@ static int ras_eeprom_v5_write_status_bank_b(struct ras_core_context *ras_core,
 {
 	ras_eeprom_v5_add_checksum(bank, sizeof(*bank));
 
-	return ras_eeprom_xfer_write(ras_core, RAS_TABLE_V5_STATUS_B_START,
-			bank, sizeof(*bank));
+	return xfer_op_check(sizeof(*bank),
+		ras_eeprom_xfer_write(ras_core, RAS_TABLE_V5_STATUS_B_START,
+			bank, sizeof(*bank)));
 }
 
 static bool bank_a_is_newer(struct ras_eeprom_v5_status_bank *a,
@@ -271,10 +316,11 @@ static int ras_eeprom_v5_read_record(struct ras_core_context *ras_core,
 {
 	int ret;
 
-	ret = ras_eeprom_xfer_read(ras_core,
+	ret = xfer_op_check(sizeof(*record),
+		ras_eeprom_xfer_read(ras_core,
 			RAS_TABLE_V5_RECORD_START +
 			idx * RAS_TABLE_V5_BAD_PAGE_RECORD_SIZE,
-			record, sizeof(*record));
+			record, sizeof(*record)));
 	if (ret)
 		return ret;
 
@@ -292,10 +338,11 @@ static int ras_eeprom_v5_write_record(struct ras_core_context *ras_core,
 {
 	ras_eeprom_v5_add_checksum(record, sizeof(*record));
 
-	return ras_eeprom_xfer_write(ras_core,
+	return xfer_op_check(sizeof(*record),
+		ras_eeprom_xfer_write(ras_core,
 			RAS_TABLE_V5_RECORD_START +
 			idx * RAS_TABLE_V5_BAD_PAGE_RECORD_SIZE,
-			record, sizeof(*record));
+			record, sizeof(*record)));
 }
 
 static int ras_eeprom_v5_read_records(struct ras_core_context *ras_core,
@@ -737,6 +784,213 @@ static int ras_eeprom_v5_unlock(struct ras_core_context *ras_core)
 	return ras_eeprom_v5_reset_health_status(ras_core, RAS_TABLE_HEALTH_OK);
 }
 
+static void verify_status_to_buf(char *buf, size_t size,
+		bool ok, u8 calc_checksum)
+{
+	if (ok)
+		scnprintf(buf, size, "OK");
+	else
+		scnprintf(buf, size, "Fail(0x%02x)", calc_checksum);
+}
+
+static u32 dump_hdr_to_buf(u8 *buf, u32 buf_size,
+		struct ras_eeprom_v5_table_header *hdr)
+{
+	u8 calc_checksum = ras_eeprom_v5_calc_checksum(hdr, sizeof(*hdr));
+	char status_str[24];
+	u32 len = 0;
+
+	verify_status_to_buf(status_str, sizeof(status_str),
+			hdr->checksum == calc_checksum, calc_checksum);
+
+	len += scnprintf(buf + len, buf_size - len, "%s",
+			ras_eeprom_v5_dump_hdr_title_str);
+	len += scnprintf(buf + len, buf_size - len,
+			ras_eeprom_v5_dump_hdr_info_fmt,
+			hdr->major_ver, hdr->minor_ver, hdr->size, hdr->checksum,
+			status_str);
+	len += scnprintf(buf + len, buf_size - len,
+			ras_eeprom_v5_dump_hdr_field_fmt,
+			"bad_page_table", hdr->bad_page_table.addr,
+			hdr->bad_page_table.count);
+
+	return len;
+}
+
+static u32 dump_bank_to_buf(u8 *buf, u32 buf_size,
+		struct ras_eeprom_v5_status_bank *bank_a,
+		struct ras_eeprom_v5_status_bank *bank_b,
+		bool *bank_a_ok, bool *bank_b_ok)
+{
+	char status_str[24], health_str[16], checksum_str[16];
+	u8 checksum_a, checksum_b;
+	u32 len = 0;
+
+	checksum_a = ras_eeprom_v5_calc_checksum(bank_a, sizeof(*bank_a));
+	checksum_b = ras_eeprom_v5_calc_checksum(bank_b, sizeof(*bank_b));
+	*bank_a_ok = (bank_a->checksum == checksum_a);
+	*bank_b_ok = (bank_b->checksum == checksum_b);
+
+	len += scnprintf(buf + len, buf_size - len, "%s",
+			ras_eeprom_v5_dump_bank_title_str);
+	len += scnprintf(buf + len, buf_size - len,
+			ras_eeprom_v5_dump_bank_hdr_fmt,
+			"Bank", "Version", "SeqNo", "Health",
+			"Count", "RMA", "Checksum", "Status");
+
+	verify_status_to_buf(status_str, sizeof(status_str),
+			*bank_a_ok, checksum_a);
+	scnprintf(health_str, sizeof(health_str), "0x%08x", bank_a->health_status);
+	scnprintf(checksum_str, sizeof(checksum_str), "0x%02x", bank_a->checksum);
+	len += scnprintf(buf + len, buf_size - len,
+			ras_eeprom_v5_dump_bank_row_fmt,
+			'A', bank_a->version, bank_a->seqno, health_str,
+			bank_a->record_count, bank_a->rma_status, checksum_str,
+			status_str);
+
+	verify_status_to_buf(status_str, sizeof(status_str),
+			*bank_b_ok, checksum_b);
+	scnprintf(health_str, sizeof(health_str), "0x%08x", bank_b->health_status);
+	scnprintf(checksum_str, sizeof(checksum_str), "0x%02x", bank_b->checksum);
+	len += scnprintf(buf + len, buf_size - len,
+			ras_eeprom_v5_dump_bank_row_fmt,
+			'B', bank_b->version, bank_b->seqno, health_str,
+			bank_b->record_count, bank_b->rma_status, checksum_str,
+			status_str);
+
+	return len;
+}
+
+static u32 dump_rec_to_buf(u8 *buf, u32 buf_size,
+		u32 idx, struct ras_eeprom_v5_bad_page_record *rec)
+{
+	char status_str[24], addr_str[24], ipid_str[24];
+	char recbits_str[16], umcbits_str[16], checksum_str[16];
+	u8 calc_checksum;
+	u32 len = 0;
+
+	calc_checksum = ras_eeprom_v5_calc_checksum(rec, sizeof(*rec));
+	verify_status_to_buf(status_str, sizeof(status_str),
+			rec->checksum == calc_checksum, calc_checksum);
+	scnprintf(addr_str, sizeof(addr_str), "0x%016llx", rec->addr);
+	scnprintf(ipid_str, sizeof(ipid_str), "0x%016llx", rec->ipid);
+	scnprintf(recbits_str, sizeof(recbits_str), "0x%02x", rec->record_bits);
+	scnprintf(umcbits_str, sizeof(umcbits_str), "0x%04x", rec->umc_bits);
+	scnprintf(checksum_str, sizeof(checksum_str), "0x%02x", rec->checksum);
+
+	len += scnprintf(buf + len, buf_size - len,
+			ras_eeprom_v5_dump_rec_row_fmt,
+			idx, rec->timestamp, addr_str, ipid_str,
+			recbits_str, umcbits_str, checksum_str,
+			status_str);
+
+	return len;
+}
+
+static int ras_eeprom_v5_dump_raw_table(struct ras_core_context *ras_core,
+		u8 *buf, u32 buf_size, u32 *valid_size)
+{
+	struct ras_eeprom_v5_ctx *ctx = ras_eeprom_v5_get_ctx(ras_core);
+	struct ras_eeprom_v5_table_header hdr = {0};
+	struct ras_eeprom_v5_status_bank bank_a = {0};
+	struct ras_eeprom_v5_status_bank bank_b = {0};
+	struct ras_eeprom_v5_bad_page_record rec;
+	bool bank_a_ok, bank_b_ok;
+	u32 nr_recs, i, len = 0;
+	int ret;
+
+	if (!ctx || !valid_size)
+		return -EINVAL;
+
+	mutex_lock(&ctx->ras_tbl_mutex);
+
+	ret = xfer_op_check(sizeof(hdr),
+		ras_eeprom_xfer_read(ras_core,
+			RAS_TABLE_V5_HDR_START, &hdr, sizeof(hdr)));
+	if (ret) {
+		len += scnprintf(buf + len, buf_size - len,
+				"Failed to read RAS table header, ret:%d\n", ret);
+		goto interrupted;
+	}
+	len += dump_hdr_to_buf(buf + len, buf_size - len, &hdr);
+
+	ret = xfer_op_check(sizeof(bank_a),
+		ras_eeprom_xfer_read(ras_core,
+			RAS_TABLE_V5_STATUS_A_START, &bank_a, sizeof(bank_a)));
+	if (ret) {
+		len += scnprintf(buf + len, buf_size - len,
+				"Failed to read RAS status bank A, ret:%d\n", ret);
+		goto interrupted;
+	}
+
+	ret = xfer_op_check(sizeof(bank_b),
+		ras_eeprom_xfer_read(ras_core,
+			RAS_TABLE_V5_STATUS_B_START, &bank_b, sizeof(bank_b)));
+	if (ret) {
+		len += scnprintf(buf + len, buf_size - len,
+				"Failed to read RAS status bank B, ret:%d\n", ret);
+		goto interrupted;
+	}
+	len += dump_bank_to_buf(buf + len, buf_size - len,
+			&bank_a, &bank_b, &bank_a_ok, &bank_b_ok);
+
+	/* Use the record count of the newest valid status bank; if neither
+	 * bank is valid, fall back to dumping only the first N records.
+	 */
+	if (bank_a_ok && bank_b_ok)
+		nr_recs = bank_a_is_newer(&bank_a, &bank_b) ?
+				bank_a.record_count : bank_b.record_count;
+	else if (bank_a_ok)
+		nr_recs = bank_a.record_count;
+	else if (bank_b_ok)
+		nr_recs = bank_b.record_count;
+	else
+		nr_recs = RAS_TABLE_V5_DUMP_FALLBACK_REC_NUM;
+
+	if (nr_recs > RAS_TABLE_V5_MAX_RECORD_NUM)
+		nr_recs = RAS_TABLE_V5_MAX_RECORD_NUM;
+
+	len += scnprintf(buf + len, buf_size - len, "%s",
+			ras_eeprom_v5_dump_rec_title_str);
+	len += scnprintf(buf + len, buf_size - len,
+			ras_eeprom_v5_dump_rec_hdr_fmt,
+			"Index", "Timestamp", "ADDR", "IPID",
+			"Record Bits", "UMC Bits", "Checksum", "Status");
+
+	for (i = 0; i < nr_recs; i++) {
+		ret = xfer_op_check(sizeof(rec),
+			ras_eeprom_xfer_read(ras_core,
+				RAS_TABLE_V5_RECORD_START +
+				i * RAS_TABLE_V5_BAD_PAGE_RECORD_SIZE,
+				&rec, sizeof(rec)));
+		if (ret) {
+			len += scnprintf(buf + len, buf_size - len,
+					"Failed to read bad page record %u, ret:%d\n",
+					i, ret);
+			goto interrupted;
+		}
+
+		len += dump_rec_to_buf(buf + len, buf_size - len,
+				i, &rec);
+	}
+
+	len += scnprintf(buf + len, buf_size - len,
+			"\n---Dump Complete!-----\n");
+
+	mutex_unlock(&ctx->ras_tbl_mutex);
+	*valid_size = len;
+
+	return 0;
+
+interrupted:
+	len += scnprintf(buf + len, buf_size - len,
+			"\n---Dump Interrupted, ret:%d-----\n", ret);
+	mutex_unlock(&ctx->ras_tbl_mutex);
+	*valid_size = len;
+
+	return 0;
+}
+
 struct ras_eeprom_ip_func ras_drv_eeprom_ops_v5 = {
 	.init = ras_eeprom_v5_init,
 	.fini = ras_eeprom_v5_fini,
@@ -746,4 +1000,5 @@ struct ras_eeprom_ip_func ras_drv_eeprom_ops_v5 = {
 	.get_record_count = ras_eeprom_v5_get_record_count,
 	.get_eeprom_info = ras_eeprom_v5_get_eeprom_info,
 	.unlock_eeprom = ras_eeprom_v5_unlock,
+	.dump_raw_eeprom_table = ras_eeprom_v5_dump_raw_table,
 };
diff --git a/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.c b/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.c
index cab2d763fc79..03f853202e2f 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.c
@@ -425,3 +425,18 @@ bool ras_eeprom_mgr_fw_record_enabled(struct ras_core_context *ras_core)
 
 	return mgr->fw_record_enabled;
 }
+
+int ras_eeprom_mgr_dump_raw_eeprom_table(struct ras_core_context *ras_core,
+		u8 *buf, u32 buf_size, u32 *valid_size)
+{
+	struct ras_eeprom_mgr *mgr = &ras_core->eeprom_mgr;
+
+	if (__ras_eeprom_disabled(ras_core))
+		return 0;
+
+	if (!mgr->eeprom_ops || !mgr->eeprom_ops->dump_raw_eeprom_table)
+		return -EOPNOTSUPP;
+
+	return mgr->eeprom_ops->dump_raw_eeprom_table(ras_core,
+			buf, buf_size, valid_size);
+}
diff --git a/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.h b/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.h
index b15682b44a6e..07feea15d3da 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.h
@@ -84,6 +84,8 @@ struct ras_eeprom_ops {
 	int (*get_eeprom_info)(struct ras_core_context *ras_core,
 		struct ras_eeprom_info *eeprom_info, bool fast_mode);
 	int (*unlock_eeprom)(struct ras_core_context *ras_core);
+	int (*dump_raw_eeprom_table)(struct ras_core_context *ras_core,
+		u8 *buf, u32 buf_size, u32 *valid_size);
 };
 
 struct ras_eeprom_mgr {
@@ -121,4 +123,6 @@ int ras_core_enable_early_init_service(struct ras_core_context *ras_core,
 bool ras_eeprom_mgr_early_init_service_supported(struct ras_core_context *ras_core);
 bool ras_eeprom_mgr_fw_record_enabled(struct ras_core_context *ras_core);
 int  ras_eeprom_mgr_dump_fw_records(struct ras_core_context *ras_core);
+int ras_eeprom_mgr_dump_raw_eeprom_table(struct ras_core_context *ras_core,
+		u8 *buf, u32 buf_size, u32 *valid_size);
 #endif
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
index 30f2312e3700..7bacccb70bd0 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
@@ -889,3 +889,21 @@ int amdgpu_ras_mgr_early_init_service(struct amdgpu_device *adev)
 
 	return ret;
 }
+
+int amdgpu_ras_mgr_dump_raw_eeprom_table(struct amdgpu_device *adev,
+		u8 *buf, u32 buf_size, u32 *valid_size)
+{
+	struct amdgpu_ras_mgr *ras_mgr = amdgpu_ras_mgr_get_context(adev);
+
+	if (!buf || !buf_size || !valid_size)
+		return -EINVAL;
+
+	if (!amdgpu_ras_mgr_is_ready(adev))
+		return -EPERM;
+
+	if (ras_eeprom_mgr_fw_record_enabled(ras_mgr->ras_core))
+		return -EOPNOTSUPP;
+
+	return ras_eeprom_mgr_dump_raw_eeprom_table(ras_mgr->ras_core,
+				buf, buf_size, valid_size);
+}
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h
index 99b3e6995e12..3d4eca4ac2f1 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h
@@ -92,4 +92,6 @@ int amdgpu_ras_mgr_lookup_bad_pages_in_a_row(struct amdgpu_device *adev,
 		uint64_t addr, uint64_t *nps_page_addr, uint32_t max_page_count);
 int amdgpu_ras_mgr_set_debug_mode(struct amdgpu_device *adev, bool enable);
 bool amdgpu_ras_mgr_get_debug_mode(struct amdgpu_device *adev);
+int amdgpu_ras_mgr_dump_raw_eeprom_table(struct amdgpu_device *adev,
+		u8 *buf, u32 buf_size, u32 *valid_size);
 #endif
-- 
2.43.0

