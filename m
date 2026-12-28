Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E7C5606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 15:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NQgylE3d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D07CD10F6DB;
	Tue, 29 Dec 2026 15:17:57 +0000 (UTC)
Received: from mail-lr2-f11.google.com (mail-lr2-f11.google.com
 [74.125.230.75])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5128910EEB4
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 13:16:52 +0000 (UTC)
Received: by mail-lr2-f11.google.com with SMTP id
 38308e7fff4ca-3c4c70879c0so26333101fa.1
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 05:16:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798463810; cv=none;
 d=google.com; s=arc-20260327;
 b=M4GPeOBDJaqnwK/hziREiwQB0QJRnlb4V4/VIbbmCxy77YIP/j436cy13jcBMgCvx1
 rVDRRyQGoqvpAmPHSmPu53VNDXFcNRmXHHWud1W3uWxY+0bxAgTnZGAV6ZZI79XqcKVh
 VOwQ+tTq5LF5z2l9djMkUCQWPMW5NISwYNXChyJkCCMNyKCKU4xDGaeN1lNNZF3dYsEY
 DC4YToVd+WqjTTKqcbm/uQrPH3WchGkt6S0J4N0qorEeFaf8UXhkv+JGYWrJ3k64Dj/2
 qCRXC2hZWfGD36PasiUJJlK/HabSCMNsSNmPUKTwo37O5TyLlTU6Lif/Xmj6Gn0EIWDK
 uAnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=45ZeRiwcjhG70JYaNn7zdHKTmi+L/IsxCaeimdudZjk=;
 fh=IwJbNiHshyoEYNWXHTEXcN0CDx7A/imqcrV7274/JjE=;
 b=hA3Cqz/6MJ+90bnnYZsmeUsvmFply0+xPDxLGIa/ApgDRJD13Kd7DGF88z+48Hi3dd
 0oGUCQUaRUMJafcp4jEgwXm256/jue8H0sHG558oZOnXLVNbELiN/5XadVx3OHAHAVjD
 W+r/Xbn3Pz5kKve8ufL9x/TTXq3Rn9mPmoxbpK6j2XmZBZYqqkks0YJQaJN3c3iufBfr
 rK2QLJSHdNLQ8yMt/ezmCVvejWPooq3VoLrolByD0mXkxZMkqacxMwXPh1ENZGZZRv/U
 zgdNEzTQO8IIXYRJpKOVpkS4l4UXp1oIXLzjTRGJP0oKc9p2Y3/SFm014o7V9eDC6ceB
 9XOw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798463810; x=1799068610; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=45ZeRiwcjhG70JYaNn7zdHKTmi+L/IsxCaeimdudZjk=;
 b=NQgylE3d/xfzBlaoyAGLcWVQbY7r9Jz2mAYUJpweTgKWjN0HRTzvV4Qh4/piV/N3r3
 35H+37ezjoL9wSlhzcKz6M6XujEvX1NXQPNp9WIpI/awbHVywZcnFuadE/yoqRNEgazH
 k/JPo7bF4OeoDUGt3YParZ45+14DRrhyYQFGDqsj99NaedN/h+DI5ZOfZGYVdwFEOPvI
 +2WBq2ieHKBat8pYq/i0kO6RceClnxztLoBNNDf192SYU5mqIWEOOlbdJ+s4GFqbnOpo
 IpLRROG51VbitwzNzo72sQMk2paBF6FkBSRyRPq4iITm/IXEIMbAkY1WO0m4llNBPJBq
 YoIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798463810; x=1799068610;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=45ZeRiwcjhG70JYaNn7zdHKTmi+L/IsxCaeimdudZjk=;
 b=DURDhC5SeLcSRgKGHWlOTvqO1qInbml7EGz8HBrOnlGTtTfitKPDOYdQ8JTOapZWBK
 M+if0UWHlYh4szEmIn6oXDIspO9aezfTphaCiLkvW1kOkCIBzx2B9ldTH6FYYOB6egYU
 kPqgKks02VzDNYnKpoZHXgQw8Spab1TKLXrRTTnl1KnlTh6RWILARjRYiympJCuqrAX7
 xIkwhMkAqr5LTqPfjX+sNncEPuLbC3O5qBFsmz8Pd3aK+K/869z+kS7uDFnFk8CIhM7u
 wyFrZpcK3/L1bpVXHJvdM30gKFs9ew1vPmM0ES3Ih77l+xWJ1GWnDMhmfyUrm8kCDXlA
 whqA==
X-Gm-Message-State: AB4q+uH13FMNveyNeCBHUoTDw3eP3lrUvKy2ekzK5dGHBslR7JjFEOY9
 xEx8ve5RToj+NTA7UsXB/OygVBKJ7YGh/M7opnFDMlHob6UnHV/ZMoNPXmGueT+oVQ9BnR7KFBO
 fRhct6dQf9c8hWfuiayKy4KvmWmGujks=
X-Gm-Gg: AZFdTZeoYFLr2nEbyyE/6mCOGKbM4KdTuHAS9SK7TaoTag6HqR6wcHiYlzyx39rJQEe
 ACG6KqbYMCCJI/mG8KZyF+tCQHkz6f52vMklSbkHa8jAd1xDH4qcV0hsJChC3AydLFgWbJFhnRe
 qo+4ISb19x6MkqmY+Be1BVchUmSIKt5XLIWU0W5kCbsGPoSIgkhJY+MZZcBUsHFQJ3lyxujTTm2
 FTFepkvxV5DhtWWRnKo6/RkEHGriotOmaE4G+URfK5UNhh+iCDdxQF4Tt44NfNy7BBj1C9vd/1T
 CunwjCJdMiBn8mlz4DswEH/N5RMNF8asZiKmvKYUnbXArsXXv8dP4RMmhI94N9oGRsmTS2dVKTN
 ji2aAdStBtCX2xmEX5+dQhFLlv9TOXm+shlMIiTmdPfAdPiXXTXItxcYetU6igr+YxwfqbsnOje
 bs3ihp6XybFMKQ
X-Received: by 2002:a05:651c:1508:b0:3c5:2a2a:125b with SMTP id
 38308e7fff4ca-3c52a2a1bfcmr28890441fa.13.1798463810332; Mon, 28 Dec 2026
 05:16:50 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 05:16:47 -0800
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:16:47 -0800
X-Gm-Features: Aa3M54oZs3vumAQpoecCVDtZSLFnA3dTqtJXBOWU0LwSCrg6Ja-VFkK4LvzD3tY
Message-ID: <CAKoTxXMPe0trm=0esM5dgoZ+F1vG6+7tbeejX7zk7bQfbygTdw@mail.gmail.com>
Subject: [PATCH] drm/radeon: use TTM helper for dumb map offset
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Tue, 29 Dec 2026 15:17:57 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

radeon_mode_dumb_mmap() duplicates drm_gem_ttm_dumb_map_offset() for the
dumb_map_offset callback.  Use the TTM helper and include
drm_gem_ttm_helper.h.

Keep radeon_mode_dumb_mmap() for the GEM mmap ioctl, where userptr
mappings are still rejected.

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_drv.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/radeon/radeon_drv.c
b/drivers/gpu/drm/radeon/radeon_drv.c
index ad5dc88fd9bb..bc310b225054 100644
--- a/drivers/gpu/drm/radeon/radeon_drv.c
+++ b/drivers/gpu/drm/radeon/radeon_drv.c
@@ -42,6 +42,7 @@
 #include <drm/drm_file.h>
 #include <drm/drm_fourcc.h>
 #include <drm/drm_gem.h>
+#include <drm/drm_gem_ttm_helper.h>
 #include <drm/drm_ioctl.h>
 #include <drm/drm_probe_helper.h>
 #include <drm/drm_vblank.h>
@@ -1300,7 +1301,7 @@ static const struct drm_driver kms_driver = {
 	.ioctls = radeon_ioctls_kms,
 	.num_ioctls = ARRAY_SIZE(radeon_ioctls_kms),
 	.dumb_create = radeon_mode_dumb_create,
-	.dumb_map_offset = radeon_mode_dumb_mmap,
+	.dumb_map_offset = drm_gem_ttm_dumb_map_offset,
 	.fops = &radeon_driver_kms_fops,

 	.gem_prime_import_sg_table = radeon_gem_prime_import_sg_table,
-- 
2.98.0
