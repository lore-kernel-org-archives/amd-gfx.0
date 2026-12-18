Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF41B606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 01:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ovthoutX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4249A10F19B;
	Fri, 18 Dec 2026 01:22:55 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010071.outbound.protection.outlook.com [52.101.61.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2633310F19B
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 01:22:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aqKUXpBEUtAx+nqNZB92tWZUX1mIM4VrlVt/1RCZo1tiuHfkrtxzCN5+eMCgrbQMRZtadPEKYkJga4lQXxbJsQCNNnzlPV3qMARcwXnFDloJtJx4IhHlBHsbFCFCsE+40/iQif7cJZf7QSxq4T/d6j3hgm2jXKQxxs749tFd9V9Mvx4+x9o5nK4xzt1Srtd1KZYeYn95n2maPJo2hNSLbq+WuM9k8opZCsWZUm+bx85fLRGh+3gESaz0812NOIFEsRwAppUmQM2aCXbbBD+WBtDBiTMtsIiXm/njaj2JgpMjJurcejR1xsDAe0ZEEro3nlL0DDpIJ624bSk+0a+x+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DeewqHIYYOJZnzE8LkLr4I6QJ35Ij0FdMeciYkZIzmA=;
 b=TxXZu6d7S9yR0j9G6V+W7Hw3UkGsZk7CbYiXEFKfYHe1yrD1Bu/kFp6ISt4srqtrQqCPAMQUE7tg0JaEPuyMekA1ufv1M5zEoNmXrgBvOG9Jyh43vikxna4CgAo/9LbetbqTqFAERLEt1og404v0I2wHcHuW9CE6zpKLMj5OPBwzPR27dM6hXCdlbnHhChsqzKUaWvvrjz0/8Z1NxeLvApk1tJQIeKtTodRTpuAKHm//01z4UUw0nIr6luhnf13BuLKFoa6iprzKdi/3Ya0orR+I4tPxNXUsauy/0xcx4kV8hjdmm51sA5zFaKK3MgkTB/Ny0Ugsp1qsaiXOBNsNCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DeewqHIYYOJZnzE8LkLr4I6QJ35Ij0FdMeciYkZIzmA=;
 b=ovthoutXZUceR4p9MG+fred/311YmLpx1howhMZva51RflKyqxyfpwuuGCeqfEd0f6c0MovpGEzj+iCKfa+m3Jf1llgcDt/A0F20JfjoxxN+CE6Z9wNiariRNH/Gv+a2YATuo0RIMTpekrOrNQqX8MEitI0J4rx/M6NP9tsphHE=
Received: from CH0PR03CA0415.namprd03.prod.outlook.com (2603:10b6:610:11b::26)
 by MN7PR12MB148230.namprd12.prod.outlook.com (2603:10b6:208:630::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 01:22:45 +0000
Received: from CH01EPF000BE941.namprd02.prod.outlook.com
 (2603:10b6:610:11b:cafe::1) by CH0PR03CA0415.outlook.office365.com
 (2603:10b6:610:11b::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 01:22:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH01EPF000BE941.mail.protection.outlook.com (10.167.244.133) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 01:22:45 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 19:22:40 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <Pratik.Vishwakarma@amd.com>
Subject: [PATCH v14 08/10] drm/amdgpu: wire NVE into IP discovery
Date: Thu, 17 Dec 2026 20:21:56 -0500
Message-ID: <20261218012158.2695472-9-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261218012158.2695472-1-ruijing.dong@amd.com>
References: <20261218012158.2695472-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE941:EE_|MN7PR12MB148230:EE_
X-MS-Office365-Filtering-Correlation-Id: 02c5c0d3-e964-4254-2820-08df5ca56b62
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|23010399003|82310400026|376014|11063799006|56012099006|261026140227099003|22082099003|18002099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: PZ4Ol5cBApa0UN3N92P/ky9FOVJEKA6BahTn+pLcTqsuwsYmkUBCgU1hsSHyd9g0aqgO7FG7zysS1+uYgjfUzTCl5iqjma209Xx/onBdN3mELFVtux34f12BVGsC9u/tGokE52Foa3oJCpl5IXwfGOvl3AR/f8JzxULTAN5JZTGZ3SkfuMYcetU8c2MqTRW8uPejG2dts5LN6wBb0a904rehQ/UqXhM/NT0VEOQLTFSEKxaOhDXYsGQzI9OEAGJFU1HJpYGiQQY8aU6So6oFlEzBPGVphVKkKwipZjBs4iQQWnkoc8q1UOXspy3OhAusgY6zXziEgOAg9Sjwj9AfO5HzUfw0dQh1gIJXgGaVFOT+hok5cY8llNSX2/epqmsFAWWFroc1wTh1hllO9t5tACIFU9Bn29pw/agBxlUhAyeaz6IqNSH/cS5vvzSqnoEuwRrqwWMF/7IjJHUVOQkYIbRgW4x9Uf0inujmZEGDeaSBWzMY0sd8COJk/Mg04WLTXNF5RRX+532aHSbhwRSMO8dqRUBcC9fQfC+OjNGAmjx7T45vsTX7+Tlum6G+r0X0qXFEZBebuIlCHNSMo6cewlFO4p1g13SyuIuOurXMK9qODW7XCLVQ/n0C0Gq/gaLNGbZkSrvnjbw0i+67fbLxDi0TqhBeQtum9ZieeP6yYdktntRCp0//h9diwE2/2LQyyjsEE+cqqZ0nrJy3/lG62A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(376014)(11063799006)(56012099006)(261026140227099003)(22082099003)(18002099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: M5GA8d5ka9IX+J6ioKXfZcJe3LGkNkj76BjLhowj818wHD6P28rjsMbCTb8DiscE6ZNfhMprpx/DvnsETJ/pfn3SGX1VRs2GonKbM+wQ4+3npS3IqiiGHdNWYavbUq3Ys+NGZdTEKPzgHDIy3XCuQEUxfUORP/Ta9llIo2xWOFkHNzrhS98ZiIGpIMwrB0VvUfBSn6F/4KWhLgkEUNypfpxyLMafn0wSCNjGvHh1NBAfiBbmSyk8AwDmqqrKHf0MjBJPmL2pdkYq1XXhg2zyWk1ai9VyqdhDcFI4TLY6/B658lNi4CFN2UjUpZxjlWjYDmKH8q0Zy83N9uUrqYpguMa/9SSdWMnHEVao/T61QGbyg9x9MhJe1XDz2WnE5BRZyk3GerjrRLNTZm2cPnAkB2AmC8hvHDE52W3deXTooiFT7K8KozUXAv29qm/Khb+a
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 01:22:45.0290 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 02c5c0d3-e964-4254-2820-08df5ca56b62
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE941.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN7PR12MB148230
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

