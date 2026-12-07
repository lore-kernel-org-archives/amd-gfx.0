Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA501606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 22:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MAX5/DKs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6765910EACE;
	Mon,  7 Dec 2026 22:40:42 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE2FB10EACE
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 22:40:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EC4A6624B6;
 Mon,  7 Dec 2026 22:40:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 825C41F00936;
 Mon,  7 Dec 2026 22:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796683235;
 bh=+BUGyYNxGD2611x/bjdo4bK//fIWTT8tJGwaUXWbtao=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=MAX5/DKs9tgfHbkCijMGV8+0+8IITU6UxVCc/ywJ59qTuKKGUF3kp62lTfTa5IC2n
 r6LrGxuf4vQm1h4fxiZCgJJdqRP63LaXKmTZLqsnoM9nGg4MU9fuWLLPkRR/rAF7Jd
 lAGLNIHuHbJqnJqlGYBL1GBmfNpiV2FRxHxpWqxjwEobbn7y78qtXwFmGshJ52ulOn
 LQatVVii0KR+6HWhikw2MfmdsHSqqggzBKxqFoV0pa9t5Nqjp5EgF3d726wYp586FC
 kUTDTGqDU9RSNHiV+Dpf7Na0TDGwyvOEX+ZgVH5pfcq1YfZOtueGcK52pWWj8QIzNT
 7xOyqKi8+PdAQ==
Message-ID: <sashiko-outbox-255319@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/7] tsacct: don't read the leader of a reaped thread
To: "Chris Mason" <mason@kernel.org>, brauner@kernel.org, oleg@redhat.com,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>, amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org,
 dianders@chromium.org, sched-ext@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261207195925.14861-4-mason@kernel.org>
References: <20261207195925.14861-1-mason@kernel.org>
 <20261207195925.14861-4-mason@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:40:34 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tsacct: unmarked lockless read of group_leader in
  bacct_add_tsk()
--

commit 9d387c69741e1586fd8f0e001932f6188961fcc7
Author: Chris Mason <mason@kernel.org>

tsacct: don't read the leader of a reaped thread

This commit wraps the tsk->group_leader->start_time read in
bacct_add_tsk() with rcu_read_lock() and falls back to tsk->start_time
when pid_alive(tsk) is false.

> diff --git a/kernel/tsacct.c b/kernel/tsacct.c
> index 48320684c7c01..d8e941674fb13 100644
> --- a/kernel/tsacct.c
> +++ b/kernel/tsacct.c
> @@ -30,8 +30,10 @@ void bacct_add_tsk(struct user_namespace *user_ns,
> =20
>  	/* calculate task elapsed time in nsec */
>  	now_ns =3D ktime_get_ns();
> -	/* store whole group time first */
> -	delta =3D now_ns - tsk->group_leader->start_time;
> +	/* store whole group time first, or tsk's own if it's been released */
> +	rcu_read_lock();
> +	delta =3D now_ns - (pid_alive(tsk) ? tsk->group_leader : tsk)->start_ti=
me;
> +	rcu_read_unlock();

[Severity: Medium]
Can this lockless plain read of tsk->group_leader race with de_thread()?

fill_stats_for_pid() calls bacct_add_tsk() without tasklist_lock, while
de_thread() in fs/exec.c updates tsk->group_leader and
leader->group_leader with plain stores while pid_alive() is still true:

CPU0                              CPU1
fill_stats_for_pid()              execve()
  ... -> bacct_add_tsk()            de_thread()
    rcu_read_lock()                   write_lock_irq(&tasklist_lock)
    pid_alive(tsk)  /* true */
    tsk->group_leader->start_time     tsk->group_leader =3D tsk
                                        <-- data race
                                      leader->group_leader =3D tsk
                                      write_unlock_irq(&tasklist_lock)
                                      release_task(leader)

Without READ_ONCE()/WRITE_ONCE(), this unmarked pointer data race allows
load/store tearing or refetching of the dereferenced task_struct pointer
and omits address-dependency ordering on weakly ordered architectures,
which can cause a corrupted ->start_time dereference and triggers KCSAN.

Pairing READ_ONCE(tsk->group_leader) here with WRITE_ONCE() in
de_thread() would close the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207195925.1486=
1-1-mason@kernel.org?part=3D3
