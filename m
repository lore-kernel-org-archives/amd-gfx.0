Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D21606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 04:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=p3VXtGnK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 63D2C10F8C3;
	Thu, 10 Dec 2026 04:28:29 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012010.outbound.protection.outlook.com
 [40.93.195.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B23E310F8C3
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 04:28:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=capWekSZiKCDBR+49vD5hVoPdgL5hIY5XJPZSxsCD3IJ/mWF6ceH7D3OpEDdR4VjnyP6s385h4/K66GbdXUCTWeMDIbWA3YLOlCSffMUD6IXwFwhTET00KCnOqpGQL3N6hQKj1f8UXfWh77XeSY46zgVvdi+jRh5GBWk04v9hLy5LtiElDmZrZjntnqO4X3iGnCS/2pOiLTDxUsiJiA1vWWkZjT8BF+nNgUOkYOTn9bQekDwlh83LI6ZwOwDzJgNf6QsXHY74Heozi7356dhJHOd2vp3BKs06wy+MKYZAUXhKWdRAgpxphxVCeVAOq0XdvMJGLTO9O+Eq8whahezow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yzWzyvNAuD1Si5vpIgKITtvV+4drihFmkN39EGH+SM8=;
 b=zQPXrM6t7kTc7dvXUWTKB4/ENaqLxxRwlGVC22q0Supsk8Zx5z9/vP9d4Y4t4ryB8S8mnDKp31FeuocK+EoVg6PCwEdWc9hsGnDkh0dH7HPn2vNO7QTo60Bc/yQXGHJeXCYokLu2cZ64jFIu0NYdeZLV2rt77nZHgeK7+8g1SSSg1wwAzmBbvjRWPELWtxC0m7uCoq7scr6aIRgmyuSWxuKenkxZq5o+FgT/jrt8A7BVKqyzl8dGvtr1f1m+d+ZczEs7ovslxaXzQU5RMSDJid8CbITbQ9r+/yiiZ6p7jguNlFzpxZeeiIAkQJUWJquNJiG9DI2JnS0TOzcwVSyb3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yzWzyvNAuD1Si5vpIgKITtvV+4drihFmkN39EGH+SM8=;
 b=p3VXtGnKOEIvDZepN+d2OY2mEy4jF+sdQhkK9xQsVmAgEeIpVHRTnovfrV+l2ZxHtC15iDbfDqw8nMnmJCFKLGQ7IZ7dvGNY3ISoHUT6kIvh3Wr6QkEYjoyB+ws7zxKAaOXvVrNIqDnklGf6RyVQ6gZlj31B3tvsvFObIwl8njg=
Received: from LV3P221CA0035.NAMP221.PROD.OUTLOOK.COM (2603:10b6:408:2c9::13)
 by BL3PR12MB6404.namprd12.prod.outlook.com (2603:10b6:208:3b4::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 04:28:16 +0000
Received: from BN2PEPF0000A895.namprd04.prod.outlook.com
 (2603:10b6:408:2c9:cafe::66) by LV3P221CA0035.outlook.office365.com
 (2603:10b6:408:2c9::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Thu, 10
 Dec 2026 04:28:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN2PEPF0000A895.mail.protection.outlook.com (10.167.248.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 04:28:16 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 22:28:11 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>
Subject: [PATCH v2 8/9] drm/amdgpu: add NVE queue types and context support
Date: Wed, 9 Dec 2026 23:27:40 -0500
Message-ID: <20261210042743.1253273-9-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261210042743.1253273-1-ruijing.dong@amd.com>
References: <20261210042743.1253273-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A895:EE_|BL3PR12MB6404:EE_
X-MS-Office365-Filtering-Correlation-Id: b9e2bdc2-a588-4101-8445-08df567602d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|376014|1800799024|261026121527099003|261022075727099003|261021121427099003|11063799006|261102123227099003|260925022911599003|260925021311599003|260925021911599003|56012099006|10067099003|22082099003|261009223027099003|18002099003;
X-Microsoft-Antispam-Message-Info: 2JgcCw0nNZ5Wh964hwBNVLhl6vx9ALIJ8nCJKicPT7mu2i0KWtzUCaXddTnSsQGQfPMSkrlGMKyCggRD9aGwQjoJHdlGc9NMxRzKxBU6b46OcEg+LGbZOuejIB/z2nqpMOEYEKeZnoQBloNQmgdIRN1X7dLX8eFLPi5fCRGX0fVA0KGbRndodXaqiKmiIJ1d5Tiu5Yknj12afnWrn6WxKTYYm8Dpb4m/eR99BH+RrmgpqK1+k3UAVsVac2ezqCNNEda31Hbztg3ZHDdcxMj5sxxJplMIcgY+tUA0H09BeISdbDibmGVJhja/DWCF++I6yJIY2kg3VobPs97MxRhYji9s1z4g000voLM41n639zimNlZlvc4sdrR7w+2zbynLqEwiZf8g4Mt0LmuEbrSWlS1A8ygAxxtqNsY3Fxc7ducDnq1yS9S+9X/pNpbu6uaRXBsTVWIV4JiuFFBdf5F2UY3ypRplDwSHEPDCyLncXvSmAJCLrfz2x/U7HIntdJnCBSW2EJCD22MyFZm4VvOtno1YnHICEiLyM/NeHtUh3HuaJCPTqmoDIPWYAC/mrU5/fcvNhFknJAgN+CNzJzCzeTwTbjxht/EOKX2sRPrBIi6fBIK9r9bRh+Da/35Bc0pwQz3uD/bp47AXDuBFW24DLisNdm8sLtSsCnSnb23EzNsbTxo6LtMogsdqgzpC6JTlyg0HXeg+wJ8YxYgpZEXqlA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(376014)(1800799024)(261026121527099003)(261022075727099003)(261021121427099003)(11063799006)(261102123227099003)(260925022911599003)(260925021311599003)(260925021911599003)(56012099006)(10067099003)(22082099003)(261009223027099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: apt/SEmasfDzyo2MdTZRe7EvD0m+tvTX3OFlarBjBP7qm++8QK2Uibrqt8YGwSP6ZSdLW+uUTvfQbZc9Z0FgfiVANbGX0+74FRs0bx8dIS/+ZidkUU4biGcLah7fvb8Q0X3zlsxpE+5cTLvPwdMt3HkuEwtAeEdh/bbDvp1hoxJNq3G4s/BDcCPF6W4l9LbrzHxWacJYp9sf4LfOeQyyH/XeqT7xSI4eSKopCTXIsx6QX1Bu1Nm96yrI7Nbi+ldMsG6Qegtvojx7YwXGiwDAL5VfOqwDIE20+u+gFEnihtTvCdywIt8sCGoMBgO8d6haV5ScFZjkRFe9tVo3psie9Y+zq0x0/KwlyquXQTOeexsqNTHSEWzRjU3wffDSTehYKzt+y8uXhAhUsXZNwvtGPUIMCuJ6/sILhIzBr8jmJzbbiiikRUSYnQPYhX/nBkpF
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 04:28:16.3158 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b9e2bdc2-a588-4101-8445-08df567602d5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A895.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6404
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

Allow user-mode contexts to allocate NVE queues: register one entity
per NVE queue type, name the NVE engines in fdinfo, set the per-engine
ring IB limit and scheduler submission depth, and report NVE ring reset
support.

Reviewed-by: Boyuan Zhang <Boyuan.Zhang@amd.com>
Signed-off-by: David (Ming Qiang) Wu <David.Wu3@amd.com>
Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
---
v2:
- name the NVE engines in fdinfo
- drop the hw_prio cases that had no effect

 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c    |  7 ++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_fdinfo.c |  7 ++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c   | 26 ++++++++++++++++++++++
 3 files changed, 40 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
index 2f0349233695..6d0f9d0a1975 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
@@ -44,6 +44,13 @@ const unsigned int amdgpu_ctx_num_entities[AMDGPU_HW_IP_NUM] = {
 	[AMDGPU_HW_IP_VCN_ENC]	=	1,
 	[AMDGPU_HW_IP_VCN_JPEG]	=	1,
 	[AMDGPU_HW_IP_VPE]	=	1,
+	[AMDGPU_HW_IP_NVE_DEC]	=	1,
+	[AMDGPU_HW_IP_NVE_JPEG]	=	1,
+	[AMDGPU_HW_IP_NVE_ENC]	=	1,
+	[AMDGPU_HW_IP_NVE_VPP]	=	1,
+	[AMDGPU_HW_IP_NVE_AES_0]	=	1,
+	[AMDGPU_HW_IP_NVE_AES_1]	=	1,
+	[AMDGPU_HW_IP_NVE_VPP_ML]	=	1,
 };
 
 bool amdgpu_ctx_priority_is_valid(int32_t ctx_prio)
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_fdinfo.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_fdinfo.c
index b349bb3676d5..c63261aa7c01 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_fdinfo.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_fdinfo.c
@@ -53,6 +53,13 @@ static const char *amdgpu_ip_name[AMDGPU_HW_IP_NUM] = {
 	[AMDGPU_HW_IP_VCN_ENC]	=	"enc",
 	[AMDGPU_HW_IP_VCN_JPEG]	=	"jpeg",
 	[AMDGPU_HW_IP_VPE]	=	"vpe",
+	[AMDGPU_HW_IP_NVE_DEC]	=	"dec",
+	[AMDGPU_HW_IP_NVE_JPEG]	=	"jpeg",
+	[AMDGPU_HW_IP_NVE_ENC]	=	"enc",
+	[AMDGPU_HW_IP_NVE_VPP]	=	"vpp",
+	[AMDGPU_HW_IP_NVE_AES_0]	=	"aes0",
+	[AMDGPU_HW_IP_NVE_AES_1]	=	"aes1",
+	[AMDGPU_HW_IP_NVE_VPP_ML]	=	"vpp_ml",
 };
 
 void amdgpu_show_fdinfo(struct drm_printer *p, struct drm_file *file)
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
index ba09c8760bf8..349275e69200 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
@@ -65,6 +65,14 @@ unsigned int amdgpu_ring_max_ibs(enum amdgpu_ring_type type)
 		return 125;
 	case AMDGPU_RING_TYPE_VCN_JPEG:
 		return 16;
+	case AMDGPU_RING_TYPE_NVE_DEC:
+	case AMDGPU_RING_TYPE_NVE_JPEG:
+	case AMDGPU_RING_TYPE_NVE_ENC:
+	case AMDGPU_RING_TYPE_NVE_VPP:
+	case AMDGPU_RING_TYPE_NVE_AES_0:
+	case AMDGPU_RING_TYPE_NVE_AES_1:
+	case AMDGPU_RING_TYPE_NVE_VPP_ML:
+		return 1;
 	default:
 		return 49;
 	}
@@ -238,6 +246,14 @@ int amdgpu_ring_init(struct amdgpu_device *adev, struct amdgpu_ring *ring,
 		sched_hw_submission = 8;
 	else if (ring == &adev->sdma.instance[0].page)
 		sched_hw_submission = 256;
+	if (ring->funcs->type == AMDGPU_RING_TYPE_NVE_DEC ||
+	    ring->funcs->type == AMDGPU_RING_TYPE_NVE_JPEG ||
+	    ring->funcs->type == AMDGPU_RING_TYPE_NVE_ENC ||
+	    ring->funcs->type == AMDGPU_RING_TYPE_NVE_VPP ||
+	    ring->funcs->type == AMDGPU_RING_TYPE_NVE_AES_0 ||
+	    ring->funcs->type == AMDGPU_RING_TYPE_NVE_AES_1 ||
+	    ring->funcs->type == AMDGPU_RING_TYPE_NVE_VPP_ML)
+		sched_hw_submission = 4;
 
 	if (ring->adev == NULL) {
 		if (adev->num_rings >= AMDGPU_MAX_RINGS)
@@ -1144,6 +1160,16 @@ bool amdgpu_ring_is_reset_type_supported(struct amdgpu_ring *ring,
 		if (ring->adev->jpeg.supported_reset & reset_type)
 			return true;
 		break;
+	case AMDGPU_RING_TYPE_NVE_DEC:
+	case AMDGPU_RING_TYPE_NVE_JPEG:
+	case AMDGPU_RING_TYPE_NVE_ENC:
+	case AMDGPU_RING_TYPE_NVE_VPP:
+	case AMDGPU_RING_TYPE_NVE_AES_0:
+	case AMDGPU_RING_TYPE_NVE_AES_1:
+	case AMDGPU_RING_TYPE_NVE_VPP_ML:
+		if (ring->adev->nve.supported_reset & reset_type)
+			return true;
+		break;
 	default:
 		break;
 	}
-- 
2.55.0.193.g27ea71069a

