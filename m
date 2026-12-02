Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1AA5606A691
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 22:36:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KlWlD99v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4896011258F;
	Wed,  2 Dec 2026 22:36:26 +0000 (UTC)
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com
 [209.85.128.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20B1C11258F
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 22:36:20 +0000 (UTC)
Received: by mail-yw1-f169.google.com with SMTP id
 00721157ae682-8b32daac9d7so2799377b3.0
 for <amd-gfx@lists.freedesktop.org>; Wed, 02 Dec 2026 14:36:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796250979; x=1796855779; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NkCHri76SoLJDwXgJkKddTPs+IDzWYeVlPdUpiqz0ho=;
 b=KlWlD99vDY0HiHJWqzMPMmRx1tEdvrcudx+Kpt6StuejKGh6UbOKrBnKK2ub1wzAam
 xN+hiT4CNa2CANgL1GmoW0LHn0ynuEDQedsPCheQasbk9vmOcDpwGHPrzvY+HOE7WfAu
 nYEHeSEyruek39vAzW1KWpnvHtsoE6hmIopEVgI4dnZP6rLuZ6fvLBvWm+1IQCELGjW9
 kLYTqNj/+yDqxUfXoI7/kKe4AT0Q78kg70QGyXHGY/syH2APu8JmrO8kdU33MNvKIwCS
 VpGGaSteYbutj99JEm7vOCudM9uhcJphw+maJry4AzEKwkIhsqc3izKdiU7KAyA0FMRW
 qbgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796250979; x=1796855779;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NkCHri76SoLJDwXgJkKddTPs+IDzWYeVlPdUpiqz0ho=;
 b=UircU0fjMUuSxRJDxTSsvDcfzbefHa7QnJ+qokVSWwtziwSNwXAT4kocaOawbtMVCz
 8Y6q9tc0V9/MCZ5vvLjNbk8SS1D8miTcuUt4GxJji87Z2lkm1iyCrNcMlt6+Dms6f69s
 MCDyrFpOpX7dB2BauXbazQhJRgHwELEv5jxwh4kYNyrOTgS84DF+xq+Q+X3MmCMEwuKE
 FlwrbiH21Mhta7FZHuLIcOKK73HnIMb3ykk3QxWqv0dcUashHifxHL/Vql7bsCZa66ec
 yBPiJ02SnCJ54mOkcBTSz+Hfv3EPRBed/pvGPScam6zcSvQJVSHVK8CsQtB8xzk4KSsd
 jf+w==
X-Gm-Message-State: APuU4Z+dSC6LXXfkO4uZCAbgDHHvoB/ptSRUTTjsMeOnIyKbI32gb9rd
 lj5tzhMuSjMPIfIq/RzDKbnqmSxk2PgWIGhd1jBBPuPJI+gA2gdLg34k1TAphZ3z
X-Gm-Gg: AZFdTZdmJCHAnEgZsjq2wPbKU6okbSj1A8cgD/7MrIg5YbxRTfgdBVvS/0010pAZKpW
 UMy9a0ElPsNm0rzf2dJQgLxn2iVXTbhZuMWrxr7mj7k2wuWa60yAjkCRuoT1S76wKnW+MTgktHt
 IGDgouWSCCTIUc+BRGpqUHm7hVNGMZO0mHYht6gnFAdPmn5UJ+cKFDuY45yXDHE0s6nwB00oWCt
 136RYiTLZtsDF78THLnJNdzv9ahCLJa2y6xGNTPGM5c58qapo8S56kzdSjC97XUe1+xlWa+P+TA
 t1nWArk+QfCGwSGy3ggKT3mHjwnMJdqT/sBZ8peFrcznbHTrhFdV7nTAp6CRdn9xrnel+4S8e8k
 o7jCGik98SfUTsLngkZd9ZHoe397MSohJv63TceBcnHEskZHOI4gSQ48uBVa9hYUKGW+glXOK3w
 aUKuU72MjdjKWMwxuTLnIL5dzio7CiUk+LT3h0O5la2P7iXkWABHWLXIsiaPp1iUaIMoWS/tgRi
 EkkgWIBuJLVmM+bZ99WefAqnDqpsNr9iQMdS19O7wg0zfTwdr278X4CyVTwjSsT/8UxGes0MLNm
 al/ZwfeQsRy2/DWgVPpmbbupNAPHnh7jwcq7ex1b6m6fguuqgYc744KXocS4Kdm9bV10nb3CsMV
 FvIPunu5Fbrh0W3AtvhdKXTp4waXoVfKDV/fTHeyvQtR/FQb3ppyMedQ++NFu6Zv5hf8rHjY0S6
 70G8o0jUzOAxeAr2fFr0SkPHoYJlnC9un+6BWyhU2M
X-Received: by 2002:a05:690c:4689:b0:8b4:cbe3:292 with SMTP id
 00721157ae682-8b5f5966571mr1526867b3.4.1796250978905; 
 Wed, 02 Dec 2026 14:36:18 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net.
 [107.220.129.194]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b520ca0cf8sm161009437b3.29.2026.12.02.14.36.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 14:36:17 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 02 Dec 2026 17:36:10 -0500
Subject: [PATCH 04/14] drm/amdgpu: take a coredump before resets done by a
 reset handler
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-amdgpu-devcoredump-v1-4-3dfa0e033b97@gmail.com>
References: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
In-Reply-To: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sunil Khatri <sunil.khatri@amd.com>, Trigger Huang <Trigger.Huang@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5478; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=mtZNGJUhat+24txQOtLxn+dGkvDbfGHwqimiVYCkDag=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIF5kb8e7Pl3f3Eh5PEGOtLHmVscF5wxSOipazTu9Q6v
 yRaZ7NmxwcWBjEuhpliiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGMVD5PQYNDKLi0tTi3TTCooc8vJLEksy8/OK9fILUvMK0gv00jLTSjIy8ouKU4FG6OWllpi
 6OroZGRqYWDpamDlZOJqaODs7GTq5OTo6uzoZWZqbGDhbOpq4WpozcHEKwFxzN56R4cC6LUkza0
 Wnu7KtuVhRtD/vk6fzqX9hjx4Gl+3gF61ykWH48fyaHrcKf5uJwZWLlvb11VuDPaeXBnUs2Dt3l
 4TerTRGAA==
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With a reset handler, such as the mode2 handlers of aldebaran,
sienna_cichlid, SMU 13.0.10 and soc_v1_0, amdgpu_device_pre_asic_reset()
returns after the handler's prepare_hwcontext(), before dumping the IP
state. amdgpu_do_asic_reset() then returns after restore_hwcontext()
without calling amdgpu_device_reinit_after_reset(), where the default
reset method takes its coredump. So a recovery that is not started by a
job timeout, which takes its own coredump, produces no coredump when one
of these handlers does the reset.

Check whether a reset handler will be used, and if so dump the IP state
and take the coredump at the start of amdgpu_device_pre_asic_reset(),
before prepare_hwcontext() suspends the IP blocks and before the fences
are force completed, so that the dump still has the rings with
unsignaled fences. The VRAM lost check is not known yet, so it is
reported as skipped, as for the coredump taken on a job timeout.

Factor the handler lookup out of amdgpu_reset_prepare_hwcontext() for
the check, and use it in amdgpu_reset_perform_reset() as well, which
did not check for a get_reset_handler callback.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 14 +++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c  | 40 ++++++++++++++++++++++++------
 drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h  |  3 +++
 3 files changed, 49 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 9b61589b891e..970669af110a 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5140,6 +5140,20 @@ int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
 	if (reset_context->reset_req_dev == adev)
 		job = reset_context->job;
 
+	/*
+	 * A reset handler suspends the IP blocks itself in prepare_hwcontext()
+	 * and restores them without amdgpu_device_reinit_after_reset(), which
+	 * is where the coredump is taken for the default reset method. Take
+	 * the coredump now, while the IP blocks still hold the state of the
+	 * hang and before the fences are force completed.
+	 */
+	if (!amdgpu_sriov_vf(adev) &&
+	    !test_bit(AMDGPU_SKIP_COREDUMP, &reset_context->flags) &&
+	    amdgpu_reset_has_handler(adev, reset_context)) {
+		amdgpu_coredump_dump_ip_state(adev);
+		amdgpu_coredump(adev, true, false, job);
+	}
+
 	if (amdgpu_sriov_vf(adev))
 		amdgpu_virt_pre_reset(adev);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
index c8016fa55a92..43ca25081213 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
@@ -232,14 +232,40 @@ int amdgpu_reset_fini(struct amdgpu_device *adev)
 	return ret;
 }
 
+static struct amdgpu_reset_handler *
+amdgpu_reset_get_handler(struct amdgpu_device *adev,
+			 struct amdgpu_reset_context *reset_context)
+{
+	if (!adev->reset_cntl || !adev->reset_cntl->get_reset_handler)
+		return NULL;
+
+	return adev->reset_cntl->get_reset_handler(adev->reset_cntl,
+						   reset_context);
+}
+
+/**
+ * amdgpu_reset_has_handler - check whether a reset handler will be used
+ * @adev: amdgpu device pointer
+ * @reset_context: the reset context
+ *
+ * Like amdgpu_reset_prepare_hwcontext(), this may choose the reset method and
+ * store it in @reset_context if none was requested.
+ *
+ * Return: true if the reset described by @reset_context is done by one of the
+ * device's reset handlers rather than by the default method.
+ */
+bool amdgpu_reset_has_handler(struct amdgpu_device *adev,
+			      struct amdgpu_reset_context *reset_context)
+{
+	return amdgpu_reset_get_handler(adev, reset_context);
+}
+
 int amdgpu_reset_prepare_hwcontext(struct amdgpu_device *adev,
 				   struct amdgpu_reset_context *reset_context)
 {
-	struct amdgpu_reset_handler *reset_handler = NULL;
+	struct amdgpu_reset_handler *reset_handler;
 
-	if (adev->reset_cntl && adev->reset_cntl->get_reset_handler)
-		reset_handler = adev->reset_cntl->get_reset_handler(
-			adev->reset_cntl, reset_context);
+	reset_handler = amdgpu_reset_get_handler(adev, reset_context);
 	if (!reset_handler)
 		return -EOPNOTSUPP;
 
@@ -251,11 +277,9 @@ int amdgpu_reset_perform_reset(struct amdgpu_device *adev,
 			       struct amdgpu_reset_context *reset_context)
 {
 	int ret;
-	struct amdgpu_reset_handler *reset_handler = NULL;
+	struct amdgpu_reset_handler *reset_handler;
 
-	if (adev->reset_cntl)
-		reset_handler = adev->reset_cntl->get_reset_handler(
-			adev->reset_cntl, reset_context);
+	reset_handler = amdgpu_reset_get_handler(adev, reset_context);
 	if (!reset_handler)
 		return -EOPNOTSUPP;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h
index c9f23a8e8db8..6dac886de9a9 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h
@@ -145,6 +145,9 @@ struct amdgpu_reset_domain {
 int amdgpu_reset_init(struct amdgpu_device *adev);
 int amdgpu_reset_fini(struct amdgpu_device *adev);
 
+bool amdgpu_reset_has_handler(struct amdgpu_device *adev,
+			      struct amdgpu_reset_context *reset_context);
+
 int amdgpu_reset_prepare_hwcontext(struct amdgpu_device *adev,
 				   struct amdgpu_reset_context *reset_context);
 

-- 
2.56.1

