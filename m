Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B37606A32A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 10:49:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n09N/IRn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C8BCD1120FF;
	Wed,  2 Dec 2026 10:49:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E2D810FA49;
 Tue,  1 Dec 2026 16:02:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796140923; x=1827676923;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=XefjdUqHihzNcBZ6/A1xfh5gYFKKi6O91VnDncgmVO8=;
 b=n09N/IRn4gIk76kwVzlniVHlS/fVG4+3AdVlHaffc3a4oPjN/HwauPLd
 pdYR9L8bFWbbbfeLVEDU7D3MqDl95M0paOseL+8IqzK+oOhv8zulMKV1k
 s+yuuJ7nqxYT9TGFZKEBINj8YaJBGToUgCQYLL98jfL6FmKN5gMCMUeIn
 RwK7Qm8xDiXmHvs02oj1lIMlNtUtCIzDSibCIAKtyP2oLfUJekhpoGqAA
 8ynszwYknFyMWmnUfaW+bh0Jvjeda1WU53LjFu+DJgjn6U8pEIyJzAb4H
 1goRiGL3pDP7hN8eWua886fCEv1xLPuWZq3DG1ynHT7MwRSgcOh1QZWBE g==;
X-CSE-ConnectionGUID: mbQmk8+mRpOVgitiOYE0lQ==
X-CSE-MsgGUID: ami8rbTGT9+/jN9CWaS4gA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5098497"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5098497"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:02:03 -0800
X-CSE-ConnectionGUID: khLiCo8DSRSkCa9cZtHvwQ==
X-CSE-MsgGUID: izkgMgedRQeQNySr6WSqUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13399727"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.245.21])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:01:55 -0800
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
Subject: [PATCH 14/15] PCI: Add iterators for devices and resources in bus
 windows
Date: Tue,  1 Dec 2026 17:58:38 +0200
Message-ID: <20261201155844.2278-15-ilpo.jarvinen@linux.intel.com>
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

A transparent (subtractive decode) bridge also forwards addresses that
fall outside of its own windows, so the resources of the devices behind
it may reside directly in the windows of the bus the bridge is on. Code
that looks for the resources within the windows of a bus has to walk the
devices behind transparent bridges too.

Add pci_bus_for_each_window_dev() that walks the devices on a bus and on
the buses below its transparent bridges, and
pci_bus_for_each_window_resource() that walks the resources of those
devices that reside directly in a given window of the bus.

Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
---
 drivers/pci/bus.c | 33 +++++++++++++++++++++++++++++++++
 drivers/pci/pci.h | 22 ++++++++++++++++++++++
 2 files changed, 55 insertions(+)

diff --git a/drivers/pci/bus.c b/drivers/pci/bus.c
index 655ed53436d3..f70b4cfc07bf 100644
--- a/drivers/pci/bus.c
+++ b/drivers/pci/bus.c
@@ -490,6 +490,39 @@ void pci_walk_bus_locked(struct pci_bus *top, int (*cb)(struct pci_dev *, void *
 	__pci_walk_bus(top, cb, userdata);
 }
 
+/* Return the device after @dev for pci_bus_for_each_window_dev() */
+struct pci_dev *pci_bus_next_window_dev(struct pci_bus *bus,
+					struct pci_dev *dev)
+{
+	struct pci_dev *child;
+	struct pci_bus *b;
+
+	if (!dev)
+		return list_first_entry_or_null(&bus->devices, struct pci_dev,
+						bus_list);
+
+	if (dev->transparent && dev->subordinate) {
+		child = list_first_entry_or_null(&dev->subordinate->devices,
+						 struct pci_dev, bus_list);
+		if (child)
+			return child;
+	}
+
+	/*
+	 * Ascend back from transparent buses, but no higher than the original
+	 * bus.
+	 */
+	b = dev->bus;
+	while (list_is_last(&dev->bus_list, &b->devices)) {
+		if (b == bus)
+			return NULL;
+		dev = b->self;
+		b = dev->bus;
+	}
+
+	return list_next_entry(dev, bus_list);
+}
+
 struct pci_bus *pci_bus_get(struct pci_bus *bus)
 {
 	if (bus)
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 77efa4c5c960..9d0cbe6c8991 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -6,6 +6,7 @@
 #include <linux/align.h>
 #include <linux/bitfield.h>
 #include <linux/pci.h>
+#include <linux/util_macros.h>
 #include <trace/events/pci.h>
 
 struct pcie_tlp_log;
@@ -546,6 +547,27 @@ bool pci_bus_clip_resource(struct pci_dev *dev, int idx);
 void pci_walk_bus_locked(struct pci_bus *top,
 			 int (*cb)(struct pci_dev *, void *),
 			 void *userdata);
+struct pci_dev *pci_bus_next_window_dev(struct pci_bus *bus,
+					struct pci_dev *dev);
+
+/*
+ * Iterate over the devices whose resources may reside directly in the
+ * windows of @bus: the devices on @bus and, recursively, the devices
+ * below its transparent bridges. A transparent bridge also forwards
+ * accesses outside of its own windows.
+ */
+#define pci_bus_for_each_window_dev(bus, dev)				\
+	for (dev = pci_bus_next_window_dev(bus, NULL); dev;		\
+	     dev = pci_bus_next_window_dev(bus, dev))
+
+/*
+ * Iterate over the resources of the devices of
+ * pci_bus_for_each_window_dev() that reside directly in window @win.
+ */
+#define pci_bus_for_each_window_resource(bus, win, dev, res)		\
+	pci_bus_for_each_window_dev(bus, dev)				\
+		pci_dev_for_each_resource(dev, res)			\
+			for_each_if((res)->parent == (win))
 
 const char *pci_resource_name(struct pci_dev *dev, unsigned int i);
 bool pci_resource_is_optional(const struct pci_dev *dev, int resno);
-- 
2.47.3

