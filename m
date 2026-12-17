Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE3A606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 10:18:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tt7keC/s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B898112F08;
	Thu, 17 Dec 2026 10:18:21 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010037.outbound.protection.outlook.com [52.101.201.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 726C210E98B;
 Thu, 17 Dec 2026 10:18:09 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xLN6Fhn7T2loPL5/XFbj3bw870x986B4kGt3VskwffahJInSrGEE2qtu4j5cKlWH62iYzjDPYnCUYYBdRDlLl3hqSiO7ARAyzsSQZteJjYNLdM/L6MbvcXwyRymEvDlwj2hHPAdRNts81Ns+AYDyMa0RLmVKEErpuR3y1dBBZ2QvKZTFG4FX4Dw3wlZ6mgqKqUMZCn0JFtdsVjiMC8pFl+/sxPiOg3LYuxOHm2R4LHs6PjPhAM4wgrQWSyLKers+KiBmHVzGkqtt6qjYINx3LKT3MIGkCANhdPmUp9SQqP6Pw27dl818RiNoGCjR0F6b8iosWy18KZtWkG5LgMnWAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8gnB2IsAzJ5V4BobZbfoGtJfOwyxKRU1F6oNEN3Hy9c=;
 b=YXGsUQfseUIRmwZ0kIdTuXndOG9q7iheaodZfVEgnLBDyaeeC/+SYnxW+Wc2Y577wKEoYgwSB7CHJB1QDwSyV/etMVKgqpcXZ9wJE087XGmlE3d3a4C5PkfSM1MrONJbWJfC7d98QtJmCFcKZ+TJCQN4rIL7VJQgsEE1egWipBmtaiOQHBSMpX/EBKcy6mJE9CAeSEJPjvmGWpbet7/ptHXQ9QQ9crH8y4doiMfO0wmdyKqt95fcxUetMa6qqVtiwx4Q7g9TK/SheLj70uThn7ndrQMO8zd2my0ahdBls0fAhKKaHDp5TOlbZYBcg3jU4137Vpiw5mInUiFExZ9Rhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8gnB2IsAzJ5V4BobZbfoGtJfOwyxKRU1F6oNEN3Hy9c=;
 b=tt7keC/sx1aY88D4Gb9rP+kuBCrLJ6xUKAb4Gj6nIiTh/5GqyBhnwFCYu3+OHOnbTH7wwqF7qHuvjL0nEgq8pJ6DDZ6tnk2hMv7JtyyPt1U6iuBmgHn+Byw4m4Dd9dZ0YvBHbXfGGWgYciGZ3mzZWkruKEOxIANhS6wJSLulHP8=
Received: from CY8PR02CA0005.namprd02.prod.outlook.com (2603:10b6:930:4d::9)
 by IA1PR12MB8287.namprd12.prod.outlook.com (2603:10b6:208:3f5::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 10:18:05 +0000
Received: from EA8PEPF00000006.namprd05.prod.outlook.com
 (2603:10b6:930:4d:cafe::4e) by CY8PR02CA0005.outlook.office365.com
 (2603:10b6:930:4d::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 10:18:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 EA8PEPF00000006.mail.protection.outlook.com (10.167.249.229) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 10:18:04 +0000
Received: from arun-X570-AORUS-ELITE-WIFI.amd.com (10.180.168.240) by
 satlexmb10.amd.com (10.181.42.219) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 17 Dec 2026 04:17:59 -0600
From: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
To: <matthew.auld@intel.com>, <dri-devel@lists.freedesktop.org>,
 <intel-xe@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>,
 <amd-gfx@lists.freedesktop.org>
CC: <christian.koenig@amd.com>, <alexander.deucher@amd.com>,
 <joelagnelf@nvidia.com>, <Pierre-eric.Pelloux-prayer@amd.com>, "Arunpravin
 Paneer Selvam" <Arunpravin.PaneerSelvam@amd.com>
Subject: [PATCH v3 2/2] drm/amdgpu: clear only the dirty ranges of partially
 clear blocks
Date: Thu, 17 Dec 2026 15:47:36 +0530
Message-ID: <20261217101736.2110845-2-Arunpravin.PaneerSelvam@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217101736.2110845-1-Arunpravin.PaneerSelvam@amd.com>
References: <20261217101736.2110845-1-Arunpravin.PaneerSelvam@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF00000006:EE_|IA1PR12MB8287:EE_
X-MS-Office365-Filtering-Correlation-Id: e83c450d-89b3-4bf1-758d-08df5c2709f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|5023799004|56012099006|11063799006|261009223027099003|6133799003|22082099003|18002099003|261026121527099003|261102123227099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|10067099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: EHX8tpNnA6KUV0ajp881R/u4D7L/pJEj9pcRHbSQJL+Jl33Y50DUqnKFC64QFQ2aHPMRA/X8kaYhancyQNbNylW0utsnXAoaN3PgCmlXzUcuF3E9LLLYLvl+pMuerWrTaphd6PRYhkV9u05AlBw0pjQKBymyzBNLUESTjLSCHwEHx18riBRWFOhDHUSOERVlP5+EHWnrBSUALvwRhZk6wncx6PjoGdQwNmYom94ZWhntIq/DTPtuvEvS6lk3D37lCzU1Ydk7HDi3vyS7uV/KuvfND6FnfbxqA8zYLGAceJkI2bta44cyLa3LU+6SDmxWw2tjgpJ1mNUld3A/V4kNwzAy86kVbYQOW5RvdVgoD5LMT0WrOgQnnZEGnLE4rDZRyjM9lnKAlPpZZzMq8al8HqMhAcuNPowKjKjsEaUSTt+pm/NVpDIo/8vRu5w1+fVoLtpbY0Lm2AGDdv8zy3lYMA6vZ4f2SPlEyTr3EKx5Eqpba6R5aEH76+btYMH3c43+9cIrtMU7NY4AdyiGHSIIfTMVVT9nL+pZd16nCleQAKbrnsU7BbsKIK5CviWU0xiItWDODt1/jKgbn10tKqHsBmBLB8pKbxejnlvifULR4BS+0tz2D5Bgraari6dgA3F5TO0AgS90wJE9rMdsAfyt2VO6Vo6ELVC22yfWSEqrq0i0Ug2ywlTG6dJTBkSOUixWjlzAcK0kAWpLLK3M9ylFRQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(5023799004)(56012099006)(11063799006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261026121527099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(10067099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: YXLXtPkwYUSXxE/zgVFPS0vkopvDubmXyCOjV4KSrF+KEVMgErsVpXlx1r/8W5wKBVRiB7QMQkLuhzq0Zm21A4P7oZxEiMPC6DLUwi5qUhnuv7PF0y1MpHPd5ehsIrTr65J2vD6eO5nT9yi6DNaWrPJfN8Phsvhzdz8z9hk6TKhMDloNqRRfeCK5DWFjLLiFs8EP79TbNMBCrsejK7aBWRig0K+LWrdRLpizQq7F8xWZRIyLKX4zvDeFPHL+BiAlQExxAiQSi5PY+YaBs0Kdw3q7d4D+uHg1Q6prKXz0E6Rrs3AwoNMTXjJb6AJy5ycjsE9GdKIowgAIbFS8g3/HDoplBN9wNt2TdmCpGbpBC8SkAquWfukyVDUX7QiZsfigRwuUn38laANnTPc2XasFk2E/hGRGzkXAPZ2zpbT3G6zTCiiG4SXqSXPp2phew0kM
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:18:04.9619 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e83c450d-89b3-4bf1-758d-08df5c2709f9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: EA8PEPF00000006.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8287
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
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c | 155 ++++++++++++++++++++++--
 1 file changed, 143 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index 30ec5cb9ddf5c4c..898803813fa1f91 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -2652,6 +2652,108 @@ static int amdgpu_ttm_fill_mem(struct amdgpu_device *adev,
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
@@ -2672,6 +2774,9 @@ int amdgpu_ttm_clear_buffer(struct amdgpu_ttm_buffer_entity *entity,
 			    u64 k_job_id)
 {
 	struct amdgpu_device *adev = amdgpu_ttm_adev(bo->tbo.bdev);
+	struct gpu_buddy *mm = &adev->mman.vram_mgr.mm;
+	struct gpu_buddy_block *dirty_block = NULL;
+	struct gpu_dirty_range dirty = {};
 	struct dma_fence *fence = NULL;
 	struct amdgpu_res_cursor dst;
 	bool vm_needs_flush = false;
@@ -2685,7 +2790,7 @@ int amdgpu_ttm_clear_buffer(struct amdgpu_ttm_buffer_entity *entity,
 	mutex_lock(&entity->lock);
 	while (dst.remaining) {
 		struct dma_fence *next;
-		uint64_t cur_size, to;
+		u64 cur_size, to;
 
 		if (consider_clear_status && amdgpu_res_cleared(&dst)) {
 			amdgpu_res_next(&dst, dst.size);
@@ -2695,19 +2800,45 @@ int amdgpu_ttm_clear_buffer(struct amdgpu_ttm_buffer_entity *entity,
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
-- 
2.53.0

