Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7135A606A329
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HP5ECFPd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07B4B10E785;
	Mon, 14 Dec 2026 13:55:26 +0000 (UTC)
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com
 [74.125.82.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EE9E710E312
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 06:09:48 +0000 (UTC)
Received: by mail-dy1-f169.google.com with SMTP id
 5a478bee46e88-386d1859e1cso1811917eec.0
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 22:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797142188; x=1797746988; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=i0okFtXlJ3uskVq6+Q4nx5FoVhPJMjOo0OASBRPU8VQ=;
 b=HP5ECFPdVBnFJaVTWPRHjkk9XhHF+FQku9SMJwp8IMuS1Ju7jL89PILwOW6p/F04le
 b+8n94KcbHdIwMR4K82ysvzSNyMxY8/AixF1UQ1g58e1iJz4W2IEnD2JwTwmRXrKS8ES
 F8kmmqIBuKCu5+VLmuxqs4OgoI9BhqqXRDCsjDh+mg9J2rzdiJUETOOGdiBS9bNrTGJy
 OLPyeOf9V0TfM0r9Hcr/FtZ0vJxz0UG1/4lwaPGO1wxE/BI1aVIXEaOLBDefPsom2HUT
 SE53TvYlhoSPEI417Ybg/CFzs1l9mrSY7/o/JVHmsENlISv9VEmnmUttMg7tvFzmun1L
 ZzJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797142188; x=1797746988;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=i0okFtXlJ3uskVq6+Q4nx5FoVhPJMjOo0OASBRPU8VQ=;
 b=Bu22H5nc724b4BkOrhP8NyhiosDKew1/mUy5BUIq2OVYLmjqS26UE6/A5uUrxVeOpb
 NwMvJ4Q8EbKU7WgtAhiLwauYI8hZ2Upj9gebEmReOQWDgHnCYt4vw9niqET8L8t1c6RT
 O0yRA6sjHqTsaoVkqQ88S29VDIxJfwTdueNb67XkDI1+yBFPJZdvH71RpAw7fArj+5A4
 LIc+zdLSoZfDwFqBawPsk7vxn1tCwH0x1LYtqxfOdB1UkUof/Z+i8ZOeJm3I+wEbQEHf
 OXss3CfWYX6abx17e+hTvofjU+p+ceqw6D50E1izuizIIMnRzhlOiCP22GPgCsFvGxbi
 /VSA==
X-Gm-Message-State: AB4q+uHONScmS1ZFnEiVA3T5L0kqn/+V/27Qt9Dmeg0/ruvbc5zdNEYS
 Q4TSzOZ2/nq+PU8LyAKF2kr2/yWwgRqmvRzaIw5eGekBtI4EQVz0Xbas
X-Gm-Gg: AZFdTZcDN+6tlyWzGrAg0n+OwrykrMT1gvkcAtbaDq6jHCF3R0b+DyODBk5uH49vBc5
 YC2xXcUOKIx/8MIG+eueHwZ8HMwz2odrRqS/XCA0r5TWYm18GToAyu+6RfXXCeDGv259/oAOY59
 4ap7583RmxNT++NkzdXKeh85rG+Q/vSs5PM7h2W+5NKZ6jVP55k/YPInj0mTvHC/4wBMJO9Jh4c
 2rcoa9WNYHMPYFD5aLmDcL6OghInip0uonvs8ZqGG78rWGMC0s+hT7/jVDkdRCFQdfsus9uwFvH
 zPeV9rr1RBmCsRzZ1aPYRg/bh3p3m645lZlOoTgxOKWDC/GeIb1pirXRtrRnwMtJncFqOxE3Izt
 5iSqshvHQaC6alMkJdzZRa6C0bqg8OJzeHyv9dCqj7VIjGGBewCFc2kTzcTf8887hLnSOfWMOra
 nLFheXe3bQJau9GBdfdfMnMfHgxIIWK/ItiCb/SDFiPcUjXTmqvssLBd2bSRFBgtDx6Nzdhe/lL
 SW202WzQO5YEAdDfTwUQ5v9RtdriERhPl/kOwjnzhTRCLo6H2ML5evZL3PGFcN7T5dXQl54V2Z6
 xKY2zhTDAlIIBizpdvcyxc52xFaNlLzKzpSLwTP3Xsmbh2Fwkg/HYu6kNd5196qnWOCuQ/F3J4/
 Czmcd2Mo1bz4cAhz7YIh7aJB3CZB2XuLI1myVs2hEBNzLMZ+q4vigbY7EeDZ7Y4jDC5ncP+2CJv
 8jFcEQzN1ZVuc+MQcmlFzMFUq5iRlv2lJVeQDNiesDKZtEBEZzQBTa6aqaxBI=
X-Received: by 2002:a05:7300:8182:b0:386:9e9c:867 with SMTP id
 5a478bee46e88-389f4c73cf8mr5044758eec.10.1797142187997; 
 Sat, 12 Dec 2026 22:09:47 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f758f6fesm17088374eec.7.2026.12.12.22.09.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 22:09:47 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Jiang Liu <gerry@linux.alibaba.com>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v3 0/2] drm/amdgpu: fix the S3 suspend abort reset on soc15
 dGPUs
Date: Sat, 12 Dec 2026 22:09:42 -0800
Message-ID: <20261213060944.3251741-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 13:55:19 +0000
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

Since the S3 suspend abort reset was enabled for dGPUs, an aborted
suspend or a pm_test suspend leaves a Radeon VII (Vega 20) with a white
screen on every output and dead HDMI/DP audio. The reset undoes the
vbios init, which nothing redoes, and it clears the config space of the
HD audio function after the PCI core restored it.

Tested on a Radeon VII with 7.3.8 and

  echo devices > /sys/power/pm_test; echo mem > /sys/power/state

Without the series the display is garbage and the audio controller
reads all ones; with v1 both work and the compositor keeps running.
v2 and v3 narrow both fixes to full resets and are build-tested
only, on next-20261208.

Two problems on this path remain open; I could not find their cause:

- After an abort before the noirq phase (pm_test=devices), UVD
  interrupts no longer reach the IH. Every UVD fence completes only
  through the fallback timer: the resume takes 4 s longer and VA-API
  H.264 decode of 30 frames takes 9.8 s instead of 0.13 s, until a
  reboot. UVD0 shows INT_OVERRUN in UVD_MASTINT_EN, and an amdgpu_iv
  trace has no entries from client 16. An abort after the noirq
  phase (pm_test=platform), whose noirq ASIC reset comes first,
  leaves UVD working. This happens with or without this series.

- After a pm_test=platform cycle, whose resume-time reset fails with
  "psp is not working correctly before mode1 reset!", the next
  pm_test=devices abort fails its MODE1 reset with -ETIME and the GPU
  does not resume.

soc21_common_resume() and soc24_common_resume() also reset the ASIC on
an aborted suspend without posting the card again, so they may have the
same problem. I have no hardware to check them.

The analysis, patches and messages were written with Claude Code
(Claude Opus 5.5); I reproduced and tested the fixes on hardware.

Changes in v3:
- patch 1: also skip the post on original Raven, whose
  soc15_asic_reset() skips the reset; the v2 comment said so but the
  code did not check it (review).
- patch 2: no longer skip a runtime-suspended audio function. Keep its
  runtime PM off across the reset, so that it cannot be resumed under
  the reset after a direct-complete resume, always save and restore
  its config space, and request a runtime resume afterwards when it
  was suspended, since the reset left it in D0 while the PCI core
  still records D3hot (review).
- Link to v2: https://lore.kernel.org/dri-devel/20261210042709.270006-1-rosenp@gmail.com/

Changes in v2:
- patch 1: post only after a MODE1, BACO or PCI reset, and never on an
  SR-IOV VF. A MODE2 reset keeps the post and original Raven skips the
  reset, so posting there is wrong (review).
- patch 2: save the live state of the audio function before the reset
  instead of restoring the PCI core's saved state, which may be the
  one from enumeration after an abort before the noirq phase. Only
  touch function 1 when it is the HD audio function of a display
  function 0, only on a full reset, and skip it when runtime
  suspended (review).
- Link to v1: https://lore.kernel.org/dri-devel/20261209040158.12894-1-rosenp@gmail.com/

Rosen Penev (2):
  drm/amdgpu: post the card after the S3 suspend abort reset on soc15
  drm/amdgpu: restore the HD audio function after the S3 suspend abort
    reset

 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |   1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |   2 +-
 drivers/gpu/drm/amd/amdgpu/soc15.c         | 100 ++++++++++++++++++++-
 3 files changed, 101 insertions(+), 2 deletions(-)

-- 
2.56.1

