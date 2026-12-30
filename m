Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E5AB606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 17:58:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVTIp9cd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 38B4310E441;
	Wed, 30 Dec 2026 17:58:15 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4C6E10E555
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 17:58:09 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bd8d604435so66708685e9.3
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 09:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798653488; x=1799258288; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=12ZLCEFP/JDC3f6165vk4xHaeWOsichz7ihTLWOBY/s=;
 b=SVTIp9cdIUWnd9jbt2y+oTkpLetVympQ826g/BQAJ6779GPTgxc/FyRJGtcRozJ3dK
 +iLt0cy2Sw/KqJcbCJP2E9JE6cWaPZoT80RirP5mQ0v8dD624QYnVTbKEJ8jFGF33OnR
 QUTcYxjIVJNM3zaCaAZkX/vuqaYVPLWsfuVMxrwofsJH65uVhRJavSVwhl7yCnni/Tvx
 seBOCkWn95erIz1H+rlG99/Njpwv+5ZaB3q2dt4jjxCMQMP9qx//Txx054YanKHJO4e2
 pSWWzq6yW1G0b/0lZ3rRWOOSnzG8OADCM0PG/lBqliAr0c8olql9fnomlt2G57bmdvbq
 v/pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798653488; x=1799258288;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=12ZLCEFP/JDC3f6165vk4xHaeWOsichz7ihTLWOBY/s=;
 b=CeM7o8gOfOaeSmPPBYgxPLB3CIYy4ol4aXl3Bxbm8E+rIyXxPy8tUV+PxqYfGQoG8B
 rwrwh2wx76WJTJ2oMgksQ9RgUEtjnIJBBQHUpkJedvVpTq78CoI7ivKAqzsTG8pVAPsm
 gs3hgSizlGmSjKbzpOlQwDhBJ0Ri7kl3yj9XLXJ/xGbE7k3j8XNWOZcJ3f60yWNaYPwV
 Re/TO++HmR19Ya3Ra7VYeMPvxb/mkx4INxUpj/W7U0+L+ENJb/ygvSQsU24w0YEH+7pI
 vfTDZfB9Dc1ecJenKIyP+qWSL6EB3Jspd/KiZJZ9wvt+CFCaCCqF+OJdISDhRJ8yAe01
 +dKg==
X-Forwarded-Encrypted: i=1;
 AL+hErH6LG4o091vXwNQjLUtJXe9dyUqg959iIrtRoQ+70UioChyVxoxwDVqsdOwwJY9PNm42Lf2AsoN@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFDpA22YqPICTxjgZ+6D3aub/3HKBLKAT6j3Lo7KLmvP23/6e5m
 MROu0RgiIGbI6DKKZTvejAZ43Q6prCD8hWVFGmXlO1bGpadTWo6FUdPO
X-Gm-Gg: AZFdTZfcaqDpD9vGzGlfWJbT6CdVzooh9I0QHExyd5gJn8ckA+MmHg5jx76Rj1T88Ak
 9c+0BUrt/vrQ//R65dixEeHilOWWjOZNO9JJZgF9AfBfXNBfADYNesJRyOFhWHbNuWkrrNDfD1N
 byQxrQqg3z0CMbTIIDawZRpgt3gqqnUiTHxk1VrhYvTvVT5RekhLdT0z0t+7DYdrMQZyw8gPeLj
 oX7hs/x39OqhXZc4YvbBrD4jnazO+OthgH+PQOZvmDdZlNxqVF7i2LEKjElSOSXSGZPzgO818ID
 w8ZB57NH5Omp9QIU0fD961sqE8lw7LCa7V5+nrw17bLkB7xxYV4pIqD1NJj2ZJQ3OGb17N7T0en
 9mOeIpUf10QwyXWF3Dp/YPklX/w6OB6KS7x+95t8pwrGYMlnAed5TRg612o0u1OhoOV48xwmOqz
 SZMfbTXiBu6RAAGINxIrgLIW80Bg2UA6YgGELPmVya0hCGHNDOXZTE4Son+kpvbpYyuc4PH0L+t
 mFePoBpXJb167XNm7LTRrF1w5S8r4Xr4U4M6jQsVaqs94uUzVQcxUnB0Nt+yGwgXagLH+OFNwVm
 bdsslKzT4AgEOOkA5TxcSJa0tICqPWKA9q1YWHxxh+uOSM+CC2dEeaZ3etBOyZ9UuYGJ0Jgyt86
 rbrwgvYoONFXEIUYQhYLooxM2UweHMxxm0Q==
X-Received: by 2002:a05:600c:3e87:b0:4bd:945e:e134 with SMTP id
 5b1f17b1804b1-4bdcf8cfb56mr402932255e9.25.1798653487980; 
 Wed, 30 Dec 2026 09:58:07 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu.
 [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm500428795e9.0.2026.12.30.09.58.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 09:58:07 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Felix Kuehling <felix.kuehling@amd.com>, Philip Yang <Philip.Yang@amd.com>,
 Vitaly Prosyak <vitaly.prosyak@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, stable@vger.kernel.org
Subject: [PATCH v3 0/3] drm/amdgpu: fix three userptr races in amdgpu_cs
Date: Wed, 30 Dec 2026 18:57:35 +0100
Message-ID: <20261230175738.261074-1-gyula.sbk@gmail.com>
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

v2 could put old pages back into ttm->pages, Sashiko found this. That's
fixed in 2/3. 1/3 is the same as in v2 and 3/3 is new.

I tested this on an RX 6900 XT in a VM with KASAN and lockdep. The oops
and the stale page reads I got without the patches are gone. I tested 3/3
separately on top of v2, the results are in its notes.

v2: https://lore.kernel.org/r/20261230152754.8294-1-gyula.sbk@gmail.com
v1: https://lore.kernel.org/r/20261225032700.373286-1-gyula.sbk@gmail.com

Gyula Sebok (3):
  drm/amdgpu: keep the hmm ranges in the CS parser
  drm/amdgpu: compare the userptr pages with the BO locked
  drm/amdgpu: invalidate stale userptr mappings when a CS fails

 drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h |   2 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c      | 135 ++++++++++++--------
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.h      |   4 +
 3 files changed, 84 insertions(+), 57 deletions(-)

-- 
2.56.1

