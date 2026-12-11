Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB44606A327
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 13:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Zf5USpIX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D1E4F10F184;
	Sun, 13 Dec 2026 13:11:08 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013058.outbound.protection.outlook.com
 [40.93.196.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E84C510F15A
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 13:11:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wpChILfjvtExua6ef0/VjGnYLJrUvg23XcpS8YUHQwEzIaeabM1hC61qfFGPLMhEuPFYZhtGE0Os3tFjo3eaMgEkKyHqpMHiZeKzggMrjEQYNzKXTZ4sKr0pgQVAjdUJi+tCS/6eIv9sqJyb/sPAKMFDZeIwDkzeCaVm6fL82JCFvZTkCr/DtU30ghWe2lmZIXxfl09w2CEPZNo14QXRzU0JmoOPvlYFRqO0m8Qu7aiB4bNHj/f76rUOU1NWoFJR0EK2ipSXvERRrHA+9s5h+GGr4cRg3WoCyTs2gOU0nNG8UgUsL5pdSf57Sy0Mx6WE/djjv19myK2MhK3OhxJuew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SNARTQHuRWvSbl/WpxSbF3870iWnDqfcoJ0MyZRV5WQ=;
 b=smvA5ZBDrdiey/xdEGqQUd+uC+bAVrtL6Ls58vlRySMYW2skjVWljkY2l1mL3xKze3IsnnsLCCTO3MS26JhdCaqNR739QW5sLDUTneUks3/e1GrqAQrwwA9MFEafgx3W01cVMVWCMScjnEjklH3xGnFTGc+xpcWhz0tp/rTVhJywQlPwnBDftLFIF8xSTNdAQZhqFVculee3IjljksS/pa0abXxEggsMEPZGpzedqrk0Hytuepf5TGC5wfQw9l4ED+VVf4pzkl/zOr0H1db65XJhf8jEuD8Jw/2s8tflvWJtT+31eG4YwEN+XaPRgyJzxfrO4d4Qx0AcxNET+YOeoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SNARTQHuRWvSbl/WpxSbF3870iWnDqfcoJ0MyZRV5WQ=;
 b=Zf5USpIXN5RK2UFmlpnlg9e1aDcVwmi4BZAxQA2u0duX/LVQc+/2o6g5w8wh+bzLV8+5ItdxziCxc1z5Tf+xYXaHh0GC7A1cF2RAxByhec8p3Z6SAoF6nRONDTV3qHj0u6GwUvgDyY/KD6W2/aqgbnx9/3Vw7cR6PXG4JdFwcJw=
Received: from CH0PR04CA0113.namprd04.prod.outlook.com (2603:10b6:610:75::28)
 by DS0PR12MB7945.namprd12.prod.outlook.com (2603:10b6:8:153::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 13:10:57 +0000
Received: from CH3PEPF0002457A.namprd04.prod.outlook.com
 (2603:10b6:610:75:cafe::7c) by CH0PR04CA0113.outlook.office365.com
 (2603:10b6:610:75::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 13:10:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH3PEPF0002457A.mail.protection.outlook.com (10.167.252.20) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 13:10:57 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 12:32:12 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>
Subject: [PATCH v4 7/9] drm/amdgpu: wire NVE into IP discovery
Date: Fri, 11 Dec 2026 13:31:25 -0500
Message-ID: <20261211183129.3936196-8-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261211183129.3936196-1-ruijing.dong@amd.com>
References: <20261211183129.3936196-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PEPF0002457A:EE_|DS0PR12MB7945:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f2cbcd9-a953-4008-a8a2-08df591a86bf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261022105027099003|261022075727099003|261102123227099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: shXSQscr1MkO/yuitHGg3yVxcbwg/ehgW16moRigqVcKq96W85YKgaau0wgXNyfGa6neOopxJQmtTjke9PiV8fAqmep6XXwTqZ+CXqC1X/kboitqeXWBomrrt1fwqBUYf6FNHBuByTBwxO0vGXWekEcPGs2Db2XP3jx6RpMgKkRn+Uf2HB9r/6pWQ9v6jS+eFvcuK7y1nb7UxntAlukHdPHKAc+PL9AJiAnV5zJ8NPk+qmaRIWBozZ9Khlz6Lm7+g1j0Ox10a+v0GRyIAupJkkyKW+V8FtCijVCHb2ECj0wY9lskJvrwqFptW5m2KBnxmQzq644zTBKMuIKdMWO5UqAOIHYxL6HddZ7m8xKpRLPvUbu3Jp1niQmOfHs8yiSAzNNF4PCGNgml3tUKRLIceIdEZRMx7ibYaK9g8+nUv5HmzAKR0v8RnK/NwukzzfWH7PC/vey3zodvRT7b8g2S8EKEZBbQZfoLkKObG3WD+frdKoGNBEZS5M8pXLNPu5JJXBFGsKWNWYO5WkqDQIkxiFHnaTWDJdLN3JlTn8kc5MMGMKTTf/+2oFwjTBpOdaTRNrS8rtmV7Y3+6KZxd6OW0w+pKIeabJdH+BqQjrVNi30GsT8jIbrNyjYSaSAOB37LSUKdwUkNUSmMuwrXb+7iW0eAyS27G4W0NFPQlHZ5b6vjw6z/hQtDrkdi8o8cutmOkRhVT51XWGclALK4bwbN5g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261022075727099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: L+XmR6Qex74VxgZjSLOtrFzsUipmLMAzCDib04OmoGi4XQljiq+r+5x5nCEkQLviL6bDcGNPo4dh8k4hlwG6yvnvixgYJaaWnbHct4Fy3HmSrS7gsx0MPlyiQXwWhL/18PAv6e5BophKb/o19bk+55vpAO28tdvWb7S5Yz138MplA24CBle0wlm05xbK8oWTPS8ZcSjulsak/VmaAY7dWrHUfql7El/867AekvRtd/jqBwiy/RT6wb303uAISJ5idyG6nOSyl6GnL0wWC1TNY+FNehjdfbmjnF5BmdhPmqedThxwX4AJ+CRi4w7586FKUMVum0RCeQCfbS3B6bfg/WFpZMXBCglgLGtBGJIf/ev7oBmFSZTQUU/Pg1czIs9CFnX9kXtDtAzZwdMjfU+hf5WJ8ivp2sJXukiiRHV4KxkQg5/SDDRDo2dOumP/yfmR
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:10:57.4101 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f2cbcd9-a953-4008-a8a2-08df591a86bf
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH3PEPF0002457A.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7945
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

