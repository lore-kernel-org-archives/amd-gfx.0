Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0167606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 19:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Ep0BmVi2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 403B710EB3B;
	Tue,  8 Dec 2026 19:21:58 +0000 (UTC)
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com
 [209.85.218.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC36210EB31
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 19:21:51 +0000 (UTC)
Received: by mail-ej1-f54.google.com with SMTP id
 a640c23a62f3a-c5552e47aa3so9276466b.3
 for <amd-gfx@lists.freedesktop.org>; Tue, 08 Dec 2026 11:21:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796757710; x=1797362510;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rANsrkLggElzLhLgJSgtQgO1pgcPrugvqRWce5WOu4s=;
 b=Ep0BmVi29kINDTA+7L2X8kThdAi6upqRW2csbqTNf68kMfQlKVT3zgape4phzxRE5n
 d402hHS0odNVN4CXmvt0qjvRpUFnIPDGaRYsn5DI1Z7+4jzQMYu3EgruEqiRcFjJkQj0
 kd3l4HZoTMZxrqh6UC/1w1o8XJZtnCHtFWBwA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796757710; x=1797362510;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rANsrkLggElzLhLgJSgtQgO1pgcPrugvqRWce5WOu4s=;
 b=szl9UZIWY/9zcWTGE/FrISuQuX0NWbdqj56RwwJuuJRuFjwYz6k1NSrLex7tMgKSXN
 y1uMwe7MB85h/ZrS7IEBWro525KIvD8MaAhE5q4oxsu3bUVY2VhWE9YHRhZKvteYG2ap
 xB3TGE2hAKSdhXMclkFbTeO6NcPbLDnsUuxjINBOtB68p/XdCWHg2TcuBGBQ2hnRWsHU
 wNUqA/fU60qmJkUZONUkf5eDqHRonr++EiTfvDovjVImixVjgbAr/TYoQGccd78EUr7D
 UlTsFDhUUA8i4Rs4vM0Ia+28OAQ4MHLpev0zhmqAT7/HMoKHyB1rnYJUbG1TlRLFPPfF
 72tg==
X-Forwarded-Encrypted: i=1;
 AL+hErHj0TsrnQ4NGHwTEpjwaSDkrIgG3UBbulbwZt3LX1dMV0HPtWtDnSTH5qAP6x8oPKyRvbbojGcD@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/R3TbFzjQuaoFaeXlKHNL2s4AJkwkHjS06gcAzZmvGl7WeFC2T
 FJP9A3igtzGlufMO5hwM516UwQHyxIwOJYsYV4yS8V1kTnqj7Og5lhXTlI9NrjNkNATJCZu8T0B
 KnY97KL3+
X-Gm-Gg: AZFdTZeNCw6HlrWsnWWuiEEeh6VBJZ6yGnEyY3Jorrve9ZH1Rg9TsxuUn9LRbS5p0mC
 22Fo3Fr3FFSjKFtWFhAqW/00e66bbYlX30zCxW9pZmIrNCcXcKdGCb8GoHRA1o+/XfPjuGfqIFM
 hJUFJirdOZ0YeiUvT/X0ZP7hd1/DzAEESyimPtjSXVwpideLJpZsJkoeNM/97h0aOrlPhA5XJjV
 PFSWFyugVtJhPk1wP5syTIKuY5YdriXpEfvv6dQxTnT7I2QAcuuHceUzp3TlAJpTe3ISksvNwmt
 WJlNOtbjoDJW5oisozgHYPFKaGn9Be0Q6Bwfuul8rUB05pkDW6o0UqDVwDqG2yg2wOhxrfeNeHf
 nYNQvz/GoPkAbZGhJVT+Q/8ranjsLxzjEe0bQdYwqkV3SXzfbrKLpCM0RbaYQKMwTf+wAuTC93T
 LOOjk7o/8rU9jke5ZNFGt4H0B2mTK+7J75LdToSlJ4fVV7ep+Z27Z4cd2QobUm1xn+ZLEEa36D7
 jEf1pJBP0B/ueL7k5lJEAuhVBoFQC0fpQGQOuD6gZjbQN3L0K13DlAI05f3LogwTtbeGafOhkHZ
 YuP5Bp/oPiKUoB4LlUy76rJdstpMTyN32Pku4slv2aFsYzGSqG+tYN9W/AFTwxOaL3Q=
X-Received: by 2002:a17:907:7917:b0:c55:66c3:72 with SMTP id
 a640c23a62f3a-c5596236af8mr41733466b.11.1796757710143; 
 Tue, 08 Dec 2026 11:21:50 -0800 (PST)
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com.
 [209.85.218.47]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597bf8153sm4946166b.35.2026.12.08.11.21.49
 for <amd-gfx@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 11:21:49 -0800 (PST)
Received: by mail-ej1-f47.google.com with SMTP id
 a640c23a62f3a-c5235be7be9so8780866b.2
 for <amd-gfx@lists.freedesktop.org>; Tue, 08 Dec 2026 11:21:49 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErHwgF9nZMLPjz/CXhhB8nHhRg/KMq4JzNob41qO2LnS4F22viV9hVQFoRgReI0cvNimQ8LxLcr4@lists.freedesktop.org
X-Received: by 2002:a05:600c:8b86:b0:4bb:6f45:2a6d with SMTP id
 5b1f17b1804b1-4bc0ed21f62mr6881605e9.12.1796757327878; Tue, 08 Dec 2026
 11:15:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207195925.14861-1-mason@kernel.org>
 <20261207195925.14861-6-mason@kernel.org>
In-Reply-To: <20261207195925.14861-6-mason@kernel.org>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 8 Dec 2026 11:15:16 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WBc-moJsiVAm+gZc1x=7h6mOFXzubUQWyN0bPPdy0ikg@mail.gmail.com>
X-Gm-Features: Aa3M54pe8reOvyrWVCpy3lxst42xmKwka_8ls6trvcPe36vqO0RwKhoKwj1cTow
Message-ID: <CAD=FV=WBc-moJsiVAm+gZc1x=7h6mOFXzubUQWyN0bPPdy0ikg@mail.gmail.com>
Subject: Re: [PATCH v3 5/7] kdb: don't read the parent of a reaped task
To: Chris Mason <mason@kernel.org>
Cc: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, 
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Felix Kuehling <Felix.Kuehling@amd.com>, amd-gfx@lists.freedesktop.org, 
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com, 
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com, 
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev, 
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com, 
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org, 
 kgdb-bugreport@lists.sourceforge.net, sched-ext@lists.linux.dev, 
 linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Mon, Dec 7, 2026 at 1:47=E2=80=AFPM Chris Mason <mason@kernel.org> wrote=
:
>
> kdb's ps and bt commands cause a use-after-free if a CPU is still
> running a task that has been reaped.
>
> A task that nobody waits for reaps itself in exit_notify(), and runs on
> for a while. If its parent exits during that time, the task doesn't get
> a new one. kdb_ps1() then reads the PID of a freed parent.
>
> The fix used here is to skip the parent of a task that has been reaped.
>
> Fixes: 5d5314d6795f ("kdb: core for kgdb back end (1 of 2)")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
>  kernel/debug/kdb/kdb_main.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Reviewed-by: Douglas Anderson <dianders@chromium.org>

My local AI run pointed out two nits, both of which look valid but non-bloc=
king:

1. **`__rcu` dereference on `p->parent` (`kernel/debug/kdb/kdb_main.c:2200`=
):**
   `task_struct->parent` is `__rcu`-annotated
(`include/linux/sched.h:1100`). Directly reading `p->parent->pid` is a
pre-existing sparse noderef warning, and if another CPU is still
running (either via `nokgdbroundup` / `kgdb_do_roundup =3D=3D 0` or after
a roundup timeout at `kernel/debug/debug_core.c:718-719`), an unmarked
load can race with `forget_original_parent()` or
`__ptrace_link()`/`__ptrace_unlink()`. Since `kgdb_cpu_enter()`
already holds `rcu_read_lock()` across the session
(`kernel/debug/debug_core.c:592`), using
`rcu_dereference(p->parent)->pid` (matching `sched_show_task()` in
`kernel/sched/core.c:8221-8222`) would fix the sparse warning and
ensure `READ_ONCE()` + address dependency ordering. Not strictly
blocking since the plain dereference is pre-existing and CPUs are
normally halted in kdb.

2. **Header include (very minor):** `kdb_main.c` gets `pid_alive()`
transitively via `<linux/ptrace.h>` -> `<linux/sched/signal.h>` ->
`<linux/pid.h>` (same as its existing `find_task_by_pid_ns()` call),
so it compiles unconditionally across configs; explicitly including
`<linux/pid.h>` is optional hygiene.
