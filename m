Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88035606A685
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 15:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scmAQt9r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 25E1F10E1C2;
	Wed, 30 Dec 2026 15:28:18 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB7B110E46F
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 15:28:11 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4f1416dd8a2so3374939f8f.3
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 07:28:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798644490; x=1799249290; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=yiRqFJLKWSXXGTgfFwTWdUhiUXb/hWzd5fzTUYkdTjs=;
 b=scmAQt9rcsHFNfNO/aDcJdSIN6fNabhFH2zMCjbGUcuuzfA3Hje2yWBXIZ9zYaLEG6
 DCPb7VgmrKya5/c89WRMNWbIJ+r7cw88hjjVhkCQJfxCAGOSmKkIDyG4NnZ5MP41RFz8
 gYRuIHV7IMj0FbCV+7YlmhErs8AImx/+5HqQ1GX9L2D5LCOim42dsC3xu0jaDwAr03XY
 WUkQh/S5DU1xXtUTeYxyJI8386Tt7seKSvH9bFp9fry5dIVpDNmK9ARCIXNMBR+XNf9D
 z+awED6JM05PXp7z6NFd8C+XgZFmnfJJVpmQKSgJxo/fSo9sJcFRah03QSccsi0atCbr
 vnlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798644490; x=1799249290;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yiRqFJLKWSXXGTgfFwTWdUhiUXb/hWzd5fzTUYkdTjs=;
 b=gb6VcD+t2+y0O8fiMo88JWptsAE//+Sd8MXmlr/GLMSWUO/vBw3NTYzxfOHgtmWq13
 Hu3kkXzd9f2QIsYXeMduVsJlAzh2kfc+7+ZWTY5pTaj/VP56yE2Ipy5I+qPygMGbUVOv
 raBtzt7Tw8LnmkONN4dXREHn1fGKtrKYmowP+rm3+UlKeGWisoINZG+DH9S+rA2+xss3
 BhU2pSqPXHb68/dn2WXGM/ScPPIyNBSo1DdXIATLBeGS4uiI4X3hXE+Tkw3nPewmnZTL
 o3W8po0sRzZz3Zh2PnmwJJLQqO7d3FVvbpOBn4mOfNZ5H1f5Xu2Zt7jpnQUTXc1zz7Kr
 wJNQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE59ZIoopQeKkxHIBws8KPZCUU0EbWlr1e8JFw2P6E/A3PNsgCNbRsJDOoM9zmJj8Yu3SuVP1rj@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFQu7J44gwNFUt+iMpcBuafIK5jvQPGMXdm73QzLZ/jOL0Jhgiw
 Xh4NX07+7Qd9HIXBPflA8JOTl4M3qQtbdE82O3mDYTuEP9f/tswTQIyD
X-Gm-Gg: AZFdTZebEv0f4CXL51qHv2lxp88nO/4h0VfOaBIqqlYqFhroM3Mr5SbWsTSEwh8veOg
 kbEssJXkjsaiC85YuGoLpt5GDADS/ySbUODbAJkq4naWmsg/bzzvv6WofCezGpqlr6zNio/nrwh
 XT1oeRHCvXQVa2Ab22LSdwO2KYMK+KTZAqy7I8skz1xuidl79apVlQg9k4A2Xgdchr5ldlXxEdg
 QT3q1wTuSE5OeUqmMTcIEHJWbDjOleceeIUsGZsIHAURSqLxYRs8vSxLwN0yKYt/AQ4JyPL7WhS
 ewdvdpvPy/sQ+NldpnQ8IzJ/Ebl+km8rrDZFZXTCIEMvUESuTslbPOzcmcbIdupcaHa//qQvE3f
 2tU0UDZRS1E37vtjP2XG3n6xAnSbBws3zxPs4/oRm53U5tiaya9AL8VsVPC7LfDTbQwP5vloGqF
 0DN8tx/9RGiy7g8SnN/K9Cqy6AIO/6M4Ld89FFAROOm/dNeiISJUEqBoLINd5qnwRybqfBLP/M5
 5OR6O1MlFZPS4+SHtYJmutzdm+zCV7VYeQdqzhJuBsPfjx/nRrQ3NNZ8QO54rPa0tbIewxVWGOi
 7+ukAH15WxptoziWKxuYScx2/cxbOUabMHS35xuu762PIPzlz1komdgo1acaCuCqzm9ghNfBrdJ
 av/jl62jpr5dtwqgP1tO7gsI9l02P1n//TA==
X-Received: by 2002:a05:6000:652:b0:4ef:f2ca:97a0 with SMTP id
 ffacd0b85a97d-4f00e1d50f6mr38155431f8f.41.1798644489935; 
 Wed, 30 Dec 2026 07:28:09 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu.
 [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f15dfa20e7sm31192220f8f.4.2026.12.30.07.28.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 07:28:09 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Felix Kuehling <felix.kuehling@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, stable@vger.kernel.org
Subject: [PATCH v2 0/2] drm/amdgpu: fix two userptr races in amdgpu_cs
Date: Wed, 30 Dec 2026 16:27:52 +0100
Message-ID: <20261230152754.8294-1-gyula.sbk@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

v1 brought back the bo list mutex. The mutex doesn't help when the same
userptr BO is on two bo lists, so v2 fixes that race separately and the
mutex doesn't come back.

1/2 keeps the hmm ranges in the parser instead of the bo list.
2/2 compares the userptr pages after the BOs are locked.

Trees which still have the bo list mutex should only need 2/2, backported
by hand. Without the mutex 2/2 needs 1/2 first, otherwise another
submission can free the range before 2/2 compares the pages.

I ran both patches together on an RX 6900 XT in a VM, with KASAN and
lockdep enabled. Four threads sharing one bo list did about 150k
submissions without a kernel report. Without the patches the same kernel
oopses almost right away. The job in my test for 2/2 read stale pages in
416 of 1000 rounds without the patches and in none of 1000 with them.

v1: https://lore.kernel.org/r/20261225032700.373286-1-gyula.sbk@gmail.com

Gyula Sebok (2):
  drm/amdgpu: keep the hmm ranges in the CS parser
  drm/amdgpu: compare the userptr pages with the BO locked

 drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h |   2 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c      | 102 +++++++++-----------
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.h      |   4 +
 3 files changed, 51 insertions(+), 57 deletions(-)

-- 
2.56.1

