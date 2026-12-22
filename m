Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB81F606A6B1
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:21:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIKleHMd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7780D10FC59;
	Tue, 22 Dec 2026 20:20:58 +0000 (UTC)
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com
 [209.85.128.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6901410FC59
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 20:20:51 +0000 (UTC)
Received: by mail-yw1-f173.google.com with SMTP id
 00721157ae682-8b7d25a7276so10892887b3.3
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 12:20:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970850; x=1798575650; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pt7oe8ZMMtNmbMhM7pvuIlkNmbykxqsnmV7jBRley0g=;
 b=QIKleHMdKnt1l18owNTaaHWS4PBOpbCxsCaoLDQy3kXN9JbrsoBNdEakhiDxPJCGq5
 C6zBp5/cFU9gFoq1giug5J5rks44RRmow4Qm2UGN6KmXGs3ozwG8d5ai0eTY5sYkUHX7
 /mPp3TAFahvFhLFdsYVgNR3nnbNmfKBZfYv2feEqrN93ibKOrfs2ilnfkgIsjF0K+4PS
 uUWR7HozEYZjMMFQnh3gq/iOy6QfzmrOFNhdK1hDqTuli6/0+KoExoKHadtsHYV+URN2
 jcn9X5GiV66YjpA4XX4f77OJRor12u+xAgqRwoIyr7Kyu5vaVJRjaZNg/kVSH0BAd+5/
 YXRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970850; x=1798575650;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pt7oe8ZMMtNmbMhM7pvuIlkNmbykxqsnmV7jBRley0g=;
 b=s45cU449QMUp01X6RHEOYKvH1KL/7rVDwjtw1yj2xzkvkb2aPnAx7rZ6vZ3C9fIjLv
 Z8mSlKEXuEb4DD/ZojSd9IpDW5Aey3l5Zo1cgveOhpZnPqGSTcWliERq9+0ftivS6/0o
 VxVWnMHqiHabI0MqQ1rWsiMs6st+NKknCuTWvF5vLbFSfkFm34NemJtJ8KwSQNrdKiy/
 H86BBDVtquDmMn/eKeXIxy+y+rECHIatdY6s6VLuuwITC8RegYn/qjoQmFgPZNZSnlZD
 imttRD0R5rLnatAMLyKpILce+dYTHqcMpo6T9wGO6V7yXAcB2ifdk5U/c4qr/+4zVHpH
 Y7kg==
X-Forwarded-Encrypted: i=1;
 AL+hErE2eXHm4tgPXI4ollkTZUGKGJ5BBSOM5+QptT5FryOjo3xqzb0pkXQy6BNfVSgQs61CiFd81FOp@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEGMdFVUctl8X6ED4eKsu+AtOPUOJjPCftNUwj0wRClbu/pl7wT
 hmB27oOQMk62nIRkzi2+VAyEZcY/UVREjP9XN5GAgHmt+qblf/1NBdTmqdsQoErA
X-Gm-Gg: AZFdTZeOavruT2PeQTQJderK+dI9fvIdGz8dzV+WFwB+kxJV59QsD6aQOPigvtlTqIW
 lYyai5qykDAPLKSaTgHAn0+xEpz2vha7+Mbnzrzmwhqri/s8VzmOvZhFHY2UsSvicONJiQUXdOR
 Xf88biLb/e6nXJNz9eam2yHv4hWnERAiaQi2q6YFnODN7DoulzEg/dzJQDLoBKNf3EBslCLglSZ
 6K0wf+unr8BLYbauy9viCBZJujHrGpYIvs/wjdJEQfJfcR7JRTrX8kB6k+xHHQdeLOFsYnmqM8R
 1nUeRIqJcdLw9RFV7549CJJ6WHjTS+sIu86gvyTNuAEBQ5TDhKYLrqcUUfhvT/oluUNs7epvqH9
 yi8eHNHvgZFwjo5Dcv//v1dErJYLzLNqYc/ZE3xACBHlIl5vlSoWaSYMmyhWnhibHlNlumEOsGn
 wAMZkhbDjEFj3ws7cCKEVh/ukhgJB3NJAMKn2DoXSZWbpbP49u6Vm+u6V5OxEUXIgITcaWVGOMe
 FOBg5Jtt0yfh5CkxPLJE/3/2jMNkye6MhO8RMS2L2s7GuS1Enob3x5diVwyNxjxM+sLVM6n+Vt0
 hpV40sGymiCPiVzqV8ynqjsev/GHv+YaxXMVceWWW9/tJhMpSMiQxCOvYLj4Po0KcNStFmzNF9Y
 5Cpnlic2tEk6Ur60Jid+ysYoUME3Vw7NOmTx4GGcvASSckc1dH2K6Z7DOiJN1jKGW
X-Received: by 2002:a05:690c:9507:b0:8b7:f058:8f97 with SMTP id
 00721157ae682-8b9192fad9dmr7639327b3.56.1797970850251; 
 Tue, 22 Dec 2026 12:20:50 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8e2ef411csm52631417b3.35.2026.12.22.12.20.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:20:49 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:20:48 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:44 -0500
Subject: [PATCH 3/6] drm/radeon: retry a GPU reset whose IB test fails
 after replaying the rings
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-radeon-reset-v1-3-7ad648958880@gmail.com>
References: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
In-Reply-To: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3479; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=NjH8DUy3GQb84/rNGJ/r6ufnIQVRopMCBctWFBZ4hBw=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bs868Okon532TtPw64pcnT0GioILl/4MOWEv5rFgW
 sSOGTovOyayMIhxMViKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChY8TAxSkAU70jm+GvtO+2b1JxRy//XnHc4Wf4aZ+cXRKTGo5vLJj+cCGbUYhPJcM/beG/y3Z
 c+bTtLw/nQUG2Xuc+Ld8HjFELz6zYWxrN906OHQA=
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

radeon_gpu_reset() saves the unprocessed commands of every ring,
resets the ASIC, replays them, and then runs the IB tests. If the GFX
IB test fails and commands were saved, it returns -EAGAIN and leaves
needs_reset set, expecting the caller to reset again. But the failed
test has already cleared accel_working, and radeon_cs_ioctl() checks
accel_working first and returns -EBUSY, so later submissions never
reset the GPU. Only the page-flip worker loops on -EAGAIN, and it
runs only with a display.

Seen on an RV730 (HD 4650) after a lockup from several concurrent
piglit tests:

  GPU softreset: 0x00000019
  GPU reset succeeded, trying to resume
  ...
  radeon: fence wait timed out.
  radeon: failed testing IB on GFX ring (-238).

after which every command submission failed.

Before commit 9bb39ff43e15 ("drm/radeon: take exclusive_lock in read
mode during ring tests, v5"), radeon_gpu_reset() retried by itself,
without replaying the rings. Do that again when the first attempt
returns -EAGAIN. exclusive_lock is dropped between the two attempts, so
another task that found the lockup can reset the GPU first, and replay
what is on the rings by then.

Fixes: 9bb39ff43e15 ("drm/radeon: take exclusive_lock in read mode during ring tests, v5")
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_device.c | 41 +++++++++++++++++++++++++---------
 1 file changed, 30 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/radeon/radeon_device.c b/drivers/gpu/drm/radeon/radeon_device.c
index 9e4dc4531c90..3bc90a29f696 100644
--- a/drivers/gpu/drm/radeon/radeon_device.c
+++ b/drivers/gpu/drm/radeon/radeon_device.c
@@ -1752,15 +1752,7 @@ int radeon_resume_kms(struct drm_device *dev, bool resume, bool notify_clients)
 	return 0;
 }
 
-/**
- * radeon_gpu_reset - reset the asic
- *
- * @rdev: radeon device pointer
- *
- * Attempt the reset the GPU if it has hung (all asics).
- * Returns 0 for success or an error on failure.
- */
-int radeon_gpu_reset(struct radeon_device *rdev)
+static int radeon_gpu_reset_once(struct radeon_device *rdev, bool save_rings)
 {
 	unsigned ring_sizes[RADEON_NUM_RINGS];
 	uint32_t *ring_data[RADEON_NUM_RINGS];
@@ -1783,8 +1775,11 @@ int radeon_gpu_reset(struct radeon_device *rdev)
 	radeon_hpd_fini(rdev);
 
 	for (i = 0; i < RADEON_NUM_RINGS; ++i) {
-		ring_sizes[i] = radeon_ring_backup(rdev, &rdev->ring[i],
-						   &ring_data[i]);
+		ring_sizes[i] = 0;
+		ring_data[i] = NULL;
+		if (save_rings)
+			ring_sizes[i] = radeon_ring_backup(rdev, &rdev->ring[i],
+							   &ring_data[i]);
 		if (ring_sizes[i]) {
 			saved = true;
 			dev_info(rdev->dev, "Saved %d dwords of commands "
@@ -1863,3 +1858,27 @@ int radeon_gpu_reset(struct radeon_device *rdev)
 	up_read(&rdev->exclusive_lock);
 	return r;
 }
+
+/**
+ * radeon_gpu_reset - reset the asic
+ *
+ * @rdev: radeon device pointer
+ *
+ * Attempt to reset the GPU if it has hung (all asics).
+ *
+ * Return: 0 for success or an error on failure.
+ */
+int radeon_gpu_reset(struct radeon_device *rdev)
+{
+	int r = radeon_gpu_reset_once(rdev, true);
+
+	/*
+	 * -EAGAIN: the GFX IB test failed after replaying the saved rings and
+	 * cleared accel_working, so the CS ioctl won't reset again. Reset once
+	 * more without replaying the rings.
+	 */
+	if (r == -EAGAIN)
+		r = radeon_gpu_reset_once(rdev, false);
+
+	return r;
+}

-- 
2.56.1

