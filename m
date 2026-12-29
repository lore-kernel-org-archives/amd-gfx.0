Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BDE6606A683
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 12:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+hmyTxc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3258A10F4F8;
	Tue, 29 Dec 2026 12:55:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8FF1110F4F4;
 Tue, 29 Dec 2026 12:55:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CFFA66152E;
 Tue, 29 Dec 2026 12:55:27 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798548927;
 b=V7yMhMJTuBaEnntgBgGsh2HVvA4bEjT7uSNDuDCzfTdCr6VMF1PjJQuFW8ZKtOMpQGaN
 M6V/WFzqR23KLMpv89dEjE82n2erTMJIaD3rKXuSNT7PHFuYQ7LJBfDM/ovel8OfZ1uAZ
 fok7yGCTQzP+ZOEJ/nfp2CHFeLiCJK6WfD3G+nbAfZQIlMV3epsO/K4TBgiF2Sn1ltIC8
 PgrpRXY6Gt1DAhr+KRFBqY81tXYgR7OFg6fzRDAOUrz/9pzG8U6ZwUK7NbxET3w5pRdVC
 RO52u99i3RV6e/3XvVSmCYJmjV/XGe+z2MeuvZVQ2+NEBjcMlMA1VKtfdGL8xo9enug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798548927;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=uw9f51stt/CguhjQcdfaw1r/RjxIrUqfnz/ymi8YIJc=;
 b=UpHFzh66EVAZNxLYpTUNih5Q/rIjfR7CkW8K0yiEMJkrG58FLKtU6QSdIXbYF5LFXd64
 otbdao0WOdXB15kKzTigMsu6R5kDTMcbzZdtfVucfx87fu59++BQNbmrm4YnN8tqTl9So
 D/B6eznE8UC1Hy4pXHG0il0cD/wrHRM+2S16Oeqk2GMy3Svv1FjPMNaC1OzvptK7GffF3
 +oWZIbxOFPX8IGGPz03R4yvz28Z6L42Hiij2Nq53t4IzJOLfJLotj/duYruDsdJQqj9zr
 mPQL9dvZ59wgxWHkbm6Hh4bR5SE0+oqz4Xs/Dn6rHEy4mu2s7r2PT+rgO2CRazRo7AQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 0B5B11F000D9;
 Tue, 29 Dec 2026 12:55:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798548927;
 bh=uw9f51stt/CguhjQcdfaw1r/RjxIrUqfnz/ymi8YIJc=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=j+hmyTxcz3cD/szfNhiNQOBT3iWgnJntrpvDMKkAY+U38HLB0y35w8cvXhsuO8OfX
 pZBeNrlydAkPsXyNWd3tZ7ISxkdocwlIqoPsbODRPps8+oq1P5Evu3JU5OOkkeWfSE
 aiXVHMuDZKY6wIk7v85HY3ti0ZJr5mXGXwbF7aNEFS+G2RKegveCUh0wy5AaJP7LQz
 u1SOJAUrnA0iCoNUocL4kptc2vIVJxBHCAYSRGZTJFm1Q6q8uG19aMmdwpYiO40l05
 aqGLzX2twJZYoraLhc20a8HDYrPbN6q10n94/SsA/o9KGxumAg+Z9tQt4uAVwEaKr8
 re1q1HjX8tRzg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 903905865C;
 Tue, 29 Dec 2026 12:55:26 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Tue, 29 Dec 2026 14:55:26 +0200
Subject: [PATCH] drm/radeon: look up the bo_va again in
 radeon_gem_va_update_vm()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-p-12-v1-1-08faac2baebf@akamai.com>
X-B4-Tracking: v=1; b=H4sIAL2tM2sC/yXMQQqAIBCF4avErBOcAUO6SrQom2paVGhFIN49q
 +UH/3sRAnvhAHURwfMlQbY1A8sC3NytEysZsoE0VUhk1a6QlGV01hhCgxpyunse5f5umvZ3OPu
 F3fFuIaUHsS4Rr2gAAAA=
X-Change-ID: 20261228-p-12-8e1c85521510
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 Arad Cohen <arcohen@akamai.com>, stable@vger.kernel.org, 
 Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548926; l=4405;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=vYWQsJ58Fvlg8Xx+EhmfCMpj6xgW57e8E9GiXqMsiis=;
 b=iOtjRmV7sYMRvrU18f7uirdubSqADvg4RruKfmnYxIxrtyi2x2H5o/6Yqky7xYwBy2vvMjp39
 HsHo5W2jDFFB5XOrVqxlrvDuQEESNqpJEKLnxPjErK7MHUCdwhSX3G0
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: smorag@akamai.com
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shahak Morag <smorag@akamai.com>

radeon_gem_va_ioctl() finds the bo_va with the BO reserved, but
radeon_vm_bo_set_addr() unreserves the BO before
radeon_gem_va_update_vm() runs. A concurrent GEM_CLOSE of the same
handle can then remove the bo_va with radeon_vm_bo_rmv(): a mapped
bo_va is put on vm->freed and freed by the next radeon_vm_clear_freed(),
which radeon_gem_va_update_vm() itself calls, and an unmapped one is
freed at once. radeon_gem_va_update_vm() keeps using the bo_va pointer
after that, which is a use-after-free.

Commit 6fb15dcbcf4f ("drm/radeon: check bo_va->bo is non-NULL before
using it") added a check of bo_va->bo after radeon_vm_clear_freed(),
which avoids the NULL pointer dereference but not the use of the freed
bo_va.

Pass the VM and the BO to radeon_gem_va_update_vm() instead of the
bo_va. The ioctl holds a reference to the GEM object, so the BO stays
alive. Look the bo_va up again once the BO is reserved and vm->mutex is
held; the bo_va list of the BO only changes under its reservation, so
the bo_va cannot be removed while it is used. If it is gone, there is
nothing to update.

Found with an AI-assisted code review (Claude Code).
Compile-tested only; not tested on hardware.

Fixes: 2f2624c23511 ("drm/radeon: update the VM after setting BO address v4")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
 drivers/gpu/drm/radeon/radeon_gem.c | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/radeon/radeon_gem.c b/drivers/gpu/drm/radeon/radeon_gem.c
index 8ce180e22d1d..a423e4b393b0 100644
--- a/drivers/gpu/drm/radeon/radeon_gem.c
+++ b/drivers/gpu/drm/radeon/radeon_gem.c
@@ -598,15 +598,22 @@ int radeon_gem_get_tiling_ioctl(struct drm_device *dev, void *data,
  * radeon_gem_va_update_vm -update the bo_va in its VM
  *
  * @rdev: radeon_device pointer
- * @bo_va: bo_va to update
+ * @vm: VM the bo_va belongs to
+ * @rbo: BO of the bo_va to update
  *
  * Update the bo_va directly after setting it's address. Errors are not
  * vital here, so they are not reported back to userspace.
+ *
+ * The BO is not reserved when this is called, so the bo_va can be removed
+ * and freed concurrently (e.g. by closing the GEM handle). Look it up again
+ * once the BO is reserved.
  */
 static void radeon_gem_va_update_vm(struct radeon_device *rdev,
-				    struct radeon_bo_va *bo_va)
+				    struct radeon_vm *vm,
+				    struct radeon_bo *rbo)
 {
 	struct radeon_bo_list *vm_bos, *entry;
+	struct radeon_bo_va *bo_va;
 	struct list_head list;
 	struct drm_exec exec;
 	unsigned domain;
@@ -614,7 +621,7 @@ static void radeon_gem_va_update_vm(struct radeon_device *rdev,
 
 	INIT_LIST_HEAD(&list);
 
-	vm_bos = radeon_vm_get_bos(rdev, bo_va->vm, &list);
+	vm_bos = radeon_vm_get_bos(rdev, vm, &list);
 	if (!vm_bos)
 		return;
 
@@ -628,7 +635,7 @@ static void radeon_gem_va_update_vm(struct radeon_device *rdev,
 				goto error_cleanup;
 		}
 
-		r = drm_exec_prepare_obj(&exec, &bo_va->bo->tbo.base, 1);
+		r = drm_exec_prepare_obj(&exec, &rbo->tbo.base, 1);
 		drm_exec_retry_on_contention(&exec);
 		if (unlikely(r))
 			goto error_cleanup;
@@ -642,16 +649,17 @@ static void radeon_gem_va_update_vm(struct radeon_device *rdev,
 			goto error_cleanup;
 	}
 
-	mutex_lock(&bo_va->vm->mutex);
-	r = radeon_vm_clear_freed(rdev, bo_va->vm);
+	mutex_lock(&vm->mutex);
+	r = radeon_vm_clear_freed(rdev, vm);
 	if (r)
 		goto error_unlock;
 
-	if (bo_va->it.start && bo_va->bo)
+	bo_va = radeon_vm_bo_find(vm, rbo);
+	if (bo_va && bo_va->it.start && bo_va->bo)
 		r = radeon_vm_bo_update(rdev, bo_va, bo_va->bo->tbo.resource);
 
 error_unlock:
-	mutex_unlock(&bo_va->vm->mutex);
+	mutex_unlock(&vm->mutex);
 
 error_cleanup:
 	drm_exec_fini(&exec);
@@ -757,7 +765,7 @@ int radeon_gem_va_ioctl(struct drm_device *dev, void *data,
 		break;
 	}
 	if (!r)
-		radeon_gem_va_update_vm(rdev, bo_va);
+		radeon_gem_va_update_vm(rdev, &fpriv->vm, rbo);
 	args->operation = RADEON_VA_RESULT_OK;
 	if (r) {
 		args->operation = RADEON_VA_RESULT_ERROR;

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-p-12-8e1c85521510

Best regards,
--  
Shahak Morag <smorag@akamai.com>


