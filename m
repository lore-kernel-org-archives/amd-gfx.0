Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F41606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 07:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k460KEDy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2697810E4B7;
	Sun, 27 Dec 2026 07:24:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C990510E489;
 Sun, 27 Dec 2026 07:23:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0EF01600FB;
 Sun, 27 Dec 2026 07:23:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798356237;
 b=XRQHWX76dlj4898RvYlZ5JmQcGkcvZ2+0vTtfsZsx2DSOzeuECTPdL7lQNj2fZ3YgQxT
 8fnsyzdGSOuUNaIl1X9znhepQoBOrxXBVZDtGxLJ/jOLzWnpf+Xr/XLxAIe3Jzwwmwywy
 gJrGgG5Utxo+FRTyVYAJbz5QBrQkUcJ6MIIuBWFTZrJPqWIloPVrvV52uWcdrrDHIHMuT
 MuK1Vr3xFyXIk1RR3/DQZWtp6maQ44ClalUjx6RZD0ZB3ZrCOkrTQ5kgOYuT1zdCncK4F
 PNX8+WuWE57LSSh9qMbgp/g70Q+zLCu6U7ac6UTVpTDrZTBBhLtHqrFWaHsjzahyUKA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798356237;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=KdsEkKo6AmMm/ThByTW10NkNLUfJlNiHG1N+OazUVQw=;
 b=dILhKM0XbLHqdIhIyH6qYct12WfAzpdlxbWzI8uQZgTHbnRUueQfredrsQxiUo+DbmRo
 JJKvJEn0D4eJlKsvb31C0pVyvls2UQFajLkBLMPtbeGlUAk+e6rNEQii1M1L7KFqUuwLF
 0M8dE8cYWf9Eu7o/H0c4qDmDcBxAxkiH31n3CIEePH7fLesu5mge869EVYsWpWkO6XRQO
 o2Y5JJBnOrCK1LPesiLjoh4ZB9MXyrKVRMcZFCjbQXi5Efe5XqaL63IsMMPruqI2Na2TS
 fNNphFycYtejMf1SRvhyD6EtvhQOaEn+vZVeH6HgqzgG12EJMwg7chmn4oqsF5fC0gQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 263B71F000D9;
 Sun, 27 Dec 2026 07:23:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798356237;
 bh=KdsEkKo6AmMm/ThByTW10NkNLUfJlNiHG1N+OazUVQw=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=k460KEDyTsfbYUYgK5oKTYLOVM0QPlgmb7efyapmhjqZNWYEtOr8Z1T3inSTImUzG
 JxvjWax2TE7Vx84ACPPRj5F6JCSVfwLH3MFLbyI8yhkQK104oyZv6BZ7UYb1sPWY6b
 S2rrUVqjO3HT/HfgqHglfI0aYyQYRqf/61VMTu8BLlZETHUHnGoTIh2Zh7GEx32DaS
 z4JajMrMJXZ6QJ4UJNlSDjDz68YEJwd3CFNW8D/cNGfLBJ7BCUqbCGJ18pD856NeML
 1/jDRdyo0E0idcMexs178RWnGGk/E6rCDXRAJdbXRLpycZJnyLJUl+JZcVBeBnrq2i
 0HRFtMi7NfKjA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 7ABAE57FEE;
 Sun, 27 Dec 2026 07:23:56 +0000 (UTC)
From: Dmitry Bakhmatov via B4 Relay <devnull+desmitry.gmail.com@kernel.org>
Subject: [PATCH v3 0/2] drm/amd/display: Flips that wait for the longest
 frame with VRR
Date: Sun, 27 Dec 2026 12:23:54 +0500
Message-Id: <20261227-amdgpu-vrr-flips-v3-0-84bec8993cd8@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NTQ6DIBCG4asY1qWBIVXsqvdoukAclMa/gJI2x
 rsX7MZF0+WbfPPMSjw6i55cs5U4DNbbcYghThnRrRoapLaOTYBBzgFyqvq6mRYanKOms5OnKCX
 wXFVG6ZrEs8mhsa+dvD++7ZfqiXpOTlq01s+je+8/A0+7P3zglNECJeOmrJjk7Nb0ynZnPfYk8
 QGOQPEDgAiUhTCASkshLkdg27YPv/Oa4gMBAAA=
X-Change-ID: 20261226-amdgpu-vrr-flips-e88216abfacd
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Matthew Schwartz <matthew.schwartz@linux.dev>, 
 "Mario Limonciello (AMD)" <superm1@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 stable@vger.kernel.org, Dmitry Bakhmatov <desmitry@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798356235; l=3464;
 i=desmitry@gmail.com; s=20261226; h=from:subject:message-id;
 bh=plyMoDeBwC+ixGcPt4M0Pd1HcELyfWuH+02+zQ9JX+8=;
 b=eTtoa+M3iX66OJ158S77l6gSIqiibDizucHfGNApVdN0ulRZ/zymNY+nkbY6+qjvfRZB96AWl
 +Rg26xhPsK7Bl+gMNXiXqdoAyOXBM0+ySsMZvYWt3x7PAVQz4Mh0bFK
X-Developer-Key: i=desmitry@gmail.com; a=ed25519;
 pk=lJv59z4AIW1AfI0D9dlxK1pliw24aDiWFTmi63+OrQI=
X-Endpoint-Received: by B4 Relay for desmitry@gmail.com/20261226 with
 auth_id=2000
X-Original-From: Dmitry Bakhmatov <desmitry@gmail.com>
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: desmitry@gmail.com
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With adaptive sync, two things make a new frame wait on DCN for up to the
longest refresh of the display, 33 ms on a 30-120 Hz panel:

- since 7.2, a flip that is queued right after the one before it;
- a flip that comes while BTR repeats a frame, for instance the first one
  after a key press on an idle desktop.

The first showed up as a stutter: a compositor that scans out the buffers
of a fullscreen client directly commits right after the flip event.

Tested with 7.4.0 on a Lenovo XiaoXin Pro 14 (83LR, Radeon 880M, DCN 3.5,
eDP 2880x1800, 30-120 Hz). A small program is the DRM master, flips
between black buffers at given moments and compares the timestamps of the
flip events. It can be shared.

The cases that the review of v1 asked about were tested as well: a flip
right after the first one after a pause, around the flip that switches VRR
on, and on the event of a vblank. None of 4000 flips got stuck.

KUnit tests of amdgpu_dm: the new one passes, the others pass and fail with
and without the patches alike. Built as modules, they link.

Not tested: other generations of DCN, DCE, external displays.

Investigated and written with the help of Claude Code (Opus 5.6 Max).

---
Changes in v3:
- 1/2: Record the vblank in the driver again, under event_lock, instead of
  reading the private vblank->last of DRM, which is written under another
  lock and can be ahead by one vblank (sashiko-bot). It is recorded at
  VUPDATE before anyone is woken up, only for displays with VRR, and where
  amdgpu_dm_commit_planes() sends the event itself.
- 1/2: That includes immediate flips. sashiko-bot expected a stall after one
  on an overlay, where the front porch might not end early. I could not
  reproduce it: none of 1200 ordinary flips after immediate ones on an
  overlay got stuck, and none of 1200 after those on the primary plane.
- 2/2: No change in the code, measured again.
- Link to v2: https://patch.msgid.link/20261227-amdgpu-vrr-flips-v2-0-973f2eac8335@gmail.com

Changes in v2, all for defects that sashiko-bot found:
- 1/2: Take the last vblank that DRM has counted instead of recording one
  in the interrupt handler. It is known before anyone who waits for that
  vblank is woken up, also when amdgpu_dm_commit_planes() sends the flip
  event itself, and it needs no additional register reads.
- 1/2: Drop the KUnit test. It compared two error codes and did not link
  as a module, and what it tested is gone.
- 2/2: Keep v_total_max of an inserted frame from getting one line below
  v_total_min by rounding, and test that.
- 2/2: Export the functions that the KUnit test calls, so that it links
  with CONFIG_DRM_AMD_DC_KUNIT_TEST=m.
- Link to v1: https://patch.msgid.link/20261226-amdgpu-vrr-flips-v1-0-7e801f9b0810@gmail.com

---
Dmitry Bakhmatov (2):
      drm/amd/display: Restore flip throttling with VRR on DCN
      drm/amd/display: Let a flip end a BTR frame early

 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c  | 13 +++++
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c  | 16 ++++++
 .../amd/display/amdgpu_dm/tests/amdgpu_dm_test.c   | 58 ++++++++++++++++++++++
 .../drm/amd/display/modules/freesync/freesync.c    | 18 +++++--
 4 files changed, 101 insertions(+), 4 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261226-amdgpu-vrr-flips-e88216abfacd

Best regards,
--  
Dmitry Bakhmatov <desmitry@gmail.com>


