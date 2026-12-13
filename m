Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDAEC606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 20:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=x+atMLs2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 83F3610E12E;
	Sun, 13 Dec 2026 20:23:20 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013028.outbound.protection.outlook.com
 [40.93.196.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 533A110F263
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 20:23:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ki+GFaAaopwdWieF3EOKdl7rz3gLX0OMR+gNS3W7L9mGy6KPjZ/5t9eqoTJi1XZOpLdMu2umZCBCFnSxkfCyHjiwEabz5lsavJeWLN/vVa7CWWsVKDuCmV3Ige3XQSwDUHsOb+cOedSsd0qOY9Yy7Dg/MSVqYsl+4GmB6RiFfzvVLxEg7MYYT86WXE61ATjphlijLYTDmVEBZHtDYQkpPs0uAIJQmrnGLL8p8Z4g+vMfqIqxbDvLxarb1KwCkjAQB9vJIksrqO/sVTZtYD/bpdz//FF8JNLj+ynaLODkT0DTiW4UQ0wTqdRl6BDvfqdge5aA5Tugr3nlKtwYrlvKKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SNARTQHuRWvSbl/WpxSbF3870iWnDqfcoJ0MyZRV5WQ=;
 b=k9I/zPwX/hv+BUgq2YQbauQipRL6WU0GvgqJnhRqVul5qz5qAZCkFaRWrcx1Dn5hg4s+WZJa8qehcbSExfwUoKIVXKYLPSCKvkSqddEwnLRqE61AulpbB4Hoqq2dLaLjnfOiIbz3L5SGVerwItSJEIZCUyd2eTrTqQYYRwdWQDF5CXE8lr9udo3zi14OLLTdAcVUOuKAtuYdJc40mNXuCHxm8fZO4sl2gisncl8q4/u4D9J6CmIW/SnnXnoMfGWIqbeHJhWKgKW5PZp0BdjxoHj3l1BfgQnECg+//+R3G5UKNnIMvossAzgK2CBrjmrI0JLaTg6xWFfCP8+UdS6ryA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SNARTQHuRWvSbl/WpxSbF3870iWnDqfcoJ0MyZRV5WQ=;
 b=x+atMLs2VDY/NySrlk7b8ccr0cHechkpCJeU3Zqy0Soe5Zr5OHZS1geqftF67lya+RGdNY1oTuCBQNk4hZgqQ4xnPAgqFlo7QEkjsfws6Lh3EHEy/zgzyjtXQyQ7Tpxc05UxOCX0nELyxPBhA6TzFEESyBazCV+eXiN5mUJo6wg=
Received: from PH7P222CA0009.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:33a::23)
 by DS0PR12MB999106.namprd12.prod.outlook.com (2603:10b6:8:301::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 20:23:07 +0000
Received: from PH3PEPF00059617.namprd05.prod.outlook.com
 (2603:10b6:510:33a:cafe::1e) by PH7P222CA0009.outlook.office365.com
 (2603:10b6:510:33a::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 20:23:07 +0000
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
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 20:23:07 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 13 Dec
 2026 14:23:02 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>
Subject: [PATCH v5 7/9] drm/amdgpu: wire NVE into IP discovery
Date: Sun, 13 Dec 2026 15:22:40 -0500
Message-ID: <20261213202243.2872267-8-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261213202243.2872267-1-ruijing.dong@amd.com>
References: <20261213202243.2872267-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH3PEPF00059617:EE_|DS0PR12MB999106:EE_
X-MS-Office365-Filtering-Correlation-Id: dd185dee-83a8-4584-fc9a-08df5956e631
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|11063799006|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261022105027099003|261021121427099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: QAdpdt5p6iCrWcypjp2NdgxCma/cP6lD8cLtikk5I+0vGn0MHnttq5ga5riRi/sYKAyTHUB1/AjVIP7LXIlR654Yi2wu/PxUgKyFGBF3Grjt0ANs+nG+wxPZ58HOLz9OlYDvl9HYpFJCY41rVev+ut7DGRMIz3ykGh6bKUSeQO9FGC/uSNLqALTNxezKpcwonmk6vDeLw7ekJdhbUHpPZuSxC4zYPZXAwTtFQzlbZ8iohlkW0/SbrLxWdUFfrEZ4PK93xwqRl2lXVfGGvTgQmX2V8ji1WzXUH1hmIbkMLQ+BWjvd24CnWtIA9oGHKuMDsh01XHSIexOtRbyOENZZUZvn8uuDGWssLNuDkXfoic3/uRw6Z1KVmuqP5JdF5DFjHNPsEmQsNTIrdBeLMCpmi1xipSfKM7O6NDoLa1LWV4bX7Ke7cjCQgK1WWaSXWDEmRo0PtEzl2CXYIFqVsXyxyMltlbnDhy7EZBY/9yHdFMLTYpx5m87EtRnX6yfJHsZqn4IjCRd5uBIRe5+8vKdC0ecx9r5zRGTPspJCYTtoVfh1t8nfJNd9csUPshueTx88ibAZBDEjUND4y5OOqTZVIftwnR3Mgfe6cN/s0ZKtgxQMofxp1QqldwMIXnMajQRxYU2lFswtrlmIf2tHb+LCng4zdo1IdH0VXNLnc7kaPptR71KY2sR8UOD8/2QBlGCsA+ksjfrJAkrzq1kcLTbi4w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: R/O//z4e3pX3Hb8c5zTNCm0cX2aNiaVTpP8zLaIRsR7jUqPztbyCVG7vh7346whhmEipY5NZOPBtWj0+WLpXfacbWutSHzc23m2Drf+AXAbBZ7OlAZ/lDWhEnFLZe1rLxOsbYGb3Ive7Lgko4hTAjIsWo5NwPGfy+gpIXMJJId5UVc7FY7V1HlenaF5jBER1kL4L5YSkA3NRkoqC4bYSBJHSwLw1bG1WqZtI3oQiuoaDhioKESdrjqypKrnq7ycd8e20eohtMTCilgyIjhMzzJMFC8PiFQZ1PWcdvi71mTeF5j2S4QtrKFHViiwCa8sgHTUtyaH5a2cGFf0aCNmv1F2w99HfKksj0p6KNMLbOqMSCgMYrEWruYiRwlO3clfU113m72ShfUS7mFXErksj4a1HwZnUXWXpOsz7BZwrzxRT4M2n5/CZJmjdu0CHCnni
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 20:23:07.2881 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dd185dee-83a8-4584-fc9a-08df5956e631
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH3PEPF00059617.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB999106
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

