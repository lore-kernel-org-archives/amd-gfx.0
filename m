Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D18CE606A322
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 06:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WU1uA3cp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 234E110E308;
	Sun, 27 Dec 2026 06:00:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10BD910E2F5;
 Sun, 27 Dec 2026 06:00:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CD20A42AF6;
 Sun, 27 Dec 2026 06:00:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798351202;
 b=C2IjEOQl47Ld1A/UWEfXMRPFT+65OQuDlQo+42axBRNnEMHNsrTdeSMnQ3qzZdYdpD/l
 FEPmnYNMxRRl5ELcff9KMJkpgFiTbdqqrXLSCGFlrzxBTRWmiDDe/fI8LtBSxQef+3DeC
 Uc+Z5TrnJimUyCHwDfJ1y5mpSy3dmAqwoq4O9bsqiDgezwYurQ1RgEKG3hKWTn75aRIQY
 7DfjDSYWYVtA7BsTI2P8ougvxwQk9XRf7LWrkSZPqFit5TLI5oGK+neMwFrmTE58ow/j2
 eXOjpBCMXFBM+FJf+PS4v85nt4uWqX7bOq3ENNQ9pqbgNaAqVnUg7GerRbkr+g46LAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798351202;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=elxORP33IJ0kQ+lBAY1ymGQxHy/nlnqsCYTke4Z1ROU=;
 b=EUYEe7I1PAnP+A5q3C6k7ndCVpd+k8RVIQ29WjDbITiU6spaNPZWr5oxHVKEv2icOfdG
 JdLdnZ8zXzy1Wi8Ai3D4/TJY4fTHrar/NV0RV48aNU9/LIlK6NOaCR5rN3lmfBUHaEixj
 M80mB1eFF3tVgZSx5DGDJ7xGwNOQ4rouFvyDiTZ33LBvNhU0CXzL1gPmYspLbjGsjSPja
 /lbjk3davwteBjh6FrfQ5GAzRzO2HRbeoOa7ZCs8b+zXnjA20DI+uZ8oPk1sUO3+fnfC5
 b75U7nmWEnvpm1P9Wb7z73xTenstBcIFHS2bt7JE6xnMMAtyf5371RdymJ6muU4xIYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 4291F1F000D9;
 Sun, 27 Dec 2026 06:00:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798351202;
 bh=elxORP33IJ0kQ+lBAY1ymGQxHy/nlnqsCYTke4Z1ROU=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=WU1uA3cpXd5g894ug+0C42EaMKjeQRf478PoCzT83GpCRBAj+OeilGRFZL5qr3RyB
 xKBsqc0O0mW2T0hjv7iXQVNorRtDzuOIHgZRxoUFz9xHCBvcuFdBWazKYL4Ay4gBnQ
 NMR1LklXXUuXnRrel0NMzeUmNTmE4xM2tVZ24xt7Mh00+AHAKaoqw01SXeoG+ChLgK
 gVU1T6ZumlUP6TrHATZbukRIAyc7iy6ocZd0smBfzGubc6HtkroNxhI7lN8bl8fgWF
 Ue1+U+Ri+/a8YDlXgeutPjm5HSEVKomPSkx0CyspOAodn5a/UETKRp5DWlLmaS57w6
 JiHoZ0EZO0ZEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C2EFA57FC5;
 Sun, 27 Dec 2026 06:00:00 +0000 (UTC)
From: Dmitry Bakhmatov via B4 Relay <devnull+desmitry.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] drm/amd/display: Flips that wait for the longest
 frame with VRR
Date: Sun, 27 Dec 2026 10:59:59 +0500
Message-Id: <20261227-amdgpu-vrr-flips-v2-0-973f2eac8335@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NOw6DMBAFr4K2zka2C+Kkyj0iCmOvYSN+ssEiQ
 tw9mPQpR5o3b4NIgSnCo9ggUOLI43CAuhRgWzM0hOwOBiVUKZUq0fSumRZMIaDveIpIWitZmto
 b6+CYTYE8r2fyVf04LvWb7Jw72Wg5zmP4nJ9JZu9PPkkUeCMtpL/XQkvxbHrD3dWOPVT7vn8Bn
 KPhm8IAAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798351200; l=2591;
 i=desmitry@gmail.com; s=20261226; h=from:subject:message-id;
 bh=t6pkhfYZ1xMWG5z7VSOdNUoBi9+8t06dXf3qDuZKUKA=;
 b=zSn6yasH/BZEwwf887eQbhpkQhaKlz+QUwwL5FXVVsLtSTO4kP7TsnDRSbq0wvZFCPzZnqYWn
 +WAZeHYmftDBQQ3Mr/jfFzf0py2UfQwB5PdDS8EftFIf8lf4EnofLMG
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

 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c  | 12 ++++-
 .../amd/display/amdgpu_dm/tests/amdgpu_dm_test.c   | 58 ++++++++++++++++++++++
 .../drm/amd/display/modules/freesync/freesync.c    | 18 +++++--
 3 files changed, 83 insertions(+), 5 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261226-amdgpu-vrr-flips-e88216abfacd

Best regards,
--  
Dmitry Bakhmatov <desmitry@gmail.com>


