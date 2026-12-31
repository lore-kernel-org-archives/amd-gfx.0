Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B249606A683
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pwrCEYqL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 286C010F274;
	Thu, 31 Dec 2026 07:13:54 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010070.outbound.protection.outlook.com [52.101.61.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0661F10F260
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:13:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Pe+UIYejw/ajWxjYyY47NiEtNonuTe+dHvoKxPAw+svFS4+f/NGGzUf9V3Dm6bIhJ15owdIRJbronABfCFyVgDb0UXLjopuZKaKEiSVPZ6KB5SHYAZS19AXyIJ+o+wR4YGNkhWIjLVWmUOBEpeYbwDOyxAXdLNaSPnN159VbU5VuRVYNyXE9GZMdetAlLAXrC5pe/bX4YkJrrLwJWIwEVdxdwEZPEmkXk7ebmZY17Y+w5rQfVE/ea1mIJre8Z3PPvVcsa9+L/SD8RZ1HltKtghSYOtgSb8V10AqbUMmCob2UdKRtljIaAxJV2BRjcOvNZABukZMoNJsAgzskfRU1Pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LuYFjB6EA1DEhNuWA8JSmJdHxNOaQmiCGNg7qZ/Fk9M=;
 b=AIyPKjim6KouYwNu3pGU3G/E8F+ul2jK05616oEcyUEmorrxdKPNYF+p+KMmwee+ahnCEFfSBD2x39Vq3q8BQKkymwJv9jJrqzXInnr/nFYPRH0mCThW4kWSc2m+n07CohrN52EhmRr/wr58XsaeaJXIynx60NHR9UWi3ErApz1rlQZ9M5TYrKp9F0x+Kva4L3nix7UdY4S9wKrTV0L/KWQ3i7VDv1/RhAphgAj25FNjO7RaZtvEcLpcxXBpk6R/iEWgLTJpbZJR/papHs132hQL3V3eEp1jDmc2CrbTiR9bHnXbdNOe/QOl751TN2php0o408rwmZIin1s9Bayb+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LuYFjB6EA1DEhNuWA8JSmJdHxNOaQmiCGNg7qZ/Fk9M=;
 b=pwrCEYqLn4MQg0xmNRoprty4ATYu2NHgxDg9KHRdxjoZGkecROMpvBRfn7rtHTJr98qmRbwxIsKuXGlb3uhK+agUw2ieiuCrRS4Wiem/RLFX9oTv0wRCn/vhgtMQoUp4GNT+LKVG1YE8iK+6+FbP10y7yOVkxnqY43VDj50W6/4=
Received: from PH8P220CA0017.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:345::21)
 by BY5PR12MB4113.namprd12.prod.outlook.com (2603:10b6:a03:207::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 07:13:32 +0000
Received: from SJ1PEPF000037B5.namprd05.prod.outlook.com
 (2603:10b6:510:345:cafe::79) by PH8P220CA0017.outlook.office365.com
 (2603:10b6:510:345::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:13:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037B5.mail.protection.outlook.com (10.167.244.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:13:32 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:13:29 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 01/46] drm/amd/ras: update ta_if.h to support QUERY_ADDRESS2
 cmd
Date: Thu, 31 Dec 2026 15:10:37 +0800
Message-ID: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B5:EE_|BY5PR12MB4113:EE_
X-MS-Office365-Filtering-Correlation-Id: bdf7f9f9-235b-4568-3e2e-08df670d93f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|261223233116899003|36860700016|376014|23010399003|1800799024|5023799004|11063799006|56012099006|6133799003|3023799007|18002099003|261026140227099003|261026121527099003|261009221227099003|261021123027099003|261021121427099003|261102123227099003|261022075727099003|261022105027099003|261028144727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: aU4wu4UZQoOqyng2C4n2+zj9cuIrxls4J9DuuGMDuuUZ+mpwIa5PuwSnRlUg3xbg5ckIHZh8LejHOtcREiGtN6Z2QkXvNYZTd6wFPdbrev4theh9u70qtpE5wWnSwtrE30b6lgMg/rRXtltWMVpHyc5+UnbYwVxMfnU5UATzF/KD3TYXx46FWIjfpDCNYHetJDSEWQW3+PJogjHiCEFzkjwpPhum3QjAN2xVPzk9Hln+zkJJkrpUdoW6osqb648w+kJ/Itf9mC//qWzc61EJwIP0MoVKNSNuAYAsStPMqknGwrYMNv36LJWKJAKhvsQRV+MAPegSSBIjPcVRNkzx4uJYXBSnqu9T/Stb0TGV8xsudoCJTJxbZ083iHQejOuQ6Fps1ncVGz/LbdDNCB5c9DLK/0oXfEbbOrl85ukDNGQs08AWz4op1c74uSkS74TJYV4KcY/t8Tj1R9QOgjiptQg6WRqKW6MPfIzFKSPrfwGLjc5Yb4jgXjQ4F3Ei3x2RoxX4GzwJYYhONdZCEHpLFr34ZM24999SolhyFl8PHO4YgaZQASj9KX469G3eVzmArVrJ5eaYbkpvmiT9Jv3scybOs2PoO/jt/j8i0MW+7opt0nLWZgTIpO7AQmdbnNkOriC7ql+CS23xSYGXQ3ikrXEyk5aYSbAuRlNNhRrqgrhXrrP86fMqYsvpjoZiC8TB2jldZq/7wxs39Si4n/vy/A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(261223233116899003)(36860700016)(376014)(23010399003)(1800799024)(5023799004)(11063799006)(56012099006)(6133799003)(3023799007)(18002099003)(261026140227099003)(261026121527099003)(261009221227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 3/JVuDzYQE3/BO1XOmPVCHSUp4Gx/2Je4bCUNL/htDXZJX+Z0MuwjOJAcH7gHmw+2DUhpVdHMef5h+XejB/vHmCQImr01eS1xz8YeWCNcqs2+76Kj5M1pxpcCi6uuFrn4u2MApy1ITYR+1tzmKDSXiir9Hp7fFMag0rorx6jeEhXbvyePXbKp89N/RL6GjRYuoPIQDUc8OlmN6zPfevyY5jBietoIzRvNS9jzLVoEddEEw+0x0qM8UqA3d007hCw9CTds3SHp+axsqiicbyzFcKiuFIUM9d8e7UrtOeeRWoMVaMcx5AXMOCkApabdPujmQhI8LZYaPptbMDAPTSEX2bIKiLf9CpbvYyHU+hzAwpvz771NN2oBPk7ndDndMZT/u4byzG3zTCm3z4U3BjeJborsvZZPfo20Wm20rN/RG1Q0OJHqHmAX/EOWJP/v+mK
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:13:32.3183 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bdf7f9f9-235b-4568-3e2e-08df670d93f5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4113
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

In order to support TA QUERY_ADDRESS2 command, add input/output
structures for the command.

Signed-off-by: Tao Zhou <tao.zhou1@amd.com>
Reviewed-by: YiPeng Chai <YiPeng.Chai@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_psp.c |  15 +-
 drivers/gpu/drm/amd/ras/core/ta_if.h   | 194 ++++++++++++++++++++++++-
 2 files changed, 206 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_psp.c b/drivers/gpu/drm/amd/ras/core/ras_psp.c
index 5854c662cdfb..7c58ad129856 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_psp.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_psp.c
@@ -39,6 +39,8 @@
 #define RAS_PSP_FENCE_SIZE 0x1000
 #define RAS_FW_BIN_SIZE    0x100000
 #define RAS_TA_CMD_SIZE    0x100000
+/* Size of the TA output message before QUERY_ADDRESS2 enlarged it */
+#define RAS_TA_LEGACY_OUT_MSG_SIZE  (256 * sizeof(uint32_t))
 
 static const struct ras_psp_ip_func *ras_psp_get_ip_funcs(
 			struct ras_core_context *ras_core, uint32_t ip_version)
@@ -803,13 +805,22 @@ int ras_psp_invoke_ras_ta(struct ras_core_context *ras_core,
 {
 	/* The debugfs caller hands over a full ras_ta_cmd shared buffer. */
 	struct ras_ta_cmd *ras_cmd = shared_buf;
+	uint32_t out_off = offsetof(struct ras_ta_cmd, ras_out_message);
+	uint32_t out_size;
 
-	if (!shared_buf || shared_buf_len < sizeof(*ras_cmd))
+	/*
+	 * Callers built against the original TA interface pass the smaller
+	 * output message, so only require that much and copy back what fits.
+	 */
+	if (!shared_buf || shared_buf_len < out_off + RAS_TA_LEGACY_OUT_MSG_SIZE)
 		return -EINVAL;
 
+	out_size = min_t(uint32_t, shared_buf_len - out_off,
+			 sizeof(ras_cmd->ras_out_message));
+
 	return send_ras_ta_runtime_cmd(ras_core, session_id, cmd_id,
 			&ras_cmd->ras_in_message, sizeof(ras_cmd->ras_in_message),
-			&ras_cmd->ras_out_message, sizeof(ras_cmd->ras_out_message));
+			&ras_cmd->ras_out_message, out_size);
 }
 
 int ras_psp_reload_firmwares(struct ras_core_context *ras_core,
diff --git a/drivers/gpu/drm/amd/ras/core/ta_if.h b/drivers/gpu/drm/amd/ras/core/ta_if.h
index 87d5aa3f8477..a847b0035748 100644
--- a/drivers/gpu/drm/amd/ras/core/ta_if.h
+++ b/drivers/gpu/drm/amd/ras/core/ta_if.h
@@ -45,6 +45,7 @@ enum ras_ta_cmd_id {
 	RAS_TA_CMD_ID__QUERY_SUB_BLOCK_INFO,
 	RAS_TA_CMD_ID__QUERY_ADDRESS,
 	RAS_TA_CMD_ID__CHECK_ACA_BANK_ERROR_TYPES = 10,
+	RAS_TA_CMD_ID__QUERY_ADDRESS2,
 	MAX_RAS_TA_CMD_ID
 };
 
@@ -239,6 +240,189 @@ struct ras_ta_query_address_output {
 	struct ras_ta_phy_addr pa;
 };
 
+/*
+ * there are 10 addr types:
+ * RAS_TA_ADDR_MA_*: input mca address, output NA and PA
+ * RAS_TA_ADDR_DA_*: input dram address, pack it into an mca address, then
+ *                   follow the matching RAS_TA_ADDR_MA_* path. Dram address
+ *                   includes bank, col, row, pc and sid
+ * RAS_TA_ADDR_NA_*: input NA, output MA and PA
+ * RAS_TA_ADDR_PA: input PA, output NA and MA, also output PA in a different
+ *                 nps mode
+ */
+/*
+ * For RAS_TA_ADDR_MA_* / RAS_TA_ADDR_DA_* / RAS_TA_ADDR_NA_* types, MA and NA
+ * are irrelevant to nps modes, so no need to set address2.nps_in.
+ * Regarding RAS_TA_ADDR_PA, PA is related to nps modes, address2.nps_in
+ * should be set.
+ * address2.nps_out needs to be set in all addr types, as address2.pa_out
+ * depends on it.
+ * For RAS_TA_ADDR_PA, we can convert address2.pa_in in address2.nps_in to
+ * address2.pa_out in address2.nps_out as well.
+ */
+enum ras_ta_addr_type {
+	/* input mca address and IPID */
+	RAS_TA_ADDR_MA_IPID = 0,
+	/* CH_IDX refs to global channel index (DF CS index) */
+	RAS_TA_ADDR_MA_CH_IDX,
+	/* NUC means node, umc instance and channel instance */
+	RAS_TA_ADDR_MA_NUC,
+	/* input dram address, dram address includes bank, col, row, pc and sid,
+	 * all these parts consist mca address
+	 */
+	RAS_TA_ADDR_DA_IPID,
+	RAS_TA_ADDR_DA_CH_IDX,
+	RAS_TA_ADDR_DA_NUC,
+	/* input NA */
+	RAS_TA_ADDR_NA_IPID,
+	RAS_TA_ADDR_NA_CH_IDX,
+	RAS_TA_ADDR_NA_NUC,
+	/* input PA */
+	RAS_TA_ADDR_PA,
+};
+
+/* parameter related to UMC address */
+struct ras_ta_umc_para {
+	/* IPID: read from UMC MCA register, set by user */
+	uint64_t ipid;
+	uint32_t row;
+	uint32_t col;
+	/* channel instance within one umc instance */
+	uint32_t ch_inst;
+	/* umc instance within one node instance */
+	uint32_t umc_inst;
+	/* node instance within one socket */
+	uint32_t node_inst;
+	uint32_t socket_id;
+	/*
+	 * original global channel index, before channel hash,
+	 * for example, if there are 128 channels in one socket,
+	 * the ch_idx is between [0, 127]
+	 * ch_idx can be calculated from ch_inst, umc_inst, node_inst,
+	 * and vice versa
+	 * Note, this is DF CS index
+	 * ch_idx != umc_inst * ch_inst_per_umc + ch_inst
+	 */
+	uint32_t ch_idx;
+	/* global channel index in pa after hash */
+	uint32_t pa_ch_idx;
+	/* bank in ma, before hash */
+	uint32_t ma_bank;
+	/* bank in pa, after hash */
+	uint32_t pa_bank;
+	/* bank group in ma */
+	uint32_t bg;
+	uint32_t ma_sid;
+	uint32_t pa_sid;
+	uint32_t ma_pc;
+	uint32_t pa_pc;
+	uint32_t hbm_stack;
+	/*
+	 * UMC topology, node_num is the number of enabled nodes in
+	 * asic_para.aid_mask. hbm_stk_num_per_node is 0 when the ASIC
+	 * does not report an HBM stack.
+	 */
+	uint32_t hbm_stk_num_per_node;
+	uint32_t node_num;
+	uint32_t umc_num_per_node;
+	uint32_t ch_num_per_umc;
+};
+
+/* flip bits parameter */
+struct ras_ta_addr_cluster_para {
+	/* irrelevant to nps mode */
+	uint64_t ma_mask;
+	/*
+	 * nps mode related, the RAS TA can configure it and user
+	 * has no need to set it.
+	 */
+	uint64_t pa_mask;
+	/* maximum page number in one physical row */
+	uint32_t retire_unit;
+	/*
+	 * actual page number in row cluster, some pages can be duplicated,
+	 * so actual_page_num <= retire_unit
+	 */
+	uint32_t actual_pgnum;
+};
+
+/* parameter relevant to flip pages in one physical row */
+struct ras_ta_addr_row_cluster {
+	uint64_t pa;
+	uint32_t col;
+	uint32_t row;
+};
+
+/* Optional extra fields for each row_cluster entry. Same count as
+ * row_cluster.
+ */
+struct ras_ta_addr_cluster_more {
+	uint64_t ma;
+	uint64_t na;
+	uint64_t hash_ma;
+	uint32_t pa_ch_idx;
+	uint32_t pa_bank;
+	uint32_t pa_sid;
+	uint32_t pa_pc;
+};
+
+struct ras_ta_addr_input {
+	enum ras_ta_addr_type addr_type;
+	/*
+	 * the nps mode in which NA/PA is generated, nps_in is unnecessary
+	 * if MA/DA/NA is input, since those addresses are independent of nps mode
+	 */
+	enum ras_ta_nps_mode nps_in;
+	/*
+	 * the nps mode for NA/PA converted out
+	 * PA depends on it and it should be set in all addr types
+	 */
+	enum ras_ta_nps_mode nps_out;
+	struct ras_ta_umc_para para;
+	/* mca address, before hash */
+	uint64_t ma;
+	/* normalized address */
+	uint64_t na;
+	/* input physical address */
+	uint64_t pa_in;
+	/* row cluster parameter */
+	struct ras_ta_addr_cluster_para cluster_para;
+};
+
+struct ras_ta_addr_output {
+	/*
+	 * the nps mode in which NA/PA is generated, nps_in is unnecessary
+	 * if MA/DA/NA is input, since those addresses are independent of nps mode
+	 */
+	enum ras_ta_nps_mode nps_in;
+	/*
+	 * the nps mode for NA/PA converted out
+	 * PA depends on it and it should be set in all addr types
+	 */
+	enum ras_ta_nps_mode nps_out;
+	struct ras_ta_umc_para para;
+	/* mca address, before hash */
+	uint64_t ma;
+	/* mca address, after hash */
+	uint64_t hash_ma;
+	/* normalized address */
+	uint64_t na;
+	/*
+	 * output physical address, can be different from pa_in if
+	 * nps_in != nps_out
+	 */
+	uint64_t pa_out;
+	/* row cluster parameter */
+	struct ras_ta_addr_cluster_para cluster_para;
+	/*
+	 * Host pointer, not part of the fixed TA message. The page list
+	 * follows that message in the PSP command buffer.
+	 */
+	struct ras_ta_addr_row_cluster *row_cluster;
+	/* optional extra fields for each row_cluster entry, can be NULL */
+	struct ras_ta_addr_cluster_more *cluster_more;
+};
+
 /* Common input structure for RAS callbacks */
 /**********************************************************/
 union ras_ta_cmd_input {
@@ -247,13 +431,21 @@ union ras_ta_cmd_input {
 	struct ras_ta_disable_features_input	disable_features;
 	struct ras_ta_trigger_error_input	trigger_error;
 	struct ras_ta_query_address_input	address;
+	struct ras_ta_addr_input		address2;
 	uint32_t reserve_pad[256];
 };
 
 union ras_ta_cmd_output {
 	struct ras_ta_output_flags flags;
 	struct ras_ta_query_address_output address;
-	uint32_t reserve_pad[256];
+	/* the bad page info is stored in address2.row_cluster and
+	 * reserve_pad.
+	 * 546 = (offsetof(struct ras_ta_addr_output, row_cluster) +
+	 *     sizeof(struct ras_ta_addr_row_cluster) * 128) /
+	 *     sizeof(uint32_t).
+	 */
+	struct ras_ta_addr_output address2;
+	uint32_t reserve_pad[546];
 };
 
 struct ras_ta_cmd {
-- 
2.43.0

