Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05023606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BA43x9Aw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9542210E969;
	Mon, 21 Dec 2026 06:49:52 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012064.outbound.protection.outlook.com [52.101.48.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 328CF10E907
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:49:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C6WiJYZz+vKZpXZLlateiDnJdUg2vx2wtEWBP2r1ukUA16Jn95qZFGAefC8TNxdhDo+HFLbk1FUUbnG2RRxJv+JZwlB2Ykm8DYycRXwt+omQ9iMj3iZW4SN2SFgsBIaO2GsAsxIrX1MJjXIc9lG5tvwJ4w5Iv9qDQFXKBbTw7BYcOV35+CTM7L9GrIVFiCjrCjjDU2x5MpsHQk0D/Fa6tFy8OU29N+u5Vpa3fhLmK+ZllVrmNjy9xJHBJNJDeGYBaDE2K+j4ARhOPo4CI47qn0GgIqpvygRFBXuMpokPAfDeXED/LqnBXTvQv6OLQG5lhbwyh/osbz+M8LUkgCBuuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pU2aJkjlbEKQ8PuJ9OS6HobgGzxG7/4320J8j7Vvv7M=;
 b=VtxtP337MX94+S6JP4Yyr7JX4b9XGZv+GE52TTsD0ESEmWXl9KcN628fZeSvnAch3XW1Cdpax7R0ijjJk2Vg8PoZO5IISN3H0xacGi519aFg6g7cInjVIxU+bXQUQWYbcAMpeXntq5B7efs01lZMOHrYR8LGqNCW0qc9iL82mThrMuBTub+mcGiB4DZk1+4SzNbKfxrcFW8/KDGQDHFg89PvLbYId0VpyWEZXcVabEg3Qy3B7P/mjflzE7TdOWnsRQjSM78B1/uJzbZYdi83xHDmnRhpdmKS+JLdH/oWj5GG9gpm8YSaghlVUg8kphocPFQ68HBstECkOnSZc8jyxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pU2aJkjlbEKQ8PuJ9OS6HobgGzxG7/4320J8j7Vvv7M=;
 b=BA43x9AwcorwJAVdrs6CQG4QbYrm4V3g5JqJr2dQPVvvxzH3iwog2W9rOF1DLFMM8wdo200oogkgNjQuAN5+nKohZujApUEhSYR6yCGZyA3Y/MD74sIVMsS/Lad0WHdG+5YCMdeSg2ezOBwu2vXw1NFzk3X52ZCgXAuD3YOx9oQ=
Received: from DS7PR05CA0058.namprd05.prod.outlook.com (2603:10b6:8:2f::11) by
 MN0PR12MB6222.namprd12.prod.outlook.com (2603:10b6:208:3c2::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 06:49:38 +0000
Received: from DS2PEPF00007109.namprd05.prod.outlook.com
 (2603:10b6:8:2f:cafe::65) by DS7PR05CA0058.outlook.office365.com
 (2603:10b6:8:2f::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Mon, 21
 Dec 2026 06:49:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00007109.mail.protection.outlook.com (10.167.23.72) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:49:37 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:49:35 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>, Xiang Liu <xiang.liu@amd.com>
Subject: [PATCH 24/30] drm/amd/ras: Fill PCIe device ID and FRU part number in
 GPU CPERs
Date: Mon, 21 Dec 2026 14:47:56 +0800
Message-ID: <20261221064803.1501415-24-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00007109:EE_|MN0PR12MB6222:EE_
X-MS-Office365-Filtering-Correlation-Id: efe0bdf3-cada-4e60-f81f-08df5f2e94d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|56012099006|11063799006|6133799003|18002099003|22082099003|260925021311599003|260925022911599003|260925021911599003|261028144727099003|261026121527099003|261026135527099003|261026140227099003|261022113327099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261021130227099003|261021135927099003|261021133027099003|261102123227099003|261022115727099003|261009223027099003|261026130827099003|10067099003;
X-Microsoft-Antispam-Message-Info: VfuR22Va1CA2muw5BlGgTvwNq6tFOoHNCDxlJnsGsTX6p5pd4ObCOE9NCAUfULi0bdRVd8kxO6XpUDhtJIKgu9ExfLM58fwFqwta1VpFttb6TlzvsUR/M08bV4oI6w77hAARAm72/bDSH52vNZayeBmRa9qTtG88Og2yVtDdyj9M8Yz0gUmiFXP5Bp2GgBL2NtW7naSdfXtXAwXX80TdZhB2ynL52BKeZ0ViuM2y2W4gbw1lhW/Ulnxso3M3tL7nxgTpAzoinxl9WRL89qfDgvHVRD2SUbzCbMKtOg24XKsqBcRMHViRT09uGYtWYeuANrkWGco4za0rS8SpjG0Bh8CdDXbN9fjItVcKvJ1YUs6HBD59690rm0rEUh4E93lz4Oy2X1pLcghJQ5oWN+EO2A31SHsjskvuJeNrfvZWTL/7BhM6RvosPjb/tE2YkXhi1jDmf3HnxDNUHMJF1OU8X/aEaMBqdKJ0aU3yGtqF0sLMtfxcmWmNLeiNBg+D8AwjY2qhH0rgS4kzz6fIBEn0iDUwefk4Ckv2OFu+6Bq6YxAObzMUSBlZOCHsvKgBomPH0bGTcn/vIaaq+CuP5Vq0GYc4TlM90sR6cYWpYTPvi0SbTOLvf59MSTNe+mtaqffcQgNHRMtjVVS2azI0YnPd82Oy25o3cz6IBELXK5nMUrWGp284gEbZyorbUyhSWNWxp7wNJvSN7KSP9FH0rawKYQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(260925021311599003)(260925022911599003)(260925021911599003)(261028144727099003)(261026121527099003)(261026135527099003)(261026140227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261021130227099003)(261021135927099003)(261021133027099003)(261102123227099003)(261022115727099003)(261009223027099003)(261026130827099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: AsBPIVps6OszjPc3+Th5+vQjlrgXSirmYvFtXlV2XX6HDZSo6hd2gmWj/B1r1LNJP9Dn/8N6xtvsOWU8O/I3Fwv6ghzj8iziU5L+dOcLwtLmP968UuSkqxAzMM7ewcclkPbQQeTWuQS+x/jwtPcdNwDZPt8dBSArUJs1Id1gOIbGfapJsOtBXZsn0naXAWnyLpyG/7ahMdl044ub2rumwjNCihAx8V0iTIT1iVMIf5h/GH2TpH0KbfeNgEgcmCiqQSH1IytxdUB+2+28NCmbcVu6MExal9lp+szseV30M9MQ6vRDq1+6ozaLIM1ff32hqrX4mA40BJRZIvVMhJb/YExGwabbvzJGRakmD99S6sESKGzal6jgqb2cqNe/w1M4dVmzpHKcVO90DWjG2nH6hqOG225CzPCsdZeyPOmLh4smCIZMniHx1bvQE6qOMP2N
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:49:37.9340 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: efe0bdf3-cada-4e60-f81f-08df5f2e94d6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007109.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6222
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

Populate the PCIe device ID and the FRU part number in the crashdump
section of fatal and boot GPU CPERs.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras.h               |  1 +
 drivers/gpu/drm/amd/ras/core/ras_cper.c          | 16 ++++++++++++++++
 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c |  6 ++++++
 3 files changed, 23 insertions(+)

diff --git a/drivers/gpu/drm/amd/ras/core/ras.h b/drivers/gpu/drm/amd/ras/core/ras.h
index d62637465141..14f891b001e6 100644
--- a/drivers/gpu/drm/amd/ras/core/ras.h
+++ b/drivers/gpu/drm/amd/ras/core/ras.h
@@ -258,6 +258,7 @@ struct device_system_info {
 	uint64_t unique_id;
 	u8 smbios_uuid[16];
 	bool smbios_uuid_valid;
+	u8 fru_part_number[16];
 };
 
 enum gpu_mem_type {
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper.c b/drivers/gpu/drm/amd/ras/core/ras_cper.c
index 42a8d054484e..ab9495059242 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper.c
@@ -120,6 +120,20 @@ static int fill_section_descriptor(struct ras_core_context *ras_core,
 	return 0;
 }
 
+static void fill_crashdump_device_info(struct ras_core_context *ras_core,
+		struct crashdump_hdr *hdr, struct crashdump_error_info *error_info)
+{
+	struct device_system_info dev_info = {0};
+
+	if (ras_core_get_device_system_info(ras_core, &dev_info))
+		return;
+
+	hdr->pcie_device_id = (dev_info.device_id << 16) |
+		(dev_info.vendor_id & 0xffff);
+	memcpy(error_info->fru_part_number, dev_info.fru_part_number,
+	       sizeof(error_info->fru_part_number));
+}
+
 static int fill_section_fatal(struct ras_core_context *ras_core, void *section,
 		struct ras_log_info *log, enum ras_cper_severity sev)
 {
@@ -128,6 +142,7 @@ static int fill_section_fatal(struct ras_core_context *ras_core, void *section,
 	fatal->hdr.valid_bits = CPER_AMD_ERR_INFO_COUNT(1) |
 		CPER_AMD_CONTEXT_COUNT(1);
 	fatal->error_info.error_type = GPU__NONSTANDARD_ERROR;
+	fill_crashdump_device_info(ras_core, &fatal->hdr, &fatal->error_info);
 	fatal->data.reg_ctx_type = CPER_CTX_TYPE__CRASH;
 	fatal->data.reg_arr_size = sizeof(fatal->data.reg);
 
@@ -187,6 +202,7 @@ static int fill_section_boot(struct ras_core_context *ras_core, void *section,
 	boot->hdr.valid_bits = CPER_AMD_ERR_INFO_COUNT(1) |
 		CPER_AMD_CONTEXT_COUNT(1);
 	boot->error_info.error_type = GPU__NONSTANDARD_ERROR;
+	fill_crashdump_device_info(ras_core, &boot->hdr, &boot->error_info);
 	data->reg_ctx_type = ctx->reg_ctx_type;
 	data_size = min_t(u16, ctx->reg_arr_size, sizeof(data->msg));
 	data->reg_arr_size = data_size;
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
index a94d68d78a21..ab703ba09b0f 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
@@ -27,6 +27,7 @@
 #include "amdgpu_ras_mgr.h"
 #include "amdgpu_ras.h"
 #include "amdgpu_reset.h"
+#include "amdgpu_fru_eeprom.h"
 
 static int amdgpu_ras_sys_detect_fatal_event(struct ras_core_context *ras_core, void *data)
 {
@@ -236,6 +237,11 @@ static int amdgpu_ras_sys_get_device_system_info(struct ras_core_context *ras_co
 	memset(dev_info->smbios_uuid, 0, sizeof(dev_info->smbios_uuid));
 	if (dev_info->smbios_uuid_valid)
 		memcpy(dev_info->smbios_uuid, &smbios_uuid, sizeof(smbios_uuid));
+	memset(dev_info->fru_part_number, 0, sizeof(dev_info->fru_part_number));
+	if (adev->fru_info)
+		memcpy(dev_info->fru_part_number, adev->fru_info->product_number,
+		       strnlen(adev->fru_info->product_number,
+			       sizeof(dev_info->fru_part_number)));
 
 	return 0;
 }
-- 
2.43.0

