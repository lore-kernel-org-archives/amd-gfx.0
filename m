Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC6F7606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZXQpvOGA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 10B9210FC18;
	Tue, 15 Dec 2026 08:05:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E23CF10EC39;
 Mon, 14 Dec 2026 19:33:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797276822; x=1828812822;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=emEJQmKunBloYU8y39Mx2MgmMnQLUDACwF9wvp7n/bg=;
 b=ZXQpvOGAfjWw8iHUliEDioGaUxCQkkp5Y5w+HIkz58VEYdILT9L7QPxL
 yYsOeTk06yMHjQ5iH0Jdcy4ExMMabEY6/XZhBJOVsnoBL1FFZsAiRH6nG
 4OwU+vbU3nFHkhv179IIItVAfKk/1aGLgbWU5m1btmqXyw2AnumhX2vRa
 j0yiijsqi8EOr5LPespPfGrxAYhl/5mIKenH6Ak3kPz0FNhGsSul59fZZ
 yxeYXpDBz5L64LtXj0xzb1EIsrsqGiEQbM56nU0lDlq8ZxLw96TJnOZh5
 tLWlgvLRyI0pLhVqhluYmJZ6z5es0g59/RSXQSaBM+7YL5HmST4Y54WU9 A==;
X-CSE-ConnectionGUID: IPjdxqoWQ96rHDgS4th/sg==
X-CSE-MsgGUID: CAkrvpyjSuCyMxP1p85PFw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6329748"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6329748"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:33:41 -0800
X-CSE-ConnectionGUID: W0cVcsilTJuGgxfo/IxqNA==
X-CSE-MsgGUID: nKN5DkwEQ22A5Pon3/V/gg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="18741125"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.177])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:33:33 -0800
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
Subject: [PATCH v3 01/16] PCI: Disable bridge window that cannot be reclaimed
 on BAR resize rollback
Date: Mon, 14 Dec 2026 21:32:44 +0200
Message-ID: <20261214193310.1954-2-ilpo.jarvinen@linux.intel.com>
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

pbus_reassign_bridge_resources() may assign and program a bridge window
that was unassigned before the BAR resize. If the resize then fails, the
rollback path restores the window as unassigned and pci_claim_resource()
fails for it. pci_do_resource_release_and_resize() then skips programming
the window, so the bridge keeps forwarding the address range that was
released back to the resource tree.

Call pci_setup_one_bridge_window() when reclaiming a resource fails to
disable the window.

Fixes: 337b1b566db0 ("PCI: Fix restoring BARs on BAR resize rollback path")
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: stable@vger.kernel.org
---
 drivers/pci/setup-bus.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index 1a2050fe0403..b4891deb359b 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -2508,8 +2508,11 @@ static int __pci_do_resource_release_and_resize(struct pci_dev *pdev,
 
 		pci_dev_res_restore(dev_res);
 
-		if (pci_claim_resource(dev, i))
+		if (pci_claim_resource(dev, i)) {
+			/* Disable the window left decoding the released range */
+			pci_setup_one_bridge_window(dev, i);
 			continue;
+		}
 
 		if (i < PCI_BRIDGE_RESOURCES) {
 			const char *res_name = pci_resource_name(dev, i);
-- 
2.47.3

