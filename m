Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF9EE606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:11:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R++vD2Tr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 35A9610E4E5;
	Mon,  7 Dec 2026 04:11:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E50CF10E805;
 Sat,  5 Dec 2026 00:41:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796431319; x=1827967319;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=YWmOtWEFMI4HIQquAre9HbRSpF2aBPnM87OJuRtFLfo=;
 b=R++vD2TrhiU6ie3nJGrkI2D8Iusn+LsWhMakhJMtuFQEiVCRIRlXznr2
 XUDDET56V2yfVOFJIRuHuZsM9iOSeXbwjxXHbQZTFHaveogpDFpScp7jS
 89lB8uOTnH6gO3hRxG57RZUgt9OvVWN8h16TZhRagHZlwdOPgho6IDjcc
 N4InamyxSrLuVcCUBChA6z9Wg+6TVAWgPKvmkdXNSS0fNRzzTkYMDMiXm
 68EdycdWfko3PKH9sJOc5KW903dAx1Znki4+VkTSQ+UzJWnoZubv7qh7c
 CXWBWa9Rd/1Rzzxh+rqOy342dIOYXC503HsojQEKLFTwhy9c60ylxB0Ib w==;
X-CSE-ConnectionGUID: fkkHiK+YQ3yK+EFU0smHEw==
X-CSE-MsgGUID: el9JFdNuT8O7B6U46a2cFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5308318"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5308318"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 16:41:57 -0800
X-CSE-ConnectionGUID: q44X1KPYS9+EUgm+gUVSBw==
X-CSE-MsgGUID: O4MUs8wGQbC1Xv2S7Pa3Rw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14464551"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.47])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 16:41:50 -0800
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
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Subject: [PATCH v2 08/16] resource, kunit: Add test for release_leaf_resource()
Date: Sat,  5 Dec 2026 02:39:43 +0200
Message-ID: <20261205003957.3304-9-ilpo.jarvinen@linux.intel.com>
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
index 2ea3fddf8769..9761aae4f4f8 100644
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

