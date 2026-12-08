Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D779606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 13:54:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fz7c5+Kl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B8A0810FA88;
	Tue,  8 Dec 2026 13:54:08 +0000 (UTC)
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com
 [209.85.210.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD36D10E446
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 04:12:58 +0000 (UTC)
Received: by mail-pf1-f181.google.com with SMTP id
 d2e1a72fcca58-8c700d6cc0bso284780b3a.1
 for <amd-gfx@lists.freedesktop.org>; Mon, 07 Dec 2026 20:12:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796703178; x=1797307978; darn=lists.freedesktop.org;
 h=in-reply-to:references:cc:to:from:subject:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=eZRqZ01kAbdgzmL+mJr6fU6fUy/PwDWM3MSs60t3rao=;
 b=fz7c5+KlEjqEg8nEFsl5lSxmY1nKa+UCx3221+PP/AssCowgN1FrlN2vBxb/rVv4FB
 5bhHPVfqbCNHKc5uDifIZQ+fPas5DlOM2iXK8IRZWF6aQJ/F7YQ0IMdDv4BC+mmM0vBf
 xnV0KdpO5eRefOvrw74vssz7vuNHyLIA7E0Sjy5vOaJPuO//m5Mp0Bj+p9DTXWiMYaeX
 JjDHXqgEMNleRVArVeZy/Xb/bI9iSzEeJEXjaKBbuZJeby4pyTxkcXnwXSbJohfxclzH
 prloNKvMNZQ8QvDXFRzKX2Z5D/iXCNk80aDAqYFe7LshaKcBqtN3vSKfmjwkR7UL8WIz
 D4/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796703178; x=1797307978;
 h=in-reply-to:references:cc:to:from:subject:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eZRqZ01kAbdgzmL+mJr6fU6fUy/PwDWM3MSs60t3rao=;
 b=jDMgWDXsflGaLtiPWAmAzkjxpbViOzbwyroOWLicyyNQ7DvcGoxKUkpFY4lugc+APH
 J96aKk8/pRoe3qS0q0GSgwtrcLWw6ug3Iuo/9XoftXDT6v8TyufZbC617gCIOGnoLpnm
 Fa1IuyHQ30LiAHwahcBgkLfwaObDmDKXm4tY0os+Q4yByUvHq8yjoR00esI914+ekesT
 go4+NjqBud/Nb2hOs/jRPJicaQeyfnvYAKAiKdGh/a45cJDaw/T6XwWtFvVkAlzyF0kK
 5+ELzo58ExmSRXebWvWZfO1zgodZQcrnMEK6c9oXGfAy8JFz008gM2uB0qhBGixxeNlI
 2LGA==
X-Forwarded-Encrypted: i=1;
 AL+hErGsSBRCxpcqkLAGQRhkIHEIkI2SLcsp2Ij21G+RMScTEE0wjDieL39YJuZ+LKX04Zu5rD3q8sXj@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGye9nsOS91yBMwufTaAhZH8tt28uziiX7Sxf57+YnhfrG6SxtE
 erJ+4gbeOyzbcAonPapmFa8eaYANEkIjRLcfPz5aVyB3LTMAXUweO6Xe
X-Gm-Gg: AZFdTZerJMrC4Zstf2GSqj6ARwbczdxBHrDSUE8sgAFwyRVgBaEeIrJgpZcHOwQJWfc
 e5PSuNnuM27YQtOhWYU8zEdygsC1qySW4goYQzZxcjlBN7NZmC1oXxSJigCge11Z360UeTcdmvI
 7kCh8PRuEm6S5eqNqEjjkT3xsFZrX+g4i1RJjmDm9hyl8eBYPwvNgGQaIjxmnqnp4b/SScZorLs
 st0dvaMwKPE7S0QQUitFmQaNeQ53orIezML0a3/DQujahYouAFSMT/w18G/p8giq5TFB/JiBaCa
 002kELYH94S1YbKjHIelF7/dbMYsyngfqVlKebgSx4/8PvfzW78itkZireEsincE+We0Ngu8xmb
 Rtv/AzzP7XeuVJiDzKR77k7umsBonF03/bI4pLiVriDgzBYwC4n40j70DivZ6ioPieuVlat42Yu
 gtGNJJBL4A8rYRAEzRlt4y+NOcGFFvwj0MRLG4CN4E9pS6z5r6E3Tt90iUBVaNzzDNr4rNpDBuW
 gwBU72RoIAszD3i4CuWbSQ6yHNoO9uwwFaePCz3lxXGj1WN+exe7GGJXfK3QMjmuaqyUB/33elv
 GrD+OpHtoNF/PCveXc/cHczjZxOo0yzwD1lLZXB8vDM5Jbuphs+zVI1SXZqGM+zbKlOL5bN8lNu
 bmLZ8mUdeycVDJAdaC32VYwEmwr/5b6Grf4o=
X-Received: by 2002:a17:90b:1cc8:b0:3b3:f97d:608c with SMTP id
 98e67ed59e1d1-3b84bd6303amr987001a91.7.1796703177816; 
 Mon, 07 Dec 2026 20:12:57 -0800 (PST)
Received: from localhost ([153.61.198.240]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8df62c4e1ddsm4970869b3a.25.2026.12.07.20.12.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 20:12:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 04:12:56 +0000
Message-Id: <DNF24CNPGA30.LTQN77LZBKR6@gmail.com>
Subject: Re: [PATCH v3 6/7] bpf: don't trust a task's parent and group leader
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Chris Mason" <mason@kernel.org>, <brauner@kernel.org>,
 <oleg@redhat.com>, <ast@kernel.org>, <daniel@iogearbox.net>,
 <andrii@kernel.org>, <bpf@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>,
 <amd-gfx@lists.freedesktop.org>, <akpm@linux-foundation.org>,
 <peterz@infradead.org>, <mingo@redhat.com>, <kees@kernel.org>,
 <tj@kernel.org>, <bsingharora@gmail.com>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <yonghong.song@linux.dev>, <martin.lau@linux.dev>,
 <song@kernel.org>, <jolsa@kernel.org>, <emil@etsalapatis.com>,
 <ihor.solodrai@linux.dev>, <jason.wessel@windriver.com>,
 <danielt@kernel.org>, <dianders@chromium.org>,
 <kgdb-bugreport@lists.sourceforge.net>, <sched-ext@lists.linux.dev>,
 <linux-mm@kvack.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261207195925.14861-1-mason@kernel.org>
 <20261207210718.14861-7-mason@kernel.org>
In-Reply-To: <20261207210718.14861-7-mason@kernel.org>
X-Mailman-Approved-At: Tue, 08 Dec 2026 13:54:02 +0000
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 7, 2026 at 9:46 PM UTC, Chris Mason wrote:
> +/**
> + * bpf_task_from_pid_rcu - Find a struct task_struct from its pid by loo=
king it
> + * up in the root pid namespace idr. This takes no reference, so the tas=
k is
> + * only valid until the end of the program's RCU read-side critical sect=
ion.
> + * @pid: The pid of the task being looked up.
> + *
> + * Programs can only read through a task's real_parent, parent and group=
_leader.
> + * With this function, they can also pass these tasks to kfuncs and help=
ers. For
> + * example, this checks a task's process and all parents of it::
> + *
> + *	t =3D bpf_task_from_pid_rcu(task->tgid) ?: task;
> + *	bpf_repeat(100) {

this such an old bpf code style :(

> + *		if (!t->pid)
> + *			break;
> + *		p =3D bpf_task_from_pid_rcu(t->tgid);
> + *		if (p)
> + *			check(p);
> + *		t =3D t->real_parent;
> + *	}
> + */
> +__bpf_kfunc struct task_struct *bpf_task_from_pid_rcu(s32 pid)
> +{
> +	/* For lockdep. The program is in an RCU section already. */
> +	guard(rcu)();
> +	return find_task_by_pid_ns(pid, &init_pid_ns);

and with ...

> -	real_parent =3D task->real_parent;
> +	real_parent =3D bpf_task_from_pid_rcu(task->real_parent->tgid);

This is not equivalent.
This would be better:
__bpf_kfunc struct task_struct *bpf_task_real_parent(struct task_struct *p)
{
        guard(rcu)();
        return pid_alive(p) ? rcu_dereference(p->real_parent) : NULL;
}

> +/* These can point to freed tasks, so programs can only read through the=
m. */
> +static const char * const untrusted_task_ptrs[] =3D {
> +	"real_parent",
> +	"parent",
> +	"group_leader",
> +};
> +
>  static bool type_is_rcu(struct bpf_verifier_env *env,
>  			struct bpf_reg_state *reg,
>  			const char *field_name, u32 btf_id)
> @@ -6665,6 +6670,17 @@ static bool type_is_trusted_or_null(struct bpf_ver=
ifier_env *env,
>  					  "__safe_trusted_or_null");
>  }
> =20
> +static bool is_untrusted_task_ptr(const struct btf *btf, const char *tna=
me,
> +				  const char *field_name, u32 btf_id)
> +{
> +	const struct btf_type *t =3D btf_type_by_id(btf, btf_id);
> +
> +	/* Compare names, as a module's BTF can have its own task_struct. */
> +	return !strcmp(tname, "task_struct") &&
> +	       !strcmp(btf_name_by_offset(btf, t->name_off), "task_struct") &&
> +	       match_string(untrusted_task_ptrs, ARRAY_SIZE(untrusted_task_ptrs=
), field_name) >=3D 0;
> +}

drop this part. it's only partially correct.
task->real_name deref will return legacy ptr_to_btf_id.
This is known separate issue. Above hunk doesn't close it.
There is separate effort to fix it.

pw-bot: cr
