Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3103606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:45:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jOmX/vG5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 823F811262F;
	Wed,  9 Dec 2026 19:45:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3955311262E
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:45:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 209D843988;
 Wed,  9 Dec 2026 19:45:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADA7C1F00A06;
 Wed,  9 Dec 2026 19:45:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796845545;
 bh=53g31cL+D6TZmMtbGk2pItek9OwvpFchcSVspcUkmb0=;
 h=Date:From:To:Cc:In-Reply-To:References:Subject;
 b=jOmX/vG5YRQu73t7982549Aszi2+SF6eQn2TruVlXnIDpGuquWNmYwZnfzvVsAgEl
 STv3JwmYkZSn/VSFml5OR3paWCW6RjdQpqgJ9euTmyWcx3c+3ritarJOdEKmVMcwCV
 sMSj3K/Z4S9UPMV71Dpq45ZNWFrucgYjqIFSV0904obYtP19lo94us7syc79ot+nMe
 JyNmYvgUFRh5EwwQLhFsmSTgYalv5NMUJtERsc5HUbbsLYuL/WBLCYhhebBVvMiLyC
 AZ9ibLkdsUZqoa0ZW4i+QXN0rPlKQK5HMmXEn+yIF4C/R9hk2Rsi1eHxLUumZheokw
 Plw+4ILm88/Cw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
 by mailfauth.stl.internal (Postfix) with ESMTP id 2FCC8780043;
 Wed,  9 Dec 2026 14:45:44 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
 by stl-compute-04.internal (MEProxy); Wed, 09 Dec 2026 14:45:44 -0500
X-ME-Sender: <xms:568Za-x0DgKplMVg-GkSTDITx6EEhGLF8l3hnIZ7ziEd8bzG27mITA>
 <xme:568Za1GkUipaBkwHlwRMWVG1t4hae_xDzd3z-3fzpntc5m1KUkucTwo6Deerlsrj9
 vkLbL6CEbDCTv-QGT7RRqNbnIkZzx2yEJ-LdCIsvERBTOalPWJP9RQ>
X-ME-Proxy-Cause: dmFkZTGwZkt21zrGtsCezvu22m1C6NjRdRfcGrg8yovv4vGr2Jedkirta+zGVQcRdURD+i
 6zcwkT2iZ/iREg2rR7wWKfj9j7I+BbdosNVGcUuXn2epoMhca4ozmm1xgqaLwsMJhxd7Sm
 //NaQla9HGiEDa9Lq3/DZqqtJ8FxGF5g34QHCvkWzJdx841yDOluzg3Rj+U4BDUXu8aAyw
 G9emYH+JOvfJ+ILyqQc4TJUi3h9Ii8GaZYaGPCJ61NyPD4X+//bsEypXQzT1egtPR1hdYv
 ENjLMDsELVpDH7cfwXxQvqyi05V4hElTjZFWk0KKN79GM7qiGg0VAzgHMCp/x64mk6/kqX
 BK7qqmLlNjDXKDKEfLVZQ9sTKdLBJLECv90PJ7lmPdozPZVPOhXIAhQjpW1+Fd5EZSM2Cx
 YF8b4pzeec7vEkIHdl5UdngEr3L5a7YV5fFHlaRrksyXr5WwAQNpDXMnWWddbgblBdu+Ul
 W3evyDplHGISW1X+1tgrAElGvVi9oaRsPUuOt53oc2+90ITVhsabgpDS3T8QLyeIV8UC/2
 3AhIN840niIHqOL+1E8O+u4wvlJ7P/R1cWKOpCGO/EdsX2X3am6Ef2kpxsqC625BZCsT8t
 Cg42nZSAy6yx1615ygZvsCpepTMXQeyGwJ4z6kOSi0UM5iU/CLiqdeJXg3+Q
X-ME-Proxy: <xmx:6K8Za1ao-IwdtgbaE6AQky7cQhnlIdVAdDp6pz4Rvowcht_Z4EZs1A>
 <xmx:6K8Za8jQbJ66qBEfLM7p6R5Cm1Y3Q04_BB-Qgnj-6jePUiPRMgnFYA>
 <xmx:6K8Za1zzHhvlI3VwYBnxab_dLBle9as-U4Jrsj3nSzKxRcAEjuyd8g>
 <xmx:6K8Za36Flw_81ZuFctbRhzeg9eM1Eixl4NtJHTGX2RlmbE2zZxhXFw>
 <xmx:6K8Za-24tHOeL7DB5jOtK0G31zpfv9KuY9u1o477xfzX6djTsA56bKWH>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
 id A51A5F60088; Wed,  9 Dec 2026 14:45:43 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: Av5bRtIAseL7
Date: Wed, 09 Dec 2026 14:45:22 -0500
From: "Chris Mason" <mason@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, 
 andrii@kernel.org, bpf@vger.kernel.org,
 "Felix Kuehling" <felix.kuehling@amd.com>, "Rik van Riel" <riel@surriel.com>, 
 amd-gfx@lists.freedesktop.org, akpm@linux-foundation.org,
 peterz@infradead.org, mingo@redhat.com, kees@kernel.org, tj@kernel.org,
 bsingharora@gmail.com, eddyz87@gmail.com, memxor@gmail.com,
 yonghong.song@linux.dev, martin.lau@linux.dev, song@kernel.org,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 jason.wessel@windriver.com, danielt@kernel.org, dianders@chromium.org,
 sched-ext@lists.linux.dev, linux-mm@kvack.org
Message-Id: <1796769566.1.11460.0@kernel.org>
In-Reply-To: <sashiko-outbox-257540@kernel.org>
References: <20261208195337.14861-1-mason@kernel.org>
 <20261208195337.14861-4-mason@kernel.org> <sashiko-outbox-257540@kernel.org>
Subject: Re: [PATCH bpf-next v4 3/7] tsacct: don't read the leader of a reaped
 thread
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

On Tue, Dec 8, 2026, at 4:41 PM, sashiko-bot@kernel.org wrote:
> Can this unmarked load of tsk->group_leader race with de_thread()?
[ ... ]
> write_lock_irq(&tasklist_lock) does not exclude rcu_read_lock() readers, so
> this is a data race on a dereferenced pointer.  Without marked accesses, the
> compiler can tear or refetch the pointer before reading ->start_time, and
> weakly ordered architectures lack address-dependency ordering.

It does race, but it can't read freed memory: rcu_read_lock() keeps both the
old and the new leader from being freed.

On weakly ordered architectures, taskstats can report the wrong age of a process
during exec.  It can do that without this patch too, and READ_ONCE() and
WRITE_ONCE() wouldn't change it.

-chris
