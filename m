Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07FFF606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 16:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eMc7AVeT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 637FE10EA03;
	Sun, 27 Dec 2026 16:55:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F1CEE10E9FC;
 Sun, 27 Dec 2026 16:55:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 912124241D;
 Sun, 27 Dec 2026 16:55:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798390521;
 b=0Fb3lch/tkd6V2wQLOVQw7JNo2mdB6f4fsCzqfvdnzRe2Ln2uNu4YfWGFpw2emNG3rR0
 8y+RSytHD2+l6ARy16TLsSgdU9uQNRoz3VHPjKw+UoSuQrEmCIUOdw+rDqU7qFLPZIrZt
 VmOQ+Y1d3UqyulAiRFIvAUhhjUx+M0eos72Ufaun3btRhmtqZQGYcZUVzbMEYFAPu3g2d
 h1bSnOVxqKFHEmacWeE6V7WZDkVef4WMj1OcpFEBrsKGAc27gNEIA5GjLd47tqwhJ6cHg
 bNh2S9JiUKv6eVLJjrroW3rgPMr3ggkHlIeSpurWFPD8UF70yPknot70XpQ4+n7OF8w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798390521;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=pESPo8M5SIcrGOOs26qzCcqp2n9+BlcYUJJMQhUKb1w=;
 b=a5d95M7eQVOOVnc62xSyRl04U9v/q0hEngZoFzMXP0C6J31QVBxUkLuyM5W58BJDwVyg
 5TRfnQQAYN4K8QTZ7h0emEG6qfiMWg8+rOE1sn6mabKi03JOKiN/nYQuRjcXKWOYzb+ZL
 Ws3XUUSuLZvzKza+4enf1TdCad2FG47wae5CAHyRHaZxBxnYjSOiMCO5vGXYKnLFILT2E
 j8HKQZ/FrICT0lAhAjafJwk8+1Ee1PEp+3xhXdWsph1350C8U2XjrFT9wsSuz8vBE1uYq
 AD+eBYzELnt04awFeBdNnvDbYx6TKsTce+BPcLlcoRkLxj1ZpUxk8oxSsGNGWapXSrA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id B5BE71F000DA;
 Sun, 27 Dec 2026 16:55:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798390521;
 bh=pESPo8M5SIcrGOOs26qzCcqp2n9+BlcYUJJMQhUKb1w=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=eMc7AVeTw9ByD1nJa1YDRkbtl2uXE3LUiuQ9ZBoiH49aIQjP01QiGZhvOK+rOnrrs
 sHFHSrVJ4mUcJ3SMjpaHgLe//KE4AVzqgWWpHapT+Okn1LUTAT42rlwcJGgKvC7fR0
 Ls2+Te2Ury2Z7CELKzstt03ZEh4c5cuqbbrXZyY2HiXiP49Iok9bLWS62tr5hF+pev
 onyO/2EUvYmrWq77lpbq3x3NiQsA9ZH3pFB3wSRidPXH2508m5U4Y1QXSHcilpjnYI
 bXZWiSbUnG/51YpepOIm+X+LTaDb2lRU81BrU9tEDafkL56SjXswBfPAcxccqRA32s
 xyOq6vyU7xXVA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 0B33558162;
 Sun, 27 Dec 2026 16:55:20 +0000 (UTC)
From: Dmitry Bakhmatov via B4 Relay <devnull+desmitry.gmail.com@kernel.org>
Subject: [PATCH v5 0/3] drm/amd/display: Flips that wait for the longest
 frame with VRR
Date: Sun, 27 Dec 2026 21:55:18 +0500
Message-Id: <20261227-amdgpu-vrr-flips-v5-0-9562975b0fbe@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XPwYrCMBAG4FeRnM2STGo78eR7iIdpOqkRa0uiw
 UX67pu6F5FlPf7wz/czD5E4Bk5iu3qIyDmkMF5K2KxXwh3p0rMMXckCFNQaoJY0dP10kzlG6c9
 hSpIRQdfUenKdKGdTZB/uT3J/+M3p1p7YXRdnaRxDuo7x+7mZ9dL7h89aKtkwKu1tq1CrXT9QO
 H+5cRALn+EVaP4AoAC2MR6YHBqzeQfMJ8AUAKuWHVprXIfvQPUJqApAaEk3VJ7w8ArM8/wD7mK
 NZIUBAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798390519; l=6228;
 i=desmitry@gmail.com; s=20261226; h=from:subject:message-id;
 bh=PkK2edrkzOGoc9ZF/e6RXCHPC3GTdc6smlmP1Sismow=;
 b=jlBWgvvRYDyIeGCUSMdK19wpmYBdrixdbnat+pu7IGMsWT/1IcvC6fPOcBamQgxN5X5SrQwtx
 myDINFOmUb5AmqN7jVDiKyYjRSI5x6ME0j9P3MmNRcIu864vGPRZvKU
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

The third patch is about frames with more than 8191 lines.

Tested with 7.4.0 on a Lenovo XiaoXin Pro 14 (83LR, Radeon 880M, DCN 3.5,
eDP 2880x1800, 30-120 Hz), some of it also with the sync near the end of
the blanking, as in CVT-RB2. A small program is the DRM master, flips
between black buffers at given moments and compares the timestamps of the
flip events. It can be shared.

Flips that were shown only after the longest frame:

  0 to 4 ms after the event of the flip before            2 of 10920
  after a pause, around the switch of VRR, and on the
  event of a vblank                                        0 of 4500
  0 to 1 ms after an immediate flip in the front porch     0 of 3600
  0 to 12 ms after an immediate flip during the picture   10 of 1400
  0 to 4 ms after a move of an overlay cursor             12 of 1500

Without the patches, 107 of 280 flips got stuck that came 0 and 50 us after
the event of the flip before. The two in the first row are from one of
three runs, right after a boot, and took 21 and 33 ms; I have not found out
why. The last two rows are what the first patch leaves open. That could be
closed without any waiting: if a flip is still pending at VUPDATE, the
interrupt handler could let the next frame end early, by v_total_max =
v_total_min or by another manual trigger as soon as the picture has begun.
I have not tried it, and can do so if you prefer that to the wait.

KUnit tests of amdgpu_dm: the new one passes, the others pass and fail with
and without the patches alike. Built as modules, they link.

Not tested: other generations of DCN, DCE, external displays, and the third
patch on a display that needs it.

Investigated and written with the help of Claude Code (Claude Opus 5.6).

---
Changes in v5, all found by sashiko:
- 1/3: Read the vblank counter and the position in one loop. That takes
  about a third of the register reads, also for immediate flips.
- 1/3: Forget the recorded VUPDATE when VRR is switched on and at a
  modeset, so that the first flip after a modeset isn't checked against an
  old one.
- 1/3: Don't wait in a front porch that is stretched already, which could
  take the whole timeout when VRR was switched on.
- 1/3: Take the front porch from the timing of the stream.
- 2/3: No change in the code. Measured again: 8 of 700 first flips after a
  pause took more than 9.5 ms.
- 3/3: Add the Fixes tag.
- Link to v4: https://patch.msgid.link/20261227-amdgpu-vrr-flips-v4-0-a89a17af9bf2@gmail.com

Changes in v4:
- 1/3: Wait in one place, right before programming, with dc_lock held and
  not longer than the shortest frame takes. The interrupt handler only
  records the VUPDATE, without a lock and only while VRR is active.
- 1/3: Record the vblank whose front porch a flip ends when the flip is
  programmed, not when its event is sent. This covers what sashiko-bot
  found in v3: full updates, a commit that is preempted, and updates of an
  overlay cursor, which have no event.
- 1/3: Do that for flips during the picture as well. v3 missed them: an
  ordinary flip in the vblank after one got stuck.
- 2/3: No change in the code, measured again.
- 3/3: New, also found by sashiko.
- Link to v3: https://patch.msgid.link/20261227-amdgpu-vrr-flips-v3-0-84bec8993cd8@gmail.com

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
Dmitry Bakhmatov (3):
      drm/amd/display: Restore flip throttling with VRR on DCN
      drm/amd/display: Let a flip end a BTR frame early
      drm/amdgpu: Don't cut the scanout position to 13 bits

 drivers/gpu/drm/amd/amdgpu/amdgpu_display.c        |  8 +-
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c  | 85 ++++++++++++++++++++++
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c  | 12 +++
 .../amd/display/amdgpu_dm/amdgpu_dm_irq_params.h   |  4 +
 .../amd/display/amdgpu_dm/tests/amdgpu_dm_test.c   | 58 +++++++++++++++
 .../drm/amd/display/modules/freesync/freesync.c    | 18 ++++-
 6 files changed, 177 insertions(+), 8 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261226-amdgpu-vrr-flips-e88216abfacd

Best regards,
--  
Dmitry Bakhmatov <desmitry@gmail.com>


