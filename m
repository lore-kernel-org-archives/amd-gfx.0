Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1B4606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 10:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AXVPpBLU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B44E610F44C;
	Mon, 14 Dec 2026 10:00:44 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012017.outbound.protection.outlook.com
 [40.107.200.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A93A910F426;
 Mon, 14 Dec 2026 10:00:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rJeWHKYBSrwxK3eiL4YLd3R/bt026vPzQnoTfrK6ORvzP2sT18gk9o1j3GkCWAueoh2S2zxxcM5gBUKsSdynaBtqth2yR8PArhNwUvZN4iKkL4adD0w2XxKvDEAyBQS3UWyLh+SJYOiOkLLJXnAOZbq3ZFb8GabQfZy1cn4sFFLTj9BQvdhAbv4SETQqnZMrg3GkH0OMlKskAEleJRRhdsN9Dn7qxkOc9ZKAjHEBOZPbQSN20qnK4o+i046ndxumXKR9nS0NXKJnkCxTsVwLM+PM5d5ehiENTdURfNaHpbpVGtgod/nucx7AA1SJB0cdfW7Ac5wbiV7m1nZD9E3ZxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ms4uHVsMAIw2dhqgKaieofu6bpnxndSv5aKd3cURloo=;
 b=ciWVcTsN8659KNlDhFNggoNO6qJNF9iSRwjjESJykdA5mF3qIVwcEVGQFH82usXrYtCfNiuoLik17pjiEp2tSAW6+UymqbSMsaO8K8pg98pXuILlSyt2p/N3wUD0f8zkuRCJ5rM3C7+AJACeOaAgyEk5/NWoNfvj4L4nKXnB9VTqyDcRomtaiZUisDyq7yyRnhW1JUTA6bOgAA9K6/+Kq9Ckbk0EtVPT7nqxiY/+9g6YgnM6ghsSnmVe295MaLC2BczLr0Vy5fjQm0IUdxKIDxzJTc1q3hJk3rSDId8zQyx1HGw/p/4GySGqFPRKSXWObTQ9rLPj67KHBBajElzqBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ms4uHVsMAIw2dhqgKaieofu6bpnxndSv5aKd3cURloo=;
 b=AXVPpBLUCpVopFaip9SSYCMjDu0yU2CzDyVFikityMkaX/Oh/mwa8wyKfFTSRNz1f2rMeKVExQx77+n9eu+nplsI+ROTAJDOFVdxE1kx4kjBoS9xF+LG7Q9X5mYmWFGulysEegUQm0wWy5Vyl5DWjgLFsVDK9o2NPLy+3f+vGHI=
Received: from PH7PR13CA0009.namprd13.prod.outlook.com (2603:10b6:510:174::12)
 by CH2PR12MB9458.namprd12.prod.outlook.com (2603:10b6:610:280::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 10:00:28 +0000
Received: from CY4PEPF000392D8.namprd03.prod.outlook.com
 (2603:10b6:510:174:cafe::1a) by PH7PR13CA0009.outlook.office365.com
 (2603:10b6:510:174::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Mon, 14
 Dec 2026 10:00:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY4PEPF000392D8.mail.protection.outlook.com (10.167.247.118) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 10:00:27 +0000
Received: from arun-X570-AORUS-ELITE-WIFI.amd.com (10.180.168.240) by
 satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 14 Dec 2026 04:00:24 -0600
From: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
To: <matthew.auld@intel.com>, <dri-devel@lists.freedesktop.org>,
 <intel-xe@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>,
 <amd-gfx@lists.freedesktop.org>
CC: <christian.koenig@amd.com>, <alexander.deucher@amd.com>,
 <Pierre-eric.Pelloux-prayer@amd.com>, Arunpravin Paneer Selvam
 <Arunpravin.PaneerSelvam@amd.com>
Subject: [PATCH v2 1/2] gpu/buddy: track the dirty ranges of partially clear
 blocks
Date: Mon, 14 Dec 2026 15:29:32 +0530
Message-ID: <20261214095933.791794-1-Arunpravin.PaneerSelvam@amd.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY4PEPF000392D8:EE_|CH2PR12MB9458:EE_
X-MS-Office365-Filtering-Correlation-Id: 313514a4-582c-4c72-fed6-08df59c9148e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|36860700016|82310400026|10067099003|6133799003|261102130727099003|261102123227099003|261026140227099003|261021121427099003|261022113327099003|261022105027099003|261021123027099003|261028144727099003|261026121527099003|261009223027099003|11063799006|5023799004|56012099006|18002099003;
X-Microsoft-Antispam-Message-Info: QlJdc3tMjPoigzrFgNonAdnqjjuTKSnWauWadsOAp+YqnBlUfPIGJaRjHz4VDzO9t9ZmnanoQOEHCyvkZviWV6BckZehYlDeczTT2tljYrKv5XnWjgqPu4g84mMaVMrwUfI8nw4Q9RiMP1WTIZcyHFOU7umZm/GvQfCEeP5S11xdwtdk+6IxRA2gUPqy4JemSKripTpMlZpQ6XP1i9bJfG3abvMkG22r563EwFXpQXf+qnTMJFLsY9zCpFqj2qtdWQFLnfwRZlIEYN4hqYDPOBNSwHnHhF3KSJ84Qf745h8klgMyP3ALMczGR3IX7gIw96c+hT7XK5EhRHf2GzO3f7ze0zTonPrI9wUWM15SrFxvJm5aHQSRQLCsRVm/NvEaliiAevFgHKDMYbNBfeMMuR0aCdOKs6YKsgUius0wkjMVN1uNhwEzwfPcPADPdhyfwmiHUwlJp7cFzGs3Wsxc3OteKsctJu5aCDtbBVyXpwdoXMAruo1I4u1EqansV1RST+VWwyaRfPyfa6yt5T+adblfjK1jXeyKhy+SSTegLNIvjpYZy2bCoWY0Qk2wx0Pqdj70Z5lg9G8Z6/GcOMBakfGw9drXpEuxWM35ZYJavLL1j1OcYxHFybeQfWqQGnZslZdvIFur92Dadoztd6Z0CzPZsGvPcVfYWV9VH+1pnSWGfUbUfJYTO3ja+azK9HTn4REXLOhswskrsCU6FtOcNA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(36860700016)(82310400026)(10067099003)(6133799003)(261102130727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022113327099003)(261022105027099003)(261021123027099003)(261028144727099003)(261026121527099003)(261009223027099003)(11063799006)(5023799004)(56012099006)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XPNUIjDfXpy1VgJt+ZohlbaBVZOl4g1jA5oosyf1PeXu922XsW1dwWufRDbNtFYf8JIkNWuiEaBJjZYfcDVxUm8edQ5xgiwxOmHOiRZ9AgnzlbrnUqjOzcJzN/hCjn0bvevFNya00ZQSnuh7k8W/pX+z2YYlfNcbZPsDzkelC7Irsxr9UYBrtg33UjMf2VvbaquKGcFD7ZUJhDTU1zygqZiFT1C3MifNbeK3+8wSaMpgo6VFJWAqLKAdOvGBNhCMlovvVfPDdwbTPGXNoFRIjVy444MrGbQD25jkS4K2ocyTT4qfVM9L5PUfl1/OYGF838cx+6uOT0DCMiZCJi0y2ljITncHxHVBIG+xTjZF6eWv3P6iXPIVJkj14Bn7OhqyhTV9ppruQ2ZmV/ZDiRFfj/5os+mO/alRhNhlBodfZoQPzIhLS6sHrMr9FCDVboLn
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 10:00:27.7231 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 313514a4-582c-4c72-fed6-08df59c9148e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY4PEPF000392D8.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB9458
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

When a partially clear (mixed) block is allocated, the driver cannot
tell which parts of it are dirty, so it has to clear the whole block.
A large block that is mostly clear with only a few dirty parts is then
cleared in full, which wastes time.

For a clear allocation, move the dirty extents inside a mixed block
from the dirty tracker onto the block, so drivers can clear only those.
Drivers walk them with gpu_buddy_for_each_dirty_range() and free them
with gpu_buddy_block_free_dirty_ranges(). If saving them fails, the
whole block is cleared as before.

v2: Keep the dirty extents on the block in a list instead of a capped
    array, and add gpu_buddy_for_each_dirty_range() (Matthew).

Cc: Christian König <christian.koenig@amd.com>
Co-developed-by: Matthew Auld <matthew.auld@intel.com>
Signed-off-by: Matthew Auld <matthew.auld@intel.com>
Signed-off-by: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
---
 drivers/gpu/buddy.c                | 225 +++++++++++++++++++++++------
 drivers/gpu/tests/gpu_buddy_test.c | 191 ++++++++++++++++++++++++
 include/linux/gpu_buddy.h          | 118 ++++++++++++++-
 3 files changed, 484 insertions(+), 50 deletions(-)

diff --git a/drivers/gpu/buddy.c b/drivers/gpu/buddy.c
index a1e9f5ebe05af9..e005432a5b18aa 100644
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
@@ -236,9 +248,12 @@ static void gpu_dirty_tracker_fini(struct gpu_dirty_tracker *dirty_tracker)
 /*
  * Mark the range [start, start + size] as dirty. Merge with the neighbour on
  * each side if they are contiguous, so the tree never holds two adjacent ranges.
+ * When @reuse is non-NULL, it is consumed as the tree node if no neighbour
+ * merge occurs (avoiding allocation) and freed otherwise.
  */
-static void gpu_dirty_tracker_mark_dirty(struct gpu_dirty_tracker *dirty_tracker,
-					 u64 start, u64 size)
+static void __gpu_dirty_tracker_mark_dirty(struct gpu_dirty_tracker *dirty_tracker,
+					   u64 start, u64 size,
+					   struct gpu_dirty_extent *reuse)
 {
 	struct gpu_dirty_extent *left, *right, *dirty_extent;
 	u64 end = start + size;
@@ -260,20 +275,26 @@ static void gpu_dirty_tracker_mark_dirty(struct gpu_dirty_tracker *dirty_tracker
 		remove_extent(dirty_tracker, right);
 		left->end = right->end;
 		extent_free(dirty_tracker, right);
+		if (reuse)
+			extent_free(dirty_tracker, reuse);
 		insert_extent(dirty_tracker, left);
 	} else if (left) {
 		/* Extend left neighbour rightwards. */
 		remove_extent(dirty_tracker, left);
 		left->end = end;
+		if (reuse)
+			extent_free(dirty_tracker, reuse);
 		insert_extent(dirty_tracker, left);
 	} else if (right) {
 		/* Extend right neighbour leftwards. */
 		remove_extent(dirty_tracker, right);
 		right->start = start;
+		if (reuse)
+			extent_free(dirty_tracker, reuse);
 		insert_extent(dirty_tracker, right);
 	} else {
 		/* Standalone extent. */
-		dirty_extent = extent_alloc(dirty_tracker);
+		dirty_extent = reuse ?: extent_alloc(dirty_tracker);
 		if (!dirty_extent) {
 			pr_warn_once("dirty extent allocation failed, skipping tracker update\n");
 			return;
@@ -286,22 +307,43 @@ static void gpu_dirty_tracker_mark_dirty(struct gpu_dirty_tracker *dirty_tracker
 	dirty_tracker->total_dirty += size;
 }
 
+static void gpu_dirty_tracker_mark_dirty(struct gpu_dirty_tracker *dirty_tracker,
+					 u64 start, u64 size)
+{
+	__gpu_dirty_tracker_mark_dirty(dirty_tracker, start, size, NULL);
+}
+
+static void gpu_dirty_extents_free(struct list_head *extents)
+{
+	struct gpu_dirty_extent *ext, *tmp;
+
+	list_for_each_entry_safe(ext, tmp, extents, link) {
+		list_del(&ext->link);
+		kmem_cache_free(slab_extents, ext);
+	}
+}
+
 /*
  * Remove the range [start, start + size] from the dirty tracker. Punch the
  * range out of every overlapping dirty extent, splitting one extent in two if
  * the removed range falls strictly inside it.
+ *
+ * If @out is non-NULL, the dirty sub-ranges inside [start, start + size] are
+ * appended to @out in ascending address order. Interior extents are moved
+ * directly off the tree with zero allocation; boundary-straddling extents
+ * allocate a clipped node (at most two). On allocation failure @out is
+ * emptied so the caller falls back to clearing the whole block.
  */
 static void gpu_dirty_tracker_remove_range(struct gpu_dirty_tracker *dirty_tracker,
-					   u64 start, u64 size)
+					   u64 start, u64 size,
+					   struct list_head *out)
 {
 	struct gpu_dirty_extent *dirty_extent, *next;
 	u64 end = start + size;
 
 	gpu_buddy_assert(size);
 
-	dirty_extent = prev_extent(dirty_tracker, start + 1);
-	if (!dirty_extent)
-		dirty_extent = next_extent(dirty_tracker, start);
+	dirty_extent = first_overlap_extent(dirty_tracker, start);
 
 	while (dirty_extent && dirty_extent->start < end) {
 		struct rb_node *next_node = rb_next(&dirty_extent->rb);
@@ -313,19 +355,20 @@ static void gpu_dirty_tracker_remove_range(struct gpu_dirty_tracker *dirty_track
 		else
 			next = NULL;
 
-		/* Skip a non-overlapping neighbour returned by prev_extent(). */
-		if (extent_end <= start) {
-			dirty_extent = next;
-			continue;
-		}
-
 		if (extent_start < start && extent_end > end) {
 			/*
 			 * Removed range lies strictly inside this dirty extent:
 			 * split it into the dirty left and right halves.
+			 * The whole range is dirty, so drop @out to fall back
+			 * to clearing the entire block without allocating.
 			 */
 			struct gpu_dirty_extent *right = extent_alloc(dirty_tracker);
 
+			if (out) {
+				gpu_dirty_extents_free(out);
+				out = NULL;
+			}
+
 			if (!right) {
 				pr_warn_once("dirty extent allocation failed, skipping tracker update\n");
 				dirty_extent = next;
@@ -343,11 +386,14 @@ static void gpu_dirty_tracker_remove_range(struct gpu_dirty_tracker *dirty_track
 
 			dirty_tracker->total_dirty -= size;
 		} else if (extent_start >= start && extent_end <= end) {
-			/* Extent fully covered: drop it. */
+			/* Extent fully covered: detach onto @out or drop it. */
 			remove_extent(dirty_tracker, dirty_extent);
-			extent_free(dirty_tracker, dirty_extent);
-
 			dirty_tracker->total_dirty -= (extent_end - extent_start);
+
+			if (out)
+				list_add_tail(&dirty_extent->link, out);
+			else
+				extent_free(dirty_tracker, dirty_extent);
 		} else if (extent_start < start) {
 			/* Extent overlaps from the left: trim its right end. */
 			remove_extent(dirty_tracker, dirty_extent);
@@ -355,6 +401,19 @@ static void gpu_dirty_tracker_remove_range(struct gpu_dirty_tracker *dirty_track
 			insert_extent(dirty_tracker, dirty_extent);
 
 			dirty_tracker->total_dirty -= (extent_end - start);
+
+			if (out) {
+				struct gpu_dirty_extent *clip = extent_alloc(dirty_tracker);
+
+				if (clip) {
+					clip->start = start;
+					clip->end = extent_end;
+					list_add_tail(&clip->link, out);
+				} else {
+					gpu_dirty_extents_free(out);
+					out = NULL;
+				}
+			}
 		} else {
 			/* Extent overlaps from the right: trim its left end. */
 			remove_extent(dirty_tracker, dirty_extent);
@@ -362,6 +421,19 @@ static void gpu_dirty_tracker_remove_range(struct gpu_dirty_tracker *dirty_track
 			insert_extent(dirty_tracker, dirty_extent);
 
 			dirty_tracker->total_dirty -= (end - extent_start);
+
+			if (out) {
+				struct gpu_dirty_extent *clip = extent_alloc(dirty_tracker);
+
+				if (clip) {
+					clip->start = extent_start;
+					clip->end = end;
+					list_add_tail(&clip->link, out);
+				} else {
+					gpu_dirty_extents_free(out);
+					out = NULL;
+				}
+			}
 		}
 
 		dirty_extent = next;
@@ -610,12 +682,62 @@ static struct gpu_buddy_block *gpu_block_alloc(struct gpu_buddy *mm,
 	return block;
 }
 
+/**
+ * gpu_buddy_block_free_dirty_ranges - release dirty sub-ranges of an allocated block
+ * @block: allocated block
+ *
+ * Frees any detached dirty extents stored on @block once the driver has
+ * finished clearing them. Safe to call without holding the buddy allocator
+ * lock while the caller owns @block. Any unreleased extents are also freed
+ * automatically when @block is returned to the allocator.
+ */
+void gpu_buddy_block_free_dirty_ranges(struct gpu_buddy_block *block)
+{
+	gpu_buddy_assert(gpu_buddy_block_is_allocated(block));
+
+	gpu_dirty_extents_free(&block->dirty_extents);
+}
+EXPORT_SYMBOL(gpu_buddy_block_free_dirty_ranges);
+
 static void gpu_block_free(struct gpu_buddy *mm,
 			   struct gpu_buddy_block *block)
 {
+	if (gpu_buddy_block_is_allocated(block))
+		gpu_dirty_extents_free(&block->dirty_extents);
 	kmem_cache_free(slab_blocks, block);
 }
 
+static void gpu_buddy_remove_dirty(struct gpu_buddy *mm,
+				   struct gpu_buddy_block *block,
+				   unsigned long flags)
+{
+	u64 start = gpu_buddy_block_offset(block);
+	u64 size = gpu_buddy_block_size(mm, block);
+	struct list_head *out = NULL;
+
+	INIT_LIST_HEAD(&block->dirty_extents);
+
+	if (gpu_buddy_block_is_clear(block))
+		return;
+
+	if (block->has_clear && (flags & GPU_BUDDY_CLEAR_ALLOCATION))
+		out = &block->dirty_extents;
+
+	gpu_dirty_tracker_remove_range(&mm->dirty, start, size, out);
+}
+
+static void gpu_buddy_restore_dirty(struct gpu_buddy *mm,
+				    struct gpu_buddy_block *block)
+{
+	struct gpu_dirty_extent *ext, *tmp;
+
+	list_for_each_entry_safe(ext, tmp, &block->dirty_extents, link) {
+		list_del(&ext->link);
+		__gpu_dirty_tracker_mark_dirty(&mm->dirty, ext->start,
+					       ext->end - ext->start, ext);
+	}
+}
+
 static struct gpu_buddy_block *
 rbtree_get_free_block(const struct rb_node *node)
 {
@@ -758,8 +880,13 @@ static void __mark_free(struct gpu_buddy *mm,
 			struct gpu_buddy_block *block,
 			enum gpu_block_state block_state)
 {
-	if (gpu_buddy_block_is_allocated(block))
+	if (gpu_buddy_block_is_allocated(block)) {
+		gpu_dirty_extents_free(&block->dirty_extents);
 		mm->used_scoreboard[gpu_buddy_block_order(block)]--;
+	}
+
+	block->left = NULL;
+	block->right = NULL;
 
 	block->header &= ~GPU_BUDDY_HEADER_STATE;
 	block->header |= GPU_BUDDY_FREE;
@@ -1028,6 +1155,7 @@ static int split_block(struct gpu_buddy *mm,
 				       offset + (mm->chunk_size << block_order));
 	if (!block->right) {
 		gpu_block_free(mm, block->left);
+		block->left = NULL;
 		return -ENOMEM;
 	}
 
@@ -1192,11 +1320,25 @@ static void __gpu_buddy_free_list(struct gpu_buddy *mm,
 		 * Coalesce contiguous dirty blocks into one extent update so
 		 * a multi-block contiguous free costs a single mark_dirty().
 		 * Flush the pending extent and start over on a gap.
+		 *
+		 * On internal rollback (!mark_clear && !mark_dirty), restore
+		 * detached dirty extents of mixed blocks directly so their
+		 * clear sub-ranges are preserved.
 		 */
 		if (!gpu_buddy_block_is_clear(block)) {
-			if (dirty_size &&
-			    (dirty_start + dirty_size == offset ||
-			     offset + size == dirty_start)) {
+			if (!mark_clear && !mark_dirty &&
+			    !list_empty(&block->dirty_extents)) {
+				if (dirty_size) {
+					gpu_dirty_tracker_mark_dirty(&mm->dirty,
+								     dirty_start,
+								     dirty_size);
+					dirty_size = 0;
+				}
+				gpu_buddy_restore_dirty(mm, block);
+				block->has_clear = true;
+			} else if (dirty_size &&
+				   (dirty_start + dirty_size == offset ||
+				    offset + size == dirty_start)) {
 				dirty_start = min(dirty_start, offset);
 				dirty_size += size;
 			} else {
@@ -1634,18 +1776,12 @@ static int __alloc_range(struct gpu_buddy *mm,
 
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
+				gpu_buddy_remove_dirty(mm, block, flags);
 				mark_allocated(mm, block);
+
 				total_allocated += block_size;
 				mm->avail -= block_size;
 
@@ -1827,9 +1963,9 @@ int gpu_buddy_block_trim(struct gpu_buddy *mm,
 {
 	struct gpu_buddy_block *parent;
 	struct gpu_buddy_block *block;
+	enum gpu_block_state orig_state;
 	u64 block_start, block_end;
 	LIST_HEAD(dfs);
-	bool was_clear;
 	u64 new_start;
 	int err;
 
@@ -1873,12 +2009,17 @@ int gpu_buddy_block_trim(struct gpu_buddy *mm,
 
 	list_del(&block->link);
 
-	was_clear = gpu_buddy_block_is_clear(block);
-
-	if (!was_clear)
+	if (gpu_buddy_block_is_clear(block)) {
+		orig_state = GPU_BLOCK_CLEAR;
+	} else if (!list_empty(&block->dirty_extents)) {
+		orig_state = GPU_BLOCK_MIXED;
+		gpu_buddy_restore_dirty(mm, block);
+	} else {
+		orig_state = GPU_BLOCK_DIRTY;
 		gpu_dirty_tracker_mark_dirty(&mm->dirty,
 					     gpu_buddy_block_offset(block),
 					     gpu_buddy_block_size(mm, block));
+	}
 
 	/*
 	 * Detach the block to prevent recursively freeing this node, and to
@@ -1888,22 +2029,21 @@ int gpu_buddy_block_trim(struct gpu_buddy *mm,
 	parent = block->parent;
 	block->parent = NULL;
 
-	__mark_free(mm, block, was_clear ? GPU_BLOCK_CLEAR : GPU_BLOCK_DIRTY);
+	__mark_free(mm, block, orig_state);
 	mm->avail += gpu_buddy_block_size(mm, block);
 
 	list_add(&block->tmp_link, &dfs);
 	err =  __alloc_range(mm, &dfs, new_start, new_size,
-			     was_clear ? GPU_BUDDY_CLEAR_ALLOCATION : 0,
+			     orig_state != GPU_BLOCK_DIRTY ?
+			     GPU_BUDDY_CLEAR_ALLOCATION : 0,
 			     blocks, NULL);
 	if (err) {
+		gpu_buddy_remove_dirty(mm, block,
+				       orig_state == GPU_BLOCK_MIXED ?
+				       GPU_BUDDY_CLEAR_ALLOCATION : 0);
 		mark_allocated(mm, block);
 		mm->avail -= gpu_buddy_block_size(mm, block);
-		if (!was_clear) {
-			gpu_dirty_tracker_remove_range(&mm->dirty,
-						       gpu_buddy_block_offset(block),
-						       gpu_buddy_block_size(mm, block));
-		}
-		if (was_clear)
+		if (orig_state == GPU_BLOCK_CLEAR)
 			block->header |= GPU_BUDDY_HEADER_CLEAR;
 		list_add(&block->link, blocks);
 	}
@@ -2112,10 +2252,7 @@ int gpu_buddy_alloc_blocks(struct gpu_buddy *mm,
 			goto err_free;
 		} while (1);
 
-		if (!gpu_buddy_block_is_clear(block))
-			gpu_dirty_tracker_remove_range(&mm->dirty,
-						       gpu_buddy_block_offset(block),
-						       gpu_buddy_block_size(mm, block));
+		gpu_buddy_remove_dirty(mm, block, flags);
 
 		mark_allocated(mm, block);
 		mm->avail -= gpu_buddy_block_size(mm, block);
diff --git a/drivers/gpu/tests/gpu_buddy_test.c b/drivers/gpu/tests/gpu_buddy_test.c
index 9aaca2fc6a02fb..ec2e2fe90bfddd 100644
--- a/drivers/gpu/tests/gpu_buddy_test.c
+++ b/drivers/gpu/tests/gpu_buddy_test.c
@@ -1689,6 +1689,196 @@ static void gpu_test_buddy_alloc_range_clear_guard(struct kunit *test)
 	gpu_buddy_fini(&mm);
 }
 
+static void gpu_test_buddy_mixed_dirty_ranges(struct kunit *test)
+{
+	const u64 chunk = SZ_1M, mm_size = 32 * SZ_1M;
+	struct gpu_buddy_block *block;
+	struct gpu_dirty_range range;
+	struct gpu_buddy mm;
+	u64 expected[][2] = {
+		{  8 * chunk,  9 * chunk },
+		{ 10 * chunk, 12 * chunk },
+		{ 13 * chunk, 14 * chunk },
+		{ 15 * chunk, 16 * chunk },
+	};
+	LIST_HEAD(blocks);
+	LIST_HEAD(clear_tmp);
+	LIST_HEAD(dirty_tmp);
+	unsigned int i, n;
+	u64 clear_before;
+
+	KUNIT_ASSERT_FALSE_MSG(test, gpu_buddy_init(&mm, mm_size, chunk),
+			       "buddy_init failed\n");
+
+	/*
+	 * Start fully clear, then dirty specific runs around and inside the
+	 * naturally aligned 8 MiB block [8M, 16M):
+	 *   [ 7M,  9M) dirty  (straddles left boundary)
+	 *   [ 9M, 10M) clear
+	 *   [10M, 12M) dirty  (interior)
+	 *   [12M, 13M) clear
+	 *   [13M, 14M) dirty  (interior)
+	 *   [14M, 15M) clear
+	 *   [15M, 17M) dirty  (straddles right boundary)
+	 */
+	gpu_buddy_reset_clear(&mm, true);
+	KUNIT_ASSERT_EQ(test, gpu_buddy_clear_avail(&mm), mm_size);
+
+	KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 7 * chunk, 9 * chunk,
+							2 * chunk, chunk, &dirty_tmp,
+							GPU_BUDDY_RANGE_ALLOCATION));
+	KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 10 * chunk, 12 * chunk,
+							2 * chunk, chunk, &dirty_tmp,
+							GPU_BUDDY_RANGE_ALLOCATION));
+	KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 13 * chunk, 14 * chunk,
+							chunk, chunk, &dirty_tmp,
+							GPU_BUDDY_RANGE_ALLOCATION));
+	KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 15 * chunk, 17 * chunk,
+							2 * chunk, chunk, &dirty_tmp,
+							GPU_BUDDY_RANGE_ALLOCATION));
+	gpu_buddy_free_list(&mm, &dirty_tmp, 0);
+
+	/* 7 MiB dirty across 32 MiB -> 25 MiB clear */
+	KUNIT_EXPECT_EQ(test, gpu_buddy_clear_avail(&mm), mm_size - 7 * chunk);
+
+	/* Allocate mixed block [8M, 16M) with CLEAR_ALLOCATION */
+	KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 8 * chunk, 16 * chunk,
+							8 * chunk, 8 * chunk, &blocks,
+							GPU_BUDDY_RANGE_ALLOCATION |
+							GPU_BUDDY_CLEAR_ALLOCATION));
+	KUNIT_ASSERT_TRUE(test, list_is_singular(&blocks));
+	block = list_first_entry(&blocks, struct gpu_buddy_block, link);
+	KUNIT_EXPECT_FALSE(test, gpu_buddy_block_is_clear(block));
+
+	/* Verify detached dirty ranges match exactly (left, 2 interior, right) */
+	n = 0;
+	gpu_buddy_for_each_dirty_range(&mm, block, &range) {
+		KUNIT_ASSERT_LT(test, n, ARRAY_SIZE(expected));
+		KUNIT_EXPECT_EQ(test, range.start, expected[n][0]);
+		KUNIT_EXPECT_EQ(test, range.end, expected[n][1]);
+		n++;
+	}
+	KUNIT_EXPECT_EQ(test, n, ARRAY_SIZE(expected));
+
+	/* [8M, 16M) consumed 3M clear and 5M dirty; 2M dirty remains outside */
+	KUNIT_EXPECT_EQ(test, gpu_buddy_clear_avail(&mm), mm_size - 8 * chunk - 2 * chunk);
+
+	/* Releasing dirty ranges early falls back to whole-block iteration */
+	gpu_buddy_block_free_dirty_ranges(block);
+	n = 0;
+	gpu_buddy_for_each_dirty_range(&mm, block, &range) {
+		KUNIT_EXPECT_EQ(test, range.start, 8 * chunk);
+		KUNIT_EXPECT_EQ(test, range.end, 16 * chunk);
+		n++;
+	}
+	KUNIT_EXPECT_EQ(test, n, 1U);
+
+	gpu_buddy_free_list(&mm, &blocks, GPU_BUDDY_CLEARED);
+
+	/* Fully clear block yields 0 dirty ranges */
+	KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 0, 4 * chunk,
+							4 * chunk, 4 * chunk, &clear_tmp,
+							GPU_BUDDY_RANGE_ALLOCATION |
+							GPU_BUDDY_CLEAR_ALLOCATION));
+	block = list_first_entry(&clear_tmp, struct gpu_buddy_block, link);
+	KUNIT_EXPECT_TRUE(test, gpu_buddy_block_is_clear(block));
+	n = 0;
+	gpu_buddy_for_each_dirty_range(&mm, block, &range)
+		n++;
+	KUNIT_EXPECT_EQ(test, n, 0U);
+	gpu_buddy_free_list(&mm, &clear_tmp, GPU_BUDDY_CLEARED);
+
+	/*
+	 * Trimming a mixed block preserves partial-clear ranges on both the
+	 * kept blocks and the trimmed-off remainder.
+	 * Setup [0, 4M): [0, 1M) dirty, [1M, 3M) clear, [3M, 4M) clear.
+	 */
+	gpu_buddy_reset_clear(&mm, true);
+	KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 0, chunk,
+							chunk, chunk, &dirty_tmp,
+							GPU_BUDDY_RANGE_ALLOCATION));
+	gpu_buddy_free_list(&mm, &dirty_tmp, 0);
+
+	/* Allocate mixed [0, 4M) and trim to [0, 3M) */
+	KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 0, 4 * chunk,
+							4 * chunk, 4 * chunk, &blocks,
+							GPU_BUDDY_RANGE_ALLOCATION |
+							GPU_BUDDY_CLEAR_ALLOCATION));
+	KUNIT_ASSERT_FALSE(test, gpu_buddy_block_trim(&mm, NULL, 3 * chunk, &blocks));
+
+	/* Expect [0, 2M) mixed (dirty [0, 1M)) and [2M, 3M) fully clear */
+	i = 0;
+	list_for_each_entry(block, &blocks, link) {
+		if (i == 0) {
+			KUNIT_EXPECT_EQ(test, gpu_buddy_block_offset(block), 0ULL);
+			KUNIT_EXPECT_EQ(test, gpu_buddy_block_size(&mm, block), 2 * chunk);
+			KUNIT_EXPECT_FALSE(test, gpu_buddy_block_is_clear(block));
+			n = 0;
+			gpu_buddy_for_each_dirty_range(&mm, block, &range) {
+				KUNIT_EXPECT_EQ(test, range.start, 0ULL);
+				KUNIT_EXPECT_EQ(test, range.end, chunk);
+				n++;
+			}
+			KUNIT_EXPECT_EQ(test, n, 1U);
+		} else {
+			KUNIT_EXPECT_EQ(test, gpu_buddy_block_offset(block), 2 * chunk);
+			KUNIT_EXPECT_EQ(test, gpu_buddy_block_size(&mm, block), chunk);
+			KUNIT_EXPECT_TRUE(test, gpu_buddy_block_is_clear(block));
+		}
+		i++;
+	}
+	KUNIT_EXPECT_EQ(test, i, 2U);
+	/* Trimmed-off [3M, 4M) plus [4M, 32M) are all still clear (29 MiB) */
+	KUNIT_EXPECT_EQ(test, gpu_buddy_clear_avail(&mm), mm_size - 3 * chunk);
+	gpu_buddy_free_list(&mm, &blocks, GPU_BUDDY_CLEARED);
+
+	/*
+	 * Non-clear allocation of a mixed block skips attaching dirty extents
+	 * and yields the whole block.
+	 */
+	KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 0, chunk,
+							chunk, chunk, &dirty_tmp,
+							GPU_BUDDY_RANGE_ALLOCATION));
+	gpu_buddy_free_list(&mm, &dirty_tmp, 0);
+
+	/* Verify rollback on partial failure preserves clear_avail */
+	clear_before = gpu_buddy_clear_avail(&mm);
+	KUNIT_EXPECT_EQ(test,
+			gpu_buddy_alloc_blocks(&mm, 0, mm_size, mm_size + chunk,
+					       chunk, &blocks,
+					       GPU_BUDDY_CLEAR_ALLOCATION),
+			-EINVAL);
+	KUNIT_EXPECT_EQ(test, gpu_buddy_clear_avail(&mm), clear_before);
+
+	/* Partial failure after allocating a mixed block (reserve 16M, ask 20M) */
+	KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 16 * chunk, mm_size,
+							16 * chunk, 16 * chunk, &clear_tmp,
+							GPU_BUDDY_RANGE_ALLOCATION));
+	clear_before = gpu_buddy_clear_avail(&mm);
+	KUNIT_EXPECT_EQ(test,
+			gpu_buddy_alloc_blocks(&mm, 0, mm_size, 20 * chunk,
+					       4 * chunk, &blocks,
+					       GPU_BUDDY_CLEAR_ALLOCATION),
+			-ENOSPC);
+	KUNIT_EXPECT_EQ(test, gpu_buddy_clear_avail(&mm), clear_before);
+	gpu_buddy_free_list(&mm, &clear_tmp, GPU_BUDDY_CLEARED);
+
+	KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 0, 4 * chunk,
+							4 * chunk, 4 * chunk, &blocks,
+							GPU_BUDDY_RANGE_ALLOCATION));
+	block = list_first_entry(&blocks, struct gpu_buddy_block, link);
+	n = 0;
+	gpu_buddy_for_each_dirty_range(&mm, block, &range) {
+		KUNIT_EXPECT_EQ(test, range.start, 0ULL);
+		KUNIT_EXPECT_EQ(test, range.end, 4 * chunk);
+		n++;
+	}
+	KUNIT_EXPECT_EQ(test, n, 1U);
+	gpu_buddy_free_list(&mm, &blocks, 0);
+
+	gpu_buddy_fini(&mm);
+}
+
 static struct kunit_case gpu_buddy_tests[] = {
 	KUNIT_CASE(gpu_test_buddy_alloc_limit),
 	KUNIT_CASE(gpu_test_buddy_alloc_optimistic),
@@ -1699,6 +1889,7 @@ static struct kunit_case gpu_buddy_tests[] = {
 	KUNIT_CASE(gpu_test_buddy_alloc_range),
 	KUNIT_CASE(gpu_test_buddy_alloc_range_bias),
 	KUNIT_CASE(gpu_test_buddy_alloc_range_clear_guard),
+	KUNIT_CASE(gpu_test_buddy_mixed_dirty_ranges),
 	KUNIT_CASE_SLOW(gpu_test_buddy_fragmentation_performance),
 	KUNIT_CASE_SLOW(gpu_test_buddy_dirty_tracker_performance),
 	KUNIT_CASE(gpu_test_buddy_alloc_exceeds_max_order),
diff --git a/include/linux/gpu_buddy.h b/include/linux/gpu_buddy.h
index 8037f5a0feb137..9a1401ad503a39 100644
--- a/include/linux/gpu_buddy.h
+++ b/include/linux/gpu_buddy.h
@@ -78,6 +78,23 @@ enum gpu_block_state {
 	GPU_BLOCK_CLEAR = 2,
 };
 
+/**
+ * struct gpu_dirty_range - a dirty address range inside an allocated block
+ *
+ * A dirty range of an allocated block that the driver must clear, populated
+ * by gpu_buddy_for_each_dirty_range().
+ *
+ * @start: absolute start address of the range
+ * @end: absolute end address of the range
+ */
+struct gpu_dirty_range {
+	u64 start;
+	u64 end;
+/* private: */
+	const struct list_head *__head;
+	const struct list_head *__pos;
+};
+
 /**
  * struct gpu_buddy_block - Block within a buddy allocator
  *
@@ -118,8 +135,19 @@ struct gpu_buddy_block {
 #define GPU_BUDDY_HEADER_ORDER  GENMASK_ULL(5, 0)
 	u64 header;
 
-	struct gpu_buddy_block *left;
-	struct gpu_buddy_block *right;
+	/*
+	 * While SPLIT, left/right hold the child blocks.
+	 * While ALLOCATED, dirty_extents holds detached gpu_dirty_extent nodes
+	 * describing the dirty sub-ranges of a partially clear (mixed) block
+	 * (empty for fully clear or fully dirty blocks).
+	 */
+	union {
+		struct {
+			struct gpu_buddy_block *left;
+			struct gpu_buddy_block *right;
+		};
+		struct list_head dirty_extents;
+	};
 	struct gpu_buddy_block *parent;
 /* public: */
 	void *private; /* owned by creator */
@@ -157,13 +185,18 @@ struct gpu_buddy_block {
  * struct gpu_dirty_extent - a contiguous dirty address range
  *
  * Tracks a single contiguous address range whose memory content is known
- * to be dirty.  Extents are non-overlapping and stored in an augmented
- * red-black tree sorted by @start.  The augmented value @subtree_max_size
- * allows O(log N) search for an extent of at least a given size.
+ * to be dirty.  When tracking free memory, extents are non-overlapping and
+ * stored in an augmented red-black tree sorted by @start; @subtree_max_size
+ * allows O(log N) search for an extent of at least a given size.  When a
+ * partially clear (mixed) block is allocated, its dirty extents are detached
+ * onto &gpu_buddy_block.dirty_extents via @link.
  */
 struct gpu_dirty_extent {
 /* private: */
-	struct rb_node	rb;
+	union {
+		struct rb_node	rb;
+		struct list_head link;
+	};
 	u64		start;
 	u64		end;
 	u64		subtree_max_size;
@@ -330,6 +363,79 @@ gpu_buddy_block_size(struct gpu_buddy *mm,
 	return mm->chunk_size << gpu_buddy_block_order(block);
 }
 
+static inline void
+gpu_buddy_dirty_range_first(struct gpu_buddy *mm,
+			    struct gpu_buddy_block *block,
+			    struct gpu_dirty_range *range)
+{
+	const struct gpu_dirty_extent *ext;
+
+	if (gpu_buddy_block_is_clear(block)) {
+		range->start = 0;
+		range->end = 0;
+		range->__head = NULL;
+		range->__pos = NULL;
+		return;
+	}
+
+	if (list_empty(&block->dirty_extents)) {
+		range->start = gpu_buddy_block_offset(block);
+		range->end = range->start + gpu_buddy_block_size(mm, block);
+		range->__head = NULL;
+		range->__pos = NULL;
+		return;
+	}
+
+	ext = list_first_entry(&block->dirty_extents,
+			       struct gpu_dirty_extent, link);
+	range->start = ext->start;
+	range->end = ext->end;
+	range->__head = &block->dirty_extents;
+	range->__pos = &ext->link;
+}
+
+static inline void
+gpu_buddy_dirty_range_next(struct gpu_dirty_range *range)
+{
+	const struct gpu_dirty_extent *ext;
+
+	if (!range->__pos || range->__pos->next == range->__head) {
+		range->start = 0;
+		range->end = 0;
+		range->__head = NULL;
+		range->__pos = NULL;
+		return;
+	}
+
+	ext = list_entry(range->__pos->next, struct gpu_dirty_extent, link);
+	range->start = ext->start;
+	range->end = ext->end;
+	range->__pos = &ext->link;
+}
+
+/**
+ * gpu_buddy_for_each_dirty_range - iterate dirty ranges of an allocated block
+ * @mm: GPU buddy manager
+ * @block: allocated block
+ * @range: pointer to a &struct gpu_dirty_range cursor
+ *
+ * Iterates over the dirty address ranges [range->start, range->end) of @block
+ * in ascending address order:
+ *  - Fully clear block: 0 iterations.
+ *  - Partially clear (mixed) block: 1 iteration per dirty sub-range.
+ *  - Fully dirty block (or non-clear / OOM fallback): 1 iteration covering
+ *    the entire block.
+ *
+ * Safe to call without holding the buddy allocator lock while the caller
+ * owns @block.
+ */
+#define gpu_buddy_for_each_dirty_range(mm, block, range)		\
+	for (gpu_buddy_dirty_range_first((mm), (block), (range));	\
+	     (range)->start < (range)->end;				\
+	     gpu_buddy_dirty_range_next((range)))
+
+void gpu_buddy_block_free_dirty_ranges(struct gpu_buddy_block *block);
+
 int gpu_buddy_init(struct gpu_buddy *mm, u64 size, u64 chunk_size);
 
 void gpu_buddy_fini(struct gpu_buddy *mm);

base-commit: a7adef83e9f82291b13f1fa9b6effbb06c2d925d
-- 
2.53.0

