Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 701EB606A682
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WE59TuKm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E30A510EAEC;
	Mon, 28 Dec 2026 02:54:06 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010002.outbound.protection.outlook.com [52.101.85.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8F9D10EAEB
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:54:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=simYKeaBcfk42RiTNC6QFF/mTlxCeLJOEdq5DUAw7OmdLC8n/OfMNhW90v2RWf376VgdWdzXJAwDSUZKnJLJIJMUCRXzY4l8B3758zuxrcWP85OjIMtQblcEfUNv/zYrfEh8eM72DxRri0fD5tU90g4vrfpQAfbh4ZWVilUf86Lmeo/Z8eoh+jW+y4hPosworvl5NaEiMMwrwmHafAQkQrM5rYNOBEGQtUlraIwbZf83uobVuWRy+/4MwZPhIvQqRUj9mXyVZJcPqlGEpZ7LzDY6aNOgd5FBNnSprKqDu1WDnEIln+Tr1ckt4uo4Y/391+m0OTNIisnTX6GguA6ORw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=McfJfirGgkvoRo0krPtMChkEw5mtNmwgIci8tH8vAEs=;
 b=EVk97C4enQ9F46U7jdwuWc5BpCqXbaseKLLTFY/9ayB/zfaWfdJq673udGf9C9qrv0mrW/0YQdCTyK9aR++3sVrnvmUJ1Za2B1MNibJVLnK/nDOQkNAyQyMFJ/7WyxsaaIj1IY052CuZx1V7dACkHPcx27Fs2m/8+5bNz40V0josj4Q9205Iut8stJJjK2hTshTX1W0IbafxYHIrVGsWCWZda4FKGje0nrBw1shKLPlQndbSdiEQEiu2dChXUupeHXQd7kJzbV5aL9fa3JEiWrJHNK4pIDMTO6z6Ta9XIqT/teNlK5u014E6pis0b8N0nHBkmaE9oqyQ6s6q0YTbxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=McfJfirGgkvoRo0krPtMChkEw5mtNmwgIci8tH8vAEs=;
 b=WE59TuKm1YowzDFUxG/DA78vzY2LgY2/8Jm9v/oSOu/zSLflPQgzSk+r72J2lwhRN2p4zzYQwopQ8jtjyxXZ1zZ4/mZhy4B1bgu6gh7ybwXlSKXYgGZ9Ofo42jH4IqZzAuMJxB/F3losO8htixrV4/3OATJL99UUHaz9BiiazXY=
Received: from MW4PR04CA0094.namprd04.prod.outlook.com (2603:10b6:303:83::9)
 by IA3PR12MB373595.namprd12.prod.outlook.com (2603:10b6:208:711::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:53:55 +0000
Received: from MW3PEPF00001656.namprd21.prod.outlook.com
 (2603:10b6:303:83:cafe::66) by MW4PR04CA0094.outlook.office365.com
 (2603:10b6:303:83::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:53:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001656.mail.protection.outlook.com (10.167.249.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:53:54 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:53:48 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 15/38] drm/amd/ras: fill CPER FRU Id with the device CUID on
 ACA v5
Date: Mon, 28 Dec 2026 10:51:13 +0800
Message-ID: <20261228025136.2488454-15-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228025136.2488454-1-YiPeng.Chai@amd.com>
References: <20261228025136.2488454-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001656:EE_|IA3PR12MB373595:EE_
X-MS-Office365-Filtering-Correlation-Id: e1e37611-18f7-4fa8-4cb5-08df648dcfd7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|261009223027099003|18002099003|22082099003|261026130827099003|261102123227099003|261026135527099003|261026121527099003|261022105027099003|261022113327099003|261026140227099003|261022075727099003|261028144727099003|261022115727099003|261021133027099003|261021130227099003|261021135927099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 6kGjM3qItzAWVf5hy14NuQbGt3/McMfSOxFGj3fparyeKL+2RdL2Y7OdBcatX66ZM/pi7ih1tToqdxEmfSV/Pjz00Zv5cneUAyP6RvoKuciA7WXcMTz2nF2Zd64Cd+RqxqH0Bz6EhbQpdD5x129DD4fgybbA2HrrihqwYfx34zw8nX9H+iW+WbU1tWjcZ4/yJ1JXPaI3MumJcOyScm6drKIMiPPtw9mFmEUq2mVBmGPLQaAWfNrIoe8ujosFK6NVr624IUiMkNKdeF43PGz8YFIIKaqN2kfoRrHKqIXq3iBKGmBcXUfnXWSZBHbc5HG7nTaC2qJhL3T04Gs8WjCyfPr2WYO0uxZaucU0+bO0bh9YIZg2XMltUGn/CQ3x/F4Mjlaq1DtkbxqDkZER43wIhOMCbql/pYgvKpPkghIRFNLyNQMIzYXryjpOkYUFJfgTWt8LqBepZ6dG4VC7eLzMKAwY9x6Vc7skESl42W9iwjp4D2qxClnYdnYO18iu2KLuqck+kTK8wOPqva4dggtTxjItf1l5/5RB5bv0ri1R1C8Z1CBALFDXqaJOhi07/te5DN9SduE8Xc5q4H9MJbv9MYs0S+UKJOVhS/aIZYbQZWzhuBLSel+U2iVshMC1Vzg7kUHnzELBvjmRC4ewaNx6I9vn4c6MZ9YWcPXmuJZfhmj2hNhhvzeQjcsUks7K4fV9KV8cRDM8sZ7R6tDILpkmtQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261026130827099003)(261102123227099003)(261026135527099003)(261026121527099003)(261022105027099003)(261022113327099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022115727099003)(261021133027099003)(261021130227099003)(261021135927099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: mLQl/BuS/KO2NjIqLVvWmk8XDBHzYXsKHXGjkKYMbEmYBQQn+xveIEJ13IV2+2X3ZdzmU9gHRHmqaplwfjoapNtgbxDvarmbXu/ZluVsbZ553dX9EAtQp/XWV835WQj3w4crcVqwidih3cvwCqWeYxU8HTQJjhMB7gzPJ/b8QONmZm4j6tzhjJOc/9MY9UdIl2/H7Uzn5SN5Z9BwAuFsQXvZcx6xHUzVxRuBez2ocr+MiPuICO8Yrl/k37qI0qKD/JlpFJ7qK1zU+0Vsp93c3Llz022cq/DV6CeLiUNsuOvC+W7NLLgSNOZ2yUNzXX1/HQ4Q2a+/IVKBIySC2JPt+XJY12y/bH65qV2AXS/HVMLg2TgtmAYfspzLAP+wlrnjXFUaoaLCcsQxf/2fU4VFWaULQd8BJSvMudEOHpRF/vhfl2KPebFTfYzvSWxaden8
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:53:54.8682 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e1e37611-18f7-4fa8-4cb5-08df648dcfd7
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001656.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB373595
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

From: Xiang Liu <xiang.liu@amd.com>

Encode the device CUID (serial, unit id, revision, device/vendor id and
GPU device type) as a UUIDv8 and report it in the FRU Id of each GPU
section descriptor. Fall back to the PCIe DSN when no unique id is
reported by firmware.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Acked-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras.h            |  2 +
 drivers/gpu/drm/amd/ras/core/ras_cper.c       | 17 +++++++++
 drivers/gpu/drm/amd/ras/core/ras_cper.h       |  3 ++
 drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c  | 38 +++++++++++++++++++
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c  |  4 +-
 5 files changed, 63 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras.h b/drivers/gpu/drm/amd/ras/core/ras.h
index cf1f33d6cad1..cf0c034be371 100644
--- a/drivers/gpu/drm/amd/ras/core/ras.h
+++ b/drivers/gpu/drm/amd/ras/core/ras.h
@@ -256,6 +256,8 @@ struct device_system_info {
 	uint32_t vendor_id;
 	uint32_t socket_id;
 	uint64_t unique_id;
+	u16 unit_id;
+	u8 revision_id;
 	u8 smbios_uuid[16];
 	bool smbios_uuid_valid;
 	u8 fru_part_number[16];
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper.c b/drivers/gpu/drm/amd/ras/core/ras_cper.c
index 86c2142707ca..7d1707a2d8e0 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper.c
@@ -318,6 +318,21 @@ static void cper_fill_log_fru_text(struct ras_core_context *ras_core,
 		memcpy(descriptor->fru_text, ctx->fru_text, sizeof(ctx->fru_text));
 }
 
+static void cper_fill_fru_id(struct ras_core_context *ras_core,
+			     struct cper_section_desc *descriptor)
+{
+	const struct ras_cper_ip_func *ip_func = ras_core->ras_cper.ip_func;
+	struct device_system_info dev_info = {0};
+
+	if (!ip_func || !ip_func->fill_fru_id ||
+	    ras_core_get_device_system_info(ras_core, &dev_info))
+		return;
+
+	descriptor->valid_bits.fru_id =
+		ip_func->fill_fru_id(descriptor->fru_id,
+				     sizeof(descriptor->fru_id), &dev_info);
+}
+
 static void fill_processor_error_info(struct cper_processor_error_info *error_info,
 		u64 status)
 {
@@ -462,6 +477,7 @@ static int cper_build_single_record(struct ras_core_context *ras_core,
 
 		fill_section_descriptor(ras_core, descriptor, sev,
 			sec_type, sec_off, profile->section_size);
+		cper_fill_fru_id(ras_core, descriptor);
 		cper_fill_log_fru_text(ras_core, profile, descriptor, &batch_logs[i]);
 
 		profile->fill_section(ras_core, section, &batch_logs[i], sev);
@@ -505,6 +521,7 @@ static int cper_build_multiple_records(struct ras_core_context *ras_core,
 
 		fill_section_descriptor(ras_core, descriptor, sev, sec_type,
 			RAS_HDR_LEN + RAS_SEC_DESC_LEN, profile->section_size);
+		cper_fill_fru_id(ras_core, descriptor);
 		cper_fill_log_fru_text(ras_core, profile, descriptor, log);
 
 		profile->fill_section(ras_core, section, log, sev);
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper.h b/drivers/gpu/drm/amd/ras/core/ras_cper.h
index 0514d878e6af..f1fa07f52aa1 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper.h
@@ -412,9 +412,12 @@ struct ras_event_profile_map {
 };
 
 struct ras_boot_err_ctx;
+struct device_system_info;
 
 struct ras_cper_ip_func {
 	u8 (*get_sec_rev_major)(const struct ras_cper_guid *sec_type);
+	bool (*fill_fru_id)(char *fru_id, size_t len,
+			    const struct device_system_info *dev_info);
 	void (*fill_fru_text)(char *fru_text, size_t len, u32 socket_id);
 	bool (*get_bank_fru_text)(const u64 *bank_regs, char *fru_text, size_t len);
 	void (*set_latent_err)(struct cper_section_desc *descriptor, bool latent);
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
index 34b2d752b0d0..ea999674fc31 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
@@ -34,6 +34,9 @@
 #define CPER_V5_0_MCA_STATUS_SYNDV		BIT_ULL(53)
 #define CPER_V5_0_MCA_CONFIG_FRUTEXT		BIT_ULL(9)
 
+#define CPER_V5_0_CUID_DEVICE_TYPE_GPU		0x3
+#define CPER_V5_0_CUID_LEN			16
+
 static const struct ras_cper_guid processor_section_type =
 	PROC_ERR__SECTION_TYPE;
 
@@ -43,6 +46,40 @@ static u8 cper_v5_0_get_sec_rev_major(const struct ras_cper_guid *sec_type)
 		CPER_SEC__MAJOR_REV_31 : CPER_SEC__MAJOR_REV_32;
 }
 
+static bool cper_v5_0_fill_fru_id(char *fru_id, size_t len,
+				  const struct device_system_info *dev_info)
+{
+	u8 id[CPER_V5_0_CUID_LEN];
+	u8 *uuid = (u8 *)fru_id;
+	int i;
+
+	memset(fru_id, 0, len);
+	if (len < CPER_V5_0_CUID_LEN || !dev_info->unique_id)
+		return false;
+
+	for (i = 0; i < 8; i++)
+		id[i] = (dev_info->unique_id >> (8 * i)) & 0xff;
+	id[8] = dev_info->unit_id & 0xff;
+	id[9] = dev_info->revision_id;
+	id[10] = dev_info->device_id & 0xff;
+	id[11] = (dev_info->device_id >> 8) & 0xff;
+	id[12] = dev_info->vendor_id & 0xff;
+	id[13] = (dev_info->vendor_id >> 8) & 0xff;
+	id[14] = (((dev_info->unit_id >> 8) & 0x3f) << 2) |
+		 (CPER_V5_0_CUID_DEVICE_TYPE_GPU >> 2);
+	id[15] = (CPER_V5_0_CUID_DEVICE_TYPE_GPU & 0x3) << 6;
+
+	/* UUIDv8 (RFC 9562): version 8 at bits 48-51, variant 10b at bits 64-65 */
+	memcpy(uuid, id, 6);
+	uuid[6] = 0x80 | (id[6] >> 4);
+	uuid[7] = (id[6] << 4) | (id[7] >> 4);
+	uuid[8] = 0x80 | ((id[7] & 0x0f) << 2) | (id[8] >> 6);
+	for (i = 9; i < CPER_V5_0_CUID_LEN; i++)
+		uuid[i] = ((id[i - 1] & 0x3f) << 2) | (id[i] >> 6);
+
+	return true;
+}
+
 static void cper_v5_0_fill_fru_text(char *fru_text, size_t len, u32 socket_id)
 {
 	memset(fru_text, 0, len);
@@ -182,6 +219,7 @@ static enum ras_log_event cper_v5_0_get_bank_event(const u64 *bank_regs)
 
 const struct ras_cper_ip_func ras_cper_func_v5_0 = {
 	.get_sec_rev_major = cper_v5_0_get_sec_rev_major,
+	.fill_fru_id = cper_v5_0_fill_fru_id,
 	.fill_fru_text = cper_v5_0_fill_fru_text,
 	.get_bank_fru_text = cper_v5_0_get_bank_fru_text,
 	.set_latent_err = cper_v5_0_set_latent_err,
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
index ab703ba09b0f..6e0c24201628 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
@@ -231,7 +231,9 @@ static int amdgpu_ras_sys_get_device_system_info(struct ras_core_context *ras_co
 	dev_info->device_id = adev->pdev->device;
 	dev_info->vendor_id = adev->pdev->vendor;
 	dev_info->socket_id = adev->smuio.funcs->get_socket_id(adev);
-	dev_info->unique_id = adev->unique_id;
+	dev_info->unique_id = adev->unique_id ? : pci_get_dsn(adev->pdev);
+	dev_info->unit_id = adev->unitid;
+	dev_info->revision_id = adev->pdev->revision;
 	uuid = dmi_get_system_info(DMI_PRODUCT_UUID);
 	dev_info->smbios_uuid_valid = uuid && !guid_parse(uuid, &smbios_uuid);
 	memset(dev_info->smbios_uuid, 0, sizeof(dev_info->smbios_uuid));
-- 
2.43.0

