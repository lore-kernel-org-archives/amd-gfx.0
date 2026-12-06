Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95760606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Hp8fHpB/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D93AF10E966;
	Mon,  7 Dec 2026 04:11:56 +0000 (UTC)
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3AC8210E9EA
 for <amd-gfx@lists.freedesktop.org>; Sun,  6 Dec 2026 17:22:52 +0000 (UTC)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-341eff9e381so5503511eec.1
 for <amd-gfx@lists.freedesktop.org>; Sun, 06 Dec 2026 09:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796577771; x=1797182571;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=RVArg0H8f9u/jQAH0tO9T74g3rJMh9qGOAHdollx+g4=;
 b=Hp8fHpB/JTloxlH0ol7YViR2XHVhcIPW/r1JBVl//BwrtmgUuQrst97F3gqz4/g9PU
 H7sl4QeRC+/wP7d11rRPzS/L21Nt8ohHeNlJodxzhUJllomvOTKI9IVZRZLUd/Ke1+5f
 qkIqJGc9c9MWoxCPv/pblnB1ewE0gRdlCHsRMEt4lsJtpXZxFW/Xcbfroi1xWmvQkJlx
 Nt+7QqjDipKrvTJYc/oA9e1329rTzKZRobG5YL3et4e/Db0FI0VAWwNJdtfrAuQkW2s1
 kxL9OhFZkINIFcZkYRNdRJpUAYZSHqfprOxn3TVz3wlURVLrqYZeWg7Bqlkq9VSWZepU
 tRvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796577771; x=1797182571;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RVArg0H8f9u/jQAH0tO9T74g3rJMh9qGOAHdollx+g4=;
 b=FlTmeFNBd98yWBjrCJKfkokh21R15iqgVh5a5qh7m/w5Jn5uT1rKk3u3hXkaKFUdK2
 nEFd+aLTVISfUoTrzd6aMrIA4ZZFWbhyOmhelN1xDBLZxUH30TZIrXpFn4yb99w7bOS3
 ++onhRLgnATXdZPQAUcMenahAcdp/AQesztkVgRvooDVryWT2kqczFXptSeurOcZZymR
 Gch74hzu4HLJlpObcrCOYMS/yzsGgq9IVV4YOp9btq02PrNTvkF3CW0ANkwv4q20WOrD
 W7SY9vi/6N9TDtJZNOohmOISAWzwjwTioKGIvppMkz17JcoMMZzm2nXl4PbEBa/gPsS9
 wiGg==
X-Forwarded-Encrypted: i=1;
 AL+hErEvhDA/cpLJMecQfZ1w6KmuM6olQ2Ml7HlYcUSmlF3jLrWfcetm4RyqO+5qYGXPRJRonWfXbTCp@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/WyvtGFVQuwfVVopfVaRsxbMOOHDCh8xvlnszFvdxW+w0onFkJ
 20U/LQuqjmbIeguCfQkTzfhaqsGPLgd3CxrIWlvRJvdoOFK2YlYfWX2mM0YsA0V/ZGO1cBMw7nI
 yqopq0W/+Yw==
X-Received: from dled5-n1.prod.google.com
 ([2002:a05:701b:42c5:10b0:1b5:a9b3:6bcc])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:1113:b0:15a:4155:3d9d
 with SMTP id a92af1059eb24-1b5d71202b6mr7828650c88.31.1796577771107; Sun, 06
 Dec 2026 09:22:51 -0800 (PST)
Date: Sun,  6 Dec 2026 09:22:42 -0800
In-Reply-To: <20261206172242.3911853-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261206172242.3911853-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172242.3911853-3-irogers@google.com>
Subject: [PATCH 2/2] drm/amdgpu: Wait for ualink xcp sysfs kobject release on
 remove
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

xcp->ualink.kobj is embedded in struct amdgpu_xcp_mgr (adev->xcp_mgr)
and initialized with ualink_xcp_info_ktype, which lacked a .release
callback. During teardown amdgpu_ualink_xcp_sysfs_remove() calls
kobject_put(&xcp->ualink.kobj) and amdgpu_device_fini_sw() later frees
adev->xcp_mgr without waiting for final kobject cleanup (for example
under CONFIG_DEBUG_KOBJECT_RELEASE=y).

Add a completion-based release callback to ualink_xcp_info_ktype and
remove/put/wait for it in amdgpu_ualink_xcp_sysfs_remove() and the error
path of amdgpu_ualink_xcp_sysfs_add().

Fixes: f04ff7571eb2 ("drm/amdgpu: Expose ualink info under each xcp")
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

 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 29 ++++++++++++++--------
 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h    |  1 +
 2 files changed, 19 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
index 5aa90f1271e4..a5a275c8d070 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
@@ -891,15 +891,16 @@ static const struct attribute_group ualink_xcp_info_group = {
 	.is_visible = ualink_xcp_info_is_visible,
 };
 
+static void ualink_xcp_info_release(struct kobject *kobj)
+{
+	struct amdgpu_xcp_ualink *ualink =
+		container_of(kobj, struct amdgpu_xcp_ualink, kobj);
+
+	complete(&ualink->kobj_unregister);
+}
+
 static const struct kobj_type ualink_xcp_info_ktype = {
-	/*
-	 * FIXME: Broken kobject lifetime (needs follow-up fix):
-	 * xcp->ualink.kobj is embedded in adev->xcp_mgr;
-	 * amdgpu_ualink_xcp_sysfs_remove() calls kobject_put() and
-	 * amdgpu_device_fini_sw() later calls kfree(adev->xcp_mgr) without
-	 * waiting for final kobject cleanup.
-	 */
-	.release = NULL,
+	.release = ualink_xcp_info_release,
 	.sysfs_ops = &kobj_sysfs_ops
 };
 
@@ -1682,21 +1683,25 @@ static int amdgpu_ualink_xcp_sysfs_add(struct amdgpu_xcp *xcp)
 	struct amdgpu_device *adev = xcp->xcp_mgr->adev;
 	int r;
 
+	init_completion(&xcp->ualink.kobj_unregister);
 	r = kobject_init_and_add(&xcp->ualink.kobj, &ualink_xcp_info_ktype,
 				 &xcp->ddev->dev->kobj, "ualink");
 	if (r)
-		goto err;
+		goto err_put;
 
 	r = sysfs_create_group(&xcp->ualink.kobj, &ualink_xcp_info_group);
 	if (r)
-		goto err;
+		goto err_del;
 
 	/* pin info so it outlives this node regardless of teardown order */
 	kobject_get(&adev->ualink.info->kobj);
 	xcp->ualink.sysfs = true;
 	return 0;
-err:
+err_del:
+	kobject_del(&xcp->ualink.kobj);
+err_put:
 	kobject_put(&xcp->ualink.kobj);
+	wait_for_completion(&xcp->ualink.kobj_unregister);
 	return r;
 }
 
@@ -1719,7 +1724,9 @@ static void amdgpu_ualink_xcp_sysfs_remove(struct amdgpu_xcp *xcp)
 	if (xcp->valid)
 		sysfs_remove_group(&xcp->ualink.kobj, &ualink_xcp_info_group);
 	kobject_put(&adev->ualink.info->kobj);
+	kobject_del(&xcp->ualink.kobj);
 	kobject_put(&xcp->ualink.kobj);
+	wait_for_completion(&xcp->ualink.kobj_unregister);
 	xcp->ualink.sysfs = false;
 }
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h
index dc6c4a4cc1b2..0c4a79b52120 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h
@@ -104,6 +104,7 @@ struct amdgpu_xcp_ip {
 
 struct amdgpu_xcp_ualink {
 	struct kobject kobj;
+	struct completion kobj_unregister;
 	bool sysfs;
 };
 
-- 
2.56.1.915.g69d5ec7298-goog

