Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800BF606A333
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 10:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m3hHhp1+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 09E991120F3;
	Wed,  2 Dec 2026 10:49:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 65E0310FA4A;
 Tue,  1 Dec 2026 15:59:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796140740; x=1827676740;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=1j+j6kFPDgHJUTGxtOeZ7+HXfqUVzZMNlSwXkwWlcwc=;
 b=m3hHhp1+Y3rWehhZDZX5XzMpIQvsClV/2e9hd9gCC7sgrnDWvWJt6LT8
 K9BeZzc20g6aoc1mMAoWnQzCVRtkBwBCFuRw0REevWtWQAoGacHknwCsy
 lIzEnfxDttaYhesUpbATfohR0+4J2/5bM1zaDDSRAjXUdKqIKIBsh2E6Y
 a2lwaqbnSgXlrBivQ/y0CV3p3D4O3+vKC4EdoCKk2KuPYj+9Pz+ODUXoy
 l4B8epP3XN8txEJ1QafGMx26MM4zmRH6WTWEW5gsgQk1dy4RXSX/9Oa0q
 XIGG6Bp/ssSapExQSn+lowhzJdCqkCKXgheQNA8Eli0bnTMrM27YZbnQk Q==;
X-CSE-ConnectionGUID: GtTtC/8rTKuUv1/3V2HbTQ==
X-CSE-MsgGUID: +e0VRO9YTROOGGItOYB+pQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5028001"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5028001"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:59:00 -0800
X-CSE-ConnectionGUID: Qt6j4no8S8igXJ7hsZgX9Q==
X-CSE-MsgGUID: 6YB/agvITV+xmVNNZqKL5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13250838"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.245.21])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:58:52 -0800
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
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org,
 =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Subject: [PATCH 00/15] PCI: Resource release fixes and improvements
Date: Tue,  1 Dec 2026 17:58:24 +0200
Message-ID: <20261201155844.2278-1-ilpo.jarvinen@linux.intel.com>
X-Mailer: git-send-email 2.47.3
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
resize which could fail if there are any extra resources underneath
the one to be resized. My impression is that this is not the case with
any of the GPU drivers using BAR resize but it would be good still that
GPU people take a look and test as needed.

The series is a prerequisite for sizing already assigned bridge windows.


The resource fitting and assignment algorithm self-race conditions due
to insufficient locking are out-of-scope. They are fixed by this series:

https://lore.kernel.org/linux-pci/20261125230925.2441-1-ilpo.jarvinen@linux.intel.com/

... and another (unsubmitted) series on top of that to bring
pci_assign_resource() and pci_bus_alloc_resource() under the same lock.


Ilpo Järvinen (15):
  PCI: Release all resources before restoring them in BAR resize
    rollback
  PCI: Set new BAR Size only after releasing the BARs for BAR resize
  PCI: Abort BAR resize only if saving the resized BAR fails
  PCI: Consistently use Header Type to detect bridge headers
  resource: Check that the resource is in the tree when releasing it
  resource: Add KUnit test for releasing a resource not in the tree
  resource: Add release_leaf_resource()
  resource: Add KUnit test for release_leaf_resource()
  PCI: Do not release resources with children in pci_release_resource()
  resource: Rename next_resource() and for_each_resource()
  resource: Make resource_lock and resource tree traversal available
  resource: Add release_resource_locked()
  PCI: Split pci_resource_post_release() out of pci_release_resource()
  PCI: Add iterators for devices and resources in bus windows
  PCI: Release only PCI resources when releasing a resource tree

 drivers/pci/bus.c       |  33 +++++++++++
 drivers/pci/pci.h       |  23 ++++++++
 drivers/pci/setup-bus.c |  66 ++++++++++++++-------
 drivers/pci/setup-res.c | 124 +++++++++++++++++++++++++++++++++++++---
 include/linux/ioport.h  |  23 ++++++++
 kernel/resource.c       |  75 +++++++++++++++++-------
 kernel/resource_kunit.c |  44 ++++++++++++++
 7 files changed, 339 insertions(+), 49 deletions(-)


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.47.3

