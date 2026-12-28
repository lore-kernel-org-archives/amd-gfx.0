Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5298C606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AyR8J/o+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA56010ECD7;
	Mon, 28 Dec 2026 02:54:33 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011029.outbound.protection.outlook.com
 [40.93.194.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 19D9510ECC5
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:54:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qWXgZXS21U+qV8LuFSIbm3IiyUWi25VmS8NEcDtG6bSu2aBwi39qGZxBW7af9oIebpPv/DGjU6dE51mIbLn3x+Z6NRzltUlBION2qzoYHUkSDM5TRWkH4xp4JpIaNg8mWrpKhpK77QEdEcRzXmDPiUJL7dkZ2p33R4wNJPHAIuGoBbd0lMza7Rn6qYU8BuiBeD21429Ke5RvH/KzFnUoeI1grGudvHAn/7xXw18+WtC92/NWMVJ1jilDmwSGsBM1BoNFDiJS1bV5sw1lIzaLDeZ4QiwA8sf4t6sMQUEY5/yqmefMvZoGeLtRAOZx1juEwe66KyKushb1jKI0Daq+eA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TgQcL8ktiBi6tziqTfn71aD6RkyFL13pIF7XEFixkxE=;
 b=amsr9fl12CI9yUt6yLUmtcwOcv/TxzWOG02JMr+pPJ+HwvDJdFzp8PJxycHumY2XMrhO9nvEK2baHQB0mmsg8/s0nnpVbfphHtobPej1YnEc+E+pczy2LHvp4juUNww/m/uGMt+BzKq1f501woGatOpLJtKrwxgDz7QxH8Xj1Ag4ah+yeaytNA/XK73qgTWwxtMF0qJJvmv1ivHYxBQTz23rv7Z7zM9Vs86EMqUo5j4ZXgIOwZK9xDCaIsmlBi+TrisF/CNOm8cNdkc64xT+ODx9DL+BJ4MEugBpZf7O6hR0Jo2kwkmbV6oIUDvubSjMmpyBkTP+d9bEU3nDA+WpZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TgQcL8ktiBi6tziqTfn71aD6RkyFL13pIF7XEFixkxE=;
 b=AyR8J/o+11fBx6SYDzM+EXByyGJIVYjqi8gYE2rJK2ua/RmMDTbPNXv+Bs6ohoffkByACUGDK7c0zUn1ZifqUghzTiJy7XajfY0EkJWUCNV2TjotcVbQT+QjmMN7oa/raWf5f5JKlgJhXMDC3qdSu+EKy8jpjyCyKB0DPCu8Sew=
Received: from MW4PR04CA0112.namprd04.prod.outlook.com (2603:10b6:303:83::27)
 by SA3PR12MB7999.namprd12.prod.outlook.com (2603:10b6:806:312::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:54:14 +0000
Received: from MW3PEPF00001656.namprd21.prod.outlook.com
 (2603:10b6:303:83:cafe::44) by MW4PR04CA0112.outlook.office365.com
 (2603:10b6:303:83::27) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:54:13 +0000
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
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:54:13 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:54:10 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 25/38] drm/amd/ras: follow PMFW RAS policy for PMFW-managed
 records
Date: Mon, 28 Dec 2026 10:51:23 +0800
Message-ID: <20261228025136.2488454-25-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001656:EE_|SA3PR12MB7999:EE_
X-MS-Office365-Filtering-Correlation-Id: 407d7737-f00e-4eca-7c6d-08df648ddae3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|261223233116899003|36860700016|1800799024|11063799006|56012099006|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261022075727099003|261009223027099003|261022105027099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 3I9BsNXEEbYTwJ0ar/HCTj5CwGY8/bWhkzI83O9DrHLANFvU+m5oyTYu7ZUzPln2S+VkN4Nwheq4AJ/eJp04qGPEgzMqoTMNnXBGhqx4fkxE/YAzzeyjG4unyAe8wV6kKmZvhKW41WN/bGTIUqByrBbllq4mE049xd87DWer8V+NdasHYnpJHqZVlis4hcnmW8CCMi4uX1V4fJhb5araakR3ST7sgpA31w3VMq99N+h0tYDosmYAmuVq/EEvF47gA1qJbSS4lY+ihW2x5oQPV9wpoqKskDQgzz8WLWxUhAnuG4IejR7AQ5zyzPKg6f4pBORhaHcBVR4mnHvpvba2//++2VlHyI/hg0tVHXjaIf1TcIzWmlUHc2EcsuPGP/AsBqO2dEMc9ayan5dj56abZt2/v3N5G6Cu/fTflWEHTUE8J2CSdOhZX9u1nZtj47U1XMOKZwOLC+nNDcsTPAJMM2XA5jZdq04p1oBmB5Blrw5+zRu+Ko6wcu0r85bB7sSqGuWvf/wDL3Lsbc6td4/HZY8eNq9rnlxLUaab1CzkM1/Yjnqq6YUrP+U/Gkx9MdlDK4+df2gZU1VR2se6wOZVqOt0VsdPtwNYFboJNtnAzwH223yDAsr++a1IyC+hf4MCNj1ZdTofZnqGQFFj++b9N0ZDcttaVxNrL4lipKj3n7KtKdGabSB3Trrd0z87bXwu3W7OPTRenmAeZH0PeDznMA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(261223233116899003)(36860700016)(1800799024)(11063799006)(56012099006)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022075727099003)(261009223027099003)(261022105027099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: IHWL/H8ULQp4HOJIW6LaWBghyH2z/s85esog3/D9bH8p4V18aPzzTZXI0lrwgdkMuMjQibgXq4nkdH2e52XyRwdBPNo2uinDNYhV6MQEdiVknPBNaGHcb2qSHkDdO0aECizVvBnvHUqnpNU4dzud8L5RE4HVTgVogkZsZ/CfGlYxWlIyjyC3kf7RSpBohjATyXy9Y4PCl5gc35jk0aQlXT7Y+HIW5dVt2Y1kF6LYpAeWoGFMARp0AgUkY01Rk++o2LFHV7IG8aR0+ph11sYwvU6r5RHHiNoPFhCvYolD2W47ocYLhQLSXXviIUe9wsyM0I+QtSD0VP9gBkfniH/VTtJl5B5FGqEw7gsB/LSVtNuipViTT9Blb5EWS5YRjJ6nV9MJfMVLpXUIh8tS1EJq9EOjATbiPWjpUcseEoJPlphAwpse356MmMULjMIeaz4B
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:54:13.4029 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 407d7737-f00e-4eca-7c6d-08df648ddae3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001656.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7999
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

When bad page records are managed by PMFW, take the record limit from
the PMFW RAS policy and report the device status from the PMFW RMA
status, since the threshold is enforced by PMFW. Reserve 24 x 16MB of
VRAM on MP0 v15.0.8 so the default record threshold is 24 records.
Set the timestamp and read the table version during early init.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c       |  3 +
 drivers/gpu/drm/amd/ras/core/eeprom_fw.c      | 73 +++++++++++++++++--
 drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.c | 26 +++++++
 3 files changed, 96 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
index 363c9eef4fb7..2e730850db54 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
@@ -3651,6 +3651,9 @@ static void amdgpu_ras_init_reserved_vram_size(struct amdgpu_device *adev)
 	case IP_VERSION(13, 0, 14):
 		con->reserved_pages_in_bytes = (AMDGPU_RAS_RESERVED_VRAM_SIZE_DEFAULT << 1);
 		break;
+	case IP_VERSION(15, 0, 8):
+		con->reserved_pages_in_bytes = AMDGPU_RAS_RESERVED_VRAM_SIZE_DEFAULT * 24;
+		break;
 	default:
 		break;
 	}
diff --git a/drivers/gpu/drm/amd/ras/core/eeprom_fw.c b/drivers/gpu/drm/amd/ras/core/eeprom_fw.c
index 02369d54bdff..c49c0de8335f 100644
--- a/drivers/gpu/drm/amd/ras/core/eeprom_fw.c
+++ b/drivers/gpu/drm/amd/ras/core/eeprom_fw.c
@@ -27,6 +27,37 @@
 #include "eeprom_fw.h"
 #define MAX_EEPROM_ERR_RECORD_NUM 1024
 
+static void fw_eeprom_update_rma_policy(struct ras_core_context *ras_core,
+		struct fw_eeprom_control *ctl)
+{
+	struct ras_mp1_policy_info info = {0};
+	int ret;
+
+	ret = ras_mp1_get_ras_policy(ras_core, &info);
+	if (ret || !info.rma_event_threshold ||
+	    info.rma_event_threshold > MAX_EEPROM_ERR_RECORD_NUM) {
+		RAS_DEV_ERR(ras_core->dev,
+			"PMFW-managed EEPROM RMA policy unavailable: ret %d threshold %llu\n",
+			ret, info.rma_event_threshold);
+		return;
+	}
+
+	ctl->max_record_count = info.rma_event_threshold;
+}
+
+static void fw_eeprom_update_table_version(struct ras_core_context *ras_core,
+		struct fw_eeprom_control *ctl)
+{
+	int ret;
+
+	ctl->ras_table_format_version = 0;
+	ret = ras_mp1_get_table_version(ras_core, &ctl->ras_table_format_version);
+	if (ret || !ctl->ras_table_format_version)
+		RAS_DEV_ERR(ras_core->dev,
+			"PMFW-managed EEPROM table version invalid: ret %d version 0x%x\n",
+			ret, ctl->ras_table_format_version);
+}
+
 static int fw_eeprom_reset_ras_table(struct ras_core_context *ras_core)
 {
 	struct fw_eeprom_control *ctl = ras_core->eeprom_mgr.ras_eeprom;
@@ -47,7 +78,7 @@ static int fw_eeprom_reset_ras_table(struct ras_core_context *ras_core)
 	memset(ctl->records, 0,
 		sizeof(*ctl->records) * MAX_EEPROM_ERR_RECORD_NUM);
 
-	ctl->ras_table_format_version = 0;
+	fw_eeprom_update_table_version(ras_core, ctl);
 	ctl->eeprom_status = 0;
 	ctl->rma_status = 0;
 	ctl->bad_channel_bitmap = 0;
@@ -83,6 +114,11 @@ static int fw_eeprom_sync_data(struct ras_core_context *ras_core,
 		goto out;
 	}
 
+	if (fw_err_rec_num > ctl->max_record_count)
+		RAS_DEV_WARN(ras_core->dev,
+			"PMFW-managed EEPROM record count %u exceeds max %u\n",
+			fw_err_rec_num, ctl->max_record_count);
+
 	for (idx = ctl->record_count;
 			idx < fw_err_rec_num; idx++, ctl->record_count = idx) {
 		ret = ras_mp1_get_record(ras_core, idx, &err_rec);
@@ -97,6 +133,25 @@ static int fw_eeprom_sync_data(struct ras_core_context *ras_core,
 	return ret;
 }
 
+static void fw_eeprom_init_fw_state(struct ras_core_context *ras_core,
+		struct fw_eeprom_control *ctl)
+{
+	u64 timestamp;
+	int ret;
+
+	if (ras_core->config->mp1_ip_version != IP_VERSION(15, 0, 8))
+		return;
+
+	timestamp = ras_core_get_utc_second_timestamp(ras_core);
+	ret = ras_mp1_set_timestamp(ras_core, timestamp);
+	if (ret)
+		RAS_DEV_ERR(ras_core->dev,
+			"PMFW-managed EEPROM set timestamp failed: %d\n", ret);
+
+	fw_eeprom_update_table_version(ras_core, ctl);
+	fw_eeprom_update_rma_policy(ras_core, ctl);
+}
+
 static int fw_eeprom_get_record_count(struct ras_core_context *ras_core)
 {
 	struct fw_eeprom_control *ctl;
@@ -161,6 +216,10 @@ static int fw_eeprom_sw_init(struct ras_core_context *ras_core,
 
 	mgr->ras_eeprom = ctl;
 
+	/* PMFW is only reachable this early when the early init service runs. */
+	if (ras_core_early_init_service_enabled(ras_core))
+		fw_eeprom_init_fw_state(ras_core, ctl);
+
 	return 0;
 
 out:
@@ -196,13 +255,19 @@ static int fw_eeprom_hw_init(struct ras_core_context *ras_core,
 
 	ctl = ras_core->eeprom_mgr.ras_eeprom;
 
-	ras_mp1_get_table_version(ras_core, &ctl->ras_table_format_version);
+	if (!ctl->ras_table_format_version)
+		fw_eeprom_init_fw_state(ras_core, ctl);
 
 	return 0;
 }
 
 static int fw_eeprom_hw_fini(struct ras_core_context *ras_core)
 {
+	struct fw_eeprom_control *ctl = ras_core->eeprom_mgr.ras_eeprom;
+
+	if (ctl)
+		ctl->ras_table_format_version = 0;
+
 	return 0;
 }
 
@@ -236,10 +301,6 @@ static int fw_eeprom_get_eeprom_info(struct ras_core_context *ras_core,
 	eeprom_info->bad_channel_bitmap = ctl->bad_channel_bitmap;
 
 	if (!fast_mode) {
-		if (!ctl->ras_table_format_version)
-			ras_mp1_get_table_version(ras_core,
-				&ctl->ras_table_format_version);
-
 		eeprom_info->rma_status = ras_mp1_rma_detected(ras_core);
 		ctl->rma_status = eeprom_info->rma_status;
 	} else {
diff --git a/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.c b/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.c
index d329a423fab4..67f1e61fe2c6 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.c
@@ -260,6 +260,26 @@ int ras_eeprom_mgr_get_eeprom_info(struct ras_core_context *ras_core,
 				eeprom_info, ras_core_gpu_in_reset(ras_core));
 }
 
+static void ras_eeprom_mgr_report_fw_status(struct ras_core_context *ras_core,
+		struct ras_eeprom_info *info)
+{
+	struct ras_eeprom_mgr *mgr = &ras_core->eeprom_mgr;
+
+	if (!info->rma_status)
+		return;
+
+	RAS_DEV_ERR(ras_core->dev, "RAS records:%u, PMFW reported RMA\n",
+		    info->record_count);
+
+	if (mgr->work_mode_over_thresh == RAS_WORK_MODE_OVER_THRESH_DEBUG)
+		return;
+
+	ras_core->bad_page_over_threshold = true;
+	ras_core->is_rma = true;
+	RAS_DEV_WARN(ras_core->dev,
+		"Please consult AMD Service Action Guide (SAG) for appropriate service procedures\n");
+}
+
 int ras_eeprom_mgr_check_and_report_status(struct ras_core_context *ras_core, bool chk_hw)
 {
 	struct ras_eeprom_mgr *mgr = &ras_core->eeprom_mgr;
@@ -278,6 +298,12 @@ int ras_eeprom_mgr_check_and_report_status(struct ras_core_context *ras_core, bo
 	if (ret)
 		return ret;
 
+	if (mgr->fw_record_enabled &&
+	    ras_core->config->mp1_ip_version == IP_VERSION(15, 0, 8)) {
+		ras_eeprom_mgr_report_fw_status(ras_core, &info);
+		return 0;
+	}
+
 	valid_err_count = ras_umc_get_saved_eeprom_count(ras_core);
 	bad_page_count = ras_umc_get_badpage_count(ras_core);
 	bad_page_threshold = mgr->ras_err_threshold * ras_core->ras_umc.max_pages_per_row;
-- 
2.43.0

