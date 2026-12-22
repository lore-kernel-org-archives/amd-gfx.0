Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A1BE606A333
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 17:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lUQo7xdM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9688F10EE14;
	Tue, 22 Dec 2026 17:34:42 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012050.outbound.protection.outlook.com [52.101.53.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9FEA510E992
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 17:34:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oaH82n6mMp1XniiaGfcTNbVg8KqJmY82t0VA1A1xP54PWXpMv8lwcahYcuEWTrmJyzKnMDeCkxOgI2ivz6Ib8LzechEQEKhgEynE81ORHOA8sLMj9Z/upAjmRCLsd2t405aY6XonBW4aFkU02WNE3S2g7s2QxtkWGq6pAAi3N5h37itYv8YuE32QFLHKEw88PsXi0Fso+7c19JDq2P6nF9IvzHacgzhydoX/21IYzBLcKiXdQ+xuMc8QFBkkquJGZKM91hgDNUc7cK7Z2qB3+g+WH6+zwujjvAhKtOANrZlmc90VngRKC3FunqyhETrJZ89Ru0vri06Beugo6fx2gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kgH6TkwyaRHZxLGdMS002fSNejOekXrgYhtUai4D/GU=;
 b=O9mbwY9E/ecQKPBcml1nUm+SF0YAC60ReSourZ8oh+QtaF6Adu4i6f/6iM9C44oI05tU3s59MBZI2R3nEz4KRwtWAnr8VGBEShp7VK71ITOEnTyga2NimciizVH0suhb1sfe6IQ4egPDNjkSiFahCvaTz8rAbduI30ENKbDVgIvyLcaXV3kSFcZVsYsXaya3ZcRFLDhqUq+fQ2nfuF+TTmaPIl/4n93rZX36kypty0AXE5ZvNgdFFLp/zGW7ekJxB2FZNiCxYhiaf/oKAe2e6jvmddHA27Z63GmfaDZCSA1kpXJm04GFd7ZRAIFvXu1dL0yriP4RvdSAVvepomxeUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kgH6TkwyaRHZxLGdMS002fSNejOekXrgYhtUai4D/GU=;
 b=lUQo7xdMMVS9i/OVLn6a4agz70/dCke0Jvgmm51CLi3/QTp2oDWlTkcUzEZjhXnq5ZrEdNOFPq7O7e8Cg2I8Yeqjh8uz+BttX/RkpnioT7h+Ohu6ZRjPqMHAH0LvYjI95Ic10vn2SjZwvhR0pC8TJ4bO0PHGk1OiuLguYyc44KI=
Received: from SJ0PR03CA0353.namprd03.prod.outlook.com (2603:10b6:a03:39c::28)
 by IA1PR12MB7543.namprd12.prod.outlook.com (2603:10b6:208:42d::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 17:34:24 +0000
Received: from BY1PEPF000264B1.namprd02.prod.outlook.com
 (2603:10b6:a03:39c:cafe::49) by SJ0PR03CA0353.outlook.office365.com
 (2603:10b6:a03:39c::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 17:34:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BY1PEPF000264B1.mail.protection.outlook.com (10.167.242.117) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 17:34:23 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 11:34:21 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <Pratik.Vishwakarma@amd.com>, 
 <Lijo.Lazar@amd.com>
Subject: [PATCH v17 10/11] drm/amdgpu: add NVE queue types and context support
Date: Tue, 22 Dec 2026 12:33:35 -0500
Message-ID: <20261222173336.1586822-11-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261222173336.1586822-1-ruijing.dong@amd.com>
References: <20261222173336.1586822-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF000264B1:EE_|IA1PR12MB7543:EE_
X-MS-Office365-Filtering-Correlation-Id: 16fc03b8-4f62-4fb7-42cb-08df6051d183
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|82310400026|36860700016|1800799024|18002099003|22082099003|10067099003|261009223027099003|261102123227099003|261021121427099003|261026121527099003|261022075727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: VSrAqjheXWud3/soCAmBVHtj66hyyQPvpXlzj90YNtE3cy37iAo2sGwPRBdvhZW7j2cK5DrB+e3CfSFrI8geMbeL+iWzZjAvYrlUJtPsX1BQR71WTnpMbGaHw91HW+x3hzVSUh9GSyEr3nz4qYVKLa/i+6+/Nnult4OMH0/JRlOhBaIY9UVRZx4X7NCyEwYG/bjFBnG9r8hfEqxkcLTRthfr8o/Xf211FCR88aDwPYcEWu9cOD5RImy/Yi3HnTtFE/FWL652rondKENH4WBFgfQx43xtzevRR4LRmSS5sFO1LeyuQHtccz490U8VlUnedSAu0yElIlz15o01jKnpqVj5Um/Fu7eptyW7ZWn/JCtkRlCPHJOhUUNUyInsCWliHJBTiaHxkReU16JsOf3NLz6j+WL7qtxCcQrKjnzEYheC8iTFLolbQhkWFSKRlaYjhSQfT9xgjA6fied45DLSktAxz7MemSOs3UZf+JCXpW4ZOi2sM58Sac6oVud4GvQ2SIj+PjlPGSOGqhhih8grtXF7tu0uGogceos2Rzk25Lu8Btoh1rbUjveeLEhPRdNTHe25wKfYIp+4IkUvd71+9P1fvS5Ujg8aN2YMC0funuU72BnC9hDYgHujpTnWxJZxByb/Qbz+/XaMHFGMPlO3GcooV+86jRFDjI2SsvOADvqDG7qr446nEq2GxVvCKQBhlCXbdkYWBYM4IUNMTdoC6A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(82310400026)(36860700016)(1800799024)(18002099003)(22082099003)(10067099003)(261009223027099003)(261102123227099003)(261021121427099003)(261026121527099003)(261022075727099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: va5sjC/58knUxfM+pfIm4l3iDo9eP5Gql+JACQOg1MeuKeedmbSovgQ/7hdaoG4sEbQP+9Q1zeExMWFk8f3oLHQt78XVhm3Drwr7wIggASFgeym0UcCsMm8C5MPRxnJkTbH5DgzXX4/1Qud9q0pMgMdI6FvrQwae+Irtf1HE3snL2H7NBp9ygXCUCDlcNIa/lBKUbc6TALh0l0HbgQEdWl2WJerN16mflsWpNp5pepyZ8wa9ApUIj9aY/fGHMyaisQL8pa64MtdrMNBtr/ogWVh/z/NjQ17+x4udnZEMysytAvL7wtFF7k3mHhPSSEPJJ10f61cX92F90a5cHNDC4EDjp7FpE4MPIIyMA5iF9wqOh/tFj6HUabEq0qYysSWh+n803LyhauL7HaM7s7/sdqyOgAB1zJ6NyEiDLKCkn7dVueNW1pSbwha3cTZCfpUr
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 17:34:23.2242 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 16fc03b8-4f62-4fb7-42cb-08df6051d183
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF000264B1.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7543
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 0a352ff49b8d..e9db897417b6 100644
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
index 569c8b886337..8ddf2044d69d 100644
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
@@ -1145,6 +1161,16 @@ bool amdgpu_ring_is_reset_type_supported(struct amdgpu_ring *ring,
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

