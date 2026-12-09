Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57253606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 23:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HlIiLQx2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D9CA910ECFC;
	Wed,  9 Dec 2026 23:56:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D44110ECFC
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 23:56:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4A68643088;
 Wed,  9 Dec 2026 23:56:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07A271F00A04;
 Wed,  9 Dec 2026 23:56:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796860598;
 bh=tmaVHfz6t8Ydl5CNkSedCHnBqExwdGVujZi2Et3GmZM=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=HlIiLQx2P3oF8SzA8FlkfnUyzebHKmGzDkwzYeMqv66R821S38maJYbjNFRg5EeUj
 vtFVB9N1X9lHoNgkPGxQecfNc8EJBiNbDdX2pElWhHh4zr3HsvcZJ+yqvrMa/t52qh
 TpIq4kUi7+WhxOaBQ+dllc9fHAF6ZTj4TPp+IKU+Y2uKDjlykbf0iMECxxt2/l+khQ
 FXGsXxoHKyh7PP5HX/OL73GODsDe4ct0rIa78Z5olyiHZ7Oxq7TrH15ntLrMYm1hTk
 Z+wpdU2Z4qxkLnTA2MSW7ugIzwcihOiRnEzkft95UA2usOtYGr1e9TyB26M0VZ2gbG
 zaUI9NrzYiSvA==
Date: Wed, 09 Dec 2026 13:56:37 -1000
Message-ID: <4ab6be5d4416b652b8b9c78bb8af994e@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Oleg Nesterov <oleg@redhat.com>
Cc: Chris Mason <mason@kernel.org>, brauner@kernel.org, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org, Felix Kuehling <Felix.Kuehling@amd.com>,
 amd-gfx@lists.freedesktop.org, akpm@linux-foundation.org, peterz@infradead.org,
 mingo@redhat.com, kees@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz,
 hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, sched-ext@lists.linux.dev, cgroups@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH] introduce signal_struct->group_leader
In-Reply-To: <axWGOnzsTXMjcyRj@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <axWGOnzsTXMjcyRj@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, Oleg, Chris.

On Sun, Dec 06, 2026 at 04:58:50PM +0100, Oleg Nesterov wrote:
> NOTE! the patch moves cgroup_task_free() from __put_task_struct() to
> free_task() to ensure that signal->group_leader still has ->cgroups
> even if it has alredy exited/reaped but there is another reference
> to its sub-thread which keeps ->signal.

A heads-up as it overlaps. I'm working on making signal_struct carry the
process's cgroup membership. The leader stops being what tells which cgroup
a process is in, because that goes wrong once the leader exits while its
threads live on and get migrated.

- signal_struct gets its own css_set pointer and is linked on the css_set.
  It follows the leader while the leader is alive and stands on its own
  afterwards. It's unlinked when the signal_struct is freed.

- Process walks (cgroup.procs, memcg OOM) iterate the signal_structs
  instead of the leaders, which needs get/put for signal_struct outside
  fork.c.

Where it meets the above:

- Whoever wants the cgroup of a process can read it from signal_struct, so
  a dead leader doesn't have to keep ->cgroups and cgroup_task_free()
  wouldn't have to move for that.

- cset->dying_tasks, where the use-after-free sashiko reported is, exists
  for process walks through leaders. I'm hoping to remove it. That depends
  on how CSS_TASK_ITER_PROCS is kept working for BPF, which isn't sorted out
  yet.

- Both rework put_signal_struct(). If the last put also frees the leader,
  that's fine for the iterator as long as it can drop its reference in
  process context.

I'll post the patches soon.

Thanks.

--
tejun
