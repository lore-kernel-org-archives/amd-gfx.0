Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE050606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 21:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=spoJUAoU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 59BB21126AE;
	Wed,  9 Dec 2026 21:00:44 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010025.outbound.protection.outlook.com [52.101.201.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3247B10E8CA
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 21:00:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q/cu7f4AUWSzfcpKjXSMjKcLp6Ti58zKKKjD9oDPie0aqKCxb5G9Kg+UxOaey4+HyFWCDzZ5Em+W02aPWRyXYJWtXBWuLn4lL598YcjTTVxb08ntQY68+zcarxC/y8YmMjjO9a9AwInCkY98K/iq9EHZBx6pV1DQ1PqzKPtK0Pw5e3n/eNKqRhXdakjYmDMeH0lKBtPmj4VRrwHSYfLfAV7wQkeibqe9sUwCXEC9f2KttK8qa1yHF3L64Q9OxbbhzFBF2oKMnyNwVrORN6oYaFJqBIZq9sZqu31CF74ZzVwDC2aN72OS/PmO18j42v3zZ3/bR9NVn1Ljwv5EbSp5dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J+tmFYcH5zY65tVJWCYOadnHs1TnKESn0YBbg6UwpJQ=;
 b=ugNrhBwi8CiLICHxd8Id7QdDUQDDc+J04R2kEEBbPTdtKd9JStAA08aCy0uso7kieoykMFj6G8BDA4dvVzELG+wdbykcnauXfrltd8tbJkkWqjMQ4mav3mN/s/EESQEPPw8H16o2qkOf801q0JbVoBK8V8U33Lw+vxTfel6bCcxyxbla2CLlxezYOFS7Eru5lD7lncIyQDkH2tbn+v+Cf3ItW+7vSr0BMawyYYjPvlbAVORd6oebn1dgiTSEdfseujyMZLBJCnGEoM1ykQ8nMFbAlPRhTkSV4JfRX+RqUs5BjF+9l6GrPBplUiRfLkJGiN4fRC5bMRR6s55EZQlCTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J+tmFYcH5zY65tVJWCYOadnHs1TnKESn0YBbg6UwpJQ=;
 b=spoJUAoUZkgs9P8boMnXIB7lXKDmHuYuuXnkkzRoa79AHeETpatWIcs9hHezuESoRMDnIuQay7q2PrbEdzdm+/LMqOYgZr0nPLNdHSUHkxRhOh6fOxBAvcH/HOOheH41P8cJlQm2ga+FkNSMqwwjvYVuDZ4eXtthCIsdudOa11g=
Received: from CH8P221CA0025.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:25c::24)
 by IA1PR12MB6434.namprd12.prod.outlook.com (2603:10b6:208:3ae::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 21:00:30 +0000
Received: from CH3PEPF0002457A.namprd04.prod.outlook.com
 (2603:10b6:610:25c:cafe::9d) by CH8P221CA0025.outlook.office365.com
 (2603:10b6:610:25c::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 21:00:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH3PEPF0002457A.mail.protection.outlook.com (10.167.252.20) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 21:00:30 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 15:00:28 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>
Subject: [PATCH 8/9] drm/amdgpu: add NVE queue types and context support
Date: Wed, 9 Dec 2026 16:00:03 -0500
Message-ID: <20261209210007.564033-9-ruijing.dong@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH3PEPF0002457A:EE_|IA1PR12MB6434:EE_
X-MS-Office365-Filtering-Correlation-Id: 7130f12b-3e8b-4c25-2dc4-08df5637754d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|11063799006|261021121427099003|261009223027099003|18002099003|261102123227099003|22082099003|260925021311599003|260925022911599003|260925021911599003|56012099006|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: /3KOLQ6xWMtGjFjC13yfMsVwxOepW2JSAcsciB1mq/I2G95GRDi/MdJXcDDyhcuovI4tEQa2tMbGOHDdF6h4eYIxtQdaeCqREjG3FR2xqeCoe56huvEgVU+9Fbf6x1iLJb2wnPx9dDunKXWWwY7+yX0wD1Bq3tRq3byozcyH/gnDHgDKDKUnVdRgCvjShCFSy39qph4JgYZtgVuG7Z+CGDQKmpBqbiFVHx8J+NYmpRuVriYGJQIgPovP/kwjUO2VWpzZ1SlE4D9JK8droxPHibd2jVVw3X/tj4rARLNH3bpLahZom8Lk6ehmQmdg+149H2W09WjLKvRescSUwap6t2fSlZG8X2R/iRaS2ewJAnML/T3BZAmBtDfviFVmmM6ZwLzYNwFjD8RkxeEgHDOL1Oheplp7YJydAx/l/2UyF66rLXTgvBn70qcTUJFiRUlCh7lY5zW0kZI4r+eQNqQ+pd9t0c8DjLlB37TmLFsooDdhjuEU6U3W5kDQ1Pwrcun+AWAk8I7TmIWf5TRfey670DWxLVO9GJrqTkUwFAF61bVWmFuuYZTI0w3dFoIHd6ayM6g83ODz+ULsKQuZXtVm1FxHjloblSG+GgB0HOpPL93sJHRA6ExTkErS12/PRw4R/XWIVu7qNPs0BHS590YtG1iqip8xoNPGCbWh1DFLAW4M426EcNPFg3bMcKViDe8y
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(11063799006)(261021121427099003)(261009223027099003)(18002099003)(261102123227099003)(22082099003)(260925021311599003)(260925022911599003)(260925021911599003)(56012099006)(261022075727099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 157UU/5qQNl0mEeeaVkOAyyGHn+s61zod7EcE6SY3GmQJt/3LRnLSEo3KB73dbGB2PwyoIvO1GM6uesGrgAvZEsDLSGOvcO26hRjArgJgFV6oLB+vxRq9Skg9gtRmJi7gZ+YmovqEBD0IVlrdrbsYTTXZx+zl+ZUIPXNiMd3vA9wLIWCgvl8ukBX+mwtAVeg0K/RXor4PCmlZJ3Uwz30GyxZfb8aI7OMEq/fpmRA5sC1pYjNgbLa8fhrdEPJJq78iYjb8dc4OffUdYqhCe/W66oOFdex8b1ohwEMXdQOEK9pOTu8xiiGb3ke2vMM6paqs8ePd6OCnpqjEFdUUYN20pfIRlVWcI+mSQ54oMrYH7uLbX8+dKgyvSpkq0rxyS2CZoD1boAhcb2BrjIzxtpBctpmAeOSw9fQUW2YXEenu7NujaY4PVZvg/2aDUWfShj2
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:00:30.0519 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7130f12b-3e8b-4c25-2dc4-08df5637754d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH3PEPF0002457A.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6434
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
per NVE queue type, map NVE hardware ip priorities, set the per-engine
ring IB limit and scheduler submission depth, and report NVE ring reset
support.

Reviewed-by: Boyuan Zhang <Boyuan.Zhang@amd.com>
Signed-off-by: David (Ming Qiang) Wu <David.Wu3@amd.com>
Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c  | 14 +++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c | 26 ++++++++++++++++++++++++
 2 files changed, 40 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
index 2f0349233695..34a884f33292 100644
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
@@ -153,6 +160,13 @@ static unsigned int amdgpu_ctx_get_hw_prio(struct amdgpu_ctx *ctx, u32 hw_ip)
 		break;
 	case AMDGPU_HW_IP_VCE:
 	case AMDGPU_HW_IP_VCN_ENC:
+	case AMDGPU_HW_IP_NVE_DEC: /* AMDGPU_RING_PRIO_0 for NVE */
+	case AMDGPU_HW_IP_NVE_ENC:
+	case AMDGPU_HW_IP_NVE_VPP:
+	case AMDGPU_HW_IP_NVE_JPEG:
+	case AMDGPU_HW_IP_NVE_AES_0:
+	case AMDGPU_HW_IP_NVE_AES_1:
+	case AMDGPU_HW_IP_NVE_VPP_ML:
 		hw_prio = amdgpu_ctx_sched_prio_to_ring_prio(ctx_prio);
 		break;
 	default:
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

