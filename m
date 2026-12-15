Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4434E606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 18:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KnRDjHNf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB3511121A9;
	Tue, 15 Dec 2026 18:09:40 +0000 (UTC)
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com
 [209.85.128.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C17B611219C
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 18:09:28 +0000 (UTC)
Received: by mail-yw1-f172.google.com with SMTP id
 00721157ae682-8b0d126f631so10921077b3.2
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 10:09:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797358168; x=1797962968; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qGKZEgJJi2uLBzW3SQKlReGX5Pqmcg1Dk4g8XUbDdw4=;
 b=KnRDjHNf/qZEn/j18RRhhUNPWdVusrTWwMZi72okkeeKpGDUBhBYRFUuRU5lAB444Q
 /YeacLEYSPe3ADnieGAGeKwifzTb88t4G4D+lg5vxSCIM3CkR5o3rlEyG3bbIqxlZrh/
 Ii4rAkQox2ZQgJxpIgV72bHXWz4lr2C3DZOlDs3UIoBgWK1x0PILgYdz4DYGFEpZYDxe
 YI5/3Jgyle9SetiVnXlaJp199rRyCNtHIsGA765eOQfmnQ72YVvXmPVgETMyyvfMbyiM
 EupPQCWcr1Wkj7YVf9re1zADUkr/Z8OOP00htCLkCODjIvh6/Ec223NETR/432D37sBk
 g3Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797358168; x=1797962968;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qGKZEgJJi2uLBzW3SQKlReGX5Pqmcg1Dk4g8XUbDdw4=;
 b=WGKevaNyNXE+be2973DBTHSIcoP4lpdizq4HfTNUH6MSuJzt5mQMytKhNXlBhjWKz/
 n+WTXtpKCPNaCsTlqn744lO7/PJbEDw4XRDJLmjkzUlaa4xH9fAj+X+UJTKu9ISXIYeg
 4BLnql13K6Z6WPERw6pxstHwan1FDdjxdMkeOjnNDodeGqgUhunQop31yc2dt2azkgX4
 Fyi2gWBuiBcovqnl2cdjBYa6NhN8xtxUA2itsr+oyYVlSJ7UG9yI85sE2vOiUASu3iRp
 vFAKZEwDnnOyLqQDIBaNefdJt1oIz5G/6m7zIeqRj/LPhKNrBZ6eZKRpMXJ5uH0gUra+
 cM/g==
X-Gm-Message-State: AB4q+uG0x6JPEd3p0XznJGV30omlDdqRA/gvT/C/qbLbZyC7sydFnQct
 ksh9sCNQmb3GI9qWh/gfce5Hkv/DPpbMN/gNa0JaU2e8cUyqV0BBfzMV
X-Gm-Gg: AZFdTZcxBbsoGRoeeQvyBe3Fg5vT7l7ihREgEZnAaRDZLd18CK8wnLXKJ2htWlZM/m2
 xilsxj9K308H0BK6JxmHCXqcNETxIMhRJGYoErLsEVZju5ZfTisxuUZuklWdNqHLjgQRwxx6J+B
 YrqVyiho0XY62ahU9y+W/1wCPopAsWcgE4P1wVcIqxne7aFvqEFPg0h7iKqxArAB02Zv6NA3uRL
 KMryVrZ99hx5w4BkMOquv4qknYQD2dtiZYGiXyAjP784fFXauglcnL4EaQPcAX7iREyhvdsFnAM
 FyFa07z0Pm28kyFZV93lMInIjTKPPAA8rTQRkKnlyC6C1jZtirPbPpUQcWaKJBLNMwtzN4C3Gjm
 KA/dzJ/DwxO32y+5KpJAkqRSZ7sjUcA13+w2GJtfAWVNarMxn2xP1Ro/UQIMBVieAp7+0okwHgl
 7OfTDqdwO5aT+V2NKfoU5aW2PKBNSBM4nnugAS70LfI72ATQewALhdW3y3S2DG/+JnNpZAyau1R
 x/dB4cD+0ByNWKYQr1MXxfx7cajNWpNbNX7myS7e7pjFkUX++leXDgKKv8rglmVTHhXt7b8XSlu
 gzA5m/Jx8MXV3p5CA5HgdJE3kvv1Ps2ywvCPKusI7uxMczbGAIQIk6qvCtXatm/VNzRlJR2UcRd
 c3GJ6Z8izhRG9G9y40dl5LwpC8WFJVKrjzihebX6GBO4S0Nq+cyMhehf/O+wS6JJHdBqvqH2g0q
 TxtNw7sjq9
X-Received: by 2002:a05:690c:e1cf:10b0:8b7:a7d4:ab92 with SMTP id
 00721157ae682-8b7a7d4ad5bmr9286257b3.23.1797358167486; 
 Tue, 15 Dec 2026 10:09:27 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a8486adasm12389217b3.41.2026.12.15.10.09.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 10:09:26 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 13:09:23 -0500
Subject: [PATCH v6 4/5] drm/amdgpu: don't read VRAM for the devcoredump
 during a reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-amdgpu-devcoredump-fixes-v6-4-c26b64697cb3@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=17095; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=G0b2pdSefcZIfJSwTp3CHFRgkQ2cPnBb/sdicgtMH0g=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVmwI49ctZVIOTjLJt3Sbum7U0XEJN7mlr8PpbCkpHH
 U8XRN7r+MjCIMbFMFNMkSVuvSLLrLYdS31OS/+CmcPKBDJEWqSBAQhYGPhyE/NKjXSM9Ey1DfUM
 gQwdo3iInB6DRmZxcWlqkW5aQZFDXn5JYklmfl6xXn5Bal5BeoFeWmZaSUZGflFxKtAIvbzUElN
 XRzcjQwMTS0cLMycLR1MTZ2cnQyc3R0dnVycjS3MTA2dLRxNXS3MGLk4BmGtk3Rj+l3l+ERCeXb
 GDQ23iz1mSWYfed+qFh3ru/rh2G3v2qgvHIxn+126uVj2axpjpUakhVBAQnnD2R1qhyO1MtuCzP
 8rXbi3nAgA=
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

The coredump worker reads the IBs of the hung job from VRAM. Through the
CPU visible aperture that reads the BAR and writes the HDP invalidate
register, and through MM_INDEX/MM_DATA it programs registers, so a reset
must not run meanwhile. The worker is only queued once the recovery from
the hang is done, but another reset can still start while it runs.

Read all the IBs in VRAM with the reset domain locked for read. Use a
trylock and skip the reads if a reset is running, for the same reason
the reservations are only trylocked: amdgpu_pci_remove() flushes the
worker with the device lock held, and a PCI reset takes the device lock
while holding the reset domain lock for write. Reading a large IB
through MM_DATA is slow, so stop if a reset starts waiting for the lock
meanwhile.

Reclaim can wait for a reset, so nothing may be allocated with the lock
held. Find the IBs and allocate their buffers first, and copy those that
aren't in VRAM right away. Check that an IB can be read before
allocating its buffer, rather than allocating up to 192 buffers of
several MiB each for IBs a process may have pointed anywhere, and leave
out the IBs that would no longer fit in the dump.

Skip the IBs as well if a reset lost the VRAM holding them since the
hang. Each device in an XGMI hive can lose its VRAM in a reset
independently of the others, so record the VRAM lost counter of each
device in the hive in amdgpu_coredump(). An SR-IOV VF keeps its own
reset domain even in a hive, so skip IBs in the VRAM of a device whose
reset domain isn't the one locked.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 343 ++++++++++++++++++-----
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  10 +
 2 files changed, 286 insertions(+), 67 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 619c76048e18..565acb0e528f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -253,20 +253,202 @@ static bool amdgpu_devcoredump_can_read_vram(struct amdgpu_device *adev)
 	       !amdgpu_ras_is_err_state(adev, AMDGPU_RAS_BLOCK__ANY);
 }
 
+/*
+ * Each dword takes 11 bytes in the dump, so no more of the IBs than this fits
+ * in it.
+ */
+#define AMDGPU_DEVCOREDUMP_IBS_MAX_BYTES (AMDGPU_CORE_DUMP_SIZE_MAX / 11 * 4)
+
+/* An IB of the hung job, as read by amdgpu_devcoredump_print_ibs(). */
+struct amdgpu_devcoredump_ib {
+	u32			*content;
+	/* The BO holding the IB if it is in VRAM, read separately. */
+	struct amdgpu_bo	*vram_bo;
+	u64			offset;
+	bool			valid;
+};
+
+/*
+ * Trylock the reservation of the BO of an IB, unless it is the root PD's,
+ * which always valid BOs share. *@resv is what the caller has to unlock.
+ */
+static bool amdgpu_devcoredump_trylock_bo(struct amdgpu_bo *abo,
+					  struct dma_resv *root_resv,
+					  struct dma_resv **resv)
+{
+	*resv = NULL;
+	if (abo->tbo.base.resv == root_resv)
+		return true;
+
+	if (!dma_resv_trylock(abo->tbo.base.resv))
+		return false;
+
+	*resv = abo->tbo.base.resv;
+	return true;
+}
+
+static bool amdgpu_devcoredump_alloc_ib(struct amdgpu_devcoredump_ib *ib,
+					u64 size, u64 *budget)
+{
+	if (size > *budget)
+		return false;
+
+	/* amdgpu_device_mm_access() can fail without telling us. */
+	ib->content = kvzalloc(size, GFP_KERNEL);
+	if (!ib->content)
+		return false;
+
+	*budget -= size;
+	return true;
+}
+
+/*
+ * Tell whether a reset lost the VRAM of @bo_adev since the hang. The IBs can
+ * be in the VRAM of another device in the XGMI hive, which can lose its VRAM
+ * in a reset while this one keeps it.
+ */
+static bool
+amdgpu_devcoredump_vram_lost(struct amdgpu_coredump_info *coredump,
+			     struct amdgpu_device *bo_adev)
+{
+	if (bo_adev == coredump->adev)
+		return atomic_read(&bo_adev->vram_lost_counter) !=
+		       coredump->vram_lost_counter;
+
+	for (u32 i = 0; i < coredump->num_peers; i++) {
+		if (coredump->peers[i].adev == bo_adev)
+			return atomic_read(&bo_adev->vram_lost_counter) !=
+			       coredump->peers[i].vram_lost_counter;
+	}
+
+	/*
+	 * Not recorded when the hang was detected, because allocating the
+	 * peers failed. Assume the VRAM was lost.
+	 */
+	return true;
+}
+
+/* Read the IBs in VRAM into the buffers amdgpu_devcoredump_print_ibs() set up. */
+static void
+amdgpu_devcoredump_read_vram_ibs(struct amdgpu_coredump_info *coredump,
+				 struct amdgpu_devcoredump_ib *ibs,
+				 struct dma_resv *root_resv)
+{
+	struct amdgpu_reset_domain *reset_domain = coredump->adev->reset_domain;
+
+	/*
+	 * This worker is only queued once the recovery from the hang is done,
+	 * so this only fails if another reset has started since. Don't wait
+	 * for it, for the same reason the reservations are only trylocked.
+	 *
+	 * Nothing here may allocate memory, since reclaim can wait for a
+	 * reset through the MMU notifiers.
+	 */
+	if (!down_read_trylock(&reset_domain->sem))
+		return;
+
+	for (int i = 0; i < coredump->num_ibs; i++) {
+		struct amdgpu_devcoredump_ib *ib = &ibs[i];
+		u64 size = (u64)coredump->ibs[i].ib_size_dw * 4;
+		struct amdgpu_bo *abo = ib->vram_bo;
+		struct amdgpu_res_cursor cursor;
+		struct amdgpu_device *bo_adev;
+		struct dma_resv *resv;
+		bool aborted = false;
+		u32 off = 0;
+		int idx;
+
+		if (!abo)
+			continue;
+
+		bo_adev = amdgpu_ttm_adev(abo->tbo.bdev);
+
+		/*
+		 * The devices of an XGMI hive share the reset domain, except
+		 * SR-IOV VFs, whose resets the lock taken here doesn't cover.
+		 */
+		if (bo_adev->reset_domain != reset_domain)
+			continue;
+
+		/* The IB is gone if a reset lost the VRAM since the hang. */
+		if (!amdgpu_devcoredump_can_read_vram(bo_adev) ||
+		    amdgpu_devcoredump_vram_lost(coredump, bo_adev))
+			continue;
+
+		if (!amdgpu_devcoredump_trylock_bo(abo, root_resv, &resv))
+			continue;
+
+		/* The BO was unlocked since it was found in VRAM. */
+		if (!abo->tbo.resource ||
+		    abo->tbo.resource->mem_type != TTM_PL_VRAM)
+			goto unlock_bo;
+
+		/* The aperture path doesn't check for unplug itself. */
+		if (!drm_dev_enter(adev_to_drm(bo_adev), &idx))
+			goto unlock_bo;
+
+		/*
+		 * Nothing keeps the device awake once the recovery is done, and
+		 * VRAM is evicted before runtime suspend. The PM core disables
+		 * runtime PM during system suspend, when the device can be
+		 * powered down as well.
+		 */
+		if (pm_runtime_get_if_active(bo_adev->dev) <= 0)
+			goto exit;
+
+		amdgpu_res_first(abo->tbo.resource, ib->offset, size, &cursor);
+		while (cursor.remaining) {
+			/*
+			 * The MM_INDEX/MM_DATA fallback for CPU invisible VRAM
+			 * keeps interrupts disabled for the whole call, so read
+			 * 4 KiB at a time.
+			 */
+			u64 len = min_t(u64, cursor.size, SZ_4K);
+
+			/*
+			 * Reading a large IB through MM_DATA is slow. Don't
+			 * hold up a reset that is waiting for the lock.
+			 */
+			if (amdgpu_reset_pending(reset_domain)) {
+				aborted = true;
+				break;
+			}
+
+			amdgpu_devcoredump_read_vram(bo_adev, cursor.start,
+						     &ib->content[off], len);
+			off += len / 4;
+			amdgpu_res_next(&cursor, len);
+			cond_resched();
+		}
+		ib->valid = !aborted;
+
+		pm_runtime_put_autosuspend(bo_adev->dev);
+exit:
+		drm_dev_exit(idx);
+unlock_bo:
+		if (resv)
+			dma_resv_unlock(resv);
+		if (aborted)
+			break;
+	}
+
+	up_read(&reset_domain->sem);
+}
+
 static void
 amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			     struct amdgpu_coredump_info *coredump,
 			     bool sizing_pass)
 {
+	u64 budget = AMDGPU_DEVCOREDUMP_IBS_MAX_BYTES;
 	struct amdgpu_device *adev = coredump->adev;
+	struct amdgpu_devcoredump_ib *ibs;
 	struct amdgpu_bo_va_mapping *mapping;
 	struct dma_resv *root_resv;
 	struct amdgpu_bo *abo;
 	struct amdgpu_vm *vm;
-	u32 *ib_content;
 	u64 va_start, offset;
 	u8 *kptr;
-	u32 off;
 	int r;
 
 	/*
@@ -286,6 +468,11 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 		return;
 	}
 
+	/* Without the array, still print the headers. */
+	ibs = kvcalloc(coredump->num_ibs, sizeof(*ibs), GFP_KERNEL);
+	if (!ibs)
+		goto print;
+
 	/*
 	 * Only trylock the reservations. amdgpu_pci_remove() flushes this
 	 * worker with the device lock held, so waiting here for a reservation
@@ -295,29 +482,27 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 	 */
 	vm = amdgpu_vm_trylock_by_pasid(adev, coredump->pasid);
 	if (IS_ERR(vm))
-		return;
+		goto print;
 	root_resv = vm->root.bo->tbo.base.resv;
 
+	/*
+	 * Copy the IBs that aren't in VRAM, and allocate the buffers for those
+	 * that are, which are read afterwards with the reset domain locked.
+	 */
 	for (int i = 0; i < coredump->num_ibs; i++) {
+		struct amdgpu_devcoredump_ib *ib = &ibs[i];
 		u64 size = (u64)coredump->ibs[i].ib_size_dw * 4;
-		struct dma_resv *resv = NULL;
-		bool emit_content = false;
-
-		/* amdgpu_device_mm_access() can fail without telling us. */
-		ib_content = kvcalloc(coredump->ibs[i].ib_size_dw, 4,
-				      GFP_KERNEL);
-		if (!ib_content)
-			continue;
+		struct dma_resv *resv;
 
 		va_start = coredump->ibs[i].gpu_addr & AMDGPU_GMC_HOLE_MASK;
 		mapping = amdgpu_vm_bo_lookup_mapping(vm, va_start);
 		abo = amdgpu_devcoredump_mapping_bo(mapping);
 		if (!abo)
-			goto output_ib_content;
+			continue;
 
 		if (va_start + size >
 		    (mapping->last + 1) * AMDGPU_GPU_PAGE_SIZE)
-			goto output_ib_content;
+			continue;
 
 		offset = va_start - mapping->start * AMDGPU_GPU_PAGE_SIZE +
 			 mapping->offset;
@@ -327,14 +512,10 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 		 * aligned, which the VRAM access helpers refuse to read.
 		 */
 		if (!IS_ALIGNED(offset, 4))
-			goto output_ib_content;
+			continue;
 
-		/* Always valid BOs share the root PD's reservation. */
-		if (abo->tbo.base.resv != root_resv) {
-			if (!dma_resv_trylock(abo->tbo.base.resv))
-				goto output_ib_content;
-			resv = abo->tbo.base.resv;
-		}
+		if (!amdgpu_devcoredump_trylock_bo(abo, root_resv, &resv))
+			continue;
 
 		if (!abo->tbo.resource)
 			goto unlock_bo;
@@ -347,48 +528,21 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			 */
 			struct amdgpu_device *bo_adev =
 				amdgpu_ttm_adev(abo->tbo.bdev);
-			struct amdgpu_res_cursor cursor;
-			int idx, pm;
-
-			if (!amdgpu_devcoredump_can_read_vram(bo_adev))
-				break;
-
-			/* The aperture path doesn't check for unplug itself. */
-			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx))
-				break;
 
 			/*
-			 * Nothing keeps the device awake once the recovery is
-			 * done, and VRAM is evicted before runtime suspend.
-			 * The PM core disables runtime PM during system suspend,
-			 * when the device can be powered down as well.
+			 * Don't allocate a buffer for an IB that can't be
+			 * read. This is checked again with the reset domain
+			 * locked.
 			 */
-			pm = pm_runtime_get_if_active(bo_adev->dev);
-			if (pm <= 0) {
-				drm_dev_exit(idx);
+			if (!amdgpu_devcoredump_can_read_vram(bo_adev) ||
+			    amdgpu_devcoredump_vram_lost(coredump, bo_adev) ||
+			    bo_adev->reset_domain != adev->reset_domain)
 				break;
-			}
 
-			off = 0;
-			amdgpu_res_first(abo->tbo.resource, offset, size,
-					 &cursor);
-			while (cursor.remaining) {
-				/*
-				 * The MM_INDEX/MM_DATA fallback for CPU invisible
-				 * VRAM keeps interrupts disabled for the whole
-				 * call, so read 4 KiB at a time.
-				 */
-				u64 len = min_t(u64, cursor.size, SZ_4K);
-
-				amdgpu_devcoredump_read_vram(bo_adev, cursor.start,
-							     &ib_content[off], len);
-				off += len / 4;
-				amdgpu_res_next(&cursor, len);
-				cond_resched();
-			}
-			pm_runtime_put_autosuspend(bo_adev->dev);
-			drm_dev_exit(idx);
-			emit_content = true;
+			if (!amdgpu_devcoredump_alloc_ib(ib, size, &budget))
+				break;
+			ib->vram_bo = abo;
+			ib->offset = offset;
 			break;
 		}
 		case TTM_PL_SYSTEM:
@@ -402,6 +556,9 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			unsigned long first = offset >> PAGE_SHIFT;
 			bool is_iomem;
 
+			if (!amdgpu_devcoredump_alloc_ib(ib, size, &budget))
+				break;
+
 			/*
 			 * Map only the pages backing the IB, into a local map
 			 * object so a kernel mapping held in abo->kmap is left
@@ -413,10 +570,10 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 				break;
 
 			kptr = ttm_kmap_obj_virtual(&map, &is_iomem);
-			memcpy(ib_content, kptr + offset_in_page(offset), size);
+			memcpy(ib->content, kptr + offset_in_page(offset), size);
 
 			ttm_bo_kunmap(&map);
-			emit_content = true;
+			ib->valid = true;
 			break;
 		}
 		default:
@@ -430,17 +587,27 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 unlock_bo:
 		if (resv)
 			dma_resv_unlock(resv);
-output_ib_content:
-		drm_printf(p, "\nIB #%d 0x%llx %d dw\n", i,
-			   coredump->ibs[i].gpu_addr, coredump->ibs[i].ib_size_dw);
-		if (emit_content) {
-			for (int j = 0; j < coredump->ibs[i].ib_size_dw; j++)
-				drm_printf(p, "0x%08x\n", ib_content[j]);
-		}
-		kvfree(ib_content);
 	}
 
+	amdgpu_devcoredump_read_vram_ibs(coredump, ibs, root_resv);
 	dma_resv_unlock(root_resv);
+
+print:
+	for (int i = 0; i < coredump->num_ibs; i++) {
+		drm_printf(p, "\nIB #%d 0x%llx %d dw\n", i,
+			   coredump->ibs[i].gpu_addr, coredump->ibs[i].ib_size_dw);
+		if (ibs && ibs[i].valid) {
+			for (int j = 0; j < coredump->ibs[i].ib_size_dw; j++)
+				drm_printf(p, "0x%08x\n", ibs[i].content[j]);
+		}
+	}
+
+	if (!ibs)
+		return;
+
+	for (int i = 0; i < coredump->num_ibs; i++)
+		kvfree(ibs[i].content);
+	kvfree(ibs);
 }
 
 static ssize_t
@@ -618,6 +785,7 @@ static void amdgpu_devcoredump_free(void *data)
 	for (i = 0; i < coredump->num_rings; i++)
 		kvfree(coredump->rings[i].ring_dw);
 	kvfree(coredump->rings);
+	kvfree(coredump->peers);
 	kvfree(data);
 }
 
@@ -655,6 +823,46 @@ static void amdgpu_devcoredump_deferred_work(struct work_struct *work)
 		      amdgpu_devcoredump_read, amdgpu_devcoredump_free);
 }
 
+/*
+ * Record the VRAM lost counters, so that the worker can tell whether a reset
+ * lost the VRAM holding an IB since the hang.
+ */
+static void amdgpu_coredump_save_vram_lost(struct amdgpu_device *adev,
+					   struct amdgpu_coredump_info *coredump)
+{
+	struct amdgpu_hive_info *hive = adev->hive;
+	struct amdgpu_device *tmp_adev;
+	u32 i = 0;
+
+	coredump->vram_lost_counter = atomic_read(&adev->vram_lost_counter);
+
+	if (!hive || adev->gmc.xgmi.num_physical_nodes <= 1)
+		return;
+
+	/*
+	 * The callers hold the hive lock, which keeps the device list stable.
+	 * Count it rather than trust number_devices, which a device being
+	 * removed only decrements after leaving the list.
+	 */
+	lockdep_assert_held(&hive->hive_lock);
+
+	coredump->peers = kvcalloc(list_count_nodes(&hive->device_list),
+				   sizeof(*coredump->peers), GFP_NOWAIT);
+	if (!coredump->peers)
+		return;
+
+	list_for_each_entry(tmp_adev, &hive->device_list, gmc.xgmi.head) {
+		if (tmp_adev == adev)
+			continue;
+
+		coredump->peers[i].adev = tmp_adev;
+		coredump->peers[i].vram_lost_counter =
+			atomic_read(&tmp_adev->vram_lost_counter);
+		i++;
+	}
+	coredump->num_peers = i;
+}
+
 void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 		     bool vram_lost, struct amdgpu_job *job)
 {
@@ -690,6 +898,7 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 
 	coredump->skip_vram_check = skip_vram_check;
 	coredump->reset_vram_lost = vram_lost;
+	amdgpu_coredump_save_vram_lost(adev, coredump);
 
 	if (job && job->pasid) {
 		struct amdgpu_task_info *ti;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
index 500bc0782488..43614e01497c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
@@ -43,6 +43,11 @@ struct amdgpu_coredump_ib_info {
 	u32				ib_size_dw;
 };
 
+struct amdgpu_coredump_peer {
+	struct amdgpu_device		*adev;
+	int				vram_lost_counter;
+};
+
 struct amdgpu_coredump_info {
 	struct amdgpu_device            *adev;
 	struct amdgpu_task_info         reset_task_info;
@@ -50,8 +55,13 @@ struct amdgpu_coredump_info {
 
 	bool                            skip_vram_check;
 	bool                            reset_vram_lost;
+	int				vram_lost_counter;
 	struct amdgpu_ring              *ring;
 
+	/* The other devices of the XGMI hive when the hang was detected. */
+	struct amdgpu_coredump_peer	*peers;
+	u32				num_peers;
+
 	struct amdgpu_coredump_ring	*rings;
 	u32				num_rings;
 

-- 
2.56.1

