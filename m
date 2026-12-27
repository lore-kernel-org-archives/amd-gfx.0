Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F30B606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 08:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rOHyx5Dy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C98FA10ED35;
	Mon, 28 Dec 2026 08:25:50 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D774D10E07B
 for <amd-gfx@lists.freedesktop.org>; Sun, 27 Dec 2026 19:07:13 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4f1416dd8a2so1937206f8f.3
 for <amd-gfx@lists.freedesktop.org>; Sun, 27 Dec 2026 11:07:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798398432; x=1799003232; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5NSnspU7fR5vadjDMxR+6ErtGNkMBm36pGzT3fG2pOo=;
 b=rOHyx5DywoVxVO19fZGV46QfYCdUQWXI1cyKWMZlvHbzqxIsWmf5+gJJMmew4Mdz+e
 MJjmlEG7sddAKvj4on7eVu7RAWgt+AQqnAgXyEIc3HyzGPL6CpDtAF99khUX1+UXVsU4
 Y0jR+JIC9KNgsDsLw20uVQS388NN2h+lu/YhfqkniHhNt0PnY+TugL0QcZYZnEhGrxwy
 bDJXKZzWiTFbRwhanGA1hWznyWgLufijXmElLJPVoFKRtZ3jZjQZktruawkjkpskKs1k
 cuUKLp+BHjCiSOjxO/LlYaoBYZtXvqPF1bMRsDEzbwz5WafkuZvqwD5yc5RR3P/IjFh3
 eUIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798398432; x=1799003232;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5NSnspU7fR5vadjDMxR+6ErtGNkMBm36pGzT3fG2pOo=;
 b=Cu93Cd7eEb1zJDcNvzv+VADn9CXtmZgq8X5dWoFuHtXBQFnUoccajf2EfomB6U/fEn
 X+3nO+agoHq+BifZgAzkrGc8Nw+lSUQwnU+GkB6STTFhLHTi6IWWRhlTQLCIo8Nhn9MB
 Z6FZvlMvEI1jpfVkBGxtDoti8jL8zHhdhM3gmXW4WluQ8ErYEpamtX/jgmbUhkht1NF2
 OqMBCYHD+Gl5jCIYc0hcjglzBWwXTBlXJjSgHm54Qk4MDkTBJBIbYkxENrwh0eWDzjj2
 Ao8wzQ7YQGyvGvngyvV/RN6dw3tulZ3x4GRzoSzUvDflJkxB7HqJXC2MwXwMdO8++qQg
 RH8A==
X-Gm-Message-State: AB4q+uFEov4lXsbPKwj2Ai8EkZ5l1gkKpQWU6LHc8xiDG0HRJ5MONT03
 hLG1iOT7RmX66TFMLrgQ5Or7iPyEhTJ16X7DDRdBZJPZNJaomVUd1mrH
X-Gm-Gg: AZFdTZfCA8xFbEsj+V0W3XV4RabGDx4We/ed0VdisNziFCNgImk5HpY/uK7EerrH5eG
 T/46/K/lNXgiIk9Ls9keSwZsvsD2nC43mfzKLCKzAzY8SeNarLvXpoArGtJnGvQl4W2AdX+PrfM
 K2okyacEqpzBF7wpzzGean9xwaqob7xWweNzVq7W+QvqHv+OtfkaWqWmBhl4uEi1a+v2y4Ls+Rg
 B+sWnBMyJCiqCE64ttVLA46hcWG004bSsjtRNahDfnLte2PnRVJLoJg3q0wrZoJi53HtLd+Segq
 +acGYdkT3zU15gD+NAgC1rBzbXnm4F9UhaC4vy67gFUYYHaZmrnz1JMcrEaL2djD6/cmGFG65lD
 fo9JgavBdeUauw4p4Q6+T8Q39pp0mN+N9jxhq8m18uPgOf+3f4kUZktir6+HYpaCX1BAsmU3CoJ
 eSYCcQwC6PstQI4eJ0uR0nmvYqRPSCB/MK18YM0qocy2tQNQFD8hsQ/FpgQsU08m4Fm9ax+PGzb
 owfF5vnM/BaS6+EIb7ojIso8DsRD+Oxv8vspr3LJUYhAJuT9MeakmTTnHiEUij+ZKx7nW4zaeEd
 XmrvFfP/wcwnC0gi49OlapZz2Sk8sHazsYct1X3YbIqJftKcQ77WsbeElA/W8ikwzz/DcDBJa4J
 NPmE5RY74+c5/g/rbCogCxHZWVyBkUhSokg==
X-Received: by 2002:a05:6000:2407:b0:4f1:4ee7:431c with SMTP id
 ffacd0b85a97d-4f14ee7438dmr16699741f8f.43.1798398431944; 
 Sun, 27 Dec 2026 11:07:11 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu.
 [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef09175d3asm56811080f8f.40.2026.12.27.11.07.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 11:07:11 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Shashank Sharma <shashank.sharma@amd.com>
Subject: [PATCH 0/2] drm/amdgpu: fix PTEs for GDS/GWS/OA and doorbell BOs
Date: Sun, 27 Dec 2026 20:07:08 +0100
Message-ID: <20261227190710.877490-1-gyula.sbk@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:25:40 +0000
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

With a GDS, GWS, OA or doorbell BO mapped, an unprivileged process with
access to the render node can read and write VRAM of other processes,
and in some configurations system memory too. I have a reproducer and
can send it and the details off-list.

I tested this on an RX 6900 XT passed through to a VM. With the patches
GPU accesses through the GDS and the doorbell mapping fault, and radv's
primitives generated query, which uses a GDS BO on this card, still
works. For GWS and OA I only checked that the PTEs are no longer valid.

Gyula Sebok (2):
  drm/amdgpu: don't set the valid bit for GDS/GWS/OA PTEs
  drm/amdgpu: don't set the valid bit for doorbell PTEs

 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

-- 
2.56.1

