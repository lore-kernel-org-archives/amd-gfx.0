Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F286606A320
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 07:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=olowxBAb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C543311246C;
	Wed, 16 Dec 2026 07:27:52 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 87058112467;
 Wed, 16 Dec 2026 07:27:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DFE2061F4F;
 Wed, 16 Dec 2026 07:27:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797406060;
 b=jjIbHdp2Tnx89AWz46u8GDYl3zeWAw7rwbvUUDJllrTYheA8L6mjMOqQAq7/OmXd89P4
 3gTA8h2dBxlkv/Cwo3Kn7et9w/sq0HVEDb+84FgPxjhPcqD08A4ac0dFRtuU9XCUND1Oa
 f5oFCsDHO3prd8Iikw2zEqnNfpeSqFdoaJMtBlI+wBTVYHXjEAtrvrdQddcaVCS1+x+UK
 h1J9a0E6lGzGfltOJbTsCDsuHdGR/zz2oyl1NtSLiFQRy6NPkBZKQMUUSaGEVWVMAO0j/
 xWEdHGDmvF0kkRS4itLBvC7epUrUB7dB0lRYJy2Ax6+audES7EWDUhZZ6zIxMdz83IA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797406060;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=WCcFEuHTHOxMIpif/e4maG1xDU90oBaESge8nlMMTnQ=;
 b=AE3h+BE6oZrlHdMDig1hJHLNyxyhjLudmhE5qZtinxUxwi1H7IVgV8XnAyVIzSmnPPiq
 Aa/VnsOKbUZxglTyNmUCLMrjuRuy35jYW6Py3hre797eSSV4Qo8s1/ftj1fJ68HwVNY7Z
 AjKwDzep3hp2wrYia/V43365M0DuugGSJI33ZhD9W02CaZPbHenlz8D9hpFGPXJi703gA
 nqWgFKdWCdmsbgcG2x9kfdp5+mjx6nqrZlf/WkQJM2FrFhe3PBpl5YRU3HygR7MO+TxYY
 iuHNaPbVcvL9F8QcDZOCo5rn1AlRb0Jys5lGA1GKaU9qsFqkp4WRiuIt3Pu9cYltORA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id DB9B81F00936;
 Wed, 16 Dec 2026 07:27:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797406060;
 bh=WCcFEuHTHOxMIpif/e4maG1xDU90oBaESge8nlMMTnQ=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=olowxBAbdyT5mZscn10IJtatFR62EFxSAN/p/xMT7//7ous7ISO4QOjPeFe2YRFY9
 08EjB/S1zNz5RMo73eO/NE9s3Z0K80bdoitp0kgXtfsrLREuCgzOPaDw+OhmIsZ8/L
 Kq9RoZRn94NesU121vIP5wCHtUXFL4g4yzG8bqj+NhZX54TDTLy2zcsR4kAZbeI2S2
 Wqnig/6GANd3eCN9JI4x+qaXdmFJeS8uIYxr+GIYgpBkIB+Dh6kzvd61fBPeoEP2Tf
 dsE3W6P4/w7X2qn7+BAWesAKE7LpL1+pfH5rDhIF7CUHZRLU2uJr3+I+OE3bmQsyNa
 6GRugww2derlQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 40D9E54547;
 Wed, 16 Dec 2026 07:27:39 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?=
 <devnull+erenozen.protonmail.com@kernel.org>
Subject: [PATCH v3 0/3] drm/amd/display: Fix FRL status polling work lifetime
Date: Wed, 16 Dec 2026 10:26:51 +0300
Message-Id: <20261216-frl-polling-wq-teardown-v3-0-b874cd1bc668@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4XNTQqDMBBA4auEWTslP5iqq96jdKFxooE0sVG0R
 bx70VWhlG7f4nsrjJQcjVCxFRLNbnQxQMVUxsD0degIXQsVA8mlFkJwtMnjEL13ocPlgRPVqY1
 LQNkopbQxVJKGjMGQyLrnIV9vGYPejVNMr2M0i73+N2eBHLm1XBZtblTeXIYUpxjutfMnE++ww
 7P8xIrfmESOZX4mLQxvdFl8Ydu2vQGYsPuFEAEAAA==
X-Change-ID: 20261110-frl-polling-wq-teardown-2b3336cce9e6
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Fangzhi Zuo <Jerry.Zuo@amd.com>, Chenyu Chen <chen-yu.chen@amd.com>, 
 Bhawanpreet Lakha <bhawanpreet.lakha@amd.com>, 
 Alex Hung <alex.hung@amd.com>
Cc: Wayne Lin <Wayne.Lin@amd.com>, 
 =?utf-8?q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797406057; l=5771;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=mkkRsxHTxTwl9O+DOEZfhjjjA3xPOoobHkDWUUuqqok=;
 b=gzE3ftS+F3a1QxbNp1chm2NboAuqlcTgRsBidsawTR13kHyUubtNcd+whwu+CKbOdmUQU/Ntb
 IjtR1oGwxdXCna3HoEgGphwt5Q1ZpgMxt9uppLD6wQ5gcjmyxGWXvks
X-Developer-Key: i=erenozen@protonmail.com; a=ed25519;
 pk=tPAwfVmIbYF3QziJ3LcoTIZDU12BsjVK+EkAB9nN1gA=
X-Endpoint-Received: by B4 Relay for erenozen@protonmail.com/20261110 with
 auth_id=1479
X-Original-From: =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: erenozen@protonmail.com
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The HDMI FRL status polling work and its workqueue, added in commit
5c9b8b27a883 ("drm/amd/display: Tie FRL support into amdgpu_dm"), have
two remaining lifetime problems:

1. Since commit 0e967e086e75 ("drm/amd/display: Extract connector and
   encoder code to amdgpu_dm_connector"), the delayed work is
   initialized in amdgpu_dm_connector_init_helper(), which also runs
   at runtime for every new MST connector. An MST hotplug while FRL
   polling is armed re-initializes a pending delayed work. Because the
   work is only initialized once connectors exist, the cancel that
   commit 8bcad6d7acbb ("drm/amd/display: Stop HDMI FRL status polling
   on fini") added to amdgpu_dm_fini() can also run on a work item
   that was never initialized, if amdgpu_dm_init() fails after the
   workqueue is created but before the first connector is set up.

2. If the workqueue allocation fails, amdgpu_dm_commit_streams() still
   passes the NULL workqueue to queue_delayed_work().

Patch 1 moves the initialization to amdgpu_dm_init(), before the
workqueue is created. Patch 2 skips queueing when the workqueue does
not exist. Patch 3 adds a KUnit test for the MST case of patch 1.

The MST re-initialization and the NULL workqueue were pointed out by an
automated review of the workqueue rename patch earlier this year.

This series should still combine cleanly with Timur's "Check HDMI FRL
support before creating polling workqueue", which is not in
amd-staging-drm-next yet. With that patch, the workqueue is NULL on
hardware without FRL. amdgpu_dm_fini() already checks for that, and
amdgpu_dm_commit_streams() then only cancels the work, which patch 1
keeps initialized. If Timur's patch lands first, patch 1 needs a
trivial rebase because both touch the same context.

Testing:
- v3 is rebased onto amd-staging-drm-next e7b61e848adb. The only code
  change from v2 is the workqueue used by the patch 3 test.
- W=1 build of amdgpu_dm.o and amdgpu_dm_connector.o on that tree: no
  warnings.
- amdgpu_dm KUnit suite (UML) on that tree, with
  CONFIG_DEBUG_OBJECTS_WORK and CONFIG_DEBUG_OBJECTS_TIMERS:
  all 1969 tests pass, including the new one from patch 3, with no
  ODEBUG or workqueue warnings. Without patch 1, only the new test
  fails and ODEBUG reports "init active" on the polling work's timer. No local workaround is needed any
  more, since commit 1773bd25a4b2 ("drm/amd/display: Guard connector
  I2C transfer without DDC pin").
- From v2, on 8dd68a79583a: booted on a Cezanne laptop (no HDMI FRL,
  so this covers init and teardown only) with CONFIG_DEBUG_OBJECTS_WORK
  and CONFIG_DEBUG_OBJECTS_TIMERS: no ODEBUG or workqueue warnings,
  s2idle suspend/resume works, and a sysfs unbind of amdgpu destroys
  the FRL polling workqueue with no warnings.
- v1 testing with a debug-only change that forces the polling work to
  run (lockdep, ODEBUG, about 1200 runs, s2idle, unbind) still applies
  to patch 1.
- Not tested: MST hotplug with an active HDMI FRL stream and real FRL
  link training, since I have no FRL sink or MST hub.

I used an AI coding assistant to help analyse, test and draft these
patches.

Signed-off-by: Eren Özen <erenozen@protonmail.com>
---
Changes in v3:
- Rebased onto amd-staging-drm-next e7b61e848adb.
- Patch 2: the commit message no longer compares with
  amdgpu_dm_crtc_set_vblank(). Since commit f6e193e22816
  ("drm/amd/display: Queue vblank control work to sleepable context"),
  amdgpu_dm_init() fails if vblank_control_workqueue can't be
  allocated, and amdgpu_dm_crtc_set_vblank() queues without checking
  it, so the comparison no longer holds.
- Patch 1: replaced the example init failure in the commit message.
- Patch 3: queue on system_percpu_wq instead of the deprecated
  system_wq.
- Dropped the Assisted-by trailers. The AI use is now described in
  this cover letter.
- Updated the testing notes for the new base.
- Link to v2: https://lore.kernel.org/r/20261118-frl-polling-wq-teardown-v2-0-957e61c0b698@protonmail.com

Changes in v2:
- Rebased onto amd-staging-drm-next with the "DC Patches November 16,
  2026" batch.
- Dropped v1 patch 2/3 ("Destroy FRL status polling workqueue in
  amdgpu_dm_fini()"). The same change went in from the DC batch as
  commit 8bcad6d7acbb, as agreed with Wayne Lin:
  https://lore.kernel.org/all/20261113031935.53510-1-Wayne.Lin@amd.com/
- Patch 1: the commit message now also explains the init error path
  in amdgpu_dm_fini().
- Patch 1: Fixes tag corrected to 0e967e086e75, which moved the
  initialization into amdgpu_dm_connector_init_helper() (pointed out
  by sashiko-bot).
- Patch 2 (v1 3/3): trivial rebase over "Move HDMI FRL Polling Outside
  dc_lock". The code change is unchanged. The commit message now
  compares with amdgpu_dm_crtc_set_vblank(); v1 wrongly said
  amdgpu_dm_atomic_commit_tail() checks vblank_control_workqueue.
- New patch 3: KUnit test for patch 1.
- Link to v1: https://lore.kernel.org/r/20261110-frl-polling-wq-teardown-v1-0-0ff028d5c35b@protonmail.com

---
Eren Özen (3):
      drm/amd/display: Initialize FRL status polling work once at DM init
      drm/amd/display: Don't queue FRL status polling on a NULL workqueue
      drm/amd/display: Test connector init with FRL status polling pending

 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c  |  6 +++-
 .../amd/display/amdgpu_dm/amdgpu_dm_connector.c    |  2 --
 .../amdgpu_dm/tests/amdgpu_dm_connector_test.c     | 34 ++++++++++++++++++++++
 3 files changed, 39 insertions(+), 3 deletions(-)
---
base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
change-id: 20261110-frl-polling-wq-teardown-2b3336cce9e6

Best regards,
-- 
Eren Özen <erenozen@protonmail.com>


