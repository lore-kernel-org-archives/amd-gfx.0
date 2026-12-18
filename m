Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB303606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 01:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Sfz96Wrn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D36C10EB37;
	Fri, 18 Dec 2026 01:38:50 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011010.outbound.protection.outlook.com
 [40.93.194.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF4A710EB37
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 01:38:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aknZCCgPxd/wbCrVJ5ZuqLIJfWyoYaUyEwr6w1//BUi/ayIxrbjZQez1yY8UxaXtbg7yplVsp4TZZa+wDlRWXBntetZKyrMZhYaqNv20b4nseqAbDFeDqNok89fGg+3bJPCPVpsfh1xhaP0TMMeSqP1rWl8qatG6axuYCJGrsyKntXavY0yS6pJANpwNUCVzmJgVTdP0hvDNIYEbPIgDKHmb/zKvRxAJHVRUoLLybgJpFA2T8aOb079zyGUb5tAagTKsuuT4ixT/JKyv0567qlTehLlOxOcOphb449Iopzrdw7iTlBwRyizHHET7+EFweFdUydIZWXr6loM89YlZDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HU+pWx7CntoEHYVHSfuEHfMGm86SSByxrhn2tXTJkvw=;
 b=SkRlu42ppmsLdWQRdAtPXIO0XGrO4atnwvB9uOr3bJznxN7BxGXaavnqjiQcFrP3tKzqhPs7HISN7H/Rq8rJhePuvXR0Luv74QDUQMfXx1jKfHqJH5j8xESWt2Q7DlqmPwlY4rL9ZQZSZ9H3ohs9sNnUBJO3oIlbj87yCmJtdOa4rdHLtjaMsjCNwvKM6IE2qlHt24pllqwTcOE/ErPRoTXETfGsplpUeMnCkmwruIZCVcBs8KcBX34Km+grL+1KDRGcMUgWyDSStBHMiPNxMxVVgMDUOCeD0W9V6JKZ9Ai3reAhLoAar7rRCGoiIyXYsyaSd+A6G/mNkvzlcU9B9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HU+pWx7CntoEHYVHSfuEHfMGm86SSByxrhn2tXTJkvw=;
 b=Sfz96WrnfYPue9ylAwI/GnUltdwMMJD4Cg2bTomihbzd/l0v+x99No1btaSz6hCPLANEFQvtmIX59Bdh2hjtCMdBKU0CYTG6N8aMPkEMJErqJ7Wvny9S5nDBtq/dRuItgxX6Nv8YeqssznEMvsoW5OjwrW3df3sqEERHQJm3Qzc=
Received: from CH0PR03CA0399.namprd03.prod.outlook.com (2603:10b6:610:11b::18)
 by LY0PR12MB517612.namprd12.prod.outlook.com (2603:10b6:404:205::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 01:22:45 +0000
Received: from CH01EPF000BE941.namprd02.prod.outlook.com
 (2603:10b6:610:11b:cafe::2f) by CH0PR03CA0399.outlook.office365.com
 (2603:10b6:610:11b::18) with Microsoft SMTP Server (version=TLS1_3,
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
 2026 19:22:41 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <Pratik.Vishwakarma@amd.com>
Subject: [PATCH v14 09/10] drm/amdgpu: add NVE queue types and context support
Date: Thu, 17 Dec 2026 20:21:57 -0500
Message-ID: <20261218012158.2695472-10-ruijing.dong@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE941:EE_|LY0PR12MB517612:EE_
X-MS-Office365-Filtering-Correlation-Id: 40817d34-6100-480b-5c9e-08df5ca56baf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|11063799006|56012099006|18002099003|22082099003|261022075727099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 1K661J8+EntP0Wz7RP+VsdO7uvazPjujNtdx3zw8LeDUyJrwWukPHApRDvDXoBsLaaA9/WNRT3Ja/mL5oand6FifTz1AUKjTHl5EV79Kp6CIvJJU4nTmrqOKHsO37qccQZcwIh5XASOYxtksU+gX4fYQj9JO7/6JNfNcd93z+SQfMdsEUhEnd5WnF/x7uAUgNmYYy98HXkjUxJpD4EcO9Nza5Wki2RSDZIy1/d/GIOrIBfm3TiNyHd2fdS6gIYJ34GaeDSYftqBwcZT+3FfKsUO9SWYfKzNgdWNeChnNbQWfBbDbI3Q1XtmeyozRWzfkGl98cMYLy3KYckaY0XZcWhVQMESpWmEmAFKBYSx1LFhdHFFpHWqMP39OzrzlMQdgJQ8B3o3Tr5VFyvs7FZiYYF6i7ivqH92E9nZQDbnbCf0zScuYqXbOnOF3NLfOip6zJaa5lZa4elw4NAHYtRD5taXUCKZbGPNVCQ5o+phvh+SFXscRyEZkbcj7xDeLNkv0ZynsS1/qvlg/tzxjPs0aNR2fCVE9plgCn5RBjH54eT08VTGzR/10qCDSZi/TAf4KHBWQCgS1mkn1T1guNSw4j28yTo2nH1Qzo1iQIAaJZ9clSsnE9oQxdtTvpnkZhap22ECjh5nY4+2Dt2dY6MpWJ50vDIPDz45iOk0htDp5uYH7L1oDssQm6sxpn59xJzyV7RSVZffhqglC+kXVNq5hNg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(11063799006)(56012099006)(18002099003)(22082099003)(261022075727099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: kzuzXhnk586CR3/mRY4JqAIUm/fyOc6qvY0bYNPJcuxSx/ivNIzh+3GHt3BwSzl48JHwIgaZCwEWMZybhcmTX8j+HlbrmXgo61C1Ze1I3+3MKaG6YYQc2OJNBQRbR8SnvVtGVGRUN6h+pgFTjKfMIszbNLTsFhjbOj4J5gOi5Ns0rN5c6zxLrwUq0poUMCWwOAM2DaqJafF+Qg41TFbXxl8EyLuMNtwYqDQu3X/nbYg/ycM1bZ+BZ1F6TGG1cZjaEUHuFh2EVQ9FyBl+0ednb6gcSLmvx+5lx6oopPvjwiFTFLh2g4+bUKUEde79EuvJ+sVzV4AuSEMOYTs3nTtB6cvZ8ENI1w1PmDZoBqIkklvN35JiDxMYfXUFlyUW09kxbbvBawU8QLEim0hJkKAJG3y/NVZIiq5PFA3hPX36+2l6lEnqerz2bqx/cjz/hNsN
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 01:22:45.5350 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 40817d34-6100-480b-5c9e-08df5ca56baf
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE941.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB517612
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
index d0d839b38578..f3c956493e34 100644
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

