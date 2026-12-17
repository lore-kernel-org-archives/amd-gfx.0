Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 157CF606A33B
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 03:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=g6mHwzP2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8DD4010E67B;
	Thu, 17 Dec 2026 03:52:26 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012004.outbound.protection.outlook.com
 [40.93.195.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9EDF010E789
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 03:52:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OBFoVKESIRBUTJkFyG8zfuI+S5P+RHbejQW0kbZHiBAsDRRTw7vqwcmqiKpS//quvWPv0GmyTW8e9S6hklhT0PE/JLIZkT6QI37KbvSDiF/FvQa+1f9eAq8NbnPXIL2q5pH91XUkPDX4751CPciqBmMhLcF7zhLup/IHXnZ4mEgp22rzwpMkjO5z8XAkUmxyM4Z2tXww+K3IT2Uo/sfHGSdhJcgxkXxebhDpKcEMGB5Q9tgDOBlnWCxG1O990U6iPyDhGl+4KSM5Ux0XOdZAWY0amJc3eUce6y8zYzpu3k35wRRwIJK5HKhPy9D+m00GX5y9WSGSxsoMF2PfVTTdTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DeewqHIYYOJZnzE8LkLr4I6QJ35Ij0FdMeciYkZIzmA=;
 b=TcnwoG87tW4Gg09KGJmtoygIJyxSFhN0UWVotdSSIyDKvUHLQILZhwinbpZ0V2Tuf++e5+8MwiYYqZEnke4Gy4GXP3yGLd/6OBKWpCpEBHux4zx/lEhP7XzTXyEZfJn1rGs7d8oe8kvtu+r/Gqarqyw1OvrZZvpglUjk+M1saACoAJKTJjnmw9dSgu+p9AJUTHIVYKa03dYXLdXeffXxIJPZIUdJ+5bp94h5HsOmZb1wmSX2P0SGuH60HzxQjA9H+wPd8WCvJ2m0jXB6bGNEyno8IVjVLVitvvW4RLa6FjfpOMzKJZDThDR+tHlmUGeuOr88tbkRma+RHiZ2Nn1LQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DeewqHIYYOJZnzE8LkLr4I6QJ35Ij0FdMeciYkZIzmA=;
 b=g6mHwzP2iGqxK+MpoQzyplGydJctCG5M1LsTDszuASHydo+L79aVQhVH64S6L1HxK7p4O8SAfbdOFko+LoQ4OhBsbwC133Ljdc7ggqTyyUUS0Jh8VeW7fgi8V/3dyctY72SUh2rRKrakQfj4TxODHSl9xBeP05rb0omTQIb+9m0=
Received: from CH0PR03CA0231.namprd03.prod.outlook.com (2603:10b6:610:e7::26)
 by CH1PR12MB9623.namprd12.prod.outlook.com (2603:10b6:610:2b3::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 03:52:06 +0000
Received: from BL2PEPF000352CA.namprd02.prod.outlook.com
 (2603:10b6:610:e7:cafe::3c) by CH0PR03CA0231.outlook.office365.com
 (2603:10b6:610:e7::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 17 Dec 2026 03:52:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BL2PEPF000352CA.mail.protection.outlook.com (10.167.249.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 03:52:06 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 21:52:00 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>
Subject: [PATCH v13 08/10] drm/amdgpu: wire NVE into IP discovery
Date: Wed, 16 Dec 2026 22:51:36 -0500
Message-ID: <20261217035138.1031171-9-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261217035138.1031171-1-ruijing.dong@amd.com>
References: <20261217035138.1031171-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352CA:EE_|CH1PR12MB9623:EE_
X-MS-Office365-Filtering-Correlation-Id: e47d8481-f9a7-4afa-8bdc-08df5bf11e4f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|56012099006|11063799006|22082099003|18002099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: heN/VVgBstRck7qG0Rr+7D0DLUQNRmb486vBQoIxQRwOfpqEzaKOt5DnO+NCv4GEwGltzbuGwwc61sf2p/Gl3MiXYkwXoXb3XcUsXLkjirjg4qGP05TPazmkqp48iGvOJ0fqZZR1yZCbA90RosYb47hzkF/yFKzd4Holy23ZOjrvaS7z6peAOP+0AdbuzJIMC4AYNwoSmyt7cTFpm4WSgs+QIy/cfsGaW/zTVDrGAkRML/5meYlZHtGgHYrwuquS2xRhw/JOWfRFL+/q519EXx3GbkPdoGsErtPj44KQbrZ/dDczuHQQDY81UUSGtr4h6zRdiBty5i/MlXHSMC+yq/gF/ZfZJJ4uwDpkes+cZTwCAvH3SbHXgp6U0FEqczyy4UC3V7uSv5lUzgfnkBchEFWvJu7uaLqySHvHygsN2dDYFHzhzMBEBlb3yWuBEDUow+CKxkcf/IoxHzBbVW4FkXnxh3Uub03BajUkkGHN4024nZIpGXbRvnyKFqr+LtmFB8Q0jnFsjdmSGZgylWQlvOtg26W20XW6cmXTbSxkJAp7BY/H1pOLiMMojRsG008jtO4UbRlJRQeyMQIO26F5V/kwALJUDvjvd6wOE1PbWtBS9vCkYxBcaRbGgtcHZfO5EgWXyZhqqn1+neJtPysS9gIRrSVlDmpa1wCpbDU5flcHer3XxU8sDYydk3YmdZr+AR2j0hOaS8UO0mjROZZMBw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(22082099003)(18002099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wf2uSEE4RAOEWLyNIci+33+dCHpTmC5XvX5zZ77duTM6vIAmlVvQeO8eZwNX1IFMtb3rTBihbb3ZMS6u0n/+yqcXXCwsv48WDNRVc5h20cK0/oI30qNbMm7KcgCsWG7e1ztcBX3XfIKUtrnaumvcX7DMKQSEhRevx/aZVIOnfo2k3P+OUwh7jdliF9QzXpk7K16ijraed8akIB3Nz26sEIDan1NeloVTH/PNL1qDDfjKywj8Ds8Hz4pZ1+cOX3cPPvyiYk3RTbvZi7wVQZW4GUCHfDyk6aTF58IdnHITFUzWtbjka4sX+CjPJRDshfZQO+jNuz9GjphnZfeK6epex4rwyVDD8eAJkn430gAvz/uDrg5ETLLqrpQ/P9pR91vJQ980HBMel0GA9nYNXDf/nLczZa0VVJTGNLRz3SvOFA/VqYhWM58nOb3B1u5ZTcNs
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 03:52:06.3235 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e47d8481-f9a7-4afa-8bdc-08df5bf11e4f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL2PEPF000352CA.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PR12MB9623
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Detect the NVE hardware id during IP discovery, count NVE instances,
and add the NVE v0.5 IP block for the detected IP version.

Reviewed-by: Benjamin Cheng <benjamin.cheng@amd.com>
Signed-off-by: David (Ming Qiang) Wu <David.Wu3@amd.com>
Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
---
v8:
- add Reviewed-by
- nve_v0_5.h now only declares the IP blocks: patch 6 moves the
  firmware interface definitions to nve_v0_5_fw_if.h (Ben)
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

