Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19FF6606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 12:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EPb47HvZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A455A10EF52;
	Mon, 30 Nov 2026 12:11:02 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010033.outbound.protection.outlook.com [52.101.85.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5111510EF52
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 12:10:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ltrRnrRRphScNBLeJorgL5AvRIi/LoRA3KuI8JaGbiP9e2y5kCKhuqGqeFuBKTRtX7gxYY8U2IA1aVi+YDXLPmkWw4Y/O1mxh0gZK6gJvIuGJU/aF9txOXz1fxhypONu/n+q5swiLvsFmrN+Bxujkr2x/DqmReE4L1KeobsNxtvK8aDt/n729emnAmBQ8glmUXpFT4AIPOkoGe68UmM/zVf7VcTM+EiccJUW73k+opvfePo43SkmZyx0Clu4XDDkQXoI/J1rolUfmhljKqT3fSug4rV0RoTUyMu6kz+hJ7S4M7OUo0MfpK08tuNC7YUY94wf4i5AoeTC1Fafjqo6EA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TSIPAqQSd/mien0F0DY7Ljc6EFlyK5CY9StLLKLkUfg=;
 b=hG0bZz3Ql0VgZocriZapTLb7eFmJ/QHkkd/a/XDlaXKy6K76PohIonGXXpwwDsm73rEZ/U3Rwy1g0ebqgupy+OakoKuE2aukI4H5YteSPCUtJlZPp2TqnP5uxXQKji4HQtpyeEtyzkL7P0vEH8a3jR06KJeHgaPWlhfwmm13imNKGkkdL2d3TzEIPTu/oL4A/g5UVgDCYOV7obMHaqvrCMkUgvTXmewt7qUkN9aSD9W0nDbWvJGc4fgE2vAB/lHGfGS7fRnSkj55uXWBllIiaiKgTCS8iwzdRzOJfSLWA4Ft2x/Wnc2CylLMgXHOKZ2/6bzV70AM78G2PCbhXqhJeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TSIPAqQSd/mien0F0DY7Ljc6EFlyK5CY9StLLKLkUfg=;
 b=EPb47HvZFaJuop3Azd5iYBsZ046/xkswovjguRpCF59exocfRyU2pYPsntx1PwChc7NI8aRFMstpX+92sGt69O3qCqWhmWc5yFvj5Agufs7/9ro93PGh4MisVs0nvjcxow1At9vEWol0evw+oJjFzX+Xf1DSkwwY+oTrh6tszJU=
Received: from BN9PR03CA0476.namprd03.prod.outlook.com (2603:10b6:408:139::31)
 by SN7PR12MB6960.namprd12.prod.outlook.com (2603:10b6:806:260::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 12:10:52 +0000
Received: from LV8PEPF0000005A.namprd02.prod.outlook.com
 (2603:10b6:408:139:cafe::4c) by BN9PR03CA0476.outlook.office365.com
 (2603:10b6:408:139::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 12:10:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 LV8PEPF0000005A.mail.protection.outlook.com (10.167.245.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 12:10:51 +0000
Received: from arun-X570-AORUS-ELITE-WIFI.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 06:10:49 -0600
From: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
To: <christian.koenig@amd.com>, <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, Arunpravin Paneer Selvam
 <Arunpravin.PaneerSelvam@amd.com>, <stable@vger.kernel.org>
Subject: [PATCH v2 1/3] drm/amdgpu: Don't let clear jobs inherit entity errors
Date: Mon, 30 Nov 2026 17:40:46 +0530
Message-ID: <20261130121049.26541-1-Arunpravin.PaneerSelvam@amd.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005A:EE_|SN7PR12MB6960:EE_
X-MS-Office365-Filtering-Correlation-Id: 87f2e46c-a553-4246-3b44-08df4edafa05
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|261009223027099003|18002099003|13003099007|10067099003|56012099006|261102123227099003|261026121527099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: MvMAfJ6Njd96vIND1A5/9G+nH9rRDzp16P1grDX0D2xC0c6T1JicQyNYTUHdmUD1PR2q+R5DR0KfSEMTE/DjURM4SLadpHUFk7P+sjnkmoi5e0faVYpsa6JA1TUL8mLKd9HEs3sjYp2u/6OAMbL/giuL+pb9TnyX6ndsVm+TR++Yqh8MEQUXsuwpCCaebPM5Mh35XNcuSGli0+ToUSXOSRhy6S7q2X4ouDJnC6T2cm20gNPq4Eh3bzPvsAdg2DWT6qoAyuIQdIg46VyBaFMgX5pjVp8DCMGQsPu0AOco0v/NJVmUdIRjT9DHDhg3KyS5L5X37tkf2pyd6v9G13O/AkuYzGmaDJ2OGIwc75ZWlIUE1BijZ/HtEVd0RgBL3phLcKiZzuXrChvYjSm3jjNtFiKoTOGzUhKfEZCh1wQlSyAx74BpXaWBZPe+NphKj0uDlxTUhdDylSWxMsqIlkrC+heaPb51Uj82lJ4DSm4fySrHGDH9/7gxjfLGY6f9GjE3iJ/QXL6K4LyYLYjGqwoE9au2ijoap/YDjv/wdFSJXGXSpGeRR2yn7nBxhygQxhGvRnE0sxkauySDgnBk86NVyp5f/YK31wHPMM7nNIgBfZCa8MJ0UE7rtMO5PjkNo2+FjEK97cyZqz1/JS8mbva6Jw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(13003099007)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: TQW0Vr6pm1R217vDxLKSBrrAfUmi9OYmX/kffRPH08dOTX+swIrPPx/aXeZ2SkbrzMRTOyV8GkTmfWH4o35Z2tU5yO7MzMM8HQ+MNcQ3VtrsjQyFkq5BPpr0UCkNX6XXcLjvsOHD2tuOMaH5tXPKGs+05VGJchZdgwopWTE0/nz7lKqZHoLfdZ+CA7cWfPWwWBlf9GasB0uGFak5/jVBzaiVtPEUxEh9vQGON70DQoLdyCeTgt8EHVOzCi5CPbzcs5kTDzh/omDi/ktfcQZSJWA0wC7Nr4m3XQFss0pj9yoHcoMXizFEUsdWMbbIB60TzNLlYQBNvH+QMZEGaacYkzmITHM7ESVStAnyfyysQUctoZy1wzha0jdfjWTcAHYUTdXqCOUsI8n13IXSizLuuoFXPfdEbg4JvZQ8OvX7dx9eNJVPiA7lEMaBkO4GbH+H
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:10:51.3748 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 87f2e46c-a553-4246-3b44-08df4edafa05
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF0000005A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6960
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After a GPU reset, a clear job cancelled by the reset leaves its error on
the entity and every following clear job inherits it and is skipped, so
freed VRAM is no longer cleared. Clear jobs don't depend on the previous
job, so let them ignore the entity error.

v2:
- Split into multiple patches (Christian)

Fixes: a68c7eaa7a8f ("drm/amdgpu: Enable clear page functionality")
Cc: stable@vger.kernel.org
Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6141
Signed-off-by: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c | 8 +++++---
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.h | 1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c | 2 ++
 3 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
index 8689a3c933b2..b186b5b73de2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
@@ -391,9 +391,11 @@ amdgpu_job_prepare_job(struct drm_sched_job *sched_job,
 	struct dma_fence *fence;
 	int r;
 
-	r = drm_sched_entity_error(s_entity);
-	if (r)
-		goto error;
+	if (!job->ignore_entity_error) {
+		r = drm_sched_entity_error(s_entity);
+		if (r)
+			goto error;
+	}
 
 	if (job->gang_submit) {
 		fence = amdgpu_device_switch_gang(ring->adev, job->gang_submit);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h
index 18e788f0e790..1947d650cd7f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h
@@ -75,6 +75,7 @@ struct amdgpu_job {
 	uint32_t                preemption_status;
 	bool                    vm_needs_flush;
 	bool			gds_switch_needed;
+	bool			ignore_entity_error;
 	uint64_t		vm_pd_addr;
 	unsigned		vmid;
 	unsigned		pasid;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index d5c1d044403e..346e7be57fd8 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -2647,6 +2647,8 @@ static int amdgpu_ttm_fill_mem(struct amdgpu_device *adev,
 	if (r)
 		return r;
 
+	job->ignore_entity_error = true;
+
 	for (i = 0; i < num_loops; i++) {
 		uint32_t cur_size = min(byte_count, max_bytes);
 
-- 
2.53.0

