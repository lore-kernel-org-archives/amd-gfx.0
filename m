Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6FDA606A330
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 22:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYwmpow1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 54B5010F6F2;
	Mon,  7 Dec 2026 22:30:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 96CEE10F725
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 22:30:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 47E6B4373F;
 Mon,  7 Dec 2026 22:30:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB87B1F00A14;
 Mon,  7 Dec 2026 22:29:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796682601;
 bh=bE4BGtccQ4u5k7z8L8IqhQJFyGSB7a1PhHTf3w/wHUc=;
 h=In-Reply-To:References:Subject:From:To:Cc:Date;
 b=YYwmpow1ufB5ejlnt9eXBUQY4rQIeNd7p3754QMxdyfwFVO50zEH3SqyKKiefPmQH
 6YWVAKGCBcr82jPo+tPcqCbmWW0G4zVtPocfaEmg7/7gKT7xAQ7YGuJFbik9weAMd4
 jODvKsRSldo9l1HXq3OFP9b0S2WFuh7rSfs6kda1QhAiujMTRB9bBvuEv+SgEsGLd+
 GtDngHOH6KjqA/l93KiMlu1VrX5UUZMJNSlbOYYtAwZmoSMVyTWqKplFHK7zrAsq6t
 /0JVV06z0uwnkLGIlV5mjqpvMpVVE51sEHaC9mBTmzWh932Y3PFIoOLWeo7G5xdKBJ
 M9PGCHZvDwk1A==
Content-Type: multipart/mixed; boundary="===============0234066104011617382=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <655043a6853fd574bf7e18e565b09a110b5a1e18559023be48305ce7052c9f87@mail.kernel.org>
In-Reply-To: <20261207195925.14861-3-mason@kernel.org>
References: <20261207195925.14861-3-mason@kernel.org>
Subject: Re: [PATCH v3 2/7] fork: make init_task the parent of idle tasks
From: bot+bpf-ci@kernel.org
To: mason@kernel.org, brauner@kernel.org, oleg@redhat.com, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org
Cc: Felix.Kuehling@amd.com, amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net,
 sched-ext@lists.linux.dev, linux-mm@kvack.org, mason@kernel.org,
 ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net, martin.lau@kernel.org,
 eddyz87@gmail.com, yonghong.song@linux.dev, mason@kernel.org,
 ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 22:29:57 +0000 (UTC)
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0234066104011617382==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> fork: make init_task the parent of idle tasks

TL;DR: Commit message only: the Fixes: tag (b637a328bd4f, RCU stall stack
dumps) seems to point at the wrong commit, since the idle-task parentage
problem predates it. Should it be dropped or changed?

> The parent of an idle task can be a stale pointer.
>
> PID 1's first thread forks the idle tasks and becomes their real_parent.
> If another thread of PID 1 calls exec, the first one exits and is freed.
> The idle tasks don't get a new parent then, because they aren't on its
> list of children. So sched_show_task() or a BPF program can read a freed
> task_struct.
>
> The fix used here is to make init_task the real_parent of idle tasks.
>
> Fixes: b637a328bd4f ("rcu: Print remote CPU's stacks in stall warnings")
> Signed-off-by: Chris Mason <mason@kernel.org>

Is this Fixes: tag pointing at the right commit?

b637a328bd4f only added dump_cpu_task() and rcu_dump_cpu_stacks() for RCU
stall reports.  It did not touch fork_idle(), idle task parentage or
real_parent handling.

The problem described is that fork_idle() lets idle tasks inherit the
forking thread of PID 1 as real_parent, and that thread is not
reparented when it exits.  That predates the RCU commit, and readers such
as sched_show_task() or BPF programs are only the victims.

Should the tag be dropped, or changed to the commit that made idle tasks
children of the forking thread?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47930854332
--===============0234066104011617382==--
