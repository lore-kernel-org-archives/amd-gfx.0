Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3DBF606A68B
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 21:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ilozC4YQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9A93510E299;
	Mon,  7 Dec 2026 21:47:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C6BE510F6C5
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 21:46:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A6C2643B78;
 Mon,  7 Dec 2026 21:46:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29F6C1F00A04;
 Mon,  7 Dec 2026 21:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796680014;
 bh=lSSsdPpnyk4hz62Y4OjBnOrkOuDr6/FMZiwZ/33DDoE=;
 h=Date:From:To:Cc:In-Reply-To:References:Subject;
 b=ilozC4YQDgTPRgVlxQ4jtTAlhzoTUbsXXCx8iyX3TLrqjBAWRsILMSK+whbvtBg3a
 zYdXdvdj3/Kn7bWa+CJeWl50tQUu1YsqalIwzeozlu1mH5LkgHXEX99Ia4c/WdCXv2
 Lgv8vxDPpIodCZOZ7KxZZDjHTBrd3Gh72nifRQniWRl318R/Ebyx/sI3/oO7ipnM/0
 NPem2atm68y8ca72Upryq7N1wbVPZ/xrFQH9O5SThOfDJgLaYvDVFy/zSVyiQ4WtTW
 EU4iUEkNC0Ndip7GBJa1SdKsCvt6X2FH/JIlAjmE/wWGtfYugQlOZP2270WCinXLZ8
 3Km41Ms8GYzEw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
 by mailfauth.stl.internal (Postfix) with ESMTP id A6D9F780043;
 Mon,  7 Dec 2026 16:46:53 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
 by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 16:46:53 -0500
X-ME-Sender: <xms:TSkXa9V3NnY45fwTf9gVWQoRQthbquN3AiXdYL5gS5ZtVkXQQsbjBA>
 <xme:TSkXa4Y3xU4fIDWK9mblru8nZs1N4s1i2KXH3ohl9GBbNEDUB6UIT3hI-j6zF46XT
 kd6eSnlnR_3zFBuar_L9S4jH-eceFKINocw_a0WHpNUD8_xU1adhCQ>
X-ME-Proxy-Cause: dmFkZTEvBEZOdat21h5eTrBk7CmL4zVA2H1pTlYP4k8PaFn8wM8Ze7NzC0nlqTsSMUTHD+
 vI/974Ci2PROPZ9zmtASbMrKJt9Eob1IMGlgp6NzsBIE8V0+PDx5KLJNeG8izj+DsUoTTs
 0ORbkgyCoMW0ulaMPodOtse6vYZjA2TX8pJaTNwI9r5PQ2DSd2ohPzFVAOebXGdDTQ58h4
 3nteiA6jfcoWzK58lXGAFm6KxbSJKwMZzsnjmsLwhYQu+gTf17BsxG8u3N2QYdr6Tzvlyn
 7UwRVq3H2yvNOVZXcmyVHC1yIV1LooeBm8qgAV3ZGrnpd6fVUR54UdUybBJotXOEpWscIY
 +MoixWrlGSm3CnlUgiqvgOp3JIZamny8/U7WiNUswFaFq+We4E7v8s3n2iIExIf+AJcU3E
 4ZWzhH/WB/BZV5CaDSLe087OoiGUlJaZBA+p/FotT1ri4sleRPLrxhbksnv+C37qyRRTv/
 EmEkO/y2EDhfY+crZyWePCSoFMgDphcoxtWa/e9dxBRGOR9wpFFRojQg35l7cCEOtaeJiU
 vofOoRWb90ruzzwahDKU7bEIg/q129sex2GPbEu+7auYcSudBdONRRUWBILlh7TCSOQ/7g
 4dQ9QvNFTmaP61/qUhpWSywy/E+ElwLY/4BCBN52G8eEITZ2Ge7qMfD50JxA
X-ME-Proxy: <xmx:TSkXaziIv0ZVpqz9UeYE9EHenMOr2WyA6sbN8kktvwe0XlHFHBKVqQ>
 <xmx:TSkXawxZApk7QfPxj_AzyKb2QnSd71InUJqam4ejjyVuEVORwtqaIw>
 <xmx:TSkXa7_h1e4COQM3TITZ48yEAOEHZhMddocnmaxX4UoVY8At5Id6Ow>
 <xmx:TSkXa4JOld0kJMLO2vx1ZSL4YrZF0Ezm6XYs32Chm7gR3lJ9a-wjcQ>
 <xmx:TSkXa_57xXNPUdJ1qOynVh4lxPFZeNOLrDxlRHgXIE3w_81bg7GSBNbC>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
 id 76597F60088; Mon,  7 Dec 2026 16:46:53 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AIz4UmlSrrao
Date: Mon, 07 Dec 2026 16:46:33 -0500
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
Message-Id: <20261207195925.14861-4-mason@kernel.org>
In-Reply-To: <20261207195925.14861-1-mason@kernel.org>
References: <20261207195925.14861-1-mason@kernel.org>
Subject: [PATCH v3 3/7] tsacct: don't read the leader of a reaped thread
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

taskstats causes a use-after-free if a process exits while the stats of
one of its threads are being read.

bacct_add_tsk() reads the start time of the thread's group leader. But
taskstats only holds a reference on the thread itself, so the leader can
be reaped and freed in the meantime.

The fix used here is to read the leader under RCU, and only if the
thread hasn't been reaped.

Fixes: 0e0af57e0e91 ("taskstats: version 12 with thread group and exe info")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/tsacct.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/tsacct.c b/kernel/tsacct.c
index 48320684c7c01..d8e941674fb13 100644
--- a/kernel/tsacct.c
+++ b/kernel/tsacct.c
@@ -30,8 +30,10 @@ void bacct_add_tsk(struct user_namespace *user_ns,
 
 	/* calculate task elapsed time in nsec */
 	now_ns = ktime_get_ns();
-	/* store whole group time first */
-	delta = now_ns - tsk->group_leader->start_time;
+	/* store whole group time first, or tsk's own if it's been released */
+	rcu_read_lock();
+	delta = now_ns - (pid_alive(tsk) ? tsk->group_leader : tsk)->start_time;
+	rcu_read_unlock();
 	/* Convert to micro seconds */
 	do_div(delta, NSEC_PER_USEC);
 	stats->ac_tgetime = delta;

