Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53951606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 17:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fbliq0CP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA18C10EB5F;
	Tue,  8 Dec 2026 17:40:35 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012055.outbound.protection.outlook.com [52.101.53.55])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C08B10F41C
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 17:40:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JO2TxEzLXZ7QGcMJAh/Vs656J3spPR62jukJ0Vgq+ZF8HPYNV5TX49jh0lUO4ybb+Ix3BzG0G6GLK81RgxU7ODaaQ/gkENLSlxFbfHqvwUhNJO4+4Qi0fll9ZDENzMWwC2RTt6ri0irL4lmizHsTsrImIQwGW/GE+DaLkDAS3YMVo987G9QTrgxyRVM7mR9pPFNVfY85gAY3gXvVH1Ccdt2+rsTCrJOlMjucWA6+RXiElbn0ma+k9dB2btYWp5fhlAukMjbDz1ovkafWTUduaDWUIaCjKAcn8wJPEihL7NAfAFMab9hJX1fDMfhdCe7vasJPa0sNZnTb07a+/9K+TQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HsR2aVVlabeLg3uefod/lBi1brEIZL8OBfhlHHpNaT4=;
 b=GAxs8lsaU34+bXd8oBAvTiGjE9t+ANL26MLUKtXS7dSJSxRcft8vw3f0VbPzz1pdxpUpILHjLRfdPZ9ekTDLhPv/Wg1VXrwzonXERDogFymvvc5fW4NJ/8OGlt5adNByaEV8i3tAUaX++jA9uxQm+25T39Oxqpy4rsj90rFm1DM533kAp6MkDedNE5CKFO9U6/TOUtjBPc/M7XcWaX2GOJzOU8SpIkuF24B6PYXVs/kEGWiZS/Mu+iFwLdJTteyIHaWmV4t5Xt6ZsZuYqyM722oyhFFieL/GpLx8bB53ki/GqK4ZcprKny8yMipC1oNsXXWK4uZWggpLhSVBc7RaTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HsR2aVVlabeLg3uefod/lBi1brEIZL8OBfhlHHpNaT4=;
 b=fbliq0CP4s6Cw7w2/b5yBKHY7bD3X60x1lcgM0Or5liuZSUCpUM3dvLoMVwLaBcxeXkjo/zSY7cAFZ+yvx/yFBBt8iwFTgUli2wEpwVS4DN7kdVPoxdklIWPMxsUC4qoAh7n39mgg5jwYpkREGQZ+h1BZRJ5+xSY8idRSzupc18=
Received: from BN9P222CA0022.NAMP222.PROD.OUTLOOK.COM (2603:10b6:408:10c::27)
 by DS7PR12MB5863.namprd12.prod.outlook.com (2603:10b6:8:7a::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:40:21 +0000
Received: from BN3PEPF00022BD8.namprd03.prod.outlook.com
 (2603:10b6:408:10c:cafe::56) by BN9P222CA0022.outlook.office365.com
 (2603:10b6:408:10c::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 17:40:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN3PEPF00022BD8.mail.protection.outlook.com (10.167.248.104) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 17:40:21 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 11:40:13 -0600
Received: from p8.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 11:40:13 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 5/7] drm/amdgpu/sdma7: don't access registers in MQD setup
Date: Tue, 8 Dec 2026 12:40:00 -0500
Message-ID: <20261208174002.1861453-5-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208174002.1861453-1-alexander.deucher@amd.com>
References: <20261208174002.1861453-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD8:EE_|DS7PR12MB5863:EE_
X-MS-Office365-Filtering-Correlation-Id: 9bf4e5a6-70e2-410b-be05-08df5552550f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|376014|23010399003|82310400026|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|56012099006|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: 4JAWqyzagVlJxxStzU2BvdgCGXDbYYKozFluL7amZt+cjJ8WVSk0DDhYxd0EmBO0B72NO134bSNqb6BZxCN1M5tXvYOSPl0CcF4ko02b5YyW6AHFIpTrewkLXt40L4/8QGSVvm8Riz3amA942MRjhww7iMvrURTivWbYtnHzFJKtmHHpwH5xzGzIqw3hsZXrPyAb+h3cn4KkQGZ0PbhY7UkvRmWSoemijTNEXOJO6IegTn5wPNEow1L9afVbrx6KL1CyNRWKi51TUubp1rlaT9kX+kWrXg/DPhad0f9JQYCrJ0QI3E69BjY4+HswzwPyfiMgpIxK3BwA1+vp9cXp+4ODlXVX15qMtBafyxJ18kFKA9g4hlLTFQg9E1Jl8HbysCwtnzUWc0IG10pHtHm6y2k/aYwIETV9rbJCOWqo/43RKmYk2rF7MRfbEy8ZkQvd16e3hr2VVaPKbDAoS4Zv6eUyUnzbJCec7gPLb5vwZRXB1jSa7Krr6CpFbXKm1Ziy2ut0rqXN0ZMDo0y71BJHmgqs6vY0YAgFquAPNXHQtjQ0rlsblSCwQ8v5meEUG6g8Lx2MvBQO8aKrnopqiGE8a4CK9e9Ao0QWkMStZ1Whru+VXLNjL/cNNqokV0LhmnB9yWBPlaXJpbhUzGARCgZyClcJB1n+jOMmLHMjx8ktRCL98s6CltJU5+SEbPXurmf+i7EBu/d9Qj06jjvAHrxAow==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(376014)(23010399003)(82310400026)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(56012099006)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 9vq8zix+RsW95zhcEttVV1h91HszX7xbjVShkP3rahKjZ8bRAL4/3O05XvGiIHpOy6K0ikC1YzbCr5Dut/mHX2PqAEZjfh3srd61+xr0ebj6CvCQSwFknpGfeOtTHhFoOKsmXPGmVOiR7IJ5AfCHKxAoeXJjNhl5pnFMTPhtnBQwnU9oXKpyY1plVF+SpIKeRNhMvPG4fzYr/LD6Gn9ST/QEmjrIcNqiWSSVZxbgjYuO0JiSilK5gBqB0r1DSsuuWn796PCoLEvBuhW61Q+4DS8qsss3gGna2Xx1A3NWGylul5jLEffxqajx7HiSeSxX8VvtLKT03QRxS8sc44dGPWRV+bsUuLK6AKxfFP7AZ+qjhM5GxI73GyheHuREJl0RbTJ5bIZiLvZu4V1acRXMtYHWt/xRUN1zpX1qwhrcUiv80V2KPNA1FU1VsY2ZB8Lt
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:40:21.2248 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9bf4e5a6-70e2-410b-be05-08df5552550f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BD8.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5863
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No need to read the register state from the hardware, just
program the settings explicitly.  This could also cause
problems when gfx is powered off.

Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/sdma_v7_0.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v7_0.c b/drivers/gpu/drm/amd/amdgpu/sdma_v7_0.c
index 62d432b23cbc6..2c61ab015982f 100644
--- a/drivers/gpu/drm/amd/amdgpu/sdma_v7_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/sdma_v7_0.c
@@ -867,6 +867,7 @@ static int sdma_v7_0_mqd_init(struct amdgpu_device *adev, void *mqd,
 {
 	struct v12_sdma_mqd *m = mqd;
 	uint64_t wb_gpu_addr;
+	u32 tmp;
 
 	m->sdmax_rlcx_rb_cntl =
 		order_base_2(prop->queue_size / 4) << SDMA0_QUEUE0_RB_CNTL__RB_SIZE__SHIFT |
@@ -885,8 +886,9 @@ static int sdma_v7_0_mqd_init(struct amdgpu_device *adev, void *mqd,
 	m->sdmax_rlcx_rb_rptr_addr_lo = lower_32_bits(wb_gpu_addr);
 	m->sdmax_rlcx_rb_rptr_addr_hi = upper_32_bits(wb_gpu_addr);
 
-	m->sdmax_rlcx_ib_cntl = RREG32_SOC15_IP(GC, sdma_v7_0_get_reg_offset(adev, 0,
-							regSDMA0_QUEUE0_IB_CNTL));
+	tmp = REG_SET_FIELD(0, SDMA0_QUEUE0_IB_CNTL, IB_ENABLE, 1);
+	tmp = REG_SET_FIELD(tmp, SDMA0_QUEUE0_IB_CNTL, SWITCH_INSIDE_IB, 1);
+	m->sdmax_rlcx_ib_cntl = tmp;
 
 	m->sdmax_rlcx_doorbell_offset =
 		prop->doorbell_index << SDMA0_QUEUE0_DOORBELL_OFFSET__OFFSET__SHIFT;
-- 
2.56.1

