Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC2F606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 10:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3ad6JrK/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D80C10E2F6;
	Fri, 18 Dec 2026 10:41:57 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012029.outbound.protection.outlook.com
 [40.107.200.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC03E10E2F6;
 Fri, 18 Dec 2026 10:41:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nkVdQsNzVP9lFYz9eX7/76MngOp4uazO94MgejWUApDDKugtSuZYj2NTlDXXH1LdnYgTpi9ABFCEIvZral8PX82T3QQtSzfyEQ7u86gGAxb885JZBhYjzMPBN0LJ1glxvGDriYpj5sBszaMzeBJaYD5MrVOfCnMXaXc5hNaYAYVou0c+3Jf6Uh01U63rcpUhWvFgl5SwvKv0Mtl9ZJxjziVGJ6YSKUttnyFSTzR/RlvPyOjp+Tx3wQ3yZn5/yl/PP59AvvhTvDtwhVvv8fE+I0/F+domIa+ELEJpHxrGxvG0ggTzIcXw7q6uylyrCA6SGIy1pJQwbtEOcRjcNCCqfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KH3FxCOGwamPpxtKsMGVnhzwnSQfZfGBWVh0zY18P2M=;
 b=x9ZigsMyEPGYOE4rxCjozvwlNCPPX82N7FVE0kAYb1ZfwUHdxC8lypADBLMJExzAKLIQVgKtUVS475a+R8wgMhZR4hSS3kcM7ImGO9YrNTMZlnfMG6ek/ncvKGq8sOKwS+HJdiGQsoiHeymFgorCJAEsyqlF2pnGd1EEle6JXz6TQ5lRWOMEFzfx9w9pu7oB12rF7y30siRZrekUDMdJgLdL4tFX2YRnac+U8ltJq/Zk88jZtIyFZyjp4cIk86kMBkrNfVUbFFl4Dy7ZnRCW1iBLx32pIo0rbHY//XW+2ukwOiMUHLNYnl1s5sqlulF44WBW5mg2UVQEZ5xb+AYaGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KH3FxCOGwamPpxtKsMGVnhzwnSQfZfGBWVh0zY18P2M=;
 b=3ad6JrK/ldjbn73+7ZD7GLDyq3beNDrlNEaLXmqGoPaLUYThRdpYHJlbKAQJaPOOHBpdGM/HX8YL00w6gVHIKhBBGuKKwgKjYSIfgPdiESKpz9tu1xSLl0wOA4fFoLW0fL7HNPh68gFhz1oZFxf0sVeIzFDRpCYHgnLKn6jY5NY=
Received: from DS1P221CA0014.NAMP221.PROD.OUTLOOK.COM (2603:10b6:8:451::15) by
 EAYPR12MB999181.namprd12.prod.outlook.com (2603:10b6:303:2be::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.4; Fri, 18 Dec
 2026 10:41:44 +0000
Received: from DSM2EPF0000000A.namprd02.prod.outlook.com
 (2603:10b6:8:451:cafe::63) by DS1P221CA0014.outlook.office365.com
 (2603:10b6:8:451::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 10:41:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DSM2EPF0000000A.mail.protection.outlook.com (10.167.23.4) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 10:41:43 +0000
Received: from arun-X570-AORUS-ELITE-WIFI.amd.com (10.180.168.240) by
 satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 18 Dec 2026 04:41:40 -0600
From: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
To: <matthew.auld@intel.com>, <dri-devel@lists.freedesktop.org>,
 <intel-xe@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>,
 <amd-gfx@lists.freedesktop.org>
CC: <christian.koenig@amd.com>, <alexander.deucher@amd.com>,
 <joelagnelf@nvidia.com>, <Pierre-eric.Pelloux-prayer@amd.com>, "Arunpravin
 Paneer Selvam" <Arunpravin.PaneerSelvam@amd.com>
Subject: [PATCH v4 2/2] drm/amdgpu: clear only the dirty ranges of partially
 clear blocks
Date: Fri, 18 Dec 2026 16:11:01 +0530
Message-ID: <20261218104101.2322000-2-Arunpravin.PaneerSelvam@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218104101.2322000-1-Arunpravin.PaneerSelvam@amd.com>
References: <20261218104101.2322000-1-Arunpravin.PaneerSelvam@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000A:EE_|EAYPR12MB999181:EE_
X-MS-Office365-Filtering-Correlation-Id: 4af09e54-148a-4be1-e6dd-08df5cf381ee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|5023799004|11063799006|261021123027099003|6133799003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: mTGxzcg9GdY22tEowCVgyc0UcE7anlW4xYvDxE41pZvyTYhw7ll41wV45vj3/iA/cgaHr4gTq1KNdUwg0xwtGCQ6ztDTr7KTklSWRIXuKkmT4PuqnOGcEJhyj15ARPFUOCDvw32PuST6oIdWLNf35y3/s50xVk61+Pt3qRsBZqeQrE+6SLK/X4yZizBbOxSfJtQP8gEgz1/K9U6DZ5j+SmRWdbmjmmOjKu7zLgDcuxygr00MBDvimwj17H3HNxWOKoGtSpV2rsYIYrD179L8l5oFnV7zhnIHXJqMsb98Kqe6N8AY9gwrjYpAJg+5iQZ/bAZeyKf2UajmJhz0DiGaAxfw2GESt3N0qzKt5Lxhjs5Ci3I54ErnjNHgAMytgrOrJwmg7Y2emPQSvy/AwbpuQOBm3FuoK3+tqTnhMK/JHdz9JDZPEVW/aNHO78vU9QK39QeNr3R2RqWwQImG5TlQU4PDueg/kfTX0sBlEWHyeOaClIfjXf4ZmZcXLzewaO7XT84p/5U3QAvztNyMU7gtRY9BAyj//fe2TXynnPUTKgDxpw2dTAY4kV16Ua3ykWebv2CDmZI1FD32333nxCgkNMC1akZpg41H7pTj/+kY5Q6WqPkMf372jaWAV5ZXv2y0i/wPIuzMINybAuMH2vbIZaM+iIChKMRI7Co+DUxwXVCzoCmnC578KsAxAywJcG9pghjpSRyw9GQzeXQyQZTwOg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(5023799004)(11063799006)(261021123027099003)(6133799003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261009223027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: kC4GQuQtVRWibeKrze40yZvD4IUbHqIYxOLATdhIYpwEuyfNVZj4zUdpGyApgrDNU3eVVnINriGDaU/3ibOjbe0NFCZ5jdITXWFFE36pqWzvSvaIHZDXyfukCawWv4T6aMsGZIq/aYXayOcR8N0jlwc9Omj2TPmZywwsYL57sAJ72f+lYd21GB08Zo2KMml9DtEjEUV0+w5QNZ2Oich3fTDpA20DARe/qjhfq58erAu6/dnPwFZzrd5DYLmC7O+RfFl1JDn+F6wCPcrkRTvU9DqxK2272K7ltBMdCe9uQwyIXAolX/beomVvlYpMDcyvrF2S8YL+eEDbPjzOGC7h7GQGAmlr/8UyvXxNxhDWz6cUlY3o0JiPi5AINIqobDmBPjFZaMTaKYsaOCKrcodvu+l0hjqBpeW9sSWlICsgpR8jFYkYYpiFdKtAivipOidd
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 10:41:43.5872 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4af09e54-148a-4be1-e6dd-08df5cf381ee
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR12MB999181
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A partially clear VRAM block is cleared in full, even if only a small
part of it is dirty.

Walk the dirty ranges with gpu_buddy_dirty_range_first() and _next()
to clear only those, with one job per 256MiB window, carrying the range
cursor from one window of a block to the next. If selective clearing
would take more fill packets than both one 256 byte IB pool slot and
filling the whole window, clear the whole window instead.

A move into VRAM overwrites the new memory without clearing it, so
free its dirty ranges once the move is done.

v4:
  - Free the dirty ranges after a move into VRAM (sashiko).
v3:
  - Floor max_packets at the whole-window packet count (sashiko).
  - Carry a dirty-range cursor across a block's 256MiB windows (sashiko).
  - Free the job if amdgpu_ttm_prepare_job() fails (sashiko).
v2:
  - Split out of the buddy patch.
  - Use gpu_buddy_for_each_dirty_range().
  - Fill the whole window if the packets do not fit in one IB slot.

Signed-off-by: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c      | 159 +++++++++++++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h |   9 ++
 2 files changed, 156 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index 30ec5cb9ddf5c4c..cc99ce257c77dd2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -641,6 +641,10 @@ static int amdgpu_bo_move(struct ttm_buffer_object *bo, bool evict,
 			return r;
 	}
 
+	/* Moves overwrite new_mem without clearing, so drop any dirty ranges */
+	if (new_mem->mem_type == TTM_PL_VRAM)
+		amdgpu_vram_mgr_free_dirty_ranges(new_mem);
+
 	/* update statistics after the move */
 	if (evict)
 		atomic64_inc(&adev->num_evictions);
@@ -2652,6 +2656,108 @@ static int amdgpu_ttm_fill_mem(struct amdgpu_device *adev,
 	return 0;
 }
 
+static void amdgpu_ttm_emit_fill(struct amdgpu_device *adev,
+				 struct amdgpu_ib *ib, u64 addr, u64 size,
+				 u32 max_bytes)
+{
+	while (size) {
+		u32 len = min_t(u64, size, max_bytes);
+
+		amdgpu_emit_fill_buffer(adev, ib, 0, addr, len);
+		addr += len;
+		size -= len;
+	}
+}
+
+/*
+ * Fill the dirty ranges from @cursor inside [start, start + size) with one
+ * job, advancing @cursor past the ranges that end before @start. If
+ * selective filling would take more packets than both one IB pool slot
+ * and filling the whole window, fill the whole window instead. @fence is
+ * set to NULL if nothing in the window is dirty.
+ */
+static int amdgpu_ttm_fill_dirty(struct amdgpu_device *adev,
+				 struct amdgpu_ttm_buffer_entity *entity,
+				 struct gpu_dirty_range *cursor,
+				 u64 start, u64 size,
+				 struct dma_resv *resv,
+				 struct dma_fence **fence,
+				 u64 k_job_id)
+{
+	const struct amdgpu_buffer_funcs *funcs = adev->mman.buffer_funcs;
+	unsigned int num_packets, window_packets, max_packets, num_dw;
+	u64 range_start, range_end, base, end;
+	struct gpu_dirty_range range;
+	struct amdgpu_job *job = NULL;
+	bool fill_window;
+	u32 max_bytes;
+	int r;
+
+	*fence = NULL;
+
+	base = amdgpu_ttm_domain_start(adev, TTM_PL_VRAM);
+	end = start + size;
+	max_bytes = ALIGN_DOWN(funcs->fill_max_bytes, SZ_256);
+	window_packets = DIV_ROUND_UP_ULL(size, max_bytes);
+	max_packets = max_t(unsigned int, SZ_256 / (funcs->fill_num_dw * 4),
+			    window_packets);
+
+	/* Skip the dirty ranges that end before this window */
+	while (cursor->start < cursor->end && cursor->end <= start)
+		gpu_buddy_dirty_range_next(cursor);
+
+	/* Count the fill packets, stop once they exceed max_packets */
+	num_packets = 0;
+	for (range = *cursor; range.start < range.end && range.start < end;
+	     gpu_buddy_dirty_range_next(&range)) {
+		range_start = max(range.start, start);
+		range_end = min(range.end, end);
+		num_packets += DIV_ROUND_UP_ULL(range_end - range_start,
+						max_bytes);
+		if (num_packets > max_packets)
+			break;
+	}
+
+	if (!num_packets)
+		return 0;
+
+	/* Too many packets, fill the whole window instead */
+	fill_window = num_packets > max_packets;
+	if (fill_window)
+		num_packets = window_packets;
+
+	num_dw = ALIGN(num_packets * funcs->fill_num_dw, 8);
+	r = amdgpu_ttm_prepare_job(adev, entity, num_dw, resv,
+				   false, &job, k_job_id);
+	if (r) {
+		/* job is NULL if allocating it failed */
+		if (job)
+			amdgpu_job_free(job);
+		return r;
+	}
+
+	if (fill_window) {
+		/* Fill the whole window */
+		amdgpu_ttm_emit_fill(adev, &job->ibs[0], base + start, size,
+				     max_bytes);
+	} else {
+		/* Fill only the dirty ranges inside the window */
+		for (range = *cursor;
+		     range.start < range.end && range.start < end;
+		     gpu_buddy_dirty_range_next(&range)) {
+			range_start = max(range.start, start);
+			range_end = min(range.end, end);
+			amdgpu_ttm_emit_fill(adev, &job->ibs[0],
+					     base + range_start,
+					     range_end - range_start,
+					     max_bytes);
+		}
+	}
+
+	*fence = amdgpu_ttm_job_submit(adev, entity, job, num_dw);
+	return 0;
+}
+
 /**
  * amdgpu_ttm_clear_buffer - fill a buffer with 0
  * @entity: entity to use
@@ -2672,6 +2778,9 @@ int amdgpu_ttm_clear_buffer(struct amdgpu_ttm_buffer_entity *entity,
 			    u64 k_job_id)
 {
 	struct amdgpu_device *adev = amdgpu_ttm_adev(bo->tbo.bdev);
+	struct gpu_buddy *mm = &adev->mman.vram_mgr.mm;
+	struct gpu_buddy_block *dirty_block = NULL;
+	struct gpu_dirty_range dirty = {};
 	struct dma_fence *fence = NULL;
 	struct amdgpu_res_cursor dst;
 	bool vm_needs_flush = false;
@@ -2685,7 +2794,7 @@ int amdgpu_ttm_clear_buffer(struct amdgpu_ttm_buffer_entity *entity,
 	mutex_lock(&entity->lock);
 	while (dst.remaining) {
 		struct dma_fence *next;
-		uint64_t cur_size, to;
+		u64 cur_size, to;
 
 		if (consider_clear_status && amdgpu_res_cleared(&dst)) {
 			amdgpu_res_next(&dst, dst.size);
@@ -2695,19 +2804,45 @@ int amdgpu_ttm_clear_buffer(struct amdgpu_ttm_buffer_entity *entity,
 		/* Never fill more than 256MiB at once to avoid timeouts */
 		cur_size = min(dst.size, 256ULL << 20);
 
-		r = amdgpu_ttm_map_buffer(entity, &bo->tbo, bo->tbo.resource, &dst,
-					  0, false, &cur_size, &to, &vm_needs_flush, false);
-		if (r)
-			goto error;
+		/* Only clear the dirty parts of a partially clear block */
+		if (consider_clear_status && dst.mem_type == TTM_PL_VRAM) {
+			/* Carry one dirty-range cursor across a block's windows */
+			if (dst.node != dirty_block) {
+				dirty_block = dst.node;
+				gpu_buddy_dirty_range_first(mm, dirty_block,
+							    &dirty);
+			}
 
-		r = amdgpu_ttm_fill_mem(adev, entity,
-					0, to, cur_size, resv,
-					&next, vm_needs_flush, k_job_id);
-		if (r)
-			goto error;
+			r = amdgpu_ttm_fill_dirty(adev, entity, &dirty,
+						  dst.start, cur_size, resv,
+						  &next, k_job_id);
+			if (r)
+				goto error;
 
-		dma_fence_put(fence);
-		fence = next;
+			/* Dirty ranges are not needed once the block is cleared */
+			if (cur_size == dst.size) {
+				gpu_buddy_block_free_dirty_ranges(dst.node);
+				dirty_block = NULL;
+			}
+		} else {
+			r = amdgpu_ttm_map_buffer(entity, &bo->tbo,
+						  bo->tbo.resource, &dst, 0,
+						  false, &cur_size, &to,
+						  &vm_needs_flush, false);
+			if (r)
+				goto error;
+
+			r = amdgpu_ttm_fill_mem(adev, entity,
+						0, to, cur_size, resv,
+						&next, vm_needs_flush, k_job_id);
+			if (r)
+				goto error;
+		}
+
+		if (next) {
+			dma_fence_put(fence);
+			fence = next;
+		}
 
 		amdgpu_res_next(&dst, cur_size);
 	}
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h
index e581cbf52fcb971..72ca3c695be5fa7 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h
@@ -89,6 +89,15 @@ static inline void amdgpu_vram_mgr_set_cleared(struct ttm_resource *res)
 	ares->flags |= GPU_BUDDY_CLEARED;
 }
 
+static inline void amdgpu_vram_mgr_free_dirty_ranges(struct ttm_resource *res)
+{
+	struct amdgpu_vram_mgr_resource *ares = to_amdgpu_vram_mgr_resource(res);
+	struct gpu_buddy_block *block;
+
+	list_for_each_entry(block, &ares->blocks, link)
+		gpu_buddy_block_free_dirty_ranges(block);
+}
+
 int amdgpu_vram_mgr_query_address_block_info(struct amdgpu_vram_mgr *mgr,
 		uint64_t address, struct amdgpu_vram_block_info *info);
 
-- 
2.53.0

