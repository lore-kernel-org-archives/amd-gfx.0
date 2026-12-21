Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA1B7606A330
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 19:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7PKB+pr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7750A10E41C;
	Mon, 21 Dec 2026 19:44:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F67210E639;
 Mon, 21 Dec 2026 19:44:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 055EC4485E;
 Mon, 21 Dec 2026 19:44:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797882251;
 b=Rf4Ye+BnjbxT5D8AlksgkNPgBgK3j0xPx0q7zJmOlBDpntQUKCCvTo6MRrN9GpTWRRXq
 C+DYeexyfsc4Hz2e+vTYYLA2d0KaMfGtFXSQMR2H5le06UivaJHBaVZ6s0eiMFCvk13qw
 P6WcWlbz/VJftr/FXEMF36tf0RmaGQUt05iuh+I+Kx0r/jJ51GPgje2mg7/Rpa9Azk1Lk
 yjZ2bY2pmU8ggstAYd91Wg3HCqbD6aK1TAyP5hbRUX5OpYa4G7eEwGAzin9bePVrp5VoF
 MdJMAzGsKriLY5PiNBGH7JERPf40A7RIM+I9dSzl2ua33blTVOG1MgTxJs3Q9v03K/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797882251;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=Twijuw5wW0CtL++u8E8PtonTnFhyFMFavr4qFUVjctw=;
 b=QNrl7gi9d34EscZG23zXbbfugWOcYgQOlp5Aw54KGXEtGEa5se/oVm/waVJOb5ZpFNrR
 1AdEIknX75TYnfb7EYXojrjIkE8+YSGcfcrhknJKTvCE7It6wwZ2cZTcg/KIxr8aEC1tD
 d59iHyH5WNt0bIQWrnfXPFDAx3kSsXVFcgbXJMf/zNWDcrjSAr0R8Ty/PMBx/XM17s8/z
 wcg6LSm5WFRymZ9nBOhCUUCD5h/giEzVDgUYhawL3Uub40mY0wUuJg1xZfd6qEyVGshEo
 4MIKJpNVkRqYENwYjXE7UocoZoteUl1RgA2co70J07tfjv/jqCXx6Fx3teZ6hqzfjYw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 6D7341F000D9;
 Mon, 21 Dec 2026 19:44:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797882251;
 bh=Twijuw5wW0CtL++u8E8PtonTnFhyFMFavr4qFUVjctw=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=E7PKB+prOO4yo9+ihA14DYMzoQpzEEhuB61nGGD9FHrBM5QH6PiFue+NEtJL+35qx
 wYfkrbkUiGW/qZT+o3hysLB9+j3nv8sNaEA24giVUj2wU7zWxn0FoSeLC7PfVmMFgL
 aP8TDqcx66muYwd9IVq2/BZ2pVlG9WV9dBj1TcC4obYJM5/QN0MXTj3USvZ6ERpfz8
 nONJPIXInCio8b3O+kE8X/nVg2smz94VIG8s4/nA9wrSaTA/TD9enn+z5XfcJsgppj
 IYQi+JxYB0o7FQuLsoM4/HMEX+Wkht2+RHGZrxiklEJxatQG/JpHajyUdGIo4iiURQ
 kzadB9Jnc8hNQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id F3D565640A;
 Mon, 21 Dec 2026 19:44:10 +0000 (UTC)
From: Aadhavan Pazhani via B4 Relay <devnull+advnpzn.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:13:50 +0530
Subject: [PATCH] drm/amd/display: fix backlight control on BOE094D LCD panels
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-boe094d-backlight-v1-1-df358bca0677@proton.me>
X-B4-Tracking: v=1; b=H4sIAHWBKWsC/yWMQQrDIBBFrxJm3QEVCWmvUroYdaq2jQmahELI3
 avN8n3+ezsUzpEL3LodMm+xxClVkJcObKDkGaOrDEqoXiql0EwsrtqhIfv+RB8WHNTQa02CrJB
 QvTnzM37/zfvj5LKaF9ulhdrDUGE0mZINbXJ5RBqdn1c8xeP4AV7bFXiYAAAA
X-Change-ID: 20261222-boe094d-backlight-828644a0ac01
To: amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797882250; l=1954;
 i=advnpzn@proton.me; s=boe094d; h=from:subject:message-id;
 bh=G0iD6Zvbk/rUEXPdVrU7ZO4PScR3wTWCHQK+LgIW/Xs=;
 b=oiUbPKcVHFgadV9rM4BrBjiqDsqXyCctcZqxY3ZBiehf4L7tQVSoh1rrIsCyIuUAojDMadyjs
 ylugbcCg4zdAeBeqJdt9L2K8TPLzVixZpBEpdX+6VwFQ3PipqPQXoMh
X-Developer-Key: i=advnpzn@proton.me; a=ed25519;
 pk=CPzoe9wahdinXHkDk1bReqRP+v+uS99Vc+eXup6M9R4=
X-Endpoint-Received: by B4 Relay for advnpzn@proton.me/boe094d with
 auth_id=1953
X-Original-From: Aadhavan Pazhani <advnpzn@proton.me>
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
Reply-To: advnpzn@proton.me
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HK_RANDOM_REPLYTO,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Aadhavan Pazhani <advnpzn@proton.me>

On an HP Victus 15-fb0xxx with Cezanne graphics, amdgpu incorrectly
identifies the internal BOE094D eDP LCD as OLED. Brightness changes
have no visible effect, max_brightness is 512000 and reading
actual_brightness fails.

Post-boot reads of DPCD 0x317 consistently returned 0xd7, which has
the OLED capability bit set despite the panel being an LCD.

Add BOE094D alongside BOE092A in apply_edid_quirks() to reuse the
existing remove_sink_ext_caps quirk.

Tested on 7.3.8-1-cachyos with identical kernel command lines and
automatic backlight selection. With the quirk applied, modetest
reports LCD (2) and max_brightness is 65535 and both the brightness
keys and desktop environment slider work as expected.

Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6343
Signed-off-by: Aadhavan Pazhani <advnpzn@proton.me>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
index 2141f3cc0..85d208721 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
@@ -121,6 +121,7 @@ STATIC_IFN_KUNIT void apply_edid_quirks(struct dc_link *link, struct edid *edid,
 	case drm_edid_encode_panel_id('A', 'U', 'O', 0xA7AB):
 	case drm_edid_encode_panel_id('A', 'U', 'O', 0xE69B):
 	case drm_edid_encode_panel_id('B', 'O', 'E', 0x092A):
+	case drm_edid_encode_panel_id('B', 'O', 'E', 0x094D):
 	case drm_edid_encode_panel_id('L', 'G', 'D', 0x06D1):
 	case drm_edid_encode_panel_id('M', 'S', 'F', 0x1003):
 		drm_dbg_driver(dev, "Clearing DPCD 0x317 on monitor with panel id %X\n", panel_id);

---
base-commit: ae2f68e630bd66053222e7b3400ceed79586b381
change-id: 20261222-boe094d-backlight-828644a0ac01

Best regards,
--  
Aadhavan Pazhani <advnpzn@proton.me>


