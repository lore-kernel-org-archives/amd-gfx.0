Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1105F606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=integralblue.com header.i=@integralblue.com header.a=rsa-sha256 header.s=s202612 header.b=Rt/mJdEn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E52810EE1B;
	Mon, 21 Dec 2026 08:36:40 +0000 (UTC)
Received: from smtpauth.rollernet.us (smtpauth.rollernet.us [208.79.240.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EEF0610E029
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:02:24 +0000 (UTC)
Received: from smtpauth.rollernet.us (localhost [127.0.0.1])
 by smtpauth.rollernet.us (Postfix) with ESMTP id 2BF9D280087A;
 Sun, 20 Dec 2026 22:02:22 -0800 (PST)
Received: from irrational.integralblue.com
 (pool-173-76-3-207.bstnma.fios.verizon.net [173.76.3.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (Client did not present a certificate)
 by smtpauth.rollernet.us (Postfix) with ESMTPSA;
 Sun, 20 Dec 2026 22:02:22 -0800 (PST)
Received: by irrational.integralblue.com (Postfix, from userid 1000)
 id 20FFD5FF715; Mon, 21 Dec 2026 01:02:14 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=integralblue.com;
 s=s202612; t=1797832934;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=JLaosv/oskAPZnyGWQtbbc03RfdySNzUeivLX3oJhXU=;
 b=Rt/mJdEnhetxzYv8slfnduoYER7DnwXS4x6aq20yJnQk9BPInBsFn7r63MFA0rUpHk4Y0v
 JRZ8Ft7Rdj9HrzMLUyxL1lY1U1UjTPzE9IGXZyqnW02hyLQ67QMptYF30OVSIUhv3Raryv
 0uGCkHO5XKozCbJSNE1IeziiJIr/djyBnbDygey7jF4aDaBKCkC2ihqYouISmXYwy7Iy1q
 hFd8vG+4kCTCIdQV8GylajzgOPgbMhXAsyLdnUcNvp+WpuDGSPAWgcLVceeb1RNW/qagyK
 yM8AEH/BBCSNnpTYJ4nAPR9JaMA9z94Zs172DldO3bS5ZUb3F4PJgV4VGEekdRNu6lxneu
 0mNLJl6qNINMs5Piiimo4WmcSRx4wJENHgpCuJdTS84M8hArSDYpIHU/VeeOf1LrhdJoEU
 n5w2tn5WGCaoem9Mkz0dO5HsDxRayLAdaMsvo3jcfgULEKL7Yq5QQqWqqVQJKofBm59kxY
 4iXM/L8m8KxwhuB38wlaEsKbv/p1ESVu4cJv8eYUQP4t7+QJDoD0LE3J6jDuMIeuV+aMbA
 8uExsikaP0Bu39vWA5mD6JzA892q+rqmP6PQ+rIK25+LofuAHYVFCyR8rJa+rmCpbgen6b
 GHt58Zum91hMQwNGOs5+2KX/5x/Dkg3/nC4YP7MQ5JKqBvkCc2wvI=
From: Craig Andrews <candrews@integralblue.com>
To: amd-gfx@lists.freedesktop.org
Cc: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Craig Andrews <candrews@integralblue.com>
Subject: [PATCH 2/3] drm/amdgpu: re-run the jobs of collateral rings in a
 multi-ring reset
Date: Mon, 21 Dec 2026 01:02:08 -0500
Message-ID: <20261221060209.195066-3-candrews@integralblue.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221060209.195066-1-candrews@integralblue.com>
References: <20261221060209.195066-1-candrews@integralblue.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rollernet-Abuse: mailto:abuse@rollernet.us https://www.rollernet.us/policy
X-Rollernet-Submit: Submit ID 1c5270.6b28c0ee.b28c.0
X-Mailman-Approved-At: Mon, 21 Dec 2026 08:36:21 +0000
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_multi_ring_reset_helper_begin() treats the first unsignaled job
of every affected ring as guilty, not only the job that timed out. After
the reset, that job gets -ETIME, the other jobs of its context get
-ECANCELED and their IBs are skipped. The next submission of each of
those contexts fails, and userspace sees a lost context.

On gfx8 the IP block soft reset covers the gfx ring and all compute
rings. When one process runs a compute dispatch longer than
lockup_timeout, every other process that has work on any GFX or compute
ring at that moment loses its context. Reproduced on an RX 580 with a
VA-API transcode (radeonsi uses a compute ring for it) and a long Vulkan
compute dispatch from another process: the transcode is killed with

  amdgpu: The CS has cancelled because the context is lost. This context is innocent.

The helpers already support a collateral ring: with a NULL guilty fence,
amdgpu_ring_backup_unprocessed_commands() backs up all unsignaled jobs
and amdgpu_ring_set_fence_errors_and_reemit() re-emits them without an
error. Use that for every ring except the one that timed out. This
matches a full GPU reset, which resubmits the innocent jobs. A job that
was running is restarted from its beginning; if it was the real cause of
the hang, it times out again and is then the guilty job.

Because the job that was running on a collateral ring now runs again
instead of being skipped, its ring's timeout must start over too.
Before, the skipped job signaled at once and the scheduler re-armed the
timeout for the next job. Now the re-emitted job would be judged by the
time it spent before the reset, and its timeout could fire right after
it. Give the other rings a full timeout when their scheduler is started
again; the scheduler re-arms the timeout of the guilty ring itself.

Signed-off-by: Craig Andrews <candrews@integralblue.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
index e5ecf0c0d538..538c6a7f4159 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
@@ -1023,14 +1023,13 @@ void amdgpu_multi_ring_reset_helper_begin(const u32 ring_type_mask,
 			continue;
 
 		/*
-		 * Find guilty fences, ie. the fences that didn't signal
-		 * on each ring. At this point there is no way to know
-		 * which one is really responsible for the hang, and no
-		 * way to save any of them, so we treat all of them as guilty.
+		 * Only the job that timed out is guilty. The other rings
+		 * are collateral: their unfinished jobs are backed up and
+		 * re-emitted from the start, like a full GPU reset
+		 * resubmits innocent jobs. If one of them was the real
+		 * cause, it hangs again and is caught by its own timeout.
 		 */
-		ring_guilty_fence =
-			ring == guilty_ring ? guilty_fence :
-			amdgpu_ring_find_guilty_fence(ring);
+		ring_guilty_fence = ring == guilty_ring ? guilty_fence : NULL;
 
 		/*
 		 * Backup current contents of the ring.
@@ -1109,6 +1108,16 @@ int amdgpu_multi_ring_reset_helper_end(const u32 ring_type_mask,
 			continue;
 
 		drm_sched_wqueue_start(&ring->sched);
+
+		/*
+		 * The jobs of the other rings were re-emitted and start over,
+		 * so give them a full timeout. Otherwise a job that was running
+		 * before the reset is judged by the time it already spent, and
+		 * its timeout can fire right after this reset. The scheduler
+		 * re-arms the timeout of the guilty ring itself.
+		 */
+		if (ring != guilty_ring)
+			drm_sched_resume_timeout(&ring->sched, ring->sched.timeout);
 	}
 
 	return 0;
-- 
2.56.1

