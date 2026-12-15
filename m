Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4D2606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:21:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nPG9fZmG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 25406112305;
	Tue, 15 Dec 2026 21:21:51 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013064.outbound.protection.outlook.com
 [40.93.196.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4FB711122E7
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:21:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OyySS54X4nOf2PMPWWtoxyFmhSNtZnXjvDguadsyJV196aC8dyRlZUtkg1yw1TPQmL+G1KRgO1X5KOIP4gqVnLx0JlWcmasYvrGeZ1Uax56bHF3loJA6L8sBHma7EPdvOzGUkgO4ylStWYZQxQbE3f0WIdWj2O9CqreDI5gd5MxUALoecD+3BCGe3ZLcMEk8bBwR5GhXxC0sVLbDwwe3Ud2zLrGL5NLq9qb4MQ40GLd4KdYHgGUIbh4bOeoFdBNgAEKlKY7k1N84ItaiTfIiGAHyUCUo9yQjiunxaW272x+XEWXw6vppmV//a6+l0TYn83Vq0Pet+OWa8qd47FJUtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yzWzyvNAuD1Si5vpIgKITtvV+4drihFmkN39EGH+SM8=;
 b=TBShTUdxMQOfVIUCl8I1VXP1RwcTzGTppaLUguaUq422qDZzlfZriUt/29gspIYYBvioE+Qp2Tl8wZqVYLVc9oPD1Y7fYoJPPsR8RUAfV4LT+1W9iCl8Avs4AawpGrjQS4vq38u9tMTpCIpNVkKRmejWVCOEOXZgzMqQBGxruNEsYDl/6ATjpfKN9twH4c7pVMG3FTIxsVUwhTkQF6SOXaJ5yr+1fCZjzNgrLbbjtK6kSGHSYRw4CKjIfxq9ErOCV3bxofA2IDcU31rNnebg5PwHc2HQNwDdacMEs1Kux/tx/s0m8l4deIoHAY+YDsKtjYuduldTkQ7plWFgqWig2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yzWzyvNAuD1Si5vpIgKITtvV+4drihFmkN39EGH+SM8=;
 b=nPG9fZmGWxSGIQ8XlgotmZ9n8unrwqftrWwBDidbjQcdkNYg7YizvTw6OZCD+ktMg+jvSjs7SDbnVIMdC+5tD7RfEXjs94KCDL64ZBAZE8Ib3YY/zoxVVtWiw9QAOWj4QxEyzKmP7IM8H+neB8whJGsQvHg6EG+GvgdENNSgnEE=
Received: from BY3PR05CA0046.namprd05.prod.outlook.com (2603:10b6:a03:39b::21)
 by SN7PR12MB8102.namprd12.prod.outlook.com (2603:10b6:806:359::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Tue, 15 Dec
 2026 21:21:35 +0000
Received: from MWH0EPF000DD30E.namprd05.prod.outlook.com
 (2603:10b6:a03:39b:cafe::7d) by BY3PR05CA0046.outlook.office365.com
 (2603:10b6:a03:39b::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Tue, 15
 Dec 2026 21:21:35 +0000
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
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:21:35 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:21:30 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>
Subject: [PATCH v9 8/9] drm/amdgpu: add NVE queue types and context support
Date: Tue, 15 Dec 2026 16:20:54 -0500
Message-ID: <20261215212055.2966004-9-ruijing.dong@amd.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30E:EE_|SN7PR12MB8102:EE_
X-MS-Office365-Filtering-Correlation-Id: 2f3c534b-cdab-44fe-dbcf-08df5af16620
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|22082099003|18002099003|261022075727099003|10067099003|260925021911599003|260925022911599003|261026121527099003|260925021311599003|261021121427099003|261102123227099003|11063799006|56012099006|261009223027099003;
X-Microsoft-Antispam-Message-Info: AUY3d3B6ferNl0UASBLi0l+XL5PC1x9WLCmWU12lgKzuSoy7anlvPiZLfgeZPjyw4qRJZjDzGt0KPuFFtfbnboJ/Xw9i805Fqa+6dumZmxi7vri2CpJFf/2ed/ikZWiv60jJiGYXJglX59xzZsPynzJuQQGxO6d7RRf+ZQuIUIRI2MMylsdwCk32CGVRD6wiHFGvkmqu3vgjlUQbL1aZf9bQ2IXW9ucFi21iApS5O25UnEoJkMlx/qSEEaOq9SJ8sCVY5d1vqJ7I2SzwbYIWQQfxF3bwWo0qJV1R+NITbRm/5f3pLfQJ0Kir6pioOPFDhjhTl+nnbuLYhdTlRLyP3S1747bSAJgad69luB9iEWuJE9HJjobF98FLCci36+al5ZM5woEy5v7FCtDUw9OdusaAvPyt+e17ML9djhJa3VNQ5nwU0hY65v55v5Al9D2puKQnkOnVF1pZk65lUMirP1DrK20woChxS7IM0EG9F0RPFW7oFTbYd/+9MIlX8zIaSxm7v0R6Y7ezBDgD2B1YvHW1fIRr55ltkqufDdOJjcUsaIbgdTiYcI/KGerROrpU9H1YDuRErjYgLJJoayukIb2stXWztMb/Ycz01aqpNlDqd5Uy0yTTguCCdfjXMXJ9xOdx7tXzPn+CyIPUMBz0uWeyWwzsJopo9s6r/HPSWkiOKhPHO2RGelFECXk61yzmp/vnS6qWyftQcT7LgCZ2/w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(22082099003)(18002099003)(261022075727099003)(10067099003)(260925021911599003)(260925022911599003)(261026121527099003)(260925021311599003)(261021121427099003)(261102123227099003)(11063799006)(56012099006)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WL65uO3U1pIT7M6UUs2cwHBtGJjktrAjiX6aKPBmO6bWIlAAq1LMdBClCgjRPaOoloXnOPjh++wUt+0c7UmvTkT7moj+T5kJ3zz4RmHXtU+RWigyzKNRteIQev3AznoBUKrMyQHyx03u0QLGKbykve3zA8raeLmVGdoZ2Hqrt77yiAidV4c6RBtpcssFGldk0ErnJXgJrkDhn8998+dAre5gR5ex3emTvKIwviZX/3i9LzTGl0/3fZr89EJpI1HsfW5bweAJBx8ux/mY1pLHvvAg4J3D/E7goFHKcdfjDxpVky80HcIAPvEoRW3CXg9HYYXw3wUuwRoYJfqtTPcWFj59fHKJ0PKwbisbU6N8O96CzGwM36qQcAf4PSeizkKOUs9+ZEkOMh7K7SmmNxt55TCxMT2JHD/shtCvx8k+fvbiE/8MsYzlozsUnuwmtczS
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:21:35.5528 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f3c534b-cdab-44fe-dbcf-08df5af16620
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD30E.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8102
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

