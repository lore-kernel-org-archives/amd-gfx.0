Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB5A606A321
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j342b9B+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A6F7F10FC1E;
	Tue, 15 Dec 2026 08:05:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E1A8910F9D2;
 Mon, 14 Dec 2026 19:36:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797276996; x=1828812996;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=2Z2iqBr3yRQ+ur7vpjoYxYI7tck3k0CHda5ja4odr9I=;
 b=j342b9B+/6EZUcXGr/WWdlPN14jKnJIRIa5bYu8B4MIMXMNBYjx1ssK/
 70+JdL+PeZptS3Kclc6gwp+s3DUmSAuFtmLiFt+P+ImTlUuRvCUpXO3d0
 14N1cj+tohORakDaoTvbI5Mi5gx9f17bt6TL39sdMhnDAtfjk4Q/5g7Yl
 QuzbEKqacxWnE0QJMU4poWg22l0KWQ9OCpGUt/tWuKFJVTFvBeJ5ExNB2
 qR+SY1FxwwcakmUOYFGVA9q9SR+O9CEoGOVVxS4LxAb+fhAu2Irm7OjqA
 oV603OZ/qVsaJ8J0pnSgm6KhXk55zzclKL8u3xfMX9xEuR4R/isrumXc3 Q==;
X-CSE-ConnectionGUID: KBqH0soBR+eutmWYA2Qlgw==
X-CSE-MsgGUID: LHp5kDfjRX6/vRkN40OIqw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6229536"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6229536"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:36:34 -0800
X-CSE-ConnectionGUID: XOb5lERlSreKQGly9/1Vfw==
X-CSE-MsgGUID: fT3DIPZkRKmnzj2fw4ycnQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="18390525"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.177])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:36:27 -0800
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
 Anthony Pighin <anthony.pighin@nokia.com>, linux-kernel@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Subject: [PATCH v3 14/16] PCI: Add iterators for devices and resources in bus
 windows
Date: Mon, 14 Dec 2026 21:32:57 +0200
Message-ID: <20261214193310.1954-15-ilpo.jarvinen@linux.intel.com>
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
 drivers/pci/bus.c | 36 ++++++++++++++++++++++++++++++++++++
 drivers/pci/pci.h | 27 +++++++++++++++++++++++++++
 2 files changed, 63 insertions(+)

diff --git a/drivers/pci/bus.c b/drivers/pci/bus.c
index 655ed53436d3..c44a949ce06b 100644
--- a/drivers/pci/bus.c
+++ b/drivers/pci/bus.c
@@ -12,6 +12,7 @@
 #include <linux/pci.h>
 #include <linux/errno.h>
 #include <linux/ioport.h>
+#include <linux/lockdep.h>
 #include <linux/of.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
@@ -490,6 +491,41 @@ void pci_walk_bus_locked(struct pci_bus *top, int (*cb)(struct pci_dev *, void *
 	__pci_walk_bus(top, cb, userdata);
 }
 
+/* Return the device after @dev for pci_bus_for_each_window_dev() */
+struct pci_dev *pci_bus_next_window_dev(struct pci_bus *bus,
+					struct pci_dev *dev)
+{
+	struct pci_dev *child;
+	struct pci_bus *b;
+
+	lockdep_assert_held(&pci_bus_sem);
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
index bfa5f88a6ae5..0ea55c069c11 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -6,6 +6,7 @@
 #include <linux/align.h>
 #include <linux/bitfield.h>
 #include <linux/pci.h>
+#include <linux/util_macros.h>
 #include <trace/events/pci.h>
 
 struct pcie_tlp_log;
@@ -544,6 +545,32 @@ bool pci_bus_clip_resource(struct pci_dev *dev, int idx);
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
+ *
+ * Context: Caller must hold pci_bus_sem.
+ */
+#define pci_bus_for_each_window_dev(bus, dev)				\
+	for (dev = pci_bus_next_window_dev(bus, NULL); dev;		\
+	     dev = pci_bus_next_window_dev(bus, dev))
+
+/*
+ * Iterate over the resources of the devices of
+ * pci_bus_for_each_window_dev() that reside directly in window @win. This
+ * expands to nested loops, so break does not end the iteration.
+ *
+ * Context: Caller must hold pci_bus_sem and resource_lock.
+ */
+#define pci_bus_for_each_window_resource(bus, win, dev, res)		\
+	pci_bus_for_each_window_dev(bus, dev)				\
+		pci_dev_for_each_resource(dev, res)			\
+			for_each_if((res)->parent == (win))
 
 const char *pci_resource_name(struct pci_dev *dev, unsigned int i);
 bool pci_resource_is_optional(const struct pci_dev *dev, int resno);
-- 
2.47.3

