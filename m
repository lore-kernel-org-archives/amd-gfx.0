Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB01606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AjdSrDw/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1710A10FC20;
	Tue, 15 Dec 2026 08:05:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E76010F9D5;
 Mon, 14 Dec 2026 19:36:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797276981; x=1828812981;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=KK4JBVykmqh8iRJ3ShizmkB5ySHmqCzFA26z8YHf+FY=;
 b=AjdSrDw/7jdLdFIwkjncoUm0ykMSf7p9tErgQzXvwZlJdfbSBYbgOpqw
 diJa++PUTlQbAL+ZoXYwh/SAGTR83Y/MZ8CPHxLH/TJC1iRnuYTLAKu9E
 qqQe2xySQBJWC7SVbY4NoxRN0VVO3ezFUpd+QoaPWQoIt1c+ZjrPjQUaK
 469cXi3JWlFIFnE2wr1fNzKS63svsMJiOfY1+XgA32I0GHJC2DaBXgPw0
 +MwT4LzLQMbWiCcrA8YdoBzdphGTJesEdpDv9dp3cq8tUCkUmVzVWn6vn
 3UXMYi9MztqOdkyThMtjxNw7iWxGbtEqO5V7oudIAS2eDz6vcGtyYbLdm g==;
X-CSE-ConnectionGUID: S3AAbf85T9aCZJeQCvzIQg==
X-CSE-MsgGUID: Y39tUaKpTgOlehnhGpk9xw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6218990"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6218990"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:36:20 -0800
X-CSE-ConnectionGUID: dQVYTj0vSUiVxe6alEECWg==
X-CSE-MsgGUID: 4UEv0SgiR6WcDw3R61Wf0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16524329"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.177])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:36:13 -0800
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
Subject: [PATCH v3 13/16] PCI: Split pci_resource_post_release() out of
 pci_release_resource()
Date: Mon, 14 Dec 2026 21:32:56 +0200
Message-ID: <20261214193310.1954-14-ilpo.jarvinen@linux.intel.com>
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

pci_release_resource() updates the resource after removing it from the
resource tree. Releasing PCI resources in other ways needs the same
update.

Split the update into pci_resource_post_release().

No functional changes.

Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
---
 drivers/pci/setup-res.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/pci/setup-res.c b/drivers/pci/setup-res.c
index 79ae69e29d33..17b0ecf44826 100644
--- a/drivers/pci/setup-res.c
+++ b/drivers/pci/setup-res.c
@@ -484,6 +484,19 @@ int pci_reassign_resource(struct pci_dev *dev, int resno,
 	return 0;
 }
 
+/* Update @resno of @dev after it has been removed from the resource tree */
+static void pci_resource_post_release(struct pci_dev *dev, int resno)
+{
+	struct resource *res = pci_resource_n(dev, resno);
+	const char *res_name = pci_resource_name(dev, resno);
+
+	pci_info(dev, "%s %pR: released\n", res_name, res);
+
+	res->end = resource_size(res) - 1;
+	res->start = 0;
+	res->flags |= IORESOURCE_UNSET;
+}
+
 int pci_release_resource(struct pci_dev *dev, int resno)
 {
 	struct resource *res = pci_resource_n(dev, resno);
@@ -500,11 +513,7 @@ int pci_release_resource(struct pci_dev *dev, int resno)
 		return ret;
 	}
 
-	pci_info(dev, "%s %pR: released\n", res_name, res);
-
-	res->end = resource_size(res) - 1;
-	res->start = 0;
-	res->flags |= IORESOURCE_UNSET;
+	pci_resource_post_release(dev, resno);
 
 	return 0;
 }
-- 
2.47.3

