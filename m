Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B29BB606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 15:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3gOiGAN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4E62310E06D;
	Thu, 31 Dec 2026 15:38:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5797810F230;
 Thu, 31 Dec 2026 15:38:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 093E5432ED;
 Thu, 31 Dec 2026 15:38:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798731521;
 b=LupPRmbX9OCttfDDvvk2BKSOLpba0DPl6S7IapmhTnXljxUhjpPhQnaoumSGcs6uz7Fj
 yauNk9DJGU4G9C0ksWPgWtmP/iz0Q9QkbEcfzQnF/K5ci/vx+94x4x4IaK8lbBIN+IcG5
 w+5bS5KxBaWcqGJkMACq3028M3De0vNnJeBs00Um0mvlZtQLawJXfT8TvvrrxiTPrNTqU
 0BrlBxh2xj7u8f8A7LPjjjzRBp2/+LEWPthUE+gXbxDEZJjs12CAuOtPeoxOxoPaPhFXL
 xE0GMzAlT1wjdbNfuYyaq+GDB75IUbirkVxcMCQxsKOlXV1uhhdga783pYwcAE0Nscg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798731521;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=csE9oZjThWvMUdmx5v96OhXARh0gFuxLGeXNfWjL9Mc=;
 b=At9vOs4ESZ1bnnQKlNuEkwP4u5NiA2CcuYay16hbX6IE6ThGO9IkRzA5v2ZZVVtPU3Q8
 dqc11ik52uplCr7mdMU04kLs2Pq32dn1/VEkWU0RQP+wZEMuIVmPbbIxtuJMYzsaBxiOR
 w+s/ij3CcXcUACusH0hw0VfnsxmF3rNLk6zqf5qQvYzYRXuMObMipAr3qaGg/uEdLWj21
 0G1mlZvtfpIxcY9M/qq/gWJb2f4kCWsa5E5r/JidEY4yxLLYuJXSxS/1gt49MWUFdOU92
 Ua29sc5WiP3Eqtd0p9eCmSDEIm1h+xq4RZ3y8+WHlvMjbd7m6yc9zBUJg8sNDW23QwQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 5435D1F000C4;
 Thu, 31 Dec 2026 15:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798731521;
 bh=csE9oZjThWvMUdmx5v96OhXARh0gFuxLGeXNfWjL9Mc=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=K3gOiGANce6b08PzLj7S2JQ9uHo9LWlOL8blIEWwIHBAeAm79R/k83apBfKmQPuKa
 XcdJp8YTjPubamb/4A/4n7XUDIsUH/S9SRzaU7395xqn8DvCDbgLIjYHTDhqpAcyr9
 XmaqkJB/rgUp/drL1L2Y6PzY9gUhIDAnWWBk5LG0pBV7la3U7d+Fb5BRTtiIzhgfnm
 x0Rl+l6snME/W2i3oxEJpzrU55PANXr1yI4Ruucol/M7Zq8cEP6M5NoInML5ODBY3d
 +iU2VdTlWIk9NBJbf7M19VrCYFspRV/2LqRJTBGGlmtm9sGk8UKaMCyvmBMhLSlCSN
 m/qKs11jHKWSw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A5B1A58F21;
 Thu, 31 Dec 2026 15:38:40 +0000 (UTC)
From: Daroc Alden via B4 Relay <devnull+setupminimal.gmail.com@kernel.org>
Date: Thu, 31 Dec 2026 10:38:16 -0500
Subject: [PATCH] drm/amdgpu: fix incomplete access issue in
 amdgpu_ttm_access_memory_sdma()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-b4-amdgpu-vram-v1-1-6b8c3acebd0d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAOd2NmsC/yWM2w7CIBBEf6XZZzcK1gv+ivFhgZViAjZAmyZN/
 12wT5MzmTkrZE6eMzy6FRLPPvtvrCAOHZiBomP0tjLIk7wKeRaoe6Rg3TjhnCjgXRGZm5IX2Su
 opzHx2y9/4fO1c570h01plrbQlBl1omiGVu2yYw3MhZyPDm0KGHkpsG0/TaN4AaAAAAA=
X-Change-ID: 20261231-b4-amdgpu-vram-89aac7925249
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jonathan Kim <jonathan.kim@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Felix.Kuehling@amd.com, 
 Samuel Zhang <guoqing.zhang@amd.com>, stable@vger.kernel.org, 
 Daroc Alden <setupminimal@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3917;
 i=setupminimal@gmail.com; h=from:subject:message-id;
 bh=bm6mQykCzowtzxYwsT0to+vA9IjpQ6V1TJ/iEHeMEXs=;
 b=owGbwMvMwCF4WebXKytRpjuMp9WSGLLNyn5emrJ84ot5s13LHppWv1Sa7h8sdjPNQZ2BY8Pxn
 lmHQlNudExkYRDkYLAUU2Th+bBIwneHyH+57lYTmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 EMjQMWLg4hSAqV65ipGh58zuLt/l6yNDeXxLbufW3w7w0s/RmvXROaKu//SrzvajjAytv/Nq7ed
 uTHu/Zl6CvI7v90sP9d4lL163YrL7mQgLVeE5AA==
X-Developer-Key: i=setupminimal@gmail.com; a=openpgp;
 fpr=0CF0A2184DB814FF1E8B8534D31CFAEA3A1502DC
X-Endpoint-Received: by B4 Relay for setupminimal@gmail.com/default with
 auth_id=2065
X-Original-From: Daroc Alden <setupminimal@gmail.com>
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: setupminimal@gmail.com
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Samuel Zhang <guoqing.zhang@amd.com>

A non-page-aligned, page-length access to video memory can return (or
overwrite) unrelated pages. The existing code ignores the remaining size
of the contiguous memory block on the VRAM side, and copies a whole page
unconditionally.

The fix is to copy in a loop, copying only up to the end of the current
block on each pass. Samuel Zhang noticed this problem in 2024, and sent a
patch [1], but it was never applied. This commit is almost the same,
except that the addresses are separated out into their own variables and
the non-VRAM address is advanced inside the loop, as reviewers at the
time asked.

[1]: https://lore.kernel.org/all/20240812065929.1842802-2-guoqing.zhang@amd.com/

While working on an unrelated kernel project with me, Claude noticed
that Zhang's patch had never been applied, and the bug was still
reachable. On my Navi 14 card, with a 7.3.10-based kernel, 524 of 2,048
unaligned reads triggered the bug. I didn't test the write path, but by
inspection I would expect a similar rate. With this patch applied, the
bug could not be reproduced on either path.

Fixes: 590e86fe3462 ("drm/amdgpu: fix broken debug sdma vram access function")
Cc: stable@vger.kernel.org
Signed-off-by: Samuel Zhang <guoqing.zhang@amd.com>
[setupminimal@gmail.com: had Claude split variables and advance pointer]
Assisted-by: Claude:claude-opus-5-6 sparse
Signed-off-by: Daroc Alden <setupminimal@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index 642150d60c4b..b6c6c929ecb4 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -1609,7 +1609,7 @@ static int amdgpu_ttm_access_memory_sdma(struct ttm_buffer_object *bo,
 	struct amdgpu_res_cursor src_mm;
 	struct amdgpu_job *job;
 	struct dma_fence *fence;
-	uint64_t src_addr, dst_addr;
+	uint64_t vram_addr, gart_addr;
 	unsigned int num_dw;
 	int r, idx;
 
@@ -1625,7 +1625,8 @@ static int amdgpu_ttm_access_memory_sdma(struct ttm_buffer_object *bo,
 	if (write)
 		memcpy(adev->mman.sdma_access_ptr, buf, len);
 
-	num_dw = ALIGN(adev->mman.buffer_funcs->copy_num_dw, 8);
+	/* A page can be in two blocks of VRAM, if offset is unaligned. */
+	num_dw = ALIGN(adev->mman.buffer_funcs->copy_num_dw * 2, 8);
 	r = amdgpu_job_alloc_with_ib(adev, &adev->mman.default_entity.base,
 				     AMDGPU_FENCE_OWNER_UNDEFINED,
 				     num_dw * 4, AMDGPU_IB_POOL_DELAYED,
@@ -1635,15 +1636,20 @@ static int amdgpu_ttm_access_memory_sdma(struct ttm_buffer_object *bo,
 		goto out;
 
 	mutex_lock(&adev->mman.default_entity.lock);
+	gart_addr = amdgpu_bo_gpu_offset(adev->mman.sdma_access_bo);
 	amdgpu_res_first(abo->tbo.resource, offset, len, &src_mm);
-	src_addr = amdgpu_ttm_domain_start(adev, bo->resource->mem_type) +
-		src_mm.start;
-	dst_addr = amdgpu_bo_gpu_offset(adev->mman.sdma_access_bo);
-	if (write)
-		swap(src_addr, dst_addr);
-
-	amdgpu_emit_copy_buffer(adev, &job->ibs[0], src_addr, dst_addr,
-				PAGE_SIZE, 0);
+	while (src_mm.remaining) {
+		vram_addr = amdgpu_ttm_domain_start(adev, bo->resource->mem_type) +
+			src_mm.start;
+		if (write)
+			amdgpu_emit_copy_buffer(adev, &job->ibs[0], gart_addr,
+						vram_addr, src_mm.size, 0);
+		else
+			amdgpu_emit_copy_buffer(adev, &job->ibs[0], vram_addr,
+						gart_addr, src_mm.size, 0);
+		gart_addr += src_mm.size;
+		amdgpu_res_next(&src_mm, src_mm.size);
+	}
 
 	fence = amdgpu_ttm_job_submit(adev, &adev->mman.default_entity, job, num_dw);
 	mutex_unlock(&adev->mman.default_entity.lock);

---
base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
change-id: 20261231-b4-amdgpu-vram-89aac7925249

Best regards,
--  
Daroc Alden (they/them)
Editor, LWN | https://lwn.net


