Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 282AB606A31F
	for <amd-gfx@archiver.kernel.org>; Sun,  6 Dec 2026 04:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9fEIEwu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B820810E0AC;
	Sun,  6 Dec 2026 04:43:45 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 620B210E0AC;
 Sun,  6 Dec 2026 04:43:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E78C641120;
 Sun,  6 Dec 2026 04:43:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796532218;
 b=Hl62VwAlVkFY8bLta7cxzrnjzqtvvYj2VDDluqBgCZQL4zrWbpTZbUBrHAN9hI+AaDk8
 po5QfwCJFI4oFpJE5TnNvVyzHBonimYJfGqNH3A7XeopyAAzkxsLD7RLINVRse2vKTwKI
 a5bvHWSncGda8+ZyEobGyLG5a3/SVsO2HrWUIe46bIpERVZW6uCOgwsIlpqXG1sIuYo9Z
 zDFFm5iKPESaTH+PXU47696ceAcEuzlFBrJEQtlz2Dvk5tb5pPR+apfH+QKkaWpGlOFuY
 5OQteUOVbB1wD4fn2f8Y7U5pdFiSCgVzxklcH+yRyGWTG5Pv7Y7PcQ4qQh7gAESuBUQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796532218;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=o/pt2nbWPuZUQQ5Ka2KmoaNTZ04E1XjlLC/1osG/m0Y=;
 b=v9tkB8O7wp3zm6K+cSYWqyBo6QLiNr3NjssCFCEoCMgKWtk/LvPN13VYD4aEjTSNrFt1
 VuI+gDxeQhPP6ttJHTZgMgTQ9JHzEoF5x7guJ7nizVchVezylAYn9qNG16A8mhCOjxbfh
 zYbB2bcDh2ZbR9yzSZYRXZILcAaLN41YkWDgubQjKiJS+kLEbmzKvBEe8oiY65H0SPswY
 C303sShhUYCQxvuUsgxDuQK8ckVj0REu9LVZWwa2jXpAUOP+znwsUO18Ur+bwQ9vMvg0E
 JNNjhRKhsSJzXw4/jS9eO4LpWE///FB6Yor7+v0ok8LyCQQGGkQTuN4JYa45UfbeBbg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 56EA41F0092B;
 Sun,  6 Dec 2026 04:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796532218;
 bh=o/pt2nbWPuZUQQ5Ka2KmoaNTZ04E1XjlLC/1osG/m0Y=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=Y9fEIEwu1FK3lJdfBdslVfwXCc8dBrZmM9LUzay/SrL5BgyfkVRfApfUWtIkNRG9R
 09+CvFAFB6QjKKtGGJmTTcbHsnEKPdkBQasXu2VF8L9tRAJmeoynqZpTsZJAHIQZs7
 nyRyUlcH1+t1yW/FKNnhtVIorDwgpU4P6/MH8Vjvy/UP4qcnPxpLF5v62O+/BH1DKz
 IUAqTJdHcKUNQ2NXi3ckh/tJRvfm/g2aimOoToUaTkSOr5xRtuHcBvvd+giSBSkh9q
 KjKY3/EKzO4gM7M3xzMIJPVlYjgG9jPqz+bMYGZelMj5yde2Qjuy/q8rdn1eJHvvsT
 5qOw91VBGWiFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D7B81505BD;
 Sun,  6 Dec 2026 04:43:37 +0000 (UTC)
From: Joshua Horne via B4 Relay <devnull+hornejd.etsu.edu@kernel.org>
Date: Sat, 05 Dec 2026 23:43:34 -0500
Subject: [PATCH] drm/amd/pm: keep smu8 sclk level lookups within the table
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-smu8-sclk-lookup-fix-v1-1-e16f35ce434c@etsu.edu>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBCF4avIrB2IqVr1KqWLGid2qjWSaYog3
 t2oy+/B+1cQ8kwCTbKCpz8LuykiSxMw79fUE3IXDVrpMtOqQPmGCsWMA47ODWFGywvaW2GVrvO
 6uhPE6+wpzmf28bwsof2Q+R0t2LYdj90VIngAAAA=
X-Change-ID: 20261205-smu8-sclk-lookup-fix-f35f0294987e
To: Alex Deucher <alexander.deucher@amd.com>, 
 Kenneth Feng <kenneth.feng@amd.com>
Cc: =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>, 
 Lijo Lazar <lijo.lazar@amd.com>, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Joshua Horne <hornejd@etsu.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796532217; l=2319;
 i=hornejd@etsu.edu; s=20261109; h=from:subject:message-id;
 bh=fpcp3WleczJVBc0UAu6XIa2ZYqEbG0W1wIlkFxrQe+w=;
 b=JpVAd93fO99e8iDzeyJZshHFomm6KGvzcxFzUI6U7sAceh3YLdo+FiyosnQOVtm/OfFl5whrb
 m+6xFvQzoGgCg1IWv/jfvDYLuyDZ+nuDdTYUGBGHZSWd3O63KWbTYww
X-Developer-Key: i=hornejd@etsu.edu; a=ed25519;
 pk=HNOtiwerBbrJhfhzLHLxj3GDsUH9udRXflqnaI8sQmQ=
X-Endpoint-Received: by B4 Relay for hornejd@etsu.edu/20261109 with
 auth_id=1469
X-Original-From: Joshua Horne <hornejd@etsu.edu>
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
Reply-To: hornejd@etsu.edu
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Joshua Horne <hornejd@etsu.edu>

smu8_get_sclk_level() returns the table size for a minimum clock above
the highest level and -1 for a maximum clock below the lowest level,
and the callers send that to the SMU as the level index.

This happens each time DPM is started, so at every driver load:
smu8_program_bootup_state() looks up the boot engine clock from the
IntegratedSystemInfo table, which is below the lowest graphics level on
at least some Carrizo VBIOS images (200 MHz vs. 300 MHz on an
A10-8700P), so PPSMC_MSG_SetSclkSoftMax is sent with 0xffffffff. A valid
limit is sent shortly after when the performance level is applied, so it
went unnoticed. The display's minimum engine clock is not taken from the
table either.

Select the nearest level instead.

Fixes: bdecc20a986b ("drm/amd/powerplay: add Carrizo dpm support")
Signed-off-by: Joshua Horne <hornejd@etsu.edu>
---
This was patch 1/5 of the smu8 overdrive series [1]. It fixes existing
code and does not depend on the rest, so I am sending it on its own,
unchanged.

It was tested as part of that series on an A10-8700P (ASUS X555DA),
not on its own.

I used an AI coding assistant (Claude Code) while working on this. It
found the bug, wrote the change and a draft of the changelog, and wrote
and ran the build checks and test scripts. I reviewed the change and the
changelog, ran the tests on my hardware, and I am responsible for the
patch.

[1] https://lore.kernel.org/amd-gfx/20261113-smu8-overdrive-v1-0-763f07bdfca9@etsu.edu/
---
 drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
index 5a3f697a37a2..8e64f2af019e 100644
--- a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
+++ b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
@@ -123,7 +123,9 @@ static uint32_t smu8_get_sclk_level(struct pp_hwmgr *hwmgr,
 	default:
 		break;
 	}
-	return i;
+
+	/* a clock outside of the table selects the nearest level */
+	return clamp(i, 0, (int)table->count - 1);
 }
 
 static uint32_t smu8_get_uvd_level(struct pp_hwmgr *hwmgr,

---
base-commit: 910fd45c4364d29810d0d10e848f8f7ef4e7b3ef
change-id: 20261205-smu8-sclk-lookup-fix-f35f0294987e


