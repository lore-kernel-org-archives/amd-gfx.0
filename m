Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 420BD606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 11:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOEM1/8T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D1987113315;
	Fri, 11 Dec 2026 11:53:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C1A510E943
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 11:53:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 306B1458D2;
 Fri, 11 Dec 2026 11:53:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CB6D1F0092B;
 Fri, 11 Dec 2026 11:53:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796989995;
 bh=Pdy+2b4yREQqoRLiaMQfX9J9kZVNPoBPJZpGhUJE2mg=;
 h=From:To:Cc:In-Reply-To:References:Subject:Date;
 b=SOEM1/8TgO/r8dkxhPCVdOxGdUcgrLttyFDaw/BnnfQZ/DD0pqSgJZDxGT5h25wGp
 eyXnaj/J7uHEkrVmzx4v0uJajO6LGjzjjqFMd25MT5V7yls7mhQ98br9PZM89CbQm4
 JzMoLf6feEc58Gm6rMDFcjTtB+t5iIg2ffEfP5lv/ESZwlzRyW9J7wIdeHmLNxO2mg
 c2rrPGCjHF1cCF5EUXNeKke4PKSLkNpAPWHXVIb0EzPZZSZucSQyxvrxEfJ71+UMMC
 ix0+irHbqD263iBf4rSBAfb9z/+fFz+kC/AEQG/H2wg13Bf1mMuns8Hw+VRuAMRmEe
 kriNEoFUWOsmg==
From: Christian Brauner <brauner@kernel.org>
To: oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, 
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
Cc: Felix Kuehling <Felix.Kuehling@amd.com>, 
 Rik van Riel <riel@surriel.com>, amd-gfx@lists.freedesktop.org, 
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com, 
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com, 
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev, 
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com, 
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org, 
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net, 
 sched-ext@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261208195337.14861-3-mason@kernel.org>
References: <20261208195337.14861-3-mason@kernel.org>
Subject: Re: (subset) [PATCH bpf-next v4 2/7] fork: make init_task the
 parent of idle tasks
Message-Id: <20261211-minuten-pollen-dreidimensional-23488f2bbe9c@brauner>
Date: Fri, 11 Dec 2026 12:53:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-79e7b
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026 16:28:03 -0500, Chris Mason wrote:
> The parent of an idle task can be a stale pointer.
> 
> PID 1's first thread forks the idle tasks and becomes their real_parent.
> If another thread of PID 1 calls exec, the first one exits and is freed.
> The idle tasks don't get a new parent then, because they aren't on its
> list of children. So an RCU stall warning or a BPF program can read a
> freed task_struct.
> 
> [...]

Applied to the vfs.fixes branch of the vfs/vfs.git tree.
Patches in the vfs.fixes branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs.fixes

[2/7] fork: make init_task the parent of idle tasks
      https://git.kernel.org/vfs/vfs/c/ab9e830e9669

