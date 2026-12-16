Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A97B606A320
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 18:48:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MVOV3Xqs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BCB4610EE92;
	Wed, 16 Dec 2026 18:48:42 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012002.outbound.protection.outlook.com [52.101.43.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 74B8E10EE7F
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 18:48:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ev14qFO8NAdFIlUAZzBAbGhsIsaoA24RMRpnVDbCYMb/Hx2ySjbutZzRnyXEbip0GGMp2wvTiytOeQQpQPJhh/jXZsCNfv+vjZfa7Xt2q/jMeTPYigEu7vRjh5av4FcRPMq238Y6AXYx6yaJXZ9lpqraj3mDq2tLLAMTR3EV87qdB3gxXnJZNRWot1feZQ8/wNc9zZs5WwexdF0YpASZgwcb7fL3T0nXr1glB+g1amqlKFdrR7UjI1jPwsYNHk1EI0UD0fBguOKVGRDqEhod99ljkxIlU35h2Rg+ozlmFjkrx8YTs51a561D3gZZ6BGq0rKIruCMGsbm/pdiBVcjIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yzWzyvNAuD1Si5vpIgKITtvV+4drihFmkN39EGH+SM8=;
 b=Um1fi5uJqf2qxF7ez78Jx4F+3RDCtJDYSmaHUUzrvO/Cq7rk0Br11TH6Hd7eS6Fl5CRIuMnv5AP5IYX/XwkBr50Rjslfw5DqTSBLTpOYBhlL8Bm+Q2yXLa6Urv1wP/jHMKOXHnerePnV5oEBQX+HNfBn+Y+5IxIP0yts74qZtDhxmVOc/SvOfXYy1Oi3We76W/3vxxSr4wf5qiOHLb05cLhFr3uz9KzVZeygCeK2BckuDtpBcBF0TMwAB4xdT0on671qoVb4uK1Pih4lcFA805em15Gi59Caa4EsbYUPN+P6UbVr9adAKnua5mpUCnWCecCIvvxcy1YJJe96BGEMjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yzWzyvNAuD1Si5vpIgKITtvV+4drihFmkN39EGH+SM8=;
 b=MVOV3XqsxfE/UCA4I5/HQiQgHgAw+RUh3wOfNdKGO8RePG0VLBSS1vMYFjWaZEL23Fsg4F36pY2qkXxMJ5VVyWMcXEZ+OFThpHuUHOa9hARGkPK5BTPUN0RBXt7cYStF8q0p7Qzm5LDngUll+wNtKFZIKfBM4vkS8xEfP5Pkc9s=
Received: from PH8P221CA0006.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:2d8::23)
 by SA3PR12MB7832.namprd12.prod.outlook.com (2603:10b6:806:31f::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Wed, 16 Dec
 2026 18:48:27 +0000
Received: from CY7PEPF000000EE.namprd04.prod.outlook.com
 (2603:10b6:510:2d8:cafe::61) by PH8P221CA0006.outlook.office365.com
 (2603:10b6:510:2d8::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 18:48:26 +0000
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
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 18:48:26 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 12:48:05 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>
Subject: [PATCH v11 8/9] drm/amdgpu: add NVE queue types and context support
Date: Wed, 16 Dec 2026 13:46:42 -0500
Message-ID: <20261216184643.262366-9-ruijing.dong@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000EE:EE_|SA3PR12MB7832:EE_
X-MS-Office365-Filtering-Correlation-Id: d1f487e2-9c88-4e44-95cc-08df5ba52b97
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|56012099006|11063799006|22082099003|18002099003|260925021911599003|260925021311599003|260925022911599003|261022075727099003|261021121427099003|261102123227099003|261026121527099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: BbnBkmQ80gczeWU5YtjRXPBsbFUXMAbQzCQNaf381b8rgszai9WYjZ0dgy+so6NYEYylgSXr6o+S5O/UdV1UMb3YpxssbGN1v1aEtPYKA57O8aEpTpLzl/XF5UxoITddwrOzxycnYa0IYA8FNY5XgyIRMtkvPgJ9/oGVEKvH/YWEvDX9DcvSPHlwYcjAqOi/v29KsWVcAQZtyjzcbfolldVa8WtRDK5VtVv9hlrfoeGeoNOzyjByZKknVJbC2DuPiSpSp5f7oqIcTjOFdZc0KqK2ZL1us47vevQ1ziiC8SRGB5Dp/aZyc9ONxur9fgAAVrnsiae0PxPxNjJg6ZfmcFtxSWX89jlTOWBa+Hn5iaH1plfV7rtQPiIxfxhTXwG7R1htvLkAJJMY/4m1WBI96fYXwpR0yT7RmCVns7PTS7S7vGtgcGkYaV2ZEEkWgYxWb5omtJzNNCpvdzecPPMgfy/Fc6AmpmmKb2G9Z54SetPAXZIIrGPpTrjHzFyOFI9OsCrAr0UgHTG5l8soyN1egg12RtEyENLNA85xvxQl/ZgcRIcuDdwAM5t0VM7SHM0prQzHGGScw3LVnye9nJzIfhzkmIh+a9fqLlZQEIca4O0LzmKlOt+SIFUajH2oRRrwJk3jBcWyJt2Ho1xdYyCgXeoErcaFAAMy32GN1sriwgvPFelYu5pN0nvzeYKM2VSoJ+I7+mMMQTH6fyjh1JV14w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(22082099003)(18002099003)(260925021911599003)(260925021311599003)(260925022911599003)(261022075727099003)(261021121427099003)(261102123227099003)(261026121527099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Op3/zNge9NRi+i/0WEGd8IHoVC/0zD5x6NZtkCQS4qnRLKSCYz4yEsBXUoHkBINYyVKMgc4iMKr2uP/CtW9ltFKXbwHiL9U6ndjvwoyQRp1apGHSVPJWNSFrMmPZiiJhofx4ifiyxDywfcUu5cpyDhrgeDY08/81Rec2AzPFeM+/WywpOW2GbVzhHlXJH7GRQQ4a8TMmEnsN15mgweY37JIhus7O11UQXe5GUx4nPhdJpOF9R9JhBHoUDYw7/G5NnvCEFXVjF/7iBRwjcgaliY0cCmzzE6IzAFaoE1McXkmiq8BSMbUP2jxAXBsD7pEcDDQ7Ys8A5qdkBdpnV3W4jmCTyI5rLWpzlD7Dx6FWsFjr0RxYfQ9roi9sDK/QrMaflD5cdbUeEoWEn2NzWKomXKoPvbhHDmd9Le2d/8QpFFJhCEA7A/UqhtCNq0P083Lw
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:48:26.8098 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d1f487e2-9c88-4e44-95cc-08df5ba52b97
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY7PEPF000000EE.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7832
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

