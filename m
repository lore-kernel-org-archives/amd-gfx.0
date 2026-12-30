Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 796F8606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 17:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eomaTJxv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B58110E7F9;
	Wed, 30 Dec 2026 17:58:25 +0000 (UTC)
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com
 [209.85.221.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C7A3210E7CE
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 17:58:16 +0000 (UTC)
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4efc9afdbe8so4447670f8f.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 09:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798653495; x=1799258295; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2zAVSVOlbR8wuUS8mA8/mYW1ts/1U9QMo1+71bDvoXw=;
 b=eomaTJxveHcTXn0aNGdyHwnYPyJ19LJwGm80VDYglQnTR1ZCaf+n5q48N06OngX3B2
 ueXOtajEMreOkZqxyMfusONqwM6xoEpjYRikOtF3UUPM7QtrrNA5Bs7KgTJMhsPHiKjx
 CkzkNptbpgWZy0gu8sRl25G/CkmYPddVtoWEFkWUoPJ/iliJQt3nlGM8dO9rmLRDxYDo
 Q3ynzsMuxDp2DijU8M95cICI3p3s7rLYPO49nEf+IBstaQQYfcIU5rUUu9l9vHV/m83U
 UQ72Oi/ZL5WFwmRD+KKguhFx15yOevFFJavWHelKg4r+ehfU/QSwC0/6XK44wzasix3G
 kn9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798653495; x=1799258295;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2zAVSVOlbR8wuUS8mA8/mYW1ts/1U9QMo1+71bDvoXw=;
 b=WIVqFUBi5+e86c/v6nEjt/MFnpWdp4ct/fuJHACexENJkZ6/lNOiFXRNAmptDgayhM
 NHCRCp4IHAHinhRGtIpGh1OZx/vu21YabC1vVxsyB7VDwQvsZLpWTPfbMFMzl3EI0cGY
 9TQVrvJOJt0e+0fSgve0Yu8MkH8ZsRjBhNm47K9BYgwJa3x0v5rg2JxVbzbPHKqAGl21
 fJDHEDEGqWhyfE7Ly3tRlS7l2auuYIFRszrmt6IdJw+sv3EB3wdnoVClHzAXyEpDuMwo
 /wiq0jEMOhZe4oRYbR0G73hdk2z5p0UqJUFKWRq7oQpA4vrcwgF63mQgJmY8ryLpabr1
 9BGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGt3/OoE/L460BewbZ1hLgCK9ddyIw4/pNXUvAA461Ddkwd+0BHJBgQC1DhRtRa19IOhiZQiPfA@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHmcPzDhp9DFai5FOQ9lDXoXoq/bMfOAWpM8XLWvR1evjJYzHrE
 Fj/5xycGLyXe+hKXiY5xu2xKMwL8Epbykgb8uzcn/IjAAgCZpFwXxw0diga/Hg1A
X-Gm-Gg: AZFdTZc/JI7LH8OBoRbVpJzMA4ny3eBdpoaF/uGus0SomxHteTvNMJZCcqnKSuGePxA
 cGxBOrya+tSjGQW0BdTvlE9+QxLvpfUBhZB09iEGelEGiKgTEyPdMS17ZcBls/uvuYcNG99El3W
 brRVfm8xl43oA3APdW5l5dUnjCCbvhDnejzNAUlQQJ8jNhP990oUkY4deE7P2pl3S/6ahN8AiwK
 6De3W6kjOvT7iCUzZRUZ/ViTA4D7LO+MXnOJHDaUkP8LWcnFV82N92jgFT6e8U5lpHOstX2NERh
 coXNKmUVmqwgIkKOt/gKWiq0HIurLZiDzZ5RlWXJR4D3vnp7bRvMBCc9lSgpCNs4NDgAPh7Ou0C
 mmkkQWATUwgeX3r/xMrqbGWZJhB4I3pEZgUmTetVwewH18Pe34kOJalDy2Kq8MPJIR/9vk1P4+1
 9M1kAqb4VowSnipYYwCG2u2UueBuJUEvhS5hSZNLsCFeG7ZfNaDsDZbCFujZsFsAJU4SWJe4Fu8
 KjxsjnSZRCSk20n64Hu8xGR+ne54pKM4Pr2Q7p4D7a7xt7PtZNhkhbnOCHx7iPC/OLez4o++h3N
 bKAbY0Z3FCNSRGVJ6A8I5Mara21EDEBjZ3/FPbnq+POMew6rNiOuBYWQg3e/WoMAFcX0qiuVmtQ
 rS4iExqf8SbgMjHq60YjlDmbJE1sU1dY2fA==
X-Received: by 2002:a05:600c:4f49:b0:4bd:d20f:797c with SMTP id
 5b1f17b1804b1-4bdd20f7be9mr392720635e9.3.1798653495078; 
 Wed, 30 Dec 2026 09:58:15 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu.
 [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm500428795e9.0.2026.12.30.09.58.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 09:58:14 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Felix Kuehling <felix.kuehling@amd.com>, Philip Yang <Philip.Yang@amd.com>,
 Vitaly Prosyak <vitaly.prosyak@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, stable@vger.kernel.org
Subject: [PATCH v3 2/3] drm/amdgpu: compare the userptr pages with the BO
 locked
Date: Wed, 30 Dec 2026 18:57:37 +0100
Message-ID: <20261230175738.261074-3-gyula.sbk@gmail.com>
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

We compare the userptr pages with ttm->pages before the BO is locked, so
another submission can still change ttm->pages after the comparison. We
then don't update ttm->pages and the job runs with stale pages.

Compare the pages after the BO is locked. Our hmm range can be outdated by
then, so check the ranges first or we would put the old pages back into
ttm->pages.

Suggested-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Fixes: 899fbde14646 ("drm/amdgpu: replace get_user_pages with HMM mirror helpers")
Cc: stable@vger.kernel.org
Signed-off-by: Gyula Sebok <gyula.sbk@gmail.com>
---

Notes:
    v3: check the ranges before comparing the pages, v2 could put old pages
    back into ttm->pages. Sashiko found this and the wrong Fixes tag, the
    comparison without the lock came in with 899fbde14646.
    v2: new patch, Tvrtko pointed out this race in the v1 thread.
    
    The test results are in the cover letter.

 drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h |  1 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c      | 37 +++++++++++++++------
 2 files changed, 26 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
index dcb2510742a0..4390a9d600db 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
@@ -38,7 +38,6 @@ struct amdgpu_bo_list_entry {
 	struct amdgpu_bo		*bo;
 	struct amdgpu_bo_va		*bo_va;
 	uint32_t			priority;
-	bool				user_invalidated;
 };
 
 struct amdgpu_bo_list {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
index cc32f32b31e9..fd59c326c5b3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
@@ -921,7 +921,6 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 	 * amdgpu_ttm_backend_bind() to flush and invalidate new pages
 	 */
 	amdgpu_bo_list_for_each_userptr_entry(e, list) {
-		bool userpage_invalidated = false;
 		struct amdgpu_hmm_range *range;
 		struct amdgpu_bo *bo = e->bo;
 
@@ -933,15 +932,6 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 		r = amdgpu_ttm_tt_get_user_pages(bo, range);
 		if (r)
 			return r;
-
-		for (i = 0; i < bo->tbo.ttm->num_pages; i++) {
-			if (bo->tbo.ttm->pages[i] !=
-			    hmm_pfn_to_page(range->hmm_range.hmm_pfns[i])) {
-				userpage_invalidated = true;
-				break;
-			}
-		}
-		e->user_invalidated = userpage_invalidated;
 	}
 
 	drm_exec_until_all_locked(&p->exec) {
@@ -969,17 +959,42 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 		}
 	}
 
+	/* Another submission could have updated ttm->pages before we locked the
+	 * BO. Check all the ranges before changing anything, otherwise we could
+	 * replace the new pages with stale ones.
+	 */
+	if (p->num_ranges) {
+		r = 0;
+		mutex_lock(&p->adev->notifier_lock);
+		for (i = 0; i < p->num_ranges; ++i)
+			r |= !amdgpu_hmm_range_valid(p->ranges[i]);
+		mutex_unlock(&p->adev->notifier_lock);
+		if (r)
+			return -EAGAIN;
+	}
+
 	j = 0;
 	amdgpu_bo_list_for_each_userptr_entry(e, list) {
 		struct amdgpu_hmm_range *range = p->ranges[j++];
+		bool userpage_invalidated = false;
+		struct amdgpu_bo *bo = e->bo;
 		struct mm_struct *usermm;
 
 		usermm = amdgpu_ttm_tt_get_usermm(e->bo->tbo.ttm);
 		if (usermm && usermm != current->mm)
 			return -EPERM;
 
+		/* ttm->pages is only stable while the BO is locked */
+		for (i = 0; i < bo->tbo.ttm->num_pages; i++) {
+			if (bo->tbo.ttm->pages[i] !=
+			    hmm_pfn_to_page(range->hmm_range.hmm_pfns[i])) {
+				userpage_invalidated = true;
+				break;
+			}
+		}
+
 		if (amdgpu_ttm_tt_is_userptr(e->bo->tbo.ttm) &&
-		    e->user_invalidated) {
+		    userpage_invalidated) {
 			amdgpu_bo_placement_from_domain(e->bo,
 							AMDGPU_GEM_DOMAIN_CPU);
 			r = ttm_bo_validate(&e->bo->tbo, &e->bo->placement,
-- 
2.56.1

