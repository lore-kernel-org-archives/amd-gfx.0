Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C51B1606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 08:45:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mascha-me.20260707.gappssmtp.com header.i=@mascha-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fQPPgbWD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4FD9910E377;
	Mon, 28 Dec 2026 08:45:08 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1203610E377
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 08:45:03 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bf379eea15so2995635e9.2
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 00:45:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mascha-me.20260707.gappssmtp.com; s=20260707; t=1798447501; x=1799052301;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=L96kPbezuLPr+YJUzf3H/kaaU3PtUeFHV02im895Tl4=;
 b=fQPPgbWD9IebYVMF0RVfrFJH6xCqw31SacWJSEtIfqYyi1KHDd29atE8pn3MhXLLP0
 NsuQBf4qTVTIltg57bA/DPdf8HKs2XeapPBQUw5KQ2e3upq5SKX170RBsKjo9YkDlkw6
 J9cp+SAgOtfK2Y6p+G9LkHhs3csTYail4qBSWNHp93gJmI1wFjgLC/XrCkRlwDEeeoFr
 9DmNly9m7KyG7ZSbdEV4TZwGALC1KLxhjBTlJI3orKx6/dc4RCJ6/BeAWHd5Vn6DEznk
 9Q8Dl9COtkONLmSMPM6XOl2Tshh+g1+/557/B4gNhFXx1IS/5a73oN8dbqwjynwN7P9w
 nn6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798447501; x=1799052301;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L96kPbezuLPr+YJUzf3H/kaaU3PtUeFHV02im895Tl4=;
 b=CyjEYzsRw/sVn2nY8I0aGv9HDdEyZHDBJMpg9/YIg9b3HhYv0G2OkSASPe6orBEMri
 B+I7j0Q5QgebqU7uMh46/535KzB4CRpPLqHVaknM/wklpHqIj2tj2b5PpJjRzE+lIZvy
 kv7v19SuI17VjR5LByNtI1PFrVkVai0jSa8J277TjTV5lI0pXQWnXliCQzTA7/vZCFPS
 KRAMmj+w8nXUUwzAIW3hIBEfl2PDQNDFjiaIn9CkrZO1afy9T70sZqj7F1uCDgBXSsC8
 aedU1R2Mc+I1E2vsOQLAperNJQISBQtEFgfYWqBje66TPmpdOV1+v0wEoFio7k5a8hBV
 6bDA==
X-Gm-Message-State: AB4q+uGJx9vdrt4VFyGp+YB3VRUcO1vrhGuPobYvM+1Pl8zPPIonvL4p
 jc6CIPKd/6AlvSrZEK1yKGBDHJQ8JSgut+0MdRD+WuYZYVQxn31+3ahOks3tzNURzgUKCsV6Oaf
 4VJdzOno=
X-Gm-Gg: AZFdTZciPvxtqxO31i5cCdigHkP7DFViYLxPgY8bhL8NAzjbnaX4a9zPiMWcKlhfsTC
 oyxrCqUTiX2bvrGiwE7kXq4ZRfSNwqSsZTg97y9T8QJwEYe8Qqw3Eyk9V+4JYkaYBrs/6FWHxfQ
 YVW/UXTOPnxxEJNx+B0ctRHnHkemT9lYOrMa/V8q+0oLmXoSfiq+o1t486zSTW7cYtjiy0ihniU
 aogSUt2wvcy/1wHplaJIyW6pWFFTM5JTnb60R47mSZC1j5nr+e1IJfFF8m9Jo3fYQcXIbqBzD+P
 mKnGoOiiFO3OUr8GUkJtVo+lRnT2aNjfi0P4CNYyjllZ6iMqY3N9cevebonaeO6KeMB439cjqN2
 L6DkrAEh3HbmqTZWMsFTVtQqMCntzC8MwM1LacQ7zah1NmE8zse+ut2JUfIEjK6/Tw0m4ogvWIX
 g14MBEOLgIkMp3yRCc8OcdxC8tuVCMDAOzuin9z4seEigV4YRfl9usLIr3upnXy7pBS888Rbgz9
 WRgO4yjBeGjJL4rwxeJyesxkCT9QQB9NfOo0UUyC5U9GZcKD1/Vl/hrY+yb/1RlUcEzFGkZRIzm
 GzJkenbhFTxIu/dL+yTulaItTzpW5Qoq3e4aoRGQPbHoN0Jfn/o0aUzhVct2
X-Received: by 2002:a05:600c:800e:b0:4bd:993d:39e7 with SMTP id
 5b1f17b1804b1-4bdcf8955b4mr265525465e9.9.1798447500774; 
 Mon, 28 Dec 2026 00:45:00 -0800 (PST)
Received: from kif.tail5b3497.ts.net ([185.103.226.59])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm57428313f8f.23.2026.12.28.00.45.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 00:45:00 -0800 (PST)
From: Martin Schaaf <martin@mascha.me>
To: amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, Alex Hung <alex.hung@amd.com>
Subject: [PATCH v3 0/2] drm/amd/display: Don't keep interrupts off during the
 DMUB wait
Date: Mon, 28 Dec 2026 09:44:56 +0100
Message-ID: <cover.1798447476.git.martin@mascha.me>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

dm_execute_dmub_cmd_list() holds dmub_lock with spin_lock_irqsave for
the submit and for the whole wait until DMUB is idle. On DCN 3.5
(Radeon 860M) that wait took up to 6.9 ms after an IPS exit, measured
with rtla timerlat, and the CPU served no interrupts for that long [1].

v3 fixes two findings of the Sashiko review of v2:

* The end-of-wait check compared ring offsets and ended the wait at once
  when an earlier command was still unread. The wait now counts with
  the monotonic inbox1.num_submitted and num_reported, which also covers
  a wrap of the ring. New test wait_prior_pending, which fails on v2.
* The IRQ test no longer calls arch_irq_work_has_interrupt(), which
  breaks the modular build on 32-bit ARM. It waits long enough instead
  for a timer tick to run the interrupt.

Still open, and the reason I would like your guidance: the notify-idle
gate (dmub_waiters). A notify-idle command waits, with dmub_lock
released, until no caller polls. Sashiko pointed out that in that
window another path can exit IPS, so a stale NOTIFY_IDLE(driver_idle=1)
gets queued after it, and that dc_dmub_srv_notify_idle() ignores the
failure when the gate times out, so driver and firmware IPS state can
disagree. The spin also runs under dc_lock and can starve a preempted
poller on the same CPU. I don't think this can be fixed inside
dm_execute_dmub_cmd_list() alone. Options I see:

* keep pollers out before dc_dmub_srv_notify_idle() writes the IPS
  signals, in the DC IPS path rather than in DM;
* or keep the whole wait under the lock while idle optimizations are
  allowed, and release it between polls only when they are not.

Which direction would you accept, or is there a better one? The
gate is the only part of the series I am not confident about.

Testing: all amdgpu_dm_dmub KUnit cases pass (73), patch 1 alone 64.
rtla timerlat on 7.3.10 with the v2 backport, PSR and IPS on: max IRQ
latency 375 us, was 6939 us. v3 changes only the end-of-wait check and
is not measured yet.

The patches were written with an AI assistant; I reviewed and tested
them.

v2: https://lore.kernel.org/amd-gfx/cover.1798037621.git.martin@mascha.me/
v1: https://lore.kernel.org/amd-gfx/20261222135549.3284432-1-martin@mascha.me/
[1] https://gitlab.freedesktop.org/drm/amd/-/issues/6282

Martin

Martin Schaaf (2):
  drm/amd/display: Take dmub_lock per poll step in the DMUB wait
  drm/amd/display: Test the DMUB wait

 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |   8 +
 .../amd/display/amdgpu_dm/amdgpu_dm_dmub.c    |  72 ++++-
 .../amdgpu_dm/tests/amdgpu_dm_dmub_test.c     | 300 ++++++++++++++++++
 3 files changed, 374 insertions(+), 6 deletions(-)


base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
-- 
2.53.0

