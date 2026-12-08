Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97FF0606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 21:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BS5rJhZT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 376BD10FE6C;
	Tue,  8 Dec 2026 21:29:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8EF6810FE6C
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 21:28:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 142BA62492;
 Tue,  8 Dec 2026 21:28:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BB8E1F00A14;
 Tue,  8 Dec 2026 21:28:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796765334;
 bh=rrsbTQsiR5rVBMbx0MneY2rLsiQDYHKvUGFNxAOV90I=;
 h=Date:From:To:Cc:In-Reply-To:References:Subject;
 b=BS5rJhZTWxDDy59VyFdirW3lscGu6UL3FAyApx9kLA6GXx/bg1fPL85i8FvJlVxIM
 0eOY5usAtK9kVswgMW7qgnRiC4IdxTnsmwHiQsYadT3vFeGEB0iEpBnAZ+6TZPVsV1
 IXvS0WOqhYPaC2GlpFOHOXCW8M35IDuQ9IWoYi+Jkh2vok3ZgfBbG887+CBKRS6p+U
 0jp1selWDi8U0+MSRJMY7NMRTRKHEya27jKBPZoNneH/51mgeSuV6UnRRROxbtKFhN
 IAGXhwKpoEs27rWicW2kn8qYXAsqgR3/Vgfi9lNQzFm+aIYKcOVsnioHL6Lh3d16p7
 3OC+ajUfprUrw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
 by mailfauth.stl.internal (Postfix) with ESMTP id D6963780043;
 Tue,  8 Dec 2026 16:28:53 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
 by stl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 16:28:53 -0500
X-ME-Sender: <xms:lXYYa88llSzbq56Hj9Xg1KO5MCmawnOGwOZZYqciU-kqL9JGWX2pNg>
 <xme:lXYYa_jm2zOQmNn_7WhwmUB3LFCpMSP3ePAc9L5X8AL17e-beWTOcDxXPVdgxDYPT
 3iWrrezD0fPOpfW8c_BIj-V9rJSl75_tyojr0MBrh8NGs0UV88dOVs>
X-ME-Proxy-Cause: dmFkZTGTGvKXT5llskpu9+++uWaRiaHMh0+hzOKgs917Ia7xhr2i0cWJEcZ3ZJr/Bpjh6P
 u9teW/TBwxGGNeixBK4h/zMf+mFHfVqEQa6MW8Vt2yaeD40xjE06QFQULRwKKMB/SAHLw1
 7iM3WL1UPMuMZMfZbDqaE77V9Bpg4RcANN0MYkcBvokMVaacCafAM+mwV37DAg0JuRijsC
 mMMVcxLfc3WXyMWHTS5aFcNu6pdWSWZvewzR54tELNd8g7CrfnO2UkFx8QbKEGgSMnwHHh
 e2A1wcnjbeQFFKldj0/F8j+o/85psKRwObH0PHeAkuHPPAvEN+ZH8evOzv6Jq+8asH4tA6
 dDqvNOPxk1S4ESH1DMoXcrLUKr2qimr7ZF4ACFlrKfU0Rwg+muh3nVxwX+8PKLEWSaaIJj
 gPxiHcy4Crk2FaeagQgJGtVsT3j8xH0rvv8e45hPhi0ZI9t0EbDl5dR2pwGn3DtRZ0H3R3
 0zke065ehV8z5P9KVrrTvt2u2d4zg/jMlSElU9bEKbOscv1d7+6SuvPZ9zlVH9/ZctMgv5
 QFc+fZdX/xrtnROCjlZl0zyzqEvln23JquibwGFukIk/tq8VLy+o99CUtLwrrZ8l42nThG
 50aaUmnGnTbB+t4G5rQvtQ+xbbmt819mwjaJk3P6Brmx5YZXHPChKL6OlmFg
X-ME-Proxy: <xmx:lXYYazLUIt353aN5RYmbMDAH6Sz2zz2DTSxDJttz2FGVSuG3BQnzpw>
 <xmx:lXYYa35OBK5SPGgz3GuFXY-QwBXqwG4S39_JKrwRUCwQq-wvzYCsRw>
 <xmx:lXYYa0nPR8TlenMUR6k4noaTQtNGv8fllGZOA0J2TuZpGVTrV8BjHQ>
 <xmx:lXYYa0RuucET64gAkpj3PJFTPl_WRQlsDV11zev58pznkggi98jeIg>
 <xmx:lXYYa5hNh44gXPhk9-Ul4_3wgvn-5rwj66L-oLxM9iQrRtg9tgRhtX3f>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
 id 8F522F60088; Tue,  8 Dec 2026 16:28:53 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: A62GmMU3vmcs
Date: Tue, 08 Dec 2026 16:28:33 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, 
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>,
 "Rik van Riel" <riel@surriel.com>, amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net,
 sched-ext@lists.linux.dev, linux-mm@kvack.org
Message-Id: <20261208195337.14861-7-mason@kernel.org>
In-Reply-To: <20261208195337.14861-1-mason@kernel.org>
References: <20261208195337.14861-1-mason@kernel.org>
Subject: [PATCH bpf-next v4 6/7] bpf: add bpf_task_real_parent()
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A task's real_parent can be a stale pointer once the task has been
reaped, or while it is still being forked. BPF programs that follow it
cause a use-after-free.

Add a kfunc that returns NULL instead, so that programs have a safe way
to get the parent. Nothing changes for programs that read real_parent
themselves.

The kfunc looks at rcu_users to see if fork has set the parent yet, so
copy_process() now sets that with a release.

Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/bpf/helpers.c | 18 ++++++++++++++++++
 kernel/fork.c        |  4 +++-
 2 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index 1b88725ee2729..af452e8294938 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -3131,6 +3131,23 @@ __bpf_kfunc struct task_struct *bpf_task_from_pid(s32 pid)
 	return p;
 }
 
+/**
+ * bpf_task_real_parent - Get the parent of a task. This takes no reference, so
+ * the parent is only valid until the end of the program's RCU read-side critical
+ * section. NULL is returned if the task has been reaped, if fork hasn't set its
+ * parent yet, and for init_task.
+ * @p: The task whose parent is being returned.
+ */
+__bpf_kfunc struct task_struct *bpf_task_real_parent(struct task_struct *p)
+{
+	guard(rcu)();
+	/* copy_process() sets real_parent before rcu_users. */
+	if (!pid_alive(p) || !refcount_read(&p->rcu_users))
+		return NULL;
+	smp_acquire__after_ctrl_dep();
+	return rcu_dereference(p->real_parent);
+}
+
 /**
  * bpf_task_from_vpid - Find a struct task_struct from its vpid by looking it up
  * in the pid namespace of the current task. If a task is returned, it must
@@ -5455,6 +5472,7 @@ BTF_ID_FLAGS(func, bpf_call_rcu_tasks_trace, KF_IMPLICIT_ARGS)
 BTF_ID_FLAGS(func, bpf_dynptr_from_file)
 BTF_ID_FLAGS(func, bpf_dynptr_file_discard, KF_RELEASE)
 BTF_ID_FLAGS(func, bpf_timer_cancel_async)
+BTF_ID_FLAGS(func, bpf_task_real_parent, KF_RCU | KF_RCU_PROTECTED | KF_RET_NULL)
 BTF_KFUNCS_END(common_btf_ids)
 
 static const struct btf_kfunc_id_set common_kfunc_set = {
diff --git a/kernel/fork.c b/kernel/fork.c
index 23f1022189d67..005ac26662050 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2523,8 +2523,10 @@ __latent_entropy struct task_struct *copy_process(
 	/*
 	 * One for the user space visible state that goes away when reaped.
 	 * One for the scheduler.
+	 *
+	 * The release pairs with bpf_task_real_parent().
 	 */
-	refcount_set(&p->rcu_users, 2);
+	refcount_set_release(&p->rcu_users, 2);
 
 	/*
 	 * Copy seccomp details explicitly here, in case they were changed

