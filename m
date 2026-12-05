Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5A6606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:12:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CIQjNHn4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 73C5110EA23;
	Mon,  7 Dec 2026 04:11:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8387910ED2F;
 Sat,  5 Dec 2026 00:41:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796431280; x=1827967280;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=EE9vnXVBhF5PJCgiRX/PCBzyTiRunhbTwlOGmjIosUg=;
 b=CIQjNHn49qTRnX5PYl+VnwvBOR5+g7syLiZlyfu4/Ubq1QMp3hE/faMz
 KipSbt5wvVSlr6QtxQ/b/CyYRexMEOVyilyzGxU1pxSJy3f2fKl+n16x5
 AkFVjDMWGf5FfXse44KN+UgVkuJwZo1IruFbvFwDpPf79lU9qfcuziIWk
 jvb1KfcQ2U1wH/y3gVV5cY1VsVS4q1rfvdIbAFh05tg+DvGDFYJrIuHXn
 /j9nPJ5+2MwPWAmlHfHYlC8R6OiC48zSVlqMr+j6HP+d0O6wfOdxiyZCg
 rSgk7p5+OoWQPcwksn31cqZwXG0JDd8Li6v1h16JYdJ2HMG1+AZDxRUfT w==;
X-CSE-ConnectionGUID: d0P/bExQQymT6YU5Q9Esvg==
X-CSE-MsgGUID: ioyzgUi0SKq1lYzKmCA7iw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5325098"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5325098"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 16:41:20 -0800
X-CSE-ConnectionGUID: V2rp1gTuTdGK65D016xGrQ==
X-CSE-MsgGUID: i3xflbtdQIGzvPGB2U+9WQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="13992039"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.47])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 16:41:12 -0800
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
 Anthony Pighin <anthony.pighin@nokia.com>, linux-kernel@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 stable@vger.kernel.org
Subject: [PATCH v2 05/16] resource: Check that the resource is in the tree
 when releasing it
Date: Sat,  5 Dec 2026 02:39:40 +0200
Message-ID: <20261205003957.3304-6-ilpo.jarvinen@linux.intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205003957.3304-1-ilpo.jarvinen@linux.intel.com>
References: <20261205003957.3304-1-ilpo.jarvinen@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 07 Dec 2026 04:11:42 +0000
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__release_resource() dereferences the parent of the resource without
checking whether the resource is in a resource tree at all. Releasing
a resource that is not in the tree or has already been removed from it
results in a NULL pointer dereference. Callers cannot check the parent
beforehand without racing as release_resource() takes the resource lock
only internally.

Looping a BAR resize through sysfs against a rescan of the parent bus
on a QEMU guest released a PCI bridge window that had already been
released:

  BUG: kernel NULL pointer dereference, address: 0000000000000038
  Oops: Oops: 0000 [#1] SMP
  CPU: 0 UID: 0 PID: 49 Comm: init Not tainted 7.4.0-rc1-00001-g4aa3acaaeb08 #1 PREEMPTLAZY
  RIP: 0010:__release_resource+0x8/0x70
  Call Trace:
   release_resource+0x22/0x40
   pci_release_resource+0x54/0x90
   pci_do_resource_release_and_resize+0x1f3/0x3d0
   __resource_resize_store+0xf0/0x180
   kernfs_fop_write_iter+0xfe/0x150
   vfs_write+0xf7/0x160
   ksys_write+0x6c/0xa0
   do_syscall_64+0x3b/0x1b0
   entry_SYSCALL_64_after_hwframe+0x4b/0x53

The double release was due to a race in the PCI bridge window sizing
and resource assignment, which is fixed separately, but the resource
tree code should have prevented the NULL pointer dereference too.

Return -EINVAL if the resource has no parent.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: stable@vger.kernel.org
---

The PCI race fixes series mentioned in the changelog is here:

  https://lore.kernel.org/linux-pci/20261125230925.2441-1-ilpo.jarvinen@linux.intel.com/

 kernel/resource.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/kernel/resource.c b/kernel/resource.c
index 0c315c917fbb..68843852f342 100644
--- a/kernel/resource.c
+++ b/kernel/resource.c
@@ -218,6 +218,9 @@ static int __release_resource(struct resource *old, bool release_child)
 {
 	struct resource *tmp, **p, *chd;
 
+	if (!old->parent)
+		return -EINVAL;
+
 	p = &old->parent->child;
 	for (;;) {
 		tmp = *p;
-- 
2.47.3

