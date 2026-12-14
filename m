Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8AA7606A322
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MrzBWwuS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E29C10FC04;
	Tue, 15 Dec 2026 08:05:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 921D610F9D6;
 Mon, 14 Dec 2026 19:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797277024; x=1828813024;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=GGzSo+gLiA1kRR5WB9bRhCgg80SkJR5deMImbtugMf8=;
 b=MrzBWwuSMcwwSCxHTZfNwIKfd3L2bkH4tTCwJSe4EC5uc099I48N2zoI
 +/w6WLZi98nADHJWW6poifudpmt+PEvFRKaWtpn2kwZpSGlLNczEexasG
 OzpT7fomz8tBrirqqHlnS3FcKL9oYCo73xc+XM3EU2tVbFrFhcyjR7ZK/
 OIc7TqSHhPuvDReDa0CCh78lLcJB4bqaldQzknZ4S6u+7gQSHPFzdVG8y
 Kn7UtX95tG092JLlORNj6+yqgG2lqVo9XEdGbVdQr7rfjLpSHQMdnDZPT
 7zLlrYpArmBZzfB0VWwjnQ9li/+Y3TRZNEUWb2pUGp/IiQOutwGjxAlbu g==;
X-CSE-ConnectionGUID: 08XIhVvqRnyysbFDMtOoKQ==
X-CSE-MsgGUID: XhPQ3okPRqSwUMWNhL+FWA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6212857"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6212857"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:37:03 -0800
X-CSE-ConnectionGUID: tdRWP0UES66Duozbk7uXaQ==
X-CSE-MsgGUID: ELPCXF3QQY6Zy3a6mMiikQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16681252"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.177])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:36:54 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: linux-pci@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>,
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
 Anthony Pighin <anthony.pighin@nokia.com>,
 Jesse Barnes <jbarnes@virtuousgeek.org>, Yinghai Lu <yinghai@kernel.org>,
 Alex Chiang <achiang@hp.com>, linux-kernel@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Subject: [PATCH v3 16/16] PCI: Release only PCI resources when releasing a
 resource tree
Date: Mon, 14 Dec 2026 21:32:59 +0200
Message-ID: <20261214193310.1954-17-ilpo.jarvinen@linux.intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com>
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 15 Dec 2026 08:05:18 +0000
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pci_bridge_release_resources() and the BAR resize rollback release
everything underneath a bridge window using release_child_resources().
Releasing children does not differentiate between PCI resources and
other resources, such as regions requested by a driver, so resources
that are in use can be ripped out. Unlike with pci_release_resource(),
IORESOURCE_UNSET is not set for the released resources, and the resource
core logs them only as "release child resource %pR", which gives no hint
of the PCI device they belong to.

Add pci_release_resource_tree() that releases a PCI resource and,
recursively, the resources of the devices on the subordinate bus that
reside underneath it. The resources of the devices behind a transparent
bridge may also reside directly in the window above the bridge. Walk the
PCI hierarchy to find those resources and compare their number with the
number of children in the resource tree. If anything else resides
underneath, such as a region requested by a driver or the BARs of
enabled VFs, fail without releasing anything. Also fail if any of the
resources is IORESOURCE_PCI_FIXED, as it cannot follow the window should
the window move. Hold resource_lock across the check and the release so
that no resource can be requested in between.

Update each released resource with pci_resource_post_release(), which
also logs the release with the PCI device and the resource name.

Move pci_res_setup_lock() to pci.h so that pci_release_resource_tree() can
assert the lock.

Use pci_release_resource_tree() in pci_bridge_release_resources() and in
the BAR resize rollback. Return the failure from
pci_bridge_release_resources() and pci_bus_release_bridge_resources(),
and do not try to release the windows above a window that could not be
released, as they cannot be released either. Because nothing remembers
the earlier failures, the retries in pci_prepare_next_assign_round() may
log the same pinned window once for each failed resource below it.

The BAR resize rollback has to release fixed resources too, so that the
windows containing them can be restored. A fixed resource keeps its
range when released and is claimed again at the same place. The saved
resources were either released before the BAR resize or not assigned at
all. A window may still fail to be released in the rollback because
pdev_assign_fixed_resources() can request a fixed resource from behind a
bridge directly in it. Skip restoring such a window.

Fixes: 5009b46025ac ("PCI: add pci_bridge_release_resources and pci_bus_release_bridge_resources")
Link: https://lore.kernel.org/linux-pci/20260727193714.598562-1-anthony.pighin@nokia.com/
Reported-by: Anthony Pighin <anthony.pighin@nokia.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
---
 drivers/pci/pci.h       |   7 +++
 drivers/pci/setup-bus.c |  54 +++++++++++--------
 drivers/pci/setup-res.c | 113 ++++++++++++++++++++++++++++++++++++++++
 3 files changed, 152 insertions(+), 22 deletions(-)

diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 0ea55c069c11..bd832dcdbe68 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -376,6 +376,11 @@ bool pci_hp_spurious_link_change(struct pci_dev *pdev);
 extern struct rw_semaphore pci_bus_sem;
 extern struct mutex pci_slot_mutex;
 
+static inline struct mutex *pci_res_setup_lock(const struct pci_bus *bus)
+{
+	return &pci_find_host_bridge(bus)->res_setup_lock;
+}
+
 extern raw_spinlock_t pci_lock;
 
 extern unsigned int pci_pm_d3hot_delay;
@@ -607,6 +612,8 @@ struct resource *pbus_select_window(struct pci_bus *bus,
 				    const struct resource *res);
 void pci_reassigndev_resource_alignment(struct pci_dev *dev);
 void pci_disable_bridge_window(struct pci_dev *dev);
+int pci_release_resource_tree(struct pci_dev *dev, int resno,
+			      bool release_fixed);
 struct pci_bus *pci_bus_get(struct pci_bus *bus);
 void pci_bus_put(struct pci_bus *bus);
 
diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index c8f5c06d38b2..7a832d52b710 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -42,11 +42,6 @@
 unsigned int pci_flags;
 EXPORT_SYMBOL_GPL(pci_flags);
 
-static struct mutex *pci_res_setup_lock(const struct pci_bus *bus)
-{
-	return &pci_find_host_bridge(bus)->res_setup_lock;
-}
-
 struct pci_dev_resource {
 	struct list_head list;
 	struct resource *res;
@@ -1677,25 +1672,24 @@ static void __pci_bridge_assign_resources(struct pci_dev *bridge,
 		pci_dev_res_free_list(add_list);
 }
 
-static void pci_bridge_release_resources(struct pci_bus *bus,
-					 struct resource *b_win)
+static int pci_bridge_release_resources(struct pci_bus *bus,
+					struct resource *b_win)
 {
 	struct pci_dev *dev = bus->self;
 	int idx, ret;
 
 	if (!resource_assigned(b_win))
-		return;
+		return 0;
 
 	idx = pci_resource_num(dev, b_win);
 
-	/* If there are children, release them all */
-	release_child_resources(b_win);
-
-	ret = pci_release_resource(dev, idx);
+	ret = pci_release_resource_tree(dev, idx, false);
 	if (ret)
-		return;
+		return ret;
 
 	pci_setup_one_bridge_window(dev, idx);
+
+	return 0;
 }
 
 enum release_type {
@@ -1707,12 +1701,13 @@ enum release_type {
  * Try to release PCI bridge resources from leaf bridge, so we can allocate
  * a larger window later.
  */
-static void pci_bus_release_bridge_resources(struct pci_bus *bus,
-					     struct resource *b_win,
-					     enum release_type rel_type)
+static int pci_bus_release_bridge_resources(struct pci_bus *bus,
+					    struct resource *b_win,
+					    enum release_type rel_type)
 {
 	struct pci_dev *dev;
 	bool is_leaf_bridge = true;
+	int ret = 0;
 
 	list_for_each_entry(dev, &bus->devices, bus_list) {
 		struct pci_bus *b = dev->subordinate;
@@ -1733,18 +1728,25 @@ static void pci_bus_release_bridge_resources(struct pci_bus *bus,
 			if (res->parent != b_win)
 				continue;
 
-			pci_bus_release_bridge_resources(b, res, rel_type);
+			if (pci_bus_release_bridge_resources(b, res, rel_type))
+				ret = -EBUSY;
 		}
 	}
 
+	/* A window above an unreleased window cannot be released either */
+	if (ret)
+		return ret;
+
 	if (pci_is_root_bus(bus))
-		return;
+		return 0;
 
 	if (bus->self->hdr_type != PCI_HEADER_TYPE_BRIDGE)
-		return;
+		return 0;
 
 	if ((rel_type == whole_subtree) || is_leaf_bridge)
-		pci_bridge_release_resources(bus, b_win);
+		return pci_bridge_release_resources(bus, b_win);
+
+	return 0;
 }
 
 static void pci_bus_dump_res(struct pci_bus *bus)
@@ -2522,8 +2524,8 @@ static int __pci_do_resource_release_and_resize(struct pci_dev *pdev,
 		if (!resource_assigned(res))
 			continue;
 
-		release_child_resources(res);
-		pci_release_resource(dev, i);
+		/* Fixed resources too, so their windows can be restored */
+		pci_release_resource_tree(dev, i, true);
 	}
 
 	/* Restore parents before their children */
@@ -2533,6 +2535,14 @@ static int __pci_do_resource_release_and_resize(struct pci_dev *pdev,
 
 		i = pci_resource_num(dev, res);
 
+		/*
+		 * pdev_assign_fixed_resources() may have requested a fixed
+		 * resource from further below directly in this window, so the
+		 * window stays in place.
+		 */
+		if (resource_assigned(res))
+			continue;
+
 		pci_dev_res_restore(dev_res);
 
 		if (pci_claim_resource(dev, i)) {
diff --git a/drivers/pci/setup-res.c b/drivers/pci/setup-res.c
index effddf7ca252..b9677a3cdbf9 100644
--- a/drivers/pci/setup-res.c
+++ b/drivers/pci/setup-res.c
@@ -18,6 +18,7 @@
 #include <linux/pci.h>
 #include <linux/errno.h>
 #include <linux/ioport.h>
+#include <linux/lockdep.h>
 #include <linux/cache.h>
 #include <linux/slab.h>
 #include "pci.h"
@@ -523,6 +524,118 @@ int pci_release_resource(struct pci_dev *dev, int resno)
 }
 EXPORT_SYMBOL(pci_release_resource);
 
+/*
+ * Check whether @res of @dev can be released together with everything
+ * underneath it. Directly underneath @res, only resources of the devices
+ * on the subordinate bus of @dev, or behind transparent bridges on it, are
+ * allowed, and the same applies to each of them in turn. Anything else,
+ * such as a region requested by a driver or the BARs of enabled VFs, pins
+ * @res in place. So does an IORESOURCE_PCI_FIXED resource anywhere in the
+ * tree, unless @release_fixed is set.
+ */
+static bool pci_can_release_resource_tree(struct pci_dev *dev,
+					  struct resource *res,
+					  bool release_fixed)
+{
+	unsigned int children = 0, pci_children = 0;
+	struct pci_bus *bus = dev->subordinate;
+	struct pci_dev *child;
+	int resno = pci_resource_num(dev, res);
+	const char *res_name = pci_resource_name(dev, resno);
+	struct resource *r;
+
+	lockdep_assert_held_write(&resource_lock);
+
+	if (!release_fixed && (res->flags & IORESOURCE_PCI_FIXED)) {
+		pci_info(dev, "%s %pR: can't release; fixed resource\n",
+			 res_name, res);
+		return false;
+	}
+
+	resource_tree_for_each(res, r, true)
+		children++;
+
+	if (!children)
+		return true;
+
+	if (bus) {
+		pci_bus_for_each_window_resource(bus, res, child, r) {
+			pci_children++;
+			if (!pci_can_release_resource_tree(child, r,
+							   release_fixed))
+				return false;
+		}
+	}
+
+	if (children != pci_children) {
+		pci_info(dev, "%s %pR: can't release; contains resources in use\n",
+			 res_name, res);
+		return false;
+	}
+
+	return true;
+}
+
+static void __pci_release_resource_tree(struct pci_dev *dev,
+					struct resource *res)
+{
+	int resno = pci_resource_num(dev, res);
+	struct pci_bus *bus = dev->subordinate;
+	struct pci_dev *child;
+	struct resource *r;
+
+	lockdep_assert_held_write(&resource_lock);
+
+	if (bus) {
+		pci_bus_for_each_window_resource(bus, res, child, r)
+			__pci_release_resource_tree(child, r);
+	}
+
+	if (release_resource_locked(res)) {
+		const char *res_name = pci_resource_name(dev, resno);
+
+		pci_dbg(dev, "%s %pR: can't release\n", res_name, res);
+		return;
+	}
+
+	pci_resource_post_release(dev, resno);
+}
+
+/**
+ * pci_release_resource_tree - Release a PCI resource and its PCI descendants
+ * @dev: PCI device
+ * @resno: Resource number
+ * @release_fixed: Also release IORESOURCE_PCI_FIXED resources
+ *
+ * Release @resno of @dev and, recursively, the resources of the devices
+ * on the subordinate bus underneath it, including those behind transparent
+ * bridges. If anything else resides underneath, nothing is released.
+ *
+ * Context: The caller must hold the host bridge's res_setup_lock and
+ * pci_bus_sem. Takes resource_lock for writing.
+ *
+ * Return: 0 on success, or -EBUSY if @resno could not be released.
+ */
+int pci_release_resource_tree(struct pci_dev *dev, int resno,
+			      bool release_fixed)
+{
+	struct resource *res = pci_resource_n(dev, resno);
+
+	lockdep_assert_held(pci_res_setup_lock(dev->bus));
+
+	guard(write_lock)(&resource_lock);
+
+	if (!resource_assigned(res))
+		return 0;
+
+	if (!pci_can_release_resource_tree(dev, res, release_fixed))
+		return -EBUSY;
+
+	__pci_release_resource_tree(dev, res);
+
+	return 0;
+}
+
 int pci_enable_resources(struct pci_dev *dev, int mask)
 {
 	u16 cmd, old_cmd;
-- 
2.47.3

