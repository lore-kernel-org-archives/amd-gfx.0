Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9161A606A32D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 11:16:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vN7ipXUD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 16642112193;
	Wed,  9 Dec 2026 11:15:56 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011028.outbound.protection.outlook.com [52.101.57.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0FE9D112197;
 Wed,  9 Dec 2026 11:15:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tpvXY4xAFpdXfTI03NBhJEJor8NOyEFs0E3pgs55PmWuPiV2eftYSO4hb/wEFow1bmdWXt/1ZQzyf9GzSu8wBDVtqfEuk2O3nS/UaN7Ib0RA1ZxW3iUeCEDx5Xig6p4hrI2I3Pgk9cyS/RyOBrT2kJSeELNgpoFIijefxM1bFmOgD339JgO66Qtw8N7mDvC7sWQL1H8XgS2B/Fgogga6eb9Cm+sLjq1uEUJGxFtr99qZKoIXlbsL1xv8Hye+NA8urJZLC4xgZjMVrUkuZl8VLwjX+s7P021xAMxfkTIM1zMvXkrgWompGJAlS+S06qpuh6Wqz3aIo6dT1GmORlqpag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=naSkyGQmGnBodKBOgxh5b5D1P58PZ+cCJ5zK1rvenAw=;
 b=pJTorcc7WPImt4hFMFH2bJN9B/CfkiROZATANj1ZKL6eQL+5dJ9ZxB9Cb/O3+fd3sOZDknwMmh1e12vUDd7bLHyYpirGm9Snsq4zOpyPvxxCPlCeI0v7+uSe5y9FVSUAZ5rnNBaH99ohZeD/+O/bYGtz0AyLBcvKICwm5Y5UEJRbmrSMzS56rF/MR3YBf0sXkEJLmfENHctxiHQfPq7fZhBZjreosHukQnQwSexPRTKDmk3CmMZ4R7Rfit2c/CSY3ze49VnDnb903xtY58kyCCYu/z08s6flguIHvLxxZakQaZP7KBEzlzzfF7Rwf5bm5zhuiwGwxRcFMS6zXBTsTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=naSkyGQmGnBodKBOgxh5b5D1P58PZ+cCJ5zK1rvenAw=;
 b=vN7ipXUDM6lKbQ/gCLXxba8Re95lYQyMBXGFegAXvOUHfsTDdrgfGSYypnGYSYVgkCRGVl50EynDevXN1ZaCU6T6HlfDzcAKDCDWxgE+pdvxFMA4S6SLa4cr1CSnaArFH7EWJlpO/naZpguosYZBzkUJra7kAieccvXMwsJbsEs=
Received: from CH0P221CA0032.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:11d::11)
 by MN0PR12MB6149.namprd12.prod.outlook.com (2603:10b6:208:3c7::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 11:15:42 +0000
Received: from BL2PEPF000352D7.namprd02.prod.outlook.com
 (2603:10b6:610:11d:cafe::2d) by CH0P221CA0032.outlook.office365.com
 (2603:10b6:610:11d::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 11:15:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BL2PEPF000352D7.mail.protection.outlook.com (10.167.254.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 11:15:42 +0000
Received: from arun-X570-AORUS-ELITE-WIFI.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 05:15:39 -0600
From: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
To: <matthew.auld@intel.com>, <dri-devel@lists.freedesktop.org>,
 <intel-xe@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>,
 <amd-gfx@lists.freedesktop.org>
CC: <christian.koenig@amd.com>, <alexander.deucher@amd.com>, "Arunpravin
 Paneer Selvam" <Arunpravin.PaneerSelvam@amd.com>
Subject: [PATCH] gpu/buddy: clear only the dirty parts of mixed blocks
Date: Wed, 9 Dec 2026 16:45:36 +0530
Message-ID: <20261209111536.253063-1-Arunpravin.PaneerSelvam@amd.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D7:EE_|MN0PR12MB6149:EE_
X-MS-Office365-Filtering-Correlation-Id: e2a91f9c-aafa-4dc0-7a29-08df55e5c35e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|11063799006|5023799004|261009223027099003|18002099003|261102123227099003|10067099003|56012099006|261021121427099003|261026140227099003|261022105027099003|261028144727099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: q0YDGACN0iHMAIpokf61NaE1AK3VFYl4+GslR7D/rcP6OMUC0M5hfJIiBR8eeRttDEM+izeOnbwAXkdtS425o0DLtjZF6A33JJfhZQ4XQkw2xOvt1vMT/E7eQ+X4nthA/WFZFPqcqf07dzYDMrnd+HFjbmxhXksYlr9Ds22ZHWOCa8jYkapDN0orOljvm2yJqATkTanMMKKtROF5hDbn2hDEUhb3jT+f+Gw8YnIY1fj11MsDNMEQELNUgyNLDycXxO7cQDpJTb2+WxH47LXXK4u2xy2bnITGFCjsiUvmVRQ9QPGbMXEatRjJVbEeHpTDc7g1LmCK4vB/C542EdTJv37PvYcqDbL6LGDSlLOkAqUARoCepA78yoj/hP/CRXncp4EBJnSDevgNtBs/ZyRvq+zB7uYj68tUyWXICi7Zc59gB1E2qIhx/EIDfEzxkvbY6dKelb2w/QwgiMl6+MpuCGqN6uA/9tfdzr5PeKZikTmThk98G1jx0/DdXmN2ycQIrs5Dbwcamsp9tt/ARcXxVMmYw85GepDJLgclF2fuNUAv0IyR7lMFe3fyKGmQ2BckOFGr7I6IezteFFstWY+eYeu5yA8RE6ijWY5HUFUhK8bRjMHgg13W1LR9ubMZixTc5IIv16Vtc4u8XnEdakcGa9tRrAeK/BuEx9j2/IHD5uS4c/kbunTIwvwp1eL2dRndG1kpUqTHnIigghkb4FOwLw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(11063799006)(5023799004)(261009223027099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261021121427099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hW3zu0DJHIXFr4dgaQGOeUxCG5csX5URTsTz6l2T1HdMwdKCjy6Rp2wFEOt/bTc2jYB21eySf0EckV+6Zg/F+7Gcb4okyPudxoOLyRPEs0jJ322jy/S5qp1IqtTBdw/Ms+2UoXsJUQmlH+o6uxmZOaK2GYbIhlfUtzByCLcFDkIOf+sIWlxTqwtwbTM49CL51cUgLylugrpvkApEsFNiZhHC9rTi5RyPTQDBdBTZDavEwG5wunDztoyXfueeNShVhTEv0sGCIdW+0Sq9s3aPPNlEHACiIg4rO5nOmYQdI4LjbGWMuFAgrsd1zTDgpPrEDuok+elKy0+GLf5veC3Rqau1igrR6JlM67IYnqp1S+uxlcelV6mGKI3puvhvsbUX4a/BPzfv1QFSz2mLz8VM6b1wi/soc78vyAij4xStiDpLXJLuzMkni9WMpJludMtn
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:15:42.3045 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e2a91f9c-aafa-4dc0-7a29-08df55e5c35e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL2PEPF000352D7.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6149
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a partially clear (mixed) block is allocated, save its dirty ranges
on the block so drivers clear only those instead of the whole block. The
ranges are counted first and stored in an exact-size array, so there is
no fixed limit. If the allocation fails, the whole block is cleared.

Only the dirty ranges of a mixed block are cleared and nothing is cleared
twice.

Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Christian König <christian.koenig@amd.com>
Signed-off-by: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
---
 drivers/gpu/buddy.c                           | 98 +++++++++++++++----
 .../gpu/drm/amd/amdgpu/amdgpu_res_cursor.h    | 44 +++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c       | 14 ++-
 include/linux/gpu_buddy.h                     | 31 ++++++
 4 files changed, 164 insertions(+), 23 deletions(-)

diff --git a/drivers/gpu/buddy.c b/drivers/gpu/buddy.c
index a1e9f5ebe05af9..e8b857447fa769 100644
--- a/drivers/gpu/buddy.c
+++ b/drivers/gpu/buddy.c
@@ -173,6 +173,18 @@ next_extent(struct gpu_dirty_tracker *dirty_tracker, u64 offset)
 	return dirty_extent;
 }
 
+static struct gpu_dirty_extent *
+first_overlap_extent(struct gpu_dirty_tracker *dirty_tracker, u64 start)
+{
+	struct gpu_dirty_extent *dirty_extent;
+
+	dirty_extent = prev_extent(dirty_tracker, start + 1);
+	if (!dirty_extent || dirty_extent->end <= start)
+		dirty_extent = next_extent(dirty_tracker, start);
+
+	return dirty_extent;
+}
+
 static void insert_extent(struct gpu_dirty_tracker *dirty_tracker,
 			  struct gpu_dirty_extent *dirty_extent)
 {
@@ -292,16 +304,17 @@ static void gpu_dirty_tracker_mark_dirty(struct gpu_dirty_tracker *dirty_tracker
  * the removed range falls strictly inside it.
  */
 static void gpu_dirty_tracker_remove_range(struct gpu_dirty_tracker *dirty_tracker,
-					   u64 start, u64 size)
+					   u64 start, u64 size,
+					   struct gpu_dirty_range *out,
+					   unsigned int cap)
 {
 	struct gpu_dirty_extent *dirty_extent, *next;
 	u64 end = start + size;
+	unsigned int i = 0;
 
 	gpu_buddy_assert(size);
 
-	dirty_extent = prev_extent(dirty_tracker, start + 1);
-	if (!dirty_extent)
-		dirty_extent = next_extent(dirty_tracker, start);
+	dirty_extent = first_overlap_extent(dirty_tracker, start);
 
 	while (dirty_extent && dirty_extent->start < end) {
 		struct rb_node *next_node = rb_next(&dirty_extent->rb);
@@ -313,10 +326,10 @@ static void gpu_dirty_tracker_remove_range(struct gpu_dirty_tracker *dirty_track
 		else
 			next = NULL;
 
-		/* Skip a non-overlapping neighbour returned by prev_extent(). */
-		if (extent_end <= start) {
-			dirty_extent = next;
-			continue;
+		if (out && i < cap) {
+			out[i].start = max(extent_start, start);
+			out[i].end = min(extent_end, end);
+			i++;
 		}
 
 		if (extent_start < start && extent_end > end) {
@@ -368,6 +381,24 @@ static void gpu_dirty_tracker_remove_range(struct gpu_dirty_tracker *dirty_track
 	}
 }
 
+static unsigned int gpu_dirty_tracker_count(struct gpu_dirty_tracker *dirty_tracker,
+					    u64 start, u64 size)
+{
+	struct gpu_dirty_extent *dirty_extent;
+	u64 end = start + size;
+	unsigned int n = 0;
+
+	dirty_extent = first_overlap_extent(dirty_tracker, start);
+
+	while (dirty_extent && dirty_extent->start < end) {
+		n++;
+		dirty_extent = rb_entry_safe(rb_next(&dirty_extent->rb),
+					     struct gpu_dirty_extent, rb);
+	}
+
+	return n;
+}
+
 static enum gpu_block_state
 gpu_dirty_range_state(struct gpu_dirty_tracker *dirty_tracker,
 		      u64 start, u64 size)
@@ -613,9 +644,38 @@ static struct gpu_buddy_block *gpu_block_alloc(struct gpu_buddy *mm,
 static void gpu_block_free(struct gpu_buddy *mm,
 			   struct gpu_buddy_block *block)
 {
+	kfree(block->dirty_ranges);
 	kmem_cache_free(slab_blocks, block);
 }
 
+static void gpu_buddy_remove_dirty(struct gpu_buddy *mm,
+				   struct gpu_buddy_block *block)
+{
+	u64 start = gpu_buddy_block_offset(block);
+	u64 size = gpu_buddy_block_size(mm, block);
+	struct gpu_dirty_range *ranges = NULL;
+	unsigned int num_ranges = 0;
+
+	if (gpu_buddy_block_is_clear(block))
+		return;
+
+	if (block->has_clear) {
+		num_ranges = gpu_dirty_tracker_count(&mm->dirty, start, size);
+		if (num_ranges)
+			ranges = kmalloc_array(num_ranges, sizeof(*ranges),
+					       GFP_KERNEL);
+	}
+
+	gpu_dirty_tracker_remove_range(&mm->dirty, start, size, ranges,
+				       num_ranges);
+
+	if (!ranges)
+		return;
+
+	block->dirty_ranges = ranges;
+	block->num_dirty_ranges = num_ranges;
+}
+
 static struct gpu_buddy_block *
 rbtree_get_free_block(const struct rb_node *node)
 {
@@ -758,6 +818,10 @@ static void __mark_free(struct gpu_buddy *mm,
 			struct gpu_buddy_block *block,
 			enum gpu_block_state block_state)
 {
+	kfree(block->dirty_ranges);
+	block->dirty_ranges = NULL;
+	block->num_dirty_ranges = 0;
+
 	if (gpu_buddy_block_is_allocated(block))
 		mm->used_scoreboard[gpu_buddy_block_order(block)]--;
 
@@ -1634,18 +1698,12 @@ static int __alloc_range(struct gpu_buddy *mm,
 
 		if (contains(start, end, block_start, block_end)) {
 			if (gpu_buddy_block_is_free(block)) {
-				u64 block_offset;
 				u64 block_size;
 
 				block_size = gpu_buddy_block_size(mm, block);
-				block_offset = gpu_buddy_block_offset(block);
-
-				if (!gpu_buddy_block_is_clear(block))
-					gpu_dirty_tracker_remove_range(&mm->dirty,
-								       block_offset,
-								       block_size);
-
+				gpu_buddy_remove_dirty(mm, block);
 				mark_allocated(mm, block);
+
 				total_allocated += block_size;
 				mm->avail -= block_size;
 
@@ -1901,7 +1959,8 @@ int gpu_buddy_block_trim(struct gpu_buddy *mm,
 		if (!was_clear) {
 			gpu_dirty_tracker_remove_range(&mm->dirty,
 						       gpu_buddy_block_offset(block),
-						       gpu_buddy_block_size(mm, block));
+						       gpu_buddy_block_size(mm, block),
+						       NULL, 0);
 		}
 		if (was_clear)
 			block->header |= GPU_BUDDY_HEADER_CLEAR;
@@ -2112,10 +2171,7 @@ int gpu_buddy_alloc_blocks(struct gpu_buddy *mm,
 			goto err_free;
 		} while (1);
 
-		if (!gpu_buddy_block_is_clear(block))
-			gpu_dirty_tracker_remove_range(&mm->dirty,
-						       gpu_buddy_block_offset(block),
-						       gpu_buddy_block_size(mm, block));
+		gpu_buddy_remove_dirty(mm, block);
 
 		mark_allocated(mm, block);
 		mm->avail -= gpu_buddy_block_size(mm, block);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_res_cursor.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_res_cursor.h
index 6650b1194c0f2c..e9a1f27ae3c346 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_res_cursor.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_res_cursor.h
@@ -192,4 +192,48 @@ static inline bool amdgpu_res_cleared(struct amdgpu_res_cursor *cur)
 	return true;
 }
 
+/**
+ * amdgpu_res_next_dirty - find the next dirty range
+ *
+ * @cur: the cursor to check
+ * @skip: returns the number of clean bytes to skip from @cur
+ * @len: returns the number of dirty bytes after @skip, 0 if none
+ *
+ * Find the next range at @cur that needs clearing, using the dirty ranges
+ * stored by the buddy allocator. The whole node is dirty if none are stored.
+ */
+static inline void amdgpu_res_next_dirty(struct amdgpu_res_cursor *cur,
+					 u64 *skip, u64 *len)
+{
+	const struct gpu_dirty_range *ranges;
+	unsigned int num_ranges, i;
+
+	*skip = 0;
+	*len = cur->size;
+
+	if (cur->mem_type != TTM_PL_VRAM)
+		return;
+
+	ranges = gpu_buddy_block_dirty_ranges(cur->node, &num_ranges);
+	if (!ranges)
+		return;
+
+	for (i = 0; i < num_ranges; i++) {
+		if (ranges[i].end <= cur->start)
+			continue;
+		if (ranges[i].start >= cur->start + cur->size)
+			break;
+		if (ranges[i].start > cur->start) {
+			*skip = ranges[i].start - cur->start;
+			*len = 0;
+		} else {
+			*len = min_t(u64, ranges[i].end - cur->start, cur->size);
+		}
+		return;
+	}
+
+	*skip = cur->size;
+	*len = 0;
+}
+
 #endif
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index 30ec5cb9ddf5c4..bab8230d4ee771 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -2684,16 +2684,26 @@ int amdgpu_ttm_clear_buffer(struct amdgpu_ttm_buffer_entity *entity,
 
 	mutex_lock(&entity->lock);
 	while (dst.remaining) {
+		u64 cur_size, to, skip, len;
 		struct dma_fence *next;
-		uint64_t cur_size, to;
 
 		if (consider_clear_status && amdgpu_res_cleared(&dst)) {
 			amdgpu_res_next(&dst, dst.size);
 			continue;
 		}
 
+		/* Only clear the dirty parts of a partially clear block */
+		skip = 0;
+		len = dst.size;
+		if (consider_clear_status)
+			amdgpu_res_next_dirty(&dst, &skip, &len);
+		if (!len) {
+			amdgpu_res_next(&dst, skip);
+			continue;
+		}
+
 		/* Never fill more than 256MiB at once to avoid timeouts */
-		cur_size = min(dst.size, 256ULL << 20);
+		cur_size = min(len, 256ULL << 20);
 
 		r = amdgpu_ttm_map_buffer(entity, &bo->tbo, bo->tbo.resource, &dst,
 					  0, false, &cur_size, &to, &vm_needs_flush, false);
diff --git a/include/linux/gpu_buddy.h b/include/linux/gpu_buddy.h
index 8037f5a0feb137..bd5a943fd01fbc 100644
--- a/include/linux/gpu_buddy.h
+++ b/include/linux/gpu_buddy.h
@@ -78,6 +78,19 @@ enum gpu_block_state {
 	GPU_BLOCK_CLEAR = 2,
 };
 
+/**
+ * struct gpu_dirty_range - a dirty address range inside an allocated block
+ *
+ * A dirty range of a partially clear block that the driver must clear.
+ *
+ * @start: absolute start address of the range
+ * @end: absolute end address of the range
+ */
+struct gpu_dirty_range {
+	u64 start;
+	u64 end;
+};
+
 /**
  * struct gpu_buddy_block - Block within a buddy allocator
  *
@@ -146,6 +159,8 @@ struct gpu_buddy_block {
 	 * GPU_BUDDY_NO_FREE_ORDER if none. Protected by the driver lock.
 	 */
 	s8 subtree_max_free_order;
+	unsigned int num_dirty_ranges;
+	struct gpu_dirty_range *dirty_ranges;
 };
 
 #define GPU_BUDDY_NO_FREE_ORDER (-1)
@@ -153,6 +168,22 @@ struct gpu_buddy_block {
 /* Order-zero must be at least SZ_4K */
 #define GPU_BUDDY_MAX_ORDER (63 - 12)
 
+/**
+ * gpu_buddy_block_dirty_ranges - dirty sub-ranges of an allocated block
+ * @block: allocated block
+ * @num_ranges: returns the number of entries
+ *
+ * Returns the dirty ranges of a partially clear block, or NULL if none
+ * are stored. In that case a dirty block must be cleared entirely.
+ */
+static inline const struct gpu_dirty_range *
+gpu_buddy_block_dirty_ranges(const struct gpu_buddy_block *block,
+			     unsigned int *num_ranges)
+{
+	*num_ranges = block->num_dirty_ranges;
+	return block->dirty_ranges;
+}
+
 /**
  * struct gpu_dirty_extent - a contiguous dirty address range
  *
-- 
2.53.0

