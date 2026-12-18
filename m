Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86D20606A32E
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 23:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=C8OBX84d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F1A2113B7A;
	Fri, 18 Dec 2026 23:24:00 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011060.outbound.protection.outlook.com
 [40.93.194.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 561FE113B70
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 23:23:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MNr20Vu2L6cBx4bxlxpLCljopDclZcUfno1lO8WPmUjsdHV2wuHjHy7/tWVZYNql/C+/9coPZtoafJpCJ1Lo1/lL0k4Gyhm68ROowkufAb0w5tgo4Hws+3hzKzXp/oK4Pt0+EGMnFIxRSSGG0c9N0oLFHvn7zWUbv8EgFSOu0Lu+rSTgnomlfAFCgxyc4GcvSBNQreWPHELAfG6ilBPIG8LnFUIanDsK4VuU4sLnENI+B097oteOlXzwwDT1cU08tIDTvlu+kUI/TH+bv2N1GNh9uGA4A4z/gmgeaEFwMDNRXlKIDcO/8SA6HAL31WI1N45fOOiukoGR/Y9FNBZ5qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dZZ79SVJrUw8GFN+nQSZ3A15OJoevLIrmnzIhK7Uxz0=;
 b=h0qwzEFWiE7I6kXEQx6Ygt8tFSE459dduY7/Sqzb+Gl1QItwnDgxnkREP6DQjBfBd6rlpk/dfs5Bk0ML7BEGqY8IJVwMdHuoVhDsBWBdLAynG1yM/rbEVcQcFQ7bPTR2Qw0fDydVPWERdekFxW9vZrO0WZ40zXIEDWNWrDkEHae5IkU4yp+Ud8oyfbH84KqfzldimgQVkf7p6caMjCCn4O7mTiscpNsSn7+eb6dUhGTbZZG43VSjWXqGd9bj2kXoX7DN1fEHK1nYGY9EmbvL3REeJSmrAMzwPte5vLGtOy/3gasGjAf7bkqtCNVzvlATYfMkDD6/EwK9FErYRJ2vCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dZZ79SVJrUw8GFN+nQSZ3A15OJoevLIrmnzIhK7Uxz0=;
 b=C8OBX84dX38qmFY47JAenPOfxJvtQtQgdWhGGb/7OlG4PfgENgA/jWQXrlwAGKtNiwIKS0kEhiUsxMXhEL0ei80mp7qG1M9WKyO8O32jqLoztpcMB9KXAUnAWAie2FfMtKWGP9lmzFfEjwRvpz2JH/LRrpI3u/5Jvgki1dJklxI=
Received: from CY8PR19CA0013.namprd19.prod.outlook.com (2603:10b6:930:44::10)
 by BL3PR12MB6379.namprd12.prod.outlook.com (2603:10b6:208:3b2::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 23:23:43 +0000
Received: from CY5PEPF00000E85.namprd05.prod.outlook.com
 (2603:10b6:930:44:cafe::50) by CY8PR19CA0013.outlook.office365.com
 (2603:10b6:930:44::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 23:23:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY5PEPF00000E85.mail.protection.outlook.com (10.167.247.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 23:23:42 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 17:23:40 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <Pratik.Vishwakarma@amd.com>, 
 <Lijo.Lazar@amd.com>
Subject: [PATCH v16 09/11] drm/amdgpu: wire NVE into IP discovery
Date: Fri, 18 Dec 2026 18:23:19 -0500
Message-ID: <20261218232321.120056-10-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261218232321.120056-1-ruijing.dong@amd.com>
References: <20261218232321.120056-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E85:EE_|BL3PR12MB6379:EE_
X-MS-Office365-Filtering-Correlation-Id: c4b3779d-8f40-4e78-586a-08df5d5df487
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|18002099003|22082099003|261022105027099003|10067099003|261102123227099003|261028144727099003|261021121427099003|261026121527099003|261009223027099003|261026140227099003|261022075727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: M6PM3ZxvREB2jVyRMoChykwmPhoKiFefxpAtbxPvbfKI1LFaWgTHqfi+Nir4P0lWQBcB/UKOBca8YlPciYGvrHLyarXMb+VZln5zRkkfDthOXNat3za6Zk/r9IV22AoBr9FcPi6ZYIgAAK09xAMcuXii3qvb3fCfQSqQhYOIWkuoi+8MVWYrSeXm245afRthcqJ3wIs/t15Q5o6jk9n8xn/AkVa772fnaZ+cTB09MY4mP2Ad1n7Zms6yAQ7KWts0/ddzg0EPvP82+aDqCTMMvENx+KJaQHWmV4Oe3zaJHv7VrG4aJ4cqGzp4UkHBVyez6/tHfoeLOjuum/HgKUrvKqD6DODrXQ/YhsMY3RYaDABYVJcZn7VQLBkpHg3Spz2HUvqzALaUSP8h/aVW+I1vVC4CyO8iIwdp9D25vhhJtrKGdJNqNkD+ADObXYE92H0IFjGW8LBExv97+j2CtN8vhCw/kWSPXK7xXecx0g5KppV+/FcLrYvfV6UhWXP4uR4hx8oWA+hSJpDndzsSc7K/S9kZD152h7KQYQnHcawfDYRybM8N+bh+pNWUlBQk1hLeQwmoslUQQtzMuatRFFThmOtP8ayEUFpunahftdcqHV7/EPGVd4fsLZerhLNjfNENb+I56gy9re5Syx+OXRESJYVilQiioiHB8D+8HIMN3htEWXsaMvuJzmgPgCl0cp+NdDhXlRr1nY7k8TQmHTtfBA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(18002099003)(22082099003)(261022105027099003)(10067099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026121527099003)(261009223027099003)(261026140227099003)(261022075727099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hmeqB+VRwEr+UPEZE1nhZF1wvRmSCi64JKml5ARr8w3fyzyDOdgm9Sf/8ULGGJbJbkCdtaSHioRM5mblPpBDm6cY9DBYVphbXPyXRBApRK8PHrT5ZfwAmNlsil0NXgxXD98EXsCBXggN062G2HSc51q0LKgfSXoyaTvj5y6DylO5PUwj8HPMoitKCzv/vsFh+RK1OUEtfpuzZOakUpJkcE2hPahYeQwi8kz3Na7YJc9Y2KRj3S0kNkt6TaxgX/bFtT70fwyUb0Nmt8/WI9ww7hOboazL3H2F7Gjrf7KhfWNZBDVgYlrXgCngVSmNhV+tQU/OMnj5F9aYaTtqm6jCOtF/3pvxjWCzcrHVxfqVUJsjWW710vyuS06xR7XghgGrRUrZCOQHTL399/kMo2ncUY7PcUQHKIeMkdYlstz0iE9//wf3LD8yMGmsvE76Bug6
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 23:23:42.4844 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c4b3779d-8f40-4e78-586a-08df5d5df487
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E85.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6379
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

