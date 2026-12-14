Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D6AC606A327
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 16:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=u6hM8RuX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE3CF10F7CD;
	Mon, 14 Dec 2026 16:10:17 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013049.outbound.protection.outlook.com
 [40.93.196.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 574EA10F7A1
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 16:10:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DGiyCyZXWm8nGW6YYhMpHR2G0GJdqd41LVEHwg8fZXNA1aR+wQBClwhSrvRqRtBNAxyT2VFdmF4nPhnnanFEvE88bSEqU5Uu3hYg8YqoG0e18J6TlanwlH7aOo9+9QEO/NZYMRWETdQl2vBFomf/WelJrrQ8jcmajsNyP5PAMwUTyl+CU0P1McyQj4vrTreAYaI3oIEC25ojIkms4guPFMogHDUQlwzSSrVSelhWg7FSnm9Ukfz/fc/DbJUjiVFlmpt3sqoZX6wgTKpHlwhGsRvWJi+/S1wDZSOXvi+ets2v5Z8miM5lZstK3FvKA/ukFPiF0vaDFoizRLgO2Gz/xQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qzno6iBPKyut8KinyAVsDUCQ5O+tmU+Rq3C3XLv9404=;
 b=beT0FdEN6VQexeHtxJrCnMWYt49ihF3SeKVpFMAjd7ccR+qFnfeqM1GV3yxf/gZ/Z1wQu7R6NBfbFZImzHiDoQ3jdGX+pd86djwSAH2796+6hUlH7sdZFFzu0iDDfJEW+OjbL3uGvIUMzBitqjQpb5VnQ40xLWyKB1bO8Gy3sDr14zUMeEH8mHNMCfgrWf8HC+NhA5H7yPrQENbnS6Feexhn9sm9N8QDVOMZV8sOAjz0urFcxQHHd2JM3qJsZunoczLlnOEe6bgOmhSGBWTkbxtG6tRxxE6wW5swrcX13ZhRCWeNJqI/4t2Lax8gOpbrEXKCEmn0XymcdAtrJczSuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qzno6iBPKyut8KinyAVsDUCQ5O+tmU+Rq3C3XLv9404=;
 b=u6hM8RuX3DoKNriOqkHQgcNO3bcHRRdlsCgD4FPsV9rriHb3G43HxuDElWLfuH8PVbYRYlDkNvU0vKhjni3qjw2TSlKDs6XJXkzh6dqrA6BfXJL6G6rDRs6gcxPwqsCjat6hewhiVt8YH3vbeoDD5cqHt9Rwd7BTZeNQKfUljqw=
Received: from BY5PR03CA0014.namprd03.prod.outlook.com (2603:10b6:a03:1e0::24)
 by SJ1PR12MB6052.namprd12.prod.outlook.com (2603:10b6:a03:489::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 16:09:58 +0000
Received: from PH5PEPF0000002F.namprd04.prod.outlook.com
 (2603:10b6:a03:1e0:cafe::d) by BY5PR03CA0014.outlook.office365.com
 (2603:10b6:a03:1e0::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 16:09:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH5PEPF0000002F.mail.protection.outlook.com (10.167.243.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 16:09:58 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 10:09:56 -0600
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 10:09:56 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 3/7] drm/amdgpu/sdma5.2: don't access registers in MQD setup
Date: Mon, 14 Dec 2026 11:09:45 -0500
Message-ID: <20261214160949.11959-3-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214160949.11959-1-alexander.deucher@amd.com>
References: <20261214160949.11959-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002F:EE_|SJ1PR12MB6052:EE_
X-MS-Office365-Filtering-Correlation-Id: ae95b040-867e-4b41-4ccd-08df59fcb362
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: pZ+vgblN8pXp8lXMA9Ocpaw+RtOUpc2kJ7WAV5QfTaydcy+wHuthxRzQLWdvrNeD5Pcm37EX/ynmUN2/qoRpbPIxjig/f/ER92sKHWN0KKCp64l0PUr2UMlqOO5YIXIuC00JANgAtz9HFf3r+RLxTpw+ZvOlaAlVJqhM804NEuQstB35FEFd9a2GHjAlNXT1iwV9XZR5z387ouFoiBVxELy8JmkWGsBEgRuljIKN/R3jai8kuuJnVCpAal4vUEqKyDPC8Z3cwfoPk4EkvNsvkxuKkamP9nXBp7wGyuwevzbmA0vHHIRgOQrvJCaLwP0Pz9l7zC9zxUifV9r+3ya3YoRh8ukaNbZA0B1LR4JQI3Yx0eQjNTBSSrb004vcEqelbfUKfXJpPEqp770hwrxPdhnipAzQ1N7/Is3NXY8pDwg3hgQIioTp4+BghAKlPjtPYm1H7/CDQzLx2SIIQg7Elc9WPUKZXqfReJeeH8d9gZsGHtTdLY78Yd/t4HSOIPsoCwu2AL3IOKIWj+4NBjxbq4VNMrkl+W5PTJ/8gBrsUJ9n1KVRuuf8aCvZGTDVsX+5TsfjF20+3xwY/9rovtU+2yt3T4kNOXOvHt6uGLYLKDOOBvAdeUHxDYTzhkeWxA+SMj7axXYgg6wjyglHhT4kqqziO4xs7IARhOiTttP+0Bx3gaJvj7GFPweps3igEt/ACeHCIVMMnUzb8j4uBKy9lw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DGM3D1E5khPeTTJVFZRSCsc0g+z0vVnNp9sGG8EZ8fog6ovhzjmvDj5We4hnRVvYZRFqLnUJ5qUqNxq0gqdhzGnx4bMfgMULyD3hb5hvAxnPXneBf7kyigBqaFm99RAKV4Kthi97XFGoaz2P0wnjXiSjF3jZHgC+WCsSRoMythBorH+oS4q/Pal9QB/p+MthEnrkjhuJKsnZ275cD2Xd/pLSCksk9I1xL9U6WOYi5ZbhgC2ut1V1yuODERztvtMliWyd8IR8AEU9NaFkIxSrfMJkZNJA8pEe1j4uJusjUmgS/H16PYKnOheI/AMDbGcV/JE9TyorNPtkdQt1KlHmng2EyYqBM0lMtVpAFfl4E+JhS3ggo9GcalK8+EvKlYgU2OqeO7G0a5/O5zx4BSj2zPRqB0sJ1LljBpkPJNSyyKw1B+XjRSGYW49GVOD8Bzdo
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:09:58.4984 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ae95b040-867e-4b41-4ccd-08df59fcb362
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH5PEPF0000002F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6052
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

No need to read the register state from the hardware, just
program the settings explicitly.  This could also cause
problems when gfx is powered off.

v2: address comments.

Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/sdma_v5_2.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v5_2.c b/drivers/gpu/drm/amd/amdgpu/sdma_v5_2.c
index b3692d22fb6ad..43fadfb1e8892 100644
--- a/drivers/gpu/drm/amd/amdgpu/sdma_v5_2.c
+++ b/drivers/gpu/drm/amd/amdgpu/sdma_v5_2.c
@@ -832,6 +832,7 @@ static int sdma_v5_2_mqd_init(struct amdgpu_device *adev, void *mqd,
 {
 	struct v10_sdma_mqd *m = mqd;
 	uint64_t wb_gpu_addr;
+	u32 tmp;
 
 	m->sdmax_rlcx_rb_cntl =
 		order_base_2(prop->queue_size / 4) << SDMA0_RLC0_RB_CNTL__RB_SIZE__SHIFT |
@@ -842,8 +843,10 @@ static int sdma_v5_2_mqd_init(struct amdgpu_device *adev, void *mqd,
 	m->sdmax_rlcx_rb_base = lower_32_bits(prop->hqd_base_gpu_addr >> 8);
 	m->sdmax_rlcx_rb_base_hi = upper_32_bits(prop->hqd_base_gpu_addr >> 8);
 
-	m->sdmax_rlcx_rb_wptr_poll_cntl = RREG32(sdma_v5_2_get_reg_offset(adev, 0,
-						  mmSDMA0_GFX_RB_WPTR_POLL_CNTL));
+	tmp = REG_SET_FIELD(0, SDMA0_RLC0_RB_WPTR_POLL_CNTL, FREQUENCY, 0x300);
+	tmp = REG_SET_FIELD(tmp, SDMA0_RLC0_RB_WPTR_POLL_CNTL, IDLE_POLL_COUNT, 0x40);
+	tmp = REG_SET_FIELD(0, SDMA0_RLC0_RB_WPTR_POLL_CNTL, F32_POLL_ENABLE, 1);
+	m->sdmax_rlcx_rb_wptr_poll_cntl = tmp;
 
 	wb_gpu_addr = prop->wptr_gpu_addr;
 	m->sdmax_rlcx_rb_wptr_poll_addr_lo = lower_32_bits(wb_gpu_addr);
@@ -853,8 +856,9 @@ static int sdma_v5_2_mqd_init(struct amdgpu_device *adev, void *mqd,
 	m->sdmax_rlcx_rb_rptr_addr_lo = lower_32_bits(wb_gpu_addr);
 	m->sdmax_rlcx_rb_rptr_addr_hi = upper_32_bits(wb_gpu_addr);
 
-	m->sdmax_rlcx_ib_cntl = RREG32(sdma_v5_2_get_reg_offset(adev, 0,
-							mmSDMA0_GFX_IB_CNTL));
+	tmp = REG_SET_FIELD(0, SDMA0_RLC0_IB_CNTL, IB_ENABLE, 1);
+	tmp = REG_SET_FIELD(tmp, SDMA0_RLC0_IB_CNTL, SWITCH_INSIDE_IB, 1);
+	m->sdmax_rlcx_ib_cntl = tmp;
 
 	m->sdmax_rlcx_doorbell_offset =
 		prop->doorbell_index << SDMA0_RLC0_DOORBELL_OFFSET__OFFSET__SHIFT;
-- 
2.56.1

