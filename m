Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F07D7606A337
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 10:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i8EO0kIX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 68BCC112114;
	Wed,  2 Dec 2026 10:49:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5953F10FA7F;
 Tue,  1 Dec 2026 16:01:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796140878; x=1827676878;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=aBOU4oskqe2gNPSXpRsa90L2tfLcMpZJ7xpzNcOV/x4=;
 b=i8EO0kIXUpTLAYyGoP3aLJae5nV1ooCdzk0ZfEBZdwjUiFPm4BsSs5wU
 xpsj0raM/6O4xCkst8gx5GYTPHOeIOGvd0PW3PbJU61SSurOUQhC/cGJq
 xezFU7iKv5Sqa2wyHfB9XZGctx6Sv2Eh9CtdpCfQprJi8WMiCOGE+s4TI
 L32CegwVf3uy/8Fj1kt6zo52FJDQJRDP+ATj3kB9JeZmLjtCZPius4giB
 rJpCmACS5mlMYd2GHxhDmgFYk+49HLFVQgB4GUgPsRZmCwcd+AQ0dLjja
 +J95obY8RbMooKavvSpvL/4QE0rU+wx0MMpRNdQLWSWqWOxjr83dCIqJA Q==;
X-CSE-ConnectionGUID: 07VfOEH5RvaIfXmm5NcYlA==
X-CSE-MsgGUID: zBxq6L5eRqCJvgOYJCXGXg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4991313"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4991313"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:01:12 -0800
X-CSE-ConnectionGUID: rIrvNoadTB2DCj96E9jtmQ==
X-CSE-MsgGUID: IXE7xWueRNWm8gh4nMkt+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4730707"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.245.21])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:01:03 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
 Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>,
 Rob Herring <robh@kernel.org>,
 =?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kw@linux.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 =?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Subject: [PATCH 10/15] resource: Rename next_resource() and for_each_resource()
Date: Tue,  1 Dec 2026 17:58:34 +0200
Message-ID: <20261201155844.2278-11-ilpo.jarvinen@linux.intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201155844.2278-1-ilpo.jarvinen@linux.intel.com>
References: <20261201155844.2278-1-ilpo.jarvinen@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:49:01 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The names of next_resource() and for_each_resource() do not tell that
they traverse the resource tree. for_each_resource() is also already
used by drbd for its own resources, which prevents making the macro
available outside of resource.c under that name.

Rename next_resource() to resource_tree_next() and for_each_resource()
to resource_tree_for_each().

No functional changes.

Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
---
 kernel/resource.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/kernel/resource.c b/kernel/resource.c
index 1b64a65fc591..8d6928c638ff 100644
--- a/kernel/resource.c
+++ b/kernel/resource.c
@@ -66,8 +66,8 @@ static DEFINE_RWLOCK(resource_lock);
  * traversal.  If @p is a descendant of @subtree_root, only traverse
  * the subtree under @subtree_root.
  */
-static struct resource *next_resource(struct resource *p, bool skip_children,
-				      struct resource *subtree_root)
+static struct resource *resource_tree_next(struct resource *p, bool skip_children,
+					   struct resource *subtree_root)
 {
 	if (!skip_children && p->child)
 		return p->child;
@@ -86,9 +86,9 @@ static struct resource *next_resource(struct resource *p, bool skip_children,
  * NOTE: '__p' is introduced to avoid shadowing '_p' outside of loop.
  * And it is referenced to avoid unused variable warning.
  */
-#define for_each_resource(_root, _p, _skip_children) \
+#define resource_tree_for_each(_root, _p, _skip_children)			\
 	for (typeof(_root) __root = (_root), __p = _p = __root->child;	\
-	     __p && _p; _p = next_resource(_p, _skip_children, __root))
+	     __p && _p; _p = resource_tree_next(_p, _skip_children, __root))
 
 #ifdef CONFIG_PROC_FS
 
@@ -102,7 +102,7 @@ static void *r_start(struct seq_file *m, loff_t *pos)
 	loff_t l = *pos;
 
 	read_lock(&resource_lock);
-	for_each_resource(root, p, false) {
+	resource_tree_for_each(root, p, false) {
 		if (l-- == 0)
 			break;
 	}
@@ -116,7 +116,7 @@ static void *r_next(struct seq_file *m, void *v, loff_t *pos)
 
 	(*pos)++;
 
-	return (void *)next_resource(p, false, NULL);
+	return (void *)resource_tree_next(p, false, NULL);
 }
 
 static void r_stop(struct seq_file *m, void *v)
@@ -388,7 +388,7 @@ static int find_next_res(struct resource *parent, resource_size_t start,
 
 	read_lock(&resource_lock);
 
-	for_each_resource(parent, p, skip_children) {
+	resource_tree_for_each(parent, p, skip_children) {
 		/* If we passed the resource we are looking for, stop */
 		if (p->start > end) {
 			p = NULL;
@@ -654,7 +654,7 @@ static int __region_intersects(struct resource *parent, resource_size_t start,
 		 * |-- "System RAM" --||-- "CXL Window 0a" --|
 		 */
 		covered = false;
-		for_each_resource(p, dp, false) {
+		resource_tree_for_each(p, dp, false) {
 			if (!resource_overlaps(dp, &res))
 				continue;
 			if (is_type_match(dp, flags, desc)) {
@@ -1869,7 +1869,7 @@ int iomem_map_sanity_check(resource_size_t addr, unsigned long size)
 	int err = 0;
 
 	read_lock(&resource_lock);
-	for_each_resource(&iomem_resource, p, false) {
+	resource_tree_for_each(&iomem_resource, p, false) {
 		/*
 		 * We can probably skip the resources without
 		 * IORESOURCE_IO attribute?
@@ -1918,7 +1918,7 @@ bool resource_is_exclusive(struct resource *root, u64 addr, resource_size_t size
 	struct resource *p;
 
 	read_lock(&resource_lock);
-	for_each_resource(root, p, skip_children) {
+	resource_tree_for_each(root, p, skip_children) {
 		if (p->start >= addr + size)
 			break;
 		if (p->end < addr) {
-- 
2.47.3

