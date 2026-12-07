Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 601A1606A32D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 21:47:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQsnakV4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 017C710F6CF;
	Mon,  7 Dec 2026 21:47:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA0CE10F6CC
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 21:47:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2E94762056;
 Mon,  7 Dec 2026 21:47:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B79D1F00A11;
 Mon,  7 Dec 2026 21:47:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796680036;
 bh=VH+/WYCrB853QNYCoqYxBIleGITD8fJ9CJrVI4xRfcM=;
 h=Date:From:To:Cc:In-Reply-To:References:Subject;
 b=SQsnakV4sFKNS9OOOhnGVLUxGk5YZlh3ZCf2KfYDIpReG0YFyniO1wve0msvBcYmZ
 5VZzmFUInWqPsaPAJRaoRGXKmJCXxU4ruHe7ZocW/vzv7mF68ExEIZ7yxt9UkHHHtK
 0ykLrxL6xSdIIE+HunUoZ8wnwIus3r6CaFbALsA5QcM4Kg2GVtvYbByKwShZ5dfZd+
 KSQhf9XwiGKUhHm1YJc6QPgj68s3A50sLwzWZWzrbw2csMkuly6rTwf1mwDA90iE6O
 TCtBfEcdOdEglB+Ggw0zuta9Q3fZzk6ksU0PPC9L1p5236gki+/ZfpJAPAksMhpmnE
 aFdrOLGKVo2Qw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
 by mailfauth.stl.internal (Postfix) with ESMTP id A4033780043;
 Mon,  7 Dec 2026 16:47:15 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
 by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 16:47:15 -0500
X-ME-Sender: <xms:YykXa7RQH6U1QpKlKbBVDUtXbMy4LcEHCR9IweKbY-p4zjENtJ3byA>
 <xme:YykXa3noVcqUwAoQGt_LZj0KFxqkSSNaCxghYr6tHuonJzWl4LJAbIDo0XhmiFF1Q
 IwdnuBa0ARSYrho78NTHBjG0Tm-GB1wUvF5MBqg3ilHayPfoA-2u0o>
X-ME-Proxy-Cause: dmFkZTEpnKPBEjegt+j4+JNPnoIfxqV0hcmq/JO/nQv2Tgt8WO26Ku4JWaY5+plYjow71X
 cVjyQVJtcB6WJZm2ecKbPrMh9YIISFdhJ4kyuMmgtvzNT5DL6gV8fHol6IXu2esdqlvYXZ
 z1Pw87jHr7xWT63yTKxDFlHJ1xyqQN+Yvorq/XNQFN5hzAoEn2QlCNMrWpnFbf/6GI4+fy
 NYp7CtPoGwOnIyhZdKSQArKejaJ/UncSJGVcyRVtxa5YCZP07+ACK8YDuGXeY1PgBw8mw7
 6Uhfyy4M3zvZmLah7Z8v+8ahAH80gYiqK70V5n56ibRWWiloPUQa193B9Mc6L3wxOFcSQU
 XKflvmbotYZkaFNGgiGGOCPS+6N1FUqs27DFWej0X7/9GMKWoJSHs1ZA4J+H5JGpj9DzG0
 LfXxh2HtrSyIKZKZaqCk7bd/CWW7CDc7NMVFoDSN3o6wBZEJnr3OtqvEIk7wgHJB2+Zxs4
 Mvq3Yzb+i3ipiENgmIr0zb9Bc2d1/MxhPkYtSrmlksr4AGtFvYaLGBpz5QBCrb3zfXF1Qw
 TXoYJeGrPPsWaZuD+puUEUIrFTQn3bmm+nk47wwZo8a8s7yYz2fu5DezKOPxpifIHATq84
 Q/XQqXBF7dqxS3jrcfLtE02TPJrGHTeTtk11F0kUE+7KzHSvsaNgcPFfjYzA
X-ME-Proxy: <xmx:YykXa_8KhRsTe5BPRk1ORo6mMOmqUZy1j_8hwQ0vmnNb_fnbdVwYIw>
 <xmx:YykXazb4X7JEseopB94bunrnmuhKBUbSFmToreN9Az5DgCNGslZz_A>
 <xmx:YykXay3JQxcdeyzt-tXEmr6aMhbE4QeCxkpshCaKVIVOzRLhT24N1g>
 <xmx:YykXa81Y6SRlvzmsT2PItVM5gWoyUZXADGhnSdJmtU7-X8jHCpGg_g>
 <xmx:YykXa_5sMldUU-iFiOUcK3Ye_ckV5eAwVhYAv9qDQf2ZXO1BZeCBS3eU>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
 id 73D9FF6008B; Mon,  7 Dec 2026 16:47:15 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AIz4UmlSrrao
Date: Mon, 07 Dec 2026 16:46:55 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, 
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>, amd-gfx@lists.freedesktop.org, 
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net,
 sched-ext@lists.linux.dev, linux-mm@kvack.org, mason@kernel.org
Message-Id: <20261207195925.14861-3-mason@kernel.org>
In-Reply-To: <20261207195925.14861-1-mason@kernel.org>
References: <20261207195925.14861-1-mason@kernel.org>
Subject: [PATCH v3 2/7] fork: make init_task the parent of idle tasks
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The parent of an idle task can be a stale pointer.

PID 1's first thread forks the idle tasks and becomes their real_parent.
If another thread of PID 1 calls exec, the first one exits and is freed.
The idle tasks don't get a new parent then, because they aren't on its
list of children. So sched_show_task() or a BPF program can read a freed
task_struct.

The fix used here is to make init_task the real_parent of idle tasks.

Fixes: b637a328bd4f ("rcu: Print remote CPU's stacks in stall warnings")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/fork.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/fork.c b/kernel/fork.c
index 000afd2450fd2..da45d00472ab7 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2709,6 +2709,8 @@ struct task_struct * __init fork_idle(int cpu)
 	task = copy_process(&init_struct_pid, 0, cpu_to_node(cpu), &args);
 	if (!IS_ERR(task)) {
 		init_idle_pids(task);
+		/* Idle tasks never get a new parent, so use one that stays. */
+		RCU_INIT_POINTER(task->real_parent, &init_task);
 		init_idle(task, cpu);
 	}
 

