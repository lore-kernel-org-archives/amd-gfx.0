Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93250606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 05:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nVJ53XsA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0471410F1DC;
	Fri, 18 Dec 2026 05:16:43 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010012.outbound.protection.outlook.com [52.101.56.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E6BF10F107
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 05:16:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BCaoUAhXLZjKpVPvcDuLvxIwP9rdwNH4a97OtoRGIH8rW4ayUVj7Vtgb9r6sVWDfHay8/u+qSn9myng2Ep8Ni0dUSnOzjHQlPM7WEJCZ1dgyPf0WQ/4DwE8glfd7+h46RIlCif87STwHmQtBpQsT0QQucL4nEHr9gwjwQNVauprWyOARF6HdwLOCstIck2pdDAjGhHLdqH5MRRxPP5/ms4ID99dLRmOn6FXQi1i9RkS4faIhrotrKorSRy3qVRBBCw9lGDI/X+QkM1t/NqZK9Tz83enQoWeevVkUVJRCH3ZGQhsHuzokTDtAx7LCVxSOvjBk0Po1s8W+BuqlPFJ9sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DeewqHIYYOJZnzE8LkLr4I6QJ35Ij0FdMeciYkZIzmA=;
 b=O15raEyt+bSS4BAXiy0+fy9rs8R2y1mAcYtZC9IbjzluYZ6NrYA9xc/CkG6bR1sMR4+VFHMiqkiUOXuI3vPHdSiR9TaGcHGSkIHlsS+5mdpSHyUapMwBhNV/pxthVnK0nsxDXnbPzs9GeFzqowKR9+Lhzoypz6S+3h0szaHS0/E3hsE+VL7AvvesTaCMJBXH9byTCAtXcFstshB5NKT98Ne4Fj0b1rUJHTz151ryiu6zZp7AiRBE2D2PIZww+uZwoZY0XD/2WFZbTU4Lpg1bdALUy6rBurK/pssLLRxSf3/eUUXIl7Ij5SjoIv/EFRArJgn5jpQbPb3uxKajAX0gNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DeewqHIYYOJZnzE8LkLr4I6QJ35Ij0FdMeciYkZIzmA=;
 b=nVJ53XsAllhpQg8H7wZE5jYWDoLmtblOjOrG0g7iMlGWAA+zLEktk9Fi/YKDIEBKq7Bgg3H1zckwkoPcOvXaK1kM3itkMYo3koqTRE2MrtJuiICDkeEX+4RxvkApMan0f5DuW+Tvj2UUqsjVeWkglD0Xh42raEITpFYXsJsfM8s=
Received: from BN9PR03CA0072.namprd03.prod.outlook.com (2603:10b6:408:fc::17)
 by DS3PR12MB637004.namprd12.prod.outlook.com (2603:10b6:8:43f::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 05:16:27 +0000
Received: from BN2PEPF0000A98D.namprd04.prod.outlook.com
 (2603:10b6:408:fc:cafe::73) by BN9PR03CA0072.outlook.office365.com
 (2603:10b6:408:fc::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 05:16:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN2PEPF0000A98D.mail.protection.outlook.com (10.167.248.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 05:16:27 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 23:16:25 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <Pratik.Vishwakarma@amd.com>, 
 <Lijo.Lazar@amd.com>
Subject: [PATCH v15 7/9] drm/amdgpu: wire NVE into IP discovery
Date: Fri, 18 Dec 2026 00:16:07 -0500
Message-ID: <20261218051609.2976483-8-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261218051609.2976483-1-ruijing.dong@amd.com>
References: <20261218051609.2976483-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A98D:EE_|DS3PR12MB637004:EE_
X-MS-Office365-Filtering-Correlation-Id: 1f6da71b-e635-4903-a1bc-08df5cc61183
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|18002099003|22082099003|261102123227099003|10067099003|261022075727099003|261026121527099003|261028144727099003|261021121427099003|261026140227099003|261022105027099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: N2jnha+i8zBTEpBWi60ok9gIWx9U6LTrqTe9a99K0BAeFjg+6ZryH+0w9lVwT4rcr7Rksx3fXVp8X/g9IS3NKJqnaCvoHOvZjIczwq22OT9lppOulTP9DC5z3j62/dACt5kR2L+O8HpXRXfbGJ06Zk2mMhlsqpKL3hcJdY6WRDWw2xDKV4WCX2irVJWl8E2rrTNjr4qb6EHUdVF10YIykx8q5PlacshSN6zLPKekRPOF74Hm7vAIepo/wy+t5zs3dDR1iPRArlRse9dZzL+mEmSaK2CMsZ+Ho/ejMc04fUqGxJ/OmoPbq3pZD1gncSlGzH5QwD+TtoixwOx8zgwI7orv+1tgsWcDPTyE0sDYvWWa7oXZtHB86Ui3mTw3NIn/gRBYbeet/An2e9OXtzOt0rYW/AWmcBRNzjdJzBpbBW42hmJud5YI7lIr52wm1zU6nDMf4v9nj9vSyWNOE7ed4XDsKBY+ZSBorz2RK7bmATMkJT+GoeW7tU+clCBRvNGEMec9WPDj1mfg2x8TO8V7ByemjCYu05R3ecaHR9iIWiRtxx7UHNBydBME3gK/AQXJ0E2MOUxo4DQ5gX5vfxsLCCqYp73ZQu2I91oRc8eJIj0lIlxBd1DiFzABAnBDy0DQ355KFHaZZFec4XJqlXd2rGHqvisjSSQgR04DcYlzQYKgczxq+GF8gqz6zKQE1aUDSsROp96n+LFjfryAODDT6Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261102123227099003)(10067099003)(261022075727099003)(261026121527099003)(261028144727099003)(261021121427099003)(261026140227099003)(261022105027099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Pq1N7uCAtlAyrB5mIqk/qlLjaSDmqu3NqmQAu256hKv6BP4tvoCMfyIY+FH2TvVmn31Csz6I7mFx4S93uRuvkoO3KRq4WSVsfROMeJCECajLL7DWHieowMlgNuojyFPsawkziDZW3bqMFObB2nlSMnIa8/CjzUwsAwd6fu8cwvkE1DU6ATXyshHcUi8nb3ldCo9A0FRUT8JcPYwsL2GxovALNffn9kMkuY5AJiTYZWa1Lwka2QorDLH6RdDyRF60BrwXdmqC+oSEqJs8mRt4ug66kUcep5absgZKC5kU2qLAbKZHUFxrnvNCMDZ/MH7PV9f6BxgXX/NO+24DsGd2HSkNE+BXCzPlTXQE3WI6rJxgjZ0HCpaXUzu0Hob5YUOH+cQilzhFZj9c2Chyje2Xs9Q0t+HvHxiIL/c5oYhV3Gw/eQP6Yrw1zlbn5ZSEcA3G
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 05:16:27.6578 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f6da71b-e635-4903-a1bc-08df5cc61183
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A98D.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR12MB637004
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

