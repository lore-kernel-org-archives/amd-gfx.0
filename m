Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73076606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 21:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0gQzt17E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D2D5F10EC98;
	Mon, 14 Dec 2026 21:10:03 +0000 (UTC)
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com
 [209.85.128.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C57AD10ECAA
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 21:09:57 +0000 (UTC)
Received: by mail-yw1-f173.google.com with SMTP id
 00721157ae682-8b5c0d8a835so446167b3.2
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 13:09:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797282597; x=1797887397; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Tv5EdNzZNQUDcN0nOlu8dcFeySHz3CKkeGLL4Sfz4iE=;
 b=0gQzt17E8DOHrVa1ZeHOcEDtLf1KzQ3vHbioYVyeCaBOPVxYc1WvuIwBhalJYAXB3j
 x4MTKdGeOOGHlyZZ1d4F/+DBBdi/bQkOK9e+U0NMAn63AEXld3VjoUXm+WAdy2d+GYYG
 afgVqPbUSDx7M+/ZJ82aRcXJNzSDCIMp/mRCv9kAZO445X07knUXlqpbmda5E4pd3pld
 iMAkH/lbmOYyXDBQKRVunDL3gkdnGqfY+M8owYMrakPil/Y5KBMe0+L/InzguEpHuRqA
 t5rRdQ2a0l3Mm+VhX9CY6EpHi1l71BOb9cQB/P3AJszapdwnPZ5H8TBHQfJyemOpG0Nv
 EvXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797282597; x=1797887397;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Tv5EdNzZNQUDcN0nOlu8dcFeySHz3CKkeGLL4Sfz4iE=;
 b=KEXFkXtC4qbM5a93Bmkj7QlQkj0qfw2UQzqjh5f9K6BSjY65uIYrRhBworJXtJkYMb
 Qlmt+C5UcQIedC5WFVJrmkILB25fYi37YiiMDyBNUlMPETLpSLHCvXZenYTzRD9JI4pi
 moFkqHlZ7GMnuAfVh8gtHIgbADPycAdFPEz0trkD8gRy+AxLENSuAE1K3srfLu1OKyVx
 vBAo7P2f9gX5TtjeaPm5YgwOXDcIBK+llFkzZLNoYZUr/QwYyy75ZxoYiquD+5eI/z7u
 gB/EDnUm4kOGy0pJGW7GvwF0WWUiWN5rZaumKKHcX2MvFxSDqUN0ERRqSsrRBfEt463U
 YMbg==
X-Gm-Message-State: AB4q+uFNX0dOZ+q+7eP4aqFgbYFiZk2u6MpmFBdJlLUc3xH5bYFZXXVd
 QBW3DHDjCar4FyU5Rgnqv9+EzODvOqIFF6LF8yYhN1AreZgjw+wxRRtb
X-Gm-Gg: AZFdTZfcVc93fUvf9jkY9rghRPOSwTIcA9Kt4dkX+GkxR+dm1YhN+K0axetkagvPuMf
 elewNkizQDmrrMgIuCGu9IO5DEQej/NcoY5HpwGtUiqwQ01Fwt0CG09jz0v5u8GcFHNiTODUMvA
 foyce1W0xAOL1mzylZiwVxjBBckeanZ/F55TdOOOA23qB+XMOlD2yBqxTj+4Dk6FgpXfg2O0HaF
 khg5QvTqASYZu+Puc1MfZgcPVxCoDTp+nn8v+y54yD7Jaxk3sE5QcD7IT+NjQB1ZZby1ReSnORQ
 KRwdKm7JV+2xmanXHrsEtrVSWqP4As8AknvtltCTbuAlyXOYVpWkQ34BZm7h3oVMeQ6ei/W3Rdd
 c6oaBQ2F0rpXV41IrDnkgT7rywLfkTP8TFnIhXhFyGlJq9NbTWKMsFfLDlLFMd0geq8pZwvdWn7
 HGxIzOOMUJ+7PDU0BppVvYnCUtx+gc/89ikXPyu1Dsfd7lmoCc+8hh3WcZcEmmrIQmNHhPmZk/8
 JXix7NJsOfF+MgYF8GTVgtrNCs7T4umctVPLxa2V6cbhPYNo3QPaUmBMRFxx1dak5NSzYUAb3Tv
 XFU0wR8t2r9JV4spLNKVmcf1gMv74FTChdEsprUIiHo6gvDDcMssNzDXpLjV1G74VB4xmiP3e46
 Hm/eZM1FqpYTkMTx6hXHwykHH6H1ShmycH7FFQt1EUnFpU8XlZLUSd27xV9E4KK0=
X-Received: by 2002:a05:690e:190e:b0:67c:1aa:2030 with SMTP id
 956f58d0204a3-68093d01756mr40421d50.67.1797282596556; 
 Mon, 14 Dec 2026 13:09:56 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b77b867685sm30440077b3.45.2026.12.14.13.09.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 13:09:55 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 16:09:51 -0500
Subject: [PATCH v5 4/4] drm/amdgpu: don't unmap legacy queues through MES
 during reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-amdgpu-devcoredump-fixes-v5-4-20eb1499f00b@gmail.com>
References: <20261214-amdgpu-devcoredump-fixes-v5-0-20eb1499f00b@gmail.com>
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v5-0-20eb1499f00b@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3534; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=A7anqQ0uYOmfYW0SgW5O0kZJgv4F3VxeGcAFNF3p8Kc=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVomWOLqoqv9KUvN6u8OzRHelL+P/eZXq/c93hiu9Tk
 s2+Ge7d0fGRhUGMi2GmmCJL3HpFllltO5b6nJb+BTOHlQlkiLRIAwMQsDDw5SbmlRrpGOmZahvq
 GQIZOkbxEDk9Bo3M4uLS1CLdtIIih7z8ksSSzPy8Yr38gtS8gvQCvbTMtJKMjPyi4lSgEXp5qSW
 mro5uRoYGJpaOFmZOFo6mJs7OToZObo6Ozq5ORpbmJgbOlo4mrpbmDFycAjDXfNBiZLj88E7T/B
 2NMvteCVeq/li69uGVBovs9onLrJ13Hkg2FTjCyHDvK99dM4WDN0+GflaUfLe5wPKQUPjJe+t52
 9Y8PONvqcwJAA==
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

With amdgpu_user_queue=2, gfx_v11_0_cp_resume() maps the gfx rings for
a moment to set up the clear state, then unmaps them again so that their
HQDs are free for user queues. That runs after a reset too, when MES is
back up, and has to happen then as well, so do it through MES directly,
which gfx11 always uses.

Fixes: f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue")
Suggested-by: Jatin Kataria <jkataria@netflix.com>
Acked-by: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c |  8 ++++++++
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c  | 10 +++++++++-
 2 files changed, 17 insertions(+), 1 deletion(-)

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
index 570f0f3a2ea5..49058043544f 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -4661,7 +4661,15 @@ static int gfx_v11_0_cp_resume(struct amdgpu_device *adev)
 			if (r)
 				return r;
 		}
-		amdgpu_gfx_disable_kgq(adev, 0);
+		/*
+		 * amdgpu_gfx_disable_kgq() skips the MES unmap during a reset,
+		 * but this also runs after the reset, when MES is back up, and
+		 * the HQDs belong to the user queues.
+		 */
+		for (i = 0; i < adev->gfx.num_gfx_rings; i++)
+			amdgpu_mes_unmap_legacy_queue(adev,
+						      &adev->gfx.gfx_ring[i],
+						      PREEMPT_QUEUES, 0, 0, 0);
 	} else {
 		for (i = 0; i < adev->gfx.num_gfx_rings; i++) {
 			ring = &adev->gfx.gfx_ring[i];

-- 
2.56.1

