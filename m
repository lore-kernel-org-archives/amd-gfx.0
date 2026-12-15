Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E32FE606A334
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 18:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RwobYgJp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F7171121A5;
	Tue, 15 Dec 2026 18:09:40 +0000 (UTC)
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com
 [209.85.128.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8B5B11218F
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 18:09:28 +0000 (UTC)
Received: by mail-yw1-f176.google.com with SMTP id
 00721157ae682-8b724a664ebso11982437b3.2
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 10:09:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797358168; x=1797962968; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Op08AFaz2dZexn/qWP6pXt79QXTZBCTlCgpKcaf519Q=;
 b=RwobYgJpUDOOjkXViNfjCdjKUxTT/mvSNPXAfELlflQ8C5jWVf9eMX5CeTQBnCC6Ce
 nk8kfMWcdEMl+0YOBSahdgjBX2PMsMTKJjs1bdAoMFmz06ssRNimeAKGjNPMO8Mv5lbY
 0ZKqwgD1n7Zs7K+F0dJxImhm4b4yIQtIDRMAuD33zqzTDBmsv4ctiHJ2jSJb0t/GtjKZ
 AWtVGF2Rv22JCI+O79jwRZ4QyVtDk5IQR3VOA1/I7iEW5sJePaWm1Rb/3/nagLbpUhnp
 b8gZ5WKKogznLWqGogwb380RpUx1ErInGlgF0qZ4W9X/ZST2J/6jfakLRCxttBEMZS4E
 vKQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797358168; x=1797962968;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Op08AFaz2dZexn/qWP6pXt79QXTZBCTlCgpKcaf519Q=;
 b=OdRuxdskTH4kGiIB5YsIbFnsB+2C5yRsP1/uPk9gWChjc+5POFO2OEOmSUHiTk/bfJ
 H/AKiLTS9alMoMLyS3yzJ9jArcALHogza1dnUQtKaTBY+fBQ+LBspMh0uTl2WwgRbe6e
 mnt05znDtVK27wgHrEu5LB0FfqaQzS2gjV/dNPE5WW5tjHJwGrCsfkg9xZzUHXEgnykX
 8Wy4rc7fpArxREQ5tcbtj2TL0+jNiK/kYEz8YUPd+hbJ270VN5N1p/rVduuwKEhSqyoC
 nNf0BuuqNrVfmi050aEE9teSTN1Y7bMB4DX1LNdIms1ttSW6y4vDslxddXXiXYlhh2xq
 mv2A==
X-Gm-Message-State: AB4q+uEQp47ZHYR3A9trYDC3BlwuNMjcIjAX3sJSxQALRbsvDuxy+WzJ
 rY/+BeswGMB0KYTNHch9XBlCmJ+xKVhEL4ogav7grLVtewro30T1mObt
X-Gm-Gg: AZFdTZcoUswJ3OBtlWakDgJUXk4ijDvb/OMzhDRFZpWtjWiiDEeO/lNvuJlC1//3NDO
 qpW6lLAxY2SAV40F8/Y6o0ftM8AWPhmREjfwuXQglF8CDrWE1p3NwLlhJlBsP/aYnUpRIgGClYn
 pahR3SSqTSTo55F2HEuTh9BCHW2geAvSaf2VC+OU4y3BnDq8LTdguEJ8SxCTChBdy/3fjrjY0Up
 fM4Mi8eVYfSS7uF+yv7HqUQt3iuWRUJRDPG4Wbg2ZaoR9BGRoZCzdP5dfoWBtRHtDVFdLud/PuQ
 KXaZZ/2SIh5WOjNjeU8bH6xMSzpR8j9PxfS4GK+swjW9ELnR9zFdp9MHHGC225/p38S+yyYFDje
 6ZbM4u3fyWDXs9h7ejk7YIIgdfWq21P9Hi4WE3T7k4qnGvWow5MAAEOiohxmWSXWBmNi1u7xhcU
 VD40FduNPSBeBCW3v6sVNgJbK8pAxF42BAbIRaNgPq8pIIzgqOZxNdJ37FB4vKc/iKqg3eBSkG2
 3s9VUuRzT81uKTwkclr+jJ1kWrWwoUXOjnildo3F57qLJkJ9BHoF5n/YGb53HinA9YXeznNo0lP
 mIJwOIC+fXj8B2xsdIHnWPbRzOC+ZgohLhkcaOm594+MBiMnUwwJzFaO0wkumEQzmBJgAko2tAJ
 QUiYgQOfhU/21taZNkddDVw43IYPogw7kI4Cl//CUKe7A0fsTRHmPemyZEAhmiL0=
X-Received: by 2002:a05:690c:c14b:b0:8b1:55ea:c6cf with SMTP id
 00721157ae682-8b7a5530139mr9622907b3.52.1797358166052; 
 Tue, 15 Dec 2026 10:09:26 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a8431065sm12292037b3.8.2026.12.15.10.09.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 10:09:25 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 13:09:22 -0500
Subject: [PATCH v6 3/5] drm/amdgpu: don't wait for reservations in the
 devcoredump worker
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-amdgpu-devcoredump-fixes-v6-3-c26b64697cb3@gmail.com>
References: <20261215-amdgpu-devcoredump-fixes-v6-0-c26b64697cb3@gmail.com>
In-Reply-To: <20261215-amdgpu-devcoredump-fixes-v6-0-c26b64697cb3@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=7775; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=OElcA56LH7zBXUg5DaT+iOgQk5uACLaH9mD9azRDwyQ=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVmwLcf7XtsrIq2lL9f5X5k+2BrYLrxayeWG55u1/1Z
 V943NO0jo8sDGJcDDPFFFni1iuyzGrbsdTntPQvmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 EMjQMYqHyOkxaGQWF5emFummFRQ55OWXJJZk5ucV6+UXpOYVpBfopWWmlWRk5BcVpwKN0MtLLTF
 1dXQzMjQwsXS0MHOycDQ1cXZ2MnRyc3R0dnUysjQ3MXC2dDRxtTRn4OIUgLlGp4/hf/D176+ePt
 szVWd2b76Qc6eo56of6w6YGWycf/hYtVS7tTAjw8x8N46IuEnnksx21aZcKw5/1Cl87PCdu2GfH
 v4Iv7kjjgcA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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

The coredump worker reserves the VM root PD and the BOs of the IBs of the
hung job with drm_exec, which waits for the reservations to be released.
amdgpu_pci_remove() runs with the device lock held, and flushes the
worker in amdgpu_coredump_fini(). If the holder of one of those
reservations waits for a reset, and the reset takes the device lock, as
a PCI reset does in pci_reset_function(), none of them can make
progress. amdgpu_userq_vm_validate_and_restore_queue() for one holds the
root PD while it takes the reset domain lock for read in
amdgpu_userq_map_helper().

Only trylock the reservations, and leave out the contents of an IB whose
BO is busy. Trylock the root PD for the whole dump, which keeps the
mappings and the BOs behind them alive, through a new
amdgpu_vm_trylock_by_pasid(), and then the BO of each IB while it is
read, unless it shares the root PD's reservation. Locking the IB BOs
one at a time also avoids taking the same reservation twice for IBs in
the same BO.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Reported-by: Christian König <christian.koenig@amd.com>
Closes: https://lore.kernel.org/r/a38323a3-dfcd-4e12-b482-a777bc325cd2@amd.com
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 56 +++++++++++-------------
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c           | 36 +++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h           |  2 +
 3 files changed, 64 insertions(+), 30 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index d768513f9bc9..619c76048e18 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -26,7 +26,6 @@
 #include <linux/pm_runtime.h>
 #include <linux/utsname.h>
 #include <drm/drm_drv.h>
-#include <drm/drm_exec.h>
 #include <drm/ttm/ttm_tt.h>
 #include "amdgpu_dev_coredump.h"
 #include "atom.h"
@@ -261,8 +260,8 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 {
 	struct amdgpu_device *adev = coredump->adev;
 	struct amdgpu_bo_va_mapping *mapping;
+	struct dma_resv *root_resv;
 	struct amdgpu_bo *abo;
-	struct drm_exec exec;
 	struct amdgpu_vm *vm;
 	u32 *ib_content;
 	u64 va_start, offset;
@@ -288,35 +287,20 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 	}
 
 	/*
-	 * Lock the VM root PD and every IB BO together in a single drm_exec
-	 * ticket. Reserving the IB BOs one by one while the root PD is held
-	 * would be a recursive reservation_ww_class_mutex acquire without a
-	 * ww_acquire_ctx, which trips lockdep and self-deadlocks for IB BOs
-	 * that share their dma_resv with the root PD (always-valid BOs).
+	 * Only trylock the reservations. amdgpu_pci_remove() flushes this
+	 * worker with the device lock held, so waiting here for a reservation
+	 * whose holder waits for a reset, which can need the device lock,
+	 * deadlocks. Holding the root PD keeps the mappings, and the BOs
+	 * behind them, from going away.
 	 */
-	drm_exec_init(&exec, DRM_EXEC_IGNORE_DUPLICATES, 1 + coredump->num_ibs);
-	drm_exec_until_all_locked(&exec) {
-		vm = amdgpu_vm_lock_by_pasid(adev, coredump->pasid, &exec);
-		if (!vm)
-			goto unlock;
-
-		for (int i = 0; i < coredump->num_ibs; i++) {
-			u64 addr = coredump->ibs[i].gpu_addr & AMDGPU_GMC_HOLE_MASK;
-
-			mapping = amdgpu_vm_bo_lookup_mapping(vm, addr);
-			abo = amdgpu_devcoredump_mapping_bo(mapping);
-			if (!abo)
-				continue;
-
-			r = drm_exec_lock_obj(&exec, &abo->tbo.base);
-			drm_exec_retry_on_contention(&exec);
-			if (r)
-				goto unlock;
-		}
-	}
+	vm = amdgpu_vm_trylock_by_pasid(adev, coredump->pasid);
+	if (IS_ERR(vm))
+		return;
+	root_resv = vm->root.bo->tbo.base.resv;
 
 	for (int i = 0; i < coredump->num_ibs; i++) {
 		u64 size = (u64)coredump->ibs[i].ib_size_dw * 4;
+		struct dma_resv *resv = NULL;
 		bool emit_content = false;
 
 		/* amdgpu_device_mm_access() can fail without telling us. */
@@ -328,7 +312,7 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 		va_start = coredump->ibs[i].gpu_addr & AMDGPU_GMC_HOLE_MASK;
 		mapping = amdgpu_vm_bo_lookup_mapping(vm, va_start);
 		abo = amdgpu_devcoredump_mapping_bo(mapping);
-		if (!abo || !abo->tbo.resource)
+		if (!abo)
 			goto output_ib_content;
 
 		if (va_start + size >
@@ -345,6 +329,16 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 		if (!IS_ALIGNED(offset, 4))
 			goto output_ib_content;
 
+		/* Always valid BOs share the root PD's reservation. */
+		if (abo->tbo.base.resv != root_resv) {
+			if (!dma_resv_trylock(abo->tbo.base.resv))
+				goto output_ib_content;
+			resv = abo->tbo.base.resv;
+		}
+
+		if (!abo->tbo.resource)
+			goto unlock_bo;
+
 		switch (abo->tbo.resource->mem_type) {
 		case TTM_PL_VRAM: {
 			/*
@@ -433,6 +427,9 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			break;
 		}
 
+unlock_bo:
+		if (resv)
+			dma_resv_unlock(resv);
 output_ib_content:
 		drm_printf(p, "\nIB #%d 0x%llx %d dw\n", i,
 			   coredump->ibs[i].gpu_addr, coredump->ibs[i].ib_size_dw);
@@ -443,8 +440,7 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 		kvfree(ib_content);
 	}
 
-unlock:
-	drm_exec_fini(&exec);
+	dma_resv_unlock(root_resv);
 }
 
 static ssize_t
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index a627a3092990..41cdbaeb1943 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -3106,6 +3106,42 @@ struct amdgpu_vm *amdgpu_vm_lock_by_pasid(struct amdgpu_device *adev,
 	return vm;
 }
 
+/**
+ * amdgpu_vm_trylock_by_pasid - look up a VM by PASID and trylock its root PD
+ * @adev: amdgpu device pointer
+ * @pasid: PASID of the VM
+ *
+ * Like amdgpu_vm_lock_by_pasid(), but never sleeps, for callers that must not
+ * wait for a reservation, such as the devcoredump worker, which is flushed
+ * with the device lock held at teardown. The root PD is trylocked under the
+ * PASID lock, and holding its reservation keeps the VM alive without a
+ * reference: amdgpu_driver_postclose_kms() clears the PASID's owner before
+ * amdgpu_vm_fini() reserves the root PD to free it. On success the caller
+ * must unlock vm->root.bo with dma_resv_unlock().
+ *
+ * Return: the VM on success, ERR_PTR(-ESRCH) if the PASID has no VM, or
+ * ERR_PTR(-EBUSY) if the root PD is contended.
+ */
+struct amdgpu_vm *amdgpu_vm_trylock_by_pasid(struct amdgpu_device *adev,
+					     u32 pasid)
+{
+	struct amdgpu_vm *vm = ERR_PTR(-ESRCH);
+	struct amdgpu_fpriv *fpriv;
+	unsigned long irqflags;
+
+	amdgpu_pasid_lock(&irqflags);
+	fpriv = amdgpu_pasid_get_fpriv_locked(pasid);
+	if (fpriv && fpriv->vm.root.bo) {
+		if (dma_resv_trylock(fpriv->vm.root.bo->tbo.base.resv))
+			vm = &fpriv->vm;
+		else
+			vm = ERR_PTR(-EBUSY);
+	}
+	amdgpu_pasid_unlock(irqflags);
+
+	return vm;
+}
+
 /**
  * amdgpu_vm_handle_fault - graceful handling of VM faults.
  * @adev: amdgpu device pointer
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
index f6285a9d9e98..10fd477f7765 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
@@ -529,6 +529,8 @@ bool amdgpu_vm_handle_fault(struct amdgpu_device *adev, u32 pasid,
 
 struct amdgpu_vm *amdgpu_vm_lock_by_pasid(struct amdgpu_device *adev,
 					  u32 pasid, struct drm_exec *exec);
+struct amdgpu_vm *amdgpu_vm_trylock_by_pasid(struct amdgpu_device *adev,
+					     u32 pasid);
 
 void amdgpu_vm_set_task_info(struct amdgpu_vm *vm);
 

-- 
2.56.1

