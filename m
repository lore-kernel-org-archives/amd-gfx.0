Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DDD8606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 14:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkMZMPPn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71CE410F6D0;
	Mon, 14 Dec 2026 14:40:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A45D10F6D0
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 14:40:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0FE764059A;
 Mon, 14 Dec 2026 14:40:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D02F61F00936;
 Mon, 14 Dec 2026 14:40:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797259229;
 bh=eQ/93UpNjt+LJRpqK3Ju1kop/M07+GiySTAVKPcJTyE=;
 h=Date:From:To:Cc:Subject;
 b=MkMZMPPnmZLcaiYkO2kroSDefVX86PkAWsmDMrE+zHJOTr3W52vAken6X4zxn45+W
 le1us1NGTLkMeF09JpUQZEY1peAJwwhTDlFIUdSvo95U7RTsuVQk93wEJrcfGNaw/q
 NtMNBcw2afw0VsYxTVljC0vFd5N9oUjkvrPpKCeGH3k6NikIPL4klX2EnVA0heFYiO
 a/LbRwqT4WtjHkhmGIrO4uYkputDfjk9IAL0hVqx6oedXIor8bP2otiJHrb3eRFnRk
 41bcMkNvkY1noN/PGKteN6FoI7Hhz3niRcuvCqkWw74yQ/X2Tq0mtcSIad/7zU25+6
 Q0A6LyedN5z7A==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
 by mailfauth.stl.internal (Postfix) with ESMTP id 6CC5E780043;
 Mon, 14 Dec 2026 09:40:29 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
 by stl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 09:40:29 -0500
X-ME-Sender: <xms:3f8fa9RnCSTbGNobIVi-Au7a-kcyww4miVXT98FB8tL5279dwYcYiA>
 <xme:3f8faxmBSDYi3nLRS3rXeZX4taxZaDfj1WUxtV-oVq8z0MeHLCD9GWtl7jeENrPH2
 uSDGPbJucQP8B2G86MR3so4UMvtjGapiXUxcAysFocft_MlDc6PcS_E>
X-ME-Proxy-Cause: dmFkZTGvpjXsXHizpaFu6RW4GuKNcz/Ghj4swQhRkeQqSD8HbbVsRn2rzfKNY4ywEuK2KN
 m0zwzxX4zdDgjFLAaWlTVmaY3Art0o+Ec3/CrX/AI5/GKFkBkE9cupLYHZ0GCqRtcsxoso
 QAUgkZVFHrwxU0OqZyGdYB82PCAN1RC+4qh4TsoBe8gl3gwb26N35hEma0+YKKRxieFXOh
 Uclu8UePlLTu7T7x5gxYW69NrY4m1U5wZObJIYNGe84YKnlC5s0J6pncyxb8ZK2LrnRL70
 MZKdUVtAQfZthFAGgtLVpFb5ifTHNgctDN342H2I6c0ygyhtn0cIpwwDZ3RR08hrEV0zOB
 tXkSXdtQkkb+QtSwgzblYIBky2k7IuG3hJ0CauA+34BjDndKBRluX/EDCODxOIqtqyXx+i
 mjLiYlWrQ+74wJ78UpNym/ftdsFXM2KbNaRKgOzK81/T4vK11f3l2WuQKVjC1aFMsTy36B
 zd6NCewHdyI/6vukDohZj1vjsxEmQ+yUO80xECIHfbiJAZ4ou9EnZEe2jB+NO0vkgEFBsU
 S97hL8X6HR/OUjUbvGLzcEyfPKVt43hwyyGkANvzExnUVH346ikeYWLKPOVtlGfCTZdZcB
 B4VuH/gddtdNQ7rfeBy231iQcF6y2Y4JX+TeviEyssxs1Z8Rrr0qRezWVYsA
X-ME-Proxy: <xmx:3f8fawCe7-1a3n2Y3E7nCVZDsdcUEZy-CjzJJzUvn-5JQSo8r92UeA>
 <xmx:3f8fa1EmrnGCIh98m0EjM60ai2Mwb9Z6yKkfof0LrBDSVBAYEJjd8A>
 <xmx:3f8fa3PrXPWeoHhJNbKxHVem5LpkgS-SrHgNiExR-5mVihGkNcvQpg>
 <xmx:3f8fa25Hqsmr9WeRjlyLlYcpLQZDlyNM9AvdbmntkpSKJ-eO1IfPSA>
 <xmx:3f8fa6htlZinGONI-PE2YDTaDZ3Wh496ZEX50QRkrMSSWFFZTvHbFsj6>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
 id 3DCD0F6008B; Mon, 14 Dec 2026 09:40:29 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AG4bwTf-g7fF
Date: Mon, 14 Dec 2026 09:40:09 -0500
From: "Chris Mason" <mason@kernel.org>
To: Felix.Kuehling@amd.com, alexander.deucher@amd.com,
 christian.koenig@amd.com, amd-gfx@lists.freedesktop.org
Cc: airlied@gmail.com, simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261210034638.14864-1-mason@kernel.org>
Subject: [PATCH] drm/amdkfd: fix exit races in kfd_create_process()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KFD_IOC_DBG_TRAP_ENABLE causes a use-after-free or an oops if the
debugged process exits at the same time.

create_process() takes a reference on the debugged thread's group
leader. But nothing keeps the leader once that thread has been reaped,
so it may already have been freed. kfd_create_process() also reads the
thread's mm several times, although an exiting thread sets it to NULL.

The fix used here is to read the leader and the mm only once, and to
take a reference before they can go away.

Fixes: 0ab2d7532b05 ("drm/amdkfd: prepare per-process debug enable and disable")
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Chris Mason <mason@kernel.org>
---
This is an AI generated fix, on top of v7.4-rc6.  It isn't
tested on hardware.

It's from this series, and Alexei only took the bpf patches:
https://lore.kernel.org/all/20261208195337.14861-1-mason@kernel.org/

 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c |  2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |  3 ++-
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 33 +++++++++++++++---------
 3 files changed, 24 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
index 3984b2c3bf45d..a46a4e498ac51 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
@@ -3363,7 +3363,7 @@ static int kfd_ioctl_create_process(struct file *filep, struct kfd_process *p, v
 		return -EINVAL;
 	}
 
-	process = create_process(current, false);
+	process = create_process(current, current->mm, false);
 	if (IS_ERR(process)) {
 		mutex_unlock(&kfd_processes_mutex);
 		return PTR_ERR(process);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 70d67f9d8cd75..e70d47ec8617d 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -1113,7 +1113,8 @@ struct amdkfd_ioctl_desc {
 };
 bool kfd_dev_is_large_bar(struct kfd_node *dev);
 
-struct kfd_process *create_process(const struct task_struct *thread, bool primary);
+struct kfd_process *create_process(const struct task_struct *thread,
+				   struct mm_struct *mm, bool primary);
 int kfd_process_create_wq(void);
 void kfd_process_destroy_wq(void);
 void kfd_cleanup_processes(void);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 336c66d9c5a73..6d35dd7db4c6f 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -66,8 +66,6 @@ static struct workqueue_struct *kfd_process_wq;
  */
 static struct workqueue_struct *kfd_restore_wq;
 
-static struct kfd_process *find_process(const struct task_struct *thread,
-					bool ref);
 static void kfd_process_ref_release(struct kref *ref);
 
 static void evict_process_worker(struct work_struct *work);
@@ -966,9 +964,11 @@ static void kfd_process_free_id(struct kfd_process *process)
 struct kfd_process *kfd_create_process(struct task_struct *thread)
 {
 	struct kfd_process *process;
+	struct mm_struct *mm;
 	int ret;
 
-	if (!(thread->mm && mmget_not_zero(thread->mm)))
+	mm = get_task_mm(thread);
+	if (!mm)
 		return ERR_PTR(-EINVAL);
 
 	/* If the process just called exec(3), it is possible that the
@@ -999,13 +999,13 @@ struct kfd_process *kfd_create_process(struct task_struct *thread)
 	}
 
 	/* A prior open of /dev/kfd could have already created the process.
-	 * find_process will increase process kref in this case
+	 * kfd_lookup_process_by_mm will increase process kref in this case
 	 */
-	process = find_process(thread, true);
+	process = kfd_lookup_process_by_mm(mm);
 	if (process) {
 		pr_debug("Process already found\n");
 	} else {
-		process = create_process(thread, true);
+		process = create_process(thread, mm, true);
 		if (IS_ERR(process))
 			goto out;
 
@@ -1025,7 +1025,7 @@ struct kfd_process *kfd_create_process(struct task_struct *thread)
 	}
 out:
 	mutex_unlock(&kfd_processes_mutex);
-	mmput(thread->mm);
+	mmput(mm);
 
 	return process;
 }
@@ -1680,7 +1680,8 @@ void kfd_process_set_trap_debug_flag(struct qcm_process_device *qpd,
  * On return the kfd_process is fully operational and will be freed when the
  * mm is released
  */
-struct kfd_process *create_process(const struct task_struct *thread, bool primary)
+struct kfd_process *create_process(const struct task_struct *thread,
+				   struct mm_struct *mm, bool primary)
 {
 	struct kfd_process *process;
 	struct mmu_notifier *mn;
@@ -1692,13 +1693,20 @@ struct kfd_process *create_process(const struct task_struct *thread, bool primar
 
 	kref_init(&process->ref);
 	mutex_init(&process->mutex);
-	process->mm = thread->mm;
-	process->lead_thread = thread->group_leader;
+	process->mm = mm;
 	/*
 	 * Take the reference on the lead thread before the process can be
 	 * released through kfd_process_wq_release(), which drops it again.
+	 * A process that's being debugged can exit meanwhile.
 	 */
-	get_task_struct(process->lead_thread);
+	rcu_read_lock();
+	if (pid_alive(thread))
+		process->lead_thread = get_task_struct(READ_ONCE(thread->group_leader));
+	rcu_read_unlock();
+	if (!process->lead_thread) {
+		err = -ESRCH;
+		goto err_lead_thread;
+	}
 	process->n_pdds = 0;
 	process->queues_paused = false;
 
@@ -1816,8 +1824,9 @@ struct kfd_process *create_process(const struct task_struct *thread, bool primar
 err_process_pqm_init:
 	kfd_event_free_process(process);
 err_event_init:
-	mutex_destroy(&process->mutex);
 	put_task_struct(process->lead_thread);
+err_lead_thread:
+	mutex_destroy(&process->mutex);
 	kfree(process);
 err_alloc_process:
 	return ERR_PTR(err);

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
