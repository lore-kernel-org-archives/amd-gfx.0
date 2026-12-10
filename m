Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6CD3606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 19:22:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sKY8rEsC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5010310E185;
	Thu, 10 Dec 2026 19:22:35 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012053.outbound.protection.outlook.com [52.101.43.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 62D8B10E185
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 19:22:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WV0rGEC5AqdDS2ZpXOrlQe470K5iqBmhb0BBE/7UiTwKzTQ5apJvefjKwEm+dVV/Ha8WVkfE6Nj0SerR3qQIAiPTz7aQvCHHRcWdc1qwlumC7h5yWFXOqJyP53iLRdcnSxa0aN29Npsa3smI3SIMoPVjRTmN7JKCwnSafujbs0/ilcAis9fkdutSr74IyLDJ+Lzs62ZXamiAtihH1xrdnWbE7FUuuuoZ1iRAh7zgZpAbf/L+4Q33zU6DxspPpPrzwZ9bnBfWIrsHDK8cRfojULHACt7TX2ulofMGPiL0QTSGHmgAw+HkuLPCT8qJzUPGDkf0Nn/GUYMtNYYb4BmA6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SNARTQHuRWvSbl/WpxSbF3870iWnDqfcoJ0MyZRV5WQ=;
 b=EDScjxScSNHHVbkTKXjzvnSwqb4qrfb5pC7Gv9m74PoKZGviYJc+4MaxarQo6tl5Dqb8Cx8/D5SM47w8CFVXgnQM4wUjPHo5gimxxQvjzAHfm1dj+gOcfWCOV8ditQ6V+5YRAVt8PH+cQgvryCYJcCCrXhjqALWAZTfAgcXovPjIc8PXG73s6jo9cr6xrnVl5C4ocq79XX5gPcnBngN6lA0D2BPt7NJnY80rrCc2HlRDQNqAPwCNSy9B9tt703TlxnF4t7Ufw7mmGdAw5u8eUTwtc+jW4xDmRXsPrk06A5sQa/jX0rrYC2SEqCm98nd/GzGKuAlYhhdfyR/z7slxjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SNARTQHuRWvSbl/WpxSbF3870iWnDqfcoJ0MyZRV5WQ=;
 b=sKY8rEsCZC+BTgW5iyuzZ8GwTkv3rkhlFtZ5KIVv05v1rJ7QyTWj3K1fNjLJv3OZSUVPjXy5XheyD6mY8xEouijAfUjzy6ukyHIc/2yIBm8it9MeBj8VpmEF34If4cUHQj9PlUSRfROQyNwgU2xg6YRIRATkSUAZTRbamLG7nLE=
Received: from BN9PR03CA0919.namprd03.prod.outlook.com (2603:10b6:408:107::24)
 by DS3PR12MB999239.namprd12.prod.outlook.com (2603:10b6:8:38c::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 19:22:23 +0000
Received: from BN2PEPF0000A804.namprd02.prod.outlook.com
 (2603:10b6:408:107:cafe::80) by BN9PR03CA0919.outlook.office365.com
 (2603:10b6:408:107::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 19:22:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN2PEPF0000A804.mail.protection.outlook.com (10.167.245.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 19:22:22 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 13:22:17 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>
Subject: [PATCH v3 7/9] drm/amdgpu: wire NVE into IP discovery
Date: Thu, 10 Dec 2026 14:21:52 -0500
Message-ID: <20261210192156.2354487-8-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261210192156.2354487-1-ruijing.dong@amd.com>
References: <20261210192156.2354487-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A804:EE_|DS3PR12MB999239:EE_
X-MS-Office365-Filtering-Correlation-Id: 839a1b80-6bec-4f73-fd45-08df56f2eabb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261026121527099003|261021121427099003|261028144727099003|261102123227099003|261022105027099003|261026140227099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: HDYgIACWT3Olvlqe1tLBy13kXYNAUpF3cHaCFo+BpZxYI4uNfTTHIf55NPFNETtAKDs/ZLVGBRG/PSFEB/NfwIftdlDyjJr4pg6SnJZhZ/wMgBzVNuTw7uKMaa4scFDBUNmc+6gDtU5OWmBNcnwluGX3dN9pkOuWjxIfjbPWLevU87NrzcSxTpJabzIRWPO83Wek1zcW+ASeuAlDZA/inA2YF/YJB7ndpgE46sP19ReIsNJjsuZRGImsyxoLV+2bFTsGRXpa0i8dtTSpsirxPiVeBUFQsAVfJdLrX76aPF2qn/R6jpg0KuERbab8UEdvM6zdXrnk6HjoTS4Cx64b//iLLjo975WeobgXHCXujg1+Ou7JI4n9VIHiQfMsKzWCcZW7vXlXgokwvdllsbmSazjei1rXtE8nVjyif7o6YVJ60yLeajdKLhcv67RRjffTYILNC0rlmAq+CAz9vdNokO5U2MyhFJYZ0t1Fiw2JmfipuNdjPpywh1Y1LD6cchYlz7YRZ/ckJ/Fg5JEusI22FdA/flynG91qjmmSTBN9pbTpUo3dqGbpiVfJJAB7S4srie54ucP5peI4sAtQOOySfZtaHYIZESPnTdny30hYJ3Yzk3vziq80jM7lslW4vF3aZpHqW0dKmDNHEs1PboBXJAAFlubbJlikPNF4CDz3osZ4nKaSmHCZLCV8Y4aVZp92IANaBNzF3anQwLVLEJoNFg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261026121527099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 8GWOhE4DvpRkL3eaNBgVqCCn1oDMli0z7akULO8whoQ6EmufXN4nWouvPsz4rgFDT8sraor6AvG8KyRzq0D5xLyM+GgD2dDYntB/6mGxYqDmg53Nr2p+7XBbFu4WRRF0DiQs0q3j9J0TQXRUmK3+dvhan+JH+gc8Nkgbc3Au1I2B9oPo4BcTOFe7gndANVXJP8quBLE80Qsnp0Ft95ULMtDRDsz8vkPhwr24bVIL74o1vGYA2dpcrS9GwoUXsxRuy/CPMOurbhguxEJlvixEj9ldpwyA1LYxtjffhChf2QbDFjrGMK27UQ1rLKL5aYSHiF8PlzPLlCmRTIjKx5km3+jfNoPQA8cYDpAfHsZPFQCT+OvaKZjr9bwPvZp6UNKCj8JOjxt0QgFRGeU90HXU3aiYBk7r5y+M+JGVHb1U4mnIDnnTN7gKjooExFilTi1Q
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:22:22.9742 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 839a1b80-6bec-4f73-fd45-08df56f2eabb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A804.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR12MB999239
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

