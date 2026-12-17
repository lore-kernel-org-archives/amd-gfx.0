Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D828606A332
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 09:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCrevMaZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF0A810E4D7;
	Fri, 18 Dec 2026 09:08:55 +0000 (UTC)
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com
 [209.85.214.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 62EC2113137
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 14:48:36 +0000 (UTC)
Received: by mail-pl1-f173.google.com with SMTP id
 d9443c01a7336-2f402a8ae66so849145ad.2
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797518916; x=1798123716; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=rCV9Zrmg6tlqWKejr+QioZcSFqDxNv7ah2AlAs2ox0w=;
 b=QCrevMaZaYQChLrTcZ4UjUL2JP2SrIB7oiYH3idIimzPK9sIUMsWq8gvrkVUfBpNaM
 ilEijiVAUjj1leMYjYgY2/h35DUwHyo0ZNgk30To8sUM1VkYQRiLxXaJl//PJJ6TalZR
 UINlfxs+HMuQKd4rttrsJ8lv4kt6uwZKHqDhUp6vtQ8ysHdqhudXlWAvXO58QtoW6Cgb
 +Ek1ujux1rqDIeD4KeVo4ZfdFlmzek1h/dzd9yEPNr2ndkshmJj4RM2oNoxrIDA5gv+f
 DkC1g57jp2lthBqR9sdtm5xIxTxQ+/1pJxK69Nq1FEAe/xrenTicWIK/t0FUTpYnHgdG
 +Yag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797518916; x=1798123716;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rCV9Zrmg6tlqWKejr+QioZcSFqDxNv7ah2AlAs2ox0w=;
 b=zQhJyBILhQePxVKnq+tQnhp61Qk9GTLOYA0GVz5SzTcAhvxkI8yXY+9wJBlRdnnAe2
 ClwxAvjxLhA9QoAzJmsh4nUJdW3G4bOQPpYcoMQASZZR62KusA3xDPpaUOsCnyvlSKbg
 vHvQ7GKIwzfuY3XB/ivDkxbtls3/yg2AeHQ5/INjV9KHgIUgUtYhYC0u+qf5ycpha0S+
 uyIPj9XO5JEqckrarA1NxiupvHedP47x/Sa8lN5b/XgQ9SMY6bKZp1eihLqWcCBMasG5
 xp3/N884N+i8zIDLRliJKfMhPaLhlAqoP6s/RHcqTOxQqOuiTwnoMdQJ75OZGeOzYFgM
 hCJw==
X-Gm-Message-State: AB4q+uEF8nADy0hB5Z3PFlXJYQzYaYc69I+Zr+d89UwyQilaNwUFmvMW
 hooEZfKS/cBF0EKZAuuVRCabFG6GtAAZJAZIpppsmoQC/vYEdkJJddt0
X-Gm-Gg: AZFdTZeTKte8Za86laozCTjwrowTSnRKZZDi8MNAA7J2YWbF/0bv39ByxOPMZplInk6
 pL4e6EdYF0buivMJy0R4j8UrPGs8F/1V3KOvlCpuC63pMaso17iCehfqknTxgAqb6KbpkFVpBVO
 qzGuLQP0Cebv8jknkx0va4gOctBD67f1QVvtBFxV+uar1WgQUwAs/rHGZOuKk6JPyU7esbMwezT
 wSwjyZ9/bZ52q07LooW3bX13H9UwqxYoCOasIF/IUyizdLvgurbN9k4U3oBQ0bvqnBa8mTu17pn
 m0pPOgwhuT7jhRobOYAFSlrd3QDm5XHblVUPRWzptiIQEcABh1cEw72KioQ2+moNyp5QDts8HCM
 cEhnNDo50IbtNCOZTRjgvb2PV9FV8ITovkSDuBkWD4gv3QMpA8spk5UoFU87rXB52DBER1U/M5p
 JtdizWf0u269bcY0+6WXjnzNC/g6tCaWgs8C+5fc9meo0B8qwCNQQrrvZmRSmsPSADHyt5648IR
 pxWP17h58Qd+4I1u0Y6+5q+QsD1QvC3IxdH4eTLIlo1zzI+D28RvPwD2q7wPLyhNZ5KtJJ1AqAV
 F8BVX01WRTjyqIfuJdbjTeuQ0yOKnlZu3tVsxAW6G+TcDZ0=
X-Received: by 2002:a17:90b:39b0:b0:3b3:bcc2:490 with SMTP id
 98e67ed59e1d1-3b96fac6b49mr3006255a91.1.1797518915801; 
 Thu, 17 Dec 2026 06:48:35 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9561437b9sm9623014a91.2.2026.12.17.06.48.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 06:48:35 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/amdgpu: fix list walk race in amdgpu_vm_lock_individual()
Date: Thu, 17 Dec 2026 22:48:31 +0800
Message-ID: <20261217144831.848999-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 18 Dec 2026 09:08:53 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_vm_lock_individual() tracks a list cursor (prev) across
spin_unlock(&vm->individual_lock) while calling drm_exec_prepare_obj().
While vm->individual_lock is dropped, a concurrent
amdgpu_vm_bo_invalidate() (e.g., from a TTM move/eviction on a shared BO
or an MMU notifier callback) can move prev or prev->next from
vm->individual.idle to vm->individual.needs_update.

Advancing prev = prev->next after reacquiring vm->individual_lock can
then skip subsequent BOs on vm->individual.idle, or follow prev onto
vm->individual.needs_update where !list_is_head(prev->next,
&vm->individual.idle) never matches and casts &vm->individual.needs_update
as struct amdgpu_bo_va.

Move each entry from vm->individual.idle to a local list before dropping
vm->individual_lock, and splice the remaining entries back onto
vm->individual.idle before returning, including on error. Callers hold
the root PD reservation lock so entries cannot be removed concurrently,
while concurrent amdgpu_vm_bo_invalidate() calls safely unlink entries
from the local list under vm->individual_lock via list_move().

Fixes: 4cdbba5a16aa ("drm/amdgpu: restructure VM state machine v4")
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
Notes:
- Compile-tested drivers/gpu/drm/amd/amdgpu/amdgpu_vm.o (x86_64, W=1) with 0 warnings.

 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index a99c2ef14..9f3f4bee9 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -478,15 +478,16 @@ int amdgpu_vm_lock_pd(struct amdgpu_vm *vm, struct drm_exec *exec,
 int amdgpu_vm_lock_individual(struct amdgpu_vm *vm, struct drm_exec *exec,
 			      unsigned int num_fences)
 {
-	struct list_head *prev = &vm->individual.idle;
 	struct amdgpu_bo_va *bo_va;
 	struct amdgpu_bo *bo;
-	int ret;
+	LIST_HEAD(locked);
+	int ret = 0;
 
-	/* We can only trust prev->next while holding the lock */
 	spin_lock(&vm->individual_lock);
-	while (!list_is_head(prev->next, &vm->individual.idle)) {
-		bo_va = list_entry(prev->next, typeof(*bo_va), base.vm_status);
+	while (!list_empty(&vm->individual.idle)) {
+		bo_va = list_first_entry(&vm->individual.idle,
+					 typeof(*bo_va), base.vm_status);
+		list_move_tail(&bo_va->base.vm_status, &locked);
 
 		bo = bo_va->base.bo;
 		if (bo) {
@@ -495,16 +496,15 @@ int amdgpu_vm_lock_individual(struct amdgpu_vm *vm, struct drm_exec *exec,
 
 			ret = drm_exec_prepare_obj(exec, &bo->tbo.base, num_fences);
 			amdgpu_bo_unref(&bo);
-			if (unlikely(ret))
-				return ret;
-
 			spin_lock(&vm->individual_lock);
+			if (unlikely(ret))
+				break;
 		}
-		prev = prev->next;
 	}
+	list_splice(&locked, &vm->individual.idle);
 	spin_unlock(&vm->individual_lock);
 
-	return 0;
+	return ret;
 }
 
 /**
-- 
2.56.1

