Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3203606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=moDnC/m4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB5E910FBFF;
	Tue, 15 Dec 2026 08:05:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6396F10F9C4;
 Mon, 14 Dec 2026 19:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797276905; x=1828812905;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=+YzvV1OTz4KlW9rjPFjFQXLTwyVdxpsnhgEcHEs16CE=;
 b=moDnC/m40aNGD2iI0Rd5IZ/EMb0P7lgRZfyQiAn/Q6+jWVaNvJn9nymS
 jf/ZGH8OJaC/UBo479ax3B0vL4yAArTH6BA4+SuX48IzTte28N9yFGjwa
 +A21nAcuuYiqqntA9fNxRci3DIMlWXgmzVvefSHPVdrZPOizIhbUMD9v5
 Q+UxhYLZqCYsiy7CdgD6Z5xcMmwMWYPtHux/2LU/n1SeAZyAllLGHGnn5
 Yyjb/m31dfeVeFJbhqFrqI2XNgbQYhjYmKmGzUKV6s1xauq3/k5qT8hUN
 spnAuihKg9ydxpzpKRVtso+njPzKLiU6hPKhnmW1WjPaPJdYCTgQV8003 w==;
X-CSE-ConnectionGUID: PLcY2jwIR9q/GaXRsGoxWA==
X-CSE-MsgGUID: HQUYkYzIQlWU2yZ+LffVjw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6264517"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6264517"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:35:04 -0800
X-CSE-ConnectionGUID: Z1z1B7oSReS5GOoeN8GThQ==
X-CSE-MsgGUID: d8eFjBaJRr+gxXS0LhFieQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16656105"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.177])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:34:56 -0800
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
Subject: [PATCH v3 07/16] resource: Add release_leaf_resource()
Date: Mon, 14 Dec 2026 21:32:50 +0200
Message-ID: <20261214193310.1954-8-ilpo.jarvinen@linux.intel.com>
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

release_resource() releases a resource together with its descendants.
The descendants remain attached to the released resource and keep their
addresses, so when the resource is placed elsewhere afterwards, the
descendants may end up outside of their parent.

Add release_leaf_resource() that does not release a resource that has
children. Check for the children under resource_lock so that no child
can be added in between.

Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
---
 include/linux/ioport.h |  1 +
 kernel/resource.c      | 20 ++++++++++++++++++++
 2 files changed, 21 insertions(+)

diff --git a/include/linux/ioport.h b/include/linux/ioport.h
index f7930b3dfd0a..f38800fb957d 100644
--- a/include/linux/ioport.h
+++ b/include/linux/ioport.h
@@ -244,6 +244,7 @@ extern struct resource soft_reserve_resource;
 extern struct resource *request_resource_conflict(struct resource *root, struct resource *new);
 extern int request_resource(struct resource *root, struct resource *new);
 extern int release_resource(struct resource *new);
+int release_leaf_resource(struct resource *old);
 void release_child_resources(struct resource *new);
 extern void reserve_region_with_split(struct resource *root,
 			     resource_size_t start, resource_size_t end,
diff --git a/kernel/resource.c b/kernel/resource.c
index d0cd5b3d99a2..e6e79a7bc676 100644
--- a/kernel/resource.c
+++ b/kernel/resource.c
@@ -326,6 +326,26 @@ int release_resource(struct resource *old)
 
 EXPORT_SYMBOL(release_resource);
 
+/**
+ * release_leaf_resource - release a resource that has no children
+ * @old: resource pointer
+ *
+ * Unlike release_resource(), do not release @old if it has children as
+ * they would remain attached to @old with their addresses.
+ *
+ * Return: 0 on success, -EBUSY if @old has children, or -EINVAL if @old is
+ * not in a resource tree.
+ */
+int release_leaf_resource(struct resource *old)
+{
+	guard(write_lock)(&resource_lock);
+
+	if (old->child)
+		return -EBUSY;
+
+	return __release_resource(old, false);
+}
+
 static bool is_type_match(struct resource *p, unsigned long flags, unsigned long desc)
 {
 	return (p->flags & flags) == flags && (desc == IORES_DESC_NONE || desc == p->desc);
-- 
2.47.3

