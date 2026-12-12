Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F63606A685
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 09:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yuP2juae
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0217810ECF3;
	Sat, 12 Dec 2026 09:32:30 +0000 (UTC)
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com
 [209.85.210.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7BB2C10E053
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 05:15:17 +0000 (UTC)
Received: by mail-pf1-f175.google.com with SMTP id
 d2e1a72fcca58-8bddb1172a4so261698b3a.1
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 21:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797052517; x=1797657317; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=yvflPmTcLMJ7VdLMWEO0kI8sKFSUHOMSPbFwlIm1ddg=;
 b=yuP2juaejKToLocU191VeClKwZvWYscvu8o2tf8RCiyapoejOybZt89WYNyFF+h7NE
 hFmlz+7ghWRkR4cLCvP8M3boR8C6zD1N2L1oxxFhJojVnuJmxfu/iIbS14gvhi3unrx1
 wAxftXhPClkCdP1asfw/+zDmQ/LeF8xOlehokvPVX4bobwDVQWR5BW6TH6QcGa619uc2
 5+1cGayDasb5+tYxFoV/p6LqRMqgh1S2JwMmX8W4dw0XUEJWi3kFdJp+ovh+va87oxQD
 xTIgjIWn3nXNGZ23RPlG4JKsTvm3cObEH/cgfSSMH9UBoe85hgAD+tXF+vPPNI8rUDBS
 SHow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797052517; x=1797657317;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yvflPmTcLMJ7VdLMWEO0kI8sKFSUHOMSPbFwlIm1ddg=;
 b=LtcVXWf+/YBcb966r2HF8aQXTVxRQhTWlDG4wLl6WFbSvO9dLNJ3Deva6j6lTS0rvG
 sgZjG4jITcp493WkOni7cpLOw2TJpqXh9tsMScNwRShEUkYuYgIAuvuV+8Q5E+HnTtkg
 5DVOZSiQeoFgtuHadUn/fvJgK5F0a60nJ2uuF6aTr6Qu8bRDDYnTZEf5QblQeI6XwPQx
 YKRl5MW/Huy7nTEcAvoCUfhVTpD3ocEW/FVDLTdJNfpJrxpw28rrtS/MkY5XtdaNp9Jm
 A5xvFpqfETxO+JmzA762IpWes5DFh4iy5BX641xERZojh84v7y3T+pN7qo7vU5YIyr/X
 1Bjw==
X-Forwarded-Encrypted: i=1;
 AL+hErGSzcg78FqfRGOlWKSvOH6UCosUAOkQ2FvNztLQUO7iv8md2GZwYtfvmIPwbdaZNuPH9St9wlyo@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG37Sv0rSOnkZQ3hdzjcx7J80ZZ77tm6TRs7ah7WvdW7DlyT98d
 ISOYQbpdandb8UQnTU2MEwgzIspv0qvd1Q/GRuNfJsygOEaokqFHoVBu
X-Gm-Gg: AZFdTZeiRsm747kc8j4xpaHBY1FjRDf2/agSpikBST2nlJ5zWE115/fxxC+6Xz2/Fmv
 pMFm5OTdV0AZwkxMBjDxGWPMG0rWD8SvspSY+oMkDxPYLZY0UMtUdY+5BV20zkNT9f4XBNY7rvV
 GutDGo9bK4CMAehqvGSmEaIlBvKqbjxQGhQ6ZriinFVvHMGPu1K5pcNOUtJ3rKiigPLfHXFw9Bh
 CE6CqAGpVpBBa3UtN6Gna/VCfz3zAHe6Hhs7MgD1zhnWuruVBY/dKL0FhBu2DEdEs0d4qk0kncY
 DqZbSBU5CUH5aOxZ6pbPahnYbrf1UHiPWJ/TNr3W0CPX32q9jY0e/Q5rzRkCFhgtmnSYkuifB7S
 8PjqgVD2aN/0f4TGZ1zGd1PBdKSw/XliI6DecL1O1jqa/+PREtJxwIZ5a5aW96HMxR5ygfsDEmp
 JFBGRUU+5gha2p353tlAHlsd2E1Ix8nerfs0McjqMFPhiRg/JnD1xB7gqyXsYSPopNIuD5ARNbU
 09w5MaHoH2q6C11bswtQeOvqX70iErFvEY08ISf5Zj3FE9y8KA6ZJsvAZ+OTbfmgMq6MFXsgOkr
 7hlxLT8T6d7JEOkBMGdU2/jm0Q==
X-Received: by 2002:a17:90b:2e52:b0:3b8:adae:e1d2 with SMTP id
 98e67ed59e1d1-3b8dd48a59emr1394849a91.4.1797052516954; 
 Fri, 11 Dec 2026 21:15:16 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f28459efsm3047778b3a.52.2026.12.11.21.15.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 21:15:16 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Li Sheng <wirsbf@gmail.com>
Subject: [PATCH] drm/amdkfd: protect SVM range walk in
 kfd_criu_checkpoint_svm()
Date: Sat, 12 Dec 2026 13:15:11 +0800
Message-ID: <20261212051511.208514-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 12 Dec 2026 09:32:28 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kfd_criu_checkpoint_svm() walks svms->list without holding svms->lock,
while criu_checkpoint() only holds p->mutex. Inside the loop it calls
svm_range_get_attr(), which calls flush_work(&p->svms.deferred_list_work)
and can synchronously unlink and free the current or next prange, leading
to a use-after-free on prange->list.

Flush deferred_list_work and snapshot each range's (start, npages) into
a temporary kvcalloc() buffer under svms->lock and svm_range_lock(prange)
(matching kfd_criu_checkpoint_events()), then drop the locks before
calling svm_range_get_attr() and copy_to_user().

Taking p->mutex -> svms->lock -> prange->lock matches
svm_range_get_info() and svm_range_switch_xnack_reserve_mem();
svm_range_get_attr() already flushes deferred_list_work under p->mutex,
and svm_range_deferred_list_work() does not acquire p->mutex.

Fixes: 9d5dabfeff3c ("drm/amdkfd: CRIU Save Shared Virtual Memory ranges")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
Compile-tested only with W=1 (CONFIG_HSA_AMD_SVM=y).

A few related issues I noticed along the same path, left out here to keep
this fix minimal and focused on the UAF (happy to follow up if you'd like):

- Unbounded user_priv_data copy: like kfd_criu_checkpoint_events() and
  kfd_criu_checkpoint_queues(), kfd_criu_checkpoint_svm() does not
  receive args->priv_data_size, so if svms->list grows or shrinks on an
  unfrozen process after svm_range_get_info(), copy_to_user() can write
  past the caller's SVM slice or leave trailing bytes uninitialized
  (returning -EAGAIN on mismatch would avoid that).
- Synchronous mmput(mm) under p->mutex: kfd_criu_checkpoint_svm()
  releases mm via mmput(mm) while criu_checkpoint() holds p->mutex;
  mmput_async(mm) would avoid running exit_mmap() ->
  kfd_process_notifier_release_internal() synchronously under p->mutex
  if the target exits concurrently.
- Stale count in svm_range_get_info(): svms->list is counted under
  svms->lock without first flushing svms->deferred_list_work.
- Post-unlock attribute lookup: calling svm_range_get_attr() after
  dropping svms->lock assumes a frozen process (per its existing comment);
  if preferred, I can serialize the attributes directly under svms->lock
  instead of taking the (start, npages) snapshot.

 drivers/gpu/drm/amd/amdkfd/kfd_svm.c | 42 +++++++++++++++++++++-------
 1 file changed, 32 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index ed5e33188..ad055e7ad 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -4337,10 +4337,12 @@ int kfd_criu_checkpoint_svm(struct kfd_process *p,
 	struct kfd_ioctl_svm_attribute *query_attr = NULL;
 	uint64_t svm_priv_data_size, query_attr_size = 0;
 	int index, nattr_common = 4, ret = 0;
+	size_t i = 0, num_ranges = 0;
 	struct svm_range_list *svms;
 	int num_devices = p->n_pdds;
 	struct svm_range *prange;
 	struct mm_struct *mm;
+	u64 *ranges = NULL;
 
 	svms = &p->svms;
 
@@ -4380,17 +4382,38 @@ int kfd_criu_checkpoint_svm(struct kfd_process *p,
 		goto exit_query;
 	}
 
-	index = 0;
-	list_for_each_entry(prange, &svms->list, list) {
+	flush_work(&svms->deferred_list_work);
+	mutex_lock(&svms->lock);
+	list_for_each_entry(prange, &svms->list, list)
+		num_ranges++;
+
+	if (num_ranges) {
+		ranges = kvcalloc(num_ranges, 2 * sizeof(*ranges), GFP_KERNEL);
+		if (!ranges) {
+			mutex_unlock(&svms->lock);
+			ret = -ENOMEM;
+			goto exit_priv;
+		}
 
+		list_for_each_entry(prange, &svms->list, list) {
+			svm_range_lock(prange);
+			ranges[2 * i] = prange->start;
+			ranges[2 * i + 1] = prange->npages;
+			svm_range_unlock(prange);
+			i++;
+		}
+	}
+	mutex_unlock(&svms->lock);
+
+	for (i = 0; i < num_ranges; i++) {
 		svm_priv->object_type = KFD_CRIU_OBJECT_TYPE_SVM_RANGE;
-		svm_priv->start_addr = prange->start;
-		svm_priv->size = prange->npages;
+		svm_priv->start_addr = ranges[2 * i];
+		svm_priv->size = ranges[2 * i + 1];
 		memcpy(&svm_priv->attrs, query_attr, query_attr_size);
-		pr_debug("CRIU: prange: 0x%p start: 0x%lx\t npages: 0x%llx end: 0x%llx\t size: 0x%llx\n",
-			 prange, prange->start, prange->npages,
-			 prange->start + prange->npages - 1,
-			 prange->npages * PAGE_SIZE);
+		pr_debug("CRIU: start: 0x%llx\t npages: 0x%llx end: 0x%llx\t size: 0x%llx\n",
+			 svm_priv->start_addr, svm_priv->size,
+			 svm_priv->start_addr + svm_priv->size - 1,
+			 svm_priv->size * PAGE_SIZE);
 
 		ret = svm_range_get_attr(p, mm, svm_priv->start_addr,
 					 svm_priv->size,
@@ -4409,11 +4432,10 @@ int kfd_criu_checkpoint_svm(struct kfd_process *p,
 		}
 
 		*priv_data_offset += svm_priv_data_size;
-
 	}
 
-
 exit_priv:
+	kvfree(ranges);
 	kfree(svm_priv);
 exit_query:
 	kfree(query_attr);
-- 
2.56.1

