Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCED606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 17:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Nlg0wMwX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02A0310F540;
	Tue,  8 Dec 2026 17:40:40 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013020.outbound.protection.outlook.com
 [40.107.201.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E1B110F540
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 17:40:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ftSJdVMXa2B4FkBMre8Aie7aMIAc2kHqSjXYrERp+Je5CwQLd7fNU4dHsIBCht2r0lsamry02u1SooLqTL3U6LB/weVCfuwBDWMtsgfyTIaG9Lf019zLa40CZn0uVdCfyUtl5T5gSe1gkiLiYM19zWMOqzQx2nuC4Vg8QuRbhJx3TUKq7/pItAiI++fPuqdWNgWouWhiVGqgC1pPYlRKUGVkOVE7uH2a4rV892+ecQZsZJV5LrffchQKYcJ9nuVegjtwjiABQ9cEHJk67QvBK89RkBo3zDRB8qJKFvO/QpNfJpDtHiogglOZRExV0ovmgBITS6ellDvmhZGGTyv2iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y79Lcl8rsnAGQFCu+QrNqqKKxr7NO/cq4ZMMxNZkRis=;
 b=tfdmnky5GHtU/jqwqa0e9ZPuVLp7hoQGLefsd4s6QALWc4LbzJd/UI5Vytn4i/6AGezkNqadh16RpJzRIARWRNIUNu6gNyexkuqGY9O8NyGVdOzExIVXM6ALdHHTyk/VwONlRZmxzEBTz8fv94OsmjEZkTKyr38g6R9NBr4jj1lquVPkW0WbfeSe8KPFNjkn/YRgaMveLnXVTc0h5Mr21vkUeev2BYHJejAXue8XtJm052reYPSoHY3X5W07Rwt7DyjfCqxk4Ug1IV0h+B6T791oF5AtDZokDb9nVWH+1KNS7UFkDYWOvt32+ESANp2QBBhNoysugKR0duyaxXYvLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y79Lcl8rsnAGQFCu+QrNqqKKxr7NO/cq4ZMMxNZkRis=;
 b=Nlg0wMwXQQ5CqdHZkn5XAYheQElvcsLZR65Os6+3PosWjSNVSiObXTO8K/496TOAt1hYLHWOdsZKSxsy+SBKpeRFE9q3vKHi7vYwa4Zf0RAXZhuHYk1TMkc3u5RQtQymtcsSeIBtJas/Qw8emzIFlQ21E4y+eznYAZHTzSuHe7k=
Received: from BN9PR03CA0843.namprd03.prod.outlook.com (2603:10b6:408:13d::8)
 by LV3PR12MB9095.namprd12.prod.outlook.com (2603:10b6:408:1a6::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 8 Dec
 2026 17:40:19 +0000
Received: from BL4PEPF000003F4.namprd04.prod.outlook.com
 (2603:10b6:408:13d:cafe::17) by BN9PR03CA0843.outlook.office365.com
 (2603:10b6:408:13d::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Tue, 8
 Dec 2026 17:40:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BL4PEPF000003F4.mail.protection.outlook.com (10.167.249.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 17:40:16 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 11:40:12 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 11:40:11 -0600
Received: from p8.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 11:40:11 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 2/7] drm/amdgpu/sdma5: don't access registers in MQD setup
Date: Tue, 8 Dec 2026 12:39:57 -0500
Message-ID: <20261208174002.1861453-2-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208174002.1861453-1-alexander.deucher@amd.com>
References: <20261208174002.1861453-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F4:EE_|LV3PR12MB9095:EE_
X-MS-Office365-Filtering-Correlation-Id: 187d6a37-0bb9-4326-58f4-08df55525221
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|23010399003|376014|82310400026|22082099003|261102123227099003|261021123027099003|261021121427099003|56012099006|10067099003|261026121527099003|18002099003|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info: mS2HZQKeCmv5RTBJXkYsloyxLF7ZzDxg5eeNaAfTDPKe75Wua/Kyvmo3KsdWW7QTMzs/TvcTnqQemchaH05/UtSb6CKA+MLHABY6oMtHnoooiW+t1feeGyw2OawKDsIIOcCrvHIiaKV99GdQOw/TwObdfheuOSBZwENf77qqkkay46GpWCo75yHksyMvbNpZBOyMDijS6+3ampavbg1fyhEQoJZdygPO/oVHhZ7nUpCEecPIusy5B7sL4QjtTEU4M1QlEtjzNneQ0Ht8vPHhI9abSjLAYteveZs1QfZAUMmcfh+QYTKFo2Xu+PgyjuSjcjvf3zV0oHXnqDGDXrnGBJLZ/BO1g6TVBTlRVIPd13squC1daK5O78Z00B1PscAoz1egpTMavPv76qgtmK++VM0XRR8jnavlg1vQgAiMiBzQgrjPXuIedTJ0EcGNU5mGva58kkDhJJIDjGuRb/IcpZAwbgRkIJxwmWANoffjI2CiVf9LIWCfkeU5V75KAx1YxxUvgOPb4wdg4ifjXJSca0AJUUTMI0rKlH1/knSBCW1gBzhNp6/UMc/rmhr2IJOxzyvJ9pD40lNc0ltOuQM3TY96NCGUF/+6icEqXCoj7LK1uxvE+kD2NuBHoCIVPtmpjBMeVzm40ghxg5lrDbxCqi9QQuF+9EIzR98ISUNYIjOfExk+rf6bvhNEQiN2FcemRi7iUdmYvt+74kz56WTRsQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(23010399003)(376014)(82310400026)(22082099003)(261102123227099003)(261021123027099003)(261021121427099003)(56012099006)(10067099003)(261026121527099003)(18002099003)(11063799006)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: QQveXZim8daglnBtZgzO8mR1/sWZeDaQv2OUzfGG0olLGcW6GQ+ouQYo0qx89Z800xFHm+fANk/BBVDDXV0Fi23rHBSJdJ5K5G/23Zyh1kvdsAzp92A1s4AcXCxkaQ2IG9GbLYZHbOjgScxkScBUYqT/X/yb78+Q/eNwocWNNhdTlxBe2bKzOsSl0YjVt1TcE0i1481psK0+sz0aGrw3SQwR5RZX9fLDsnOBT0vemluB4ZCZEnPNciV5AVGRoiD+UPVUPtgXH4rVsioVF3oJ8hd1x5ma8FuSWBaIJriA+Auv4uHZpRlTRkQBx+esGbSibY0GxgF/KazxZ0UB6SBUQmEZdJk3JNhL5994Pkor8nSJDkyv2u+pYcqI3+ZiV/0NF5kwZdvQKvl8bJOy4znNuha1ZpT+esGIupVykA0GYosM5t9nib5tgEpRz/jou2zL
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:40:16.3054 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 187d6a37-0bb9-4326-58f4-08df55525221
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL4PEPF000003F4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9095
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
 drivers/gpu/drm/amd/amdgpu/sdma_v5_0.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v5_0.c b/drivers/gpu/drm/amd/amdgpu/sdma_v5_0.c
index 1a1427d2dd20e..883f558eb79dd 100644
--- a/drivers/gpu/drm/amd/amdgpu/sdma_v5_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/sdma_v5_0.c
@@ -932,6 +932,7 @@ static int sdma_v5_0_mqd_init(struct amdgpu_device *adev, void *mqd,
 {
 	struct v10_sdma_mqd *m = mqd;
 	uint64_t wb_gpu_addr;
+	u32 tmp;
 
 	m->sdmax_rlcx_rb_cntl =
 		order_base_2(prop->queue_size / 4) << SDMA0_RLC0_RB_CNTL__RB_SIZE__SHIFT |
@@ -942,8 +943,9 @@ static int sdma_v5_0_mqd_init(struct amdgpu_device *adev, void *mqd,
 	m->sdmax_rlcx_rb_base = lower_32_bits(prop->hqd_base_gpu_addr >> 8);
 	m->sdmax_rlcx_rb_base_hi = upper_32_bits(prop->hqd_base_gpu_addr >> 8);
 
-	m->sdmax_rlcx_rb_wptr_poll_cntl = RREG32(sdma_v5_0_get_reg_offset(adev, 0,
-						  mmSDMA0_GFX_RB_WPTR_POLL_CNTL));
+	tmp = REG_SET_FIELD(0, SDMA0_RLC0_RB_WPTR_POLL_CNTL, FREQUENCY, 0x100);
+	tmp = REG_SET_FIELD(tmp, SDMA0_RLC0_RB_WPTR_POLL_CNTL, IDLE_POLL_COUNT, 0x40);
+	m->sdmax_rlcx_rb_wptr_poll_cntl = tmp;
 
 	wb_gpu_addr = prop->wptr_gpu_addr;
 	m->sdmax_rlcx_rb_wptr_poll_addr_lo = lower_32_bits(wb_gpu_addr);
@@ -953,8 +955,9 @@ static int sdma_v5_0_mqd_init(struct amdgpu_device *adev, void *mqd,
 	m->sdmax_rlcx_rb_rptr_addr_lo = lower_32_bits(wb_gpu_addr);
 	m->sdmax_rlcx_rb_rptr_addr_hi = upper_32_bits(wb_gpu_addr);
 
-	m->sdmax_rlcx_ib_cntl = RREG32(sdma_v5_0_get_reg_offset(adev, 0,
-							mmSDMA0_GFX_IB_CNTL));
+	tmp = REG_SET_FIELD(0, SDMA0_RLC0_IB_CNTL, IB_ENABLE, 1);
+	tmp = REG_SET_FIELD(tmp, SDMA0_RLC0_IB_CNTL, SWITCH_INSIDE_IB, 1);
+	m->sdmax_rlcx_ib_cntl = tmp;
 
 	m->sdmax_rlcx_doorbell_offset =
 		prop->doorbell_index << SDMA0_RLC0_DOORBELL_OFFSET__OFFSET__SHIFT;
-- 
2.56.1

