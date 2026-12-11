Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 795EB606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 11:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRpE8QzX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BE2510E928;
	Fri, 11 Dec 2026 11:48:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D8D510E928
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 11:48:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8BF5562770;
 Fri, 11 Dec 2026 11:48:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 442321F00A06;
 Fri, 11 Dec 2026 11:48:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796989700;
 bh=8KI3yGX4vjviAJZ1SLzk0xbeDMRvBo8Jp5BvK0nLO0w=;
 h=From:To:Cc:In-Reply-To:References:Subject:Date;
 b=VRpE8QzXAy4BvLpZsLOidSNntrxnz3Cs9t9qUVjn5kjJJw3MHtjN2gVjHpa8PLKzY
 O7SlpJ7NGUhS1NhvKSD8n1PuVmevFMqacm0KLSHOUDTemn0tzJaHWjAhDZcqmvq1IU
 SO2b5vEU7+CKEEuyUsGiuvxiC9cdCMLcn5e/9qJ1CwrUZ5EOPAO7gipNWvl4Vd5k6R
 n2+ZNS3HCQb2nyqqayhU9ooGWx4KYWlnXyYie4m6Mg2cPKbk6LqqYmsXHbjjTmK7vy
 iYtkYiZ90ByuKfG4egECPxQGpauc6vGit+9bWsG/HAN08Ap11Al30QmXbNm7796dn7
 tyvpFYCMNsmbA==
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
In-Reply-To: <20261208195337.14861-4-mason@kernel.org>
References: <20261208195337.14861-4-mason@kernel.org>
Subject: Re: (subset) [PATCH bpf-next v4 3/7] tsacct: don't read the leader
 of a reaped thread
Message-Id: <20261211-bandbreite-ingwer-rohrleitung-c6ee8ece554b@brauner>
Date: Fri, 11 Dec 2026 12:48:12 +0100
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

On Tue, 08 Dec 2026 16:28:07 -0500, Chris Mason wrote:
> taskstats causes a use-after-free if a process exits while the stats of
> one of its threads are being read.
> 
> bacct_add_tsk() reads the start time of the thread's group leader. But
> taskstats only holds a reference on the thread itself, so the leader can
> be reaped and freed in the meantime.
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

[3/7] tsacct: don't read the leader of a reaped thread
      https://git.kernel.org/vfs/vfs/c/d11eae30ac55

