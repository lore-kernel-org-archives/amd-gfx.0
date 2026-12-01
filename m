Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A94606A338
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 10:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ly4pVzu5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8EB801120E6;
	Wed,  2 Dec 2026 10:49:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DFFE610FA83;
 Tue,  1 Dec 2026 16:01:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796140886; x=1827676886;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=yIs+Duth0mEEI9zKKkqxWhkQbqxwL+a1UGKsCWufv28=;
 b=ly4pVzu5346a0cNPjRsB8aYbxY8DWP8dJ5xyKG5DJB8OWG6PsRkD4cUb
 gj7W4Tu/yGTBnpid3zRWqGoofvZynn+gFnZC1GLMFPyhiaiuV8xiZyhJ6
 AbEVTkZEC/06/vHdVdRLYe91kESfJw1/X022SOxQXMNvTQr3PfVzjGD04
 ThMTC3y3iIx9hFQn/4ncDH0EnSdpVeXJmc/ReolBLJVqfGdAZS2s+FaUj
 WkHU7xRq8Bw4t97nxYhm4ZSwQ25AmBNlPribglguqmtoKo+GPX695KZ0T
 aV04S4jnA+qLIKprsUo3UxY9JVoqmEM90g3hd5y2u4nowgBwJRvG6dANO w==;
X-CSE-ConnectionGUID: ehwXPW58RqSqvoLoN3bsqg==
X-CSE-MsgGUID: wBQHC/iYSTaix/OVD9dVbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4991358"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4991358"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:01:25 -0800
X-CSE-ConnectionGUID: QkdplbxfRdeZ1+YLhaBhzg==
X-CSE-MsgGUID: zwWRnWszSAy6UOnvEhOCrw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4730811"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.245.21])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:01:17 -0800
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
Subject: [PATCH 11/15] resource: Make resource_lock and resource tree
 traversal available
Date: Tue,  1 Dec 2026 17:58:35 +0200
Message-ID: <20261201155844.2278-12-ilpo.jarvinen@linux.intel.com>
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

Code that needs to look at the resource tree to decide whether it can
release a resource together with the resources underneath it has to
traverse the tree, and both the check and the release must be done
under resource_lock so that no resource gets added in between.

Make resource_lock and resource_tree_next() available through ioport.h
and move resource_tree_for_each() there. As resource_tree_next() is now
public, assert that resource_lock is held.

Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
---
 include/linux/ioport.h | 21 +++++++++++++++++++++
 kernel/resource.c      | 21 +++++++--------------
 2 files changed, 28 insertions(+), 14 deletions(-)

diff --git a/include/linux/ioport.h b/include/linux/ioport.h
index f38800fb957d..830d621907b7 100644
--- a/include/linux/ioport.h
+++ b/include/linux/ioport.h
@@ -14,6 +14,7 @@
 #include <linux/bits.h>
 #include <linux/compiler.h>
 #include <linux/minmax.h>
+#include <linux/spinlock_types.h>
 #include <linux/types.h>
 /*
  * Resources are tree-like, allowing
@@ -241,6 +242,26 @@ extern struct resource ioport_resource;
 extern struct resource iomem_resource;
 extern struct resource soft_reserve_resource;
 
+/* Protects all resource trees */
+extern rwlock_t resource_lock;
+
+struct resource *resource_tree_next(struct resource *p, bool skip_children,
+				    struct resource *subtree_root);
+
+/*
+ * Traverse the resource subtree under @_root in pre-order, excluding
+ * @_root itself. With @_skip_children, only the children of @_root are
+ * traversed.
+ *
+ * Context: Caller must hold resource_lock.
+ *
+ * NOTE: '__p' is introduced to avoid shadowing '_p' outside of loop.
+ * And it is referenced to avoid unused variable warning.
+ */
+#define resource_tree_for_each(_root, _p, _skip_children)			\
+	for (typeof(_root) __root = (_root), __p = _p = __root->child;	\
+	     __p && _p; _p = resource_tree_next(_p, _skip_children, __root))
+
 extern struct resource *request_resource_conflict(struct resource *root, struct resource *new);
 extern int request_resource(struct resource *root, struct resource *new);
 extern int release_resource(struct resource *new);
diff --git a/kernel/resource.c b/kernel/resource.c
index 8d6928c638ff..fbcbdae99887 100644
--- a/kernel/resource.c
+++ b/kernel/resource.c
@@ -58,17 +58,21 @@ struct resource soft_reserve_resource = {
 	.flags	= IORESOURCE_MEM,
 };
 
-static DEFINE_RWLOCK(resource_lock);
+DEFINE_RWLOCK(resource_lock);
 
 /*
  * Return the next node of @p in pre-order tree traversal.  If
  * @skip_children is true, skip the descendant nodes of @p in
  * traversal.  If @p is a descendant of @subtree_root, only traverse
  * the subtree under @subtree_root.
+ *
+ * Context: Caller must hold resource_lock.
  */
-static struct resource *resource_tree_next(struct resource *p, bool skip_children,
-					   struct resource *subtree_root)
+struct resource *resource_tree_next(struct resource *p, bool skip_children,
+				    struct resource *subtree_root)
 {
+	lockdep_assert_held(&resource_lock);
+
 	if (!skip_children && p->child)
 		return p->child;
 	while (!p->sibling && p->parent) {
@@ -79,17 +83,6 @@ static struct resource *resource_tree_next(struct resource *p, bool skip_childre
 	return p->sibling;
 }
 
-/*
- * Traverse the resource subtree under @_root in pre-order, excluding
- * @_root itself.
- *
- * NOTE: '__p' is introduced to avoid shadowing '_p' outside of loop.
- * And it is referenced to avoid unused variable warning.
- */
-#define resource_tree_for_each(_root, _p, _skip_children)			\
-	for (typeof(_root) __root = (_root), __p = _p = __root->child;	\
-	     __p && _p; _p = resource_tree_next(_p, _skip_children, __root))
-
 #ifdef CONFIG_PROC_FS
 
 enum { MAX_IORES_LEVEL = 8 };
-- 
2.47.3

