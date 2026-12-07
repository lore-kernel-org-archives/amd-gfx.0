Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE7F606A31C
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 21:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3Oz6+zL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C25610F6C7;
	Mon,  7 Dec 2026 21:47:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 571FF10F6BF
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 21:47:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3EE6843A4D;
 Mon,  7 Dec 2026 21:47:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB9C51F00A10;
 Mon,  7 Dec 2026 21:47:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796680024;
 bh=6r1aYfobYrI9M300r7z1lnMBWwGEeHcDV59a9teu5mE=;
 h=Date:From:To:Cc:In-Reply-To:References:Subject;
 b=i3Oz6+zLoQ+lVOZfnO+1DF7n1JtltLHrzTzHatC0e/jOga8u0OYR+BUqkTRk3XDam
 c9k/NxMu+7/f1fRlcOBRSTbR/nbmRtxbvCenob4V3OfW6gOdTfQvb7ucS5F4lAzdrz
 ortFE+kf9r/0Fi8ttnXZEXPPm0KNHjV8LTl2MLBnAtIovs4ekDZ1c/iLkxMQbFBoh1
 T72HgFRe9KQGFWsoNxhQni8yKz4ewUBjBSexTDjqZyNKJHutOhD96+dw8p9Nj4uuRd
 Xru84D0XXSN4d9MPtuHV1T2SvV2ZRO8bU94S8C5MeXLS6TL7iUmtV2owCWnr7qRGJd
 AbivLrpRaqtlA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
 by mailfauth.stl.internal (Postfix) with ESMTP id 30B8F780043;
 Mon,  7 Dec 2026 16:47:03 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
 by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 16:47:03 -0500
X-ME-Sender: <xms:VykXaz1kIDZypWUkQORhDDUlTK55KMa6COCPtGDxkPrdbdHd8gGITA>
 <xme:VykXa85PpE86XZLNJ3kpATDQn2X8PZJzhhqZEJuKbuyYPXw9iGubzURmVFTpc2Raa
 dmknbD5Qvcbgz62jLeD9KhlkM0cF87-aS1L1XRcLyg6ehKxh55ljiQ>
X-ME-Proxy-Cause: dmFkZTGdOTSfdBCoAsPwnvw2ibwA2cv3G+A4a49iRe5Ipkq8f86if4BTdSwPxPnzFbnARr
 4a0YJw2BoXO19evb4O3peA1Ht1iOcT/s5++VqEUKIy3x+lKe8pte6s7ru09Bvr4iVhsbhR
 MHz5ZcgGX3SDfvp6Rnki7ElYtZA+iSCUIB67cTdmdc5gYKkciokLirrHMbqDbTpejqq6yg
 p8DTYewSbmnU+yWxRPh4ORq+czJa6t8GAlIZjJoXvSm5liaIEfgdqzgs4NtshmAKPW1RHF
 9WkDLY8V4EviIww3BynvFv9hPI2XHJEtdKMJF7G27+vue/IQo/BOpXQ8/PZ1D01HZdfXRu
 8RLslE91ohPYs31M8+2/njQD6WXFWx6tzmHdRnqEjdJlG0EX8/A8asbaf4YDyCXRu8/MUM
 VwIktfmwYtCK0mx4aTJflchbves+8qP4UeHn1/WtvBdH07n5ufdq9y4Xwb/HhmbkSwvWvg
 TlB/t5TmdAMilaYavaBnT15pryCFnt3hC8+E1jppznhpNl++6w9OgO8joFJUqDYTs0ykX9
 SDqXW9grYkOdp4tr/u1KQ/GhJHEMHyuwXgus8i0bLbyAA6EOpaDG++LZmya/wxySeIynff
 5KhzbCnL1hRo6qayBavdROmrC5fXB6/9e/RCchBv71CkEqVithS4l8uj2LQg
X-ME-Proxy: <xmx:VykXa6Bs1Va5QtQNpZo8tw1OWLr_-zDt05hLpAndd0Xg1FlMvnfZjA>
 <xmx:VykXa1QJat3_D-olEErY0DjsXSXY63MHqnJrBbqytc7C0VKOJ61FyA>
 <xmx:VykXa2egvCkepxzttpbLihJUe7u1kEM2rcau0kIJEt2nB89XGhC9PA>
 <xmx:VykXawps_7P8xAC9NmG9w_nYlLi5jzcEMW2S4BT1eCAAqQI24Hsnew>
 <xmx:VykXa-Y-3D5tunQZ0Rb4443BGPOYyZkDv-XblwOZTNOU7orHYw_X_ZUa>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
 id F188CF60088; Mon,  7 Dec 2026 16:47:02 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AIz4UmlSrrao
Date: Mon, 07 Dec 2026 16:46:42 -0500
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
Message-Id: <20261207195925.14861-6-mason@kernel.org>
In-Reply-To: <20261207195925.14861-1-mason@kernel.org>
References: <20261207195925.14861-1-mason@kernel.org>
Subject: [PATCH v3 5/7] kdb: don't read the parent of a reaped task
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

kdb's ps and bt commands cause a use-after-free if a CPU is still
running a task that has been reaped.

A task that nobody waits for reaps itself in exit_notify(), and runs on
for a while. If its parent exits during that time, the task doesn't get
a new one. kdb_ps1() then reads the PID of a freed parent.

The fix used here is to skip the parent of a task that has been reaped.

Fixes: 5d5314d6795f ("kdb: core for kgdb back end (1 of 2)")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/debug/kdb/kdb_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/debug/kdb/kdb_main.c b/kernel/debug/kdb/kdb_main.c
index 40c332d2179d8..13b7fe6372130 100644
--- a/kernel/debug/kdb/kdb_main.c
+++ b/kernel/debug/kdb/kdb_main.c
@@ -2197,7 +2197,7 @@ void kdb_ps1(const struct task_struct *p)
 
 	cpu = kdb_process_cpu(p);
 	kdb_printf("0x%px %8d %8d  %d %4d   %c  0x%px %c%s\n",
-		   (void *)p, p->pid, p->parent->pid,
+		   (void *)p, p->pid, pid_alive(p) ? p->parent->pid : 0,
 		   kdb_task_has_cpu(p), kdb_process_cpu(p),
 		   kdb_task_state_char(p),
 		   (void *)(&p->thread),

