Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BAE1606A33C
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 10:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SMp2TpHm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E538112104;
	Wed,  2 Dec 2026 10:49:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10F7310FA50;
 Tue,  1 Dec 2026 15:59:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796140753; x=1827676753;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=4hvUbZaanJ7UCPGlTsx9sM3DNuUHcqNt2Fdtq2XknuU=;
 b=SMp2TpHmHUybFBC5v2zmawBluDSfO/Zr2FG83fmpmGW4oJZdX0AHm5zM
 7UZ68V3IXwrLAvjdy62D/E8n7I6+z1SVrgg9BCPntMh3MWrPXG0GOfSsy
 m9VYenfNrl9k0PKvQASTMayvlnCRs+SCd+1dUgGdxGAo/Z3vYTHFVsl2y
 gBabuSomr8vKBonBmQ9vPCyL7NPXO5D9A8cf2vRxAejN4T0fE1IHxtLWt
 UPvy6LMJ8+GeWHDY95LOFTkZFDimIgFmOqZ+GFooBMQV4Gn3dIXT0bJcz
 bn/bsXm9vO0yjJpQ/wNs096+bZt/g96ywXfOawrdOCrzbB6g6/IANc+tU w==;
X-CSE-ConnectionGUID: uYb1xBQQTO26FHvV22Cmbg==
X-CSE-MsgGUID: UbwJqq0ZS96LUbYDizXMiA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4913656"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4913656"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:59:13 -0800
X-CSE-ConnectionGUID: 9TzncBYhRKqc36GmC/geRw==
X-CSE-MsgGUID: SliJmaTDSECCDwiYuJ8nyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13092244"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.245.21])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:59:05 -0800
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
 =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 01/15] PCI: Release all resources before restoring them in BAR
 resize rollback
Date: Tue,  1 Dec 2026 17:58:25 +0200
Message-ID: <20261201155844.2278-2-ilpo.jarvinen@linux.intel.com>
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

When BAR resize fails, pci_do_resource_release_and_resize() rolls back
by releasing, restoring and claiming resource one at a time. A resource
that has not been released yet can block restoring another resource into
its original place, which leaves some resources unassigned.

Release all saved resources first and only then restore and claim them.

Fixes: 337b1b566db0 ("PCI: Fix restoring BARs on BAR resize rollback path")
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: stable@vger.kernel.org
---
 drivers/pci/setup-bus.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index ed16ef7c26fa..b69041fbbd39 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -2449,16 +2449,29 @@ int pci_do_resource_release_and_resize(struct pci_dev *pdev, int resno, int size
 	 */
 	pci_rebar_set_size(pdev, resno, old);
 
+	/*
+	 * Release all resources first, otherwise a resource not yet released
+	 * could block restoring another resource into its original place.
+	 */
 	list_for_each_entry(dev_res, &saved, list) {
 		struct resource *res = dev_res->res;
 		struct pci_dev *dev = dev_res->dev;
 
 		i = pci_resource_num(dev, res);
 
-		if (resource_assigned(res)) {
-			release_child_resources(res);
-			pci_release_resource(dev, i);
-		}
+		if (!resource_assigned(res))
+			continue;
+
+		release_child_resources(res);
+		pci_release_resource(dev, i);
+	}
+
+	/* Restore parents before their children */
+	list_for_each_entry(dev_res, &saved, list) {
+		struct resource *res = dev_res->res;
+		struct pci_dev *dev = dev_res->dev;
+
+		i = pci_resource_num(dev, res);
 
 		pci_dev_res_restore(dev_res);
 
-- 
2.47.3

