Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01588606A322
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GisaUwoe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EAD2A10FC27;
	Tue, 15 Dec 2026 08:05:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C87A410F9D8;
 Mon, 14 Dec 2026 19:36:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797276968; x=1828812968;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=ewdnPYoewtFB9OK8tLFcQFjtfuJEbzdZccxC1tTP5XI=;
 b=GisaUwoeMlRkvI6KCTWs+6Qvs+691/AQNw5lrFu68NXJ1oOBpK4MPnKM
 dkWlAcGBS/XJnao9nJDDyR7AHxGsid4URCGBUml+9L5WiFTBjuYjKf52U
 dbgSGsqs4EudMkftGMyULKmly0i3Qsi/k1f1WbC6lPnL+/rbX4DpHLKjE
 I3Eo0yXx/FzJLdeTEQywb3KxBg8nuCqiMqtxITFCY4jI4YmORR9RrS5h+
 8acPFe052UU9Ic8c1wneauxN/ikrE0LvP5S+THe1yYNEEm4jVbXYz5qgC
 AJond7x6Q9v4k1iLFZ2ZZd3zuENMt0Ne5EVHHDWGevE81m3bc0EfEFFFG A==;
X-CSE-ConnectionGUID: UucBneVPQsGr1Sf8e5Anwg==
X-CSE-MsgGUID: dyRjWhcWRzq08vN5T0Bq0g==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6334381"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6334381"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:36:07 -0800
X-CSE-ConnectionGUID: V0zpWVPHQEiX979bQ3Fitw==
X-CSE-MsgGUID: imyobC3zRpS3cZC50bMIMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16663429"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.177])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:36:01 -0800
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
Subject: [PATCH v3 12/16] resource: Add release_resource_locked()
Date: Mon, 14 Dec 2026 21:32:55 +0200
Message-ID: <20261214193310.1954-13-ilpo.jarvinen@linux.intel.com>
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

release_resource() takes resource_lock, so it cannot be used to release
resources while traversing the resource tree under the lock.

Add release_resource_locked() for callers that already hold
resource_lock for writing.

Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
---
 include/linux/ioport.h |  1 +
 kernel/resource.c      | 16 ++++++++++++++++
 2 files changed, 17 insertions(+)

diff --git a/include/linux/ioport.h b/include/linux/ioport.h
index 830d621907b7..60d15191bcc3 100644
--- a/include/linux/ioport.h
+++ b/include/linux/ioport.h
@@ -265,6 +265,7 @@ struct resource *resource_tree_next(struct resource *p, bool skip_children,
 extern struct resource *request_resource_conflict(struct resource *root, struct resource *new);
 extern int request_resource(struct resource *root, struct resource *new);
 extern int release_resource(struct resource *new);
+int release_resource_locked(struct resource *old);
 int release_leaf_resource(struct resource *old);
 void release_child_resources(struct resource *new);
 extern void reserve_region_with_split(struct resource *root,
diff --git a/kernel/resource.c b/kernel/resource.c
index 2c88a20a0539..e1e418abe74c 100644
--- a/kernel/resource.c
+++ b/kernel/resource.c
@@ -321,6 +321,22 @@ int release_resource(struct resource *old)
 
 EXPORT_SYMBOL(release_resource);
 
+/**
+ * release_resource_locked - release a previously reserved resource
+ * @old: resource pointer
+ *
+ * Like release_resource() but the caller must hold resource_lock for
+ * writing.
+ *
+ * Return: 0 on success, or -EINVAL if @old is not in a resource tree.
+ */
+int release_resource_locked(struct resource *old)
+{
+	lockdep_assert_held_write(&resource_lock);
+
+	return __release_resource(old, true);
+}
+
 /**
  * release_leaf_resource - release a resource that has no children
  * @old: resource pointer
-- 
2.47.3

