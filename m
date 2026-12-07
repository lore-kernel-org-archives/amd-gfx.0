Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4661B606A681
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 13:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLfFacNE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC86510EA27;
	Mon,  7 Dec 2026 13:55:25 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5CEFA10EA27
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 13:55:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 967C361857;
 Mon,  7 Dec 2026 13:55:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0C931F00A07;
 Mon,  7 Dec 2026 13:55:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796651718;
 bh=W1cHSDg8LDPMkyTp0VWjt+XmFkCO6OrWPCEGKI/HOfQ=;
 h=Date:From:To:Cc:In-Reply-To:References:Subject;
 b=CLfFacNE8yO+eMOem56MhvMlGoLtEKO1uKcwjDSKGw+930VBbE77r6tOs0kBhHEYI
 kigd66nB7/nGgIZaowNsIiro8PclA+5b6GVQUVj1VatIvfdXRHtak45yv2X8S3GLIj
 h8KmaiEfMmziF7+1O1yCsK0vAda7B6fWoD1ijjHDoLV2mcxzMSoD35uZLOaKE91Hjs
 FeaThni+2w5ftO24b8380a7LZ+lf7sHgSgwB6RbzqYmvswDNmorVqML/WPJYPhN1Ny
 SnydJYBfoAu3z4/Tt7Lkxl7XTV4yM2hNlSJYkatYV/4r3wCu/ZUFoFScmFME/LfC3/
 lxcZPr18u+nSw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
 by mailfauth.stl.internal (Postfix) with ESMTP id 774F8780043;
 Mon,  7 Dec 2026 08:55:17 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
 by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 08:55:17 -0500
X-ME-Sender: <xms:xboWa2lc2GCWGfKOes_QTfTL3P98q-Hv2n7O05OQmM_FFGIV9Vo9vA>
 <xme:xboWa4qCgLmGxpaxCYf4h8z382e5hL1tn8D17YIPtriWuHF2UtKUnZKiCzrMwlPGO
 GR3n4N75NAfajYjevzOxOsLsZeV62kNBKR4tK_W1iv0HN1G1TIB734>
X-ME-Proxy-Cause: dmFkZTENuoeyBEXF/SQ6CW261cBlMxU+y9T2p+HB/Di3VpdWFC4XeIc590bdIQ70CD6Dvz
 K8Xxi1Bj8VEdHPZCxBu5KUZyzQAvDcNQcGnaAuOynXCmWYi2x4DfJG7f74gSAUlHiqm6ty
 +CPRTPhlTSUndRWirr3fWSpII1FBj479Q1WR23IIEdEc93/P06oiR/XYNuWj2cV9Gd+t9W
 fTP+ykhk+1bs1K0rz3mY1fs7ofvzZ7BJMVrvN81+Z2J5tTiJ/cecshdZoYKsqm236gYFKn
 O2McfqmBbDiJyq02waRlDyapHH1OGmS/XMRFExe+PbHRTxrdyEkMFi3FKvxBuJ0i1Pg/mg
 MhIyEB+i/B+nHREnl7a3Dw8csHpXHjc7RpEjMkLwl6N44FCtIEZ1cOVxf6L/HA1kZObzZ+
 RlgPSWXnT+1JGlI3F6jRkWXSgz7NQ6WUMEpSuM9cCYbbypEd8+hmi5VhRqtpC+LohLArT3
 kKluVg0Io8O4SpqMdNK645kxofQperRsEZ7JnEdRqBQ14fDD4QsCLw3zrtJk7AoidSrmPM
 XHyOn7llfGVXZW5NDzyF36DoWYP1aOsYMAHfbQAB4j1N58uIv2TXjDewM8QvQxWvCteeJG
 bpVzWAi65sNaraWMgk42RXYbY0q58VO72AwRkjoLgQ8WzDl1NWfst2lf89Uw
X-ME-Proxy: <xmx:xboWa67XSOwyUI7TH-mTlGk3xBdO-wxDUkR76W1C6khWmCePVvggWw>
 <xmx:xboWa2PNK2K8tUhorDJtgSWcVgRH4WTKxWcFlDpt86LzKx64tT3xfA>
 <xmx:xboWa4LCRHViqaalVJv2yyfYeExdqoeDVoC1oiohGS3ifWqB2WCYQA>
 <xmx:xboWa0GzDDrvEVJwsGWJfbGetjhYtiBcmHAweRRPtUlPCSs-zQwJFA>
 <xmx:xboWa7zV8VtpJthbBJaQw6uLL9nF9FBI4Q5wEXoOVnmyeYOUvbdQKaEy>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
 id 34D6BF60088; Mon,  7 Dec 2026 08:55:17 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AR6ku7CceNdF
Date: Mon, 07 Dec 2026 08:54:57 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Oleg Nesterov" <oleg@redhat.com>
Cc: brauner@kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
 "Felix Kuehling" <felix.kuehling@amd.com>, amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
 eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
 martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, sched-ext@lists.linux.dev,
 cgroups@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Message-Id: <1796578874.1.2887.0@kernel.org>
In-Reply-To: <axWGOnzsTXMjcyRj@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <axWGOnzsTXMjcyRj@redhat.com>
Subject: Re: [PATCH] introduce signal_struct->group_leader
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 6, 2026, at 10:58 AM, Oleg Nesterov wrote:
> NOTE! the patch moves cgroup_task_free() from __put_task_struct() to
> free_task() to ensure that signal->group_leader still has ->cgroups
> even if it has alredy exited/reaped but there is another reference
> to its sub-thread which keeps ->signal.
>
> Is it fine? In particular in the err paths in copy_process() ?

The error paths look fine, ->exit_state is 0 there.

The use-after-free that sashiko found is real.  The bots hit it in
css_task_iter_advance() with KASAN, and it's gone if __put_task_struct() calls
free_task() before put_signal_struct().

> Is it enough?

BPF task storage can't wait for the last thread.  If a BPF program keeps a
thread in its leader's task storage, neither of them is freed until the map is
gone.  It works if __put_task_struct() frees the storage, and
bpf_task_storage_get() refuses tasks with a zero ->usage.

The bots didn't find anything else.  The ptrace, pidfd, cgroup and BPF
selftests work as before, with KASAN and lockdep.

-chris
