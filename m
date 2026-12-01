Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C425606A33C
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 10:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LKYjly9t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6144F1120E0;
	Wed,  2 Dec 2026 10:49:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AFBF810FA7D;
 Tue,  1 Dec 2026 16:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796140968; x=1827676968;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=T5Gqe7w0ujForzUqnGnXHOxk7uyR06PIbGIxm+9OS3Y=;
 b=LKYjly9tDkCKDIEZ0yYlb+AO4BN/UWlq64VD8SrkNhkwiD7TwLWXKlId
 JAVZkoBaT+39BkGElKYbB9I3/OlwtX7OwJeu30MW7Rz6FIROt/RYoIe8o
 KC5e81xX/VUS1knAdbZ+dEbO2AB+eFZG+8ueBLvirOTlOwM4GiS7zLt2J
 Kjh6vnGQOvr6v7NtSZjYF4M5bWkRR5uLjryAp0hLvnGJk19AfE7LQE0ZF
 zM3+J7ktyNPbyYlTlM6LyuO1dINXljkcCBMytbXWzNgWDsf0sHgBGzSUB
 PIs0tVsesaE66ypmeoy0kGksJ6a5pBdIVYl7Nlaaq6T1G4R+pHjRRT/Hn Q==;
X-CSE-ConnectionGUID: txg4QR3mQfK+q2HF520P6Q==
X-CSE-MsgGUID: dKxQozpoQTKVJmrr9VTfIA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5033897"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5033897"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:02:15 -0800
X-CSE-ConnectionGUID: 8zDvb+TBQ0qNSEHhYuIZxA==
X-CSE-MsgGUID: Uc1XK+eeTdKu3TQsYic1GQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13140794"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.245.21])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:02:08 -0800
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
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Subject: [PATCH 15/15] PCI: Release only PCI resources when releasing a
 resource tree
Date: Tue,  1 Dec 2026 17:58:39 +0200
Message-ID: <20261201155844.2278-16-ilpo.jarvinen@linux.intel.com>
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
enabled VFs, fail without releasing anything. Hold resource_lock across
the check and the release so that no resource can be requested in
between.

Update each released resource with pci_resource_post_release(), which
also logs the release with the PCI device and the resource name.

Use pci_release_resource_tree() in pci_bridge_release_resources() and in
the BAR resize rollback. All saved resources were released once before
the BAR resize, so releasing them in the rollback is not expected to
fail. Warn and skip restoring a resource if it does.

Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
---
 drivers/pci/pci.h       |  1 +
 drivers/pci/setup-bus.c | 12 ++---
 drivers/pci/setup-res.c | 97 +++++++++++++++++++++++++++++++++++++++++
 3 files changed, 104 insertions(+), 6 deletions(-)

diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 9d0cbe6c8991..09457fc8e11d 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -604,6 +604,7 @@ struct resource *pbus_select_window(struct pci_bus *bus,
 				    const struct resource *res);
 void pci_reassigndev_resource_alignment(struct pci_dev *dev);
 void pci_disable_bridge_window(struct pci_dev *dev);
+int pci_release_resource_tree(struct pci_dev *dev, int resno);
 struct pci_bus *pci_bus_get(struct pci_bus *bus);
 void pci_bus_put(struct pci_bus *bus);
 
diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index e5bbde75337d..18c8db2a6f28 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -1666,10 +1666,7 @@ static void pci_bridge_release_resources(struct pci_bus *bus,
 
 	idx = pci_resource_num(dev, b_win);
 
-	/* If there are children, release them all */
-	release_child_resources(b_win);
-
-	ret = pci_release_resource(dev, idx);
+	ret = pci_release_resource_tree(dev, idx);
 	if (ret)
 		return;
 
@@ -2471,8 +2468,7 @@ int pci_do_resource_release_and_resize(struct pci_dev *pdev, int resno, int size
 		if (!resource_assigned(res))
 			continue;
 
-		release_child_resources(res);
-		pci_release_resource(dev, i);
+		pci_release_resource_tree(dev, i);
 	}
 
 	/* Restore parents before their children */
@@ -2482,6 +2478,10 @@ int pci_do_resource_release_and_resize(struct pci_dev *pdev, int resno, int size
 
 		i = pci_resource_num(dev, res);
 
+		/* All saved resources were released once before the resize */
+		if (WARN_ON_ONCE(resource_assigned(res)))
+			continue;
+
 		pci_dev_res_restore(dev_res);
 
 		if (pci_claim_resource(dev, i))
diff --git a/drivers/pci/setup-res.c b/drivers/pci/setup-res.c
index a56e0cc3db58..8440c780bc92 100644
--- a/drivers/pci/setup-res.c
+++ b/drivers/pci/setup-res.c
@@ -498,6 +498,103 @@ int pci_release_resource(struct pci_dev *dev, int resno)
 }
 EXPORT_SYMBOL(pci_release_resource);
 
+/*
+ * Check whether @res of @dev can be released together with everything
+ * underneath it. Directly underneath @res, only resources of the devices
+ * on the subordinate bus of @dev, or behind transparent bridges on it, are
+ * allowed, and the same applies to each of them in turn. Anything else,
+ * such as a region requested by a driver or the BARs of enabled VFs, pins
+ * @res in place.
+ */
+static bool pci_can_release_resource_tree(struct pci_dev *dev,
+					  struct resource *res)
+{
+	unsigned int children = 0, pci_children = 0;
+	struct pci_bus *bus = dev->subordinate;
+	struct pci_dev *child;
+	struct resource *r;
+
+	lockdep_assert_held_write(&resource_lock);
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
+			if (!pci_can_release_resource_tree(child, r))
+				return false;
+		}
+	}
+
+	if (children != pci_children) {
+		int resno = pci_resource_num(dev, res);
+		const char *res_name = pci_resource_name(dev, resno);
+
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
+ *
+ * Release @resno of @dev and, recursively, the resources of the devices
+ * on the subordinate bus underneath it, including those behind transparent
+ * bridges. If anything else resides underneath, nothing is released.
+ *
+ * Return: 0 on success, or -EBUSY if @resno could not be released.
+ */
+int pci_release_resource_tree(struct pci_dev *dev, int resno)
+{
+	struct resource *res = pci_resource_n(dev, resno);
+
+	guard(write_lock)(&resource_lock);
+
+	if (!resource_assigned(res))
+		return 0;
+
+	if (!pci_can_release_resource_tree(dev, res))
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

