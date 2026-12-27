Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB40606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 18:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ja3AN4nd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 778F910EB04;
	Sun, 27 Dec 2026 18:00:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF50A10EAF4;
 Sun, 27 Dec 2026 18:00:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 31A0F60CC0;
 Sun, 27 Dec 2026 18:00:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798394404;
 b=U/w9omkH+ZyKefXNOMSiEhQ7zwUJSDvBxyVdrvLWae72gxsASNUXQ+yNy+/XP3Y2S60q
 EjLggLfIwH9WJAxTxsYvkmivYekY8HUpsK/Stl0AshU3EgrPM+HnQRDVDNVP6cD+Aw/wT
 pIHXHOnC0j0uG6bKIadui+KGx7xDrwUi/ywoE3nGetm7QfAR+f0ilaCxGtgUz9IIgB2R2
 olSQD3RQ5YY48bgeabpZIHmsCQWu2dVvZ6q9ee70pmqWBoVibmkr74VFxXdUcYJDVo1MX
 BkJBvZ4sDxXZLEin12hAtDf66n5Nmg6kGXkypKpgA1i2HPzc8/ZKtZ2FnNDEzu/gsHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798394404;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=ZPFjGLCCo9TW3yZtnnDcXFr+Gt7XR18j9aNix3Zrfek=;
 b=IOU2o5tIpQa1SMNV26ytMXwqlNZi3UK/iHmtegD6v6yqaAHHfLLe8v+M0Fhto95Enir/
 jGPuagmuJNK1H8vY+kSoNe966u2h5siOxRVD7n3TnOYwuHOkwcgj8XVwx18vZp0wG706D
 Nn2wEVRmIp83pSBhmI2uxRtfxnGnuzLDoyF5U7ekRU/csN18TckkHKcsHMBiXahWYZP8r
 d0PGs3gQY7GvEh3a/8oFqNetUBJAPjSF9uXT4g5L0BRVyzEPpyl7IiW+znLk8GueUJ8th
 REha+VzIe3MjASpccYDat0q94L02ILnfcXdVodnCf3FCz+AbxJQ9Wspxwq9YKkWli8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 530D41F000DA;
 Sun, 27 Dec 2026 18:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798394404;
 bh=ZPFjGLCCo9TW3yZtnnDcXFr+Gt7XR18j9aNix3Zrfek=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=ja3AN4ndZpz9vxwwds42P07XR6mA/DjbgPEMK34vN6f0rtFlWml/7pJubkcHMEE8m
 c8UlCXh0j2PWIsTDzF4ilX/wyYHDNcbl/7upJ8RdCowTtwZ9citYtUZ4oicv0lopgA
 BdLVwCwA9nUVGuuSZTRFWhCyXkSzciU+kqzsSfmvNGACx0HgOIKq/+eoxQuIQTldk2
 p9h9Nvd8b4J086HDrpjuFTF4defnHkSwOZXYKjMNp6L1WRS6mHAmmN0Nn5D9m63L7s
 +ZPCjbNRqPwMBspyUOlyW7KHMlinsam7n4QR928puJ1N2tE79cUTg5VCvWEs0gN+kF
 wzfcZsjvztOdQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id CDC365817F;
 Sun, 27 Dec 2026 18:00:03 +0000 (UTC)
From: Dmitry Bakhmatov via B4 Relay <devnull+desmitry.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 23:00:03 +0500
Subject: [PATCH v6 1/3] drm/amdgpu: Don't cut the scanout position to 13 bits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-amdgpu-vrr-flips-v6-1-d87f29110c78@gmail.com>
References: <20261227-amdgpu-vrr-flips-v6-0-d87f29110c78@gmail.com>
In-Reply-To: <20261227-amdgpu-vrr-flips-v6-0-d87f29110c78@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798394402; l=1981;
 i=desmitry@gmail.com; s=20261226; h=from:subject:message-id;
 bh=hylkIa0kptBOwzC2wItLwKRF2AaO59gFFWSB4TkSyuQ=;
 b=fWRPiG4wt/cJn/zpPjEm44fCc2b56QR6uLFxlSvutLbYLhZNpt6xjGfkPCm1xOr1ACiIxePMF
 WqflV2wfJPWBTwydeBYG9mUqnIh1JBM0m42B85Z/MzJTp2591PSxRIz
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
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

Found by sashiko in a review of the next patch, which needs it. I could
only compile it: the longest frame of my display has 7680 lines.

Fixes: d38ceaf99ed0 ("drm/amdgpu: add core driver (v4)")
Cc: stable@vger.kernel.org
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


