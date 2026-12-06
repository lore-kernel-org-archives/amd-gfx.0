Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60050606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SaN0bbGa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D525F10EE22;
	Mon,  7 Dec 2026 04:12:10 +0000 (UTC)
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 43F2310E9CC
 for <amd-gfx@lists.freedesktop.org>; Sun,  6 Dec 2026 17:22:50 +0000 (UTC)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-384c78aa0dbso3286422eec.0
 for <amd-gfx@lists.freedesktop.org>; Sun, 06 Dec 2026 09:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796577769; x=1797182569;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=M6WWEs2yCN81yiZLQsWp7tlFI1iVL9fl47hpQghhG0Y=;
 b=SaN0bbGaYMHH5LSYAazf//OLQ8fDYCurLqNs3qixKZFItS3wqtcEvgP9ptdFYmAJPR
 aece6U2HgO/m1NvkO5Z7dSd+41Ba3pZ0Oxjo51IZ7m13UyizSpv5rHlmKOVr8QOD1B6t
 zU7AtrE6Ycx2TwOZbildhmhnxXrIG3ArOOFPl6ADxFqt9zRlVVzagDY4fMaKp0Iriom0
 8D0I1nJJKeFQta6MXM8rUJCAmc0gxygMKFgAQT6GrZJj52SdshsE/+hcLZEbDBrwG9Bc
 +Sp4bT1e0iIoXCd08ZDMvrKGfnqhzDfQQUJKVXaOsV7xwGHm6BWiILNjnrM8Z0RR+hYm
 s3JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796577769; x=1797182569;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M6WWEs2yCN81yiZLQsWp7tlFI1iVL9fl47hpQghhG0Y=;
 b=blfP1XUwRiJsjRgVGKkeDadPWoHDtHjcxgEFZcHyFR04FpudLGAY1j1+ilCL3qgRZ2
 ozeThzxYFHBorh0xr8ZYtn5ZVqyQlwBAjw8E7SVsY5aSvtlyatnTtZYO+bDruEX7leNr
 0HVi4vRRHL5K90ZzZyGHgChFJG1WfOgR+7RWm7pRaXIwPJGKI5K667iN1YxSktF6Ese8
 70FQ2AO6CxHwsOnPFOd2HQ67ZfJQdrI3WQdY8XkmoTJGvKXWVd7Bvo5EClk4cGUvQy0c
 wLCND2PxWEiN3y4o1yhkmBzqL0CwGDRHfHrH6hxgYjxrwvEGC2eEzGK6YOEKfqrYlFnj
 R6GQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG5qSIN3KJgoO4wPBRzGaLyXrvKYaBpCrbE1orYeczdA/VbhOtghYr/cqHp14fV6d94Q5eMwgys@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHJAREToxfc5sYp8xeARj/A/wdy7oltu9eLWExqT2PLqAXFhWYP
 vQQTy3ePaoBC8h9m/7ancfcgqhwO8Udwy40LDX3qMHj0kLi3BVhfvBy7b+997+J8QFqQPKp3Bt8
 obHoOgsyGHQ==
X-Received: from dybpk23.prod.google.com
 ([2002:a05:7301:4297:b0:387:491a:9d74])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:8811:b0:386:a70b:75dc
 with SMTP id 5a478bee46e88-3875212b893mr9115793eec.11.1796577769217; Sun, 06
 Dec 2026 09:22:49 -0800 (PST)
Date: Sun,  6 Dec 2026 09:22:41 -0800
In-Reply-To: <20261206172242.3911853-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261206172242.3911853-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172242.3911853-2-irogers@google.com>
Subject: [PATCH 1/2] drm/amdgpu: Wait for xcp sysfs kobject release on fini
From: Ian Rogers <irogers@google.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 "=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Danilo Krummrich <dakr@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

struct amdgpu_xcp_res_details (embedded in struct amdgpu_xcp_cfg) and
struct amdgpu_xcp (embedded in adev->xcp_mgr) each embed a struct
kobject whose kobj_types lacked .release callbacks. On teardown or
kobject_init_and_add() error unwind, the enclosing structures can be
freed before final kobject cleanup completes (for example under
CONFIG_DEBUG_KOBJECT_RELEASE=y).

In addition, amdgpu_xcp_sysfs_entries_init() adds xcp->kobj for every
slot with xcp->ddev set (regardless of xcp->valid, which dynamically
controls attribute visibility via amdgpu_xcp_attrs_is_visible()), while
amdgpu_xcp_sysfs_entries_fini() previously skipped !xcp->valid slots and
amdgpu_xcp_sysfs_entries_init()'s error path did not unwind earlier
slots.

Add completion-based release callbacks to xcp_cfg_res_sysfs_ktype and
xcp_sysfs_ktype, remove/put/wait on teardown and error unwind, and key
amdgpu_xcp_sysfs_entries_fini() / amdgpu_xcp_sysfs_entries_update() off
xcp->kobj.state_in_sysfs.

Fixes: 4ae86dc87850 ("drm/amdgpu: Add sysfs nodes to get xcp details")
Fixes: cbbab29246c8 ("drm/amdgpu: Add sysfs nodes for partition")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) was queued
  in driver-core-next for v7.5-rc1 via commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), and commit 45eeed1f8094 ("kobject:
  Require explicit initialization of struct kobj_type::release") annotated
  struct kobj_type::release and marked remaining sites with broken kobject
  lifetime using FIXME comments. This patch resolves one of those FIXME
  sites.

  [1] https://lpc.events/event/20/contributions/2392/

 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c | 57 +++++++++++++++----------
 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h |  3 ++
 2 files changed, 38 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c
index 8e21bf57596c..3da4f9ab5d70 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c
@@ -796,17 +796,15 @@ static const struct sysfs_ops xcp_cfg_res_sysfs_ops = {
 	.show = xcp_cfg_res_sysfs_attr_show,
 };
 
+static void xcp_cfg_res_sysfs_release(struct kobject *kobj)
+{
+	struct amdgpu_xcp_res_details *xcp_res = to_xcp_res(kobj);
+
+	complete(&xcp_res->kobj_unregister);
+}
+
 static const struct kobj_type xcp_cfg_res_sysfs_ktype = {
-	/*
-	 * FIXME: Broken kobject lifetime (needs follow-up fix): xcp_res->kobj
-	 * is embedded in struct amdgpu_xcp_cfg, freed by parent xcp_cfg->kobj's
-	 * xcp_cfg_sysfs_release(). While an added child pins xcp_cfg->kobj
-	 * until kobject_cleanup() finishes, if kobject_init_and_add() fails in
-	 * amdgpu_xcp_cfg_sysfs_init() no parent reference is held and
-	 * kfree(xcp_cfg) can race with delayed cleanup under
-	 * CONFIG_DEBUG_KOBJECT_RELEASE.
-	 */
-	.release = NULL,
+	.release = xcp_cfg_res_sysfs_release,
 	.sysfs_ops = &xcp_cfg_res_sysfs_ops,
 	.default_groups = xcp_cfg_res_sysfs_groups,
 };
@@ -981,12 +979,14 @@ static void amdgpu_xcp_cfg_sysfs_init(struct amdgpu_device *adev)
 	for (i = 0; i < xcp_cfg->num_res; i++) {
 		xcp_res = &xcp_cfg->xcp_res[i];
 		rid = xcp_res->id;
+		init_completion(&xcp_res->kobj_unregister);
 		r = kobject_init_and_add(&xcp_res->kobj,
 					 &xcp_cfg_res_sysfs_ktype,
 					 &xcp_cfg->kobj, "%s",
 					 xcp_res_names[rid]);
 		if (r) {
 			kobject_put(&xcp_res->kobj);
+			wait_for_completion(&xcp_res->kobj_unregister);
 			goto err;
 		}
 	}
@@ -996,7 +996,9 @@ static void amdgpu_xcp_cfg_sysfs_init(struct amdgpu_device *adev)
 err:
 	while (i--) {
 		xcp_res = &xcp_cfg->xcp_res[i];
+		kobject_del(&xcp_res->kobj);
 		kobject_put(&xcp_res->kobj);
+		wait_for_completion(&xcp_res->kobj_unregister);
 	}
 
 	sysfs_remove_file(&xcp_cfg->kobj, &supp_nps_sysfs_mode.attr);
@@ -1017,7 +1019,9 @@ static void amdgpu_xcp_cfg_sysfs_fini(struct amdgpu_device *adev)
 	xcp_cfg = adev->xcp_mgr->xcp_cfg;
 	for (i = 0; i < xcp_cfg->num_res; i++) {
 		xcp_res = &xcp_cfg->xcp_res[i];
+		kobject_del(&xcp_res->kobj);
 		kobject_put(&xcp_res->kobj);
+		wait_for_completion(&xcp_res->kobj_unregister);
 	}
 
 	sysfs_remove_file(&xcp_cfg->kobj, &supp_nps_sysfs_mode.attr);
@@ -1070,14 +1074,15 @@ static const struct attribute_group amdgpu_xcp_attrs_group = {
 	.is_visible = amdgpu_xcp_attrs_is_visible
 };
 
+static void xcp_sysfs_release(struct kobject *kobj)
+{
+	struct amdgpu_xcp *xcp = to_xcp(kobj);
+
+	complete(&xcp->kobj_unregister);
+}
+
 static const struct kobj_type xcp_sysfs_ktype = {
-	/*
-	 * FIXME: Broken kobject lifetime (needs follow-up fix): xcp->kobj is
-	 * embedded in adev->xcp_mgr; amdgpu_xcp_sysfs_entries_fini() calls
-	 * kobject_put() and amdgpu_device_fini_sw() later calls
-	 * kfree(adev->xcp_mgr) without waiting for final kobject cleanup.
-	 */
-	.release = NULL,
+	.release = xcp_sysfs_release,
 	.sysfs_ops = &kobj_sysfs_ops,
 };
 
@@ -1092,10 +1097,12 @@ static void amdgpu_xcp_sysfs_entries_fini(struct amdgpu_xcp_mgr *xcp_mgr, int n)
 
 	for (n--; n >= 0; n--) {
 		xcp = &xcp_mgr->xcp[n];
-		if (!xcp->ddev || !xcp->valid)
+		if (!xcp->ddev || !xcp->kobj.state_in_sysfs)
 			continue;
 		sysfs_remove_group(&xcp->kobj, &amdgpu_xcp_attrs_group);
+		kobject_del(&xcp->kobj);
 		kobject_put(&xcp->kobj);
+		wait_for_completion(&xcp->kobj_unregister);
 	}
 }
 
@@ -1109,19 +1116,24 @@ static void amdgpu_xcp_sysfs_entries_init(struct amdgpu_xcp_mgr *xcp_mgr)
 		xcp = &xcp_mgr->xcp[i];
 		if (!xcp->ddev)
 			break;
+		init_completion(&xcp->kobj_unregister);
 		r = kobject_init_and_add(&xcp->kobj, &xcp_sysfs_ktype,
 					 &xcp->ddev->dev->kobj, "xcp");
 		if (r)
-			goto out;
+			goto out_put;
 
 		r = sysfs_create_group(&xcp->kobj, &amdgpu_xcp_attrs_group);
 		if (r)
-			goto out;
+			goto out_del;
 	}
 
 	return;
-out:
+out_del:
+	kobject_del(&xcp->kobj);
+out_put:
 	kobject_put(&xcp->kobj);
+	wait_for_completion(&xcp->kobj_unregister);
+	amdgpu_xcp_sysfs_entries_fini(xcp_mgr, i);
 }
 
 static void amdgpu_xcp_sysfs_entries_update(struct amdgpu_xcp_mgr *xcp_mgr)
@@ -1134,7 +1146,8 @@ static void amdgpu_xcp_sysfs_entries_update(struct amdgpu_xcp_mgr *xcp_mgr)
 		xcp = &xcp_mgr->xcp[i];
 		if (!xcp->ddev)
 			continue;
-		sysfs_update_group(&xcp->kobj, &amdgpu_xcp_attrs_group);
+		if (xcp->kobj.state_in_sysfs)
+			sysfs_update_group(&xcp->kobj, &amdgpu_xcp_attrs_group);
 		amdgpu_ualink_xcp_sysfs_update(xcp);
 	}
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h
index 33157409eda0..dc6c4a4cc1b2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h
@@ -24,6 +24,7 @@
 #ifndef AMDGPU_XCP_H
 #define AMDGPU_XCP_H
 
+#include <linux/completion.h>
 #include <linux/pci.h>
 #include <linux/xarray.h>
 
@@ -74,6 +75,7 @@ struct amdgpu_xcp_res_details {
 	u8 num_inst;
 	u8 num_shared;
 	struct kobject kobj;
+	struct completion kobj_unregister;
 };
 
 struct amdgpu_xcp_cfg {
@@ -120,6 +122,7 @@ struct amdgpu_xcp {
 	struct amdgpu_sched	gpu_sched[AMDGPU_HW_IP_NUM][AMDGPU_RING_PRIO_MAX];
 	struct amdgpu_xcp_mgr *xcp_mgr;
 	struct kobject kobj;
+	struct completion kobj_unregister;
 	struct amdgpu_xcp_ualink ualink;
 	uint64_t unique_id;
 };
-- 
2.56.1.915.g69d5ec7298-goog

