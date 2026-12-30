Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B346F606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 17:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jnxP6ABa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4DDA010E555;
	Wed, 30 Dec 2026 17:58:21 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F03C10E6E6
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 17:58:15 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4efdb556955so3915467f8f.3
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 09:58:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798653494; x=1799258294; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4c9n+iKlgp9TVNUL68tr3tMNfoBxlNfLnf/rpRn/tDo=;
 b=jnxP6ABaify0Iaj91uaDSFOWr2tu+glaI0JUseT92FGeOU6ulKSBPLmrrkbSLcLhxg
 kVPJBsy3q+EpfqyiLzC3N58maVa7x96Zxe9lhkMVTYOdN/07bWegfyU9C7Uk7AaXTo9o
 7CmirTuFVuLNMsuZ99DdLofekgtBChqT1eDfqIZL5nhzbQrdxhdlvasz9V8VF7Gfo7Xd
 iTa+Pmu+pANrQNJ22s94CE9W+SUMEGgTRlIBZkDoEF0PqSd6OuRw8cWUCTaaQydt7EAm
 vj77ePYNdjczm7G77h+uD9aztOsAY7K5uBnZjVpNlgLi2VCUizActszpaQ2imRg2sWrP
 Fhig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798653494; x=1799258294;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4c9n+iKlgp9TVNUL68tr3tMNfoBxlNfLnf/rpRn/tDo=;
 b=bSno8fTXCnwRvW/XDOyYFfYgUE7gx5urohfs7dLZK40640EvTeAMhnCEcmqgybvafl
 coJ46JzR9PcsTh1npXQk4lPmBOfTtXx5KfETEHlmDCmus9ncpD9sJu+W+z2Hvn+cnaSf
 e/7GsWNo1ZibGmVGY8dNuXelk4MVKtpIpONN9vVwif/DltBbxf+9u3uOaGCw8vNrToqt
 YjuUUAZr5M8i1YcUl8MpzjMonA80Fdmdq1O+TDAV/VO0ffOcSowbjd31XN6DwNR7VXgw
 SWMfF1dgSgWckYG0PsNsNgIdj1GDfgwHdtoi/7Tfq7i6+2ZNJRzE9cHoF1qKAcCAfUm6
 u73g==
X-Forwarded-Encrypted: i=1;
 AL+hErFK4SNmLAVkwFSLydab+Fuh6VE5DIVJRUFOB1mkYJiGHyboEDQ/h09q7hG9spnDAYp7KARUxDXZ@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF9R5AaNWl7Ylnzv1WPE5NESMNgZRhUDxOQ+i/2UvKaBOdM7Wso
 NFPOXepl5eRvEGtMKFwOr9x/0eSuf/HL36R4a1Ms2goGgjxEobnh+2wl
X-Gm-Gg: AZFdTZf1yDOhNs6qOHeRvfPdnPsMYw4voF0hETRUC8bdta7zFKsYOef1xotmjL+/8K3
 YiV5btDTaFMZsGXNFQyOZpFJqWGW5a47sSZKLm912mOjRwMue4qAxx6oMD8tMSgM+q13tVfOV6T
 TyrgQEUbm6wlGlusoRtu2t/IBLE9+pN4GVJG1SXMBQZGeFuJmiR7yfVsuVTzMMBC4FONeC2f141
 /oh/MjQGcj4kosZbm6QzuqIbPSqL+h5biY3erBDf/qR0Sj2ep4aP+Lf/GsxP/eJSkp4SLPkinxZ
 rhR+sBcWhdyvoYAbZ70ViTqibcObsfTHWv2KYfFQxtWS5wbpIEp1PFvlAXL5sIy1aMpS0YELvzJ
 JlNYzKyTbnUXjl4aV+6o6DR1WR3Ig4nKHiwz53NAOSVmoi6aE8nEzJYWf2OSIPYxloUfdKZOrXq
 GAREGTfNjgUjn7VQwKGqsT4NRM8IN+qHrrI2pim3COQdPZkcUOa08rhkDhivMPzMuWmQupuwfyG
 wQrGOjCUJC7b1d9iw6HXl1YwRmMeZTYgf/aFF08GIJiCLFubO1ki51qFTx5udDXpKf5eaulJPVv
 4Z4VzA1e9+igvWgfH/jEbZ6lHu/TXDjNfix8aVRwiMwWPJvrCkflCv3xLUxO3lzRoWvLGIbn5KY
 3NJsMXhLkpgiz6+ZCh2Woipi7IMkNugWvyA==
X-Received: by 2002:a05:600c:c107:b0:4bd:ceae:96c1 with SMTP id
 5b1f17b1804b1-4bdcf85bcfamr340277765e9.3.1798653493670; 
 Wed, 30 Dec 2026 09:58:13 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu.
 [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm500428795e9.0.2026.12.30.09.58.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 09:58:13 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Felix Kuehling <felix.kuehling@amd.com>, Philip Yang <Philip.Yang@amd.com>,
 Vitaly Prosyak <vitaly.prosyak@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, stable@vger.kernel.org
Subject: [PATCH v3 1/3] drm/amdgpu: keep the hmm ranges in the CS parser
Date: Wed, 30 Dec 2026 18:57:36 +0100
Message-ID: <20261230175738.261074-2-gyula.sbk@gmail.com>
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

The hmm range of each userptr BO is stored in the bo list. When two
threads submit with the same list they overwrite and free each other's
range, and we end up with a use-after-free or a NULL pointer dereference.

  BUG: KASAN: slab-use-after-free in hmm_vma_walk_pmd
   hmm_range_fault_locked
   amdgpu_hmm_range_get_pages
   amdgpu_ttm_tt_get_user_pages
   amdgpu_cs_ioctl
   drm_ioctl_kernel

  Freed by:
   kfree
   amdgpu_hmm_range_free
   amdgpu_cs_ioctl

Fixes: a300c90f0090 ("drm/amdgpu: Remove the bo list mutex")
Cc: stable@vger.kernel.org
Signed-off-by: Gyula Sebok <gyula.sbk@gmail.com>
---

Notes:
    v3: no changes.
    v2: keep the ranges in the parser instead of bringing back the mutex.
    user_invalidated stays in the bo list here, 2/3 removes it.
    
    Tested together with the other two, the results are in the cover letter.
    I also ran the -EFAULT and -EAGAIN paths with two threads on one bo list.

 drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h |  1 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c      | 83 +++++++++------------
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.h      |  4 +
 3 files changed, 41 insertions(+), 47 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
index bde912150824..dcb2510742a0 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
@@ -38,7 +38,6 @@ struct amdgpu_bo_list_entry {
 	struct amdgpu_bo		*bo;
 	struct amdgpu_bo_va		*bo_va;
 	uint32_t			priority;
-	struct amdgpu_hmm_range		*range;
 	bool				user_invalidated;
 };
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
index 71e2b83faa12..cc32f32b31e9 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
@@ -890,7 +890,7 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 	struct amdgpu_vm *vm = &fpriv->vm;
 	struct amdgpu_bo_list_entry *e;
 	struct drm_gem_object *obj;
-	unsigned int i;
+	unsigned int i, j;
 	int r;
 
 	/* p->bo_list could already be assigned if AMDGPU_CHUNK_ID_BO_HANDLES is present */
@@ -911,27 +911,32 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 	else
 		list = p->bo_list;
 
+	p->ranges = kvmalloc_objs(*p->ranges,
+				  list->num_entries - list->first_userptr);
+	if (!p->ranges)
+		return -ENOMEM;
+
 	/* Get userptr backing pages. If pages are updated after registered
 	 * in amdgpu_gem_userptr_ioctl(), amdgpu_cs_list_validate() will do
 	 * amdgpu_ttm_backend_bind() to flush and invalidate new pages
 	 */
 	amdgpu_bo_list_for_each_userptr_entry(e, list) {
 		bool userpage_invalidated = false;
+		struct amdgpu_hmm_range *range;
 		struct amdgpu_bo *bo = e->bo;
 
-		e->range = amdgpu_hmm_range_alloc(NULL);
-		if (unlikely(!e->range)) {
-			r = -ENOMEM;
-			goto out_free_user_pages;
-		}
+		range = amdgpu_hmm_range_alloc(NULL);
+		if (unlikely(!range))
+			return -ENOMEM;
+		p->ranges[p->num_ranges++] = range;
 
-		r = amdgpu_ttm_tt_get_user_pages(bo, e->range);
+		r = amdgpu_ttm_tt_get_user_pages(bo, range);
 		if (r)
-			goto out_free_user_pages;
+			return r;
 
 		for (i = 0; i < bo->tbo.ttm->num_pages; i++) {
 			if (bo->tbo.ttm->pages[i] !=
-				hmm_pfn_to_page(e->range->hmm_range.hmm_pfns[i])) {
+			    hmm_pfn_to_page(range->hmm_range.hmm_pfns[i])) {
 				userpage_invalidated = true;
 				break;
 			}
@@ -943,14 +948,14 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 		r = amdgpu_vm_lock_pd(&fpriv->vm, &p->exec, 1 + p->gang_size);
 		drm_exec_retry_on_contention(&p->exec);
 		if (unlikely(r))
-			goto out_free_user_pages;
+			return r;
 
 		amdgpu_bo_list_for_each_entry(e, list) {
 			r = drm_exec_prepare_obj(&p->exec, &e->bo->tbo.base,
 						 TTM_NUM_MOVE_FENCES + p->gang_size);
 			drm_exec_retry_on_contention(&p->exec);
 			if (unlikely(r))
-				goto out_free_user_pages;
+				return r;
 
 			e->bo_va = amdgpu_vm_bo_find(vm, e->bo);
 		}
@@ -960,18 +965,18 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 						 TTM_NUM_MOVE_FENCES + p->gang_size);
 			drm_exec_retry_on_contention(&p->exec);
 			if (unlikely(r))
-				goto out_free_user_pages;
+				return r;
 		}
 	}
 
+	j = 0;
 	amdgpu_bo_list_for_each_userptr_entry(e, list) {
+		struct amdgpu_hmm_range *range = p->ranges[j++];
 		struct mm_struct *usermm;
 
 		usermm = amdgpu_ttm_tt_get_usermm(e->bo->tbo.ttm);
-		if (usermm && usermm != current->mm) {
-			r = -EPERM;
-			goto out_free_user_pages;
-		}
+		if (usermm && usermm != current->mm)
+			return -EPERM;
 
 		if (amdgpu_ttm_tt_is_userptr(e->bo->tbo.ttm) &&
 		    e->user_invalidated) {
@@ -980,10 +985,9 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 			r = ttm_bo_validate(&e->bo->tbo, &e->bo->placement,
 					    &ctx);
 			if (r)
-				goto out_free_user_pages;
+				return r;
 
-			amdgpu_ttm_tt_set_user_pages(e->bo->tbo.ttm,
-						     e->range);
+			amdgpu_ttm_tt_set_user_pages(e->bo->tbo.ttm, range);
 		}
 	}
 
@@ -996,19 +1000,19 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 			       amdgpu_cs_bo_validate, p);
 	if (r) {
 		drm_err(adev_to_drm(p->adev), "amdgpu_vm_validate() failed.\n");
-		goto out_free_user_pages;
+		return r;
 	}
 
 	drm_exec_for_each_locked_object(&p->exec, obj) {
 		r = amdgpu_cs_bo_validate(p, gem_to_amdgpu_bo(obj));
 		if (unlikely(r))
-			goto out_free_user_pages;
+			return r;
 	}
 
 	if (p->uf_bo) {
 		r = amdgpu_ttm_alloc_gart(&p->uf_bo->tbo);
 		if (unlikely(r))
-			goto out_free_user_pages;
+			return r;
 
 		p->gang_leader->uf_addr += amdgpu_bo_gpu_offset(p->uf_bo);
 	}
@@ -1020,13 +1024,6 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 		amdgpu_job_set_resources(p->jobs[i], list->gds_obj,
 					 list->gws_obj, list->oa_obj);
 	return 0;
-
-out_free_user_pages:
-	amdgpu_bo_list_for_each_userptr_entry(e, list) {
-		amdgpu_hmm_range_free(e->range);
-		e->range = NULL;
-	}
-	return r;
 }
 
 static void trace_amdgpu_cs_ibs(struct amdgpu_cs_parser *p)
@@ -1313,7 +1310,6 @@ static int amdgpu_cs_submit(struct amdgpu_cs_parser *p,
 	struct amdgpu_fpriv *fpriv = p->filp->driver_priv;
 	struct amdgpu_job *leader = p->gang_leader;
 	struct amdgpu_vm *vm = &fpriv->vm;
-	struct amdgpu_bo_list_entry *e;
 	struct drm_gem_object *gobj;
 	unsigned int i;
 	uint64_t seq;
@@ -1350,11 +1346,8 @@ static int amdgpu_cs_submit(struct amdgpu_cs_parser *p,
 	 * -EAGAIN, drmIoctl in libdrm will restart the amdgpu_cs_ioctl.
 	 */
 	r = 0;
-	amdgpu_bo_list_for_each_userptr_entry(e, p->bo_list) {
-		r |= !amdgpu_hmm_range_valid(e->range);
-		amdgpu_hmm_range_free(e->range);
-		e->range = NULL;
-	}
+	for (i = 0; i < p->num_ranges; ++i)
+		r |= !amdgpu_hmm_range_valid(p->ranges[i]);
 
 	if (r || !list_empty(&vm->individual.needs_update)) {
 		r = -EAGAIN;
@@ -1428,6 +1421,11 @@ static void amdgpu_cs_parser_fini(struct amdgpu_cs_parser *parser)
 
 	if (parser->ctx)
 		amdgpu_ctx_put(parser->ctx);
+
+	for (i = 0; i < parser->num_ranges; ++i)
+		amdgpu_hmm_range_free(parser->ranges[i]);
+	kvfree(parser->ranges);
+
 	if (parser->bo_list) {
 		if (adev->debug_vm) {
 			/* Invalidate all BOs to test for userspace bugs */
@@ -1457,7 +1455,6 @@ static void amdgpu_cs_parser_fini(struct amdgpu_cs_parser *parser)
 int amdgpu_cs_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 {
 	struct amdgpu_device *adev = drm_to_adev(dev);
-	struct amdgpu_bo_list_entry *e;
 	struct amdgpu_cs_parser parser;
 	int r;
 
@@ -1498,31 +1495,25 @@ int amdgpu_cs_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 
 	r = amdgpu_cs_patch_jobs(&parser);
 	if (r)
-		goto error_free_user_pages;
+		goto error_fini;
 
 	r = amdgpu_cs_vm_handling(&parser);
 	if (r)
-		goto error_free_user_pages;
+		goto error_fini;
 
 	r = amdgpu_cs_sync_rings(&parser);
 	if (r)
-		goto error_free_user_pages;
+		goto error_fini;
 
 	trace_amdgpu_cs_ibs(&parser);
 
 	r = amdgpu_cs_submit(&parser, data);
 	if (r)
-		goto error_free_user_pages;
+		goto error_fini;
 
 	amdgpu_cs_parser_fini(&parser);
 	return 0;
 
-error_free_user_pages:
-	/* amdgpu_cs_submit() only drops the ranges once it got that far. */
-	amdgpu_bo_list_for_each_userptr_entry(e, parser.bo_list) {
-		amdgpu_hmm_range_free(e->range);
-		e->range = NULL;
-	}
 error_fini:
 	amdgpu_cs_parser_fini(&parser);
 	return r;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.h
index 39c33ad100cb..973552564006 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.h
@@ -33,6 +33,7 @@
 #define AMDGPU_CS_GANG_SIZE	4
 
 struct amdgpu_bo_va_mapping;
+struct amdgpu_hmm_range;
 
 struct amdgpu_cs_chunk {
 	uint32_t		chunk_id;
@@ -65,6 +66,9 @@ struct amdgpu_cs_parser {
 	/* buffer objects */
 	struct drm_exec			exec;
 	struct amdgpu_bo_list		*bo_list;
+	/* one for each userptr BO in bo_list, in the same order */
+	struct amdgpu_hmm_range		**ranges;
+	unsigned int			num_ranges;
 	struct amdgpu_mn		*mn;
 	struct dma_fence		*fence;
 	uint64_t			bytes_moved_threshold;
-- 
2.56.1

