Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC5F2606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 17:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=RYP4sbA7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D36D10F0DF;
	Mon, 28 Dec 2026 17:42:46 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 88C7410F0BB;
 Mon, 28 Dec 2026 17:42:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=uaNLzoVvcQ/Fn7WYGgUaymY7zzwV8YpjuOxDu5QToQY=; t=1798479760; x=2113839760; 
 b=RYP4sbA7c2thpXkNvGEWpsNFrkbmOEz/WtmPc6j1FcL3SKH0tU14CwZGCbUFm2X+QMp0HDTFM5s
 2rp89XB2IUiDdAzAmeFHwkuEl7RG+6ts24mUHCGxXFFkeAPLru19Z7mqgSRcifa8zsiX/OEWqKwgM
 USxpAI2e7x7AVUKfp55EnORpC0VtMD9PgGlufcW6PF0IJqaMUoref5yf4Xb3G+6nlcNbg0kj47V7V
 3rsAFi/A/g+mhn957Ye7JYFJOvWbpaJFUaNa5H1bs2Xt0MrmrQwxo3+7nXoVND8HrSo/YizZBG7QC
 C53ibKNilseaw9G7l56HvQBrfva9FwmTdJfg==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xiEk2-0000000AnVy-1otJ; Mon, 28 Dec 2026 18:42:38 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Danilo Krummrich <dakr@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>,
 Philipp Stanner <phasta@kernel.org>
Subject: [PATCH v2 00/10] DRM scheduler cleanups and SPSC queue removal
Date: Mon, 28 Dec 2026 17:42:23 +0000
Message-ID: <20261228174233.90250-1-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The queue of my current DRM scheduler patches leading to the SPSC queue removal
as requested.

Some amdgpu fixes and changes are interspersed to fix existing bugs and avoid
creating new ones while simplifying the scheduler.

v2:
 * Simplified SPSC queue removal and rebased the rest.

Cc: Christian König <christian.koenig@amd.com>
Cc: Danilo Krummrich <dakr@kernel.org>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Philipp Stanner <phasta@kernel.org>

Tvrtko Ursulin (10):
  drm/amdgpu/vcn3: Fail job submission if VCN0 decode is disabled under
    SR-IOV
  drm/sched: Mark drm_sched_entity_init() as __must_check
  drm/sched: Disallow initializing entities with un-initialized
    schedulers
  drm/sched: Clamp priority againsts all provided schedulers
  drm/sched: Ignore stopped entity attempt to change its run-queue
  drm/sched: Remove the single scheduler special case
  drm/sched: Address the fence_seq fixme
  drm/amdgpu: Track entity initialization status in the driver
  drm/amdgpu: Rework the amdgpu_job_stop_all_jobs_on_sched() hack
  drm/sched: Replace the SPSC queue with a list and a spinlock

 MAINTAINERS                                   |   1 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c       | 107 +++++++++---
 drivers/gpu/drm/amd/amdgpu/amdgpu_uvd.c       |   4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_uvd.h       |   1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c       |   4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vce.h       |   1 +
 drivers/gpu/drm/amd/amdgpu/vcn_v3_0.c         |   4 +
 .../gpu/drm/scheduler/gpu_scheduler_trace.h   |   2 +-
 drivers/gpu/drm/scheduler/sched_entity.c      | 157 +++++++++++-------
 drivers/gpu/drm/scheduler/sched_fence.c       |   6 +-
 drivers/gpu/drm/scheduler/sched_internal.h    | 103 +++++-------
 drivers/gpu/drm/scheduler/sched_main.c        |  54 ++----
 drivers/gpu/drm/scheduler/sched_rq.c          |  57 ++++++-
 .../gpu/drm/scheduler/tests/tests_scheduler.c |   2 +-
 include/drm/gpu_scheduler.h                   |  80 +++++----
 include/drm/spsc_queue.h                      | 124 --------------
 16 files changed, 363 insertions(+), 344 deletions(-)
 delete mode 100644 include/drm/spsc_queue.h

-- 
2.56.1

