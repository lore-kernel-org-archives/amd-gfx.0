Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 117AC606A683
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vMlXYPyN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB76710F29E;
	Thu, 31 Dec 2026 07:14:27 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012008.outbound.protection.outlook.com [52.101.53.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D52F010F279
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:09 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uJKd4INEO4aqXCVtvY0orruocWifo3VwXf48RR+zAa5slfeYD++HCly205suCrpRO6KACv68rBS6lZ1xI2AmAPZruiao4jHwjPASZvmuGQjklEyUJ79RGcGdrJINXuyDcRRyDePXoGT/TIaDOP4KK9QIx4VHuPr3W2A8a3Ls+kj5d88kUJXa0kRqHD21X+pSUKepCE4Jz6aBi0gJXdWWbPgK9RpNoyPwi9FN67WRZOct6TW/ydNCDq1hQgBOkHbK6qXAujjv7DNMcXbDM+9mZieEOfgf3pPI95oQdLsa21stzPlHykUvgykCmzJDQI9OAaUJ2yGvjGnaOBil5vWH5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DWrkTdDxjtkjK5r/ch+BA4b10NeA4IkFj5dwH6jHWJI=;
 b=Sr4sdvZEQ5CbLxwVvQLZY14SmbLxMzZU/1aOV2IC+ovOtuzW6cLX/Q4rV6EkkH3yF43fErNn/+jg65UGo7UdzJVa0GoVM6Ywl2A7EKDYACIPDUEVeaOzgpsej+eBSec1xM6hCiL/9pgL0/7IGRPo3E/XAJ3g0Ki+abMtJ1unpOoO+oxy4hAt4b4yjJ5IwOLVPED0CQEipsJOuboKvwzx3Ufzdb4sCuBqLpy2bXLOuBtLEG5bNL1yLSSDuMNfMWIV1Q70dwIy9Cu5nmuw2e3r3Ug0RPveuesK2EUJaSiTqKWg8hhdE1HNqNFVNUhQihOjVItLJJCaBlLrBh9ayyOR/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DWrkTdDxjtkjK5r/ch+BA4b10NeA4IkFj5dwH6jHWJI=;
 b=vMlXYPyNkgdu453V7HLq6nQd9p4uoTUyGrH3+n1qbAZdQlLalUS+6Wc5ZVJebbykOdR/fkGFuVE5ScJnIbKE0yrdU075+C0naRtnp+W8LUelc4c+87fmTgkpM9DmJxEv56h86MMCPk1XVtBAubg4TRyM+XCk/C+jPyfOu5z2DUs=
Received: from PH8P223CA0012.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:2db::17)
 by IA3PR12MB111810.namprd12.prod.outlook.com (2603:10b6:208:712::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 07:14:03 +0000
Received: from CY4PEPF000392DD.namprd03.prod.outlook.com
 (2603:10b6:510:2db:cafe::18) by PH8P223CA0012.outlook.office365.com
 (2603:10b6:510:2db::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:14:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY4PEPF000392DD.mail.protection.outlook.com (10.167.247.123) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:14:02 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:13:58 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 14/46] drm/amd/ras: translate v15 PA and bank addresses
Date: Thu, 31 Dec 2026 15:10:50 +0800
Message-ID: <20261231071122.3105806-14-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
References: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY4PEPF000392DD:EE_|IA3PR12MB111810:EE_
X-MS-Office365-Filtering-Correlation-Id: 40d7d5a9-62b9-4caf-c17e-08df670da612
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|36860700016|23010399003|1800799024|82310400026|376014|18002099003|22082099003|10067099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|261022105027099003|261028144727099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: +8SidypMHNP6yB/pD9niGGfaFv4YctnqBD7uu1tglawzk4xsWpJbxJYHyyJGWhucDn5Z6onjRj9xD2LCsLRrZLhUUOZ950BFxKNOUpkE9wnPyR8vVW1eNcbGeMXafXf/h8FiZku10D3JYHh2I608n89MgTWndQmotByzSyYZvtXwxQfqF2yrJMJt9wWwSgZb7LPhf9qTmwZRjRViqS1B7PIVbA/K9D+xYrvi8ibdLvlF7DeXsTEDearmff2js627D/gCxcI4o+/qRz4xOyDFkvWlArphosqrkMou2Vl7j9Pu5wvuf0QDv8jBzvbNz3t3Y4uT/k8dJj6dD56F6A7O8LRdD8EvxJS/XTyDTrFt4lROD/Fdw224R/fcqYQoh+6pJitKCcXmo2GUZSu/zMWmrg8H7kg/M3DAClXgLaitcAyuKz1jQ2qGZJRhpKMpWnrmfml0KuW9aF1AcdVqOjQUrRDV8EFxo0mq8/T0MKrI3Q4z3OuFWjxwKEM0AXPiJWYXN/hFVF4rZPoXoOkUO8RwAWlKwrcQSIinOeIy0vAHSXGAnHC7k9Gx93DspDxCRliUM9sd+QMyFK7+yAYgjShbHAkL8NttVcWQtAGyCnMmDvYkM+LaeWRLYqir2Lr0CssT3o0hmbYHsrVLnsupQ6eSLBYZ/UhKaRazgLxj8DGifZ1NeBxvqI9Xa8YWrBFc1udQvXZIKyJBOWUUpaDp7TlPTA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(261223233116899003)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022105027099003)(261028144727099003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wcPoIO6KXBXKItmKhBp8mwxulqgJcbkD+Tv48Yc9a+eSYkhUU5cs8PusVh6c67aOrDoXASyKWRf+PbuXr5YPJGwtWZSPZldCYFzvmH+BIn1DWYyg/m47uM0PaWhLezsxG8GZmZrP7aCMCL7LJwbyjws5tVYR1mwjDCNdWtWt9FX1q3+xSlyCBOQWCVOYfHrY8y5AoC/R60+qYtisIHZs2XJzh0gRASwqtb9YHZq0KopopiNWaHngAGXvuhPVDSt1ykIriN0uJI0AkdbICUt70hGzEqiWF7Ds7n0SM//nEz1/elHP9gy4B6Txg/e2XqmMQvGlg0LYNGFMNzvWVjqouiUCFtbj890AkivS6vuqRYcSKZC0NmYTX+ZfwlY2CdaZ8MrfbuIGbsfWSF46/LR2Kn4PksASjVk5/iaDU04qKOtnBFBXS9yA6MkO1UXEz9x+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:02.7500 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 40d7d5a9-62b9-4caf-c17e-08df670da612
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY4PEPF000392DD.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB111810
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

From: Tao Zhou <tao.zhou1@amd.com>

UMC v15 has no local map between a physical address and a bank
address. Ask QUERY_ADDRESS2 for both directions.

Signed-off-by: Tao Zhou <tao.zhou1@amd.com>
Reviewed-by: YiPeng Chai <YiPeng.Chai@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c | 63 ++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c b/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
index 1176805fa07e..97b96797ceec 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
@@ -147,7 +147,70 @@ static int umc_v15_0_eeprom_record_to_nps_record(struct ras_core_context *ras_co
 	return ret;
 }
 
+static int umc_v15_0_soc_pa_to_bank(struct ras_core_context *ras_core,
+	uint64_t soc_pa, struct umc_bank_addr *bank_addr)
+{
+	struct ras_ta_addr_input addr_in;
+	struct ras_ta_addr_output addr_out;
+	struct device_system_info dev_info = {0};
+	int ret;
+
+	memset(&addr_in, 0, sizeof(addr_in));
+	memset(&addr_out, 0, sizeof(addr_out));
+	ras_core_get_device_system_info(ras_core, &dev_info);
+
+	addr_in.pa_in = soc_pa;
+	addr_in.nps_in = addr_in.nps_out = ras_core_get_curr_nps_mode(ras_core);
+	addr_in.para.socket_id = dev_info.socket_id;
+	addr_in.addr_type = RAS_TA_ADDR_PA;
+	ret = ras_psp_query_address2(ras_core, &addr_in, &addr_out);
+	if (ret)
+		return ret;
+
+	bank_addr->stack_id = addr_out.para.ma_sid;
+	bank_addr->bank_group = addr_out.para.bg;
+	bank_addr->bank = addr_out.para.ma_bank;
+	bank_addr->row = addr_out.para.row;
+	bank_addr->column = addr_out.para.col;
+	bank_addr->channel = addr_out.para.ch_idx;
+	bank_addr->subchannel = addr_out.para.ma_pc;
+
+	return 0;
+}
+
+static int umc_v15_0_bank_to_soc_pa(struct ras_core_context *ras_core,
+	struct umc_bank_addr bank_addr, uint64_t *soc_pa)
+{
+	struct ras_ta_addr_input addr_in;
+	struct ras_ta_addr_output addr_out;
+	struct device_system_info dev_info = {0};
+	int ret;
+
+	memset(&addr_in, 0, sizeof(addr_in));
+	memset(&addr_out, 0, sizeof(addr_out));
+	ras_core_get_device_system_info(ras_core, &dev_info);
+
+	addr_in.para.socket_id = dev_info.socket_id;
+	addr_in.nps_out = ras_core_get_curr_nps_mode(ras_core);
+	addr_in.para.ma_sid = bank_addr.stack_id;
+	addr_in.para.ma_bank = bank_addr.bank;
+	addr_in.para.row = bank_addr.row;
+	addr_in.para.col = bank_addr.column;
+	addr_in.para.ch_idx = bank_addr.channel;
+	addr_in.para.ma_pc = bank_addr.subchannel;
+	addr_in.addr_type = RAS_TA_ADDR_DA_CH_IDX;
+	ret = ras_psp_query_address2(ras_core, &addr_in, &addr_out);
+	if (ret)
+		return ret;
+
+	*soc_pa = addr_out.pa_out;
+
+	return 0;
+}
+
 const struct ras_umc_ip_func ras_umc_func_v15_0 = {
 	.bank_to_eeprom_record = umc_v15_0_bank_to_eeprom_record,
 	.eeprom_record_to_nps_record = umc_v15_0_eeprom_record_to_nps_record,
+	.soc_pa_to_bank = umc_v15_0_soc_pa_to_bank,
+	.bank_to_soc_pa = umc_v15_0_bank_to_soc_pa,
 };
-- 
2.43.0

