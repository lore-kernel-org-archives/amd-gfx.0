Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E585606A325
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 16:32:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pql+Gx20
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 06A1E10E03F;
	Sat, 12 Dec 2026 16:32:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D5FDC10E56F;
 Sat, 12 Dec 2026 16:31:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 17C86601FB;
 Sat, 12 Dec 2026 16:31:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797093116;
 b=hFdfB+MzPDueOaRDKqB+m8d6y0f5tSpduNhB/XpXTnZaoQJwfIvu5dRk/MUCv0cAOM3o
 k7OkIoE7K1kyWCDLIiHDfINTsXwWFJOBNxt0hoiGCNgOHIWPmM6Pqw9i5Artw4jo4kOZ3
 mHqhUm9N3XWgV8GgTn4JJNgFay7rqKJ6vU/IyXKz0FCHhMhJZ8JZEMpExZNPQBd8y2z/6
 QV6M7kWWYJ+8c6C/JIhu8d53OWIRK13cSxeptzrYeIfg4RCQS1yq7S2ij7dyyIGEoyRuv
 o8gpCu3xr6hNtIwl5XDhgY0QFwg63QibIOsRkoydZXPSQ3Dz4rwwoJOh/e4mU5q0ndQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797093116;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=4tnPqKsjdvySAeg3/aBCiD+o6vVu5j/XU0op+AB5Fo8=;
 b=vUu33TYH+cSfVT9di7VZgfV5NQBpvtVgCZMhE3zOF5cY8MVng6VwEYKMNX28iJwmUC4d
 W7bnZZUeJFytQyWSsqg/CLlTy3Nt8jjc7BQllOQJqEkUlEIF9BnaI9J2osS7dgQeC/QMF
 +6PTkJYU1vxHwtULPdVaaOw4ilphCwn6GN+1QFNIq4JGPjt6uU9QzElf1I+CRgrkrdTxL
 DVAO6FNf9ZNB4peQTkqNtzvs3XALlzV+S5C1jy/Cbb/VpT/si+inpa9Nj1VbhBOjY5/Uk
 VmBELwGOWtR745jDQ+vwThKyYRBjAd3fu8xmopgjmv1al1t9SCDk9B4ls3U90EAkOUg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 47FBD1F00936;
 Sat, 12 Dec 2026 16:31:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797093116;
 bh=4tnPqKsjdvySAeg3/aBCiD+o6vVu5j/XU0op+AB5Fo8=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=Pql+Gx20210aJ+m/xXCCl53/mZtdOC+7dSTPVdC+F6vMtWgwCB2RjyUqENpi0NKBX
 cUr/3JFmLmu/khEr0WpxVgOXmTX46KGp2+MTOk8dok6/Aq8iYAgApXBZiYUX83ZS9M
 uefaGDi3MhIvzi/Ay+HcDfN6emnOblrf7vcR0wLrstN47G84Z3rEdpvYnk05awRqRN
 mT8N+FfrOAPRbOVwCDf8fhv93nNCvTJopXy4eBtm8CFgo9SeyjWD3FkQK4LtFrLy+T
 YqO/53ojOufoOeMk88xCQRanHjKJINoGFyUWnpKBmzs9roDa74jDn4uvrMJrJsvq++
 W4JHKAyBHNleA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 9A0CF52F86;
 Sat, 12 Dec 2026 16:31:55 +0000 (UTC)
From: Joshua Horne via B4 Relay <devnull+hornejd.etsu.edu@kernel.org>
Subject: [PATCH 0/2] drm/amd/display: stop advertising 64 bpp formats on
 DCE 11.0
Date: Sat, 12 Dec 2026 11:29:31 -0500
Message-Id: <20261212-dce11-64bpp-v1-0-ffb9ccb42dd4@etsu.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrDVpq2lxFbGgHYwFTYtIxN0Vy
 7f4/4KIgTBCnV0Q8KBI65Ig8gzs1C0jMnLJILnUQnLNnEUhmFa996yqOm6cKpwtDaTCBxzo/G5
 N+zvu/Yx2exdw3w+1C/rMbwAAAA==
X-Change-ID: 20261206-dce11-64bpp-99a07d43dc87
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>, 
 Mario Kleiner <mario.kleiner.de@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Joshua Horne <hornejd@etsu.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797093115; l=2245;
 i=hornejd@etsu.edu; s=20261109; h=from:subject:message-id;
 bh=pty39p8KNrcOdwWwPtScGmzRiFynlTW/mBWNKCIRbNo=;
 b=w8ttHZG/DJmiPbTgVFC9EvxNACUSR12SzTjXklNzJJb9o1W3koRALcphwAQlH1HDW3htaWRfW
 6DuSPfR2kD9C/OcxRUBP/0HQ5JipwPcj/dfAI+GZeq2Qz7ZWeIrayy0
X-Developer-Key: i=hornejd@etsu.edu; a=ed25519;
 pk=HNOtiwerBbrJhfhzLHLxj3GDsUH9udRXflqnaI8sQmQ=
X-Endpoint-Received: by B4 Relay for hornejd@etsu.edu/20261109 with
 auth_id=1469
X-Original-From: Joshua Horne <hornejd@etsu.edu>
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: hornejd@etsu.edu
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Carrizo (DCE 11.0), the 16 bpc unorm formats and fp16 are accepted by
KMS on the primary planes but scanned out with wrong colors, or as a
black screen for XRGB16161616F and ARGB16161616F. Userspace that picks
one of them gets a wrong picture. Changing the plane registers from
debugfs gave no correct output (details in patch 1), so this series
stops advertising the 64 bpp formats on DCE 11.0. The 8 and 10 bpc
formats are unchanged.

Patch 1 turns fp16 off in the DCE 11.0 plane cap. Patch 2 skips the
16 bpc unorm formats in amdgpu_dm_plane_get_plane_formats() when the
DCE version is 11.0, since dc_plane_cap has no field for them. The two
patches do not depend on each other. If a plane cap field for the
16 bpc unorm formats is preferred, I can redo patch 2 that way; it
would have to be set in every DCE and DCN resource file.

Tested on an A10-8700P (ASUS X555DA) with an eDP panel, on v7.4-rc3 with
the series applied: the primary planes list no 64 bpp format, AddFB2
refuses them, XRGB8888 output gives the same CRTC CRCs as before, and
the amdgpu_dm_plane KUnit tests and the plane init tests in amdgpu_dm
pass. The run had KASAN, lockdep and kmemleak enabled and showed no
reports from the code the series changes. All eight 64 bpp formats were
tested for colors before the series. Only display pipe 0 was driven; the
other pipes and Stoney are untested.

I used an AI coding assistant (Claude Code) for this series. It wrote
the code, the commit messages and a draft of this letter, and wrote
and ran the test scripts on my hardware. I reviewed the series and the
test results, and I am responsible for it.

---
Joshua Horne (2):
      drm/amd/display: stop advertising fp16 on DCE 11.0
      drm/amd/display: do not advertise 16 bpc unorm formats on DCE 11.0

 .../drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c    | 12 ++++++++---
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_plane.h    |  3 ++-
 .../display/amdgpu_dm/tests/amdgpu_dm_plane_test.c | 24 +++++++++++++++-------
 .../display/dc/resource/dce110/dce110_resource.c   |  2 +-
 4 files changed, 29 insertions(+), 12 deletions(-)
---
base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
change-id: 20261206-dce11-64bpp-99a07d43dc87


