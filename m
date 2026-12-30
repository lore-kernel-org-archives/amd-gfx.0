Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED9E6606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 17:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g6l6iD68
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 566C410E7F5;
	Wed, 30 Dec 2026 17:58:25 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 944D410E7F3
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 17:58:18 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bdbf05de88so53980745e9.2
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 09:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798653497; x=1799258297; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=p2+u8tlgcKVtOOOI3QfGNTSzezBCHWfKuhHFtZoZDQE=;
 b=g6l6iD68enJZRkrf9RRu3PL5rgoa4tVd/3G8f/QAy99ufido+EEDdsS0ep9bXcXD7o
 aqKaW3xMbpxp0616j53hezwQJrTEtlhT/ZXKuxbs9OUJixuBlSMZbj62pp3/OR8vMNgC
 QKbtgqaNZQxmJdZZBDC9vIp6YhH5IVaUT3mulOlQTyHSMpG91dTiOm3KmqYCvHLl8m/S
 TkMDIAfYUtxcZPNHWC3zVWCQamiG79zLkOL+AAjMRC0ZsWxW+mKW5jaLw/nPDi6DlMK7
 h/ORxnsWkchQ4v48k0ElbjP5B+IFMo6p1ypavBxLBCZjiLgiqfvhh52UEjwLJkiugWZL
 DTaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798653497; x=1799258297;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=p2+u8tlgcKVtOOOI3QfGNTSzezBCHWfKuhHFtZoZDQE=;
 b=yWBtOC7ss+OJ0kSzO2YY7GBvAC6SZYpJw1Bw1GSosd+L7pfe3rKHWnQeDUjcLEZAJm
 yru/KnuLN2lQwiXyDRi9l303i+kuTgOZBHt2URGd9aqdAR45LBRw0vr3A1Abuhlalrn3
 QhRA10p08QPzdGCQi9MfzhZEWXM+LwRFq3SksZwRgYYAEWmQe9NU6XZlRojuXbJcxvt/
 i3HOML7zK/ncQrkgj1OZRMKju0YBASzLPhyxbR1clO2Mm44Mp54bFwyNauFr9XmgPTBa
 Immkw5KSH4kYkawu6ySnfS5s3takStBii5qi9sVsiFPEA/NkGwY0SPEIYqUQYc4gG13m
 C5+Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFs4xbbrm567IR8nGvmhDKaSpopdaI+GfMztn3A5O4aeAIqJc/jJwmu2OvWs/VaBDQFQ9Y1bqak@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHv//0LStkO3V8HD4Lm9tt4i8KzFAsQefmSnbhVHcgi12fNsCQX
 y3PTZv9uJP2lQ2H0kzxoG4NCz3U+0MK8cP9rjUWomhq6+zyrcQdHsTL0
X-Gm-Gg: AZFdTZdJaPS0d1q9Khw/sp6aAlE+kGOPNvfh5nJPxS4oBD8P6bCnyopr3XWMjrOFHIJ
 Xyf0dLxIR89S7HDiHN9H/0IibmQXhp6TDMDe7rEs8E7QI2A+oq/WwKhkqehXPqdw/d4FJqQeEUs
 Uz1VtzlvC1/b0R71ErlLoY+RvNTdMXqH+ACWHo1VGU/KfqLWbPEzlBs5381d0Jn6PZ3zXwWDa6t
 jOGAVCEKjnnZbpR4L2SwumOH6GenF4Bq9vkC4VNTYGRNxhi33kHagouZakgYG5gtRtr0KAUv8S9
 n3/fjfhi84vq5ks/8YzBiBjHdTr+ZG5Rv1Dfqyf1eUhePHhcuzsQ8xc7mgCXHzM6/ESeaYRRT2K
 a3Y5mk2kJYlBrx0QXAvoLMmeRzQOV5tPogHXgWkQVQywhQtPNI+JkXwNopjt3FwDsCm1impCaPn
 W40ZclT+xKAvYcyoA4ZHOFexw8QpU1vaPiNkLetrlOMfr/W7u85gzPCmvneZWqPwPHq9m6x0a6E
 R8aT9mG4NLocDyrAaWuJ7R7upK05aZL/frFN9PEIjWViMBVIap7zPcC4ue8nlndzYptOBSN9hU2
 xrlPz3HB6Q6j9wCxvjAw3wFg+Uju4uzFAw2I6sdJTKmqO2pSa3CLt1JFp4C6eL/N+KxGWTtN4j0
 pjUqMldeDHr1tuta+5e4TXgi3S7fr/2O/8Q==
X-Received: by 2002:a05:600c:4ecd:b0:4bd:bb06:c608 with SMTP id
 5b1f17b1804b1-4bdcf8b8dfemr450313005e9.27.1798653496846; 
 Wed, 30 Dec 2026 09:58:16 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu.
 [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm500428795e9.0.2026.12.30.09.58.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 09:58:16 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Felix Kuehling <felix.kuehling@amd.com>, Philip Yang <Philip.Yang@amd.com>,
 Vitaly Prosyak <vitaly.prosyak@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, stable@vger.kernel.org
Subject: [PATCH v3 3/3] drm/amdgpu: invalidate stale userptr mappings when a
 CS fails
Date: Wed, 30 Dec 2026 18:57:38 +0100
Message-ID: <20261230175738.261074-4-gyula.sbk@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230175738.261074-1-gyula.sbk@gmail.com>
References: <20261230175738.261074-1-gyula.sbk@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a userptr is invalidated while a CS updates its PTEs,
amdgpu_vm_bo_update() still clears the moved flag at the end. The CS then
fails with -EAGAIN, but the PTEs keep pointing to the old pages. The next
CS that doesn't have the BO in its list runs with those PTEs.

Invalidate these BOs again before we drop the locks.

Fixes: b6444d1bcbc3 ("drm/amdgpu: fix calling VM invalidation in amdgpu_hmm_invalidate_gfx")
Cc: stable@vger.kernel.org
Signed-off-by: Gyula Sebok <gyula.sbk@gmail.com>
---

Notes:
    v3: new patch. Sashiko mentioned the stale PTEs in the v2 review.
    
    Tested on top of v2. The next job read stale pages in 212 of 212 measured
    rounds without this patch and in none of 20 with it. I only tested the
    -EAGAIN from amdgpu_cs_submit().

 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
index fd59c326c5b3..84638916f250 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
@@ -1467,6 +1467,23 @@ static void amdgpu_cs_parser_fini(struct amdgpu_cs_parser *parser)
 	amdgpu_bo_unref(&parser->uf_bo);
 }
 
+/* Mark userptr BOs invalidated during the CS again, their PTEs can be stale */
+static void amdgpu_cs_invalidate_userptrs(struct amdgpu_cs_parser *p)
+{
+	struct amdgpu_bo_list_entry *e;
+	unsigned int i = 0;
+
+	if (!p->num_ranges)
+		return;
+
+	mutex_lock(&p->adev->notifier_lock);
+	amdgpu_bo_list_for_each_userptr_entry(e, p->bo_list) {
+		if (!amdgpu_hmm_range_valid(p->ranges[i++]))
+			amdgpu_vm_bo_invalidate(e->bo, false);
+	}
+	mutex_unlock(&p->adev->notifier_lock);
+}
+
 int amdgpu_cs_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 {
 	struct amdgpu_device *adev = drm_to_adev(dev);
@@ -1514,21 +1531,23 @@ int amdgpu_cs_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 
 	r = amdgpu_cs_vm_handling(&parser);
 	if (r)
-		goto error_fini;
+		goto error_invalidate;
 
 	r = amdgpu_cs_sync_rings(&parser);
 	if (r)
-		goto error_fini;
+		goto error_invalidate;
 
 	trace_amdgpu_cs_ibs(&parser);
 
 	r = amdgpu_cs_submit(&parser, data);
 	if (r)
-		goto error_fini;
+		goto error_invalidate;
 
 	amdgpu_cs_parser_fini(&parser);
 	return 0;
 
+error_invalidate:
+	amdgpu_cs_invalidate_userptrs(&parser);
 error_fini:
 	amdgpu_cs_parser_fini(&parser);
 	return r;
-- 
2.56.1

