Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDDBC606A682
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QaEy+oqj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7702810ECE2;
	Mon, 28 Dec 2026 02:54:28 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012005.outbound.protection.outlook.com [52.101.48.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 829F910EADD
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:54:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qg8mWuNypRmTrut7oew1rwRuoYRpX15sjEHtSMl8Rzevsay1u4tq1KC8T6oGKR83oAHtbtsTjmOkB2RBpc7iQnkgcLLGLcqBuOzOPRKPCj9r+79aaC7IhtGxFkH9RP1hx/BDFASO3yvpJJf5KlLcd+XnK/j4QuZ6wQY9RfHGmp1cw6qOCBYlHrY341KVTn38TScEVmYrSZ/gznvtEBRHobMUU0pY9XWLaJTKcIqC/9GWEQWBNZOUoFBJeSOLG+ne7b5tW/1lOY0nMciP62SshnntR5Nab5FXhblS4Wdx4kiuIpsmAcJehsE0Mb5vrRnDy1i/xp9r9nQG/ECRDMdrBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UcIgnNu6IK5gjdCaGuYoRwuHU9FiO1oLxqV5FDgYHvU=;
 b=yrTf7IhOkYDzFnTFA8Aq0/H+yUb0lN8wgiJZWYvdoh8QHnEf54X+AmWinLDSUpCqevBbaao2CuXoqJaN+Pnstdd4wwPWRroOBKI2ZCtZO+5KduyfStQrkXsy5h93DdpRNQURn3WS3Ck0YtxQgqjOfC6m35kmrqvHV4u6FzkKdp7ER/FCjtIxYk/Guo3BBURLXjuw0P56/KtSZt1lj/y2kf0/JAzdjwt5H4jjMIw7WO/K3vT+4yklr9Dz8YeVv5fcj9G2PiX/Kgz+iAygnCAxVhIhhvnmlVfdDrVxfADKKcyqZwxQW7OiXiILbhbVQz4VbUAuCTB6MWXFBYS9tTWBwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UcIgnNu6IK5gjdCaGuYoRwuHU9FiO1oLxqV5FDgYHvU=;
 b=QaEy+oqjYPx/3aWA9KzkmiwzDu2mqWc/Y+n/Oq6VC6KBXUWTbZQHBNIyTsknHPnMlr+66gUmHT1jQvUajzduVrTmKku1JVO2dYrr+V68zMDQAF0SmyKMHMV0YxqHdPW41YHQLle0MA7EMS3P0jQqWBFC/Ong5gW9tKCIRDBkngM=
Received: from MW4PR04CA0114.namprd04.prod.outlook.com (2603:10b6:303:83::29)
 by SJ2PR12MB8034.namprd12.prod.outlook.com (2603:10b6:a03:4cb::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:54:11 +0000
Received: from MW3PEPF00001656.namprd21.prod.outlook.com
 (2603:10b6:303:83:cafe::86) by MW4PR04CA0114.outlook.office365.com
 (2603:10b6:303:83::29) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:54:11 +0000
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
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:54:11 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:54:08 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 24/38] drm/amd/ras: add RAS policy query and limit MP1 direct
 messaging
Date: Mon, 28 Dec 2026 10:51:22 +0800
Message-ID: <20261228025136.2488454-24-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001656:EE_|SJ2PR12MB8034:EE_
X-MS-Office365-Filtering-Correlation-Id: 234affcb-fa03-4886-3386-08df648dd9cf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|261223233116899003|23010399003|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261009223027099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|6133799003|5023799004|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: YEBtHy+utz26am4vkFb8e+7qVjIDhZsSCoCo7ZxFAT8Y1/XI6x70srXNDsHvuFuICaSZTGGjq9fqvGRz6DEeDJJ7K84c1fGKgsvDy8MI6VRrV507aAVhPZLdk3eRjYUnMIdAfqEyq+rJtodjCgxLKY++hhAkdoOqJAabbFkLUSxMIYwWSipx2sGP0kT/uLfyFkGzS1XKJFIXQnqFZ2QEJTPZhK6EyB7O24N9g5ZXgvfp4izmWVnXmXpzQL6mKXefuk/vlEfz3HCn+kxU5wNuRqQOUwVgH/OzA+jpEip9HPPGUrBohEJGYCyboJLkT7p0JLxuQI5Of3wJ4reOfGHdIup63n4PtQEFArlPq1xVABEe7/g2YZQWLWGJyZZld2leJO8sAVVFlaKjZNoZ/V1Kr6l0r/uYI4jFjSyFzB4y2ifOc2nFXZi5zLndziHCiCVECbgjw9msC7SQ/jZL7VoFdOYg2urHZc9BsWrGmWHak3YVUStzlOJy5rX9R433YxdnXwf9v9QXN9+mzMl8n/TB3CjMJ8EguEHdkjTzWcBgk0pvOgigW/U15ZPt+5cv3UCCTcp3Ddz0A1x3QfzXcawUxm1gksVaU82ylRIeU1dsN+ueKKaDxN4OeV5+AfM/ai86ozfmO5IOYngQecxagohkV2ScdAPXvrx9p2nSz1IVnIAiZpElJo8iYzqKnVnGbUeWOoi5CCrZA8TAG1CpBEZ/wQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(261223233116899003)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261009223027099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(6133799003)(5023799004)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WM4e6VZQcmY6Nlk9/zbPdj4iqMYDeVaLuOWNNMhyP+kJ0TlgfXFjGHVDgBy8gJPFLwruV79yr1k4PEid7vcJWdopRw4dAy2zLeLc/QI+ZG1owpnOtlAc63m0j7pdASWCV/ilxr4YaSIhveWMEYil9YN9FRpxueEI/IZczSjNifggKVY+R9zSfZn5NWzLmaP4lX/iTKpdqfGCMOXApVTIK92PJd4bIwEyq5y4nBjfBRp2Ya/LSEZe0a0A9Fv4Tzm1YYDRGedVE4qQg25oQqrmxpbg1+4uP3zMDxolkEfbhGCCV0Hta95x8Xz77CN+8cnZjMUo4/nEBY12QVNpImCyEXrdSh6u8RSWMkFtmfEJVnPNjHMuR9/K+lhCDG6t0rstA6baKGYPbWf6dlIkhY1cdgQ+41Ui+rQlf+kd2LZyZxNfpd7UhQVPvbxEU+vtq8so
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:54:11.5796 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 234affcb-fa03-4886-3386-08df648dd9cf
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001656.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8034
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

Add a GetRasPolicy MP1 query. On MP1 v15 it reads the policy version,
entity values and error thresholds, and reports the RMA event and bad
page thresholds derived from them. The direct MP1 message path reads
up to four response registers for it.

Direct MP1 register access is only used during early init. Leave early
init when RAS hw init starts so later requests go through the SMU.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/core.c           |  4 +-
 drivers/gpu/drm/amd/ras/core/ras_mp1.c        | 16 ++++
 drivers/gpu/drm/amd/ras/core/ras_mp1.h        | 12 +++
 drivers/gpu/drm/amd/ras/core/ras_mp1_v15_0.c  | 83 ++++++++++++++++---
 drivers/gpu/drm/amd/ras/core/ras_mp1_v15_0.h  |  9 ++
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mp1.c  |  1 +
 6 files changed, 112 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/core.c b/drivers/gpu/drm/amd/ras/core/core.c
index fe24151efc09..bc2368c829c6 100644
--- a/drivers/gpu/drm/amd/ras/core/core.c
+++ b/drivers/gpu/drm/amd/ras/core/core.c
@@ -440,6 +440,8 @@ int ras_core_hw_init(struct ras_core_context *ras_core)
 {
 	int ret;
 
+	ras_core->in_early_init = false;
+
 	ret = ras_psp_hw_init(ras_core);
 	if (ret)
 		return ret;
@@ -462,8 +464,6 @@ int ras_core_hw_init(struct ras_core_context *ras_core)
 
 	ret = ras_eeprom_mgr_hw_init(ras_core);
 
-	ras_core->in_early_init = false;
-
 	/*
 	 * NOTE:
 	 * For ras_fw_eeprom_hw_init, if it fails without control->ras_tbl_mutex
diff --git a/drivers/gpu/drm/amd/ras/core/ras_mp1.c b/drivers/gpu/drm/amd/ras/core/ras_mp1.c
index 2a6adb2be645..d9e0c4ee870c 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_mp1.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_mp1.c
@@ -175,6 +175,22 @@ int ras_mp1_get_record(struct ras_core_context *ras_core,
 	return ret;
 }
 
+int ras_mp1_get_ras_policy(struct ras_core_context *ras_core,
+		struct ras_mp1_policy_info *info)
+{
+	struct ras_mp1 *mp1 = &ras_core->ras_mp1;
+	int ret;
+
+	if (!mp1->ip_func || !mp1->ip_func->get_ras_policy)
+		return -EOPNOTSUPP;
+
+	mutex_lock(&mp1->op_mutex);
+	ret = mp1->ip_func->get_ras_policy(ras_core, info);
+	mutex_unlock(&mp1->op_mutex);
+
+	return ret;
+}
+
 int ras_mp1_set_debug_mode(struct ras_core_context *ras_core, bool enable)
 {
 	struct ras_mp1 *mp1 = &ras_core->ras_mp1;
diff --git a/drivers/gpu/drm/amd/ras/core/ras_mp1.h b/drivers/gpu/drm/amd/ras/core/ras_mp1.h
index b872fc975866..e2c2c2e73c62 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_mp1.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_mp1.h
@@ -78,6 +78,14 @@ struct eeprom_err_record {
 	};
 };
 
+struct ras_mp1_policy_info {
+	u8 minor_version;
+	u8 major_version;
+
+	u64 bad_page_threshold;
+	u64 rma_event_threshold;
+};
+
 enum ras_err_type;
 struct ras_mp1_ip_func {
 	int (*get_valid_bank_count)(struct ras_core_context *ras_core,
@@ -98,6 +106,8 @@ struct ras_mp1_ip_func {
 			u32 *count);
 	int (*get_record)(struct ras_core_context *ras_core,
 			u32 idx, struct eeprom_err_record *rec);
+	int (*get_ras_policy)(struct ras_core_context *ras_core,
+			struct ras_mp1_policy_info *info);
 };
 
 struct ras_mp1 {
@@ -127,6 +137,8 @@ int ras_mp1_reset_ras_table(struct ras_core_context *ras_core,
 int ras_mp1_get_record_count(struct ras_core_context *ras_core, u32 *count);
 int ras_mp1_get_record(struct ras_core_context *ras_core,
 		u32 idx, struct eeprom_err_record *rec);
+int ras_mp1_get_ras_policy(struct ras_core_context *ras_core,
+		struct ras_mp1_policy_info *info);
 int ras_mp1_check_feature_status(struct ras_core_context *ras_core,
 		enum ras_mp1_feature_id feature_id, u32 *status);
 #endif
diff --git a/drivers/gpu/drm/amd/ras/core/ras_mp1_v15_0.c b/drivers/gpu/drm/amd/ras/core/ras_mp1_v15_0.c
index 9975643fed89..fe7d22ae9816 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_mp1_v15_0.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_mp1_v15_0.c
@@ -25,6 +25,7 @@
 #include "ras_mp1.h"
 #include "core_status.h"
 #include "ras_mp1_v13_0.h"
+#include "ras_mp1_v15_0.h"
 
 #define regMP1_SMN_C2PMSG_40                              0x0068
 #define regMP1_SMN_C2PMSG_40_BASE_IDX                     2
@@ -44,6 +45,12 @@
 #define MAX_UE_BANKS_PER_QUERY  12
 #define MAX_CE_BANKS_PER_QUERY  12
 
+enum ras_mp1_policy_type {
+	RAS_MP1_POLICY_TYPE__HEALTH_ROM_POLICY,
+	RAS_MP1_POLICY_TYPE__ENTITY_VALUES,
+	RAS_MP1_POLICY_TYPE__ERR_THRESHOLDS,
+};
+
 static u32 ras_mp1_msg_codes[RAS_MP1_MSG_MAX] = {
 	[RAS_MP1_MSG_GetRasTableVersion] = 0x1F,
 	[RAS_MP1_MSG_GetRmaStatus] =    0x20,
@@ -65,7 +72,7 @@ static int __direct_send_mp1_msg(struct ras_core_context *ras_core,
 	int timeout = 100000;  //100 ms
 	u32 reg = 0;
 
-	if (num_inputs > 2 || num_outputs > 2)
+	if (num_inputs > 2 || num_outputs > 4)
 		return -EINVAL;
 
 	msg_code = ras_mp1_msg_codes[msg_id];
@@ -102,19 +109,20 @@ static int __direct_send_mp1_msg(struct ras_core_context *ras_core,
 		return -EIO;
 	}
 
-	/* Read output data */
+	/* Read output data from C2PMSG_42..45 */
 	if (outputs && num_outputs) {
-		if (num_outputs == 1) {
-			/* Output u32 parameter */
-			outputs[0] = RAS_DEV_RREG32_SOC15(ras_core->dev,
-						MP1, 0, regMP1_SMN_C2PMSG_42);
-		} else if (num_outputs == 2) {
-			/* Output u64 parameter */
+		if (num_outputs > 0)
 			outputs[0] = RAS_DEV_RREG32_SOC15(ras_core->dev,
-						MP1, 0, regMP1_SMN_C2PMSG_42);
+					MP1, 0, regMP1_SMN_C2PMSG_42);
+		if (num_outputs > 1)
 			outputs[1] = RAS_DEV_RREG32_SOC15(ras_core->dev,
-						MP1, 0, regMP1_SMN_C2PMSG_43);
-		}
+					MP1, 0, regMP1_SMN_C2PMSG_43);
+		if (num_outputs > 2)
+			outputs[2] = RAS_DEV_RREG32_SOC15(ras_core->dev,
+					MP1, 0, regMP1_SMN_C2PMSG_44);
+		if (num_outputs > 3)
+			outputs[3] = RAS_DEV_RREG32_SOC15(ras_core->dev,
+					MP1, 0, regMP1_SMN_C2PMSG_45);
 	}
 
 	return 0;
@@ -304,6 +312,58 @@ static int ras_mp1_v15_dump_bank(struct ras_core_context *ras_core,
 	return 0;
 }
 
+static int ras_mp1_v15_get_ras_policy(struct ras_core_context *ras_core,
+			struct ras_mp1_policy_info *info)
+{
+	struct ras_mp1_policy_v5_0 policy = {0};
+	u32 out[3] = {0};
+	u32 policy_type;
+	int ret;
+
+	if (!info)
+		return -EINVAL;
+
+	policy_type = RAS_MP1_POLICY_TYPE__HEALTH_ROM_POLICY;
+	ret = __send_mp1_msg(ras_core, RAS_MP1_MSG_GetRasPolicy,
+			&policy_type, 1, out, 2);
+	if (ret)
+		return ret;
+	info->minor_version = (u8)out[0];
+	info->major_version = (u8)out[1];
+
+	if (info->major_version != 5) {
+		RAS_DEV_WARN(ras_core->dev,
+			"Unsupported RAS policy version %u.%u.\n",
+			info->major_version, info->minor_version);
+		return -EOPNOTSUPP;
+	}
+
+	policy_type = RAS_MP1_POLICY_TYPE__ENTITY_VALUES;
+	ret = __send_mp1_msg(ras_core, RAS_MP1_MSG_GetRasPolicy,
+			&policy_type, 1, out, 3);
+	if (ret)
+		return ret;
+	policy.num_entities = out[0];
+	policy.event_rma_threshold_per_entity = out[1];
+	policy.max_pages_per_ret_event = out[2];
+
+	policy_type = RAS_MP1_POLICY_TYPE__ERR_THRESHOLDS;
+	ret = __send_mp1_msg(ras_core, RAS_MP1_MSG_GetRasPolicy,
+			&policy_type, 1, out, 3);
+	if (ret)
+		return ret;
+	policy.od_sram_ecc_threshold = out[0];
+	policy.hwa_threshold = out[1];
+	policy.wdt_threshold = out[2];
+
+	info->rma_event_threshold = (u64)policy.num_entities *
+			policy.event_rma_threshold_per_entity;
+	info->bad_page_threshold = info->rma_event_threshold *
+			policy.max_pages_per_ret_event;
+
+	return 0;
+}
+
 const struct ras_mp1_ip_func mp1_ras_func_v15_0 = {
 	.get_table_version = ras_mp1_v15_get_table_version,
 	.rma_detected = ras_mp1_v15_rma_detected,
@@ -313,4 +373,5 @@ const struct ras_mp1_ip_func mp1_ras_func_v15_0 = {
 	.get_record = ras_mp1_v15_get_record,
 	.get_valid_bank_count = ras_mp1_v15_get_bank_count,
 	.dump_valid_bank = ras_mp1_v15_dump_bank,
+	.get_ras_policy = ras_mp1_v15_get_ras_policy,
 };
diff --git a/drivers/gpu/drm/amd/ras/core/ras_mp1_v15_0.h b/drivers/gpu/drm/amd/ras/core/ras_mp1_v15_0.h
index c93b40a604c1..7b06ce1d2823 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_mp1_v15_0.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_mp1_v15_0.h
@@ -25,6 +25,15 @@
 #define __RAS_MP1_V15_0_H__
 #include "ras_mp1.h"
 
+struct ras_mp1_policy_v5_0 {
+	u32 num_entities;
+	u32 event_rma_threshold_per_entity;
+	u32 max_pages_per_ret_event;
+	u32 od_sram_ecc_threshold;
+	u32 hwa_threshold;
+	u32 wdt_threshold;
+};
+
 extern const struct ras_mp1_ip_func mp1_ras_func_v15_0;
 
 #endif
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mp1.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mp1.c
index 06b072737ac9..1da0cead97e6 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mp1.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mp1.c
@@ -41,6 +41,7 @@ static const enum smu_message_type ras_smu_msg_maps[RAS_MP1_MSG_MAX] = {
 	[RAS_MP1_MSG_GetBadPageMcaAddr] = SMU_MSG_GetBadPageMcaAddr,
 	[RAS_MP1_MSG_SetTimestamp] = SMU_MSG_SetTimestamp,
 	[RAS_MP1_MSG_GetTimestamp] = SMU_MSG_GetTimestamp,
+	[RAS_MP1_MSG_GetRasPolicy] = SMU_MSG_GetRasPolicy,
 	[RAS_MP1_MSG_GetBadPageIpId] = SMU_MSG_GetBadPageIpid,
 	[RAS_MP1_MSG_EraseRasTable] = SMU_MSG_EraseRasTable,
 };
-- 
2.43.0

