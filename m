Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3CF606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 20:23:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lmj20yPY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C25510EB5A;
	Sun, 13 Dec 2026 20:23:21 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012017.outbound.protection.outlook.com [52.101.53.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 421C010E12E
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 20:23:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FxKEtLK/5IiwKkSQfVXpevx07sAdtjelrPd+iT6vvmD+fduqCY2G8/obRdetKRK819kRlfANdFCZtBTAFWWFZwFDHBSuTMmQvrpaEjquDKitJ1XdrGHXQib6qKuQIKDuzs3b4miaZVFTMSKsRg+eFj8h2cjRbpUBhSzdmuKcmKGVMry5VZ1fKayZUELDHe9hRWsBmfaPHE8b4pakYkNBUUIBmVPsRM2aa7+ZRhEWrOxQCp3n8CL1OmPCWj9yMHBpkKFM3jGlX/KO/7P7qifdMAVZuvbj6S7+ACmh/2lKVxByRiOqkFZxnn7fULSnPRlW0N7sznTjwcLBAST7q1Uqow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yzWzyvNAuD1Si5vpIgKITtvV+4drihFmkN39EGH+SM8=;
 b=NjLGoFjnfM1mF7Xs8PYqtywixDAqTdA5DCQj85mtf0cPSh0hqWeLnuu0b1Ure+xr3NWDKA7nGjOwXMSXXfzex+CDKJ9ZgU2Ny3g2KdBjTg9cON0AeadHt9FSsgv1Y10AYiC7ObsJ0ICdrR2e5C+SdoJTx0HzIDyAj5dG+M14idnmcPChrOLS9oep4+5MVMajr72zldS2+WVASHxPT+lzd0FPos4aX170pcf9YJbILxas2F7g7A6q5GYKrypl4UWZN/hQ73gNtJ9lvt6CRxRC5mIN3rKUagBOvgCpnqJDhn6cMf3CDG40AyT0GHitgOXtDPdMm3YA8EIbyhlpsfn4vQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yzWzyvNAuD1Si5vpIgKITtvV+4drihFmkN39EGH+SM8=;
 b=lmj20yPYQezXmUrRG8skF6Sr+P2rKS5SvpwiGEl38XzKpWScR/t009ZQWtvFZ4jX44SB8c81yCfPqCg1xTQR/PkmimbFSSBUoiaP44XGy4Rl6ATrrQGyGJ76q4e5guViw6pks9+TS0IzkXDrB/Hf/44J2WUntYoEz0kJQtKA344=
Received: from PH7P222CA0019.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:33a::22)
 by IA4PR12MB9763.namprd12.prod.outlook.com (2603:10b6:208:55a::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sun, 13 Dec
 2026 20:23:08 +0000
Received: from PH3PEPF00059617.namprd05.prod.outlook.com
 (2603:10b6:510:33a:cafe::4d) by PH7P222CA0019.outlook.office365.com
 (2603:10b6:510:33a::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 20:23:08 +0000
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
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 20:23:08 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 13 Dec
 2026 14:23:02 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>
Subject: [PATCH v5 8/9] drm/amdgpu: add NVE queue types and context support
Date: Sun, 13 Dec 2026 15:22:41 -0500
Message-ID: <20261213202243.2872267-9-ruijing.dong@amd.com>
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
X-MS-TrafficTypeDiagnostic: PH3PEPF00059617:EE_|IA4PR12MB9763:EE_
X-MS-Office365-Filtering-Correlation-Id: 57cd40ba-e96c-4656-fde7-08df5956e6b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|22082099003|18002099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261009223027099003|261021121427099003|261102123227099003|261022075727099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: sO3+AdvpWLEA1vHFijbJWrxnRfcGszAsG/I+N15ouuhwMKwaaJIZjcPhXsMcFyK+08UDaUKBvs1VCRlfcIYzCl1PPxmIHdthg3yv7zGkVQyncCJ4a7gGDxvkWHVpUCebUmoKYg3Arccan5g2XhlG59Khbo2cLjRzUiWeEDKYHYqVMAFe9LejNvfbacyUVDJKYbkkJp/4B0d/UHiP+j9RMS39PWeqjg8+yVFUvzPUcLXOUeSSu/O0EKzoWVOg6udvMQFuogh6WDwSHn3A+FOoS6Ozm5zxGyTQ79TojBt6MUjG0A3wqPceXq2cI0OhTQLKxaiP/q/p6ZJR+x5k7E2AXBa9zt+8mVe0TwXzPDqhGolBu9iPMSlolhQ6i/qN1Ss/D6kWWV0P+Hq33SZKXCaLO1vVfCtcnr2OM1dbfOmaf8H3V31o3tW0u1D3hrQDYGqVni+npOOdWcszBz6U53KFOAZXavfchzgCjdPE4YnIi+aUpR0U3OuxNK0no5LkU/Df7HwtoyYgHreeuK4/V9e26NEAEQAxYTSA6FnRVlvFQIO6P/iaHXZPDvLq2/Kgh5F4y6L+88qQhkR0QqDTNyO43xwE69pB8T+oBiXpGUcnqoNtcyyiEqFb629b3cZn/FvECQCIA06T0ipm5dFW2o2epTu7vCqh0kexOWOcE7ZeBPoI/koSLzXj4LPAQJn9J9/COJNDBYtML85AY/9IVX/NAg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261009223027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026121527099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: OWQ/GWrJa2v9b2pvILCpXmvFJSfHlik8wAr5vdKrYVf7ZVx48bfKJ29uqPFiJr6+cXD57Yd/yfm1xN0mV7iSEMGL3J0qOwulnnrpqP2dYwl3i0JPr9n6ylyGzHuRi/KccTjuVpAcYbRb/xeASaIwRgWVogI10mW0Lvxg843b7INucXzND1ZbZvkg4GFsbZbVmmhzlXFTBxULTP6UfSPbhfIHqfI71HgA1Ev+jfQzYIvWwQCWKVXbB61ABYWDWHDcgk7yGF0U1Uq1QuB9ISv9sMFehtTQTJLLqfzcgodjf2IbE1yN44W73vpWjwt9AXfgPiFvEG7rDSJgES9v6viRb2E9CPSqNbjGK7K1bIZW8bqS+7fkY2tFqF61GFPw9c7qQNmUcrK9ccKW+fQFAlvO+StsFNylxRkLqEPlBOLidha0X52Eq68PAdm+wq6ds1z2
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 20:23:08.1719 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 57cd40ba-e96c-4656-fde7-08df5956e6b8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH3PEPF00059617.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB9763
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

