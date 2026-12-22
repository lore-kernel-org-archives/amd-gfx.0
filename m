Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF82606A334
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 17:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3zwu+Ehy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7667110ECCA;
	Tue, 22 Dec 2026 17:34:34 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013009.outbound.protection.outlook.com
 [40.93.196.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B494B10FBBD
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 17:34:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h8dNgxGXeGE9zK150jcQeNh9wwqEvYRErZMQYPI6dAIZ1z3anlTQRh09bkwTDYeu3Ks5LEnNETWHlUWlY1lhfv/M5JIr/89nkdF7paEO+0QSB/hq29MWZH3QzqN/xl+tf83FMN/ZpGbE8APM/vNDfxBNgl5kYpadGbyVDCf9Eu6VVpb2E7LojpKhrW6cKXAp9MATUOPLsBHBzNF8nY3Z+vrgHwtH/Y2ZMJ2QwK/NXC4KCfdyTjdKbFXdAmmHr9u9BOWSCqYdCO9sNTQQ3k2HwFur3PR+fYzekhXMuWyKvnFQKA0yJpHvWyhHDc8jTxkWubtvBuxgW660D1D6oz14ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dZZ79SVJrUw8GFN+nQSZ3A15OJoevLIrmnzIhK7Uxz0=;
 b=c/rAQYRqPXliOsUc3k1IxgBFpoTCAXuT48YrTHT6ztFAo1rMNLz23enALg0Ty96QXetvDJNsCjp3LLSj7lg+5DVRmC928DQNNABklE38cdpVC6B966VFrYoFChlNfR0licNUd10QGqMNfba6FZO2WdWD+QI3UZx6246hPOHGdXvT1tBX7wL7ND4/CuAJwezbiikJTTMIeKCmbmFEHV9D9CVdINDBnWxsZkRhfTabg1xN46Dqxud8PbQGbcVtZa3q6bmenWwbUBOKszJQDqd1prbUk/j3/xKXR+1ygawwIN3B1GMbWsqZ41ARt9IUeMpn0JEjtBLEJTJR49r5TsM0Qw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dZZ79SVJrUw8GFN+nQSZ3A15OJoevLIrmnzIhK7Uxz0=;
 b=3zwu+EhyxfPPjTbKO4lSLVI8ZmRJ1yGbCFAjk4WGBWBKssEhHNS81v1DSDH5ViwgOPMPCMFkf6dbB/8AWkJTIPzQPfBB/zXmy0wNFCadpwEu3Gcp+V/aKJ0s9HaWwccdLsVjIFxLSKP9Nc/Oq3ennK0osLwsGIXoVUW2Pe5/S2k=
Received: from PH0PR07CA0112.namprd07.prod.outlook.com (2603:10b6:510:4::27)
 by DSWPR12MB999175.namprd12.prod.outlook.com (2603:10b6:8:36f::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Tue, 22 Dec
 2026 17:34:23 +0000
Received: from BY1PEPF000264B5.namprd02.prod.outlook.com
 (2603:10b6:510:4:cafe::44) by PH0PR07CA0112.outlook.office365.com
 (2603:10b6:510:4::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 17:34:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BY1PEPF000264B5.mail.protection.outlook.com (10.167.242.122) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 17:34:22 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 11:34:21 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <Pratik.Vishwakarma@amd.com>, 
 <Lijo.Lazar@amd.com>
Subject: [PATCH v17 09/11] drm/amdgpu: wire NVE into IP discovery
Date: Tue, 22 Dec 2026 12:33:34 -0500
Message-ID: <20261222173336.1586822-10-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261222173336.1586822-1-ruijing.dong@amd.com>
References: <20261222173336.1586822-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF000264B5:EE_|DSWPR12MB999175:EE_
X-MS-Office365-Filtering-Correlation-Id: d857b056-b7f4-477e-d744-08df6051d123
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|82310400026|1800799024|36860700016|56012099006|11063799006|261026140227099003|261022075727099003|261026121527099003|261021121427099003|261022105027099003|261028144727099003|22082099003|18002099003|261102123227099003|10067099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: Fp/I8Xe9t6uZ2tKGbXOwF7EYtB8rJaTxDcwAAKs7/bHIKKAExdwwvekj/SDyLbnIDqu8/lC/G3OJyQrFY9MOF4fKnTfUkhossFH1IjyKdnj3JqhiaBrU0HbEUkFFQjyYIVMECoR7tBNAAxOn3ST0pcN4fwWaw6NSAimwA6LjaeKc+ZykqmsHY/A+QNsL7qufK2rruvou/cgYJjTv1F9+aN0c815w9dEIzHHta29Q7Ge59RzXL90iNddgPtnQ0ul7OvQI05wDmxZ+0NRlq7OGC6VXG7kxr6jXL6LbiCh5CJWAzFooXfHl0DFNflp7FZcU9jQS5ih0DXAOuLL0/8+0Sx34lBHxr9ddVj2c9yq2WzIG6xhYufAvuX787HiMQF9TJ2OfFyvpmXkTNZEN03FZVI+KCtVarYFVfCWL7a+jr65sYu37DNPBMTi5h7LfraUCxiBRwga8QPp39RjBAnEEIfjF+D2Bt559qNA2PMhtvXGLPwc+89U9fZS5WIy169nsw0UNvosIv6SXYElCfM8VKr49LvQOSaSgwvdd5SdBc7FVLc3cwVRLPFtUz36kgEj8oldBN6Bs75pQG2Lh/5c9cuRzJSwZusI7eOHqWbZsqXGjyhE7zg5TPIXTeOXXCePpYwLKtnwF2VSgTPyyTSFsDWPTQMajOjFgfIuFIDbYADN+rNU8fFWAgBrE0OuAxASSXJpdIE2M7Mta1XwAOnXBaA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(82310400026)(1800799024)(36860700016)(56012099006)(11063799006)(261026140227099003)(261022075727099003)(261026121527099003)(261021121427099003)(261022105027099003)(261028144727099003)(22082099003)(18002099003)(261102123227099003)(10067099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: fzf97q1xVAiucEg+mLS+SRz2KhpWj1C+4EtlMRFLOpk+PCKFQRDwifzm9SPSyiFJYIlVvxa2q7BykKIFTEmlmfKwGgzFWqRS0LQT6V93sIBy3wBGI5dWLYZVir1VZEeCDeWCs1dgR2pGbNtaurEWhzjTJvb2hExLgwYLDfgKVfFtwtwf6KnqpWXMaZgMC1Z78dLCb4mqc9v695b5ioqC6YDvBgfJTHdFz6vNONEkaP7Wx4SQ8sL+7+vO/1ZXuYm/FipCq03uQkwJyp2/gYwlfxTMk9yUUEtW/aA2qfKH3DP3CIw4BPNqreN19THraodML2oe0EJi5EHqXMFqFGpUo14wZAAM2Lontg9MMcFdYJTGaf/Zi6Iedjyy0rDT1JWxKHiUVW8HMkZFbhyTf7s2RlztZFkYsYQFBaB3dUYD+ZKHcGEHew0Yi7vPjSGuWwky
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 17:34:22.6018 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d857b056-b7f4-477e-d744-08df6051d123
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF000264B5.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR12MB999175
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 163ccecfdc14..b16592d87805 100644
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
@@ -1975,6 +1978,17 @@ static int amdgpu_discovery_reg_base_init(struct amdgpu_device *adev)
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
@@ -3503,6 +3517,30 @@ static int amdgpu_discovery_set_ualink_ip_blocks(struct amdgpu_device *adev)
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
@@ -4179,6 +4217,11 @@ int amdgpu_discovery_set_ip_blocks(struct amdgpu_device *adev)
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

