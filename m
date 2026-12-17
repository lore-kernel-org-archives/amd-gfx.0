Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3845D606A32D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 19:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kz0EmCVw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C48EC10E609;
	Thu, 17 Dec 2026 19:38:51 +0000 (UTC)
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com
 [209.85.218.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75EF710E484
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 19:38:45 +0000 (UTC)
Received: by mail-ej1-f41.google.com with SMTP id
 a640c23a62f3a-c55995a9ca3so162982866b.1
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 11:38:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797536324; x=1798141124; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=o5a41ToQdg8duM79pTZnSjhZzsK5wc2nu9jR4vSESng=;
 b=Kz0EmCVwJMa435x3qXMadx4Jku4w6uXXkeCSLf3d5E7uMY2s/car0Jy3hlBZBXdDk+
 kTcLwxLz1FwpoUoAyib6Zo4okGAaykR8ktKYfZk/+m01LcrAU0ZTfiH/3SNDiGbnDXqc
 YGS89d71sKAvcEnK3GxXgSXCVJdcQTYLW0SySOPwwUPZSUubwARuTsvcxNtVuLdy2KhC
 S+bpPQnmNwvMu0CzliHljv431YXvEfobdMP/CDzkHSd+8oraQ15qHewWX11CX8kVQiii
 sitWMLQuafGyiHypJbE00BK3Av3i2qffsTQiwCdArYH2U04qDp0VdBe5r5q07aGX56XN
 5dbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797536324; x=1798141124;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=o5a41ToQdg8duM79pTZnSjhZzsK5wc2nu9jR4vSESng=;
 b=obgWbjk6p/oy8gQ7al/HcMAglclGSaQxoqJdDXmgZ8ylkA8pgJdtTYH//5kM5+rjbH
 I4B1AW3FlnOFsRlxxs19eFIZxiOnGNHNZpd4o+N99HTHRact2AwrKQ6WdzuBerwlFe72
 z/gLmraRpOBw+jch1au5OKkqMSFnI8BQrSlv/LUqdnZRn4mgd/FGDuTRSmSRMXSMe5Ix
 jJJcuwJRZfeI3WEztT7Z0evKHGzNieO4gv3eDjJrpYO/x7VBZ5Sy/Yyjf+Uyi9lrzciw
 Ag0MCZtoaukJav8y54OJqCpEbs4ub07QGC6cG2VgRJGQg7ClbOUt9QYy9d1r+gld6RQa
 HFcQ==
X-Gm-Message-State: AB4q+uHlJMQiy5oHzqjdwL5jipiJKJZd4yxmt95/uI4LBuW9FMpCkbJd
 R1gEP/wXHMb9lj90MZYoSW0vuhsq8GjN8UToCQ5j97q7bHyO5OW5jhL0CkBVpn4r
X-Gm-Gg: AZFdTZfuAe5egJSssZdk52k2haUEMSEU0F4g6RmB8AEAsM88V1ukfFlYJ9q3mERpeXV
 cyoNtE062eXz6eh9T9HvpAxP9H1fIsahI9bsSL9DbHqdTi37Phjy4Pcb0A4P+OKfVut6YYaqHbh
 AfbT480r7cZoqKBqQlp/HvVpAn4bGywTvOYtIo4r4MOPFT8T68GZjkyCw1bEZ0AygklYAqqxBNv
 vvcDJ8pSS9USWP7Md9dHT1iMTVJ9vpFOOVenB0NTXnroLE6XpVxiEAQZycnBVRk80cPqnCnGNml
 luyuMeCBfld4N0pC38NlfMIYQZzo60FmTtsbA9/lyNOnamBic1CurkTNFhueVs1ZD2CCfe5SkS2
 eOkUH13dXhIm+1+ArS7Ve+mGLgcz8TQb1jGmhzGaEGHsgsnvxQ1zcB1kTGhx+xiFcOU9V/3fWj5
 1kXsyH2nopQFyvwjYFLUMAnyBVV7yxKVKmTgBRLW2OepWGMlEYERG4lGQPvAnBcfetrMWWRarl9
 vgRWEB59kucnMzyLfuF5Ex2IhoZlu1qMWKzAugkcOBAjGP1Bho/+uy/dlV29zjWuqMSFUTKAqom
 SiK8Z6A9qoRBEdMQzKmwm5fwsT/cjqVMqjxhBQr2kzHFnzWuDId7o23i68NL0Z4K9s+XR3QQ3W0
 /fUKaytvA2E3k4zA6z27aNoTDEBty6A==
X-Received: by 2002:a17:907:9344:b0:c55:8b4f:6245 with SMTP id
 a640c23a62f3a-c56a3789da0mr206776566b.49.1797536323604; 
 Thu, 17 Dec 2026 11:38:43 -0800 (PST)
Received: from desktop.home ([46.205.206.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670cae2f2sm205512066b.9.2026.12.17.11.38.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 11:38:43 -0800 (PST)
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
Subject: [PATCH v2 0/2] drm/amd/display: HDMI FRL training fixes for a Samsung
 TV
Date: Thu, 17 Dec 2026 20:38:40 +0100
Message-ID: <20261217193842.1626986-1-andrzej.piatyszek@gmail.com>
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
the driver waits the full 15 s after each wake-up before it falls back.
I based the wait on the existing quirk for the Gigabyte GBT 0x3215,
where the same handler sleeps 10 s each time it finds that monitor.

Tested on 7.3 with a backport of the same code, from 15 to 17 December:
all 17 link-ups, after 5 boots and 12 TV wake-ups, reached 10 Gbps x 4.
Seven wake-ups needed one or two extra checks, at most 3.5 s after the
first. The series builds with W=1 on amd-staging-drm-next, and the
amdgpu_dm KUnit tests pass.

Changes in v2:
- Dropped v1 patch 2, which raised the LTS:3 timeout past the spec
  limit.
- Replaced v1 patch 3, which retried the same rate for every sink
  inside link verification, with dc_lock held.
- Patch 1: same code, reworded comment and commit message.

v1: https://lore.kernel.org/r/20261110130956.160024-1-andrzej.piatyszek@gmail.com

Andrzej Piątyszek (2):
  drm/amd/display: Apply requested TxFFE level right away in FRL
    training
  drm/amd/display: Check the FRL link again while a Samsung TV wakes up

 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 135 +++++++
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |   5 +
 .../amd/display/amdgpu_dm/amdgpu_dm_helpers.c |  11 +
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c |   1 +
 .../amdgpu_dm/tests/amdgpu_dm_helpers_test.c  |  21 ++
 .../display/amdgpu_dm/tests/amdgpu_dm_test.c  | 328 ++++++++++++++++++
 drivers/gpu/drm/amd/display/dc/dc_types.h     |   1 +
 .../display/dc/link/protocols/link_hdmi_frl.c |  30 +-
 8 files changed, 512 insertions(+), 20 deletions(-)


base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
-- 
2.56.1

