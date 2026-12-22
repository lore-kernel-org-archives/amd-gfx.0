Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 751CC606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 19:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LzErs9Dl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC4C310E29F;
	Tue, 22 Dec 2026 19:28:51 +0000 (UTC)
Received: from mail-dl2-f6.google.com (mail-dl2-f6.google.com [74.125.229.134])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B52788D18
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 17:51:48 +0000 (UTC)
Received: by mail-dl2-f6.google.com with SMTP id
 a92af1059eb24-1397ad3d891so281030c88.0
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 09:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797961907; x=1798566707; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=0V8dCQKHDDyDFlR7CKen5xGXbSTSugMionxEyHJbWRs=;
 b=LzErs9Dl29m6TzfJ1eIiQ589VGgXmEyiHoG7HyYDU77Yb8OfXDMf7BrzMrjP2S4zKa
 0F30rRTVciKT6mC6uR+HXIFFOnPzHwJXJcqQPwXK5/HdK0Wjg8dQ6ca/zBFgH5kmctlB
 auk7ytyQg1yzJh1JhoaUDy6T0jc60c2nN/8MRP1laEbOo8VY7c30Q2Duo3MdH6hOrLQy
 rC6Xo9miOZTHp2I7v3B4WCG6yeIbsvuUHYwe4kQ4fz0oHv183f0+RXL/mTIh2uQsKxk4
 mv/Md3LR0Bq6Ak1HEsk3iWhH4tFzmxR15+4UzJutdIsLKimu6W7X9X6CNvazBWaYMc9G
 4dDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797961907; x=1798566707;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0V8dCQKHDDyDFlR7CKen5xGXbSTSugMionxEyHJbWRs=;
 b=zJZSneL+DqZgmy5UP6g6QWoMRL0rDxilaIZPTKDmnF8ECx1fVzN8EyAfpzQ6ffskQO
 dYI6xMzVu88XK+GgHfK0H+lEXWC4CDsQSoe6Xd1y0CKX9kHYx3QievTbay4VwPDHmB0Y
 2J+k2VzYgi7LF6/uKKOrV/8UMfnI6suAk49IbQHLlQrdK3IbJ0Kq7YBif/tnn9nrpPlQ
 IBlxy/lh7wytCurMLmifZHzINRpw4f0GguYkZzbLfWHLQOMc54REzw7joCjnt8XgAm3P
 1+XRUsRyT/WHGLZ8Dv/Lx6sAm0S9SJGN8K1trB5zWLLUkgJWamGNz5DdqZPVL/7mJzPk
 POrQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFWmBF7h53gw8+fkzT3hl1sROWwvAArt/mluPeKFggGXCeVLgWX5ew7e2UVeJ917N5ztYjm60mC@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGQabatEsP8i4gQpQX2wM29nINrJrnfcMR0xHtGeCviZG8MMDUC
 VPMAlghUFPnKO5dXGR06GHOoUOEbdDRzZM+ehcs0InGFp4bXIbATTm4=
X-Gm-Gg: AZFdTZdlibGKspuGrC/mhGTdtPiG+YsDo/QMG6fv4NAyARdWNtNRYqcxBKi34PlbvxK
 9FAAi7K8p7LADo7SEPO3+TdsJy7VlXmzHwTS0+yKQGn6h9lrsYFikKPy8VSX1UUmw+IpxWW1TM2
 JwjJu4Q57U6qR89YdDrKmm376ETedbttK4+QmpDzv4bSCgbyJ1lVFHhuSU66pnv8X9D1R//YBCB
 gYdo3Ci9PW6W8Nz4Q8vNCLeeqLHRtqlxNgaTQpaqiMiyh705MlqJXOGSiM/OjQ5s5Abw7Wrv5g3
 ZIIWZRjPyfLUyusD9p05M3GDswnQ+/qAcHDWh7/KS3oK6rfnZMEkUBlR5+iwPXU5M5Ya4w6M9rL
 7GW26r2Rncu7zmkXgoB2p72ugkf/SKC7RN5HxwM1n0kVJaPN80Ce1MDBZ5H2avvX7vGG3fcxsr7
 AMf+L4V6ilmtOe/sBu7Ps7mMCC9m+r/DMl1JxWnOuPPYa6uyVPdEYAHGuZNs2K8EtQ9ZrZkUi9a
 ExCixHO5PLkkiljnZptgsTkheZMtDd79sWjJ6z8g1/jmDcB1RTzmWCRRmKTDEIxo5KhtKt9bdR2
 2YfX55zWua1sTjwcZcFOxqYry7HM0jOWTvb+Oco1CmHJLnDOGeGGYbaOIr1uOzk=
X-Received: by 2002:a05:7300:fe0b:b0:38a:a795:b881 with SMTP id
 5a478bee46e88-38b278b2660mr3400556eec.14.1797961907424; 
 Tue, 22 Dec 2026 09:51:47 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:40::2a5:84])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38adaa0ad4fsm9441980eec.15.2026.12.22.09.51.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:51:47 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Rodrigo Siqueira <siqueira@igalia.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Alex Hung <alex.hung@amd.com>,
 Takashi Iwai <tiwai@suse.de>, Fangzhi Zuo <Jerry.Zuo@amd.com>,
 Simon Ser <contact@emersion.fr>, Daniel Stone <daniels@collabora.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] drm/amd/display: Fix three amdgpu_dm error path bugs
Date: Tue, 22 Dec 2026 23:19:23 +0530
Message-ID: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes three bugs that the Sashiko review bot reported as
pre-existing in its reviews of other amdgpu_dm patches:

- a leaked EDID when it is too large for DC's buffer (patch 1)
- a use-after-free when a plane's color pipeline cannot be created
  (patch 2)
- an uninitialized read in the MST DSC code, with no visible effect
  today (patch 3)

Patch 4 adds KUnit tests. It is separate so that the fixes can be
backported without it.

I don't have AMD hardware, so none of this was tested on a GPU. Each bug
was reproduced in KUnit and is gone with its fix. Under UML all amdgpu_dm
suites pass after every patch. On x86_64 in QEMU, with KASAN enabled,
7 existing tests fail both with and without the series.

Patch 3 has a small context conflict with Dave Airlie's DC accessor
series, which changes the condition right below the added lines.

Murali Krishna (4):
  drm/amd/display: Fix EDID leak in dm_helpers_read_local_edid()
  drm/amd/display: Clean up the plane when color pipeline init fails
  drm/amd/display: Fix uninitialized read in get_conv_frl_bw()
  drm/amd/display: Test plane, EDID and FRL bandwidth error paths

 .../amd/display/amdgpu_dm/amdgpu_dm_helpers.c |  4 +-
 .../display/amdgpu_dm/amdgpu_dm_mst_types.c   |  3 ++
 .../amd/display/amdgpu_dm/amdgpu_dm_plane.c   |  4 +-
 .../amdgpu_dm/tests/amdgpu_dm_helpers_test.c  | 47 +++++++++++++++++++
 .../tests/amdgpu_dm_mst_types_test.c          | 22 +++++++++
 .../amdgpu_dm/tests/amdgpu_dm_plane_test.c    | 39 +++++++++++++++
 6 files changed, 117 insertions(+), 2 deletions(-)


base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
-- 
2.43.0

