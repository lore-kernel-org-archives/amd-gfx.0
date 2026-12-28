Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB69B606A682
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=10Xayb7D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 563CD10EAEB;
	Mon, 28 Dec 2026 02:54:11 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010057.outbound.protection.outlook.com [52.101.61.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C59310EADD
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:53:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g5D0UBO4sefCOZKlUl9Z4e8FyLo27fwqKqnb8psJqXzycSR44Hw+bAXY5MOJJSg4H8ygYFbr5clt1btNHUzKLg/c5qI5CzrBT8rWjua0PjFxAxLECArXCovulOxnZBLYOmaJm/geFjiXghUZRj0cvAM/yOBae7LW0tmKAqNaorW157FX98VOY5y3QyaVhH7kXPW8wnlVD9R4C1GH3maBm3XM7tNSAOXrTl55ck5hR+OL75tEL8JqUhZERJgEITGUYxWvdOHo+Z/+W2GbD2/3OAyBiLidQwq42w9Zg5Tre7R8gLkaRQM7sYrjlL6A+WKBWLPK1UJjnqjzIv1XPgQ7AA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qpMwsFpsdzyaQgV4i8d/v5vUlGgPYUFNZ37m2dmD8NE=;
 b=DsiMYYLCivd4lYYLau/rVWRVJG2x9Mtk4lZ5JQIXh/z5K+AJ7Go4fZuD2C66pGW9diFEnYwymJ6mmwVCv59nCQJSPgblTSs8KevcAZUMjoi9n8JlpWDzoCqgOTblcjQJZH+kAvNgeeMhmgfe/Mio3L+Y7WZOdBz0kl3SBDBhIGtjLY4G67OHxnAnI6xOzZZDOPJVOze3qWjC/c0F/K0acf8AZlgZUwSoZsjD6LRWhIJH4JAYTUNeR+B680HWg+82Ry4Mrog9xqEhDxJrTZxqY9vm4EOMcuBDTFl0sERtA029UCBd16BsiDGwIFHBquTzQpscCiv9fOVCLVufwFs/2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qpMwsFpsdzyaQgV4i8d/v5vUlGgPYUFNZ37m2dmD8NE=;
 b=10Xayb7D1kz98YfIEVtsb79lTz8GUhENKpyz0py1b97u7E2k4SopZp4bAKBq+W/iKw7kqlw/ClpbA7Qd1RDSSQLYjreSBMBlNmMDAbZ7ujlPniHK+mx1QK+wUGVb4TX4bBiiOGDVNKb2qsf3rsM1gQ5IOmhhxIDHkeuv5b2MUT8=
Received: from MW4PR04CA0096.namprd04.prod.outlook.com (2603:10b6:303:83::11)
 by CH3PR12MB7665.namprd12.prod.outlook.com (2603:10b6:610:14a::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:53:53 +0000
Received: from MW3PEPF00001656.namprd21.prod.outlook.com
 (2603:10b6:303:83:cafe::3a) by MW4PR04CA0096.outlook.office365.com
 (2603:10b6:303:83::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:53:47 +0000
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
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:53:46 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:53:44 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 13/38] drm/amd/ras: take CPER FRU text from MCA SYND1/SYND2 on
 ACA v5
Date: Mon, 28 Dec 2026 10:51:11 +0800
Message-ID: <20261228025136.2488454-13-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001656:EE_|CH3PR12MB7665:EE_
X-MS-Office365-Filtering-Correlation-Id: 0636a683-d49b-44a4-ef7b-08df648dcb25
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|261223233116899003|22082099003|18002099003|10067099003|261026130827099003|261026135527099003|261026140227099003|261026121527099003|261028144727099003|261021130227099003|261021123027099003|261021135927099003|261021133027099003|261022115727099003|261022105027099003|261022075727099003|261022113327099003|261021121427099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 8bfQqxhgqlC/fi+9KJ64vxexb19R16jtCOzyigv0VBSayAt6O2sCf7cPvif1xvWAhMhpPu+VGEM24NGMOySM348yW6rT81TaQ/Yfy3bTZUJDoYmO6a8itsETbTwaJmG7w6rkR7Mna5QhYOUcBfkRypOoMDxRsUin9vqcj7C/4cSNdX3hvrUnaUu+Mt91mdFp+Xo/uRWTTW/J0xKuXUUyBuWAlOEPHqRosvCVG15Tt+A5WFbLhuqpQR8XgwUGRUZCbbUH12LCtBbRf7HAUF3cztoER9Jflp5Y1blf7YBuQ9Cns8LuwDwKEqjSd6jYjY1o3h9I2E4qJukWR/Rls9G0Vj8/9tumYFvOvJ5btMrAUumMQ9dTHy/mJ34QS09CT7QhCT6NRohnKednWl3CZu1WKf2G0Kz3FNK2gi4o0QwIq5SzIuUDg6EINRCcPZ3ojy86FeYyDTHcHJltdd5Ne2DOU77Bvj/21GIVZd9Gz+0vsO6hi7Ohn7C9Ll9T1pX0IyK0CKfmliNR17p6cdRrbjJkFMonvCoEwb0u4+1wN5bOfyJe7RkgP/5hvWMfgJMlT3NVPVazYDd78ckThPSFD2OELQdS/K0im0mEcSQMBXrnWuxilDjrP3199Op7/NemU98BNM7TaDF+ZA8OWzHLYFyTzOs59AM5/KDwZgYkCakzT1Z1L+ZbOkxt+6Hh071UkeWignvOV4uMtBJzg8NjAVE+fw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261026130827099003)(261026135527099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021130227099003)(261021123027099003)(261021135927099003)(261021133027099003)(261022115727099003)(261022105027099003)(261022075727099003)(261022113327099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zjkkgWl2lfP2Eh0dyaV1uQqh1VPxOo+1nLyDxwbktHQ3j09lwa7uJtcw3SqdAPgnY1BIVX5wy1od2K5SnHlgk85A0zzHFaAqcsBqr5uYPLms7WoFdo0VzsbrebJZ11M+jRCMNMWVoeg+2aJkdqXiNKbaY+6zsxQGiQ4LpvlS0czCs6mCNJgrpdGhUoi2ibNz0F5Qzo69/JksHB/PcqitkUvMyefMJ560k3zJn42JmGQk0UShzA7hNki2H3e1XSuFDfNjbiF3YD1VsxsaAx2av22PZ+jrfS5Z2xujA+Ppke9UYYjExtliWQpVXxYaCSeJ/kBa/9dvH4XElvKLJRFDwpiFpT/Eg4MLBUBeZGowYTz6jqUCngjC8GZsctQLt5dr6xj5S9juRfooqdITyQM8ZLRuAO+aFjIVWQuW1CojrD1vRCKW6AxrWTWxa8BQ0954
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:53:46.9946 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0636a683-d49b-44a4-ef7b-08df648dcb25
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001656.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7665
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

On ACA v5 an MCA bank carries its FRU text in SYND1/SYND2 when
MCA_STATUS[SyndV] and MCA_CONFIG[FruText] are set. Use it for the CPER
section FRU text of GPU and CPU records, and fall back to SKT<socket>
when the bank provides none. CPU MCE records carry the socket id from
the MCE so the fallback names the right socket.

Other ACA versions keep their FRU text unchanged.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Acked-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/aca.h            |  1 +
 drivers/gpu/drm/amd/ras/core/log_ring.h       |  4 +-
 drivers/gpu/drm/amd/ras/core/ras_cper.c       | 43 +++++++++++++++++++
 drivers/gpu/drm/amd/ras/core/ras_cper.h       |  3 ++
 drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c  | 23 ++++++++++
 drivers/gpu/drm/amd/ras/core/ras_mce.c        |  1 +
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c  |  1 +
 7 files changed, 75 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/ras/core/aca.h b/drivers/gpu/drm/amd/ras/core/aca.h
index ba54b47d4b0b..b55305e38daa 100644
--- a/drivers/gpu/drm/amd/ras/core/aca.h
+++ b/drivers/gpu/drm/amd/ras/core/aca.h
@@ -57,6 +57,7 @@ struct aca_bank_reg {
 	u32 bank_type;
 	u32 ecc_type;
 	u32 apic_id;
+	u32 socket_id;
 	u32 bank;
 	u64 seq_no;
 	u8 mce_fru_text[16];
diff --git a/drivers/gpu/drm/amd/ras/core/log_ring.h b/drivers/gpu/drm/amd/ras/core/log_ring.h
index 484774ff2499..ac41cfe5acab 100644
--- a/drivers/gpu/drm/amd/ras/core/log_ring.h
+++ b/drivers/gpu/drm/amd/ras/core/log_ring.h
@@ -53,7 +53,7 @@ struct ras_cpu_mce {
 	u64 cpuid[6];
 	u32 apic_id;
 	u16 bank;
-	u16 reserved;
+	u16 socket_id;
 	u8 fru_text[16];
 	bool fru_text_valid;
 	bool cpuid_valid;
@@ -63,6 +63,7 @@ struct ras_cpu_mce {
 #define RAS_BOOT_CTX_VALID_APIC_ID	BIT(0)
 #define RAS_BOOT_CTX_VALID_FRU_TEXT	BIT(1)
 #define RAS_BOOT_CTX_VALID_CPUID	BIT(2)
+#define RAS_BOOT_CTX_VALID_SOCKET_ID	BIT(3)
 
 struct ras_boot_err_ctx {
 	u8 section_type[16];
@@ -74,6 +75,7 @@ struct ras_boot_err_ctx {
 	u16 flags;
 	u64 apic_id;
 	u64 mm_reg_addr;
+	u32 socket_id;
 	u8 fru_text[20];
 	u8 cpuid[48];
 	union {
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper.c b/drivers/gpu/drm/amd/ras/core/ras_cper.c
index ef89ceede7a2..86c2142707ca 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper.c
@@ -288,6 +288,36 @@ bool ras_cper_get_bank_event(struct ras_core_context *ras_core,
 	return true;
 }
 
+bool ras_cper_get_bank_fru_text(struct ras_core_context *ras_core,
+				const u64 *bank_regs, char *fru_text, size_t len)
+{
+	const struct ras_cper_ip_func *ip_func = ras_core->ras_cper.ip_func;
+
+	if (!ip_func || !ip_func->get_bank_fru_text)
+		return false;
+
+	return ip_func->get_bank_fru_text(bank_regs, fru_text, len);
+}
+
+static void cper_fill_log_fru_text(struct ras_core_context *ras_core,
+				   const struct ras_cper_profile *profile,
+				   struct cper_section_desc *descriptor,
+				   struct ras_log_info *log)
+{
+	const struct ras_boot_err_ctx *ctx = &log->body.boot_err_ctx;
+
+	if (profile->cper_type != RAS_CPER_TYPE_BOOT) {
+		ras_cper_get_bank_fru_text(ras_core, log->body.aca_reg.regs,
+					   descriptor->fru_text,
+					   sizeof(descriptor->fru_text));
+		return;
+	}
+
+	if (ras_core->ras_cper.ip_func &&
+	    (ctx->flags & RAS_BOOT_CTX_VALID_FRU_TEXT))
+		memcpy(descriptor->fru_text, ctx->fru_text, sizeof(ctx->fru_text));
+}
+
 static void fill_processor_error_info(struct cper_processor_error_info *error_info,
 		u64 status)
 {
@@ -432,6 +462,7 @@ static int cper_build_single_record(struct ras_core_context *ras_core,
 
 		fill_section_descriptor(ras_core, descriptor, sev,
 			sec_type, sec_off, profile->section_size);
+		cper_fill_log_fru_text(ras_core, profile, descriptor, &batch_logs[i]);
 
 		profile->fill_section(ras_core, section, &batch_logs[i], sev);
 	}
@@ -474,6 +505,7 @@ static int cper_build_multiple_records(struct ras_core_context *ras_core,
 
 		fill_section_descriptor(ras_core, descriptor, sev, sec_type,
 			RAS_HDR_LEN + RAS_SEC_DESC_LEN, profile->section_size);
+		cper_fill_log_fru_text(ras_core, profile, descriptor, log);
 
 		profile->fill_section(ras_core, section, log, sev);
 	}
@@ -484,6 +516,7 @@ static int cper_build_multiple_records(struct ras_core_context *ras_core,
 static int cper_generate_boot_processor_records(struct ras_core_context *ras_core,
 		u8 *buffer, struct ras_log_info *batch_logs, u32 nr_batch_logs)
 {
+	const struct ras_cper_ip_func *ip_func = ras_core->ras_cper.ip_func;
 	struct device_system_info dev_info = {0};
 	u32 offset = 0;
 	u32 i;
@@ -515,6 +548,11 @@ static int cper_generate_boot_processor_records(struct ras_core_context *ras_cor
 		if (ctx->flags & RAS_BOOT_CTX_VALID_FRU_TEXT) {
 			memcpy(record.descriptor.fru_text, ctx->fru_text,
 			       sizeof(ctx->fru_text));
+		} else if (ip_func && ip_func->fill_fru_text &&
+			   (ctx->flags & RAS_BOOT_CTX_VALID_SOCKET_ID)) {
+			ip_func->fill_fru_text(record.descriptor.fru_text,
+					       sizeof(record.descriptor.fru_text),
+					       ctx->socket_id);
 		} else {
 			record.descriptor.valid_bits.fru_text = 0;
 			memset(record.descriptor.fru_text, 0,
@@ -531,6 +569,7 @@ static int cper_generate_boot_processor_records(struct ras_core_context *ras_cor
 static int cper_generate_runtime_processor_records(struct ras_core_context *ras_core,
 		u8 *buffer, struct ras_log_info *batch_logs, u32 nr_batch_logs)
 {
+	const struct ras_cper_ip_func *ip_func = ras_core->ras_cper.ip_func;
 	struct device_system_info dev_info = {0};
 	int ret;
 	u32 i;
@@ -573,6 +612,10 @@ static int cper_generate_runtime_processor_records(struct ras_core_context *ras_
 			memcpy(record.descriptor.fru_text,
 			       batch_logs[i].body.cpu_mce.fru_text,
 			       sizeof(batch_logs[i].body.cpu_mce.fru_text));
+		} else if (ip_func && ip_func->fill_fru_text) {
+			ip_func->fill_fru_text(record.descriptor.fru_text,
+					       sizeof(record.descriptor.fru_text),
+					       batch_logs[i].body.cpu_mce.socket_id);
 		} else {
 			record.descriptor.valid_bits.fru_text = 0;
 			memset(record.descriptor.fru_text, 0,
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper.h b/drivers/gpu/drm/amd/ras/core/ras_cper.h
index 8adaeddbbc42..0514d878e6af 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper.h
@@ -416,6 +416,7 @@ struct ras_boot_err_ctx;
 struct ras_cper_ip_func {
 	u8 (*get_sec_rev_major)(const struct ras_cper_guid *sec_type);
 	void (*fill_fru_text)(char *fru_text, size_t len, u32 socket_id);
+	bool (*get_bank_fru_text)(const u64 *bank_regs, char *fru_text, size_t len);
 	void (*set_latent_err)(struct cper_section_desc *descriptor, bool latent);
 	bool (*boot_notify_kept)(const struct ras_log_info *log);
 	void (*init_profile)(struct ras_cper_profile *profile);
@@ -461,4 +462,6 @@ bool ras_cper_fill_bank_ctx(struct ras_core_context *ras_core,
 	struct ras_boot_err_ctx *ctx, const u64 *bank_regs);
 bool ras_cper_get_bank_event(struct ras_core_context *ras_core,
 			     const u64 *bank_regs, enum ras_log_event *event);
+bool ras_cper_get_bank_fru_text(struct ras_core_context *ras_core,
+				const u64 *bank_regs, char *fru_text, size_t len);
 #endif
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
index 4587d832f2c6..34b2d752b0d0 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
@@ -31,6 +31,9 @@
 #define CPER_V5_0_ERR_INFO_VALID_FRU_PN		BIT_ULL(5)
 #define CPER_V5_0_MS_CHECK_ERR_TYPE_UNCLASSIFIED	(1ULL << 16)
 
+#define CPER_V5_0_MCA_STATUS_SYNDV		BIT_ULL(53)
+#define CPER_V5_0_MCA_CONFIG_FRUTEXT		BIT_ULL(9)
+
 static const struct ras_cper_guid processor_section_type =
 	PROC_ERR__SECTION_TYPE;
 
@@ -46,6 +49,25 @@ static void cper_v5_0_fill_fru_text(char *fru_text, size_t len, u32 socket_id)
 	snprintf(fru_text, len, "SKT%u", socket_id);
 }
 
+static bool cper_v5_0_get_bank_fru_text(const u64 *bank_regs, char *fru_text,
+					size_t len)
+{
+	u64 synd1 = bank_regs[ACA_REG_IDX__SYND1];
+	u64 synd2 = bank_regs[ACA_REG_IDX__SYND2];
+
+	if (len < sizeof(synd1) + sizeof(synd2) ||
+	    !(bank_regs[ACA_REG_IDX__STATUS] & CPER_V5_0_MCA_STATUS_SYNDV) ||
+	    !(bank_regs[ACA_REG_IDX__CONFG] & CPER_V5_0_MCA_CONFIG_FRUTEXT) ||
+	    !(synd1 & 0xff))
+		return false;
+
+	memset(fru_text, 0, len);
+	memcpy(fru_text, &synd1, sizeof(synd1));
+	memcpy(fru_text + sizeof(synd1), &synd2, sizeof(synd2));
+
+	return true;
+}
+
 static void cper_v5_0_set_latent_err(struct cper_section_desc *descriptor,
 		bool latent)
 {
@@ -161,6 +183,7 @@ static enum ras_log_event cper_v5_0_get_bank_event(const u64 *bank_regs)
 const struct ras_cper_ip_func ras_cper_func_v5_0 = {
 	.get_sec_rev_major = cper_v5_0_get_sec_rev_major,
 	.fill_fru_text = cper_v5_0_fill_fru_text,
+	.get_bank_fru_text = cper_v5_0_get_bank_fru_text,
 	.set_latent_err = cper_v5_0_set_latent_err,
 	.boot_notify_kept = cper_v5_0_boot_notify_kept,
 	.init_profile = cper_v5_0_init_profile,
diff --git a/drivers/gpu/drm/amd/ras/core/ras_mce.c b/drivers/gpu/drm/amd/ras/core/ras_mce.c
index 0223be89ec56..2a475131c376 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_mce.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_mce.c
@@ -81,6 +81,7 @@ static int ras_mce_log_cpu_bank(struct ras_core_context *ras_core,
 	struct ras_cpu_mce cpu_mce = {
 		.apic_id = aca_bank->apic_id,
 		.bank = aca_bank->bank,
+		.socket_id = aca_bank->socket_id,
 	};
 
 	memcpy(cpu_mce.cpuid, aca_bank->mce_cpuid, sizeof(cpu_mce.cpuid));
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
index 0ccca3f3e260..ca7f6b4b87a6 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
@@ -185,6 +185,7 @@ static void __fill_mce_to_aca_bank(struct amdgpu_device *adev,
 	aca_bank->bank_type = bank_type;
 	aca_bank->ecc_type = RAS_ERR_TYPE__MCE;
 	aca_bank->apic_id = m->apicid;
+	aca_bank->socket_id = m->socketid;
 	aca_bank->bank = m->bank;
 	aca_bank->regs[ACA_REG_IDX__STATUS] = m->status;
 	aca_bank->regs[ACA_REG_IDX__ADDR] = m->addr;
-- 
2.43.0

