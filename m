Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70044606A334
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 13:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mascha-me.20260707.gappssmtp.com header.i=@mascha-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SLkeFBfx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0001810E850;
	Tue, 22 Dec 2026 13:56:05 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 455F010E861
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 13:55:55 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so4596525e9.1
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 05:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mascha-me.20260707.gappssmtp.com; s=20260707; t=1797947754; x=1798552554;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NqaKazh5EzHvpPpYMhbsQi62+6LNq6XF9wYhsaJWHWI=;
 b=SLkeFBfxiXfN+cjZR8gTQRZZMJmwa6WBuH8FE27lMjs8e/D13nPZV9YetwTZpdX8F7
 624jmx0zQxgfioN36HNYh+X7M1PmhKOQNttEjXiImI5eRx52gVDrkxU2S+qZJU+2dcUH
 MeqcATui0v5xenAyQoQOKaXo6o2H7zmVHL4f1FFRW3nngd6QnDihIJT5beJwgN/SoaRV
 E6niJoC563lB+YEh3uWJNVvUqL12GnWOYG6RZ3PrRE/depm1mpNMeagQRa6l8zgcgSF3
 dwcOlMt/rBk6qcK42oHws0M3M7Xb9ok27p6moGhWSTtnltLwWb/yCjHGMwSlG/GElHwi
 hkBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797947754; x=1798552554;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NqaKazh5EzHvpPpYMhbsQi62+6LNq6XF9wYhsaJWHWI=;
 b=ijuB73DVKsmK0TV5cCXWsANM53KCJpAGLA18oMrXjSV+YVyQ0Uve4kAv40SY41Xd7+
 DUTDOm5fkaMDzu3QBvnIgTi0Yfqsze7FceGDglfzeRIr9Otw/Nu+6S6euDPy5SUFpSY3
 1Lz2LRKpQ/q4Cm2N1lK4Nz9yewPelsUsCIFsImNpHk9HFGEIaBfmyoCJCbefuW2ESHbq
 JSd3deuaM2/YND8fGLKwn0ihrb7NxUBVR7kTyYLgdDRkvqNmmwV3iJwsqZirqSCAG46S
 PnGTd9iN+vVnwm8VwhhaDSm66IdgmWdhmQyOmpu0f40X5rIMb+CXugQX+k88J62wEVVq
 NaaA==
X-Gm-Message-State: AB4q+uHg2xmunrFdNjiP+NiweWhZtoIfe1FScFALSTIzoLekU+Mu6tni
 HEp2umCJw1SDkiiapcEUNsnFe9gvsvYHcQU1M8xEc1IlvDuKW8nfHQsqtGw/kbVLi5Eq40Zs9rI
 ecXSmTSQ=
X-Gm-Gg: AZFdTZcklaieHcLLmesFHNoQ9eWY2wcunLhJ9oC8BsT2NKl5cbBQ84Z7bnCa1p72YVf
 b8Cwv6MLbN/NGtHL0FCTOreURqFM6nKHc9T0JHn45hYYjPhoOo2ixj4FCoaMI06D7mcLBF1bFAX
 LZZFFv5r5loMgc988kJX8fDO2i+gPiSi3u8U6G3+QQ43/JhjjJCM9R661ZgQws56E+K4oZr2MXe
 Yofs6/lBWd4AidHwF5JiqeafGWhYReBgOpja38HMYVsuRyMYjEeJG80TuG7yrOgEYpG+9Z7zkcY
 T8uh6wOImOsj4guWyuDkDN5ZArAWjRMsgA4X7FyVJuUYiG6D4sVaDBbQykbSiv0lTh/W6X0BNOI
 /VemYZg9aY5AxqubQMHKEuuNAkk+Zk81E28mp2RtS38u+HWXpDsc7ppAd2oi1VpaczfV5kCjzfI
 jywY1AoI4B25Kq2ioH7+OQ34ooA2OjrsYsLeIpxcRwxm/L1hTYzVdZv7iIm4FOgHPZaktchzPOc
 GhkO4eqLb/jrYYdKE4gmBo629obSCowMGA8XGK7BAakzAFpBrtIVkSEx1+KRRDs5Hf2C/mxguIe
 UXE4mq8U3e74PNiX+lpUXpuBkzhmTCLMpYIGBdOcjddi86FkfIOESOdx55jK
X-Received: by 2002:a05:600c:8b74:b0:4bd:c09f:8d88 with SMTP id
 5b1f17b1804b1-4bdcf891a5dmr35423295e9.7.1797947753646; 
 Tue, 22 Dec 2026 05:55:53 -0800 (PST)
Received: from kif.tail5b3497.ts.net ([185.103.226.59])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5f32ab1sm292592165e9.3.2026.12.22.05.55.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 05:55:53 -0800 (PST)
From: Martin Schaaf <martin@mascha.me>
To: amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, Alex Hung <alex.hung@amd.com>
Subject: [PATCH RESEND 2/2] drm/amd/display: Take dmub_lock per poll step in
 the DMUB wait
Date: Tue, 22 Dec 2026 14:55:49 +0100
Message-ID: <20261222135549.3284432-3-martin@mascha.me>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222135549.3284432-1-martin@mascha.me>
References: <20261222135549.3284432-1-martin@mascha.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dm_execute_dmub_cmd_list() holds dmub_lock with interrupts disabled for
the whole wait for DMUB to go idle. On DCN 3.5 that wait takes several
milliseconds after an IPS exit (6.9 ms measured with rtla timerlat), so
the CPU runs that long with interrupts off.

Submit the commands under the lock as before, then poll for idle with the
lock taken for one 1 us step at a time, and finish with the existing
wait under the lock, which sees the command done and copies the reply.
Every inbox read still holds the lock, as the previous patch tests.

Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6282
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Martin Schaaf <martin@mascha.me>
---
 .../amd/display/amdgpu_dm/amdgpu_dm_dmub.c    | 31 ++++++++++++++++---
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
index 31dbbedf6c93..48967d51e0a5 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
@@ -1054,17 +1054,38 @@ EXPORT_IF_KUNIT(amdgpu_dm_process_dmub_set_config_sync);
 
 bool dm_execute_dmub_cmd(const struct dc_context *ctx, union dmub_rb_cmd *cmd, enum dm_dmub_wait_type wait_type)
 {
-	struct amdgpu_device *adev = ctx->driver_context;
-
-	guard(spinlock_irqsave)(&adev->dm.dmub_lock);
-	return dc_dmub_srv_cmd_run(ctx->dmub_srv, cmd, wait_type);
+	return dm_execute_dmub_cmd_list(ctx, 1, cmd, wait_type);
 }
 EXPORT_IF_KUNIT(dm_execute_dmub_cmd);
 
+static void dm_dmub_poll_idle(struct amdgpu_device *adev, struct dmub_srv *dmub)
+{
+	enum dmub_status status = DMUB_STATUS_TIMEOUT;
+	unsigned int us;
+
+	for (us = 0; us < DMUB_CMD_DEFAULT_MAX_WAIT_US && status == DMUB_STATUS_TIMEOUT; us++) {
+		guard(spinlock_irqsave)(&adev->dm.dmub_lock);
+		status = dmub_srv_wait_for_idle(dmub, 1);
+	}
+}
+
 bool dm_execute_dmub_cmd_list(const struct dc_context *ctx, unsigned int count, union dmub_rb_cmd *cmd, enum dm_dmub_wait_type wait_type)
 {
 	struct amdgpu_device *adev = ctx->driver_context;
 
+	if (wait_type != DM_DMUB_WAIT_TYPE_WAIT) {
+		guard(spinlock_irqsave)(&adev->dm.dmub_lock);
+		return dc_dmub_srv_cmd_run_list(ctx->dmub_srv, count, cmd, wait_type);
+	}
+
+	scoped_guard(spinlock_irqsave, &adev->dm.dmub_lock) {
+		if (!dc_dmub_srv_cmd_list_queue_execute(ctx->dmub_srv, count, cmd))
+			return false;
+	}
+
+	dm_dmub_poll_idle(adev, ctx->dmub_srv->dmub);
+
 	guard(spinlock_irqsave)(&adev->dm.dmub_lock);
-	return dc_dmub_srv_cmd_run_list(ctx->dmub_srv, count, cmd, wait_type);
+	return dc_dmub_srv_wait_for_idle(ctx->dmub_srv, wait_type, cmd,
+					 DMUB_CMD_DEFAULT_MAX_WAIT_US);
 }
-- 
2.53.0

