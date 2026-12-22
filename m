Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA8C0606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 19:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VlvpbBo4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E35210FC54;
	Tue, 22 Dec 2026 19:29:00 +0000 (UTC)
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3372810EF44
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 17:52:04 +0000 (UTC)
Received: by mail-dy2-f5.google.com with SMTP id
 5a478bee46e88-38ac0bf9bbfso420301eec.0
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 09:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797961923; x=1798566723; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=d74AnfPQXbDLTogpRgM6Dqe7HbShCTo4emQPrbVzh1g=;
 b=VlvpbBo4MiAXWrj5vzDH7Stv4OXNk0rH9RfQkz0B6Au7+4e/moW4lCuUmUNyvjUZG9
 ULSTvMlJsyUvNJRDuQP6OVhCX2swMT2UZCcp/phXiGQvxb8IIfP58kYq3XNizMHAOYG0
 1QK5TSg2jD78mssLuAK6ndJF4nGlef+q99Ne3Q6YCfDtTcw+SDlr9RJG9et/E0ya7q4p
 xkS1EViPLnIiajq9ODBkDk6kDVCo5ce0NIeq1qxMPW9NoAyN2CK7PvNQSsKwT4+xkpaj
 j7rKp0jcUBsFysMtLdOfc4daYvrFcnUW87A7gWvuvROGyaWku91Hp7riAsHR9O1R5sOO
 T9Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797961923; x=1798566723;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=d74AnfPQXbDLTogpRgM6Dqe7HbShCTo4emQPrbVzh1g=;
 b=iIcY+YviUPPxLj2S2Iknc3ZxsN2d5qXDvLDWaULvYJNPeaMStPDBIAEaXdOa32gwfQ
 rWr5xHAmsBzJRvqlcbNDjRr2ypMExZvdlf+Os2VypZo08CC9zeivcOIFfmfDEzUvjo6U
 +5Dz6V1CMfpQBqoA327fqNiWSlJhlI0+jhzlXjzPKwzX68MMmEZ80DxKFhPYV/bgKYQT
 CSHB+ru1b+mH1QzpnrbE1+qS/2Kh9N36zetXjzmmPTjgr5zzb1QAIj+c+VhfrNiHt5r4
 Q2yV42MRkB6r2o8ZyBUlnLsnj7whAswQZndOib3EmoXUpVwDcP8KlgRijEJ/GdmIJ0zN
 4tVg==
X-Forwarded-Encrypted: i=1;
 AL+hErFec9zO55R1vcZ6PQGLDktJ7jYm6R9Vw59eeZ52PrWHNQiixnKSWHek1e99PctKxpnaohNclWF+@lists.freedesktop.org
X-Gm-Message-State: AB4q+uESuU+lxQd2Nq3SRy3PKU4zb2CY/3uyBjCzEe7tRod0rKEYktRr
 ts3NhK/ZapVM9lDQVcW8IsnSU8YFh35po+I47+KHGfvSJEkENN9DdFo=
X-Gm-Gg: AZFdTZfkqRiLOQ8zT1bCBhpO2VRruQAytKyQMPkjFVpmJJmMFJE1b6NyaiNsAir0OT8
 4NIwUeVGgkyWefvNNUnxTm2AnQr0YI3c4YANrzqdAnsn7EuP9MIsltVRJY/I6QqqjyQMYtDqH+G
 YVL4p++ziLy6tMBBmpUW3ZEqZU3xVUEoKxLOfJ2VoJShXXFx/LDfJyQzw2Mddp5+qV4Dv6h1wUR
 Cf4paC5baioB4bMgviRFUYZW6UN3MfHxjmCC9nrJcEloO2pWQiJCARy7EBM7v+BXn+ZZsiL6FPC
 P/327GgMnDG5QzxwIqfr/V9+PbNgDz83R5QQ0qoABfB9ssL/s16uFm6mGL7nKZtwW4Wr7kAIJCB
 c4tGGKzzhHLNc0kfrgO68Cuh25r04+V+lCbcYDJT6AyH+eNBaq6gtCDM3fdlte29edIl5vcKJdo
 iVpCr8TiKH0c+SvWHNl5MGZmA8pPq3t70Dk9HynJy5Wb/EXrFO0HuvX8G2SpJ499l1by9yQHYpE
 oljOJQWmpT4u1T0sZhchFBm9nrUSN2VF8Dr3J5XD9Hyfbtk9iirPmUVB5ip2l0s/6VKuugjEqnm
 5z4pZ4xFapLR7CxZPUkpOLPvQwCtag76sfbxI1F6qGpM5B365qMxN+TCCncRfuc=
X-Received: by 2002:a05:7300:2207:b0:38a:b255:3ca6 with SMTP id
 5a478bee46e88-38b18205e59mr3773176eec.10.1797961923410; 
 Tue, 22 Dec 2026 09:52:03 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:40::2a5:84])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38adaa0ad4fsm9441980eec.15.2026.12.22.09.51.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:52:03 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Rodrigo Siqueira <siqueira@igalia.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Alex Hung <alex.hung@amd.com>,
 Takashi Iwai <tiwai@suse.de>, Fangzhi Zuo <Jerry.Zuo@amd.com>,
 Simon Ser <contact@emersion.fr>, Daniel Stone <daniels@collabora.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
 stable@vger.kernel.org
Subject: [PATCH 2/4] drm/amd/display: Clean up the plane when color pipeline
 init fails
Date: Tue, 22 Dec 2026 23:19:25 +0530
Message-ID: <20261222175049.1212607-3-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
References: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 22 Dec 2026 19:28:51 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When dm_plane_init_colorops() fails, amdgpu_dm_plane_init() returns
without undoing drm_universal_plane_init(). initialize_plane() then frees
the plane while it is still on the device's plane list. The failed probe
later walks that list: drm_atomic_helper_shutdown() locks the freed
plane, and drm_mode_config_cleanup() calls its destroy hook. The latter
is what KUnit hits:

  BUG: KASAN: slab-use-after-free in drm_mode_config_cleanup+0x9db/0xb40

Call drm_plane_cleanup() on that path.

This needs an allocation failure while the driver loads. It was
reproduced in KUnit with failslab and KASAN. Not tested on AMD hardware.

Fixes: 71bcae3e7a8c ("drm/amd/display: Add bypass COLOR PIPELINE")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-c73cfe01-2981-40a4-9f20-42eb58a1bc98
Cc: stable@vger.kernel.org
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c
index db07b6d9110c7..4486d4234ce91 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c
@@ -2324,8 +2324,10 @@ int amdgpu_dm_plane_init(struct amdgpu_display_manager *dm,
 	dm_atomic_plane_attach_color_mgmt_properties(dm, plane);
 #else
 	res = dm_plane_init_colorops(plane);
-	if (res)
+	if (res) {
+		drm_plane_cleanup(plane);
 		return res;
+	}
 #endif
 
 	/* Create (reset) the plane state */
-- 
2.43.0

