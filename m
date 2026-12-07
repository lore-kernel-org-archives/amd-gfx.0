Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F93606A33A
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 21:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hmKam0IW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0AFAF88A27;
	Mon,  7 Dec 2026 21:46:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A3A9110F6BF
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 21:46:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7009A44EB9;
 Mon,  7 Dec 2026 21:46:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4D691F0093B;
 Mon,  7 Dec 2026 21:46:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796680000;
 bh=f5PErsi3ofjzGDeXDpj1X/xxJhqG6fxdXnNYyvmEXeE=;
 h=Date:From:To:Cc:Subject;
 b=hmKam0IWSvI2kZeZZM71tGi1ONGA/vDX0md91Uo9pCQJwpPCQkqfKVIihyKoaNADA
 bHptstZZaDAk1n+LKmHdfy6Lo21biXbOvsFhXUx2sXMsLEjKSUco/wDIAwDhKGh0rX
 TEHIxPAc/KFD3YavnrKPg5XWTWOcZYzbLuUs7RlATc7cMczITPgxT1emagMDXZXoi/
 yfU2LwNcJ8/N0eEcoDqkE5RqwTveSiwQcto/j6pM6TPwXmONOWIpoEqO6dOZU/tiWY
 A6jPjwd7JNanVMYpES5T89OYZ3Q7pQHcXtHQfvp6938Xjh84RW+de0t909ykjVEIi+
 3zEZ88ilJi9sg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
 by mailfauth.stl.internal (Postfix) with ESMTP id 44C60780043;
 Mon,  7 Dec 2026 16:46:39 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
 by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 16:46:39 -0500
X-ME-Sender: <xms:PykXa4LwUekUk7qux4WxWBixQCwdxVM4BnMCdykBKmljamryVbz2tw>
 <xme:PykXay8HX0Wm-8HRDLEVLGmwcHlbjnStLJ2B1Npvtq4wzAYeU2e4Js4inmfnHuG3D
 Sk3p3UCFjhasaPv2Wa5jWO9y8bFKOIZyiPwPGReaaKslJjMWWJdKcY>
X-ME-Proxy-Cause: dmFkZTEzxXwVFBcLNRygddJAYdQrDfBZWyxd0/83Ff1H73Qox36lQOGAAwYpsM6rusg17M
 kCOjdovadtKX8H2soi+4ICbW+z+kZXj76s+A7MqV968plCeqlmXPqAlYFDGtKVKRxw53k5
 FW9TmtMZ6URC1PuXLuF9LOWyP4zmZxaICgHidhrNWGm8XBkUEr1UNifQY+5kIpd1+ZAEKx
 c0a0K3DJQ527lRK/gW+AYxVXf+3GEN4dwKackfKnEXWTCdu2GGNYkm9surPRUS3Oi60325
 y89kGFJVvfex6knIQVDEg5+kDhgcMihyfuo+w/UWq+jH3Kr3ffSFKXr75JRCwdid7cEBRn
 lrqsYaKHo58ynDSRasmDf5g2kGFTjYmjdqWCLmmKqZHko5rCa8KjfBoymF4iWS62MGHPSl
 8R/9MauFTMK6gs+0ihnadJS6NsGHjQWigoeQeP/ZIuBskUC3alL+MVlyJNa0B5GGzQEhF/
 9j/R3GuwEsUg/SAoUhUmoChpR6WLQ6CQtLHKQDYahdcbqRnyTZbiiGdqVvt7EMHJNe96Qt
 gQMQD35uTwvXVNx66K0bMG0AdNbkVvqPZ7mPh3uovHyOMicqY3ixzqNMIxfvGM/PUJA/oW
 /1h7IEbbcJsCt/QpDPhXI+Ou1Dqe4v/bY4A47W6C+M+Ok0Ahw0+cMGjY/GNA
X-ME-Proxy: <xmx:PykXa-XfQIsVVuyYMPMwdm-I3NQiTqfwW77dHZad4aCf5CGvZnTKjQ>
 <xmx:PykXa7UbVtKd16-SnOjce84lK5YO_DU3d04cqs1WF9zniqA1jFOFiA>
 <xmx:PykXa7SZL5odeuzHL2O1dpL6MwZNNmJWOcB1q6cHVSIwsA5gEJde7Q>
 <xmx:PykXa9O_6nnp18qRvpnQMA4Xmjd8B2siL4lP8quPaOhyQyHmZlsBDQ>
 <xmx:PykXa3uBoXwFPGMTrIWYcRsKRoekW3M8tYSJJJFrNgOL87vY1nZjZgE3>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
 id F1A96F60088; Mon,  7 Dec 2026 16:46:38 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AIz4UmlSrrao
Date: Mon, 07 Dec 2026 16:46:18 -0500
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
Message-Id: <20261207195925.14861-1-mason@kernel.org>
Subject: [PATCH v3 0/7] bpf, fork: fix use-after-frees on task pointers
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everyone,

This is v3 of the AI generated fixes for stale pointers in task_struct.

A task's real_parent, parent and group_leader can point to freed tasks once the
task has been released, or while it's still being forked.  v1 and v2 changed
fork and exit to keep these pointers valid.  v3 leaves them alone, and fixes the
code that follows them at the wrong time instead.  It takes no references and
pushes all the work into bpf programs instead.

- Patch 1: BPF thread walks.
- Patch 2: idle tasks, which never get a new parent.
- Patches 3-5: taskstats, amdkfd and kdb.  Patch 4 isn't tested on hardware.
- Patch 6: the BPF verifier doesn't trust these pointers any more.  Programs can
  still read through them, but have to look up a task before they pass it to a
  helper or a kfunc.  bpf_task_from_pid_rcu() is new, and does that.
- Patch 7: selftests for patch 6.

The downside is that patch 6 breaks BPF programs that pass these pointers on.
In the tree, that's eight selftest programs, which patch 6 changes.  Outside of
it, scx_layered has to change one line.  I don't know how hot this path is for
sched_ext, so I'll let them yell if this is a terrible mistake.

Changes since v2:

- Patches 1, 2 and 5-7: new.
- Patches 3 and 4: were patches 1 and 6.
- Dropped everything else.

v2: https://lore.kernel.org/all/20261204233428.14861-1-mason@kernel.org/
v1: https://lore.kernel.org/all/20261203200612.26376-1-mason@kernel.org/

This is on top of v7.4-rc6.

Chris Mason (7):
  bpf: don't let the task iterator reach freed tasks
  fork: make init_task the parent of idle tasks
  tsacct: don't read the leader of a reaped thread
  drm/amdkfd: fix exit races in kfd_create_process()
  kdb: don't read the parent of a reaped task
  bpf: don't trust a task's parent and group leader
  selftests/bpf: test untrusted task pointers

 Documentation/bpf/kfuncs.rst                  | 10 +++-
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c      |  2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h         |  3 +-
 drivers/gpu/drm/amd/amdkfd/kfd_process.c      | 33 ++++++++-----
 kernel/bpf/helpers.c                          | 32 ++++++++++++
 kernel/bpf/task_iter.c                        |  4 ++
 kernel/bpf/verifier.c                         | 31 ++++++++++--
 kernel/debug/kdb/kdb_main.c                   |  2 +-
 kernel/fork.c                                 |  4 ++
 kernel/tsacct.c                               |  6 ++-
 .../selftests/bpf/prog_tests/task_kfunc.c     |  3 +-
 .../selftests/bpf/progs/rcu_read_lock.c       | 42 ++++++++--------
 .../selftests/bpf/progs/task_kfunc_common.h   |  1 +
 .../selftests/bpf/progs/task_kfunc_failure.c  | 49 +++++++++++++++++++
 .../selftests/bpf/progs/task_kfunc_success.c  | 39 +++++++++++++--
 .../bpf/progs/verifier_global_ptr_args.c      |  7 ++-
 .../bpf/progs/verifier_kfunc_prog_types.c     | 12 +++++
 17 files changed, 229 insertions(+), 51 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
