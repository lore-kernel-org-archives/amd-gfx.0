Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 740A7606A31F
	for <amd-gfx@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h/kn7Sa9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B969C10EC6F;
	Sat,  2 Jan 2027 10:51:48 +0000 (UTC)
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com
 [209.85.221.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1139610F54F
 for <amd-gfx@lists.freedesktop.org>; Fri,  1 Jan 2027 00:21:21 +0000 (UTC)
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4f16b07fb09so2583746f8f.3
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 16:21:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798762879; x=1799367679; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=mXj1ZeZGQNPkf4k/HEeGG7uJZZVyQxB7mXX74rOpFas=;
 b=h/kn7Sa9cHA34MJmS6ZTfoXEdAHxU9zbE+vw/SOmhFGQO1TGzL2PAZhA40//xnJ0Mo
 2tbDatr76FgqjiSyMDzYtSjToI+Q/iSOebpblmDqD+qbi9b8drxV3gd+QdYNGMjOUVT4
 2LUFVzrx1Fkbq7U8JTEFfdA5LdM+S0dr7bO5oE7Ujp8MmYLNOk/qawAKQBIvRp1mHR/M
 fQOvpCG/z4FDdnXADWp4xFKzQalsakf1S12XxP9Mur1X/VdidfHAlCNEMnbTIw0WjVOn
 1ZmG9F98qExxFP5TwbGNiq+dRQJ0bwkDKnlJF6YvMOR24QsWRouAH48RSnpwh66DipSz
 0TuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798762879; x=1799367679;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=mXj1ZeZGQNPkf4k/HEeGG7uJZZVyQxB7mXX74rOpFas=;
 b=I6+GAT23cjpM7kDyJfM1YoChhTe1P1xySd3/Mam4MtmAvqyD+mQ7Fuzz/cYi1bAH5V
 aelhGHin52aTkMJ+TYY6O8/Qj2EPMp5tJoYpr1CEg6fGKmjGoAVOzLZJHhbeFyPA44dK
 k+PgjxZlDkjyRXS57JN9moNLP/tIupEVD1b0yTM3u7xB82bM5RxnBNXcuUyh/xgoC06d
 jtobHn+ZEPBGmzzAN2DlIU1rJkoYBiv3dpTkt6+r3nX9fewk7VVDTxFNyDXmHqLPAQhC
 Wq1uGSOzIgL/IecdmKUO8CdP6FeOD92V6VhlKM15X4WwoixECx80/kcIpR5fSxYLwg+U
 b3xw==
X-Forwarded-Encrypted: i=1;
 AL+hErHVoLCcn8wx1Q9uBLoqHlYrzcp/eLSLCgWqxy+1buTywXtWR5hr1TOu6pBHVFCTC/8dydJm4LeT@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH7PsGsdUisSxf87RRU6eaNG6bs1MkZpDrUkhdrcTOd6zz7KPYs
 oPMp5ZzyagQOFKzEelkcds559sH8ucXcYyEHflvxyAV6kZlpfvYvb6KZ
X-Gm-Gg: AZFdTZdStAEue+RsTyDkdF2gzlc+otAM9OWR+btlt7Q1euWIC/hXtnOMSIzJ4zS4pwz
 AOa38waYHZRh22nu9VqbOyUUcJ4iIIlteAQiQAtw701w8tvb84Uq/AS/BPMNQW4qGcnY8VZezgc
 SNMV295rDVvy+jqaKQRGNKA0ADzpONWP9hmcrHBbOb1x1q7C9fX2YZ8LQwxGnUUMdXnqh44V6na
 wTUHniIWSeWcrRIulhhtqYpw+P1qZLFCwTn9Kh7hdZFbIxUt1gpjhMLgO1RIlnsfVTQ/Topek/u
 lfoKH5zN+Los60yCtmHGx7TN58zlH5cPLnIFTgcDUAAO8VvDuDpwwqm8IrlO63YfIpfy39YGhEy
 p+77TDy9H756YOdHqn78eR+jWKUG+BpYsivSrfN19fNCjwg8Pn2JoNMz07fhSSYL0iYBwcHlFDh
 Ss+IYfWXcS5TN4OybdsbJeYHKFvwlECqZheeEq5T3pM3O1wOAIOeh95DWOfn789rDApzPgw1Zik
 CjXolI+zpJbpso4FMLJZjugDIz6Rh7wuFqfd8qqhaXiA6App8imvulxybIPwIgIrWZRHjp3Wmhi
 Q7j81qaLOMVBhO+6CHcem3wb2Zw4V86yHQ8/KTkNxJTl39KjkTnQ/vw9pnVGhDjlcWtordXBqRP
 MCc7m
X-Received: by 2002:a05:6000:288b:b0:4ef:905a:668a with SMTP id
 ffacd0b85a97d-4effe7c3c2bmr46155123f8f.49.1798762879407; 
 Thu, 31 Dec 2026 16:21:19 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef86d7efacsm72849226f8f.38.2026.12.31.16.21.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 16:21:19 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Subject: [PATCH 0/2] drm/radeon: CS parser bounds fixes
Date: Fri, 01 Jan 2027 03:21:11 +0300
Message-Id: <20270101-radeon-reloc-idx-v1-0-2ccc54b3363c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QpAMBTG8VfRubayiZZXkQvbDo606QwpeXfD5
 a+v739BRCaM0GQXMB4UKfgEmWdgp96PKMglgypULVUpBfcOgxeMS7BpO4V1RpdaV1oZA+m2Mg5
 0fsm2+x13M6Pd3g7c9wOqPXtPdAAAAA==
X-Change-ID: 20261231-radeon-reloc-idx-cdb8388582bb
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762878; l=1555;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=jGb7yQXdUpCqAy0HWaEkmzP5C6fZpRlYc4yEWrrxivs=;
 b=yNawawxW7s/fPKGHEVthWScn9tmjqcwzVd2zSTVgYz72Q1wL3sh+KK4tEzt72js3GUltawghd
 gd0J/xEn+ZnCqMp0eY11ueahzlfDGvMHZvngKGK5J3WYgQ4gxKRxxTH
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:51:37 +0000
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two missing bounds checks in the non-VM command stream checking, both
reachable through the render node:

1. Relocation indices are checked against the RELOCS chunk length in
   dwords rather than the number of relocations set up from it, so a
   chunk length that isn't a multiple of 4 gives an index one past the
   relocation array (with length 1, a dereference of ZERO_SIZE_PTR).
2. The r6xx-cayman async DMA parsers patch dwords after the packet
   header without checking that the packet is complete.

Neither overlaps with Zijie Zhao's pending "drm/radeon: Bound the IB
size of non-VM command submissions", which is about the IB size
computation itself.

Based on current mainline (f69035c81d). Build-tested with LLVM=1 W=1 on
x86_64. Not tested on hardware, no reproducer was run.

---
Orkun Emin Sarı (2):
      drm/radeon: Bound relocation indices by the number of relocations
      drm/radeon: Check that async DMA packets fit in the IB

 drivers/gpu/drm/radeon/evergreen_cs.c | 28 ++++++++++++++++++++++++++++
 drivers/gpu/drm/radeon/r600.h         |  1 +
 drivers/gpu/drm/radeon/r600_cs.c      | 31 +++++++++++++++++++++++++++++++
 drivers/gpu/drm/radeon/radeon_cs.c    |  4 ++--
 drivers/gpu/drm/radeon/radeon_uvd.c   |  6 ++----
 drivers/gpu/drm/radeon/radeon_vce.c   |  6 ++----
 6 files changed, 66 insertions(+), 10 deletions(-)
---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-radeon-reloc-idx-cdb8388582bb

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

