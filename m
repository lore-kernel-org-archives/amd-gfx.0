Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9748A606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 03:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2XYQsKd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 382C510E2AA;
	Thu, 10 Dec 2026 03:10:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1090110E2AA
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 03:10:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C97294351E;
 Thu, 10 Dec 2026 03:10:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A34281F0092B;
 Thu, 10 Dec 2026 03:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796872212;
 bh=2yszxzVTRzQdVvTBfSQIb9YQPeMgGI2zkKSxeWUGhrk=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=i2XYQsKdIy4y5c861YBB6ng27N3TsGklXYjW4DgiRjpmP5W8gJvTqC9v4CnR6WjHP
 Vt3poOVAWopKm/e9EpCt1IFg91p2NBvDp8fmPNEK+jKH018mXTtEM0MD2WTboa3xgZ
 o4L0YCUG4lf1jTU9i0d0owB52M1rXh/jIYPcA/nUgwZ5KT0lRxWVtAjW+D3g9r/O9D
 vlt7omINnt+8nbDsHc/+iTGVMV2iEdfXT+lDT2R2Y5JpxCyWUW31OExqOl1FM21MUb
 Z8VI7Rz/xIaz1WjIcUCchLbLvmvU4HfUCJbuawL8wFRTtKrz4YD7c5cpNcb7ugxt6T
 VX0l0HBdENYXA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 96B34380AADC; Thu, 10 Dec 2026 03:10:12 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH bpf-next v4 0/7] bpf,
 fork: fix use-after-frees on task pointers
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179687221114.2793291.6741615734093784385.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 03:10:11 +0000
References: <20261208195337.14861-1-mason@kernel.org>
In-Reply-To: <20261208195337.14861-1-mason@kernel.org>
To: Chris Mason <mason@kernel.org>
Cc: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, 
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
 Felix.Kuehling@amd.com, riel@surriel.com, amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net,
 sched-ext@lists.linux.dev, linux-mm@kvack.org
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Tue, 08 Dec 2026 16:27:49 -0500 you wrote:
> Hi everyone,
> 
> This is v4 of the AI generated fixes for stale pointers in task_struct.
> 
> Once a task has been released, its pointers to other tasks can be stale, and so
> can some of them while it's still being forked.  Patches 1-5 fix the kernel code
> that trips over that, and patch 6 gives BPF programs a safe way to get a task's
> parent.
> 
> [...]

Here is the summary with links:
  - [bpf-next,v4,1/7] bpf: don't let the task iterator reach freed tasks
    https://git.kernel.org/bpf/bpf-next/c/7a5b6f89ebd9
  - [bpf-next,v4,2/7] fork: make init_task the parent of idle tasks
    (no matching commit)
  - [bpf-next,v4,3/7] tsacct: don't read the leader of a reaped thread
    (no matching commit)
  - [bpf-next,v4,4/7] drm/amdkfd: fix exit races in kfd_create_process()
    (no matching commit)
  - [bpf-next,v4,5/7] kdb: don't read the parent of a reaped task
    (no matching commit)
  - [bpf-next,v4,6/7] bpf: add bpf_task_real_parent()
    https://git.kernel.org/bpf/bpf-next/c/fc489ba89a32
  - [bpf-next,v4,7/7] selftests/bpf: test bpf_task_real_parent()
    https://git.kernel.org/bpf/bpf-next/c/f3e0605bdef6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


