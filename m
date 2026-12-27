Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4E2606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 16:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGeVoyVh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62E5310E9FC;
	Sun, 27 Dec 2026 16:55:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C772210EA03;
 Sun, 27 Dec 2026 16:55:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A38ED40648;
 Sun, 27 Dec 2026 16:55:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798390522;
 b=dGWOLLJowHsDN+PozOjaEOt5FSkk+X0ppfZpa4SuLN8wM0TWsepByxIEakJwP9jFyPME
 Z68y8buVNzu+CRl/brqx48r2EV1n/lYtAqVb5D0H4PtYXJ31fAyL4vF0IIflK6H5pqUjW
 ZWUQCshvH7dZcfGTBhgplWRoM5CDNKmylx7FRevChFWmI8Xt9SQh+rNha2TCISUq234m4
 /903Yi1crdjqxM8xgUAqfe6XPXRJpjzpDuwedfef6ydAJUDs0HHSWBczooht98uHvEOmr
 zzFgg/D4JGLckR0t4AD3uZN7Ebm2eJ+1ZkRyHgrPXjU9HFORtSnlgztFxxgXHA0BVow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798390522;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=eZ+wzQjBJVFIKfAHcYyzQpLn1aIhvpnhWmWH3fynGVc=;
 b=fd+r6vMRN/Rh+MnvietztoKKx1YizhULeJK4nj4QgD2ZznyBqt7U3mosmw/X391/fa4B
 r6obnpz9IZKCKS44M6jHXRh53Zm2Gq+6/AH/cznibN4e6+yMvW+QHHax0IA3HhfLXFnYo
 qlUpd7RfAcM+5NaRVsU1/oRVuXYYN9Gm8eQuq1nqTjU9FTqTkypv4pQELCdDMY9rFLhv4
 X3/m4TRXPTrrEShdcFmDhuKa7Uz0rY7MmBRuRqzNM5A2VyWpsxwUEoUf6HmW4ivKA6m1N
 DxWIFm88y6NpWBDejRgwlHAYB9sygvhlt/hCo0Sg435yuceDFLjEX4mEE7rO6aTIJeg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 80AEB1F000DC;
 Sun, 27 Dec 2026 16:55:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798390522;
 bh=eZ+wzQjBJVFIKfAHcYyzQpLn1aIhvpnhWmWH3fynGVc=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=IGeVoyVhJeKyWuGP9rtWw//ARS4NEwAdO7ANV8THmZIp+/PdR3kh5bJotokbeLZvu
 38980b/PhNM/YfffIBFRiS7Mo5/DMMG1Wuvq66pcnSd7qO/IgHWDmFuDqpw0Unz7AC
 AXaxtflu9LLBwbwTzKzgocMEDa20s7ZOTQIn8yVtAXT4TyBA/1lQoMuk0XwN5PZLbh
 vChkJTg8jLo9gob+nmsc/Pd4VTsL0RPRGgU8hZEShZn8afetaa77Qn0zAFQeHmKeXl
 I6McpPtzXFLyHvD2QagqANFIypi/9ciRlNTCHuiu/kA6wSrvF9MqQEjXeO6llw1rty
 ANlxlAao3F2Dw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id EBF2C5816A;
 Sun, 27 Dec 2026 16:55:20 +0000 (UTC)
From: Dmitry Bakhmatov via B4 Relay <devnull+desmitry.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 21:55:21 +0500
Subject: [PATCH v5 3/3] drm/amdgpu: Don't cut the scanout position to 13 bits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-amdgpu-vrr-flips-v5-3-9562975b0fbe@gmail.com>
References: <20261227-amdgpu-vrr-flips-v5-0-9562975b0fbe@gmail.com>
In-Reply-To: <20261227-amdgpu-vrr-flips-v5-0-9562975b0fbe@gmail.com>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Matthew Schwartz <matthew.schwartz@linux.dev>, 
 "Mario Limonciello (AMD)" <superm1@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 Dmitry Bakhmatov <desmitry@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798390519; l=1953;
 i=desmitry@gmail.com; s=20261226; h=from:subject:message-id;
 bh=yumesrL+M3a8fTLmQgjgmy/72mzriuRQRkwPLHwDFqU=;
 b=jEn6wLRkjoMqSnILUM0N6YKPjiPXBjwEn70oXr+G4Thi66ZHH7kSJ0E3ht9/iu5CABNZ9e3RZ
 RQVyrjEkCt4A36jAOLhIJvOl9VK2J+36b2D/xauFH1t6e7ae5fCZfVM
X-Developer-Key: i=desmitry@gmail.com; a=ed25519;
 pk=lJv59z4AIW1AfI0D9dlxK1pliw24aDiWFTmi63+OrQI=
X-Endpoint-Received: by B4 Relay for desmitry@gmail.com/20261226 with
 auth_id=2000
X-Original-From: Dmitry Bakhmatov <desmitry@gmail.com>
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dmitry Bakhmatov <desmitry@gmail.com>

DCN counts the lines with 15 bits, and a frame that VRR stretches can have
more than 8191 of them: 3840x2160 at 240 Hz has over 11000 at 48 Hz. But
amdgpu_display_get_crtc_scanoutpos() takes only 13 bits, the width of the
registers in old versions of DCE. Line 9000 is read as line 808, as if the
picture was being sent. The vblank counter goes back by one then, and a
flip that comes too late to end the front porch is not throttled.

All positions come from dm_crtc_get_scanoutpos() now, which packs two
values of 16 bits. Take all the bits.

Found by sashiko in a review of the first patch of this series. I could
only compile it: the longest frame of my display has 7680 lines.

Fixes: d38ceaf99ed0 ("drm/amdgpu: add core driver (v4)")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dmitry Bakhmatov <desmitry@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_display.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_display.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_display.c
index 2a54ca66c7..1d8cd66f97 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_display.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_display.c
@@ -1208,15 +1208,15 @@ int amdgpu_display_get_crtc_scanoutpos(struct drm_device *dev,
 	/* preempt_enable_rt() should go right here in PREEMPT_RT patchset. */
 
 	/* Decode into vertical and horizontal scanout position. */
-	*vpos = position & 0x1fff;
-	*hpos = (position >> 16) & 0x1fff;
+	*vpos = position & 0xffff;
+	*hpos = position >> 16;
 
 	/* Valid vblank area boundaries from gpu retrieved? */
 	if (vbl > 0) {
 		/* Yes: Decode. */
 		ret |= DRM_SCANOUTPOS_ACCURATE;
-		vbl_start = vbl & 0x1fff;
-		vbl_end = (vbl >> 16) & 0x1fff;
+		vbl_start = vbl & 0xffff;
+		vbl_end = vbl >> 16;
 	} else {
 		/* No: Fake something reasonable which gives at least ok results. */
 		vbl_start = mode->crtc_vdisplay;

-- 
2.56.1


