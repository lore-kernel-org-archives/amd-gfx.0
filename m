Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC3B5606A322
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B3xCsJ4H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9383510FC0C;
	Tue, 15 Dec 2026 08:05:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 372D210EC39;
 Mon, 14 Dec 2026 19:34:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797276849; x=1828812849;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=t4WtAUC4VcoMg6qlu2jV/3/Za6moUe4/ypb6vAZcXmU=;
 b=B3xCsJ4H6zuomBOxQJT2KJiWhmpxN8oT2BsB1nxprGAu9Elwih2HDFcB
 HknjBK5/AH/lMsJ9im5stskH1Ob8bc8YWgvF9JGpvb7dFFLRxmzBTI1J8
 j8usF79csEJN7X+mYxinNgE54x5vVSTfF3BFfGSR8Z168CzkXZOzdXg/t
 xs9+hZ2hXaDURFfKu8V2Sw6l6I2Oy0vWYr8eSMg3fY1Gwrr9lB7joVlY1
 cIlxmKyFagWHosMTUeXP1Tzd1qiWHF5pWi5o8YOTxkXwce90GQ0kHsCo4
 gmO38hBSFJV4OVB5lKDHQcqIhligTC3MfX9QmYB+oOpqHQcnZlevHJ2Yj Q==;
X-CSE-ConnectionGUID: WFhHLsY7SxS0waOlX+I4aw==
X-CSE-MsgGUID: HePM8BlHQEi5r/Yo6QbLTg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6285545"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6285545"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:34:09 -0800
X-CSE-ConnectionGUID: 81P3tfexQbaj9RhMiLBjTw==
X-CSE-MsgGUID: 0yKqtD+UTrmMn6+zdME87w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16945197"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.177])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:34:00 -0800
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
 =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v3 03/16] PCI: Set new BAR Size only after releasing the BARs
 for BAR resize
Date: Mon, 14 Dec 2026 21:32:46 +0200
Message-ID: <20261214193310.1954-4-ilpo.jarvinen@linux.intel.com>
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

pci_do_resource_release_and_resize() sets the new BAR Size before it
saves and releases the BARs that share the bridge window with the BAR
being resized. The BAR Size decides which bits of the Base Address
Register are read-only, so the address in the resized BAR may lose its
low bits right away.

Saving the BARs needs memory allocations, which can fail. If that
happens before the resized BAR has been saved, the BAR resize rollback
restores the old BAR Size but cannot restore the address of the resized
BAR, which leaves the BAR and its resource out of sync.

Nothing requires setting the new BAR Size that early. Set it only after
all the BARs have been saved and released, right before the resource is
resized.

Fixes: 337b1b566db0 ("PCI: Fix restoring BARs on BAR resize rollback path")
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: stable@vger.kernel.org
---
 drivers/pci/setup-bus.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index ed307b7a2021..70c7e59c55a0 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -2443,10 +2443,6 @@ static int __pci_do_resource_release_and_resize(struct pci_dev *pdev,
 	if (old < 0)
 		return old;
 
-	ret = pci_rebar_set_size(pdev, resno, size);
-	if (ret)
-		return ret;
-
 	pci_dev_for_each_resource(pdev, r, i) {
 		if (i >= PCI_BRIDGE_RESOURCES)
 			break;
@@ -2463,12 +2459,16 @@ static int __pci_do_resource_release_and_resize(struct pci_dev *pdev,
 		pci_release_resource(pdev, i);
 	}
 
+	ret = pci_rebar_set_size(pdev, resno, size);
+	if (ret)
+		goto restore;
+
 	pci_resize_resource_set_size(pdev, resno, size);
 
 	if (bridge) {
 		ret = pbus_reassign_bridge_resources(bus, res, &saved);
 		if (ret)
-			goto restore;
+			goto restore_size;
 	} else {
 		/* No bridge window to adjust; let the core reassign the bus. */
 		__pci_bus_assign_resources(bus, NULL, NULL);
@@ -2476,7 +2476,7 @@ static int __pci_do_resource_release_and_resize(struct pci_dev *pdev,
 		list_for_each_entry(dev_res, &saved, list) {
 			if (!resource_assigned(dev_res->res)) {
 				ret = -ENOSPC;
-				goto restore;
+				goto restore_size;
 			}
 		}
 	}
@@ -2485,7 +2485,7 @@ static int __pci_do_resource_release_and_resize(struct pci_dev *pdev,
 	pci_dev_res_free_list(&saved);
 	return ret;
 
-restore:
+restore_size:
 	/*
 	 * Revert to the old configuration.
 	 *
@@ -2495,6 +2495,7 @@ static int __pci_do_resource_release_and_resize(struct pci_dev *pdev,
 	 */
 	pci_rebar_set_size(pdev, resno, old);
 
+restore:
 	/*
 	 * Release all resources first, otherwise a resource not yet released
 	 * could block restoring another resource into its original place.
-- 
2.47.3

