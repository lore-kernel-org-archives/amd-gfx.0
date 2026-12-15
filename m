Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E57606A33F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 16:35:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WsbJy2WD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C90CB1120BE;
	Tue, 15 Dec 2026 16:35:40 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012060.outbound.protection.outlook.com [52.101.48.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4DAF710ED6B
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 16:35:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aW6vAwFWVwpOHeKx579Kvin2dZQkfOmEfUOtGJ4zc5ZgtbwgMFXxK1sxBcnHhKmL2PI6JHAXDZMueDdR/pwQw2AB0s7oXlBUIIHMPv09ibKcnaeGZpNTjcKEudMtUpvwsLnxx4tI4/I2NRkfzhv+KtXoTvY9UA4ySFgHz2tawzDzcHyaEkusqW4eR/YWU8h5vv72UamxMwH8Um4eLKNq7H+ZvwC8+wI6lZgptjanpfz2r/xRSi/4IhH6rm9VP6XI4iniKYX6lg/5aubTuFDfHVHSzyFj0iNZsNxP1Tf6ewZ2YxIMbFqnBauQXfTgD3uuCoKkptz+TLXylS0b7w5iHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SNARTQHuRWvSbl/WpxSbF3870iWnDqfcoJ0MyZRV5WQ=;
 b=VNjLD/kSoBi4DKFo3/1zV3ad2i/swHaIMhEOXmj2Z+O2n1/y6h037N8/ZeOVnvHYGVgKf07KJprPabH+dPtJbr+O/2PtuD1+LmK7eyZUijaTwNYt7tpQkfknHf+L+i0IeGx1pESI8IqB9FYAi7G4Aa6OwDQnAddncWuFrNtLadxEb0XYbZHvd7jBT0Bhe63HfeusMxKTxbjp8LrDeuJPSanb//mFFALwcDhVh5hfLzvJ8fImGdlYU3o0e1aul0jLb1xgKZqMgfzfaIBL7cSc/k1Q89FezCh0mIWrjEnz43ajRmKoR7dVJZnfsUVDhkFZ4l9PhKzGjaeWh52XvwAcuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SNARTQHuRWvSbl/WpxSbF3870iWnDqfcoJ0MyZRV5WQ=;
 b=WsbJy2WDtHdwy+LM2KFilUKC+eGtPRTHzsMZDIa1GIBkyFqNs9V6nLAmMxhJ8rpXtjpkwMeprMbO5JbFonTI5LMOJaqvKeqKtNCXp2homFgNfJynYfy5XoMSNjKVlxvbJ03qh9g2jQB0QDT2eTuOkaJ+00JczZtgTYR41Yvjh4g=
Received: from PH3PEPF000040AE.namprd05.prod.outlook.com (2603:10b6:518:1::59)
 by SA0PR12MB4367.namprd12.prod.outlook.com (2603:10b6:806:94::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 16:35:22 +0000
Received: from CY4PEPF000392DA.namprd03.prod.outlook.com
 (2a01:111:f403:c936::2) by PH3PEPF000040AE.outlook.office365.com
 (2603:1036:903:49::3) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Tue, 15
 Dec 2026 16:35:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY4PEPF000392DA.mail.protection.outlook.com (10.167.247.120) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 16:35:21 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 10:35:20 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>
Subject: [PATCH v7 7/9] drm/amdgpu: wire NVE into IP discovery
Date: Tue, 15 Dec 2026 11:34:55 -0500
Message-ID: <20261215163457.2543856-8-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261215163457.2543856-1-ruijing.dong@amd.com>
References: <20261215163457.2543856-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY4PEPF000392DA:EE_|SA0PR12MB4367:EE_
X-MS-Office365-Filtering-Correlation-Id: 1c338021-b553-4a18-40ec-08df5ac969b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|22082099003|18002099003|10067099003|261022105027099003|261026121527099003|261102123227099003|261021121427099003|261009223027099003|261026140227099003|261022075727099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: Wi2cxbY1z6kQVLkUCaBuvxPmSIfbRz00cVyXaSdv0NRmr6Nx38NHzLi3auzki7e0hQV1BmAWJsRFWifHgyV8bgBSEQ4FTQfqgyGkTXPKK7mGFYdmUQXe/49eTGN+lDTlrqirIcdaa+wsVjwy7M64UfZz4sBtD72TPi0P60B+Qt42M/m2YqpaUdpgyQP0NZtSzB6B6T5bydLHN+9yzIhi88RT2rbDA7Mno8jc+G4CuHYFzDqKNfGYCR1HmAAFZHKNgInXOhEmhrFtq7QsXxtF77CgNWzhx+XkpG3su06mqEka+7hL0PWJXK4hf4V4gFs3S4urOWnP/fZwM70/4vmu7lth89rVFRYNN5dnxi2xRqjUPyDAvVZyqYfbpCUQPv8L0Y/Wx3f0im7lzf+kBE7CF+NdGGmWOfA5NTDG94Qm3hogXb/oxxn8hg235OLWutZF33tjmGYBULlW3Pa+MnvbpfTu3kBGBNdT93Ds4vOyvkty6r+c3u/+iazZyLywKg9OpOlTJr/+8T7UEaL4T3npvf04h+JbtysHNQRj+0GaWVOKE6f0FYbR97yyVO4U7KK0EGQwfNKyaN8q+FDDfnee0Bp5bb4vgqlmzy5gfnMz5FUps0GlurmEkH5oVkde/A8+kDxcpcdpqgjTzWlFyr/drRBzIDp2tSBJBh205lkqASxdnzMIFV0wB6xZAWJHxNk75dW1R2CYNq8d/GNLo2kKWg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261026121527099003)(261102123227099003)(261021121427099003)(261009223027099003)(261026140227099003)(261022075727099003)(261028144727099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XtYB4cuIQpzVOaZsw2HDtPAVrNGLYwwNclIzmSpWstylafw2Xkg8av9ge1EEpA3QHGahWVcJgneFDY0d4w8ac1+eAiNSsP/tilH4kYjVP7mHdG1bSsgqKg4P96Yrd+rQrsZCPkyy2syY7TVpJ6ziueSe3DTLZDA9CjXLX6VhrZjI0rn+tyCAn1mVBTFGBxNJEGbtD/gdqeTZahzYXVIExYw0Oz/V3M69+j2hjY3GQbCNPbJE8WJsFOI3Fj0WhYYcT8fFui1Nfd6cYg2b5xTq9+CZoFP3oREha/Vwb4W5GW6Cf2riGwdRwDbikqfliOzyNO4ipFP9FWAMqokRLpt+t4aS/ihv+TD1U8w4Wkj7wxQ1eyy2G4s/Z/qO61tXnoTgRTrULTbLMCkTpit1/IYE2jWOrQ/KiIbUdJThAB6WWEpyal3NkYk1REs/VbDbkXNP
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:35:21.7675 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c338021-b553-4a18-40ec-08df5ac969b9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY4PEPF000392DA.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4367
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Detect the NVE hardware id during IP discovery, count NVE instances,
and add the NVE v0.5 IP block for the detected IP version.

Signed-off-by: David (Ming Qiang) Wu <David.Wu3@amd.com>
Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
---
v2:
- drop the instance mask; no instance on an unknown version

 drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
index fa734ace703b..9972806aed85 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
@@ -132,6 +132,7 @@
 #include "jpeg_v5_0_1.h"
 #include "jpeg_v5_0_2.h"
 #include "jpeg_v5_3_0.h"
+#include "nve_v0_5.h"
 
 #include "amdgpu_ras_mgr.h"
 
@@ -264,6 +265,7 @@ static const char *hw_id_names[HW_ID_MAX] = {
 	[UMSCH_HWID]		= "UMSCH",
 	[ATU_HWID]		= "ATU",
 	[AIGC_HWID]		= "AIGC",
+	[NVE_HWID]		= "NVE",
 };
 
 static int hw_id_map[MAX_HWIP] = {
@@ -297,6 +299,7 @@ static int hw_id_map[MAX_HWIP] = {
 	[UMSCH_HWIP]	= UMSCH_HWID,
 	[ISP_HWIP]	= ISP_HWID,
 	[ATU_HWIP]	= ATU_HWID,
+	[NVE_HWIP]	= NVE_HWID,
 };
 
 static u32 amdgpu_discovery_get_config_memsize(struct amdgpu_device *adev)
@@ -1958,6 +1961,17 @@ static int amdgpu_discovery_reg_base_init(struct amdgpu_device *adev)
 						AMDGPU_MAX_LSDMA_INSTANCES);
 			}
 
+			if (le16_to_cpu(ip->hw_id) == NVE_HWID) {
+				if (adev->nve.num_inst <
+				    AMDGPU_MAX_NVE_INSTANCES) {
+					adev->nve.num_inst++;
+				} else {
+					dev_err(adev->dev, "Too many NVE instances: %d vs %d\n",
+						adev->nve.num_inst + 1,
+						AMDGPU_MAX_NVE_INSTANCES);
+				}
+			}
+
 			if (le16_to_cpu(ip->hw_id) == SDMA0_HWID ||
 			    le16_to_cpu(ip->hw_id) == SDMA1_HWID ||
 			    le16_to_cpu(ip->hw_id) == SDMA2_HWID ||
@@ -3486,6 +3500,30 @@ static int amdgpu_discovery_set_ualink_ip_blocks(struct amdgpu_device *adev)
 	return 0;
 }
 
+static int amdgpu_discovery_set_nve_ip_blocks(struct amdgpu_device *adev)
+{
+	u32 ver = amdgpu_ip_version(adev, NVE_HWIP, 0);
+
+	switch (ver) {
+	case IP_VERSION(0, 5, 0):
+		amdgpu_device_ip_block_add(adev, &nve_v0_5_0_ip_block);
+		break;
+	case IP_VERSION(0, 5, 1):
+		amdgpu_device_ip_block_add(adev, &nve_v0_5_1_ip_block);
+		break;
+	case 0:
+		/* NVE not present on this ASIC */
+		break;
+	default:
+		dev_warn(adev->dev,
+			 "unknown nve ip version 0x%x, skipping\n", ver);
+		adev->nve.num_inst = 0;
+		break;
+	}
+
+	return 0;
+}
+
 int amdgpu_discovery_set_ip_blocks(struct amdgpu_device *adev)
 {
 	int r;
@@ -4162,6 +4200,11 @@ int amdgpu_discovery_set_ip_blocks(struct amdgpu_device *adev)
 	r = amdgpu_discovery_set_ualink_ip_blocks(adev);
 	if (r)
 		return r;
+
+	r = amdgpu_discovery_set_nve_ip_blocks(adev);
+	if (r)
+		return r;
+
 	return 0;
 }
 
-- 
2.55.0.193.g27ea71069a

