Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F30606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FmTkxI4l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3261A1122EC;
	Tue, 15 Dec 2026 21:21:46 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010019.outbound.protection.outlook.com [52.101.85.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 493D61122DA
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:21:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QzPaBbmQNaMNK2dbydH7jmoLQd435BJ1PwxQM0aNHkOLrVwGolvZMoRtYGe3tU6qsQRiRen31sDHkDS/ZeSxF2hbNdpw9f4HaSJY57i7TOmy2XU0CnhYAUS6ajD7s1iyi9vh7So47qIs+OhFzNLA2pT9WOnDt/SwnwyiVOIXMbPkyeNsWg7HvF1bngSVQi1JYTfV+GjNfVjh2Kd9UHSX6CgB5x3Jkz4ffRalS+Hs7ZoItvn3jUgMlN4tn6UVTn9PVtzgnVKsABSpmhX/DksyXgGMMObtdeFgsXntKhXvo3jBsqN27LzvIkDcFF+PbDRk/37HisPG7U02aVYzDEe0Jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DeewqHIYYOJZnzE8LkLr4I6QJ35Ij0FdMeciYkZIzmA=;
 b=iHZVv6gwruowao6ox9iaiKLMPKMitGQRPeIh5zRAoZL3hcdBnNY93iYL4BJYWrcDkbJxMm9dZGMY/9ymlJRb48GCFdSz6Yt7bM0e3oSlRNOYavTm9qFgMw8zm9H3watk+p4tTkmHWihLIAZ141aZ7kbgDZrVSCAG3lFRBvvTXeVuHFgEc7BPnZaW/umxK7bOdI4WcmFc1XuSgDWikDyRyXiqUn+CIlcxrBgy6eGAUfIED3wdcsRnRbV47QneDW3PmhaxmuoBckf2okCH/cGO43jpEAIh0/GMlBYMvg/5NcfwnUwFeJbGMMkbu5NoiWn/LlaT7ZaT+FnCy7fooRmcKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DeewqHIYYOJZnzE8LkLr4I6QJ35Ij0FdMeciYkZIzmA=;
 b=FmTkxI4lGqLImStqjH79J76I+Gz1/QCv7+pdOImphjK7o2Eh0U1jeg5buOPIq/AhZ3dqLSU635FP/ZSwZM4dt/xO8+3QvofH7AGJPFqGv1/shZKzo9yqYAav/D2YQvp62NlKDKcSuc51qEf128c/Yz4jFD61ugZNqBaAwsJOZlE=
Received: from BY3PR05CA0036.namprd05.prod.outlook.com (2603:10b6:a03:39b::11)
 by CH3PR12MB9099.namprd12.prod.outlook.com (2603:10b6:610:1a5::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 21:21:35 +0000
Received: from MWH0EPF000DD30E.namprd05.prod.outlook.com
 (2603:10b6:a03:39b:cafe::77) by BY3PR05CA0036.outlook.office365.com
 (2603:10b6:a03:39b::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Tue, 15
 Dec 2026 21:21:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MWH0EPF000DD30E.mail.protection.outlook.com (10.167.249.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:21:34 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:21:29 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>
Subject: [PATCH v9 7/9] drm/amdgpu: wire NVE into IP discovery
Date: Tue, 15 Dec 2026 16:20:53 -0500
Message-ID: <20261215212055.2966004-8-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261215212055.2966004-1-ruijing.dong@amd.com>
References: <20261215212055.2966004-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30E:EE_|CH3PR12MB9099:EE_
X-MS-Office365-Filtering-Correlation-Id: 82bcd46e-f632-4ce8-1c79-08df5af16579
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|22082099003|18002099003|10067099003|261021121427099003|261026121527099003|261009223027099003|261102123227099003|261022075727099003|261022105027099003|261026140227099003|261028144727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: VvzRLqgxS4fIBxfpaMFPy/7I8jKstRi8f8Nv8NnM6FwIf7g7Tm51fAAKd+Mj5TIKz9sKqYqRYCY9t1bkQsNyZwp1dQ6jYcBcAW+g0nf3DHW9QDbOsrOypSfwd7uku/FWXb00JcKS9Vckcy6IjnZvVfw/wGqaGfNvTRzhHVrAKNSbuQGkvc0qTYbm7qlYWep7CNpCWHnWnIfEbaw7HclYL9YbDB0yPiyN8eoJJMX+vB4vTdi64dZ1zK8s3x/WaCVw0qjGwO6fN4T0D9mVn5hzRRFQWa9iBfSfOUPTryR5rny/TxIFr7AbgUJvsiUM/H6Y5h3ocsKTG9B1vlONWIu+WOmY2Sm75DfocaKZWPAuh//DXoR2vz414lMs3Jvroqc4T59ih0PI10fDZfTiBdm3RpbXA8/AysnLgIbvqRVfLT4MG89BQLkCEewMozh8hoR58ByIgRRU5MSbUIiwuAYxnBUMUkXg585Jh1jfiVaYKFSwEmQmP5/s+pVKWHdWxgSTOjTWSKHkp2bP6yqxrNDy+jiUcYhNVcnYdYtmhfJ+7RZvory7C4s2IvDeWLLeT105EclHY6QGIzat2xb2tqxVbV1bTcyN2JRjbb+ejCzCbTcn6vEPiGYoNAdKRuD/h2dDOnF6YxEnC4QfVh1vwu08NV+8SUExLFhGUV3BBiUxYPY4wq2mK1f5+RnQjIqVHjYAYaQx+SHburWOryds7ywd/g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261021121427099003)(261026121527099003)(261009223027099003)(261102123227099003)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: u1IHAhJl8BcanCHt3L7N3YNSFydf2n17JPrq3ts2wUsxFRLmYTZoKFVqf4dLf7v84AUVAXYarQAZcBLCU26TXGvn7bfocj88RoeLMUkdeFhObGeiJjntvtBdeFO5YdhmPz/J6NiCXksOH651OTDpZ22ISYDngBJ8955k9+Y/CiLV9+l+I1bnphQrRmU7FpcHFn1giZYdyHcSmINrmfEg9Tod3KSTKneREfgFoRWyr4LVRsnAaJxznCGQGii1kzU2WMrNx58qvz9As+P4HkAGxTiW4l1GkrGfTNNDjmIHE2jy4qh97QKdW+Ou9Lh2F9ws7XZw+kdKlyxFud8fPz+ClmDwNa5BSEvoiILj4+V1JOL9kPt+FM7dF9Tnr8eXXplHqHDNiS1UT3UQ7QQZOmFn579kxOHGmkTYwr8xoGNXFabJ3pQvj4AUsq//f0ARqvHu
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:21:34.4543 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 82bcd46e-f632-4ce8-1c79-08df5af16579
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD30E.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9099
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

