Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFF5606A33F
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 10:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H8RVhOWv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF5251120ED;
	Wed,  2 Dec 2026 10:49:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB58D10FA5A;
 Tue,  1 Dec 2026 15:59:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796140785; x=1827676785;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=laMkgkaD5ccHfqqHsbZVa1yx6zJjVDMUSW9uJbHO1hQ=;
 b=H8RVhOWvRDq7KPEllIKXCj60x0nX1Ri6PAgApHZMVJDmrdFLr4eVOq5j
 VIp0h8b4LsxIJvKPpttu1BTIYLW/9vPWN0PAFkyI2+CQPjAEapP71dK/7
 lckpaemYBYhkbeWcRvZ0PHu7oYTGMeoVIqPpyg21k0n0kcp6ufybfP44Q
 neKCsmrCf7c4JVLmU5FwUDmWqgOHLM1A9yqX1TrZ1Qv+8LzflcCggCLe9
 v52x2tIMtE4UFrsVGs2WNcp4qS7QAiXxOcfzeLPxg3ndNKJMAi4gRnt9z
 L2uICICyTGAfssRD4uFxRRQhHvGwQZL9CoQNh/WSZt+JzwQgfD2G8LTOd w==;
X-CSE-ConnectionGUID: uTwW0wgdQFqzR+Q2bu+0Ew==
X-CSE-MsgGUID: qR5Ac6vdQd2TQ4KgtoBFOg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5031498"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5031498"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:59:38 -0800
X-CSE-ConnectionGUID: 12uo3kl4SZyfyoUvJBSZwQ==
X-CSE-MsgGUID: paQOD3tlT3KF7PS29gWUAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13506713"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.245.21])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:59:31 -0800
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
Subject: [PATCH 03/15] PCI: Abort BAR resize only if saving the resized BAR
 fails
Date: Tue,  1 Dec 2026 17:58:27 +0200
Message-ID: <20261201155844.2278-4-ilpo.jarvinen@linux.intel.com>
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

pci_do_resource_release_and_resize() saves and releases the BARs of the
device that share the bridge window with the BAR being resized, and
rolls back if saving any of them fails. Only the resized BAR has to be
saved and released for the resize to be possible. Another BAR that
cannot be saved remains assigned, which may prevent the bridge window
from being adjusted, but resize may succeed in some cases despite it.

Roll back only if saving the resized BAR fails. Leave the other BARs
that cannot be saved in place and continue.

Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
---
 drivers/pci/setup-bus.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index 608ca7afbfb8..ea0039fb6ad0 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -2407,8 +2407,11 @@ int pci_do_resource_release_and_resize(struct pci_dev *pdev, int resno, int size
 			continue;
 
 		ret = pci_dev_res_add_to_list(&saved, pdev, r, 0, 0);
-		if (ret)
-			goto restore;
+		if (ret) {
+			if (i == resno)
+				goto restore;
+			continue;
+		}
 		pci_release_resource(pdev, i);
 	}
 
-- 
2.47.3

