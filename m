Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9970606A333
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tSpS2spn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 83E9110E91C;
	Mon, 21 Dec 2026 06:49:45 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011021.outbound.protection.outlook.com
 [40.93.194.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DAD9F10E91C
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:49:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wFl75jeMft+RKHj9OxCpvE58YBK1owW8VK/RvdlVYQKS29PyZUKLtXqN0lzFghmBmEL6fe3KLwi0gpWKPWdJ4Wr5SfI2ePqossfDMwAnwQWCHAlYUkVyXpp3EeoRGRykZZObPcWiNHZx9zpuq61fHK3BOHFQa5tqEzUa/WnubfHRV8lkNq/M9aoixkNeEsfjLD6jULUj3xdMTAAmhaCG1mdHU70o518yciZfm/pMbOi51+lIz7ZCGW7aLbZdWW09oGS8O5UWTLMBtvqbc56PGps3ddAJBiw8y2DvrVlACVwEq9VMwM81rDOkBzNX++ozPMrpCl2voYjyFQt4CEs6lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2FsERUXxA8vc5Dp4lHNSJBfgdxcwd49gUwb5zfknIIQ=;
 b=NB+Q7KoxmrC85clpWuW2JunZgeDgTzPYpGyGFDg71uZt+/Oz/zVjYufxnv3PFGVx9UfXNVjUNZUUAyVGjtfuJTQeNF7wBiDFhKksJo5NvyoSPXxwicUXcbOm0Sb3u/R8nQYIUK/qOouxcY//RqHMkUu6d3uapOQzVuREaV/huQSqIaWSt639sfX+h0PqJQXvsdUSDOHvjzaokcCeR8Jdy7B4a7dlESL3qDSghTerLmAS417/uNrazEsT9ShRR580VQuMomo+iPtRsfmbAxjMDXc3cTMV/aWkaHb5i5KujenHqTCGciDi0LTQGuAtUFTxYDhyzH6hjAyB6EnmOB4c1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2FsERUXxA8vc5Dp4lHNSJBfgdxcwd49gUwb5zfknIIQ=;
 b=tSpS2spnJFl9BwV7mWXm8K5Dxz6LUqLkLnh5+ZXlj4B3wvDSEP0gU+vRCmyM3K25nJzJzjs2dmhVWe5Y2VEssjQ/WgEo3M1wSpYOYnESQ8rs/zDNS/1haQoWrcwfawtJdtE49I64vFQweveRw5n/TDKaKh7/d5WhrKLCI0O8j/k=
Received: from CH1PEPF0005C3A8.namprd02.prod.outlook.com
 (2603:10b6:61f:fc02::11a) by DM4PR12MB6568.namprd12.prod.outlook.com
 (2603:10b6:8:8f::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 06:49:31 +0000
Received: from DS2PEPF0000710C.namprd05.prod.outlook.com
 (2603:10b6:f:fc00::21b) by CH1PEPF0005C3A8.outlook.office365.com
 (2603:10b6:61f:fc02::11a) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 06:49:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF0000710C.mail.protection.outlook.com (10.167.23.75) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:49:31 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:49:29 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>, Xiang Liu <xiang.liu@amd.com>
Subject: [PATCH 21/30] drm/amd/ras: Report CPUID in CPU CPER processor sections
Date: Mon, 21 Dec 2026 14:47:53 +0800
Message-ID: <20261221064803.1501415-21-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF0000710C:EE_|DM4PR12MB6568:EE_
X-MS-Office365-Filtering-Correlation-Id: 5dcb1a12-3a59-424d-7bdb-08df5f2e90f2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|10067099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261021135927099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261009223027099003|261028144727099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261102123227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: h7STalcCOoogquD2MlcQLZ1u4tz2CVGOY6MDfpGVlRkzQiCOmCIzMOcFWiPW9gIwnGp000WD0YbjUHwCjUgr9nXpP9QMWRloJ9tCBos1Gvvv1AcmF2pdfH9O8eKfODMG0zj/6egg2rLzK00D2AIva03w354N6maR53W4JyEaKyyXEnqvF+/eJxBXuKWUMwhgYW0hyDls3q4R5Srub9nDf38YGS5nDRBUCnlDJcFeei4P11ICbYjeNYGHoPyAb68013dSpn41Bb9lD6it6lorTKEgf1IWhMcTMAiL2K0BuZOTaIMa56CFSQyc2boDbMLTs5XkizcEMO6fqxksRT9YXauCJoFtEfWw05F4rVLu2rGqRA873JjUlcTFD29QAMEUdQJSBeopAEsN1gnAhMEae5ytcIIqDlW9W4N5RLnWGMYFfAsYwLc2bjRhu6iVuvUf1F7OTwkLshhggV4RT+HD8gW9ftTLM9VA/m45x7RIxxRKXQu56BOPgbqjMgteenc+mDb2RxOov6SPctAQ1WjguhfPj39rLn86kHSNL//y7V/abeTSQBuI+T9b1dD9pIQ6SENkANw64Gb36PRU1MR6x8VRbB8eq6uZoP2KKc/pvB2C5WkdBkbGEPuA6CKdQ5euZXb44rYx1jJ2NV3ERjmB4N+89Lqmtn2j/uJHEOmOchUWjYS3fNT0BcC/MmYHRjDLPz0C8lOlMmG58mdmsso8wg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(10067099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261021135927099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261102123227099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: vzuy+RxeaxbtNT+OVYeXXMleG9a522pZYAqb3t655azEBpGaXBM/Brxyz2EJ8oAUitntyzUBYGtL/jl4LaBqG4IQdogUW1OW3/NiRWk8dCIzERl70Tu2rTNcm4lSTvLJiHBdRzTRF4uLEZCwQhUBAZvQ1xVfTyzBbojZcCexxzAxOWZ+5nw/ZB2H+/fx+1akv8LWfGb+KvS/tJ3DkSjKVNdgnpr7asv/vy3bpyaHBdwNMx0ftWl7b68iI5wl8tIYUw2F5v8oQnyQ2PaqapVneJhcCBqXXbvaTLAp04LvRrdFrKzAFn0m2mWJSiL43T84+gu50+DHWvlsqUCz0wH/qTB42uIntYaA/Y61ScNWCkxflRXMH7IpqFFP7ixgoEOcmpDp/b7nVAbKceNBE0gJ1eeFBWMAp3ojLVeec20bHuLUWCOFaLYaQgLw0E9i5Tmq
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:49:31.4095 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5dcb1a12-3a59-424d-7bdb-08df5f2e90f2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF0000710C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6568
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

From: Xiang Liu <xiang.liu@amd.com>

Read CPUID on the CPU that logged a CPU MCE bank and carry the firmware
provided CPUID from BERT processor sections, and report it in the
processor section of CPU CPERs. GPU banks do not carry CPUID.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/ras/core/aca.h            |  2 ++
 drivers/gpu/drm/amd/ras/core/log_ring.h       |  4 ++++
 drivers/gpu/drm/amd/ras/core/ras_bert.c       |  7 ++++++
 drivers/gpu/drm/amd/ras/core/ras_cper.c       | 10 +++++++++
 drivers/gpu/drm/amd/ras/core/ras_cper.h       |  1 +
 drivers/gpu/drm/amd/ras/core/ras_mce.c        |  2 ++
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c  | 22 +++++++++++++++++++
 7 files changed, 48 insertions(+)

diff --git a/drivers/gpu/drm/amd/ras/core/aca.h b/drivers/gpu/drm/amd/ras/core/aca.h
index f681f792024f..c29e47adab70 100644
--- a/drivers/gpu/drm/amd/ras/core/aca.h
+++ b/drivers/gpu/drm/amd/ras/core/aca.h
@@ -59,6 +59,8 @@ struct aca_bank_reg {
 	u64 seq_no;
 	u8 mce_fru_text[16];
 	bool mce_fru_text_valid;
+	u64 mce_cpuid[6];
+	bool mce_cpuid_valid;
 	u64 regs[ACA_REG_MAX_COUNT];
 };
 
diff --git a/drivers/gpu/drm/amd/ras/core/log_ring.h b/drivers/gpu/drm/amd/ras/core/log_ring.h
index 3f93df94664a..190786c238d1 100644
--- a/drivers/gpu/drm/amd/ras/core/log_ring.h
+++ b/drivers/gpu/drm/amd/ras/core/log_ring.h
@@ -50,16 +50,19 @@ struct ras_aca_reg {
 
 struct ras_cpu_mce {
 	u64 regs[ACA_REG_MAX_COUNT - 1];
+	u64 cpuid[6];
 	u32 apic_id;
 	u16 bank;
 	u16 reserved;
 	u8 fru_text[16];
 	bool fru_text_valid;
+	bool cpuid_valid;
 };
 
 #define RAS_CPER_BOOT_RAW_DATA_SIZE	80
 #define RAS_BOOT_CTX_VALID_APIC_ID	BIT(0)
 #define RAS_BOOT_CTX_VALID_FRU_TEXT	BIT(1)
+#define RAS_BOOT_CTX_VALID_CPUID	BIT(2)
 
 struct ras_boot_err_ctx {
 	u8 section_type[16];
@@ -72,6 +75,7 @@ struct ras_boot_err_ctx {
 	u64 apic_id;
 	u64 mm_reg_addr;
 	u8 fru_text[20];
+	u8 cpuid[48];
 	union {
 		u64 regs[CPER_OAM_MAX_COUNT];
 		u8 raw_data[RAS_CPER_BOOT_RAW_DATA_SIZE];
diff --git a/drivers/gpu/drm/amd/ras/core/ras_bert.c b/drivers/gpu/drm/amd/ras/core/ras_bert.c
index fe009fd00de2..f00b0c46ad5a 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_bert.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_bert.c
@@ -281,6 +281,13 @@ static void ras_bert_log_processor_section(struct ras_core_context *ras_core,
 	ctx.apic_id = proc->lapic_id;
 	if (proc->validation_bits & CPER_PROC_VALID_APIC_ID)
 		ctx.flags |= RAS_BOOT_CTX_VALID_APIC_ID;
+	if ((proc->validation_bits & CPER_PROC_VALID_CPUID) &&
+	    ras_mce_check_bank(ras_core, MCE_BANK_TYPE_CPU,
+			       (ctx_info->msr_addr - CPER_SMCA_MC0_STATUS_MSR) /
+			       CPER_SMCA_BANK_STRIDE)) {
+		ctx.flags |= RAS_BOOT_CTX_VALID_CPUID;
+		memcpy(ctx.cpuid, proc->cpuid, sizeof(ctx.cpuid));
+	}
 	if (gdata->validation_bits & RAS_BERT_VALID_FRU_STRING) {
 		ctx.flags |= RAS_BOOT_CTX_VALID_FRU_TEXT;
 		memcpy(ctx.fru_text, gdata->fru_text, sizeof(ctx.fru_text));
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper.c b/drivers/gpu/drm/amd/ras/core/ras_cper.c
index 4ab2668ddae1..3bfb1a3dabaf 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper.c
@@ -224,6 +224,11 @@ static int fill_section_processor(struct cper_section_processor *processor,
 	processor->processor.valid_bits = CPER_PROC_VALID_APIC_ID |
 		CPER_PROC_ERR_INFO_COUNT(1) | CPER_PROC_CONTEXT_COUNT(1);
 	processor->processor.apic_id = mce->apic_id;
+	if (mce->cpuid_valid) {
+		processor->processor.valid_bits |= CPER_PROC_VALID_CPUID;
+		memcpy(processor->processor.cpuid, mce->cpuid,
+		       sizeof(mce->cpuid));
+	}
 	fill_processor_error_info(&processor->error_info, status);
 	processor->context.reg_ctx_type = CPER_CTX_TYPE__CRASH;
 	processor->context.reg_arr_size = sizeof(processor->context.reg_dump);
@@ -244,6 +249,11 @@ static int fill_section_boot_processor(struct cper_section_processor *processor,
 		CPER_PROC_CONTEXT_COUNT(1);
 	if (ctx->flags & RAS_BOOT_CTX_VALID_APIC_ID)
 		processor->processor.valid_bits |= CPER_PROC_VALID_APIC_ID;
+	if (ctx->flags & RAS_BOOT_CTX_VALID_CPUID) {
+		processor->processor.valid_bits |= CPER_PROC_VALID_CPUID;
+		memcpy(processor->processor.cpuid, ctx->cpuid,
+		       sizeof(ctx->cpuid));
+	}
 	processor->processor.apic_id = ctx->apic_id;
 	fill_processor_error_info(&processor->error_info, status);
 	processor->context.reg_ctx_type = ctx->reg_ctx_type;
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper.h b/drivers/gpu/drm/amd/ras/core/ras_cper.h
index 0b8ae6f42050..00245c4fa5d2 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper.h
@@ -85,6 +85,7 @@ struct ras_cper_guid {
 		  0xB1, 0x76, 0xBA, 0x70)
 
 #define CPER_PROC_VALID_APIC_ID		BIT_ULL(0)
+#define CPER_PROC_VALID_CPUID		BIT_ULL(1)
 #define CPER_PROC_ERR_INFO_COUNT(x)	(((u64)(x) & 0x3f) << 2)
 #define CPER_PROC_CONTEXT_COUNT(x)	(((u64)(x) & 0x3f) << 8)
 #define CPER_AMD_CONTEXT_COUNT(x)	(((u64)(x) & 0x3f) << 8)
diff --git a/drivers/gpu/drm/amd/ras/core/ras_mce.c b/drivers/gpu/drm/amd/ras/core/ras_mce.c
index 2b9b2c799e41..0223be89ec56 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_mce.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_mce.c
@@ -83,6 +83,8 @@ static int ras_mce_log_cpu_bank(struct ras_core_context *ras_core,
 		.bank = aca_bank->bank,
 	};
 
+	memcpy(cpu_mce.cpuid, aca_bank->mce_cpuid, sizeof(cpu_mce.cpuid));
+	cpu_mce.cpuid_valid = aca_bank->mce_cpuid_valid;
 	memcpy(cpu_mce.regs, aca_bank->regs, sizeof(cpu_mce.regs));
 	memcpy(cpu_mce.fru_text, aca_bank->mce_fru_text, sizeof(cpu_mce.fru_text));
 	cpu_mce.fru_text_valid = aca_bank->mce_fru_text_valid;
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
index 555685ba1d03..d03626a6eafd 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
@@ -28,6 +28,23 @@
 
 #ifdef CONFIG_X86_MCE_AMD
 #include <asm/mce.h>
+#include <linux/processor.h>
+#if __has_include("asm/cpuid/api.h")
+#include <asm/cpuid/api.h>
+#endif
+#include <linux/smp.h>
+
+static void amdgpu_ras_mce_read_cpuid(void *data)
+{
+	u64 *cpuid_info = data;
+	u32 eax, ebx, ecx, edx;
+
+	cpuid(1, &eax, &ebx, &ecx, &edx);
+	cpuid_info[0] = eax;
+	cpuid_info[1] = ebx;
+	cpuid_info[2] = ecx;
+	cpuid_info[3] = edx;
+}
 
 static int amdgpu_sys_mce_notifier(struct notifier_block *nb, unsigned long val, void *data);
 typedef int (*mce_notifier)(struct amdgpu_device *dev,
@@ -275,6 +292,11 @@ static int amdgpu_ras_mce_notifier_v5(struct amdgpu_device *adev,
 			return 0;
 	}
 
+	if (bank_type == MCE_BANK_TYPE_CPU && m->extcpu < nr_cpu_ids &&
+	    !smp_call_function_single(m->extcpu, amdgpu_ras_mce_read_cpuid,
+				      aca_bank.mce_cpuid, 1))
+		aca_bank.mce_cpuid_valid = true;
+
 	return ras_mce_add_aca_bank(ras_mgr->ras_core, &aca_bank);
 }
 
-- 
2.43.0

