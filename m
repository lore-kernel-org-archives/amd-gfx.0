Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B29606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=integralblue.com header.i=@integralblue.com header.a=rsa-sha256 header.s=s202612 header.b=Ufe6meXt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D51F910EE07;
	Mon, 21 Dec 2026 08:36:34 +0000 (UTC)
Received: from smtpauth.rollernet.us (smtpauth.rollernet.us [208.79.240.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 763F910E193
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:02:19 +0000 (UTC)
Received: from smtpauth.rollernet.us (localhost [127.0.0.1])
 by smtpauth.rollernet.us (Postfix) with ESMTP id B4C65280280F;
 Sun, 20 Dec 2026 22:02:16 -0800 (PST)
Received: from irrational.integralblue.com
 (pool-173-76-3-207.bstnma.fios.verizon.net [173.76.3.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (Client did not present a certificate)
 by smtpauth.rollernet.us (Postfix) with ESMTPSA;
 Sun, 20 Dec 2026 22:02:14 -0800 (PST)
Received: by irrational.integralblue.com (Postfix, from userid 1000)
 id 1664B5FF710; Mon, 21 Dec 2026 01:02:13 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=integralblue.com;
 s=s202612; t=1797832933;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=t3BiRHcWl6YOqvA2Oh18MgqoHZkjbp4UX/91h+S5Ous=;
 b=Ufe6meXtx9l4p/2EukvERx1Awj5wFpLQpRmgAKDK+Ebuv7q38G9kakxchUA1fjQQtmjHEO
 DXBLOdwB5PSoF51733tQrIXxch8vTuz2YNE98zNvvhnvLL8mgjxm4ggnCCxfpJ9qYzU7dU
 xi68cLGGeKx6hfQH8LyFg2g1FuJHp6g1zhzI09FwTM7uFIZuHLhiQuiva6FFOikfLiqwuF
 QC1xPV3Q2V/Mk74AmgOYwijZd9gKkP+iGGSDFZUAEAtgD14zMHF5VaMY2o52z9kUKnk2pm
 X36o9wG1WbVunOoFHZfaHBkCqV8FeZWqdUfvnN3bq779ZugjCXdbwz22zGDja7kybXNpM9
 h6QiFcwctsfIpQQF85N9wId30nAV4qE7w5cZkL3ksVEIMMv2KNMwscHMzF0zew3ECiu3Gd
 5gdVeEqKOOQE+xOFRiyOBrRhdS0cFzfAU/eCAt37eFPp3WhHPnFbGFtORnJHd68qxrPXEi
 WLFWm1ewimhLr42hfN2f4wZxOQrG7/0eEheCf6ECTKcnVjmWGecpIHi4hKSalowXaySL7S
 ENBR7ug8X0QkTwGjjtkl9wlRLiD2Nk9v2jL/kMq2/E6SQYtc/REbOD/ONY4KvD9mXnIioc
 2fSt0ivbfD5E7jJUD2AE+xUwfgWNq2nsesJgSP0+VZsP8IDNIe+6A=
From: Craig Andrews <candrews@integralblue.com>
To: amd-gfx@lists.freedesktop.org
Cc: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Craig Andrews <candrews@integralblue.com>
Subject: [PATCH 1/3] drm/amdgpu: skip the reset when the timed out job has
 signaled
Date: Mon, 21 Dec 2026 01:02:07 -0500
Message-ID: <20261221060209.195066-2-candrews@integralblue.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221060209.195066-1-candrews@integralblue.com>
References: <20261221060209.195066-1-candrews@integralblue.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rollernet-Abuse: mailto:abuse@rollernet.us https://www.rollernet.us/policy
X-Rollernet-Submit: Submit ID 1c522d.6b28c0e6.87e4c.0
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

A reset that affects several rings, such as the IP block soft reset,
completes the unfinished jobs of every ring of the IP block: they are
re-emitted, or skipped when their context is guilty. The timeout of such
a job on another ring can already be pending. When it runs, the job has
signaled, but amdgpu_job_timedout() resets the IP block again, which
cancels the work of the other rings a second time.

Seen on Polaris (gfx8): comp_1.0.1 timed out and its process was blamed,
then 100 ms later

  ring comp_1.3.0 timeout, signaled seq=26394, emitted seq=26394
  Starting gfx_v8_0 IP block soft reset

for a job that the first reset had completed.

Process the fences of the ring first, and report a false timeout when
the job's hardware fence has signaled. The scheduler puts the job back on
the pending list and frees it as usual.

Signed-off-by: Craig Andrews <candrews@integralblue.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
index 8689a3c933b2..9fde07a20cf5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
@@ -102,6 +102,22 @@ static enum drm_gpu_sched_stat amdgpu_job_timedout(struct drm_sched_job *s_job)
 		return DRM_GPU_SCHED_STAT_ENODEV;
 	}
 
+	/*
+	 * A reset started for another ring of the same IP block can complete
+	 * this job (re-emitted, or skipped because its context was guilty)
+	 * while this timeout is already pending. The job is not hung then, and
+	 * another reset would only cancel the work of other rings again.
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
2.56.1

