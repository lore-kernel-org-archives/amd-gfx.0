Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A588606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 17:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=QcYwgX4U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7BA9A10F0D5;
	Mon, 28 Dec 2026 17:42:49 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 64A6C10F0CE;
 Mon, 28 Dec 2026 17:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=vlzQy6HjuF5WhjSK02Top/nGFQxQifIxAUzBMKmpszc=; t=1798479761; x=2113839761; 
 b=QcYwgX4UPLbETrJw2IJ/NvKyUrTWXoYJTDRzl6wZqd8/9TQ51caM9z3ccJpsz86gWsQhMfisnaO
 e86ncfolVbLG+a2l0m0cLiPD8/VTh1qxgEVVRSoULzubj2v3aVMNlx8Ri7Tru7+oipDfa0hnVD40H
 ojn6Ncp6D/GPFRj+nKkuEcZR+ASK5XTs1oSzHFGpfrBAt+mjF12/0XM8uvv9BAD9z6GkZ2XZjE52x
 0bxBPVgWNOuqq8yYCqSv5wOvcQxGXC2DoGUP2GaAYGnP7PKrFY7UpqocBP/fGz/7eICIKiXkdhxPE
 G5GdYrey67MxDsO1o7VM2gPkb6U4tOZ1oh0Q==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xiEk3-0000000AnWA-3Rrg; Mon, 28 Dec 2026 18:42:39 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Danilo Krummrich <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>
Subject: [PATCH v2 02/10] drm/sched: Mark drm_sched_entity_init() as
 __must_check
Date: Mon, 28 Dec 2026 17:42:25 +0000
Message-ID: <20261228174233.90250-3-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228174233.90250-1-tvrtko.ursulin@igalia.com>
References: <20261228174233.90250-1-tvrtko.ursulin@igalia.com>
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mark drm_sched_entity_init() as __must_check as preparation to make the
API a bit stricter in what input combinations it accepts.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: Christian König <christian.koenig@amd.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Danilo Krummrich <dakr@kernel.org>
Cc: Philipp Stanner <phasta@kernel.org>
---
 include/drm/gpu_scheduler.h | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/include/drm/gpu_scheduler.h b/include/drm/gpu_scheduler.h
index 3b0978fa8cf0..23ec446595ae 100644
--- a/include/drm/gpu_scheduler.h
+++ b/include/drm/gpu_scheduler.h
@@ -718,11 +718,11 @@ static inline bool drm_sched_invalidate_job(struct drm_sched_job *s_job,
 
 /* Entities */
 
-int drm_sched_entity_init(struct drm_sched_entity *entity,
-			  enum drm_sched_priority priority,
-			  struct drm_gpu_scheduler **sched_list,
-			  unsigned int num_sched_list,
-			  atomic_t *guilty);
+int __must_check drm_sched_entity_init(struct drm_sched_entity *entity,
+				       enum drm_sched_priority priority,
+				       struct drm_gpu_scheduler **sched_list,
+				       unsigned int num_sched_list,
+				       atomic_t *guilty);
 long drm_sched_entity_flush(struct drm_sched_entity *entity, long timeout);
 void drm_sched_entity_kill(struct drm_sched_entity *entity);
 void drm_sched_entity_fini(struct drm_sched_entity *entity);
-- 
2.56.1

