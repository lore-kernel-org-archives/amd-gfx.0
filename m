Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6640C606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 14:24:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H42au3I6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 668AC10EAD7;
	Mon, 14 Dec 2026 14:24:15 +0000 (UTC)
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com
 [74.125.224.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E1C510F64B
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 14:24:03 +0000 (UTC)
Received: by mail-yx1-f41.google.com with SMTP id
 956f58d0204a3-67da69e7c31so3261620d50.3
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 06:24:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797258242; x=1797863042; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WOufqQOCYcCztxT+lVxdizividyOVJe9iJL0rvWHNRY=;
 b=H42au3I67h10DB/O8WneB6Fx4nvwpg0qxHwqS5b8m9eiAI6fsJurch3SHTm09xOYNw
 aQwgbt/iV0yJbsbrbbBt8xCmv2e84U/ees8nEGLsYohyKp53aNtVLdElHjaoh+DDZ0L1
 Onjb23MxK+mjo9AqufYAufx1ib3fxAqCY20F5xrZ//u/P855+U6Q6Y427J6ZWzEs8Ltd
 EUUDYcT4DIzx4R2eGD9NCN/el3GV/a3mnmGgTk4MjJbPnmmjf9KXuoQcNN/Mo96TjFNY
 h9BvOLIpXWCWHz+oP0V3PZSgFhXT43IC0YwYCR4JeW4QJkO1/smocnkAh0A2OR/x1ieM
 shuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797258242; x=1797863042;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WOufqQOCYcCztxT+lVxdizividyOVJe9iJL0rvWHNRY=;
 b=nkLpAVzyAbgoCaSohqfRya3eNUq0a7exfmJRtvfvpprcskAizeNkepaL8Dnk43zDif
 GGiVR8y9+HmiFfWTSA4PVfaO9NrYgnmegGS3hbh8wBnrrN7HezeM79+8MzslT1hNoL9P
 gupIK5g6agkEUT/FPkF2aV+/OQqcEr0BNV3y7pCWQPHceIfEZBJg7kI5/NPX1VHlZHwe
 OMeUiy37tBbbTmbzOL1A3edz2y78dQJ3daHS8w2UKOC9+UvY79uQOj7MR/HbrwhzRxVz
 H4WjKqCrJ4IwwIsCs179d9b57GwyL8fLVnyTSoJHqb/EvsO4FF1gsL5nvdMqs6SrYabH
 c4GA==
X-Gm-Message-State: AB4q+uE+SexNxDxQd4RWNlhxLYteR3fVtbdfrv8+4IXeXT0hJzCq67fb
 iIY4h5jHpFFSmEaWEmu1FfZ/q870Wd+FlBsCTBbjRoK/TmJLCyYS0KFM
X-Gm-Gg: AZFdTZeGyHs8+e0h+jZC7pio4KsSlbK8q8ybHtPmJQ+eOl9f9KdjQBCxvU46F+PbTyV
 axb498zVY5TC09UQEXuaoLEe9JyA/csy+YXWogkydQP+JvnbKNYT9QvWwGSzF+0qIuiKQAw+Ei6
 BjQ55e09k+rHPmN3iJ35fOjjqm8Q20s1YKYJhIDq4+FbQ/gWpZqLtMqvK6HVpbi6S7igpUV67Rj
 peEM7jy2BuReZsm4LW4Nulf8GFUgPoYDsWX+OFfo6e32b/yyuIeGWhPsC5KblDSFRJdN+9xBGHW
 LMBk3FBfhS95MgDnhnlbYxFuEyTtaXvty+lnKJWutJvnbH0fvMIXoLSHh7LM3gS1uBgVzMn0MRJ
 I4nwGlSulYHmHu4d7Kq1w14gOqifo8Wk7tk6MQEuxhsZqNdqZaqZJKLOm8u41ipncXnjtueFBeZ
 ypKyrUGJwD9rxwabVuwpZO7s4yWDBfbBSJ5Dgc0hKl/gd0zBzBNNfne0fm9tOsTazjJaXzDG2GV
 0qa3e5nwY1Z57rfygmdt5Mbf0ydk91bT0TBExrq0Fju7YUYm6/uKtR/ykGv6NTLl33uZdhJact5
 lOaZKKv7UBrYOdA+loR5OBAr4PlG74/2dkAzHU2jeKMejRl7LAWItoYHAdJ9hX+dhtp+N/uueRe
 Ib5HT1brjvXQemEj5dpkJ2BMEhiGLNGBHQ9XZ4W6Lhg==
X-Received: by 2002:a05:690e:169d:b0:67e:ce4b:3385 with SMTP id
 956f58d0204a3-68064549e8emr2949817d50.47.1797258242065; 
 Mon, 14 Dec 2026 06:24:02 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-68069545443sm3035656d50.3.2026.12.14.06.24.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 06:24:01 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 09:23:58 -0500
Subject: [PATCH v3 2/2] drm/amdgpu: don't unmap legacy queues through MES
 during reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-amdgpu-devcoredump-fixes-v3-2-27bdb51dc5af@gmail.com>
References: <20261214-amdgpu-devcoredump-fixes-v3-0-27bdb51dc5af@gmail.com>
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v3-0-27bdb51dc5af@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Jack Xiao <Jack.Xiao@amd.com>, Hawking Zhang <Hawking.Zhang@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3524; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=tOXdGCU6pIALZgvu8WvArKoQX+l+p9O/mHwZpq6W1gE=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLLlf//5Krcypn3q9WIG+Tc7nGTMvlzKT3p/ODIiVNUgY
 7eOPE9Zx0cWBjEuhpliiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGMVD5PQYNDKLi0tTi3TTCooc8vJLEksy8/OK9fILUvMK0gv00jLTSjIy8ouKU4FG6OWllpi
 6OroZGRqYWDpamDlZOJqaODs7GTq5OTo6uzoZWZqbGDhbOpq4WpozcHEKwFzD8obhn82J6Xd2m+
 7Ru7bj4NFqpmPZE+YV3br5kHOHa3Pn/6jInmeMDJ/m7Gp9qaQ5y5ih7lO42dH/6YIuKxavTxS4Z
 DtXYInCEkYA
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
up, and has to happen then as well, so do it through MES directly.

Fixes: f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue")
Suggested-by: Jatin Kataria <jkataria@netflix.com>
Acked-by: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c |  8 ++++++++
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c  | 12 +++++++++++-
 2 files changed, 19 insertions(+), 1 deletion(-)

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
index 570f0f3a2ea5..09a0cd8f7254 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -4661,7 +4661,17 @@ static int gfx_v11_0_cp_resume(struct amdgpu_device *adev)
 			if (r)
 				return r;
 		}
-		amdgpu_gfx_disable_kgq(adev, 0);
+		/*
+		 * amdgpu_gfx_disable_kgq() skips the MES unmap during a reset,
+		 * but this also runs after the reset, when MES is back up, and
+		 * the HQD belongs to the user queues.
+		 */
+		if (adev->enable_mes)
+			amdgpu_mes_unmap_legacy_queue(adev,
+						      &adev->gfx.gfx_ring[0],
+						      PREEMPT_QUEUES, 0, 0, 0);
+		else
+			amdgpu_gfx_disable_kgq(adev, 0);
 	} else {
 		for (i = 0; i < adev->gfx.num_gfx_rings; i++) {
 			ring = &adev->gfx.gfx_ring[i];

-- 
2.56.1

