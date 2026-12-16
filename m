Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F159606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 00:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=k7FjIUcO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D25CD1123F8;
	Wed, 16 Dec 2026 00:22:46 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010029.outbound.protection.outlook.com [52.101.56.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AFB5510E31B
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 00:22:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=thAyC080arzGCs5S1bbzHi16ucE/klOToubAI3mwRkLZv8BMr6x8faKkdLZ067kVyIsJE+bsid16BffvzL6iJnQ2DmAYBW1K73u0kUU8OPKE3P3J5opEeS0Sgws2jn07AJfQy72o7K7EsDCU39wC3CCGO83Gbs3JnhtgvuITOnTMvthIscsNTsS3vOYRMbszFtC1kTiz/0rG1Dc/5GXs9izyNtrLXLeu1Mm0o0v1O5X3wvTOYTYzwg2nUEvrXnZSq3p8c2jqtg2po1hlQ0gP0yhbUL5/0aUlL+0aynuN7w4GNd0QGsRv7v+E4TRJMhOy55qTpKY5ycCX+8FwbYFGAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DeewqHIYYOJZnzE8LkLr4I6QJ35Ij0FdMeciYkZIzmA=;
 b=Bh/O+pkI3YoBbkC2w8DIyS695iCUT7ErGeU7q0ywPIp9unP9tT/HYZhYbpFVCQfwNtpjVNQd/3Ccrj7jGC2/UBIAvqZvKkM67x8CJOqncuoLyZWWMD1/DQfjycS0XZPgXAeOQuxh8xl5pZbtvvc0qflKhNwHr2oryV23wbmbMYJKC3xT+h5ME24rvenIXbZPhUJ9W9m91LY3/LPTef5r0iiSIYOxPJI0e9MWI6b2PTWjPF/6jVmSyfYjVc8k0G1zXnXLge9TKRCkM23flgO7DG+lJ+HpxLxyYtXCTYY2bTfCWoGGis7EFG27J3qXxln1PSDABRy25AIv4GxcVmSPpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DeewqHIYYOJZnzE8LkLr4I6QJ35Ij0FdMeciYkZIzmA=;
 b=k7FjIUcO7t97GxCmqLVS1yoTzDANmr2DWS5XBa6FSwnM6SDDtxTPhHtVBGspWH97xP+DT2wksdOohSxF8f1XVNbHALtjnJ6PVStbVyUEFJdaqqE9ALh58J6sPG+9Ahz+ZycIykICiAw3lp5jKZrrLmTmXfvhjTqfPjnWyTp1l5k=
Received: from CYXP220CA0011.NAMP220.PROD.OUTLOOK.COM (2603:10b6:930:ee::14)
 by DS0PR12MB7535.namprd12.prod.outlook.com (2603:10b6:8:13a::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Wed, 16 Dec
 2026 00:22:28 +0000
Received: from PH3PEPF00059617.namprd05.prod.outlook.com
 (2603:10b6:930:ee:cafe::3f) by CYXP220CA0011.outlook.office365.com
 (2603:10b6:930:ee::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 00:22:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 PH3PEPF00059617.mail.protection.outlook.com (10.167.243.21) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 00:22:27 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 18:22:23 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>
Subject: [PATCH v10 7/9] drm/amdgpu: wire NVE into IP discovery
Date: Tue, 15 Dec 2026 19:21:36 -0500
Message-ID: <20261216002138.3243686-8-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261216002138.3243686-1-ruijing.dong@amd.com>
References: <20261216002138.3243686-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH3PEPF00059617:EE_|DS0PR12MB7535:EE_
X-MS-Office365-Filtering-Correlation-Id: 78808287-b4f5-4477-7935-08df5b0aaa88
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|1800799024|82310400026|23010399003|18002099003|22082099003|10067099003|261021121427099003|261026140227099003|261026121527099003|261022075727099003|261009223027099003|261022105027099003|261028144727099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: OUn89YS38npivFdaoBQxYeeXcZnTjFak2zLCXewGQfxy3wqjJ97gxZwSM74BKor8tZLqArdVd5kbTvEObCIbMtgAyRVtos3PGBJdKp+90MeMzAhHsSJXtmjd7fCFSqZ6QTfs1LTCXb2XR9IjoGgxLvGyTymBep8Jkk5pTkQpPjib58HXNisVQIqVWUu6wEZEFa0Lx31RBP3mux0VxYCm6Eg5FmGt8MAdCX0yTlAeoQczjzaqlvYAhGMd7qbz8wTUCpiv5ZGHBNg9o1EQju2mAKWarhAVdBnhVFMOCcnfar/CraIayfnQa7PoJs70MScSraXfjQxPRDUfOhS4DhZg6IeAI8GZgsRdZWSuW9NlmjWZi6WkIHrewwt2yNH9XkVG0x752tN5SjMhcBnOoyD0SMQYY3EPzU52T87n+/ii6ClmQEj/WVeZztuwr7uBchASjFZQbhQLyndHqB/L3cGN2Nf7aPp3AclJPQecaCovxpu+mi/YwtmK3EO4sl9d7eZLrykptx3S9py3pJPmNVngOrL9ttoo3rmRdcFOafr3g8QnCjvFsXWeKTK1/FYlsrElwcTJfb9MMcHml30h88TyIxH6qIsaXAxfnWvtfypNp+5qouNqDJbSmzyT/RQwwlsc8o4k45cj9kQu/mFwevaD0f773gYnxOzURLBu+Q3mEyi4xJhAB31ppYVgzAsB/X0O85EmBzVRJQrxW8LwGQ2qaQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(1800799024)(82310400026)(23010399003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022075727099003)(261009223027099003)(261022105027099003)(261028144727099003)(261102123227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 37FyYmRjliBVnQA0PyEk0Eyz0S0DP6R8zVmP6BeuNGKJW+XoHQowGYQzM0iPQgwj2cii6wRWws39UMAgCQ+InVKKo/5ec+grF6MV/ksPFd29IMKaPU1s19L1+WZ1ylfNr/J8cfjWaVsLQ8jy12eFOfNWTPhOICtxv56G1hzIDw4Jp5V86fY2me4ATdp7iEcQ46UVdLxORsO9gvSlBbmb0w6g7zw8H6pZ60TDs0zYRK24G2fwT9TQ1pvadJ4+nIwvi5TtSFN4oKgIDaYRckp4baH4lfDdEssSs4nVFXxa/Sd6X+btMyG5tpTQRmSI5TYBjq5mMGddtDfY9twS4aOFgEE6nz5Nzohw/z2YDiSB29btNyxTaPr+gLimPYBa1Lid1ogNEglnsgEWNmeLZ0/BESBwl6RbfeF+hEjv4OpGvwoZ2fllj5QPHS3UxC6dXQoD
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 00:22:27.7704 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 78808287-b4f5-4477-7935-08df5b0aaa88
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH3PEPF00059617.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7535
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

