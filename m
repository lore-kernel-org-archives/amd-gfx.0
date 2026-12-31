Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65DE3606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lJcJq9NC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0295110F26B;
	Thu, 31 Dec 2026 07:13:46 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010026.outbound.protection.outlook.com [52.101.201.26])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA8F010F26B
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:13:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tgbHkcaDzkRdr7H56mdol8N6MX1ZYEFiEZAmoT2da3Crs/ubj+GMKUp7EbFJRvgVOcwHMTTmnWWoXW6wR0OrOBTXgc/REIdP2aTlKu6KFGFPkhQqk0D/IspMWzPgCZyGwht9iw5hZnPJOC3Elej4TjKddFH/UVC+NwPhOZp1RSIYv6uxqPyS0/CyAnjH+GpXuVuUd2qWv+OC28T/r+4mJisDv4UvdAn2Hsjemma537+0uJ2wFiZjIZSy5zUkiCvGuq2NFePAjk3O2iDirRm8DVXxoNDY04up9XQ67WMafVFnsJ2TeOgv8Z2rMjqTo2oHRbo/RclO2gZXSXNKBqKJGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TEEjjF9DbgPSSesdPV3OVKZclSUP7nty+jK/ZxqJqH0=;
 b=GDtHkTWPgWijzYirK8ks8YtuWC2V1jgaD/JxA2FrUHXZj9Kg1OYB9cF+H+IEEVrzIR0MTMvicF+bZn9EHqwXqDykhKXH00zu30G8oYBMBlNZhG+uEMxtt7+O91HhcgAED0voCSOOU3yexJejfhDll2Lage8QizMbcBYnYhC7o7gb+YtOxdgkls/KL6m9YTOaNcjZP1jAWI/4lKY9DlMvFCapYmk6ouBVVR8Ho+gWKwRGfQrY8dOXvHvn1pC3wdyAsygpvgN85/zlGBj9akdXCBnHmzNVjHacizeIR4z9Y3SzA5cQaMS0ivLkouq3540rAs+pMt2QRLbytBwDGgOuqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TEEjjF9DbgPSSesdPV3OVKZclSUP7nty+jK/ZxqJqH0=;
 b=lJcJq9NCucXJQAy3NJs1Ay2aCAziAVCO+hDxVe/XXyd9kXvGlHLMryyOhG5N9G7Dy3bfOGLhA2TStFnExQ0VIsUt4X2bgAZzW6k6uVL4+HjMwHuI7x9D5gQkoByRzUMrj0GjfpJK190cgK923HCAwoBI1JQnRpUTmSG0aN7+sT0=
Received: from PH8P221CA0036.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:346::25)
 by SN7PR12MB7153.namprd12.prod.outlook.com (2603:10b6:806:2a4::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 07:13:35 +0000
Received: from SJ1PEPF000037B8.namprd05.prod.outlook.com
 (2603:10b6:510:346:cafe::5b) by PH8P221CA0036.outlook.office365.com
 (2603:10b6:510:346::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:13:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037B8.mail.protection.outlook.com (10.167.244.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:13:34 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:13:31 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 02/46] drm/amd/ras: add interface for PSP QUERY_ADDRESS2 cmd
Date: Thu, 31 Dec 2026 15:10:38 +0800
Message-ID: <20261231071122.3105806-2-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B8:EE_|SN7PR12MB7153:EE_
X-MS-Office365-Filtering-Correlation-Id: f7e5bf5b-bc21-4c4b-018c-08df670d953a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|36860700016|376014|82310400026|261223233116899003|22082099003|18002099003|10067099003|261022113327099003|261022075727099003|261022105027099003|261021123027099003|261021133027099003|261021135927099003|261026140227099003|261021130227099003|261026135527099003|261026121527099003|261026130827099003|261022115727099003|261102123227099003|261028144727099003|261021121427099003|6133799003|5023799004|11063799006|56012099006|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info: lwy4ustTirwLwFnu8RekiFWbMw9iNGuDqn+vKmWDsswZjGSrWx+7jSWlTSn3//FAvzJSr9MOLKXwKQSVojDQvsa046VOiXtNw6d35gvCYJTeiHmTzOlqhSL8IhXzrC3+jY/9kW+dLoTnOC7eeFhG145+R8kHb7/lIecQtjrr4cXawAHx8p5FNZ6LNHz448i7CpCAUOSqs1fOu7+AjHoEEpDvOAgVYjOOWuTxb1TcRwoNK3fUZmdezlHp91lCuXiI0G6/n9jY++NosMyogrGuncz9v56DnWVa6u8ANizTOfV+MIiB71UK/38gPCwXh0agQ8zL3KHyOQK/nAPlfy8yq70a50tQlLsXLsfSA9tEZG20Oc2Lls1VoDxvqh+JsHajMu/7+jr3zThGLdBlsNyDptHekG5lACuu+R0G2yB11yGOHbc92ZSkZwgfUqTdUeuS58kim/tE7Z9NQP6y8Y2O2ofhQw8wvao5marQImWVCEqoZsqf58KNKB5xLd+I1cGJiCssKv2711xXCQlxMsmHqh+CVcTpO8y230l+Ts7R6xXt1kFwwb6IHmVRg5Kk7nIxApDYq/9vwnzAbUhK+bMho65VyK8X3xw+evv8Jkf8EdHpfRN8IT4E/yzNg2vUWmfc5YNUhXMoQnzF/Mbdd9SX4kI/vobCpmcy0FTJPqMGyxpNyRNIyentBqpJBOO6ZRdrxVV+vVUspsMuW4KjVTZqUw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022113327099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021133027099003)(261021135927099003)(261026140227099003)(261021130227099003)(261026135527099003)(261026121527099003)(261026130827099003)(261022115727099003)(261102123227099003)(261028144727099003)(261021121427099003)(6133799003)(5023799004)(11063799006)(56012099006)(261009223027099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: dM7DxMVnEr532Mt4RWXT66tvRgxapOCuwrjLyepbvHSy9erWbIeF46Liopl2OVy2XP3032BiA92hcv+foraXLRQ5ARrdW1cX0+i4HESbOqAZ9MVUR+6p5Z0B3k3tJUE64/gMkJP2sJ7fhBnQ+t9nOHOSinhlAlSCYG2iudFSeh7a/fLKROkkVKmXKzRR4rVIK2FpLfMiRBiYi3ZMD3oEtHZhAPlMyZFMUzuvkHGnxtSukwXRpDAg++o5SbpT30KOoZSNzIdIA63uMx75tAQOwyXCzx1aR4Gigkhmh7B05aYXIztFIO+ryfDJLkgEfjBve9jPqO8jYEj2VT3DMd/aG6VUr9aLCqyvcfjB8V0Dai8mcARioRRaHLB3bzyXeC/vUfsyvx9SLSZUK9x4raWDzngOqiEsiIfh9WOKgqbws+FKPyT090E3JIQJZ2IeMvTW
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:13:34.4482 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f7e5bf5b-bc21-4c4b-018c-08df670d953a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7153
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

The command can support more functions than QUERY_ADDRESS cmd for RAS
address conversion.

The row cluster is not part of the fixed TA output. On success,
ras_psp_cp_addr2_row_cluster() copies it into the caller buffer,
limited by actual_pgnum, max_pages_per_row, and the PSP command buffer.
Only the typed response gets that extra copy. A raw invoke already
receives the inline page list in the output union.
The call passes the TA session id, matching send_ras_ta_runtime_cmd().

Signed-off-by: Tao Zhou <tao.zhou1@amd.com>
Reviewed-by: YiPeng Chai <YiPeng.Chai@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_psp.c | 81 +++++++++++++++++++++++++-
 drivers/gpu/drm/amd/ras/core/ras_psp.h |  3 +
 2 files changed, 83 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_psp.c b/drivers/gpu/drm/amd/ras/core/ras_psp.c
index 7c58ad129856..9b22be61b37d 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_psp.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_psp.c
@@ -431,6 +431,50 @@ static int __check_ras_ta_cmd_resp(struct ras_core_context *ras_core,
 	}
 }
 
+/*
+ * row_cluster is a host pointer and is not part of the fixed TA
+ * output. The typed call copies only that prefix; the page list
+ * follows it in the command buffer. A raw invoke copies the whole
+ * output union, which already contains the inline page list.
+ */
+static void ras_psp_cp_addr2_row_cluster(struct ras_core_context *ras_core,
+			struct gpu_mem_block *cmd_mem, struct ras_ta_cmd *ras_cmd,
+			enum ras_ta_cmd_id cmd_id, void *out, uint32_t out_size)
+{
+	struct ras_ta_addr_output *addr2_out = out;
+	uint8_t *cluster_src, *cmd_end;
+	uint32_t row_cluster_nr, row_cluster_sz;
+
+	if (ras_cmd->ras_status || cmd_id != RAS_TA_CMD_ID__QUERY_ADDRESS2 ||
+	    !out || out_size != offsetof(struct ras_ta_addr_output, row_cluster))
+		return;
+
+	/* row cluster is optional */
+	if (!addr2_out->row_cluster)
+		return;
+
+	row_cluster_nr = min_t(uint32_t, addr2_out->cluster_para.actual_pgnum,
+			       ras_core->ras_umc.max_pages_per_row);
+	row_cluster_sz = row_cluster_nr * sizeof(*addr2_out->row_cluster);
+	cluster_src = (uint8_t *)&ras_cmd->ras_out_message + out_size;
+	cmd_end = (uint8_t *)cmd_mem->mem_cpu_addr + cmd_mem->mem_size;
+	if (cluster_src < (uint8_t *)cmd_mem->mem_cpu_addr ||
+	    cluster_src > cmd_end ||
+	    cmd_end - cluster_src < row_cluster_sz) {
+		RAS_DEV_WARN(ras_core->dev,
+			    "RAS: QUERY_ADDRESS2 row cluster exceeds command buffer\n");
+		return;
+	}
+
+	if (addr2_out->cluster_para.actual_pgnum >
+	    ras_core->ras_umc.max_pages_per_row)
+		RAS_DEV_WARN(ras_core->dev,
+			"RAS: QUERY_ADDRESS2 cluster size %u exceeds max pages\n",
+			addr2_out->cluster_para.actual_pgnum);
+
+	memcpy(addr2_out->row_cluster, cluster_src, row_cluster_sz);
+}
+
 static int send_ras_ta_runtime_cmd(struct ras_core_context *ras_core,
 			uint32_t session_id, enum ras_ta_cmd_id cmd_id,
 			void *in, uint32_t in_size,
@@ -505,6 +549,9 @@ static int send_ras_ta_runtime_cmd(struct ras_core_context *ras_core,
 	if (out && out_size)
 		memcpy(out, &ras_cmd->ras_out_message, out_size);
 
+	ras_psp_cp_addr2_row_cluster(ras_core, cmd_mem, ras_cmd,
+				cmd_id, out, out_size);
+
 	/* cmd from user space requires special handling for CHECK_ACA_BANK_ERROR_TYPES */
 	if (cmd_id == RAS_TA_CMD_ID__CHECK_ACA_BANK_ERROR_TYPES)
 		__check_ras_ta_cmd_resp(ras_core, ras_cmd);
@@ -889,6 +936,31 @@ int ras_psp_query_address(struct ras_core_context *ras_core,
 		addr_out, sizeof(*addr_out));
 }
 
+int ras_psp_query_address2(struct ras_core_context *ras_core,
+		struct ras_ta_addr_input *addr_in,
+		struct ras_ta_addr_output *addr_out)
+{
+	struct ras_ta_ctx *ta_ctx = &ras_core->ras_psp.ta_ctx;
+
+	if (!ta_ctx->ras_ta_initialized) {
+		RAS_DEV_ERR(ras_core->dev, "RAS: ras firmware not initialized!");
+		return -ENOEXEC;
+	}
+
+	/* QUERY_ADDRESS2 in TA is supported since ta version 0x1b44000c */
+	if (!addr_in || !addr_out || !addr_out->row_cluster ||
+	    (ta_ctx->ta_version < 0x1b44000c))
+		return -EINVAL;
+
+	/*
+	 * Copy only the fixed output. row_cluster is a host pointer;
+	 * the page list after it is copied by ras_psp_copy_addr2_row_cluster().
+	 */
+	return send_ras_ta_runtime_cmd(ras_core, ta_ctx->session_id,
+		RAS_TA_CMD_ID__QUERY_ADDRESS2,
+		addr_in, sizeof(*addr_in), addr_out,
+		offsetof(struct ras_ta_addr_output, row_cluster));
+}
 int ras_psp_sw_init(struct ras_core_context *ras_core)
 {
 	struct ras_psp *psp = &ras_core->ras_psp;
@@ -979,7 +1051,8 @@ int ras_psp_hw_fini(struct ras_core_context *ras_core)
 bool ras_psp_check_supported_cmd(struct ras_core_context *ras_core,
 		enum ras_ta_cmd_id cmd_id)
 {
-	struct ras_ta_ctx *ta_ctx = &ras_core->ras_psp.ta_ctx;
+	struct ras_psp *psp = &ras_core->ras_psp;
+	struct ras_ta_ctx *ta_ctx = &psp->ta_ctx;
 	bool ret = false;
 
 	if (!ta_ctx->ras_ta_initialized)
@@ -989,6 +1062,12 @@ bool ras_psp_check_supported_cmd(struct ras_core_context *ras_core,
 	case RAS_TA_CMD_ID__QUERY_ADDRESS:
 		ret = true;
 		break;
+	case RAS_TA_CMD_ID__QUERY_ADDRESS2:
+		/* fallback to addrlib in uniras if QUERY_ADDRESS2 is not
+		 * supported by TA
+		 */
+		ret = (psp->psp_ip_version >= IP_VERSION(15, 0, 0));
+		break;
 	case RAS_TA_CMD_ID__TRIGGER_ERROR:
 		ret = true;
 		break;
diff --git a/drivers/gpu/drm/amd/ras/core/ras_psp.h b/drivers/gpu/drm/amd/ras/core/ras_psp.h
index 91d17fdd6bda..e9c361426677 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_psp.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_psp.h
@@ -206,6 +206,9 @@ int ras_psp_trigger_error(struct ras_core_context *ras_core,
 int ras_psp_query_address(struct ras_core_context *ras_core,
 		struct ras_ta_query_address_input *addr_in,
 		struct ras_ta_query_address_output *addr_out);
+int ras_psp_query_address2(struct ras_core_context *ras_core,
+		struct ras_ta_addr_input *addr_in,
+		struct ras_ta_addr_output *addr_out);
 bool ras_psp_check_supported_cmd(struct ras_core_context *ras_core,
 		enum ras_ta_cmd_id cmd_id);
 int ras_psp_get_block_ta_id(struct ras_core_context *ras_core,
-- 
2.43.0

