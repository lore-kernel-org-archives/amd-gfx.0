Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A8D606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:12:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NeqlrBvy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E33D310EB10;
	Mon,  7 Dec 2026 04:12:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 897DE10ED34;
 Sat,  5 Dec 2026 00:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796431302; x=1827967302;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=4JSctki+kMld+xFcEUKWHZpUohVXypwvrL2wQG6r2lU=;
 b=NeqlrBvyTJiEkkuOgdo3FPMYPCsGMAxyHygV6/RUoi5uQqXxALniAfE/
 +tpYv6nKrzakBR5x41iXesgBWrjVME2Qf2avCG5pLs7U9ZVxN5zSSu3kK
 mNsQt9/P64L0ZK0beCnqRJTh0/C85KL5J/H22q56x/xwn0YYskKgyl/7P
 zTTH0CuYYgmBSgRf7IyADya29bYqzWVRxZHHmgGkmmvTW0Lj6zaQGLsx7
 N5F9lbBXAWgiOQTEIaLPEUYQu741+oeJyvvPuZZfjqw9k/h35bQhqRWAj
 ZbAaAS0oYsx0owhxCXt5FE1xJbjvM/5+H8IcN1ZemOED9LiIn6XLcCvUI Q==;
X-CSE-ConnectionGUID: vBSlJUfbSrSKk/OenNf9uw==
X-CSE-MsgGUID: ptRbxaWNROK1diFtvnoE6w==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5308264"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5308264"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 16:41:32 -0800
X-CSE-ConnectionGUID: /55Ow1eJTwulJIy2h3d9aQ==
X-CSE-MsgGUID: Wk6q35GURZ+zV60IXQFBaw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14464542"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.47])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 16:41:25 -0800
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
Subject: [PATCH v2 06/16] resource,
 kunit: Add test for releasing a resource not in the tree
Date: Sat,  5 Dec 2026 02:39:41 +0200
Message-ID: <20261205003957.3304-7-ilpo.jarvinen@linux.intel.com>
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

release_resource() returns -EINVAL for a resource that has no parent
instead of dereferencing the NULL parent pointer.

Add a test that releases a resource before it is inserted into a tree,
and releases it a second time after inserting and releasing it once.

Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
---
 kernel/resource_kunit.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/kernel/resource_kunit.c b/kernel/resource_kunit.c
index 9eeb2b1a85c0..c8e49f757efa 100644
--- a/kernel/resource_kunit.c
+++ b/kernel/resource_kunit.c
@@ -292,10 +292,26 @@ static void resource_test_region_intersects(struct kunit *test)
 					  IORESOURCE_SYSTEM_RAM, IORES_DESC_NONE));
 }
 
+static void resource_test_release_not_in_tree(struct kunit *test)
+{
+	struct resource root = DEFINE_RES_MEM_NAMED(0, SZ_64K, "test root");
+	struct resource res = DEFINE_RES_MEM_NAMED(0x1000, 0x100, "test res");
+
+	KUNIT_EXPECT_EQ(test, release_resource(&res), -EINVAL);
+
+	KUNIT_ASSERT_EQ(test, request_resource(&root, &res), 0);
+	KUNIT_EXPECT_EQ(test, release_resource(&res), 0);
+	KUNIT_EXPECT_NULL(test, res.parent);
+	KUNIT_EXPECT_NULL(test, root.child);
+
+	KUNIT_EXPECT_EQ(test, release_resource(&res), -EINVAL);
+}
+
 static struct kunit_case resource_test_cases[] = {
 	KUNIT_CASE(resource_test_union),
 	KUNIT_CASE(resource_test_intersection),
 	KUNIT_CASE(resource_test_region_intersects),
+	KUNIT_CASE(resource_test_release_not_in_tree),
 	{}
 };
 
-- 
2.47.3

