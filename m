Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B2E606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 18:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AQgAxUx8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1923810EE61;
	Wed, 16 Dec 2026 18:48:38 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010012.outbound.protection.outlook.com [52.101.85.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 95E4F10EE68
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 18:48:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rvl3S7P1Yre3lmAB1Lgnn9dZm7JjtppcDzCn3VemV6/SmfbpjdzFFj9AlIBWpc/fTs7eXTqlMsCSwJ/7tGt3IKIFZbw9lfGd5jTK0oAj+03tBbnHO9HqcoH7jnviXT2WBTafzDSGdf9CA2leKTAt0kD3hc8rQeeFP0Vigoc2hKWUFR0+Jkg7KSgwxX9uRbsMK2vs0iLY/uKpWnxFr/CNIMCC4A1Blbu2qWnyFpuiCFbLJewbSRHQUmYOkkAkfcb1YWJyASRuDNiJmA/EUxdaoDRy9+znRtNLtVk8v19UJJhRJewWKRgKj8Py/Pae4aC1HNTGOi75XXbovUREWhjvuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DeewqHIYYOJZnzE8LkLr4I6QJ35Ij0FdMeciYkZIzmA=;
 b=OpVSzCsuQ7jh6oxbLqRkuD0FVxEGfdlL5XgAkcmLRW23i82EgU60e/Y77wzlEuAbC4U+fjM53V9Rn2jNJgrxVsFIhabduEfwl8JDfunjGOTqa1Jkfa64++NO+S42iB7VB3dKnoRkeixPLCXl/QNrBe4kW420tbC1VtSHVpke/lx4E5lP3xwm0JHzTRV5mgHXttWUScRPfgYD0ATAUbcaprbscdHe4d5RDCIN1W0OQteut1+IEjVD5fABcN0lZjRM/OWZ1XcIhuWFSbQKaYZSiyUknOWScnLu0srfHxLA85yC5Dn7UeAEdzoLG6FuVy1qxVpURPgn8E7Inm/GEMBnrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DeewqHIYYOJZnzE8LkLr4I6QJ35Ij0FdMeciYkZIzmA=;
 b=AQgAxUx8yJVJ0BeYsv9xTNWUWLi/6fYbN0zZf8ebLpm5IqxeOoVorl909gyZrEsEgTQ5WvFfognZnCw4uE5kpotru5ms/U83JH1YutgCsvvuvdmLETKUCsOL5Cpv1Zls9q3CimmP4mSaujgXVnLT1VEoZ47VtuQZxPM6pYAQbvM=
Received: from PH8P221CA0010.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:2d8::14)
 by IA1PR12MB7686.namprd12.prod.outlook.com (2603:10b6:208:422::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 18:48:24 +0000
Received: from CY7PEPF000000EE.namprd04.prod.outlook.com
 (2603:10b6:510:2d8:cafe::15) by PH8P221CA0010.outlook.office365.com
 (2603:10b6:510:2d8::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 18:48:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY7PEPF000000EE.mail.protection.outlook.com (10.167.247.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 18:48:19 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 12:48:05 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>
Subject: [PATCH v11 7/9] drm/amdgpu: wire NVE into IP discovery
Date: Wed, 16 Dec 2026 13:46:41 -0500
Message-ID: <20261216184643.262366-8-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261216184643.262366-1-ruijing.dong@amd.com>
References: <20261216184643.262366-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000EE:EE_|IA1PR12MB7686:EE_
X-MS-Office365-Filtering-Correlation-Id: 3bcce71f-9d26-4882-3dc5-08df5ba52736
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|36860700016|376014|23010399003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261022075727099003|261026121527099003|261026140227099003|11063799006|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: re+wk5JoowpFTmeCcdBuQM26uonEPAEQKRlz2rpMlvsT6yVb0Rpjdvf0nxHqnND+3+S2KM52DuqXAho/82zF+IhJEeQ3tiaMbhDQNt8KzsCL+7304GqNbmCSMDDu9Etp2vfhdcY7dLjl+qNsD2NCEXHeaD4CDDyJIG3kYkDJGuGYa7GmzcKalXCsWo4vpHpaHgj3L/i2ogz5uDBp914uyW98R7mHBathaM4hMkA3pm+1zTRSNbFIRUJefe1b/snmsPy6eHAERDu9KrkHbzbvl3dyTYccujQfXOBEhBjU9xp85JrsLMhzUji54+88gWK5+qRj82mSyZjUY5uYNSmsZFt4GXIwkfQttSlHrNZMU8k2pSJxcHmCgYic16N/JkYnfZW9zY2/1Z3WLi8nXspc2PF6PduXvr1a1LrnS5WRb8b26yX5yM+9xhRIyv7DTCEl+FglklVvQt7yWQLpSTfojaT/lWvgHkWk1W1ae8+FCFo0rd8kgFdOqEzuZITogb29KG2v1MOJXTr/U6WBXQ1d1PWS9GVBP+Wy7ylNamNlBedS4MBUa78fqhcuyd861RqZCmuIckDdrKqpcKZgQSeRrGNrIVODcJ0uVSJuisllC7DRSFWhPJSglU2qYDdUK2rehu6AaWPcsYmnB/mWXcD3hxxwv4s9nawpEVOreHFERMesVDuLbyfCH6vLtTMVQ+6C42G2ZeKWtQCnmzGI6f2WnA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(36860700016)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261022075727099003)(261026121527099003)(261026140227099003)(11063799006)(261022105027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: TMNPPKMkl5ju1wy7f2r+cWFtB33Nz6KlknRh44HlhQYne1A7WLmJGAq3toRflunVkN9cwS3UiYOBUyP2nyCx/YviHiWjtjMjlktHeebFuSS2uf0X5GA0S9IvFx2ixSPZhW51jM1gx4XESPUhtO2vX1qd1gtviPiyclE/FejjN/nK/+aNNSpra2n+Sh5EgkJsXCaEmFEfMz3PfEMbmEKwq8TaFng7HgIC7zpyU1WwwKnzqaz0l+caQO3JSCI1luQw5Be9fuODlyOw9dgq9me3KSsFY2nkW+Az6RnjgElBsXEz25shY/nMbehwmTIPHpw36nkzH1J1FN7PKbl8QmTz5VsDxpQHBi19ngI88c8m5eISOzhqoZT6C7EVFzK7Yvt5dtyOQJ8M1AExFL269M4a2XegYI1ABtKG45zAR2aIkXNhOa+rCDKJvN+lulmH2tyq
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:48:19.4609 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3bcce71f-9d26-4882-3dc5-08df5ba52736
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY7PEPF000000EE.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7686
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

