Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B83260A3835
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 20:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ph1hJwJW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C8DDA10EF02;
	Wed, 16 Dec 2026 20:17:20 +0000 (UTC)
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com
 [209.85.128.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A2A8F10EEB7
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 20:17:14 +0000 (UTC)
Received: by mail-yw1-f176.google.com with SMTP id
 00721157ae682-8b4fb5d96b3so5609927b3.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 12:17:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797452234; x=1798057034; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=296qvNTYbWYExlVzW7tIemC/i8KI6riv0vgyyz/4Uu8=;
 b=Ph1hJwJWp4dZTZ3ghODAaF9Cb1jSDRF3AUl1x9dDgx24Wn+WVQnXfJX4WV6K9BDf2c
 QH8y21wB8tm+laEfAW4kdUIUyxeTYVsG8gs7jAnfXYRjgy+3HubZiamPvvCiodWqBiah
 Mh9UoaAXiGmzJuNRJ3xxfQuyw73vEkNwae2CF0x0KQMLir9D9K5rqwQpRK50P4eTHzgS
 MOz7TAuhlv3hpTVObl3UjX6pi4Tk8HOhXj6nvNn5BobYnvndZJzWo+5yJ7HFiJk0O3F7
 7yc6s+r59J/s19gMUcZIpikxw5sX+sGeKo3xjWetfs7+yGlzwinhzXpvSW0eGwxHJJ0S
 WE7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797452234; x=1798057034;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=296qvNTYbWYExlVzW7tIemC/i8KI6riv0vgyyz/4Uu8=;
 b=q5B9ltWtVRhv82bnZozYk18a+wwwzGWMJn67wVEgQ86eZ/9LLa6ubrqR3ifs4Vy3Cm
 PbPfqNbA5O+auOfY68pTGIDLYz+FBC7OM8/i8r63/L6Nagj7x6LNHPSsNNxKmm9ugNJf
 Uhi6rpLBFZEm9gynkn/8dihlgnpL1M/Hml6KxH8B3GGenDygL9k6Rr/p/jj8ANxXVHSm
 JzY6sA7uEK6bzPuPRnkdT3Tgo9E9oDXbxskYgWhNSkIxmGdaEHa0/BQMU7SaGWtNf25R
 xOiG7fht7fho2/nKb4rHiZGhmZ2qPyJzDkXFrzxyS+6/SPJr8E73EuvnyUWP9q2WXLvA
 gsVA==
X-Gm-Message-State: AB4q+uGgLmJzaL7sl2KHtyobqQbbVnK92kC/HuxPumZgWNCbiLtB6tU9
 vCOXI0u0Pz+R7a06AUx/S9ase44Q31eRARJwWeq7Pyv/wlsED7whouhCR6i6LlEKfaifyA==
X-Gm-Gg: AZFdTZfMFG8BCYGhGx6WpafKRY4qoo36c9wk5oz4BhTrG+2CfcxDHC/xo5esGlFBUXP
 gc6Ptinnn8feiQfMcS92s1O6lf9pxIZTsr6xZsSDo+toqinIQPRd/05+6naamAOdsH47YbehTYp
 a4iZ3VWqvIPb5u1S+dIUcSzXTc/mlS6Uly/B5A9CkGGikkRBYPj1nPACClwgRgpMkeHZbomkRvC
 2KLfuLKjQXH+z1RTxOwpY+qeWz7tZYrvQSm2+88bVqurMsOGlumT9CUn3UgBBJAPH7XvfOIfpId
 XR1/nOcwrahrCrsYcVQVmfYmOA05uv/EzFPKWLJ798lDVitaURT/NaUHpHUs96ieZS3G0HvKBYk
 8XNBs4esU46jRaNctZC3Bgg6povaM5BXX0KIkRpvpP9J4bYKaKO+K9cmfFnUDyWF8tXVKQln1k8
 Ysc/TQ7wzJlDGSJxUhzo+KDYXyKYP7reBf+mPlenyRLTpfqvn3nOaCUHURXP3MfInkENbqI81V0
 KpjBZc9dK8yrbmhwLPMsh5vMJ+Y+n71k/AXV/9T34aVOwwNtPRhoGyyoSM54C7R+zl+uv06AHmL
 31cih+/koIumxE3Tha8BHJsE83CmIclLqrKXFQrZ//peS91k7b2i3xWMuLLBhAmfsP49ba3EAEF
 LX0SK1EJf49AXl11MXhphbGQpr2RazA+WrIT3sUJTHO2qByjvoIzfKvjyDRcKkwU=
X-Received: by 2002:a05:690c:e0c:b0:8b3:4b5d:b29e with SMTP id
 00721157ae682-8b7ce8aa072mr4342947b3.25.1797452233410; 
 Wed, 16 Dec 2026 12:17:13 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a8355766sm29712777b3.6.2026.12.16.12.17.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:17:12 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Wed, 16 Dec 2026 15:17:11 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 16 Dec 2026 15:17:08 -0500
Subject: [PATCH v7 1/8] drm/amdgpu: fix IB content read in the devcoredump
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-amdgpu-devcoredump-fixes-v7-1-e74b556769ce@gmail.com>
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
 linaro-mm-sig@lists.linaro.org, Matt Turner <mattst88@gmail.com>, 
 Gregoire Pean <gpean@netflix.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4609; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=857PWL43W9GAvgtguS4yDOJxTxh2dqZr4VoppRXNjHo=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKVPh7ZM3FDoL7wtM3LJN/zePKeDVWcf3Hf39xDrxT6t
 Ax+Gla0dkxkYRDjYrAUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDx4iBi1MAprpJkuGfmcuzvKjUsK5D3AfWGfnd2/Cwd80yv5t3TvV1OKu398X6MPyVq+EOe7l
 fz2qH2DzNKK1nFku57z6bXFG/9E/2xJdC5tbsAA==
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

amdgpu_devcoredump_print_ibs() doesn't check what it reads when it
copies the IBs of the hung job:

- PRT mappings have a bo_va with no BO behind it, so an IB address that
  falls into a PRT range dereferences a NULL BO in both the lock loop
  and the copy loop.
- A BO without a resource (e.g. purged) is dereferenced via
  tbo.resource->mem_type.
- The offset into the BO ignores mapping->offset, so for a mapping that
  does not start at the beginning of its BO the wrong data is dumped.
- There is no check that the IB lies within the mapping, so a bogus IB
  address or size from a misbehaving process reads outside the mapping,
  possibly past the end of the BO.
- The CS ioctl accepts an IB address that is not dword aligned, for which
  amdgpu_device_mm_access() returns without reading anything, so the
  uninitialized ib_content buffer is dumped.

Check for each of these; amdgpu_vm_verify_parameters() already keeps
the mapping within its BO. Zero ib_content, since
amdgpu_device_mm_access() doesn't report failure.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Suggested-by: Gregoire Pean <gpean@netflix.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 41 ++++++++++++++++++------
 1 file changed, 31 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 30a8b4c5591d..5edf743d9dd8 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -209,6 +209,13 @@ static void amdgpu_devcoredump_fw_info(struct amdgpu_device *adev,
 	}
 }
 
+static struct amdgpu_bo *
+amdgpu_devcoredump_mapping_bo(struct amdgpu_bo_va_mapping *mapping)
+{
+	/* PRT mappings have a bo_va with no BO behind it. */
+	return mapping ? mapping->bo_va->base.bo : NULL;
+}
+
 static void
 amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			     struct amdgpu_coredump_info *coredump,
@@ -259,10 +266,10 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			u64 addr = coredump->ibs[i].gpu_addr & AMDGPU_GMC_HOLE_MASK;
 
 			mapping = amdgpu_vm_bo_lookup_mapping(vm, addr);
-			if (!mapping)
+			abo = amdgpu_devcoredump_mapping_bo(mapping);
+			if (!abo)
 				continue;
 
-			abo = mapping->bo_va->base.bo;
 			r = drm_exec_lock_obj(&exec, &abo->tbo.base);
 			drm_exec_retry_on_contention(&exec);
 			if (r)
@@ -271,20 +278,34 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 	}
 
 	for (int i = 0; i < coredump->num_ibs; i++) {
+		u64 size = (u64)coredump->ibs[i].ib_size_dw * 4;
 		bool emit_content = false;
 
-		ib_content = kvmalloc_array(coredump->ibs[i].ib_size_dw, 4,
-					    GFP_KERNEL);
+		/* amdgpu_device_mm_access() can fail without telling us. */
+		ib_content = kvcalloc(coredump->ibs[i].ib_size_dw, 4,
+				      GFP_KERNEL);
 		if (!ib_content)
 			continue;
 
 		va_start = coredump->ibs[i].gpu_addr & AMDGPU_GMC_HOLE_MASK;
 		mapping = amdgpu_vm_bo_lookup_mapping(vm, va_start);
-		if (!mapping)
+		abo = amdgpu_devcoredump_mapping_bo(mapping);
+		if (!abo || !abo->tbo.resource)
 			goto output_ib_content;
 
-		abo = mapping->bo_va->base.bo;
-		offset = va_start - mapping->start * AMDGPU_GPU_PAGE_SIZE;
+		if (va_start + size >
+		    (mapping->last + 1) * AMDGPU_GPU_PAGE_SIZE)
+			goto output_ib_content;
+
+		offset = va_start - mapping->start * AMDGPU_GPU_PAGE_SIZE +
+			 mapping->offset;
+
+		/*
+		 * Userspace can submit an IB at an address that isn't dword
+		 * aligned, which the VRAM access helpers refuse to read.
+		 */
+		if (!IS_ALIGNED(offset, 4))
+			goto output_ib_content;
 
 		if (abo->flags & AMDGPU_GEM_CREATE_NO_CPU_ACCESS) {
 			struct amdgpu_res_cursor cursor;
@@ -294,8 +315,8 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			if (abo->tbo.resource->mem_type != TTM_PL_VRAM)
 				goto output_ib_content;
 
-			amdgpu_res_first(abo->tbo.resource, offset,
-					 coredump->ibs[i].ib_size_dw * 4, &cursor);
+			amdgpu_res_first(abo->tbo.resource, offset, size,
+					 &cursor);
 			while (cursor.remaining) {
 				amdgpu_device_mm_access(adev, cursor.start,
 							&ib_content[off], cursor.size,
@@ -312,7 +333,7 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 
 			kptr = amdgpu_bo_kptr(abo);
 			kptr += offset;
-			memcpy(ib_content, kptr, coredump->ibs[i].ib_size_dw * 4);
+			memcpy(ib_content, kptr, size);
 
 			amdgpu_bo_kunmap(abo);
 			emit_content = true;

-- 
2.56.1

