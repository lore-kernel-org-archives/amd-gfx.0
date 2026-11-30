Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CE2606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 12:11:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CfxpK8tG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 117B010EF72;
	Mon, 30 Nov 2026 12:11:06 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010057.outbound.protection.outlook.com
 [52.101.193.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B41AB10EF58
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 12:10:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sheCuvy5iUip0w6CeFJzz8T5hNr2I2Vg8LbLiYr9gABYizxUVU+KvavSDLyb4z0b6Ee769/E0WxzpEBwVEKi7Y6STaqj0nYRadY4jfCvv7MbrpgwW746RWzseHUnXMQNxdRseV3rFG2TLJDsOWkXjsAESPRjnuqpzQKvCmp59WBjyyXc+LRQ7HoFHaYjWET+EkMqkOnc9V70JOB9RKwW5TKRuKsqKXTnynm6fHJFAAEVTofuOJxCvXbk6VUa6NSz3Lg8Eb/59WGT5OlQBVj8Ofckrn0esc07nVrXM6atiklMvv9RjP/4YJLg/qtRxeKW4lrc9wUBzsi8XUga+GBYKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ORfEkJDexA5oq/6Y+LluuNkj4BkIKs9CT1tAJCgyDmE=;
 b=TWzeWAMDhM9O9z7zU6NtS5POYUb1gcdiVg+swzbUa6LY7sKwLac5TamowlAsiU16cdTIkJh9EowO6v0z/ZgRoxAUAt5oM8ADShnbvE20cjfwFx+IMPyF8y8FZ3GqRk0GkTLswP0X0xW6QXdrsGbdsL8Lp6X3kHb2Xh1Psf2wFZdjBk+iyu7Ef9VwY+d2cDTW3YzpUpFdzYVoQdA/mtosUuB8UgjlYZtkO+0AWw3peGSmBpBQ/biW7BsiivlNnl6CtZyNk9p3zRVwMLXBFBBwHo5UhyyI/IQ7AH6W4jh7iLp7oTgisGig8+os8hOeavWoPsCr6gRA0Hlo1gRtli3CPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ORfEkJDexA5oq/6Y+LluuNkj4BkIKs9CT1tAJCgyDmE=;
 b=CfxpK8tG8lmyGj2r23hvTNaJcYxIT34P8ZebvB5seMDFuDb8tAbdv1Z1YkmwfRU0zNdCgm79fabZXh2ygd/cVYVasZt0FTxWsvjFW12yunHAQIWRlL6xWBAqeHbUwUF86GO3eNUgIOcIertEkZMrOcEI+MbFkP/24te6ZuDKVw8=
Received: from BN9PR03CA0475.namprd03.prod.outlook.com (2603:10b6:408:139::30)
 by BN7PPFA8145BD40.namprd12.prod.outlook.com
 (2603:10b6:40f:fc02::6de) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 12:10:53 +0000
Received: from LV8PEPF0000005A.namprd02.prod.outlook.com
 (2603:10b6:408:139:cafe::1f) by BN9PR03CA0475.outlook.office365.com
 (2603:10b6:408:139::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 12:10:53 +0000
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
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 12:10:53 +0000
Received: from arun-X570-AORUS-ELITE-WIFI.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 06:10:51 -0600
From: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
To: <christian.koenig@amd.com>, <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, Arunpravin Paneer Selvam
 <Arunpravin.PaneerSelvam@amd.com>, <stable@vger.kernel.org>
Subject: [PATCH v2 2/3] drm/amdgpu: Reset cleared state of free VRAM after GPU
 reset
Date: Mon, 30 Nov 2026 17:40:47 +0530
Message-ID: <20261130121049.26541-2-Arunpravin.PaneerSelvam@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130121049.26541-1-Arunpravin.PaneerSelvam@amd.com>
References: <20261130121049.26541-1-Arunpravin.PaneerSelvam@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005A:EE_|BN7PPFA8145BD40:EE_
X-MS-Office365-Filtering-Correlation-Id: c9982949-280e-465e-a383-08df4edafb40
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|376014|1800799024|82310400026|10067099003|56012099006|11063799006|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: ZKrko8VjFCmDKNR5+HNWUp8Y7a+cjnF2Vb5pDPVRFiqOLAs7h0a77Vcz5UclAmdGicyJq/gA54e+tvIiRSO2o5KRw+Tq0aBn1aa1IeOxLeqil4z5YJgnQBT62J6UUyAY6Sx6/krGi46175xld1wrFFnR0hUjsWhqRJ9fLfI7Eicf2R7K7rfSpJxNEuP5bALI5yzPYhGJm/B0P0aj9NQkVVrhvwBvkgcXEtuzsEgOWR9YAiz4TuKd4vEeFJ0ajIN2M5U5Aee5014pWi8w7elVtB8Yg8q+NxhQQZP+xm5nW3avvi3HHtGQPfsrB5ny0nmGMuBkqquTTZ4g3UWHSDkVcc0YzbKksbPf/mikrJ7USlXtN/i4smTS3DnABR2yRleOXqCyXSWLswRs612JP6Pv1vjk9kRAP8wDiGWLhowvW0UVtd73kLN0w/N6WSu+uGfRMmoMK1GZiykl8WST1Iw7NpHv2MIv7JqWzdhl2qME53PB1Ky6ZqcxCWGNjqWmeQrwfsCJqbIDM3AEmKovOUDPylLyUTZ3LRN68BJczFps8XJsldmHjVelge2L7gENbTjpqLiah5rQpU3vhzH8fB4pAWWKYxg8uqB3rm4SIfMqPgcDtg+uDIe98KqQU1Zrpdn/MC+ceuPSUdvqP7dTsl8H2IspDr8MkPxDejQIoSDPS7tWnus3GCbgbwkHjlhR17ReDrVTfGwiA3u8M2q2z8HLLQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(376014)(1800799024)(82310400026)(10067099003)(56012099006)(11063799006)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Iu2VSw+Egc3tTJ9gtclHht+790lRnwmADOaxIkLA+DGkpdc9c3Ha7UMsJ9z84pIdlLFyYhoycbbvwQMdEQDy3bsjjaBeLJFIFMdI0OmTQc841wLfNNaqF6wknLUu4ZfMTqWssXeNot3nU2fRT+iuuJrFj4lQIx1EQ6OGpVlbpdocI1M8wscUL781CblpQHm/tQMhshsgsoamJI2korskDeTUubYN6Z1ZpwKlLdV/DBTg8MNESQe5WkhwgKCRGkhBhdECiP4XIG+GpCL7zfTipDMbU7S1ZGmteXfTj/dE0Ac7x0I5V+C+jx0w0Ft2aRBhVX4QlB6hb50/NkQpAoLjTVx3u5LXMu51lXWCC/pcpLebJrJ/ku0XNqqWB06Vqxq28kzTDttgWz1FwT1ALdl8Wwz0NflVWs659Af1u/hNrtU3D5OG1QOumoAmCnZ0UEaT
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:10:53.4378 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c9982949-280e-465e-a383-08df4edafb40
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF0000005A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPFA8145BD40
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

Free blocks marked as cleared can hold old data after a GPU reset, as a
pending clear may have been cancelled or VRAM was lost. Reset their
cleared state once the GPU reset counter changed.

v2:
- Split into multiple patches (Christian)
- Use gpu_reset_counter, set before job cancel and on any reset (Christian)
- Check it in free as well as alloc, so blocks cleared after the reset are
  not marked dirty again by the next alloc (Sashiko)

Fixes: a68c7eaa7a8f ("drm/amdgpu: Enable clear page functionality")
Cc: stable@vger.kernel.org
Suggested-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c | 16 ++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h |  1 +
 2 files changed, 17 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c
index 249f07f30951..d947e048952d 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c
@@ -431,6 +431,17 @@ int amdgpu_vram_mgr_query_address_block_info(struct amdgpu_vram_mgr *mgr,
 	return ret;
 }
 
+static void amdgpu_vram_mgr_check_reset(struct amdgpu_device *adev,
+					struct amdgpu_vram_mgr *mgr)
+{
+	int reset_counter = atomic_read(&adev->gpu_reset_counter);
+
+	if (unlikely(mgr->gpu_reset_counter != reset_counter)) {
+		gpu_buddy_reset_clear(&mgr->mm, false);
+		mgr->gpu_reset_counter = reset_counter;
+	}
+}
+
 /**
  * amdgpu_vram_mgr_new - allocate new ranges
  *
@@ -523,6 +534,8 @@ static int amdgpu_vram_mgr_new(struct ttm_resource_manager *man,
 	}
 
 	mutex_lock(&mgr->lock);
+	amdgpu_vram_mgr_check_reset(adev, mgr);
+
 	while (remaining_size) {
 		if (tbo->page_alignment)
 			min_block_size = (u64)tbo->page_alignment << PAGE_SHIFT;
@@ -652,6 +665,8 @@ static void amdgpu_vram_mgr_del(struct ttm_resource_manager *man,
 	list_for_each_entry(block, &vres->blocks, link)
 		vis_usage += amdgpu_vram_mgr_vis_size(adev, block);
 
+	amdgpu_vram_mgr_check_reset(adev, mgr);
+
 	gpu_buddy_free_list(mm, &vres->blocks, vres->flags);
 	amdgpu_vram_mgr_do_reserve(man);
 	mutex_unlock(&mgr->lock);
@@ -961,6 +976,7 @@ int amdgpu_vram_mgr_init(struct amdgpu_device *adev)
 	INIT_LIST_HEAD(&mgr->reserved_pages);
 	INIT_LIST_HEAD(&mgr->allocated_vres_list);
 	mgr->default_page_size = PAGE_SIZE;
+	mgr->gpu_reset_counter = atomic_read(&adev->gpu_reset_counter);
 
 	man->func = &amdgpu_vram_mgr_func;
 	err = gpu_buddy_init(&mgr->mm, man->size, PAGE_SIZE);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h
index e581cbf52fcb..da1efd0e26a1 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h
@@ -39,6 +39,7 @@ struct amdgpu_vram_mgr {
 	u64 default_page_size;
 	struct list_head allocated_vres_list;
 	struct dmem_cgroup_region *cg_region;
+	int gpu_reset_counter;
 };
 
 struct amdgpu_vres_task {
-- 
2.53.0

