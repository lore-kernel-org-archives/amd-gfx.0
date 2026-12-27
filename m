Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C29AD606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 17:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=39KrLbIP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D895110E077;
	Sun, 27 Dec 2026 17:38:36 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012040.outbound.protection.outlook.com [52.101.48.40])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0CE9B10E077;
 Sun, 27 Dec 2026 17:38:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cmvVa8QA2NPEXDJHtPVi3yuICDV+GEziX705svJ7yoKCVx8eU84bLow+QvfCXBII5s+NT2lrI3ausYIkTAe3+5rDeHTd/NDNVYJLNExzL6XGsdfyshUD721ozbzERh0KBbw77laKpNvOIdtiTGF6QKCURoNXEnCt8r4+b+WOIRyaqoUhlU5rgzmtl/R7gZnDgkm9efRLsy7lKkNwErofm6+65TkKNRl1Rn3ys2AMZUTklmmgYggHusZbYzfMcGaOcxlwo3lLJIYhexH03xyFl5hc5FexCggJ3Z33kAlum7ow5YMJwqKMGIei43wv+cr43j3fN8CP5seuQVA2tOx47Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wx9nvNMqs65+/iAnHIoBHpPnEtkgmATbP5EjThL9DM4=;
 b=Tj7TA6hciUKIt1QAoK9Pj7DpEmPqpLBPLblGK3s8pSmjp1+UoXxWFZr007YXINzebIJ1x5rwZd2Xc6S6H0tkL8HDV3fHutxmAvp8Nloi/eJ0rjqwqY07Z7fDkbXYqHknIIwZglySoksvKZnULKkmNbM7Yww5DAkMFk9DG7nqHHD97JE5x9bC8a5zXWbIEKLoi9hvWaMZ+yEqH8d/XJJyfXs8epdzC/JLw+tSCWBWEXZtnZnk2a8vvTSD5JF6fZfKLRZ69UxCTCS4mLMZTQFdkSxUSSPApaCrZ/1ArgicQHXUna4gE3AqDgsd0SOCq6LFhQA0iDtT2mFVzuCzArjjkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wx9nvNMqs65+/iAnHIoBHpPnEtkgmATbP5EjThL9DM4=;
 b=39KrLbIPJTIr2lM41ZccV8aExQkpwkudYwthdlmtxC3mYx94xH0k/lCizS1O6nA6OBnWhKDzpy8dA12m5FtON/9n6cLyK4mmrQHnlnqVZXbAfLjs7yonSBvfUWmQoJKz6YmFLdq8kAvLkOESyRwP4xWMmXK2dzCIvvfu+WxrYps=
Received: from PH8PR02CA0014.namprd02.prod.outlook.com (2603:10b6:510:2d0::6)
 by CY8PR12MB8244.namprd12.prod.outlook.com (2603:10b6:930:72::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 17:38:26 +0000
Received: from PH1PEPF00062F29.namprd02.prod.outlook.com
 (2603:10b6:510:2d0:cafe::71) by PH8PR02CA0014.outlook.office365.com
 (2603:10b6:510:2d0::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Sun,
 27 Dec 2026 17:38:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH1PEPF00062F29.mail.protection.outlook.com (10.167.243.58) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Sun, 27 Dec 2026 17:38:25 +0000
Received: from arun-X570-AORUS-ELITE-WIFI.amd.com (10.180.168.240) by
 satlexmb10.amd.com (10.181.42.219) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 27 Dec 2026 11:38:21 -0600
From: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
To: <matthew.auld@intel.com>, <dri-devel@lists.freedesktop.org>,
 <intel-xe@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>,
 <amd-gfx@lists.freedesktop.org>
CC: <christian.koenig@amd.com>, <alexander.deucher@amd.com>,
 <joelagnelf@nvidia.com>, <Pierre-eric.Pelloux-prayer@amd.com>, "Arunpravin
 Paneer Selvam" <Arunpravin.PaneerSelvam@amd.com>
Subject: [PATCH v6 2/2] drm/amdgpu: clear only the dirty ranges of partially
 clear blocks
Date: Sun, 27 Dec 2026 23:07:16 +0530
Message-ID: <20261227173716.2897676-2-Arunpravin.PaneerSelvam@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227173716.2897676-1-Arunpravin.PaneerSelvam@amd.com>
References: <20261227173716.2897676-1-Arunpravin.PaneerSelvam@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F29:EE_|CY8PR12MB8244:EE_
X-MS-Office365-Filtering-Correlation-Id: 4fa4a895-f182-43c9-84e8-08df644035e7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|261223233116899003|22082099003|18002099003|10067099003|261021123027099003|261022105027099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003|261009223027099003|6133799003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: YUFco1Dx8H+kZ++oUdl9uMIAXXEVFYDZV8djFcvEz1Kt/RktPH8HkWoCEy5F0QYdtUf0CIrfj8HFXWCNgvmISTBo4duRtqDexVv/xbBR6rW7BF9gtX+qXHbVs3vHBo55wNNVeejjxyvmg97vRQxMkfYak6Lbe5HQjpWsDZRXa9I7wje54ZgKITTGfJyqmkv4IHdh5FgDmZ0ZhgCztaI7ZSNpdnAelR9wRMk+SIsVf+wjijvXOxZRir6z0ABuA2aOm267l4cE+KAdizzwAs5ZUap9xYhsxZk9gNnmH1Z92bbt7WcB3lJapaBoob9D9luI5ZRE+vrd5vR+R+q73NSL/DBlf8OkTYM/bf4P5KXViBhP6qo2skaZUU5hAJVDXptzvD8GBd2AnCzBC/0vRQwng9Txgx8RDkqr7kJ+Kq+3296QDgz+qmRF9uJmPH0qI85Uo8TNTHXdtwxbhH0EyC9eZlHQfsoI4vwcBFbgpARSgVDtZfBphevOXx8bOSK3l30bAtGWumYjGOJJIoFx0gvCEGfmsOJ1BM3DNqTkLFmLXOIZqUpS4lsZTHwc8qA+p6xIgXdZ1z0xvx4ypfmwwvvkgiiC32nffdTh1VeNCHuVN+xCVPBGHJnLZxOFICVe9DdkrAFpthFyFYpqOPoDNE9MheD7RhGeJWtPrITrqZLgDitBNwNPU1IYbUY7iCrrHg1TiGrpZMGcttozUioNHh/dfA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(261223233116899003)(22082099003)(18002099003)(10067099003)(261021123027099003)(261022105027099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003)(6133799003)(5023799004)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: uqYSdjynP+YrMsGH4DyMxzNuCiS2xHfLLv7l9POLBz51/bx3sIi/+FEtAsb3JAUBX3skFLUvLJ8AGbOpz41VcWoXY9daMDvGjgm5J4c1Uw7bJWuNfROyfv60ARU7Hn/3is1bs3Z7cieA3EAVa4tt2YWNyx/bECwv64zMACflJipgyzfbP3YadMbKKcYferYZRaX6+Z/+Ee7vkZ5dhVFvroi9lh0CMdDNVA7uPvh7zn7VmUmG9mC3AESWpWY7PXs90an5Bxl6hhkThni5uwqoAa93sBmdOlPxNhfg/8S2KqjWK/9QDM7dQuHaJpdk9cZMtCwxmyeixOdFGjQqgX/od/kv1HeEvLJDAPoB8DTDz2cXNelwsTmNJPGhWE2884g6TCahT45NUnI12sCwwZMnGkU16pzCHJwSaxkALk81Vp6U0hndt9TdN87EMcmXhE3W
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 17:38:25.3827 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4fa4a895-f182-43c9-84e8-08df644035e7
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH1PEPF00062F29.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8244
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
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

v5:
  - Free the dirty ranges on null moves into VRAM too (sashiko).
  - Free the dirty ranges after dropping entity->lock (sashiko).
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
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c      | 162 +++++++++++++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h |   9 ++
 2 files changed, 159 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index 30ec5cb9ddf5c4c..9d14faf99d3561e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -549,6 +549,9 @@ static int amdgpu_bo_move(struct ttm_buffer_object *bo, bool evict,
 
 	if (!old_mem || (old_mem->mem_type == TTM_PL_SYSTEM &&
 			 bo->ttm == NULL)) {
+		/* Only BO creation (no old_mem, no ttm) clears new_mem */
+		if (new_mem->mem_type == TTM_PL_VRAM && (old_mem || bo->ttm))
+			amdgpu_vram_mgr_free_dirty_ranges(new_mem);
 		amdgpu_bo_move_notify(bo, evict, new_mem);
 		ttm_bo_move_null(bo, new_mem);
 		return 0;
@@ -641,6 +644,10 @@ static int amdgpu_bo_move(struct ttm_buffer_object *bo, bool evict,
 			return r;
 	}
 
+	/* Moves overwrite new_mem without clearing, so drop any dirty ranges */
+	if (new_mem->mem_type == TTM_PL_VRAM)
+		amdgpu_vram_mgr_free_dirty_ranges(new_mem);
+
 	/* update statistics after the move */
 	if (evict)
 		atomic64_inc(&adev->num_evictions);
@@ -2652,6 +2659,108 @@ static int amdgpu_ttm_fill_mem(struct amdgpu_device *adev,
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
@@ -2672,6 +2781,9 @@ int amdgpu_ttm_clear_buffer(struct amdgpu_ttm_buffer_entity *entity,
 			    u64 k_job_id)
 {
 	struct amdgpu_device *adev = amdgpu_ttm_adev(bo->tbo.bdev);
+	struct gpu_buddy *mm = &adev->mman.vram_mgr.mm;
+	struct gpu_buddy_block *dirty_block = NULL;
+	struct gpu_dirty_range dirty = {};
 	struct dma_fence *fence = NULL;
 	struct amdgpu_res_cursor dst;
 	bool vm_needs_flush = false;
@@ -2685,7 +2797,7 @@ int amdgpu_ttm_clear_buffer(struct amdgpu_ttm_buffer_entity *entity,
 	mutex_lock(&entity->lock);
 	while (dst.remaining) {
 		struct dma_fence *next;
-		uint64_t cur_size, to;
+		u64 cur_size, to;
 
 		if (consider_clear_status && amdgpu_res_cleared(&dst)) {
 			amdgpu_res_next(&dst, dst.size);
@@ -2695,24 +2807,50 @@ int amdgpu_ttm_clear_buffer(struct amdgpu_ttm_buffer_entity *entity,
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
+		} else {
+			r = amdgpu_ttm_map_buffer(entity, &bo->tbo,
+						  bo->tbo.resource, &dst, 0,
+						  false, &cur_size, &to,
+						  &vm_needs_flush, false);
+			if (r)
+				goto error;
 
-		dma_fence_put(fence);
-		fence = next;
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
 error:
 	mutex_unlock(&entity->lock);
+
+	/* The BO owns its dirty ranges, free them outside entity->lock */
+	if (consider_clear_status &&
+	    bo->tbo.resource->mem_type == TTM_PL_VRAM)
+		amdgpu_vram_mgr_free_dirty_ranges(bo->tbo.resource);
+
 	*out_fence = fence;
 	return r;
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

