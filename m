Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD9B606A33A
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 17:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4ug/3ByN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9852710EB7E;
	Mon, 14 Dec 2026 17:33:49 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012000.outbound.protection.outlook.com [52.101.53.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ACB4410E19C
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 17:33:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Isj7DdCFUfKujTdmTWYggIDNPj5jalYHOfFwMxMMWzrduvsGfhFY+7P8n0tR2OtEyD0+Eot2/fpVr3IX4l6VXRGXV6THNMLniB5prlvFyTTu1/0YkS+GDdHx3ILXlrjdr1FfV7sOi3eYZj1I9Qy6+6vuM9K80rjdv6JdYtsqdV9MvNiOhAwjDO8dXf1XnSoOfmVWEPCHzadOh4VNDbcPYY8K56n/OUks/76gj6WeBvezFb2SKxqMoIfAhk5RUSYfGjtORZxsznBXB0YJT0S0Z1Xp2GkcCnBgeuoPAVNkxdxpxIAnHTQOazFFVE5ClYXD7RLfKqmJo9lpzrbaCJMQBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FKCosKL+3zC8dK0n8OUVFPRUTUslCf/rhKlINpw5iGc=;
 b=DPLeS2X0ICrUbz5gk52EzZJuLJl7m9MxeMrfFGzsRJByFBB+KXL+XMKZ8idm1CySaLMDlANEZAXEgYtpvvpe6LiDtf56W0+adzdsd5iJNX0SHZ+NF62PcegJDK9XIkMs7EOpLEj1nVhc9cOdLV0JADhiHKhQF8cWyr9Kq2+HtYHdGog1EeLmKX5/nlYui4vRe+X03kxcmyPJDBV7B7ZpwXCUZySlqsGHa5qt6Zk7hDBl9zSF2HrA5HQalRLS5ArfLSicrIYpQRiRjmTcn3cLGyzial4b5gnzuPzXbvEtkhWsjmzLEdTWAszTE+6S695zlGXGHOzCimbcaXyaOBbrfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FKCosKL+3zC8dK0n8OUVFPRUTUslCf/rhKlINpw5iGc=;
 b=4ug/3ByNbzdoHRD2N8/JqSbGlpl5E1ZRHnMEVwJuGDTLMYPPZFmEuBrpZw/Zr2uNEFUTtGQZbpZRNqNqbVjopHccoSE5EOweyJAEGrTO7Q3auq1H4aFseZ/9VMhkkHbtTvzyGljb771WdMXvIvzrhHacFGkHeiO9bvZDnLb05+I=
Received: from BLAP220CA0012.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:32c::17)
 by LVXPR12MB999196.namprd12.prod.outlook.com (2603:10b6:408:3dc::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 17:33:38 +0000
Received: from IA0PEPF00000043.namprd04.prod.outlook.com
 (2603:10b6:208:32c:cafe::79) by BLAP220CA0012.outlook.office365.com
 (2603:10b6:208:32c::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 17:33:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 IA0PEPF00000043.mail.protection.outlook.com (10.167.249.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 17:33:38 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 11:33:35 -0600
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 11:33:35 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 2/2] drm/amdgpu: remove redundant enable_mes_kiq checks
Date: Mon, 14 Dec 2026 12:33:28 -0500
Message-ID: <20261214173328.38239-2-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214173328.38239-1-alexander.deucher@amd.com>
References: <20261214173328.38239-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000043:EE_|LVXPR12MB999196:EE_
X-MS-Office365-Filtering-Correlation-Id: d56fca7c-72b2-4c36-20df-08df5a086345
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|6133799003|261021121427099003|261021123027099003|18002099003|22082099003|56012099006|261022075727099003|261022105027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: QiHxjuFhh5AADoa4aBRFHZTHXi/5IiPTr0a1jy1r/0fSXWVIzmxhH/MhIVrXiSRr8aky1jumLCvDbF9Qa8gt+uDdNOz7N26xIv7B7BvxeB0wzRDb4G/Uw/ev8oXWGdHEzGo0cgRgzgJUcPTJY6AK/oL0fk9w0hqSGSXI0DzST3Bn5wjMfXwr44UlRVHoJKj87Y+sTh+xUrEphmsAM/FTvZcgYO4TYhk5MehtN4h2eh5XJHKZx5al5QCUmMrp7mzaOf0BQ+8VZuPZVlH1WWPtWWb7QHkf3ukJZeIh904Rf3C0SEoiiVjnFQJxVfDQ2tq59b1efWJp8zKQD+bnU17dsZQuaWGULX2qI0V05784S0fAZNXcW+yiCchKYHW07Ped1nCD6hiPHoBDrMgaE87LC7hDGyOlRVMVdqPtAG5YUgXxM7pMtx4Kgl+AGi9Os2qk2rKKNN2bYc+OhbXIfPvglVRWvhke9dXMfCNSpg+rkiyJdpmLL4l524gZrO9G3o364+pDye2TAfl6r3oIvkcRO86WxUoS5suPKZRt5v1IPRyZWbD1NfRmxoTr1JZiExayOPZP5Mpy7EHQ+OoZFNT1/NaYYoR0jVz3gR/V786/U50U9J/G1FUBY5X9NVgJ9QfK0q/taDWTFLtymjZGQ7e/+EvvusMcoYD+uawQkgnaAILcm8MkPoCnQwWlEA0lysHsHgD6t23Let1YQi3actmiJw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(6133799003)(261021121427099003)(261021123027099003)(18002099003)(22082099003)(56012099006)(261022075727099003)(261022105027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 9Lt7WwC8ZW9MzyOC5Qz4Y6cDGt88fXQ+xEygef5isjNbaXpAoti9aon0OqtI5G2NiONcgBwcuF0Nk7Nyj3jHuJaI6rZJb/xPU4F6vk9BHl0RPckZhSK2g9viJrwXqSK+F+MUoWnB5d/0tO9bWApmAcVzuLtUcwKXBkghvgWw5QVvXbmnrgHq0Pv9Kmiezl12hstXMeiWxezKx1f2ZKO4C9RbElQQNK8gd2prswPKlXuaYBux8/W9zDZJYowF6m9OtxsWnX6VoNHbNUOd/GpQ6MAzhZFjq6e1xbnFDmhXJtcxUvU80dMeW+bLDZtcHt/l2WBdhmjkdO365rAwHC6o8Bc3XqW/vIrBpDnLl31qQYpm43hb5EFPCWltQKi474pntoG+zQ+8LFy8+rRoPfL1U48bIlhcAEUEY4ef+8LSgVmrUEYeSbPm2nM6Ryp2GcH1
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:33:38.1163 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d56fca7c-72b2-4c36-20df-08df5a086345
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000043.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVXPR12MB999196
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

gfx11 and newer only support MES KIQ so the non-MES KIQ code is
unused.  Remove it.

Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c | 21 --------------
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c | 18 ------------
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c |  5 +---
 drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c | 18 ------------
 drivers/gpu/drm/amd/amdgpu/mes_v11_0.c | 40 +++++---------------------
 drivers/gpu/drm/amd/amdgpu/mes_v12_0.c | 22 +-------------
 drivers/gpu/drm/amd/amdgpu/mes_v13_0.c | 22 +-------------
 7 files changed, 10 insertions(+), 136 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index e6762c8d608fe..c7c8548993e6c 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -1671,7 +1671,6 @@ static void gfx_v11_0_alloc_ip_dump(struct amdgpu_device *adev)
 static int gfx_v11_0_sw_init(struct amdgpu_ip_block *ip_block)
 {
 	int i, j, k, r, ring_id;
-	int xcc_id = 0;
 	struct amdgpu_device *adev = ip_block->adev;
 	int num_queue_per_pipe = 1; /* we only enable 1 KGQ per pipe */
 
@@ -1957,18 +1956,6 @@ static int gfx_v11_0_sw_init(struct amdgpu_ip_block *ip_block)
 		break;
 	}
 
-	if (!adev->enable_mes_kiq) {
-		r = amdgpu_gfx_kiq_init(adev, GFX11_MEC_HPD_SIZE, 0);
-		if (r) {
-			DRM_ERROR("Failed to init KIQ BOs!\n");
-			return r;
-		}
-
-		r = amdgpu_gfx_kiq_init_ring(adev, xcc_id);
-		if (r)
-			return r;
-	}
-
 	r = amdgpu_gfx_mqd_sw_init(adev, sizeof(struct v11_compute_mqd), 0);
 	if (r)
 		return r;
@@ -2048,11 +2035,6 @@ static int gfx_v11_0_sw_fini(struct amdgpu_ip_block *ip_block)
 
 	amdgpu_gfx_mqd_sw_fini(adev, 0);
 
-	if (!adev->enable_mes_kiq) {
-		amdgpu_gfx_kiq_free_ring(&adev->gfx.kiq[0].ring);
-		amdgpu_gfx_kiq_fini(adev, 0);
-	}
-
 	amdgpu_gfx_cleaner_shader_sw_fini(adev);
 
 	gfx_v11_0_pfp_fini(adev);
@@ -3863,9 +3845,6 @@ static void gfx_v11_0_cp_compute_enable(struct amdgpu_device *adev, bool enable)
 
 		if (enable) {
 			data = REG_SET_FIELD(data, CP_MEC_CNTL, MEC_ME1_HALT, 0);
-			if (!adev->enable_mes_kiq)
-				data = REG_SET_FIELD(data, CP_MEC_CNTL,
-						     MEC_ME2_HALT, 0);
 		} else {
 			data = REG_SET_FIELD(data, CP_MEC_CNTL, MEC_ME1_HALT, 1);
 			data = REG_SET_FIELD(data, CP_MEC_CNTL, MEC_ME2_HALT, 1);
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
index 9e40543900889..00eea9d2e206c 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
@@ -1425,7 +1425,6 @@ static int gfx_v12_0_sw_init(struct amdgpu_ip_block *ip_block)
 {
 	int i, j, k, r, ring_id = 0;
 	unsigned num_compute_rings;
-	int xcc_id = 0;
 	struct amdgpu_device *adev = ip_block->adev;
 	int num_queue_per_pipe = 1; /* we only enable 1 KGQ per pipe */
 
@@ -1596,18 +1595,6 @@ static int gfx_v12_0_sw_init(struct amdgpu_ip_block *ip_block)
 		break;
 	}
 
-	if (!adev->enable_mes_kiq) {
-		r = amdgpu_gfx_kiq_init(adev, GFX12_MEC_HPD_SIZE, 0);
-		if (r) {
-			dev_err(adev->dev, "Failed to init KIQ BOs!\n");
-			return r;
-		}
-
-		r = amdgpu_gfx_kiq_init_ring(adev, xcc_id);
-		if (r)
-			return r;
-	}
-
 	r = amdgpu_gfx_mqd_sw_init(adev, sizeof(struct v12_compute_mqd), 0);
 	if (r)
 		return r;
@@ -1682,11 +1669,6 @@ static int gfx_v12_0_sw_fini(struct amdgpu_ip_block *ip_block)
 
 	amdgpu_gfx_mqd_sw_fini(adev, 0);
 
-	if (!adev->enable_mes_kiq) {
-		amdgpu_gfx_kiq_free_ring(&adev->gfx.kiq[0].ring);
-		amdgpu_gfx_kiq_fini(adev, 0);
-	}
-
 	gfx_v12_0_pfp_fini(adev);
 	gfx_v12_0_me_fini(adev);
 	gfx_v12_0_rlc_fini(adev);
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
index 122edf8a1184a..f2cd72532a504 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -3775,9 +3775,6 @@ static int gfx_v12_1_pre_px_switch(struct amdgpu_ip_block *ip_block)
 	struct amdgpu_device *adev = ip_block->adev;
 	int xcc_id, pipe, num_xcc = NUM_XCC(adev->gfx.xcc_mask);
 
-	if (!adev->enable_mes_kiq)
-		return 0;
-
 	for (xcc_id = 0; xcc_id < num_xcc; xcc_id++) {
 		if (!adev->mes.ring[MES_PIPE_INST(xcc_id,
 						  AMDGPU_MES_SCHED_PIPE)].sched.ready)
@@ -3807,7 +3804,7 @@ static int gfx_v12_1_post_px_switch(struct amdgpu_ip_block *ip_block)
 	struct amdgpu_device *adev = ip_block->adev;
 	uint16_t xcc_mask;
 
-	if (!adev->enable_mes_kiq || !adev->gfx.px_switch_stopped)
+	if (!adev->gfx.px_switch_stopped)
 		return 0;
 
 	/* Cleared first so a failed resume is not run a second time. */
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
index c12f8d71664a6..2020584a969bc 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
@@ -1403,7 +1403,6 @@ static int gfx_v13_0_sw_init(struct amdgpu_ip_block *ip_block)
 {
 	int i, j, k, r, ring_id = 0;
 	unsigned num_compute_rings;
-	int xcc_id = 0;
 	struct amdgpu_device *adev = ip_block->adev;
 	int num_queue_per_pipe = 1; /* we only enable 1 KGQ per pipe */
 
@@ -1558,18 +1557,6 @@ static int gfx_v13_0_sw_init(struct amdgpu_ip_block *ip_block)
 		break;
 	}
 
-	if (!adev->enable_mes_kiq) {
-		r = amdgpu_gfx_kiq_init(adev, GFX13_MEC_HPD_SIZE, 0);
-		if (r) {
-			dev_err(adev->dev, "Failed to init KIQ BOs!\n");
-			return r;
-		}
-
-		r = amdgpu_gfx_kiq_init_ring(adev, xcc_id);
-		if (r)
-			return r;
-	}
-
 	r = amdgpu_gfx_mqd_sw_init(adev, sizeof(struct v13_compute_mqd), 0);
 	if (r)
 		return r;
@@ -1635,11 +1622,6 @@ static int gfx_v13_0_sw_fini(struct amdgpu_ip_block *ip_block)
 
 	amdgpu_gfx_mqd_sw_fini(adev, 0);
 
-	if (!adev->enable_mes_kiq) {
-		amdgpu_gfx_kiq_free_ring(&adev->gfx.kiq[0].ring);
-		amdgpu_gfx_kiq_fini(adev, 0);
-	}
-
 	gfx_v13_0_pfp_fini(adev);
 	gfx_v13_0_me_fini(adev);
 	gfx_v13_0_rlc_fini(adev);
diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v11_0.c b/drivers/gpu/drm/amd/amdgpu/mes_v11_0.c
index 7d8a56859fce5..9ba7c4d3e2fe5 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v11_0.c
@@ -1403,7 +1403,7 @@ static void mes_v11_0_get_fw_version(struct amdgpu_device *adev)
 		if (pipe == AMDGPU_MES_SCHED_PIPE)
 			adev->mes.sched_version =
 				RREG32_SOC15(GC, 0, regCP_MES_GP3_LO);
-		else if (pipe == AMDGPU_MES_KIQ_PIPE && adev->enable_mes_kiq)
+		else if (pipe == AMDGPU_MES_KIQ_PIPE)
 			adev->mes.kiq_version =
 				RREG32_SOC15(GC, 0, regCP_MES_GP3_LO);
 	}
@@ -1431,15 +1431,11 @@ static void mes_v11_0_enable(struct amdgpu_device *adev, bool enable)
 		data = RREG32_SOC15(GC, 0, regCP_MES_CNTL);
 		data = REG_SET_FIELD(data, CP_MES_CNTL, MES_PIPE0_RESET, 1);
 		data = REG_SET_FIELD(data, CP_MES_CNTL,
-			     MES_PIPE1_RESET, adev->enable_mes_kiq ? 1 : 0);
+			     MES_PIPE1_RESET, 1);
 		WREG32_SOC15(GC, 0, regCP_MES_CNTL, data);
 
 		mutex_lock(&adev->srbm_mutex);
 		for (pipe = 0; pipe < AMDGPU_MAX_MES_PIPES; pipe++) {
-			if (!adev->enable_mes_kiq &&
-			    pipe == AMDGPU_MES_KIQ_PIPE)
-				continue;
-
 			soc21_grbm_select(adev, 3, pipe, 0, 0);
 
 			ucode_addr = adev->mes.uc_start_addr[pipe] >> 2;
@@ -1453,8 +1449,7 @@ static void mes_v11_0_enable(struct amdgpu_device *adev, bool enable)
 
 		/* unhalt MES and activate pipe0 */
 		data = REG_SET_FIELD(0, CP_MES_CNTL, MES_PIPE0_ACTIVE, 1);
-		data = REG_SET_FIELD(data, CP_MES_CNTL, MES_PIPE1_ACTIVE,
-				     adev->enable_mes_kiq ? 1 : 0);
+		data = REG_SET_FIELD(data, CP_MES_CNTL, MES_PIPE1_ACTIVE, 1);
 		WREG32_SOC15(GC, 0, regCP_MES_CNTL, data);
 
 		if (amdgpu_emu_mode)
@@ -1468,8 +1463,7 @@ static void mes_v11_0_enable(struct amdgpu_device *adev, bool enable)
 		data = REG_SET_FIELD(data, CP_MES_CNTL,
 				     MES_INVALIDATE_ICACHE, 1);
 		data = REG_SET_FIELD(data, CP_MES_CNTL, MES_PIPE0_RESET, 1);
-		data = REG_SET_FIELD(data, CP_MES_CNTL, MES_PIPE1_RESET,
-				     adev->enable_mes_kiq ? 1 : 0);
+		data = REG_SET_FIELD(data, CP_MES_CNTL, MES_PIPE1_RESET, 1);
 		data = REG_SET_FIELD(data, CP_MES_CNTL, MES_HALT, 1);
 		WREG32_SOC15(GC, 0, regCP_MES_CNTL, data);
 	}
@@ -1900,9 +1894,6 @@ static int mes_v11_0_sw_init(struct amdgpu_ip_block *ip_block)
 		return r;
 
 	for (pipe = 0; pipe < AMDGPU_MAX_MES_PIPES; pipe++) {
-		if (!adev->enable_mes_kiq && pipe == AMDGPU_MES_KIQ_PIPE)
-			continue;
-
 		r = mes_v11_0_allocate_eop_buf(adev, pipe);
 		if (r)
 			return r;
@@ -1912,11 +1903,9 @@ static int mes_v11_0_sw_init(struct amdgpu_ip_block *ip_block)
 			return r;
 	}
 
-	if (adev->enable_mes_kiq) {
-		r = mes_v11_0_kiq_ring_init(adev);
-		if (r)
-			return r;
-	}
+	r = mes_v11_0_kiq_ring_init(adev);
+	if (r)
+		return r;
 
 	r = mes_v11_0_ring_init(adev);
 	if (r)
@@ -2124,19 +2113,6 @@ static int mes_v11_0_hw_init(struct amdgpu_ip_block *ip_block)
 	if (adev->mes.ring[0].sched.ready)
 		goto out;
 
-	if (!adev->enable_mes_kiq) {
-		if (adev->firmware.load_type == AMDGPU_FW_LOAD_DIRECT) {
-			r = mes_v11_0_load_microcode(adev,
-					     AMDGPU_MES_SCHED_PIPE, true);
-			if (r) {
-				DRM_ERROR("failed to MES fw, r=%d\n", r);
-				return r;
-			}
-		}
-
-		mes_v11_0_enable(adev, true);
-	}
-
 	r = mes_v11_0_queue_init(adev, AMDGPU_MES_SCHED_PIPE);
 	if (r)
 		goto failure;
@@ -2227,8 +2203,6 @@ static int mes_v11_0_early_init(struct amdgpu_ip_block *ip_block)
 	adev->mes.hung_queue_hqd_info_offset = MES11_HUNG_HQD_INFO_OFFSET;
 
 	for (pipe = 0; pipe < AMDGPU_MAX_MES_PIPES; pipe++) {
-		if (!adev->enable_mes_kiq && pipe == AMDGPU_MES_KIQ_PIPE)
-			continue;
 		r = amdgpu_mes_init_microcode(adev, pipe);
 		if (r)
 			return r;
diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c b/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
index 988e05823d2d7..311c4e3cf9825 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
@@ -1880,7 +1880,7 @@ static int mes_v12_0_queue_init(struct amdgpu_device *adev,
 
 		if (pipe == AMDGPU_MES_SCHED_PIPE)
 			adev->mes.sched_version = RREG32_SOC15(GC, 0, regCP_MES_GP3_LO);
-		else if (pipe == AMDGPU_MES_KIQ_PIPE && adev->enable_mes_kiq)
+		else if (pipe == AMDGPU_MES_KIQ_PIPE)
 			adev->mes.kiq_version = RREG32_SOC15(GC, 0, regCP_MES_GP3_LO);
 
 		soc24_grbm_select(adev, 0, 0, 0, 0);
@@ -2201,26 +2201,6 @@ static int mes_v12_0_hw_init(struct amdgpu_ip_block *ip_block)
 	if (adev->mes.ring[0].sched.ready)
 		goto out;
 
-	if (!adev->enable_mes_kiq) {
-		if (adev->firmware.load_type == AMDGPU_FW_LOAD_DIRECT) {
-			r = mes_v12_0_load_microcode(adev,
-					     AMDGPU_MES_SCHED_PIPE, true);
-			if (r) {
-				DRM_ERROR("failed to MES fw, r=%d\n", r);
-				return r;
-			}
-
-			mes_v12_0_set_ucode_start_addr(adev);
-
-		} else if (adev->firmware.load_type ==
-			   AMDGPU_FW_LOAD_RLC_BACKDOOR_AUTO) {
-
-			mes_v12_0_set_ucode_start_addr(adev);
-		}
-
-		mes_v12_0_enable(adev, true);
-	}
-
 	/* Enable the MES to handle doorbell ring on unmapped queue */
 	mes_v12_0_enable_unmapped_doorbell_handling(&adev->mes, true);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v13_0.c b/drivers/gpu/drm/amd/amdgpu/mes_v13_0.c
index 680618b32d705..a84ab59e773a5 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v13_0.c
@@ -1429,7 +1429,7 @@ static int mes_v13_0_queue_init(struct amdgpu_device *adev,
 
 		if (pipe == AMDGPU_MES_SCHED_PIPE)
 			adev->mes.sched_version = RREG32_SOC15(GC, 0, regCP_MES_GP3_LO);
-		else if (pipe == AMDGPU_MES_KIQ_PIPE && adev->enable_mes_kiq)
+		else if (pipe == AMDGPU_MES_KIQ_PIPE)
 			adev->mes.kiq_version = RREG32_SOC15(GC, 0, regCP_MES_GP3_LO);
 
 		soc_v2_0_grbm_select(adev, 0, 0, 0, 0);
@@ -1750,26 +1750,6 @@ static int mes_v13_0_hw_init(struct amdgpu_ip_block *ip_block)
 	if (adev->mes.ring[0].sched.ready)
 		goto out;
 
-	if (!adev->enable_mes_kiq) {
-		if (adev->firmware.load_type == AMDGPU_FW_LOAD_DIRECT) {
-			r = mes_v13_0_load_microcode(adev,
-					     AMDGPU_MES_SCHED_PIPE, true);
-			if (r) {
-				DRM_ERROR("failed to MES fw, r=%d\n", r);
-				return r;
-			}
-
-			mes_v13_0_set_ucode_start_addr(adev);
-
-		} else if (adev->firmware.load_type ==
-			   AMDGPU_FW_LOAD_RLC_BACKDOOR_AUTO) {
-
-			mes_v13_0_set_ucode_start_addr(adev);
-		}
-
-		mes_v13_0_enable(adev, true);
-	}
-
 	/* Enable the MES to handle doorbell ring on unmapped queue */
 	mes_v13_0_enable_unmapped_doorbell_handling(&adev->mes, true);
 
-- 
2.56.1

