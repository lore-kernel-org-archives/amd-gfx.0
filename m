Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A11606A333
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=integralblue.com header.i=@integralblue.com header.a=rsa-sha256 header.s=s202612 header.b=OgGP2RDi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71F4910F83E;
	Tue, 22 Dec 2026 08:35:40 +0000 (UTC)
Received: from smtpauth.rollernet.us (smtpauth.rollernet.us [208.79.240.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E30A10E473
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 02:26:03 +0000 (UTC)
Received: from smtpauth.rollernet.us (localhost [127.0.0.1])
 by smtpauth.rollernet.us (Postfix) with ESMTP id B244D280280A;
 Mon, 21 Dec 2026 18:25:59 -0800 (PST)
Received: from irrational.integralblue.com
 (pool-173-76-3-207.bstnma.fios.verizon.net [173.76.3.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by smtpauth.rollernet.us (Postfix) with ESMTPSA;
 Mon, 21 Dec 2026 18:25:59 -0800 (PST)
Received: by irrational.integralblue.com (Postfix, from userid 1000)
 id C69D660892E; Mon, 21 Dec 2026 21:25:48 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=integralblue.com;
 s=s202612; t=1797906348;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=6E4xeXnhJhOOdabvCTOm51lSEE66Ku1Jm6ZJbVRWi3Q=;
 b=OgGP2RDiPH5kgUuci8E2pSyQPC0WpIV4dUYmjhwqHYozoQDu2ndH4ZVEXoYvo+UTZEMa33
 rekCMc1lZPSpU4uQMpRjOM039PQ+0ba2AdlvMDQYK7xWErvSZUygpJjLrw4yw9/A6y2U/W
 iAn1n22I5gXqVZLAtGbZSM8Xd+OgeN88jj5NzNQNpwfByBEj6fkO4zdnhNLOuoweyxbyQW
 CJdx49tWgIuepxtsZzlBF8zjbUDJaL1XXdz2C53IkVE0mmtmoogA/dZL1s66ZC+bKWDgQH
 iWj6zShcp492mWAM+wkxyIZPFskQ/cQtOnYj8U7hpOiBQJe7ca+kec78vIurRvgr4yy/wj
 ONqXs4vtGHWdITA/19cHtec/BHFv6fDCHfx8YRnZio0YqzA4R8Z5RmUuhU+OCTfoCeklNj
 HO9hnSi2dumgLX6zQCAt4KjTo7qpJ1pXvezugBaSxBFLMYZKM79+tB3UXSaDbVU2r5PhGU
 Qh1iSgmSWEDj83yItl4ADH3ywUxKaqxWl8hXCCecpyl17s+ga0uLtzq9+Ds1tSCLZRvHEz
 c3aA48dLLKsyoJtlnw+5+tbnTTOu26CWceWNk2PYcL+rbfkqsefY9yK3Fp6yBsDr8O+Bu0
 3nwHuaXEq8lkB3njdqa/UV//AX0nudKPH4t96p/ZNKsk6F8f6Io1I=
From: Craig Andrews <candrews@integralblue.com>
To: amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, christian.koenig@amd.com,
 timur.kristof@gmail.com, candrews@integralblue.com
Subject: [PATCH v2] drm/amdgpu: skip the reset when the timed out job has
 signaled
Date: Mon, 21 Dec 2026 21:25:46 -0500
Message-ID: <20261222022546.24794-1-candrews@integralblue.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rollernet-Abuse: mailto:abuse@rollernet.us https://www.rollernet.us/policy
X-Rollernet-Submit: Submit ID 1ca99f.6b29dfb7.82950.0
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:35:39 +0000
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

A reset that affects several rings, such as the IP block soft reset,
completes the unfinished jobs of every ring of the IP block: they are
re-emitted, or skipped when their context is guilty. The timeout of such
a job on another ring can already be pending. When it runs, the job has
completed, but amdgpu_job_timedout() resets the IP block again, which
cancels the work of the other rings a second time.

Seen on Polaris (gfx8): comp_1.0.1 timed out and its process was blamed,
then 100 ms later

  ring comp_1.3.0 timeout, signaled seq=26394, emitted seq=26394
  Starting gfx_v8_0 IP block soft reset

for a job that the first reset had completed.

Report a false timeout when the job's hardware fence has signaled. The
scheduler puts the job back on the pending list and frees it as usual.

Process the fences of the ring first, because the pending timeout can run
before the fence interrupt is handled. Traced on the same GPU without
that call, with times relative to amdgpu_multi_ring_reset_helper_end():

  102 us  amdgpu_job_timedout()   comp_1.1.0 fence in memory 17960,
                                  last_seq 17959, sync_seq 17960
  116 us  amdgpu_device_ip_soft_reset()
  298 us  amdgpu_fence_process()  from the interrupt

Signed-off-by: Craig Andrews <candrews@integralblue.com>
---
v2:
- Keep the amdgpu_fence_process() call that Timur asked about, and explain
  it in the comment and the commit message. Without it, the interrupt was
  handled too late in 2 of 10 pending timeouts in a traced test.
- Sent alone; patches 2 and 3 of v1 are dropped.

Tested on an RX 580 (7.4.0, soft recovery disabled to force IP block
resets, plus a local fix for the SPM VMID hang): in 123 resets, all 12
pending timeouts were skipped.

v1: https://lore.kernel.org/amd-gfx/20261221060209.195066-2-candrews@integralblue.com/

 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
index 8689a3c933b2..6d39c3c4f2a3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
@@ -102,6 +102,26 @@ static enum drm_gpu_sched_stat amdgpu_job_timedout(struct drm_sched_job *s_job)
 		return DRM_GPU_SCHED_STAT_ENODEV;
 	}
 
+	/*
+	 * A reset started for another ring of the same IP block can complete
+	 * this job (re-emitted, or skipped because its context was guilty)
+	 * while this timeout is already pending. The job is not hung then, and
+	 * another reset would only cancel the work of other rings again.
+	 *
+	 * This can run about 100 us after that reset, when the GPU has written
+	 * the fence but its interrupt was not handled yet, so process the
+	 * fences here.
+	 */
+	amdgpu_fence_process(ring);
+	if (s_job->s_fence->parent &&
+	    dma_fence_is_signaled(s_job->s_fence->parent)) {
+		dev_info(adev->dev,
+			 "ring %s timeout, but the job has signaled, skipping reset\n",
+			 s_job->sched->name);
+		drm_dev_exit(idx);
+		return DRM_GPU_SCHED_STAT_NO_HANG;
+	}
+
 	/*
 	 * Do the coredump immediately after a job timeout to get a very
 	 * close dump/snapshot/representation of GPU's current error status
-- 
2.98.0

