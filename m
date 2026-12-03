Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AFA606A322
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 14:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=hGMYXh9L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B04421128C5;
	Thu,  3 Dec 2026 14:01:41 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C3D7F1128C5;
 Thu,  3 Dec 2026 14:01:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=Dqlrkg5GB1eg6etP62xkeVqK8mInuzTVmzPO9tCJAQw=; t=1796306495; x=2111666495; 
 b=hGMYXh9LhupPoozHb6s7Sm2a3e6RDpqjZakYmAqEIfJVsrEcWALR4zldzuMCnodccabqqVCZaT5
 clhJ0RPVITnBB9pzcIGGzpuGxYuiu1vfsZRKpgtEsOpYl5RIBOL6DvmG6Wt7fmasj3K6Its8KOBYV
 cCVFay0CFFLR1hGc4ONSPbie/AdEhHkJxRtgXUoIJsCnEaAA4eXMSNp18yR4U6+1k+nZJ3fjNk8Vj
 noj+hOnGkC9OXAosPpWG1i6jkqRPYy6achhnMNHOVlO9fzBZX9fBz3anC+rBi6BqxlTeyhzicAITB
 zLD6iJ9wM2wYRpFPpi7rvpH9FqRBooq+hT7g==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xZ7NL-00000001fWY-47UL; Thu, 03 Dec 2026 15:01:32 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: dri-devel@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Danilo Krummrich <dakr@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>,
 Philipp Stanner <phasta@kernel.org>,
 =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
 Lucas Stach <l.stach@pengutronix.de>,
 Russell King <linux+etnaviv@armlinux.org.uk>,
 Christian Gmeiner <christian.gmeiner@gmail.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
 freedreno@lists.freedesktop.org, etnaviv@lists.freedesktop.org,
 amd-gfx@lists.freedesktop.org
Subject: [PATCH v2 00/10] drm/sched: Entity handling cleanups
Date: Thu,  3 Dec 2026 14:01:18 +0000
Message-ID: <20261203140128.6813-1-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Stricter rules around entity initialization, removing the single scheduler
special case which fixes the priority override for amdgpu single IP instance
entities and addressing of fence_seq FIXME by pulling the entity->lock up from
drm_sched_entity_select_rq().

In the last round sashiko complained about the first patch breaking legacy v3d
but Maíra has confirmed that is an unused path so no problem to make it
stricter. Lets see what sashiko finds in this round.

v2:
 * New patches in the series:
   * Fix amdgpu VCN potential usage of un-initialized schedulers.
   * Make entaviv and msm check drm_sched_entity_init return value.
   * Mark drm_sched_entity_init as __must_check.
   * Clamp priority levels against all schedulers in drm_sched_entity_init().

Cc: Christian König <christian.koenig@amd.com>
Cc: Danilo Krummrich <dakr@kernel.org>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Philipp Stanner <phasta@kernel.org>
Cc: Maíra Canal <mcanal@igalia.com>
Cc: Lucas Stach <l.stach@pengutronix.de>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>
Cc: Christian Gmeiner <christian.gmeiner@gmail.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: freedreno@lists.freedesktop.org
Cc: etnaviv@lists.freedesktop.org
Cc: amd-gfx@lists.freedesktop.org

Tvrtko Ursulin (10):
  drm/amdgpu/vcn3: Fail job submission if VCN0 decode is disabled under
    SR-IOV
  drm/etnaviv: Release context id on failure
  drm/etnaviv: Check drm_sched_entity_init() return value
  drm/msm: Check drm_sched_entity_init() return value
  drm/sched: Mark drm_sched_entity_init() as __must_check
  drm/sched: Disallow initializing entities with un-initialized
    schedulers
  drm/sched: Clamp priority againsts all provided schedulers
  drm/sched: Ignore stopped entity attempt to change its run-queue
  drm/sched: Remove the single scheduler special case
  drm/sched: Address the fence_seq fixme

 drivers/gpu/drm/amd/amdgpu/vcn_v3_0.c    |  4 ++
 drivers/gpu/drm/etnaviv/etnaviv_drv.c    | 26 ++++---
 drivers/gpu/drm/msm/msm_submitqueue.c    |  9 ++-
 drivers/gpu/drm/scheduler/sched_entity.c | 89 +++++++++++++++---------
 drivers/gpu/drm/scheduler/sched_fence.c  |  6 +-
 drivers/gpu/drm/scheduler/sched_main.c   |  7 +-
 include/drm/gpu_scheduler.h              | 59 +++++++++-------
 7 files changed, 129 insertions(+), 71 deletions(-)

-- 
2.56.0

