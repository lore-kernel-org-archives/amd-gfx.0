Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6195F606A69A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 09:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQg26dtI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0307010F6A6;
	Tue,  1 Dec 2026 09:17:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC53210E93B;
 Tue,  1 Dec 2026 09:17:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 89061451C6;
 Tue,  1 Dec 2026 09:17:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 689F51F000C1;
 Tue,  1 Dec 2026 09:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796116656;
 bh=SjjrfTUSQ+cIbuqyCBLSPfpuG2I+MpcYL/bSAKke3H8=;
 h=From:To:Cc:Subject:Date;
 b=DQg26dtIaQBHzFvDvRKIMPuHlXJ0znRS0lueHwJz8H6qxcc/y/R4JKM+J/f3QqiYP
 /T+r7MlfxdfKQX+iTFwqO2eqL6ZhskmBQrLoxNnFPdB3V89V9FU7DLprwIK9nriWg/
 47axI63y+nN2kcvSrul1bHbyP4mkPhOWPVeVUwy2asR9X5RbX8XtRtAMMk1Jlkze2J
 9wdM4oZSjUyDk66eiO9/8hI33mIYW7iMLOvF4bMHLqo1mjNaE1X6/gwmcAfSZk64br
 cMjN9Flso0noEWNosXYxJ2sQ0fikIijz7oAItqIk+AluXeAItd4vOp7aRH8a+AJ8Iq
 Rm/oYa/14ghnA==
From: Philipp Stanner <phasta@kernel.org>
To: Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 Alex Deucher <alexander.deucher@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Matthew Brost <matthew.brost@intel.com>,
 Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
 Shahyan Soltani <shahyan.soltani@amd.com>,
 Ruslan Vagner <rusya92266@gmail.com>,
 "Mario Limonciello (AMD)" <superm1@kernel.org>,
 Gustavo Padovan <gustavo.padovan@collabora.com>,
 Chris Wilson <chris@chris-wilson.co.uk>
Cc: linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, amd-gfx@lists.freedesktop.org
Subject: [PATCH v2 0/3] dma-fence: Properly order timestamps
Date: Tue,  1 Dec 2026 10:17:10 +0100
Message-ID: <20261201091712.716354-2-phasta@kernel.org>
X-Mailer: git-send-email 2.56.0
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changes in v2:
  - Expand commit messages. (Tvrtko)
  - Avoid "hotfix" rhetoric. (Danilo)

I propose stuffing these hotfixes into the stable kernel / misc-fixes
while we move on on misc-next with a more proper solution. I'll post a
series for that soonish, too.

P.

Philipp Stanner (3):
  dma-buf: dma-fence: Fix timestamp misordering
  drm/sched: Prevent overwrite of non-existing timestamp
  drm/amdgpu: Fix timestamp misordering

 drivers/dma-buf/dma-fence.c             |  9 +++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c |  4 ++--
 drivers/gpu/drm/scheduler/sched_main.c  | 15 +++++++++++++--
 include/linux/dma-fence.h               |  6 +++++-
 4 files changed, 29 insertions(+), 5 deletions(-)


base-commit: 9f333c38eac95cef6e1d54681b010c6531a7dcb2
-- 
2.56.0

