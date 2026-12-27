Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9531606A31F
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 17:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=x9Hd9PqO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 35F5010EAA9;
	Sun, 27 Dec 2026 17:38:37 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010058.outbound.protection.outlook.com [52.101.56.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C0CD10E522;
 Sun, 27 Dec 2026 17:38:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ewQkJeNuV7rs36RFui1iV0MigZaJV4KkvMlG8kLMyIsrywEt+ZO1BCsGzmTky8deJ+BF+15PnkicYDqAWy6YkRy25vXWMWpCDewTW7/0T2yHWYBo7iQAsXnbsTKdFxyqFl5AFiR98GgWkvKMCma1AKHEYE8wM5KIOkYKoO2lo5amzNzT+CVQAWkBATzkQoF3MvVv75dXphDw09X7/wPZaO0J8dqzvxTLx0+Ksevd5/sZ/OD9gfvtSk8sVk6EgpxkPs/I/B32z/xWQkwCPW+0zWnAurycSnJbmQ7Q3SxEFs6uoyWT/oa3u9lhB7BTyUTK5U9rwH/a+OEuE5N2KwksyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T6MA0lKttO4Kp/6PGM3QhCdTSNYSJiQ15L0uhMAch4M=;
 b=GdIlt2Si6jwDP3E4YhQiS31qKaAowXKb7NIiVZspdC596CauI4irv6lL29C/6CWqBGv5KU4/QMZBznkJMR1YnbWxG221uK55J212gcoRvpK+6ZJImv8rwP0JGB7595/ggKtAy+pNFxi84uijwSDOIVs46uFHx0VjgpMJ6I0e5W7LrHgBtErTB/enPpt5gDBoYj9OyiA2jHqZv7x71HcZE/v9gDSvGD5VW1SrxEQZXTpttJ7OBGmBZhBdtPj4Ey4dM7TJJbVopgEWce1AJcHxPxLrC43MhXv333iqjoteObYV/m4P/OD+G8WPRfI4G0RTjtkDGi7hd94H4UVhYYJ9CQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T6MA0lKttO4Kp/6PGM3QhCdTSNYSJiQ15L0uhMAch4M=;
 b=x9Hd9PqO1mlV+OEODPAcOCV4htPlM/Bnt5E8L52qXfNzEZgJ6OX6vRJFUXpke71zDlfiS9x7dqqYb033mCFaKzdDkaisSs7KylhRnjyF9dgvAQZCmFwy3S3gGH0Vdjf2caZ5vGv3AmIxRcaPMxWQ9gwPyySqg9PBUd+Za38sfyI=
Received: from PH8PR02CA0003.namprd02.prod.outlook.com (2603:10b6:510:2d0::29)
 by CY8PR12MB7361.namprd12.prod.outlook.com (2603:10b6:930:53::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 17:38:23 +0000
Received: from PH1PEPF00062F2A.namprd02.prod.outlook.com
 (2603:10b6:510:2d0:cafe::74) by PH8PR02CA0003.outlook.office365.com
 (2603:10b6:510:2d0::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Sun,
 27 Dec 2026 17:38:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH1PEPF00062F2A.mail.protection.outlook.com (10.167.243.59) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Sun, 27 Dec 2026 17:38:22 +0000
Received: from arun-X570-AORUS-ELITE-WIFI.amd.com (10.180.168.240) by
 satlexmb10.amd.com (10.181.42.219) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 27 Dec 2026 11:38:18 -0600
From: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
To: <matthew.auld@intel.com>, <dri-devel@lists.freedesktop.org>,
 <intel-xe@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>,
 <amd-gfx@lists.freedesktop.org>
CC: <christian.koenig@amd.com>, <alexander.deucher@amd.com>,
 <joelagnelf@nvidia.com>, <Pierre-eric.Pelloux-prayer@amd.com>, "Arunpravin
 Paneer Selvam" <Arunpravin.PaneerSelvam@amd.com>
Subject: [PATCH v6 1/2] gpu/buddy: track the dirty ranges of partially clear
 blocks
Date: Sun, 27 Dec 2026 23:07:15 +0530
Message-ID: <20261227173716.2897676-1-Arunpravin.PaneerSelvam@amd.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F2A:EE_|CY8PR12MB7361:EE_
X-MS-Office365-Filtering-Correlation-Id: dce11072-cf13-4ada-d9e1-08df6440340c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|261223233116899003|18002099003|10067099003|261022075727099003|261022105027099003|261022113327099003|261026140227099003|261021123027099003|261021121427099003|261026121527099003|261028144727099003|261102123227099003|261102130727099003|261009223027099003|6133799003|5023799004|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: NeWDerLqld+EySSTRGNE2oReQDs01MxeLUE+lDHGXP7rq8uljiKHO5ptCIWr1q/A3ockcGxazqb7Urddoz9PvGKUWUG3s2RZDKl34E5WKin0T44DipYzjSEVThntuU6qYVreMmjLrIE4v/XgPfsnTVUNlqJ9zPGpdz/+w0rUmeFm2FlcI+wun0qFHjc3cpIK0mWPTdvKVnIkgbfb3dipD6zzbLwHLw+/3/tDHpmpkeUeBpiKC1v6ebmeY2cOEGkzXk7gf/gErHvmsM+Ff/NZklHRUxFbL8XdEILrV3Ry3OS5TAHW7sPL8c9Ur2OV8msKIv2zwy4DjBeNn+ttPE6tT7u1DkG0KpLc4L2wToPHTJxqcoV7Zrxv8AgWNZ+EhVHA/MYRVKcgcN+lLdtm4twPUUX0Hu06fcnxUb1E9FNNT1ZH2YHJcpy5UTfcw65tOmyo+QQ3y1xtyhRbHQzdjIsbhnIS5U78oobsqGffdUYSZjhz+lDjEVk2A7F7quUK2y8V6rZPxQAKk6AWSHOhAgg3WXYxmUAZCKL2A8BGr1RhnKr6tuChfuKovUBXg8pHq7NLSt8DM98HxhxgqDuFpBcrFGEW+T3LAsTtl28dQrEqsKjXTOjI5IppAYZDdNvoJt0y+QX8FmgnYSXhbznD9jkfQRENn84qYpskl1JS9730cGbEYvbbYWbCh2+3YW8lNCdEk2/dmlZzvjHFNiBoqxMPBQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(261223233116899003)(18002099003)(10067099003)(261022075727099003)(261022105027099003)(261022113327099003)(261026140227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261028144727099003)(261102123227099003)(261102130727099003)(261009223027099003)(6133799003)(5023799004)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 7yfXdq0DZEZSEfDSCgNnorDCJw9HNdXhUrbmESQxETgE/isMrwgBdR32JhRvyAAG8Yx35ezSICN2TcjGtXqjBgmMJOZ5fn3BaTY8+8nESsm+3bL09nGDhZpREeN/uxPS0NvU+ZCkUXYcJt0pukYtFGlZEgga7TzV9r2iwXC0Am6E6cxFG6dpxP1iN36VB8Y70lZWvTyVDf1xwUnUOaG5e9ytSG7+PvtLQT7xM7zWUadRiX75GIQQb5LVh4OdCOCU+tjkH5U3O1+YmxpBqxm+n0R+AthWJIb/wmQJHiZPOVs/MQCnMx7fDQ7QAOwCU8Vx3rUrVCm1RCQ9OhF+pbijERZYtqd3fZol5WvIo0I2Rr/q/fxBcDTnaio6xTF6UQypn0BYnFHjHoFh6CFGnyOXKyTUBi/+q9vWz/63lq/NUw+1fwHU/R7qk3WhxYd/scjb
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 17:38:22.2718 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dce11072-cf13-4ada-d9e1-08df6440340c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH1PEPF00062F2A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7361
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

When a partially clear (mixed) block is allocated, the driver cannot
tell which parts of it are dirty, so it has to clear the whole block.
A large block that is mostly clear with only a few dirty parts is then
cleared in full, which wastes time.

For a clear allocation, move the dirty extents inside a mixed block
from the dirty tracker onto the block, so drivers can clear only those.
Drivers walk them with gpu_buddy_for_each_dirty_range() and free them
with gpu_buddy_block_free_dirty_ranges(). If saving them fails, the
whole block is cleared as before.

v6:
  - Skip detaching the dirty ranges of a block that is trimmed right
    after allocation (sashiko).
v5:
  - Drop cond_resched() from gpu_dirty_extents_free(), the list is short.
v4:
  - Force a whole-block clear if gpu_buddy_block_trim() fails (sashiko).
  - Insert interior extents directly when restoring dirty ranges
    (sashiko).
  - Call cond_resched() while freeing dirty extents (sashiko).
v3:
  - Use rb_first()/rb_next() and skip empty dirty lists to cut latency.
  - Move the union after rb/link so the Rust bindings still build;
    pahole shows the struct size and cache lines are unchanged (sashiko).
v2:
  - Keep the block's dirty extents in a list, not an array (Matthew).
  - Add gpu_buddy_for_each_dirty_range() (Matthew).

Co-developed-by: Matthew Auld <matthew.auld@intel.com>
Signed-off-by: Matthew Auld <matthew.auld@intel.com>
Signed-off-by: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
---
 drivers/gpu/buddy.c                | 332 ++++++++++++++++++++++-------
 drivers/gpu/tests/gpu_buddy_test.c | 191 +++++++++++++++++
 include/linux/gpu_buddy.h          | 118 +++++++++-
 3 files changed, 562 insertions(+), 79 deletions(-)

diff --git a/drivers/gpu/buddy.c b/drivers/gpu/buddy.c
index a1e9f5ebe05af9a..e2c784ddccf08d0 100644
--- a/drivers/gpu/buddy.c
+++ b/drivers/gpu/buddy.c
@@ -173,6 +173,26 @@ next_extent(struct gpu_dirty_tracker *dirty_tracker, u64 offset)
 	return dirty_extent;
 }
 
+static struct gpu_dirty_extent *
+first_overlap_extent(struct gpu_dirty_tracker *dirty_tracker, u64 start)
+{
+	struct gpu_dirty_extent *dirty_extent;
+
+	dirty_extent = prev_extent(dirty_tracker, start + 1);
+	if (!dirty_extent) {
+		struct rb_node *first = rb_first(&dirty_tracker->root);
+
+		return first ? rb_entry(first, struct gpu_dirty_extent, rb) : NULL;
+	}
+	if (dirty_extent->end <= start) {
+		struct rb_node *next = rb_next(&dirty_extent->rb);
+
+		return next ? rb_entry(next, struct gpu_dirty_extent, rb) : NULL;
+	}
+
+	return dirty_extent;
+}
+
 static void insert_extent(struct gpu_dirty_tracker *dirty_tracker,
 			  struct gpu_dirty_extent *dirty_extent)
 {
@@ -236,9 +256,12 @@ static void gpu_dirty_tracker_fini(struct gpu_dirty_tracker *dirty_tracker)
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
@@ -260,20 +283,26 @@ static void gpu_dirty_tracker_mark_dirty(struct gpu_dirty_tracker *dirty_tracker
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
@@ -286,22 +315,43 @@ static void gpu_dirty_tracker_mark_dirty(struct gpu_dirty_tracker *dirty_tracker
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
@@ -313,19 +363,20 @@ static void gpu_dirty_tracker_remove_range(struct gpu_dirty_tracker *dirty_track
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
@@ -343,11 +394,14 @@ static void gpu_dirty_tracker_remove_range(struct gpu_dirty_tracker *dirty_track
 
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
@@ -355,6 +409,19 @@ static void gpu_dirty_tracker_remove_range(struct gpu_dirty_tracker *dirty_track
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
@@ -362,6 +429,19 @@ static void gpu_dirty_tracker_remove_range(struct gpu_dirty_tracker *dirty_track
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
@@ -610,12 +690,76 @@ static struct gpu_buddy_block *gpu_block_alloc(struct gpu_buddy *mm,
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
+	if (gpu_buddy_block_is_allocated(block) &&
+	    unlikely(!list_empty(&block->dirty_extents)))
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
+	u64 block_start = gpu_buddy_block_offset(block);
+	u64 block_end = block_start + gpu_buddy_block_size(mm, block);
+	struct gpu_dirty_extent *ext, *tmp;
+
+	/*
+	 * The block's range is absent from mm->dirty and detached extents are
+	 * non-adjacent, so only extents touching the block boundary can merge
+	 * with existing neighbours.
+	 */
+	list_for_each_entry_safe(ext, tmp, &block->dirty_extents, link) {
+		list_del(&ext->link);
+		if (ext->start == block_start || ext->end == block_end) {
+			__gpu_dirty_tracker_mark_dirty(&mm->dirty, ext->start,
+						       ext->end - ext->start,
+						       ext);
+		} else {
+			insert_extent(&mm->dirty, ext);
+			mm->dirty.total_dirty += ext->end - ext->start;
+		}
+	}
+}
+
 static struct gpu_buddy_block *
 rbtree_get_free_block(const struct rb_node *node)
 {
@@ -758,8 +902,14 @@ static void __mark_free(struct gpu_buddy *mm,
 			struct gpu_buddy_block *block,
 			enum gpu_block_state block_state)
 {
-	if (gpu_buddy_block_is_allocated(block))
+	if (gpu_buddy_block_is_allocated(block)) {
+		if (unlikely(!list_empty(&block->dirty_extents)))
+			gpu_dirty_extents_free(&block->dirty_extents);
 		mm->used_scoreboard[gpu_buddy_block_order(block)]--;
+	}
+
+	block->left = NULL;
+	block->right = NULL;
 
 	block->header &= ~GPU_BUDDY_HEADER_STATE;
 	block->header |= GPU_BUDDY_FREE;
@@ -1028,6 +1178,7 @@ static int split_block(struct gpu_buddy *mm,
 				       offset + (mm->chunk_size << block_order));
 	if (!block->right) {
 		gpu_block_free(mm, block->left);
+		block->left = NULL;
 		return -ENOMEM;
 	}
 
@@ -1192,11 +1343,25 @@ static void __gpu_buddy_free_list(struct gpu_buddy *mm,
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
@@ -1634,18 +1799,12 @@ static int __alloc_range(struct gpu_buddy *mm,
 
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
 
@@ -1801,35 +1960,18 @@ static int __alloc_contig_try_harder(struct gpu_buddy *mm,
 	return -ENOSPC;
 }
 
-/**
- * gpu_buddy_block_trim - free unused pages
- *
- * @mm: GPU buddy manager
- * @start: start address to begin the trimming.
- * @new_size: original size requested
- * @blocks: Input and output list of allocated blocks.
- * MUST contain single block as input to be trimmed.
- * On success will contain the newly allocated blocks
- * making up the @new_size. Blocks always appear in
- * ascending order
- *
- * For contiguous allocation, we round up the size to the nearest
- * power of two value, drivers consume *actual* size, so remaining
- * portions are unused and can be optionally freed with this function
- *
- * Returns:
- * 0 on success, error code on failure.
- */
-int gpu_buddy_block_trim(struct gpu_buddy *mm,
-			 u64 *start,
-			 u64 new_size,
-			 struct list_head *blocks)
+static int __gpu_buddy_block_trim(struct gpu_buddy *mm,
+				  u64 *start,
+				  u64 new_size,
+				  struct list_head *blocks,
+				  unsigned long flags,
+				  bool tracked)
 {
 	struct gpu_buddy_block *parent;
 	struct gpu_buddy_block *block;
+	enum gpu_block_state orig_state;
 	u64 block_start, block_end;
 	LIST_HEAD(dfs);
-	bool was_clear;
 	u64 new_start;
 	int err;
 
@@ -1873,12 +2015,21 @@ int gpu_buddy_block_trim(struct gpu_buddy *mm,
 
 	list_del(&block->link);
 
-	was_clear = gpu_buddy_block_is_clear(block);
-
-	if (!was_clear)
+	if (gpu_buddy_block_is_clear(block)) {
+		orig_state = GPU_BLOCK_CLEAR;
+	} else if (tracked) {
+		/* The block's dirty ranges are still in mm->dirty */
+		orig_state = gpu_dirty_range_state(&mm->dirty, block_start,
+						   block_end - block_start);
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
@@ -1888,22 +2039,24 @@ int gpu_buddy_block_trim(struct gpu_buddy *mm,
 	parent = block->parent;
 	block->parent = NULL;
 
-	__mark_free(mm, block, was_clear ? GPU_BLOCK_CLEAR : GPU_BLOCK_DIRTY);
+	__mark_free(mm, block, orig_state);
 	mm->avail += gpu_buddy_block_size(mm, block);
 
 	list_add(&block->tmp_link, &dfs);
 	err =  __alloc_range(mm, &dfs, new_start, new_size,
-			     was_clear ? GPU_BUDDY_CLEAR_ALLOCATION : 0,
+			     orig_state != GPU_BLOCK_DIRTY ?
+			     flags & GPU_BUDDY_CLEAR_ALLOCATION : 0,
 			     blocks, NULL);
 	if (err) {
+		/*
+		 * OOM during __alloc_range() rollback may have dropped a dirty
+		 * extent from mm->dirty; drop detached ranges so the caller
+		 * falls back to clearing the whole block.
+		 */
+		gpu_buddy_remove_dirty(mm, block, 0);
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
@@ -1912,6 +2065,34 @@ int gpu_buddy_block_trim(struct gpu_buddy *mm,
 	update_subtree_max_free_order(parent);
 	return err;
 }
+
+/**
+ * gpu_buddy_block_trim - free unused pages
+ *
+ * @mm: GPU buddy manager
+ * @start: start address to begin the trimming.
+ * @new_size: original size requested
+ * @blocks: Input and output list of allocated blocks.
+ * MUST contain single block as input to be trimmed.
+ * On success will contain the newly allocated blocks
+ * making up the @new_size. Blocks always appear in
+ * ascending order
+ *
+ * For contiguous allocation, we round up the size to the nearest
+ * power of two value, drivers consume *actual* size, so remaining
+ * portions are unused and can be optionally freed with this function
+ *
+ * Returns:
+ * 0 on success, error code on failure.
+ */
+int gpu_buddy_block_trim(struct gpu_buddy *mm,
+			 u64 *start,
+			 u64 new_size,
+			 struct list_head *blocks)
+{
+	return __gpu_buddy_block_trim(mm, start, new_size, blocks,
+				      GPU_BUDDY_CLEAR_ALLOCATION, false);
+}
 EXPORT_SYMBOL(gpu_buddy_block_trim);
 
 static bool dirty_steer_window(struct gpu_buddy *mm, u64 req_size,
@@ -2000,6 +2181,7 @@ int gpu_buddy_alloc_blocks(struct gpu_buddy *mm,
 	unsigned int min_order, order;
 	LIST_HEAD(allocated);
 	unsigned long pages;
+	bool trim;
 	int err;
 
 	gpu_buddy_driver_lock_held(mm);
@@ -2048,6 +2230,7 @@ int gpu_buddy_alloc_blocks(struct gpu_buddy *mm,
 	pages = size >> ilog2(mm->chunk_size);
 	order = fls(pages) - 1;
 	min_order = ilog2(min_block_size) - ilog2(mm->chunk_size);
+	trim = !(flags & GPU_BUDDY_TRIM_DISABLE) && original_size != size;
 
 	if (order > mm->max_order || size > mm->size) {
 		if ((flags & GPU_BUDDY_CONTIGUOUS_ALLOCATION) &&
@@ -2112,10 +2295,14 @@ int gpu_buddy_alloc_blocks(struct gpu_buddy *mm,
 			goto err_free;
 		} while (1);
 
-		if (!gpu_buddy_block_is_clear(block))
-			gpu_dirty_tracker_remove_range(&mm->dirty,
-						       gpu_buddy_block_offset(block),
-						       gpu_buddy_block_size(mm, block));
+		/*
+		 * The last block is trimmed below, which removes the dirty
+		 * ranges of the part it keeps, so leave them in mm->dirty.
+		 */
+		if (trim && pages == BIT(order))
+			INIT_LIST_HEAD(&block->dirty_extents);
+		else
+			gpu_buddy_remove_dirty(mm, block, flags);
 
 		mark_allocated(mm, block);
 		mm->avail -= gpu_buddy_block_size(mm, block);
@@ -2130,8 +2317,7 @@ int gpu_buddy_alloc_blocks(struct gpu_buddy *mm,
 	} while (1);
 
 	/* Trim the allocated block to the required size */
-	if (!(flags & GPU_BUDDY_TRIM_DISABLE) &&
-	    original_size != size) {
+	if (trim) {
 		struct list_head *trim_list;
 		LIST_HEAD(temp);
 		u64 trim_size;
@@ -2147,10 +2333,10 @@ int gpu_buddy_alloc_blocks(struct gpu_buddy *mm,
 				(size - original_size);
 		}
 
-		gpu_buddy_block_trim(mm,
-				     NULL,
-				     trim_size,
-				     trim_list);
+		/* On failure, remove the dirty ranges left in mm->dirty */
+		if (__gpu_buddy_block_trim(mm, NULL, trim_size, trim_list,
+					   flags, true))
+			gpu_buddy_remove_dirty(mm, block, 0);
 
 		if (!list_empty(&temp))
 			list_splice_tail(trim_list, &allocated);
diff --git a/drivers/gpu/tests/gpu_buddy_test.c b/drivers/gpu/tests/gpu_buddy_test.c
index 9aaca2fc6a02fb2..ec2e2fe90bfddd7 100644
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
index 8037f5a0feb1372..1e5367bacfc8415 100644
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
@@ -118,8 +135,6 @@ struct gpu_buddy_block {
 #define GPU_BUDDY_HEADER_ORDER  GENMASK_ULL(5, 0)
 	u64 header;
 
-	struct gpu_buddy_block *left;
-	struct gpu_buddy_block *right;
 	struct gpu_buddy_block *parent;
 /* public: */
 	void *private; /* owned by creator */
@@ -137,6 +152,19 @@ struct gpu_buddy_block {
 		struct list_head link;
 	};
 /* private: */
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
 	enum gpu_block_state subtree_block_state;
 	unsigned int subtree_max_alignment;
 	struct list_head tmp_link;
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

base-commit: 5eb3613c6c87bfb44d8c5758d021aee28320622b
-- 
2.53.0

