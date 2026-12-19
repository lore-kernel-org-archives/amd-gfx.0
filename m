Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32587606A332
	for <amd-gfx@archiver.kernel.org>; Sat, 19 Dec 2026 17:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6ExI49q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0ABD10EC15;
	Sat, 19 Dec 2026 17:56:13 +0000 (UTC)
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com
 [209.85.208.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C829310F252
 for <amd-gfx@lists.freedesktop.org>; Sat, 19 Dec 2026 17:56:07 +0000 (UTC)
Received: by mail-ed1-f43.google.com with SMTP id
 4fb4d7f45d1cf-6b547d6c07bso3785965a12.1
 for <amd-gfx@lists.freedesktop.org>; Sat, 19 Dec 2026 09:56:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797702966; x=1798307766; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=M+aeIh3HnJzciwevou+FcUsaHcSJX729lht6S8SVzyQ=;
 b=F6ExI49qcSUD5Y731iRyPIl9l5UNP16rz8vLGiToafpc1GQ4FcC7zJyfwjgQZ96/G5
 xYTt3BRdkK7ut3XniJ+NNM7x5aX6zS9UlHN0H09OdoZC6gdH8VhahpzYKVTUnkGUISmZ
 IMgwoXDw0L8NFVXnxcr6ktFOtsgbFB0FazKTW23d+uIaeXnN5i44yMspqg4AWEn8+wSz
 /4LBrGisj7/gfR3AHeMmSYCyCnRMsxaka5l0hfA3MjFDuGzpB2Aw5Auh+5DS7p+N/rgL
 +g/P4UpbpBk/AGpfgaDv5uMtpTUlb0yKEcyaZ0oE78w6mlgO5kGtPIaX8FyvVyPK+3Il
 /Vtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797702966; x=1798307766;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=M+aeIh3HnJzciwevou+FcUsaHcSJX729lht6S8SVzyQ=;
 b=rR7ShgYRRO1sm1zNE16/CGF1rFqSjMXPmHAZ/uICfuSEReIZMDU6lmEQagwH4o05Ug
 pNQ4OUuT2E2kU0zBkOpeot6rJ75U4AoLVuA+f4H7xywoH94+mMwFOXWUAmVKdbfGzL6r
 LDegL6VSdcXCb0tf8XFQyXC4lvICMPkqbgsN16hcEHGHQiwEjnv4LmwnpTPfHEcZaYM9
 owko4s8KrprutWW6OyZI+NrUiXkFeuOFZBr+0kAQgYGVysRHXr6gbHruyPs0BqpR2yo5
 mMq884FRqqz9Qd+byPNM7NoWTm1vXJUgdi7NSJpMew3Pw5ZAsneJ/whTe5Za/peMS+/h
 GauA==
X-Gm-Message-State: AB4q+uFCuGv2BpkraQtz6GGQplcp/4FKirFUjojtnCJEXRgel3h3nEgP
 od30P9Be5IUPRiKAb0L5SOmsXcA8S9OeniiEL0TnEI8QprtwJgyQ+5K1Gc/B8602Ubk=
X-Gm-Gg: AZFdTZcgRiIeOotSenXQB/c4DaoQcDA+iORe0AvwLsiToRLA6b65PAZfpvNQNBweex/
 zLzL05UCgrY3ahXOIrEvEVlMPKRcJb7r+CsGnYeptVM4C33McDd4r8EScTZLxPyLbUEIxS9MTOJ
 jxgbf3zrwTz+E+QTkmynz9HwDbo2GH1QptqCvdeU6pIYRU//iqsqqWvGFDYD64VQkX2RdvWJQBK
 JrrojuWpyFhZ5Cx1I65osfTdPqRR8YbIC9HKqp0gvc1/8sLGSoo49CaGfnzFBWE1a8w/uRX/akC
 XTYctsoruxmsRWAyTyXs6oF+Cd+E6Km3sZ7gT+qe5XtzfAVbW4uOsOImXe5luFFLVLAtoN/0/4h
 ewZqACQlICko5GBR6vHPErMqC1i4O74PbaP3DLCbDOwT+t6aNj44nURt9ZmySjlZF4ApfXoXZkR
 0vOn+LHQ6/l/IzHR5ExO8xLvgE4LFZy1guJ47db5o42whLPTRVh1FlwvYQObpTz81t5HAa2RUwl
 yhxqhYSZyjanJ5RZTuJqmlQXCviX7arRJRHcjMODx/K2mu5KypPk3tNV5nAFD2Rxh5Wuh67+r+x
 04V2oV3L0nY6Kg7Cafjy5Z0u+yZj1wAWDLPs6knAipyIUkmwjv1ky6eVvhw0gP1e9lIPm3NQBY7
 JNJ//sFHX6S9g9ZufZWUNb558L60EEQ==
X-Received: by 2002:a17:907:608a:b0:c55:6530:eff0 with SMTP id
 a640c23a62f3a-c599c736661mr131560266b.47.1797702965945; 
 Sat, 19 Dec 2026 09:56:05 -0800 (PST)
Received: from desktop.home ([46.205.206.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a773964sm53490266b.85.2026.12.19.09.56.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 09:56:05 -0800 (PST)
From: =?UTF-8?q?Andrzej=20Pi=C4=85tyszek?= <andrzej.piatyszek@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Ilya Bakoulin <Ilya.Bakoulin@amd.com>, Ivan Lipski <ivan.lipski@amd.com>,
 Alex Hung <alex.hung@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 =?UTF-8?q?Andrzej=20Pi=C4=85tyszek?= <andrzej.piatyszek@gmail.com>
Subject: [PATCH v3 0/2] drm/amd/display: HDMI FRL training fixes for a Samsung
 TV
Date: Sat, 19 Dec 2026 18:56:02 +0100
Message-ID: <20261219175604.404346-1-andrzej.piatyszek@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An RX 9070 XT mostly trains a Samsung QE65Q80T (2020) at 6 Gbps x 3,
where 4K 120 Hz needs DSC. Windows on the same machine trains it at
10 Gbps x 4.

Patch 1 makes LTS:3 program the TxFFE level that the sink requests, as
hdmi_frl_poll_status_flag() already does.

Patch 2 handles the TV's slow wake-up. The TV raises HPD, but it can
stay silent in link training for several more seconds. Since
c953b39f9487 every hotplug runs the destructive link verification,
which lowers the rate after each timeout. For this TV, the hotplug
handler now runs dc_link_detect() again after 1 s pauses with dc_lock
released, until the link trains at the advertised rate or 15 s have
passed (3 s at boot). Userspace hears about the TV only after the last
check. Patch 2 doesn't wait while the TV leaves SCDC silent, as it does
in standby. hdmi_hpd_debounce_delay_ms can't replace the wait: the TV
answered up to 8.2 s after dropping HPD, past the option's 5000 ms
maximum.

Other sinks may have the same problem (#5709, #5749, #5780 and #6161 on
gitlab.freedesktop.org/drm/amd), but patch 2 limits the wait to the TV
it was tested on. With a cable that can't carry the advertised rate,
the first wake-up waits the full 15 s before it falls back, and later
ones don't wait until the link reaches that rate again. I based the
wait on the existing quirk for the Gigabyte GBT 0x3215, where the same
handler sleeps 10 s each time it finds that monitor.

Tested on 7.3 with a backport of the same code, from 18 to 19 December:
all 17 link-ups, after 2 boots and 15 TV wake-ups, reached 10 Gbps x 4.
Eight wake-ups needed the wait, for 1.3 to 6.5 s, and the GPU stayed
awake through each of them. The series builds with W=1 on
amd-staging-drm-next, and the amdgpu_dm KUnit tests pass.

Changes in v3:
- Patch 2: the hotplug handler decides about the wait while it still
  holds dc_lock, and the wait takes dc_lock only with mutex_trylock(),
  so a GPU reset can't deadlock with it. The wait also stops at a
  shutdown, looks for FRL streams on other links instead of their sinks,
  doesn't start when the FRL rate is forced, and doesn't start a check
  after its timeout.
- Patch 2: after a hotplug wait runs out, the next hotplugs don't wait
  until the link reaches the advertised rate.
- Patch 2: the wait holds a runtime PM reference. In testing, the GPU
  runtime suspended during a 6 s wait, because userspace still saw the
  TV as disconnected, and DDC stayed silent until a reboot.
- Patch 2: the KUnit tests no longer register their fake DDC adapter.
- Patch 1: unchanged.

Changes in v2:
- Dropped v1 patch 2, which raised the LTS:3 timeout past the spec
  limit.
- Replaced v1 patch 3, which retried the same rate for every sink
  inside link verification, with dc_lock held.
- Patch 1: same code, reworded comment and commit message.

v2: https://lore.kernel.org/r/20261217193842.1626986-1-andrzej.piatyszek@gmail.com
v1: https://lore.kernel.org/r/20261110130956.160024-1-andrzej.piatyszek@gmail.com

Andrzej Piątyszek (2):
  drm/amd/display: Apply requested TxFFE level right away in FRL
    training
  drm/amd/display: Check the FRL link again while a Samsung TV wakes up

 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 186 +++++++
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |  12 +
 .../amd/display/amdgpu_dm/amdgpu_dm_helpers.c |  11 +
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c |   4 +
 .../amdgpu_dm/tests/amdgpu_dm_helpers_test.c  |  21 +
 .../display/amdgpu_dm/tests/amdgpu_dm_test.c  | 459 ++++++++++++++++++
 drivers/gpu/drm/amd/display/dc/dc_types.h     |   1 +
 .../display/dc/link/protocols/link_hdmi_frl.c |  30 +-
 8 files changed, 704 insertions(+), 20 deletions(-)


base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
-- 
2.56.1

