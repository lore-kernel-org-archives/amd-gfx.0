Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD2C606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 21:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=H7YY5CwU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 563991126B9;
	Wed,  9 Dec 2026 21:00:48 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012052.outbound.protection.outlook.com [52.101.48.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EAB1B10E8CA
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 21:00:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W7T5VTLDBWE7A3lf0wA8z1kjJTAiYRnQFkyZ0MYq5VHCv4WIN1dfDFrFQRJpJm8Ol1muowAui6Y+2/iR4w16HhFKNJWGP6UAWakhKoYN1VeIYRcsKc3B2U2eEySuTcWVrmPCjMtdyOkBG3YDL7hQnXcCNQF45ZL0s5LeDy6L+ioAe19VfTyOI7Y95WjKSolEUHvJFn5lHnQ7yaGgH/HFpt9SC/d5nFmnYbo4oiGR76L3YYyq6xs6CmbByBEpqfJMQ6r+Qycr/gjT9rpGs6lRAbfzni2rr+9T80U03XhF1GeYnNuAnUTt8Sr3it4Lgf98YDODRNoTfNS4AAzR1F7nnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1pBxqfqeD1MEqyN9HlY24QDssSNYWK0v+pI0DxFJiOA=;
 b=tC8Lbku79vcOuDhNQsm21JZy8nYQifhvu+SG2EGN/wsU5QqzrAujJwhNcSzysEXZH0NxY6kLDIT8LupvxyHa6feNkaL/SMq+mJYO7zhdXVL8+H4uRrFf3PpqSrt8vaWYTTfLRLcsgjvVR+ng53rGKeLjJpFiDBjBabgTKjzV480VVqNqlSaxnWMdFrEtdfEnlVt0echzGFjsgAT57JfNN9fPDjoyivIZXIOWAnxZdsrdehQhC7otsf6mgFzSiIY3G9Jb7/lXQEruYQ+gKNvr53ljNA9kaktwBz5w4uhMzS7QrQM+/YewAcoSEue64kylzdUxRakqzex9GHb7RnNtjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1pBxqfqeD1MEqyN9HlY24QDssSNYWK0v+pI0DxFJiOA=;
 b=H7YY5CwUEJ+bTSycrsoLnvpFExGqE5MfRB5hq3aQI8qqmOKei3AjR7gYX4epc2Q1GspIiteORvVQv/iBBuCx6C7vjUa4z/KKNiDzdjpMxRBlxkCloKsVhW95sWdWiI48CdIkWi7544U3GS9IpDYFwlAhdM5VJSIwL2ynnkD7zHk=
Received: from CH0PR03CA0087.namprd03.prod.outlook.com (2603:10b6:610:cc::32)
 by CY3PR12MB9704.namprd12.prod.outlook.com (2603:10b6:930:102::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 21:00:29 +0000
Received: from CH3PEPF00024580.namprd04.prod.outlook.com
 (2603:10b6:610:cc:cafe::8) by CH0PR03CA0087.outlook.office365.com
 (2603:10b6:610:cc::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 21:00:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH3PEPF00024580.mail.protection.outlook.com (10.167.252.26) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 21:00:29 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 15:00:27 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>
Subject: [PATCH 7/9] drm/amdgpu: wire NVE into IP discovery
Date: Wed, 9 Dec 2026 16:00:02 -0500
Message-ID: <20261209210007.564033-8-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261209210007.564033-1-ruijing.dong@amd.com>
References: <20261209210007.564033-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PEPF00024580:EE_|CY3PR12MB9704:EE_
X-MS-Office365-Filtering-Correlation-Id: 2c575e81-2967-458a-d639-08df56377512
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|22082099003|18002099003|261028144727099003|261022075727099003|261021121427099003|10067099003|261022105027099003|261026140227099003|261102123227099003|261026121527099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: nBIx05nKhZzx3yzOJu3zht8K7wvZ/zu2+U9OvDY6fbBVJsND1xtkZ1tRrA54tYmBb2Ob6KlBQrz8ZOoAGPRdAOXsSzrOUP8F3YJO2YtG7DNIYFOu1gtlQwKgxGOnLDnBAGry8Rh8qfSZXCCp4QnGMy/PHlTp6rrZMC4Nt912t2lx3Oeac3W4MFZVB54D6MlgjGMw+DGnTWWBFIVzFbOFEHr7iQ0e9cbLMd8i2KX3O8VyLggAtuQ+86PckvQ2LL83qH5Oa77uWuz5FQ2TzhEiUYybWxnZMpHvri9WYdA2RJLsNbSyq8nlTxHiHn87f7rthRgItgVD3xyTsOiFy6b7kQmk8okpBhF5UF1/iyTVHfpv9qUXwvp53UjUpu9i6gXCFTfaikcEU+Wc1cg7oCIEWOeCVKDgQNm+Iw08/xguoxcoZl8c2XXBGznpDoS+Rr+Pnrr+xGtqjPE0j1l+pA5qXRmFQZdNIkzPrKJF36i5sF6ykLVBR+C2+OAWLhsNLa7lSYKZBqwl8qMbSf6ekNL52Rd+0p5lHnU4C5Tddpp7Jg76k8eRLsPx0CtFCgHdeCoL03aOsZA9nrxAU0jQ4siHUSYOARbb4kp6RjcaLG2unkZRkptXXctcLC2psLLilmlyOSmyOneDBLbyT69Q9q4zuTW7QjfRKjx0f7pYUfabbsPjNUe6bAFW3Fdja6Na6cDSkFNuFT8i7UKRhp9kvOenjw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(261028144727099003)(261022075727099003)(261021121427099003)(10067099003)(261022105027099003)(261026140227099003)(261102123227099003)(261026121527099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: C/wblM2U8mptVFeYOfALW6nr10oOoolYXNm/3qByp+CFISD5zrRXqT+Jgv4/3XiQAPZhPyBRct4aIO+0SbkI9ZOPfPO/jp+JKvTIcPB6zxGKZhZ+i/C3UMaQdZozRTItTPZXm7vuNrCWAITYeFTLgw0uhqf1MIM4WbZUQPY5c4FTpZL9uhnUyVeTsNAmvnGwBwuFj5PO8JuLj/OU2qDROV5O0QdmEYsSg42Yq+W5XQ6/OtyntgqyirWUSR50bSkNeUOXzO8kcNZbKqabGA0Zt3EDNnUZMkugW8ziGpA5QE2peRmHGACHdJDjotTLzUo7i0OHsScHjPh7DH9xYfQ1oby1hXtfLBJkn8h+mimJ53hbxsEIJCnmKF5vTwHU7r+urJFBMv/fj5umV253hAfchCZm00FiGlv9p6CsnvdeRRVE8b50J2yGmS4gWsSoL6yj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:00:29.6705 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c575e81-2967-458a-d639-08df56377512
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH3PEPF00024580.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9704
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

Detect the NVE hardware id during IP discovery, count NVE instances
and build the instance mask, and add the NVE v0.5 IP block for the
detected IP version.

Signed-off-by: David (Ming Qiang) Wu <David.Wu3@amd.com>
Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
index fa734ace703b..a118ad9f10d2 100644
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
@@ -1874,6 +1877,7 @@ static int amdgpu_discovery_reg_base_init(struct amdgpu_device *adev)
 	adev->jpeg.inst_mask = 0;
 	adev->mmhub.inst_mask = 0;
 	adev->lsdma.inst_mask = 0;
+	adev->nve.inst_mask = 0;
 	r = amdgpu_discovery_get_table_info(adev, &info, IP_DISCOVERY);
 	if (r)
 		return r;
@@ -1958,6 +1962,19 @@ static int amdgpu_discovery_reg_base_init(struct amdgpu_device *adev)
 						AMDGPU_MAX_LSDMA_INSTANCES);
 			}
 
+			if (le16_to_cpu(ip->hw_id) == NVE_HWID) {
+				if (adev->nve.num_inst <
+				    AMDGPU_MAX_NVE_INSTANCES) {
+					adev->nve.num_inst++;
+					adev->nve.inst_mask |=
+						(1U << ip->instance_number);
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
@@ -3486,6 +3503,29 @@ static int amdgpu_discovery_set_ualink_ip_blocks(struct amdgpu_device *adev)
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
+		break;
+	}
+
+	return 0;
+}
+
 int amdgpu_discovery_set_ip_blocks(struct amdgpu_device *adev)
 {
 	int r;
@@ -4162,6 +4202,11 @@ int amdgpu_discovery_set_ip_blocks(struct amdgpu_device *adev)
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

