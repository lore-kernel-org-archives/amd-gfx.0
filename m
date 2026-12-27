Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD649606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 16:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWcyqu7C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7136110E9F4;
	Sun, 27 Dec 2026 16:58:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98D3D10E9F4;
 Sun, 27 Dec 2026 16:58:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id ACE0360120;
 Sun, 27 Dec 2026 16:58:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798390690;
 b=12lJOugYM+HMsKamDceKe57+oFHsMowsKfEfcZnt13lCaV4pFBQxGQlY9kYKE0cSIv3x
 cDrADiO/aAAvd5ELa5tQFCBmtlClxjbNqvO4P8jbOTKiz6gBekbH0+pNV3tVL3nQIAlpC
 dfo2AFsoyA5BGrbzWhvt3EGlkqOF0WmmrPaGTLPVOjNPUcVXYMgYmuIpbfLljG/fTyA9U
 xkjFwxQSV9c1NMjG6yggErb+737eZvYyyqEea+MS57gaanpFD84uZtwim39C03ZYU02PE
 7JYvoyMBktg6fHcW9tz+aI/kQ4BsTHQcGy7J0A7HPEHBgOk6UpR5Xm7eHLq6vE4itzA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798390690;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=X6ddAVphI3dUdPtMbjR5NUZQIdl8vBcr48VfncvkCSM=;
 b=nM0UUyQbufkPF76N6WqM/qAGmSPpXlGYEMP1t7FXzDMSa74tkgORUHjEMwmkNpKFBhug
 8Z4qWzq25wKjhnK/tjNgzqexdtpNTeWC/2aETc8U1MbvFr/x85gH0nSpAAIFGwLYwZVjp
 fbPFKx42y/4xta6dOTlh7zSoEHPsbxerGL06O+1E6pM8ZYscdn/GmCpq9e9VngpRC97dB
 vAwBWrrHKFyXN6Ohl71R3dmmRRbK3YyjvhDrVTWzg8DzA6hEIZEvJ2ebswufuPPzaDXgH
 n44VuPpVkHEq6GCkIhTQC/EgWPOqoAAjB36jTaD0Cwb49wqLwthJEyE9mY1mXKU3OqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D42781F000D9;
 Sun, 27 Dec 2026 16:58:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798390690;
 bh=X6ddAVphI3dUdPtMbjR5NUZQIdl8vBcr48VfncvkCSM=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=NWcyqu7CHh8ZSaswmkbGgKlO9+138DEaKBH0JvQaWAOCPID81ZmE8ZlKDptsRmmN/
 zI/leo5MPT318+5CfOaTb26aVIG3Xo4/NnRDQ/MWSianYT99/EyHoRbWlNNwICCL+c
 R+449vnFWld9IcI5NWAUu+Z6C8QrnVF3Zad29wkOqm0KVVzZ1efmdrgsC0pfCdmS0o
 o/GrjrFf2B24G6I622wESiVtBk50rqwBHgz2xo1eT/mL6XvJHOjBbKIu060JRP8BEW
 Y0xGtsvndtT7/Qa6wNZG7CdS8AueRjaiKXquWV5N88uK1gDv3AeShau7BIK9t+F/Pr
 uS/Cq/9jSO+hQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 4E0C75815F;
 Sun, 27 Dec 2026 16:58:09 +0000 (UTC)
From: Dmitry Bakhmatov via B4 Relay <devnull+desmitry.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 21:58:09 +0500
Subject: [PATCH] drm/amd/display: Keep the cursor out of an unchanged color
 pipeline
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-amdgpu-cursor-pipeline-v1-1-e45424d17117@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CQAxA4auQrm0iJZHoVYiL+SlYAsOkdYwJ4
 e6OuvwW7+1grMIGt2YH5ZeYbKmiPTUQHi5NjBKrgc50aYl6dGuccsFQ1DbFLJkXSYxX7jsfR9+
 5SFDjrDzK+zce7n9b8TOH5/cGx/EBhPAgHHoAAAA=
X-Change-ID: 20261227-amdgpu-cursor-pipeline-9e73bdfb3ad2
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Hung <alex.hung@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 stable@vger.kernel.org, Dmitry Bakhmatov <desmitry@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798390688; l=3145;
 i=desmitry@gmail.com; s=20261226; h=from:subject:message-id;
 bh=dQNJ4NKNZbGOWK/ZlQHHcsB0uvm006WJL/1tsl6E35w=;
 b=/UpUQF8GfRX4i3/Fk4LgiYqpjNqkprWg82tZl3YCw8UKmGephD61/Y5KqZUl1K4BM4xpadz9g
 LaHFWELbfT/CjfOGjVzbEUUC9OKztHEFdQFn43XYfNEuYuyWu5ueHPT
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

A cursor in native mode goes through the color pipeline of the plane below
it. amdgpu_dm_crtc_get_cursor_mode() therefore picks overlay mode while a
pipeline is active. But dm_plane_color_pipeline_active() only looks at the
colorops in the commit, and userspace doesn't have to add those that it
doesn't change.

So when a hidden cursor is enabled again over such a plane, the mode is
picked anew, the pipeline looks inactive, and the cursor ends up in native
mode. Its colors are wrong until the next commit that touches the pipeline:
with a pipeline that decodes, converts and encodes, its dark parts become
light.

Add the colorops of the planes to the commit before looking at them.

Seen with a compositor that scans out a fullscreen window with a color
pipeline and hides an idle cursor, on a Radeon 880M (DCN 3.5). With this
change, the CRC of the CRTC is the same before the cursor is hidden and
after it is back.

Fixes: d3a549f4df78 ("drm/amd/display: Use overlay cursor when color pipeline is active")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dmitry Bakhmatov <desmitry@gmail.com>
---
Tested on a Lenovo XiaoXin Pro 14 (83LR, Radeon 880M, DCN 3.5, eDP) with
7.4.0. A compositor scans out a fullscreen window with a color pipeline,
and the cursor is hidden and shown again eight times. The CRC of the CRTC
with the cursor was the same all eight times. Without the change I only saw the light cursor by eye and
have no CRC of it.

Only the cursor over the primary plane was tested, not with overlay planes
or on other generations of DCN.

KUnit tests of amdgpu_dm on a79543c10b2: they pass and fail as without the
change.

Investigated and written with the help of Claude Code (Claude Opus 5.6).
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_cursor.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_cursor.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_cursor.c
index 7c66aef3c8..adc2a52e63 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_cursor.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_cursor.c
@@ -403,6 +403,22 @@ int amdgpu_dm_crtc_get_cursor_mode(struct amdgpu_device *adev,
 	if (!cursor_state->fb)
 		return 0;
 
+	/* A commit only contains the colorops that userspace has touched. Add the
+	 * others, or a pipeline that has been active before looks inactive and a
+	 * native cursor goes through it.
+	 */
+	for_each_new_plane_in_state(state, plane, plane_state, i) {
+		int ret;
+
+		if ((drm_plane_mask(plane) & crtc_state->plane_mask) == 0 ||
+		    !plane_state->color_pipeline)
+			continue;
+
+		ret = drm_atomic_add_affected_colorops(state, plane);
+		if (ret)
+			return ret;
+	}
+
 	/* For all planes in descending z-order (all of which are below cursor
 	 * as per zpos definitions), check their scaling and format
 	 */

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-amdgpu-cursor-pipeline-9e73bdfb3ad2

Best regards,
--  
Dmitry Bakhmatov <desmitry@gmail.com>


