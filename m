Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA028606A331
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 10:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a6WtsoWg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B55D1120D8;
	Wed,  2 Dec 2026 10:49:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CBEFB10FA66;
 Tue,  1 Dec 2026 16:00:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796140849; x=1827676849;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=l8Jb1urHmVwqCSWxq2hW/Maj3JrXi72/qBcS99hIhnc=;
 b=a6WtsoWgi+BoQV2EuSg2Ui1BYFoASo4/lrjroiYIaiCPZ5MaFjAGL7Aa
 10M4xkZPPxHpfP4vrJZsO0mzXsK3XzxOdCKxNJkCaFMacugHKwqdoERGU
 4sD5Sgpl99hU8DglUL8HGyO6HNHOxAoMFFAT8men2JJtYflre2iW0wEMm
 VP+v2MBsh/s8z7WiegrofkjwnbxnnPVjLH0ly1H2cB77L1ZiEil2BH2LR
 bDS7akZGjhxu1+nir5y6KKPkK9VyypiyDnkjCo3EWm1hqxFsn/6MOme6S
 ukolZGw9p+o+jISs/q0Eo22yIYttCWuMlXEsaBetPyUci7hcfHN1qdDmh g==;
X-CSE-ConnectionGUID: VLoZ5P4KRE2XTM0uDF+aig==
X-CSE-MsgGUID: TY3M6g0FQsG9RceC40e3+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4990366"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4990366"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:00:33 -0800
X-CSE-ConnectionGUID: Hob1PYu6TR28WqzLwwfmGw==
X-CSE-MsgGUID: NiRmU8sXSRumPpRftyxsTg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13264152"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.245.21])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:00:25 -0800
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
 linux-kernel@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Subject: [PATCH 07/15] resource: Add release_leaf_resource()
Date: Tue,  1 Dec 2026 17:58:31 +0200
Message-ID: <20261201155844.2278-8-ilpo.jarvinen@linux.intel.com>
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
index 68843852f342..d4a4bbc80190 100644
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
+	return __release_resource(old, true);
+}
+
 static bool is_type_match(struct resource *p, unsigned long flags, unsigned long desc)
 {
 	return (p->flags & flags) == flags && (desc == IORES_DESC_NONE || desc == p->desc);
-- 
2.47.3

