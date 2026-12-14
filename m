Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C224606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IJQujrbl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB7D910FC24;
	Tue, 15 Dec 2026 08:05:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1B8F810E387;
 Mon, 14 Dec 2026 19:33:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797276808; x=1828812808;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=emG/ZNPSo62O/5TxDUX59PVqCmhcEm9yWo1y0RH3Nn0=;
 b=IJQujrblbq9kNqCujodNWnwl+eANBiNfnAqGovK+A+dK5jKp71dFJ1e/
 DWXANfbMFsuHfM7+JAOPU6cuCvLaQwHF7pd8dcEYKlO8LKo7pLdw7Bre5
 kOooPEgkRwLTfXP/RqWNGdSdR3nj3NecCJxTxipoWMTNOhhco5c3uMj/4
 10d3AB3X+fewuJ37ESMcb92ysKL72yW/YYlci71mh04VHcjQ9UFRTNN5y
 8fTjuZU0SVDGC63siYukfPKTQYnvDnbXH2LFpsS+xFkldMsvZhqq7/5Xn
 nzGd1Sg/oTyBjkQqOnIeyW8RinpzA/REy902SWjev6aco8ipL4C2IqJ7Y w==;
X-CSE-ConnectionGUID: 0gGZLBcFT+iw9jHQEg84Aw==
X-CSE-MsgGUID: gsld5AU8RkyUlH2mgylJgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6329711"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6329711"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:33:27 -0800
X-CSE-ConnectionGUID: 3sU5xrFiQi2w4NdR2hasFA==
X-CSE-MsgGUID: SO4hPgomSwy5atKDdu2Q5Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="18741083"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.177])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:33:19 -0800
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
 Anthony Pighin <anthony.pighin@nokia.com>
Cc: linux-kernel@vger.kernel.org,
 =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Subject: [PATCH v3 00/16] PCI: Resource release fixes and improvements
Date: Mon, 14 Dec 2026 21:32:43 +0200
Message-ID: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com>
X-Mailer: git-send-email 2.47.3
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

Releasing a PCI resource does not care what resides underneath it. A
released bridge window takes its children along, including regions
requested by drivers, which can corrupt the resource tree once the
window and its resources are assigned elsewhere.

This series makes pci_release_resource() refuse resources with children
and adds pci_release_resource_tree() that releases only PCI resources.
The check and the release are done under resource_lock, which the
resource core now exposes. Exposing resource_lock is probably the most
debatable part; an alternative to this would be to pass check and
release callbacks to a new resource core function.

The first 5 patches are related fixes.

The most immediate effect of these changes is for driver initiated BAR
resizes, which could fail if there are any extra resources underneath
the one to be resized. My impression is that this is not the case with
any of the GPU drivers using BAR resize but it would be good still that
GPU people take a look and test as needed.

The series is a prerequisite for sizing already assigned bridge windows.


The resource fitting and assignment algorithm race conditions due to
insufficient locking are out-of-scope. Besides what's already on
pci/resource to improve locking, I've unsubmitted series to bring
pci_assign_resource() and pci_bus_alloc_resource() under res_setup_lock,
and some PCI host bridge scanning pci_rescan_remove_lock improvements
in another series.

v3 is largely just fixing corner cases related to IORESOURCE_PCI_FIXED
handling, which itself is already a corner case.

v3 is based on top of pci/resources (to avoid sashiko from flagging
already solved locking issues).

v3:
- Based on top of pci/resource due to locks added there
- Release PCI_FIXED resources during rollback to allow release succeed
- Propagate release error better
- Add error handling to pci_release_resource() call just in case (it
  shouldn't fail; see the race fixes series note above)
- Always fail BAR resize on pci_dev_resource alloc failure to ensure
  rollback can restore resources as they were (drops old patch 3)
- Ensure window is disabled on rollback claim failures (new patch 1)
- Two new asserts, one required moving pci_res_setup_lock() into
  drivers/pci/pci.h
- Note about break statement and nested loops

v2:
- Add a patch to prevent destruction of IORESOURCE_PCI_FIXED resources
- Do not restore old BAR size if it wasn't changed
- In release_leaf_resource() pass release_child=false instead of true
  because it's more logical (no functional impact)
- Tweaks to changelog text + one more Fixes tag


Ilpo Järvinen (16):
  PCI: Disable bridge window that cannot be reclaimed on BAR resize
    rollback
  PCI: Release all resources before restoring them in BAR resize
    rollback
  PCI: Set new BAR Size only after releasing the BARs for BAR resize
  PCI: Consistently use Header Type to detect bridge headers
  resource: Check that the resource is in the tree when releasing it
  resource, kunit: Add test for releasing a resource not in the tree
  resource: Add release_leaf_resource()
  resource, kunit: Add test for release_leaf_resource()
  PCI: Do not release resources with children in pci_release_resource()
  resource: Rename next_resource() and for_each_resource()
  resource: Make resource_lock and resource tree traversal available
  resource: Add release_resource_locked()
  PCI: Split pci_resource_post_release() out of pci_release_resource()
  PCI: Add iterators for devices and resources in bus windows
  PCI: Keep the range of fixed resources when releasing them
  PCI: Release only PCI resources when releasing a resource tree

 drivers/pci/bus.c       |  36 ++++++++++
 drivers/pci/pci.h       |  34 ++++++++++
 drivers/pci/setup-bus.c | 124 ++++++++++++++++++++++------------
 drivers/pci/setup-res.c | 144 ++++++++++++++++++++++++++++++++++++++--
 include/linux/ioport.h  |  23 +++++++
 kernel/resource.c       |  75 +++++++++++++++------
 kernel/resource_kunit.c |  44 ++++++++++++
 7 files changed, 411 insertions(+), 69 deletions(-)


base-commit: ef77ff91a784e178526a29aabadf4d8518566959
-- 
2.47.3

