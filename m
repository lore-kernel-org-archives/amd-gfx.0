Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC8E6606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 17:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=whpTaaOn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 545D510F855;
	Mon, 14 Dec 2026 17:06:18 +0000 (UTC)
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com
 [209.85.128.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6186010F844
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 17:05:59 +0000 (UTC)
Received: by mail-yw1-f173.google.com with SMTP id
 00721157ae682-8b51389f58cso36357207b3.3
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 09:05:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797267958; x=1797872758; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L8qpVQ47IGAF9TZ6ydchwCVyS0QDcVNodQ/iXQvrlVA=;
 b=whpTaaOnlGAIXfS+HCkrpSHoEkd5vwzUPMWl0ohQLSusleo5jhFvBvjfjqdHaGjMAC
 SVGy22q4qu2cOXFUMg/mEn62pPw/03d5qZK5zzOqFCECti2jcJpksajoa8OqN9McEkon
 OWaegUzPUuw3ldy+undUZNxE60tnlY5W/UwCPnUeCDarCFX7s4yCFiWDAQK/WuKU0lT/
 Agk6hs9fo+bhpCEGzXxF3n4rPS72zZyG3el79rYVJ5FHY/il+2oUAiLq6UmVzePRUNdH
 VCXNR1lgJT0XD65CyVz0swWZBTEFlG+Pm1/jKYAZHD0zN/HxMBHcLqhkUey/N5R1OJ10
 QgHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797267958; x=1797872758;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=L8qpVQ47IGAF9TZ6ydchwCVyS0QDcVNodQ/iXQvrlVA=;
 b=J5CMPOK0zW1XzBzDE8dSTWm1AmKQi0SkH/S1v6ffkOptcghpHmKsit7lCv8U9gyk2Z
 bnNMTQN2/Xj+7jU6b84ULWhXAR70QdV9T5xF8At7zxGKcgHsfT2OVDd0xH3MwOEmrSSQ
 R63DfyfXvci57AHxcRAZxRpf6QCEGscIiMxTcdLKHk5LH0cHxqDF3HdiWnvwITJchPxp
 aUR1W5sVOlT5hkJ5Mk3hCRZAVpkfyFMuyq7WXJczuTWrf46P/syal4cDU8o5B+tg+N+/
 KqH4gsXak5nsHLqqDw+DPJlsdnTfjO9CtggOfnokPJhDY+xm/7gKs5vr8yAYHO8NzMuo
 qz0g==
X-Gm-Message-State: AB4q+uGBB0kfd+cfNyZmqtT5daKNqAeddxrgAOhPEA2w4IVXURZtg9YW
 Z+g7HojNc0V21CHQuj+b9SvO9Yl7SvRJfyGS2nzE/rrMShtRqEmL3oJD
X-Gm-Gg: AZFdTZccOZ7Bye4ALmU6u/bxrOQ7MTmhBelkv8fv1O4/5Prk4/hYAKJs3gqEEg44Qij
 jaTA2QAfd0hMu2XQoE/jNzCMX+FDr3LndjU+tQgN6laLdZ47SXaplsYs62RzOS66IRRAFvOkYM6
 +YTmrawG+QZd0/6Ytx8LX5vmyjJiQUKHmhQvxrbOjgB7RZO9nxaDmQRUocQdXKqE7L46AwrUUrc
 RRWWMc3seGry2tO1Uc3E9stPeSGGR1Iq48IYTkarV94urWDXyuYBKG5e0PVLDitCcnRLwIBrz9I
 22kxA1eJ39fiMWm+Tk1hDtkN3+2wj5ueaWDkD+srU6uaOKZJ3IJYxiXmXV/wB+8iHiEfr6+IBtk
 L7Kp+b1hM96NjZoPOFuvG1xwVyUXWz9bX/XHJiWcxZcHX5/mgakvKETp/9M7K78OCY+ro+eRS3c
 076/K1SJXhKjmAMOxW5xdxrHN24TA/2aQnLaO8+kXE3YrujbNiWvR1U2N1O8hhW8SNzxQJPQhIW
 LOhHvSf/xC5QWKX1VqALEuuiqfz/0Co4BjLxuLYGYzCrLMVDQHEENHe1PCWOqOEYADKq0Mq18DJ
 YkHg0uRpdZCay/VtrbnrRNsmQYmsp/c2o9TCdfuq2XH9/YKIVj8nZv953YzvWmXksbOU9IgKeyQ
 ti+rmDrAb5gsy9RSMC8K6OGJNrHb5kjNEQ0j393am8A==
X-Received: by 2002:a05:690c:348a:b0:8b1:86ae:9006 with SMTP id
 00721157ae682-8b777669c60mr26089697b3.89.1797267958220; 
 Mon, 14 Dec 2026 09:05:58 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b77b84112dsm27659887b3.30.2026.12.14.09.05.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:05:56 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 12:05:47 -0500
Subject: [PATCH v4 3/3] drm/amdgpu: don't unmap legacy queues through MES
 during reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-amdgpu-devcoredump-fixes-v4-3-e9f6e2f55a06@gmail.com>
References: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3455; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=pfZRfAettA33ONv5ZeuyVZh+7FvBegFRYpbd88Psdss=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVFF+6hHUInlI8WSyYuejWhzbrAhUxpcyNwt7OVwQ7e
 b8mC57q+MjCIMbFMFNMkSVuvSLLrLYdS31OS/+CmcPKBDJEWqSBAQhYGPhyE/NKjXSM9Ey1DfUM
 gQwdo3iInB6DRmZxcWlqkW5aQZFDXn5JYklmfl6xXn5Bal5BeoFeWmZaSUZGflFxKtAIvbzUElN
 XRzcjQwMTS0cLMycLR1MTZ2cnQyc3R0dnVycjS3MTA2dLRxNXS3MGLk4BmGvWdzMyrFaN9pqUfj
 9i3f4przdtePeOOblOMeyH/eQDntoe3urMBowMC2cfMiqX2JtzibnF3Z+tY6VekUvvBvUzq+ZMc
 /rxYlsMNwA=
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

Commit f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue") added a
MES branch to amdgpu_gfx_disable_kcq() and amdgpu_gfx_disable_kgq()
that unmaps the legacy queues through MES and returns before the KIQ
path, bypassing its check that skips the unmap after a job hang. That
check later became amdgpu_in_reset(), in commit 7b1ebbe856fc
("drm/amdgpu: Avoid kcq disable during reset") for
amdgpu_gfx_disable_kcq() and in commit 11815bb0e309 ("drm/amdgpu:
partially revert "reduce reset time"") for amdgpu_gfx_disable_kgq(),
since the reset tears down and rebuilds the queues anyway. The MES
branch never got a check at all.

When MES is hung, each of those unmap requests waits out the MES
submission timeout of about 2.1 seconds before failing, and the
failure is ignored, so recovery stalls for that long per queue for
nothing.

Skip the MES unmap during reset as well, matching the KIQ path.

With amdgpu_user_queue=2, gfx_v11_0_cp_resume() maps a gfx ring for a
moment to set up the clear state, then unmaps it again so that its HQD
is free for user queues. That runs after a reset too, when MES is back
up, and has to happen then as well, so do it through MES directly, which
gfx11 always uses.

Fixes: f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue")
Suggested-by: Jatin Kataria <jkataria@netflix.com>
Acked-by: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c | 8 ++++++++
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c  | 8 +++++++-
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index c5a2dcff5058..0e9456b57577 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
@@ -586,6 +586,10 @@ int amdgpu_gfx_disable_kcq(struct amdgpu_device *adev, int xcc_id)
 	int j;
 
 	if (adev->enable_mes) {
+		/* As below for KIQ: the reset tears down and rebuilds the queues. */
+		if (amdgpu_in_reset(adev))
+			return 0;
+
 		for (i = 0; i < adev->gfx.num_compute_rings; i++) {
 			j = i + xcc_id * adev->gfx.num_compute_rings;
 			amdgpu_mes_unmap_legacy_queue(adev,
@@ -636,6 +640,10 @@ int amdgpu_gfx_disable_kgq(struct amdgpu_device *adev, int xcc_id)
 	int j;
 
 	if (adev->enable_mes) {
+		/* As below for KIQ: the reset tears down and rebuilds the queues. */
+		if (amdgpu_in_reset(adev))
+			return 0;
+
 		if (amdgpu_gfx_is_master_xcc(adev, xcc_id)) {
 			for (i = 0; i < adev->gfx.num_gfx_rings; i++) {
 				j = i + xcc_id * adev->gfx.num_gfx_rings;
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index 570f0f3a2ea5..b2b291bab14b 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -4661,7 +4661,13 @@ static int gfx_v11_0_cp_resume(struct amdgpu_device *adev)
 			if (r)
 				return r;
 		}
-		amdgpu_gfx_disable_kgq(adev, 0);
+		/*
+		 * amdgpu_gfx_disable_kgq() skips the MES unmap during a reset,
+		 * but this also runs after the reset, when MES is back up, and
+		 * the HQD belongs to the user queues.
+		 */
+		amdgpu_mes_unmap_legacy_queue(adev, &adev->gfx.gfx_ring[0],
+					      PREEMPT_QUEUES, 0, 0, 0);
 	} else {
 		for (i = 0; i < adev->gfx.num_gfx_rings; i++) {
 			ring = &adev->gfx.gfx_ring[i];

-- 
2.56.1

