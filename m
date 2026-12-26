Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF652606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 26 Dec 2026 17:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Knv/EppD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05B8710E3B2;
	Sat, 26 Dec 2026 17:04:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D45B310E194;
 Sat, 26 Dec 2026 17:03:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4157843E74;
 Sat, 26 Dec 2026 17:03:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798304637;
 b=GVdg7QwgncVzo9HBqsjA4SN/xGUo+v40kG12SqIAFXq9uICXXoHp86udd5RhVmwp3QsN
 KXAamymmjDJYwgWsLlGLIMp3sdMZmV0R/sIhSzTtSSrpLf2/wxHmrOWVCR8qV1gr3J7GD
 0ulirJWNYer8seGMH1nx7+ABT2uTd0gnHwXt+nK7z10c/uGb2H6uBEEynPCuY1vFu7YRh
 9d41whrc1iSGqS/mTa8Yrryw2240ON2JOUfQ62/quG+SeCnw6XN40eU+I7NNo0g4DFpZM
 0MKjpKOf9WWEjE7BXm6NqITHq31q2eyUu4WWEBC/r5HJEe6zbrkTqEm7zQsSxUQtZQQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798304637;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=3X+1v1yOxo6P5VAczlarwSIuPeAh/4N5X2bon1BoI7M=;
 b=JeTWtfFPZZMZtdiSffKmD6fsjKxI9707n4xLyvIm85czToLK5pqCHuiS7goh/0c2XUAh
 5dCDyupLVTifsvfJMZAgelkH6s2sk+PeiFDpUNloth5FjorHG+DaiQlTpdHOwuUD/YIhq
 HemEaWBXnx3wjPczSilk9xar0e79VdF9kb3bsOfrjaFuOOGWjxII6A5nOMfujeUxZiycw
 XRkzu5HKjiGkAOOpdmcmG/FQl8AtgojRTeaqAIcTeygSC6RhBFMlqnNO5BtGrfhuwzp5t
 xXPOLaCgx6KhL8lQlM2+mGEGhUnwdD/UunZih2f9T9xJgXLKHZa3NPandtDuWbAGZYg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 69F021F000DC;
 Sat, 26 Dec 2026 17:03:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798304637;
 bh=3X+1v1yOxo6P5VAczlarwSIuPeAh/4N5X2bon1BoI7M=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=Knv/EppDmds75DPI0De7aCFellUhwb219fQ+PBSD1K0rOlG7j3KluQPljswn11VcZ
 fScy0hqhGCasqiOgA9ipLBdyRlG4aFhyMYXhEnpv4hMFOPGv0caRu5hUZtrqxxFERy
 YWASHYad/xfKYYkeSKzO7YFXwhCZIwP7xmqX8HzFWd11irRnXBfDnug2rkmcFgM6fL
 tympXH4tIkne5xrPk719CYuQTrHDtj62q+O+epgy/CStwYQEWtyGtv8t+oWw/duwey
 T/Tff5W+P2jPxM2FOhbOEzde9xFtC2L2reSiR15Qb/6Tt2jTdS2Sbp8AUn6VTMpHxT
 SkwwF4Nke5Ucg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id ECDD657D85;
 Sat, 26 Dec 2026 17:03:55 +0000 (UTC)
From: Dmitry Bakhmatov via B4 Relay <devnull+desmitry.gmail.com@kernel.org>
Subject: [PATCH 0/2] drm/amd/display: Flips that wait for the longest frame
 with VRR
Date: Sat, 26 Dec 2026 22:03:54 +0500
Message-Id: <20261226-amdgpu-vrr-flips-v1-0-7e801f9b0810@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQqDMAyA4VeRnBdYcyjiqwwPtU01oq4kUwbiu
 6/bjt/h/08wVmGDrjlB+RCT51bhbg3EKWwjo6RqoDt5R+QxrGksOx6qmBcphty25HwYcogJala
 Us7x/y0f/t+3DzPH1/cB1fQB6QbzHdAAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798304635; l=1637;
 i=desmitry@gmail.com; s=20261226; h=from:subject:message-id;
 bh=kOSOzx+uF+BhZmrVquUVjD0SSba77Cou5bmeDed73dU=;
 b=XGMJYDbaHnkjvWZ2c7Mt1LXyffGQzm6o7Q+QIZj9BcM5bcRxPwZodZZgAX0IqlmSEGRHZw6oX
 AJ0xNdUFGW/Am5Iez+H5lvRLomopgpQ8eKVrjIQdTZZ0n1f3/+XUjdy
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

The KUnit tests of amdgpu_dm: the two new ones pass, and the same tests
pass and fail with and without the patches.

Not tested: other generations of DCN, DCE, external displays.

Investigated and written with the help of Claude Code (Opus 5.6 Max).

---
Dmitry Bakhmatov (2):
      drm/amd/display: Restore flip throttling with VRR on DCN
      drm/amd/display: Let a flip end a BTR frame early

 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c  | 11 +++++
 .../display/amdgpu_dm/tests/amdgpu_dm_irq_test.c   | 34 +++++++++++++++
 .../amd/display/amdgpu_dm/tests/amdgpu_dm_test.c   | 48 ++++++++++++++++++++++
 .../drm/amd/display/modules/freesync/freesync.c    |  6 ++-
 4 files changed, 97 insertions(+), 2 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261226-amdgpu-vrr-flips-e88216abfacd

Best regards,
--  
Dmitry Bakhmatov <desmitry@gmail.com>


