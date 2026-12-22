Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BCFA606A33E
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t/0oIf5t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71D8810FC1A;
	Tue, 22 Dec 2026 20:20:38 +0000 (UTC)
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com
 [209.85.128.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2496010F6CB
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 20:20:20 +0000 (UTC)
Received: by mail-yw1-f176.google.com with SMTP id
 00721157ae682-8b8fcc245baso11602247b3.0
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 12:20:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970819; x=1798575619; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=w0wtngF4GbnJwNRvqDAqQ6uTQGYCuDnuomY2DkTWOhI=;
 b=t/0oIf5tsK86IJIUWu/OHtJaz4h8+/8uYAagBAccFd6JdVLZt/kyXb/Pt+ph/Jks6X
 HbDabQ8VIWUhIgywEur7LtjpqhrrkaM5vhJyHFef6XYqxRz0Z9N8JfxumG+bYLZ6UAPP
 Ss5cP/XH1KCCP1/xmfYwhblMlekWNeW77T94MI9ZhG8NitiiwoA1oXnSCAlvqcEWE0Eo
 yg6vrzJ2XklXF0lI4H33s+sJ+K6CnI/IpmQbmJ9Px2UEGrPti5pqxChJMuURZpDIVjPl
 ovvKH4s7nl4qLt/bxBcAYWNcBLCTrfqxclyK9b2QWbpNDBZVwQ7CMqjdf2PL+tIhp3FJ
 MaGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970819; x=1798575619;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=w0wtngF4GbnJwNRvqDAqQ6uTQGYCuDnuomY2DkTWOhI=;
 b=j5yR5VIKTssGgHRLZmIljhKaazu9F+jujj+o3P6hzn3tcv/pp6CWGSS955H0skSCUc
 IYc5Kn78fGKItXZeGnXJIAizHZhpue6ZeEoi7wwUh2X132UoU9GZAyfYVzl9NuIaTEkQ
 2eMIEerFruf+4Q5MR5B0ZAz4RxGntYYA7v0U4qv2kwtFUXz6g6TT4lkMhbb2XZmyS/OP
 +ve8Pqr2KxOg3bzSMxnaDDuHx45Ba1w9utVz72TcBWP/SxmZWd77UdmzVGdqgzjUpp+O
 R2gPD88tlQ+UJE1XFOEi1iVta8/TxJYvnxlzPz1doaGs/h6X3U/rVrqZSdBeWPyJ7OtO
 HuPw==
X-Gm-Message-State: AB4q+uHRg/Hsp8dT9RXG54tcoVhyrguw/xWQltrdSwzCKmeLsbCWx7dZ
 f998hRXTrAdV/1LfKDhq6UMas93rtOODw7NDEwBhnIPUf728+xg+U3OzHh6ZjWgr
X-Gm-Gg: AZFdTZfVcMz0FCHkMSE22qA9CsvC5QxiTqsc5jZpg3FjvvcxxzcrSDQAAnpxAgB4rl/
 rGLGTMiHAc25l9mgaUnYGyk//cLax/G54eHHucjMBBRXsMvlF+3VUPIg0jvFm8+H8Iu1aktPiMU
 lXIflCZZROjsy5bt/yGE+C11jYH3uEC2r2A/VDn/3ThtzXcveTm2453IBH+pdS8mzOLotaeEN3T
 f4PtWf9Yiov614iKDM6WE7GTpR3xKeRrqn1t5fkbbr9xB73FV9s/AADGIOJufh+UOJ+mDgwy74I
 zZ2usU+tXXZSSR25Fvr2ZCHbEPRktAGXhw8V2kgVtO5hRbdfd0xfEm3CJIoE0SGEMYC9ZdIyZhW
 i43VUafVqk2T8klSi2mpFxqt7SAtzOdUwTdukU9FdQgXzQWyiIOcJLMK+jFBZWzxy8AEXDNVxmu
 VQCfVKRE4aUD38sZeCO95+PfCN2xLCDIcWoy7DuWnaxD0D4fqgF7avK/Kby6FrG4tCg/3NOR4KV
 EST7eGj7SMz6/ox+GycvKRgtU1y0ioDW5xHf1qlnAXWGl2LaAmL1O0mFCs1iWs/FN0ECJLDgItu
 EkrhvvQb5Vb59L8DaSEdZ2DHwGPuA7HbaIVnCLBzjkmdrQZ5dCbZsyom3q1aD/l9gQgwuTjB2Mf
 0Gbq1fNQDF5WKS12xKgnsprwejyjSFulCr+Bg6oOk8XCy4lkgOujrmoLFrp0+eMk=
X-Received: by 2002:a05:690c:7013:b0:8b9:33:b7cd with SMTP id
 00721157ae682-8b9192eea26mr15326237b3.65.1797970819036; 
 Tue, 22 Dec 2026 12:20:19 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8e2eb2838sm52614287b3.23.2026.12.22.12.20.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:20:18 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:20:17 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:14 -0500
Subject: [PATCH 3/5] drm/radeon: release the GTT test objects after a
 successful move test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-radeon-fixes-v1-3-874970a1e56d@gmail.com>
References: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
In-Reply-To: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dave Airlie <airlied@redhat.com>, Wu Hoi Pok <wuhoipok@gmail.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1975; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=r9+wNJD/OvDnYA/MakffdiuMx/bdtjug8+Tu9EXLSR8=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bte8Ts8RUuTlOFq+lJdrikBy0vvatQvn8Tgoaamor
 i5qs1reMZGFQYyLwVJMkSVuvSLLrLYdS31OS/+CmcPKBDJEWqSBAQhYGPhyE/NKjXSM9Ey1DfUM
 gQwdIwYuTgGY6kmsjAy/9l1bfVB6/2Ptbtm5WV/qrr2bt7gg2y5Ozf6l6b2OG+KTGP7Z7Q58yar
 6zjd0hkCa4IeS4tjNL59vtfj0Kq0zizuVVZsfAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,RCVD_ILLEGAL_IP,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

radeon_do_test_moves() creates, reserves and pins one 1 MB GTT object
per step until the GTT is covered. The error path releases the objects
created so far, but a run that succeeds leaves the loop with every
object still reserved, pinned and referenced, so radeon.test=1 leaks
almost the whole GTT. On an RV730 loaded with radeon.test=1 and
radeon.gartsize=256, TTM still had 263 buffer objects after the test,
and a 1 MB GEM_CREATE in VRAM or GTT failed with -ENOMEM, as did most
piglit tests.

The leaked objects also count in gart_pin_size, so on chips with both
a DMA and a blit copy, the blit test that follows the DMA test finds no
room and runs zero steps without a message. With this change the RV730
runs both tests, and TTM has 10 buffer objects afterwards.

Release the objects after the loop when all steps passed.

Fixes: 977c38d50ee2 ("drm/radeon: get rid of ttm_bo_is_reserved usage")
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_test.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/radeon/radeon_test.c b/drivers/gpu/drm/radeon/radeon_test.c
index 0b459f7df23b..1d4bda127705 100644
--- a/drivers/gpu/drm/radeon/radeon_test.c
+++ b/drivers/gpu/drm/radeon/radeon_test.c
@@ -229,16 +229,18 @@ static void radeon_do_test_moves(struct radeon_device *rdev, int flag)
 out_lclean_unref:
 		radeon_bo_unref(&gtt_obj[i]);
 out_lclean:
-		for (--i; i >= 0; --i) {
-			radeon_bo_unpin(gtt_obj[i]);
-			radeon_bo_unreserve(gtt_obj[i]);
-			radeon_bo_unref(&gtt_obj[i]);
-		}
 		if (fence && !IS_ERR(fence))
 			radeon_fence_unref(&fence);
 		break;
 	}
 
+	/* The objects before i are still reserved and pinned. */
+	while (--i >= 0) {
+		radeon_bo_unpin(gtt_obj[i]);
+		radeon_bo_unreserve(gtt_obj[i]);
+		radeon_bo_unref(&gtt_obj[i]);
+	}
+
 	radeon_bo_unpin(vram_obj);
 out_unres:
 	radeon_bo_unreserve(vram_obj);

-- 
2.56.1

