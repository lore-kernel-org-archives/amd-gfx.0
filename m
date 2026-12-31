Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36CEE606A684
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ba/hMHcI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8062210F2D4;
	Thu, 31 Dec 2026 07:15:21 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012048.outbound.protection.outlook.com [52.101.53.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2485E10F2C4
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:15:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l/u3bufq2teuYyC/1BIT5CoCDjKtVG25P9WpD2sCtvtsWzr/EiKVQTVX2R8RzGuaI8hUU2oXCVKWVypximQHQng0BufWdr231DIBPz2qPcpE5sIq8Y4EHyLHdgkooVDln8WU+C/Fh3fDQBhhKG92qpTuGHVSjWAbAj5ebAlGwn7KKfEvNPf8pgc4DbTw/XZP0x0KhdwMAFcOGgA8jGZk+/eWnEGTGG9K0cSn/iX44d6njBQNKtc9TpRLlNlbtU/dOK8AWtCLW4R2t1SzIspkcte9Tb5xGE0LhEjkWOaHApyAU65gc0iCVWjSnlqumCtPb8/oS7oDwLL8Ez1Jf4xW0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vTHNyIMLq29f+UU0+VpLl0ZumqRnFbh37NUpzjJCBPo=;
 b=nMMiWqfgQ1QzFx8a/MOMJvCg5FydcvHB7BIqPbxBNtVdv7Kh/ssVMr2TYuGv5UjVV35P902XhasRr28iURcYBijJKf+3TtQv1312FREyJ2JSH60q/VyGPXnCGH0fMJJon5Z7gHmHLjwb2s86opkDSGC4vtoClOhVAmPi+IyqJK7b9fpUx0QcZd70IW88XkKyWxusadu26kv2TJX3KKBghX1C/s2HOYTVftjOoVK+TaMYrsnIMOSrFm0UG3ZT8h0cKMqjRIV0A4sGRGaxTp8kxBx7jKSW5x5R8flBDfxkZUs0DsgLY/3ALtZV4rN+Jcg9sr2iVx5xg1LUAVlzoBUVdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vTHNyIMLq29f+UU0+VpLl0ZumqRnFbh37NUpzjJCBPo=;
 b=ba/hMHcIe2HSy4FS/k+1IYH2CIJ4XWOkN4V8jXCx560YPpd2fOKC7ds5hUkZSz+tNUcifhCFlUslNH8v3KwKnfVWpu6POvE99GH/Gn+L+tgm641DsyHjY5XEWNm6BzseJu7Z+X5lBP5Z6YvQbUiEFDZ5/Vo5m7IgSlhWC52S11o=
Received: from PH8P220CA0005.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:345::25)
 by LV2PR12MB5848.namprd12.prod.outlook.com (2603:10b6:408:173::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 07:15:09 +0000
Received: from SJ1PEPF000037B5.namprd05.prod.outlook.com
 (2603:10b6:510:345:cafe::96) by PH8P220CA0005.outlook.office365.com
 (2603:10b6:510:345::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:15:09 +0000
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
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:15:09 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:15:04 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>
Subject: [PATCH 46/46] drm/amd/ras: gate PMFW EEPROM and partition reset
 defaults
Date: Thu, 31 Dec 2026 15:11:22 +0800
Message-ID: <20261231071122.3105806-46-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B5:EE_|LV2PR12MB5848:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ff07de6-8b81-4f71-019f-08df670dcd9f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|82310400026|23010399003|36860700016|1800799024|11063799006|56012099006|3023799007|18002099003|22082099003|260925021911599003|261021123027099003|260925021311599003|260925022911599003|261021121427099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: cIrsKDvjhN1Sb7Bo0CuB0kkzhQDGPQSyui48omVyfF/dXl1KU0V57vQRVFeb7T9ci8xvGWB6tNO/GYopS5fQ6p8DBqG0O1nDkFBIC2YMb3g7v2nU2SNOi8iJm2h3Xu/HTamGFVwC5adxcHMZauJhIrKEX5vre5dtRl4IbN9VESxGh/iMqI62zV3Aq7ui9s9gj0fTRJixQ2d5wIb/ppeaKeB4bd2MZOCMlYnqSKk80nnFA9WHWy8XErPUKmRKNdVo+bwcBrQJ5bmVukB1NZ7H4dauLN5foMkhzvqXo8YDIOTnCF4oz/PPIZq4+Jvrv9S+o3EWS7wj79zCKl4gtJaM8oZ4ypYhHl6nnZkOF03/7nHWUZ2k6P+2yX0ideJg6AH0Jd5ol98Q/cemvRmxB/mgIFGaFBNVY1Q9XAnNWKZ/DpMVqYXBsIzfL0f9M6mLhY/VfCFYz2/pj14uwFqunOW0RPMp//4DeLRgAqvoFQmjljWuKIAaSFcieXFW1R90/6jkA2h+JsyAngc5kpGtJT0BW0VVR3itff8+nkWHwcMNWIPtF4jhUzItJVXgskAhZoQdVVT7H/HaNCRyLNJCtukQKb0It8FuXuxgI7hLQJvP5pimCG/654hS1tgCho8v5Q3e4rkhVA7qXfsw0FEdfeM9yMhpiMIBY/v31nXcQWcbfHHqDtqSqoGniH/dQCJSre4LAkKlbtAsxOBQa2RDoP4k4w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(82310400026)(23010399003)(36860700016)(1800799024)(11063799006)(56012099006)(3023799007)(18002099003)(22082099003)(260925021911599003)(261021123027099003)(260925021311599003)(260925022911599003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: y6FgqjNFW6rq5kZH3pj0VWBtlZgduLG4TkcB9YVBPZ5/iZs+SPsp6CHOXBfySBYIx+2PTfUAbBXQt0luHGIU2KoyiSo7Oag0t7mwZ6NMUeKD2sF+K8qiMosiv7YTTkpj4CcWGeyt+l1dgqfEfwBHoPJogREXST104kBYBCXumirHx5jE2pHf8yg3fp/sgGyKoA3Ilz7To02EuDslh2D+R1F4/b2Yveiiz3WNiZ+WXx06BMH/XV0XQ9fs3IwKyK9KEJw7TXtimtJgDRJx+QBPNl0DPn0OVpcQH13wrbgwIY8IJZ27cVS7V3mzEGvOkay9AENeMu+FTrMG7G2MBt/ZzcKfyOo70EVC2wH9fa9Fjl/4ciap44t+J+BZzZ+QXejnP1wlPFFA+mruf2Y6W6I+xZsy/BtlnsakZQ7DiSi28L4ugN5jjih8iby4AknC6Pnr
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:15:09.1189 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ff07de6-8b81-4f71-019f-08df670dcd9f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5848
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

Enable PMFW-managed RAS EEPROM on MP1 15.0.8 only when the running
PMFW meets the minimum supported version. Older PMFW falls back to the
debug option to preserve behavior on older IFWI.

Use partition reset by default for MP1 15.0.8 RAS recovery, while
preserving an explicit reset_method module parameter override.

The PMFW minimum is 2.125.21.103 (0x027d1567).

Signed-off-by: Xiang Liu <xiang.liu@amd.com>

Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c       |  4 +-
 .../drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c  |  1 +
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c  | 39 ++++++++++++++++++-
 3 files changed, 41 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
index ba8af1ca33f8..19059ad12f8b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
@@ -2776,7 +2776,9 @@ static void amdgpu_ras_debug_override_reset_flags(struct amdgpu_device *adev,
 		break;
 	}
 
-	if (adev->debug_ras_partition_reset)
+	if (adev->debug_ras_partition_reset ||
+	    (amdgpu_reset_method == -1 &&
+	     amdgpu_ip_version(adev, MP1_HWIP, 0) == IP_VERSION(15, 0, 8)))
 		reset_flags->flags = AMDGPU_RAS_GPU_RESET_MODE3_RESET;
 }
 
diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
index a4764567315e..c0f69b00433c 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
@@ -2525,6 +2525,7 @@ static int smu_v15_0_8_ras_send_msg(struct smu_context *smu, enum smu_message_ty
 	case SMU_MSG_GetBadPageIpid:
 	case SMU_MSG_EraseRasTable:
 	case SMU_MSG_GetRasPolicy:
+	case SMU_MSG_GetSmuVersion:
 		return smu_cmn_send_smc_msg_with_params(smu, msg,
 				params, num_params, read_args, num_read_args);
 	default:
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
index d8a3d36b80e7..e2a74e93ff99 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
@@ -23,6 +23,7 @@
  */
 #include "amdgpu.h"
 #include "amdgpu_reset.h"
+#include "amdgpu_smu.h"
 #include "amdgpu_xgmi.h"
 #include "ras_sys.h"
 #include "amdgpu_ras_mgr.h"
@@ -35,6 +36,8 @@
 #include "amdgpu_ras_bert.h"
 #include "amdgpu_ras_mce.h"
 
+#define SMU_15_0_8_PMFW_EEPROM_MIN_FW_VERSION	0x027d1567u /* 2.125.21.103 */
+
 #define MAX_AID_NUM_PER_SOCKET_GFX9     4
 #define MAX_XCD_NUM_PER_AID_GFX9        2
 
@@ -133,6 +136,10 @@ static int amdgpu_ras_mgr_init_eeprom_config(struct amdgpu_device *adev,
 		struct ras_core_config *config)
 {
 	struct ras_eeprom_config *eeprom_cfg = &config->eeprom_cfg;
+	u32 pmfw_version = 0;
+	bool pmfw_eeprom;
+	bool pmfw_version_valid = false;
+	int ret;
 
 	eeprom_cfg->eeprom_sys_fn = &amdgpu_ras_eeprom_i2c_sys_func;
 	/* get aca info from pmfw by default */
@@ -140,8 +147,36 @@ static int amdgpu_ras_mgr_init_eeprom_config(struct amdgpu_device *adev,
 
 	switch (config->mp1_ip_version) {
 	case IP_VERSION(15, 0, 8):
-		eeprom_cfg->fw_record_enabled = adev->debug_ras_pmfw_eeprom;
-		eeprom_cfg->aca_from_eeprom = adev->debug_ras_pmfw_eeprom;
+		pmfw_eeprom = adev->debug_ras_pmfw_eeprom;
+		if (!pmfw_eeprom && !amdgpu_sriov_vf(adev)) {
+			ret = amdgpu_smu_ras_send_msg(adev, SMU_MSG_GetSmuVersion,
+							NULL, 0, &pmfw_version, 1);
+			if (ret)
+				RAS_DEV_WARN(adev, "Failed to get PMFW version, ret:%d\n", ret);
+			else
+				pmfw_version_valid = true;
+		}
+
+		/*
+		 * The EEPROM is managed by PMFW by default only when PMFW is new
+		 * enough, otherwise fall back to the debug option so that new
+		 * drivers keep the old behavior on old IFWI.
+		 */
+		pmfw_eeprom = pmfw_eeprom ||
+			(pmfw_version_valid &&
+			 pmfw_version >= SMU_15_0_8_PMFW_EEPROM_MIN_FW_VERSION);
+		if (pmfw_version_valid)
+			RAS_DEV_INFO(adev,
+				"PMFW version: 0x%08x (%u.%u.%u.%u), PMFW-managed RAS EEPROM %s (min 0x%08x)\n",
+				pmfw_version,
+				(pmfw_version >> 24) & 0xff,
+				(pmfw_version >> 16) & 0xff,
+				(pmfw_version >> 8) & 0xff,
+				pmfw_version & 0xff,
+				pmfw_eeprom ? "supported" : "not supported",
+				SMU_15_0_8_PMFW_EEPROM_MIN_FW_VERSION);
+		eeprom_cfg->fw_record_enabled = pmfw_eeprom;
+		eeprom_cfg->aca_from_eeprom = pmfw_eeprom;
 		break;
 	case IP_VERSION(13, 0, 15):
 		/* The EEPROM is always managed by PMFW on this ASIC. */
-- 
2.43.0

