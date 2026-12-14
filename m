Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC23F606A321
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SM22/9UN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A47CD10FC0D;
	Tue, 15 Dec 2026 08:05:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0EB8010EC51;
 Mon, 14 Dec 2026 19:35:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797276925; x=1828812925;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=f5WRh2kSuN/M/NeTmoG2eHI8MTQwCLoRUTuKNoc2aE0=;
 b=SM22/9UN3cN4qCLl/whdjfQ9AIUWCdScqV2plgN32Y+w2MCp5yeu26t9
 MNdiByHb/6hSbmgJIL3/gGPzt5N1q66Rr7w8T/LsbKZSVzk/Qij8bLiMK
 JUYUU4LWMdPTEOzrzmI0V9d/xZ8brLpbC77k0JZ38jxSvhAqdGDr6KgLT
 cIyXmYVpym66ARF6mXEc5Ysp7oryONiG7bQnbxXPCceQ9YQbr6xSHklcJ
 LNccTdx3MBj3XpCkDS3DtfUov53GuMXApiZzwO46Q93OWaX8KS5LxgA+q
 XSpB0+eByW/haSmgwiHbSmrnfVvA85cwde6ETzREYg++9CuagwVrHh4ge g==;
X-CSE-ConnectionGUID: OkTNJZSpR3aFxWF7zEJDQw==
X-CSE-MsgGUID: Mz+4ULHrTseO7+HOaFNvEA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6212720"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6212720"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:35:20 -0800
X-CSE-ConnectionGUID: 6Yl1D0/rRxKyi0TrutJlAQ==
X-CSE-MsgGUID: xDHK+C1QTFW5LUYp45OVJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16680735"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.177])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:35:09 -0800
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
Subject: [PATCH v3 08/16] resource, kunit: Add test for release_leaf_resource()
Date: Mon, 14 Dec 2026 21:32:51 +0200
Message-ID: <20261214193310.1954-9-ilpo.jarvinen@linux.intel.com>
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

release_leaf_resource() must not release a resource that has children,
and must leave the resource tree untouched when it refuses to release.

Add a test that checks the -EBUSY case with a child, the release once the
child is gone, and the -EINVAL case for a resource that is not in a tree.
Export release_leaf_resource() for the test when it is built as a module.

Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
---
 kernel/resource.c       |  3 +++
 kernel/resource_kunit.c | 28 ++++++++++++++++++++++++++++
 2 files changed, 31 insertions(+)

diff --git a/kernel/resource.c b/kernel/resource.c
index e6e79a7bc676..ddd89a9f5850 100644
--- a/kernel/resource.c
+++ b/kernel/resource.c
@@ -10,6 +10,8 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <kunit/visibility.h>
+
 #include <linux/export.h>
 #include <linux/errno.h>
 #include <linux/ioport.h>
@@ -345,6 +347,7 @@ int release_leaf_resource(struct resource *old)
 
 	return __release_resource(old, false);
 }
+EXPORT_SYMBOL_IF_KUNIT(release_leaf_resource);
 
 static bool is_type_match(struct resource *p, unsigned long flags, unsigned long desc)
 {
diff --git a/kernel/resource_kunit.c b/kernel/resource_kunit.c
index c8e49f757efa..d24d5e83b734 100644
--- a/kernel/resource_kunit.c
+++ b/kernel/resource_kunit.c
@@ -307,11 +307,38 @@ static void resource_test_release_not_in_tree(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, release_resource(&res), -EINVAL);
 }
 
+static void resource_test_release_leaf(struct kunit *test)
+{
+	struct resource root = DEFINE_RES_MEM_NAMED(0, SZ_64K, "test root");
+	struct resource res = DEFINE_RES_MEM_NAMED(0x1000, 0x1000, "test res");
+	struct resource child = DEFINE_RES_MEM_NAMED(0x1100, 0x100, "test child");
+
+	KUNIT_EXPECT_EQ(test, release_leaf_resource(&res), -EINVAL);
+
+	KUNIT_ASSERT_EQ(test, request_resource(&root, &res), 0);
+	KUNIT_ASSERT_EQ(test, request_resource(&res, &child), 0);
+
+	KUNIT_EXPECT_EQ(test, release_leaf_resource(&res), -EBUSY);
+	KUNIT_EXPECT_PTR_EQ(test, root.child, &res);
+	KUNIT_EXPECT_PTR_EQ(test, res.parent, &root);
+	KUNIT_EXPECT_PTR_EQ(test, res.child, &child);
+	KUNIT_EXPECT_PTR_EQ(test, child.parent, &res);
+
+	KUNIT_EXPECT_EQ(test, release_leaf_resource(&child), 0);
+	KUNIT_EXPECT_NULL(test, child.parent);
+	KUNIT_EXPECT_NULL(test, res.child);
+
+	KUNIT_EXPECT_EQ(test, release_leaf_resource(&res), 0);
+	KUNIT_EXPECT_NULL(test, res.parent);
+	KUNIT_EXPECT_NULL(test, root.child);
+}
+
 static struct kunit_case resource_test_cases[] = {
 	KUNIT_CASE(resource_test_union),
 	KUNIT_CASE(resource_test_intersection),
 	KUNIT_CASE(resource_test_region_intersects),
 	KUNIT_CASE(resource_test_release_not_in_tree),
+	KUNIT_CASE(resource_test_release_leaf),
 	{}
 };
 
@@ -321,5 +348,6 @@ static struct kunit_suite resource_test_suite = {
 };
 kunit_test_suite(resource_test_suite);
 
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
 MODULE_DESCRIPTION("I/O Port & Memory Resource manager unit tests");
 MODULE_LICENSE("GPL");
-- 
2.47.3

