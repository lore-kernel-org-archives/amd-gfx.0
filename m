Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE1B60A261A
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 20:17:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UuUfPl/J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BDA8112BEE;
	Wed, 16 Dec 2026 20:17:33 +0000 (UTC)
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com
 [209.85.128.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC627112BF4
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 20:17:26 +0000 (UTC)
Received: by mail-yw1-f176.google.com with SMTP id
 00721157ae682-8b4e2fcc300so25815947b3.2
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 12:17:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797452246; x=1798057046; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=p7ESV1fhKVzp3Jj7IeYibt4mcA19I768OSnHOViimyk=;
 b=UuUfPl/Jf+8bK1JrsDJGeie/RraQw+vnb4/1JXPnKAMpNJ9poTQ/LF7Uxqa2zJeGvG
 B651vJ37IaniU3RV/i8FmPp+dzS87zfjGUDf3iE9zvDWIkqNSV+Wa9lZpPkOuFSI6nZa
 u5QXeN9bYZ+i4a5sbNnQ1P5ZriwoNhFBpfIkEzoEv//ONhp1V0n70FYU+DSq51FYOxaU
 ebyxnJgNkmECsQyk+sdDcSl4HuUiH/kzEcT43NgUbOhn3xwbN8wPn98rx+vXDAHQWDTc
 N5lpJPxT3Z70yXda82ZWmFu17beIqIWYbRjShXTBYHxz2PI9p5aGSpQ+zhqr+BRnuVaf
 4M9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797452246; x=1798057046;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=p7ESV1fhKVzp3Jj7IeYibt4mcA19I768OSnHOViimyk=;
 b=ZE2fZY2ehgp51KBCQF8W8dnwSxGlxLWZwTXkouA1CxS4hwJ+pBMdz6pjZ3P30aOsUm
 hZZmhvmm+Z3MvcKdNQNyv3R7xs5pSoSUhxFL/qpTmBa83EnMyqVXEAGb7pe1yxqLqAir
 2RgIfE5Aj1ywgNZZuGQ6WwTyQXQ0i9RsM3hiCORdMBEzt2uBGALaW3huwqy8hFMjOKHI
 r25rWE8Z5KNOvzv4fl9mJDszsQIkcSwYwfaEZcKNxk+8DEFBAX80RM0FETJBLBEUrywE
 pC7jlM188rBOUHFlMytgW3GMxOF8lXKPm1uoxEyJJ07UNGkIBkfNhVIeYz6DU0cCERih
 VKUA==
X-Gm-Message-State: AB4q+uFkhzK3ZOwTCXCDU5pQ/uH9/MQf2XT+6ZNJigewuyHxgiw09YWJ
 tVIYTq0yok154MLi0yXqsvSuYopoM5CNm6RMlCu0oxA/OaRBrv5xqYvc
X-Gm-Gg: AZFdTZdwhPeQMrIqTOGdO1l640M9KbRhxTrWwxrnEh54nlvLQgT4hnYUywgihONbJ8v
 Z+ujb4MKp9aQ8Y0HjX8cihq6GaV9wx3J94FUZw5KNVLLaBg5a71kKrG2roRXX4Q1Y4+p/WAfJ89
 lbHd28mS1HdJj4swjBWq67KnuW6T3FM9xTJT43sSZyGka9KsdrXTx6OlTB3RFFPn6RJWzLYICvD
 ysMY7cdWGh9a3F8ItArPqnU9HBF7Eww3j7dR2BxQTY/JpCyiUvL53FKCBKdiwPSjvAQyFMLNxcJ
 9QhHRcoaad74JhXYgB7u0KVOj9G/9Y/VfJwi8xUJNLXEpIa55BaD6f0QtpWCKLJIijEMdGDn8pB
 HdxbUClRaPnXrZcPgLkClHx7QjnZhMf54McsoQmWEMlpMpYZpQbhtm1TlfGIymFC/nloAZ+sVPc
 qcDxRWe+oroEN63gzUm7zBbAZ+NuIe+cMwRSoXWjRbWaKZ2AIuBQvEg19smWetKhWLZ6/uE2P4w
 Hg7xJ+LgttGBZazALC1bMnLC5isjRilu0kgsmwhS8Ch3md1LhJJu5DQJL+VuIIfPTIOSNhqk/q6
 HGPJZNeCehEu3VsHxYERdXiSaOU1+pcIsJbWpSlScZqo87txfYYpRhvJ1ILUBK2S+hRX1uegYsC
 PujCkIWZtf4IJi6BQQWqtzmpzCcswWs4znNCLUeoU8DdS3vbip1YqUpOnCTKJBw8=
X-Received: by 2002:a05:690c:3181:b0:8b4:d2c9:6e31 with SMTP id
 00721157ae682-8b7bf2cf470mr11202647b3.109.1797452245467; 
 Wed, 16 Dec 2026 12:17:25 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a84834e8sm29199457b3.40.2026.12.16.12.17.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:17:24 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Wed, 16 Dec 2026 15:17:24 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 16 Dec 2026 15:17:14 -0500
Subject: [PATCH v7 7/8] drm/amdgpu: don't read VRAM for the devcoredump
 during a reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-amdgpu-devcoredump-fixes-v7-7-e74b556769ce@gmail.com>
References: <20261216-amdgpu-devcoredump-fixes-v7-0-e74b556769ce@gmail.com>
In-Reply-To: <20261216-amdgpu-devcoredump-fixes-v7-0-e74b556769ce@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Jesse Zhang <Jesse.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=17431; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=+zAVzoxPvCMXJeZVm2GDBjcBFVcOiWrr8kOuzxf+gZk=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKVPh5htnNk3JD1WnDJHenq8sUG+isP3E1N41ilOunf3
 ZqbkrZFHRNZGMS4GCzFFFni1iuyzGrbsdTntPQvmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 EMjQMWLg4hSAqZ62iuE3m+pNs1vbkttWPuLrq5iWt4QvZvF0lZ8PLvPOCPB2j74ew8iw8p6b48f
 VG3ZXvF51O3e56EmruadWMc088+bxzv9FVgmdfAA=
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,RCVD_ILLEGAL_IP,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The coredump worker reads the IBs of the hung job from VRAM. Through the
CPU visible aperture that reads the BAR and writes the HDP invalidate
register, and through MM_INDEX/MM_DATA it programs registers, so a reset
must not run meanwhile. The worker is only queued once the recovery from
the hang is done, but another reset can still start while it runs.

Read all the IBs in VRAM with the reset domain locked for read. The lock
has to be taken after the reservations of the VM and the IB BOs, the
order amdgpu_userq_vm_validate_and_restore_queue() uses. A reset can
need those reservations, so trylock it and skip the reads if a reset is
running. Reading a large IB through MM_DATA is slow, so stop if a reset
starts waiting for the lock meanwhile.

Reclaim can wait for a reset, so nothing may be allocated with the lock
held. Find the IBs and allocate their buffers first, and copy those that
aren't in VRAM right away. Check that an IB can be read before
allocating its buffer, rather than allocating up to 192 buffers of
several MiB each for IBs a process may have pointed anywhere, and leave
out the IBs that would no longer fit in the dump. Free the buffer of an
IB whose kmap fails, and give its size back. Formatting the IBs
afterwards can take millions of lines, so let other tasks run every few
thousand.

Skip the IBs as well if a reset lost the VRAM holding them since the
hang. Each device in an XGMI hive can lose its VRAM in a reset
independently of the others, so record the VRAM lost counter of each
device in the hive in amdgpu_coredump(). An SR-IOV VF keeps its own
reset domain even in a hive, so skip IBs in the VRAM of a device whose
reset domain isn't the one locked.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 356 +++++++++++++++++------
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  10 +
 2 files changed, 274 insertions(+), 92 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 70d07b9e09ed..c39923504137 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -269,20 +269,192 @@ static bool amdgpu_devcoredump_vram_blocked(struct amdgpu_device *adev)
 	return READ_ONCE(adev->in_suspend) || adev->coredump_hw_fini;
 }
 
+/* Each dword takes 11 bytes ("0x%08x\n") in the dump. */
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
+static void amdgpu_devcoredump_free_ib(struct amdgpu_devcoredump_ib *ib,
+				       u64 size, u64 *budget)
+{
+	kvfree(ib->content);
+	ib->content = NULL;
+	*budget += size;
+}
+
+/* Each device of an XGMI hive can lose its VRAM in a reset independently. */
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
+	/* Allocating the peers failed when the hang was detected. */
+	return true;
+}
+
+/* The BOs are still reserved, so they are still in VRAM. */
+static void
+amdgpu_devcoredump_read_vram_ibs(struct amdgpu_coredump_info *coredump,
+				 struct amdgpu_devcoredump_ib *ibs)
+{
+	struct amdgpu_reset_domain *reset_domain = coredump->adev->reset_domain;
+
+	/*
+	 * Don't wait for a reset with the reservations held, which it can need.
+	 * Nothing may allocate memory under this lock: reclaim can wait for a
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
+		bool aborted = false;
+		u32 off = 0;
+		int idx, pm;
+
+		if (!abo)
+			continue;
+
+		bo_adev = amdgpu_ttm_adev(abo->tbo.bdev);
+
+		if (!amdgpu_devcoredump_can_read_vram(bo_adev) ||
+		    amdgpu_devcoredump_vram_lost(coredump, bo_adev))
+			continue;
+
+		/* The aperture path doesn't check for unplug itself. */
+		if (!drm_dev_enter(adev_to_drm(bo_adev), &idx))
+			continue;
+
+		/*
+		 * A failed resume sets no_hw_access without unplugging the
+		 * device.
+		 */
+		if (bo_adev->no_hw_access)
+			goto exit;
+
+		/*
+		 * Without CONFIG_PM this always returns -EINVAL. With it,
+		 * -EINVAL means system suspend has disabled runtime PM.
+		 */
+		pm = pm_runtime_get_if_active(bo_adev->dev);
+		if (!pm || (pm < 0 && IS_ENABLED(CONFIG_PM)))
+			goto exit;
+
+		/*
+		 * The PM reference doesn't cover system suspend, which disables
+		 * runtime PM only after the IPs are suspended.
+		 * amdgpu_coredump_suspend() waits for the reads instead.
+		 */
+		mutex_lock(&bo_adev->coredump_vram_lock);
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
+			 * Reading through MM_DATA is slow; don't hold up a
+			 * reset or a suspend.
+			 */
+			if (amdgpu_reset_pending(reset_domain) ||
+			    amdgpu_devcoredump_vram_blocked(bo_adev)) {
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
+		mutex_unlock(&bo_adev->coredump_vram_lock);
+		ib->valid = !aborted;
+
+		if (pm > 0)
+			pm_runtime_put_autosuspend(bo_adev->dev);
+exit:
+		drm_dev_exit(idx);
+		if (aborted)
+			break;
+	}
+
+	up_read(&reset_domain->sem);
+}
+
+/* On the sizing pass, print placeholders the size of the contents. */
+static void amdgpu_devcoredump_print_ib(struct drm_printer *p, int i,
+					const struct amdgpu_coredump_ib_info *info,
+					const u32 *content, bool sizing_pass)
+{
+	drm_printf(p, "\nIB #%d 0x%llx %d dw\n", i, info->gpu_addr,
+		   info->ib_size_dw);
+
+	if (!content && !sizing_pass)
+		return;
+
+	for (u32 j = 0; j < info->ib_size_dw; j++) {
+		drm_printf(p, "0x%08x\n", sizing_pass ? 0xffffffff : content[j]);
+
+		/* An IB can take millions of lines. */
+		if (!((j + 1) % SZ_4K))
+			cond_resched();
+	}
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
 	struct amdgpu_bo *abo;
 	struct drm_exec exec;
 	struct amdgpu_vm *vm;
-	u32 *ib_content;
 	u64 va_start, offset;
 	u8 *kptr;
-	u32 off;
 	int r;
 
 	/*
@@ -291,17 +463,17 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 	 * Just emit the per-IB headers (the content is not written anywhere).
 	 */
 	if (sizing_pass) {
-		for (int i = 0; i < coredump->num_ibs; i++) {
-			drm_printf(p, "\nIB #%d 0x%llx %d dw\n", i,
-				   coredump->ibs[i].gpu_addr,
-				   coredump->ibs[i].ib_size_dw);
-
-			for (int j = 0; j < coredump->ibs[i].ib_size_dw; j++)
-				drm_printf(p, "0xffffffff\n");
-		}
+		for (int i = 0; i < coredump->num_ibs; i++)
+			amdgpu_devcoredump_print_ib(p, i, &coredump->ibs[i],
+						    NULL, true);
 		return;
 	}
 
+	/* Without the array, still print the headers. */
+	ibs = kvcalloc(coredump->num_ibs, sizeof(*ibs), GFP_KERNEL);
+	if (!ibs)
+		goto print;
+
 	/*
 	 * Lock the VM root PD and every IB BO together in a single drm_exec
 	 * ticket. Reserving the IB BOs one by one while the root PD is held
@@ -330,25 +502,23 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 		}
 	}
 
+	/*
+	 * Copy the IBs that aren't in VRAM, and allocate the buffers for those
+	 * that are, which are read afterwards with the reset domain locked.
+	 */
 	for (int i = 0; i < coredump->num_ibs; i++) {
+		struct amdgpu_devcoredump_ib *ib = &ibs[i];
 		u64 size = (u64)coredump->ibs[i].ib_size_dw * 4;
-		bool emit_content = false;
-
-		/* amdgpu_device_mm_access() can fail without telling us. */
-		ib_content = kvcalloc(coredump->ibs[i].ib_size_dw, 4,
-				      GFP_KERNEL);
-		if (!ib_content)
-			continue;
 
 		va_start = coredump->ibs[i].gpu_addr & AMDGPU_GMC_HOLE_MASK;
 		mapping = amdgpu_vm_bo_lookup_mapping(vm, va_start);
 		abo = amdgpu_devcoredump_mapping_bo(mapping);
 		if (!abo || !abo->tbo.resource)
-			goto output_ib_content;
+			continue;
 
 		if (va_start + size >
 		    (mapping->last + 1) * AMDGPU_GPU_PAGE_SIZE)
-			goto output_ib_content;
+			continue;
 
 		offset = va_start - mapping->start * AMDGPU_GPU_PAGE_SIZE +
 			 mapping->offset;
@@ -358,7 +528,7 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 		 * aligned, which the VRAM access helpers refuse to read.
 		 */
 		if (!IS_ALIGNED(offset, 4))
-			goto output_ib_content;
+			continue;
 
 		switch (abo->tbo.resource->mem_type) {
 		case TTM_PL_VRAM: {
@@ -368,72 +538,21 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			 */
 			struct amdgpu_device *bo_adev =
 				amdgpu_ttm_adev(abo->tbo.bdev);
-			struct amdgpu_res_cursor cursor;
-			bool aborted = false;
-			int idx, pm;
-
-			if (!amdgpu_devcoredump_can_read_vram(bo_adev))
-				break;
-
-			/* The aperture path doesn't check for unplug itself. */
-			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx))
-				break;
 
 			/*
-			 * A failed resume sets no_hw_access without
-			 * unplugging the device.
+			 * Checked again with the reset domain locked, except
+			 * the domain itself: SR-IOV VFs in a hive have their
+			 * own, which that lock doesn't cover.
 			 */
-			if (bo_adev->no_hw_access) {
-				drm_dev_exit(idx);
+			if (!amdgpu_devcoredump_can_read_vram(bo_adev) ||
+			    amdgpu_devcoredump_vram_lost(coredump, bo_adev) ||
+			    bo_adev->reset_domain != adev->reset_domain)
 				break;
-			}
 
-			/*
-			 * Without CONFIG_PM this always returns -EINVAL. With
-			 * it, -EINVAL means system suspend has disabled runtime
-			 * PM.
-			 */
-			pm = pm_runtime_get_if_active(bo_adev->dev);
-			if (!pm || (pm < 0 && IS_ENABLED(CONFIG_PM))) {
-				drm_dev_exit(idx);
+			if (!amdgpu_devcoredump_alloc_ib(ib, size, &budget))
 				break;
-			}
-
-			/*
-			 * The PM reference doesn't cover system suspend, which
-			 * disables runtime PM only after the IPs are suspended.
-			 * amdgpu_coredump_suspend() waits for the reads
-			 * instead.
-			 */
-			mutex_lock(&bo_adev->coredump_vram_lock);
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
-				if (amdgpu_devcoredump_vram_blocked(bo_adev)) {
-					aborted = true;
-					break;
-				}
-
-				amdgpu_devcoredump_read_vram(bo_adev, cursor.start,
-							     &ib_content[off], len);
-				off += len / 4;
-				amdgpu_res_next(&cursor, len);
-				cond_resched();
-			}
-			mutex_unlock(&bo_adev->coredump_vram_lock);
-
-			if (pm > 0)
-				pm_runtime_put_autosuspend(bo_adev->dev);
-			drm_dev_exit(idx);
-			emit_content = !aborted;
+			ib->vram_bo = abo;
+			ib->offset = offset;
 			break;
 		}
 		case TTM_PL_SYSTEM:
@@ -447,20 +566,25 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			unsigned long first = offset >> PAGE_SHIFT;
 			bool is_iomem;
 
+			if (!amdgpu_devcoredump_alloc_ib(ib, size, &budget))
+				break;
+
 			/*
 			 * A local map leaves a kernel mapping in abo->kmap
 			 * alone. None of these placements is iomem.
 			 */
 			r = ttm_bo_kmap(&abo->tbo, first,
 					PFN_UP(offset + size) - first, &map);
-			if (r)
+			if (r) {
+				amdgpu_devcoredump_free_ib(ib, size, &budget);
 				break;
+			}
 
 			kptr = ttm_kmap_obj_virtual(&map, &is_iomem);
-			memcpy(ib_content, kptr + offset_in_page(offset), size);
+			memcpy(ib->content, kptr + offset_in_page(offset), size);
 
 			ttm_bo_kunmap(&map);
-			emit_content = true;
+			ib->valid = true;
 			break;
 		}
 		default:
@@ -470,19 +594,25 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			 */
 			break;
 		}
-
-output_ib_content:
-		drm_printf(p, "\nIB #%d 0x%llx %d dw\n", i,
-			   coredump->ibs[i].gpu_addr, coredump->ibs[i].ib_size_dw);
-		if (emit_content) {
-			for (int j = 0; j < coredump->ibs[i].ib_size_dw; j++)
-				drm_printf(p, "0x%08x\n", ib_content[j]);
-		}
-		kvfree(ib_content);
 	}
 
+	amdgpu_devcoredump_read_vram_ibs(coredump, ibs);
+
 unlock:
 	drm_exec_fini(&exec);
+
+print:
+	for (int i = 0; i < coredump->num_ibs; i++)
+		amdgpu_devcoredump_print_ib(p, i, &coredump->ibs[i],
+					    ibs && ibs[i].valid ?
+					    ibs[i].content : NULL, false);
+
+	if (!ibs)
+		return;
+
+	for (int i = 0; i < coredump->num_ibs; i++)
+		kvfree(ibs[i].content);
+	kvfree(ibs);
 }
 
 static ssize_t
@@ -660,6 +790,7 @@ static void amdgpu_devcoredump_free(void *data)
 	for (i = 0; i < coredump->num_rings; i++)
 		kvfree(coredump->rings[i].ring_dw);
 	kvfree(coredump->rings);
+	kvfree(coredump->peers);
 	kvfree(data);
 }
 
@@ -701,6 +832,46 @@ static void amdgpu_devcoredump_deferred_work(struct work_struct *work)
 	drm_dev_put(adev_to_drm(adev));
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
@@ -736,6 +907,7 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 
 	coredump->skip_vram_check = skip_vram_check;
 	coredump->reset_vram_lost = vram_lost;
+	amdgpu_coredump_save_vram_lost(adev, coredump);
 
 	if (job && job->pasid) {
 		struct amdgpu_task_info *ti;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
index 89d46fe72d3b..3672e4504423 100644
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

