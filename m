Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69EAC606A31F
	for <amd-gfx@archiver.kernel.org>; Sat,  2 Jan 2027 10:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mfPpQNQZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D403710ECD3;
	Sat,  2 Jan 2027 10:52:26 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EABFF10F541
 for <amd-gfx@lists.freedesktop.org>; Fri,  1 Jan 2027 00:21:33 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bdbc3dd062so58338575e9.0
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 16:21:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798762892; x=1799367692; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gI5b+FTm/oAcCLQhzXzJTmWAHtWJWt0s13N+duxOJ4Q=;
 b=mfPpQNQZIrHylnRKUETrd3ujSsMjoo8c6eKETbhnzvPHwsONyr1zC479GxWqOkeoFk
 OCY/gn3VaHJ+CUdlAI3+S6mVOgYvVptwtmNtWj+JAuE4gmqRQ2JrZEtWSJtRhznY6LQH
 fvLMVCzMe84xin0TygQKrHUf00YLWUm5nNGa2jogRK9CDKGq7AG99Pq952DRtdi/bNzA
 UuuDFDUUegUHUBgxYFy5ITniVckrWlqBPOWCeD3mph+H3SD2WepYdWenNr3LpYxYtPlQ
 pfjW7ir+6fMtNq43exkBcWTHx5xY11Iu71NN27joo3mja1MOcz+yKwed6w1LGYMC1cp6
 Goeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798762892; x=1799367692;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gI5b+FTm/oAcCLQhzXzJTmWAHtWJWt0s13N+duxOJ4Q=;
 b=vtBbpLhnziXB9BuTZBuLkDn2KAVIGW47TI8e7J4nTLhAdUCfJ3Re45jt0787M5HuSF
 2GpHEMUNngzMeHYdymc4SQrWITaEm3l1bnjIvNE1wJf/hZKJzyTp1O9mSbW3pS8DE6cl
 IZzcKMCCplMPwHOuQfGTxM7/sWfwaHQxNJQy6gjPkuHbE4ghLQWslLTt6q0rKVfllexE
 6f4QgOA67LouyxaBc3io8K3LAjU+BGU5iLe87ihJuB80/Bq53f0nfwabO2KR1ukarY9a
 fgTN7v2J3CpQGNjVR+2ph5BESFAQRDqff6x6/txTp8suOyafzpjIAAJwaq2WB4z8tE7J
 gaBA==
X-Forwarded-Encrypted: i=1;
 AL+hErGrZx8XjMJYuIKu8AGKFJzUW5V9VIwGtLWuPNIxe7bUz1LBTqY+TUCb0KSI+U8G+8JyCgNA4dz8@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHNXtyN8Bo+BlQ+dUXdACx01HySahKZ0sFOODnN5aBf5HfBP3+T
 7/YOGmP+tFWlWM+3NfSuLXkd3C+UmzPlN6VuGm9ziEyHI2swrbpBS2HZ
X-Gm-Gg: AZFdTZdf862dWpp5nK3vfMhv03AWw2OmVArw5oD/yls7SNx6/ErC4Iilausc/WY51Eu
 +L8CbtHkyExEj/TyjUISBxcl8U+XdF6C9TmuO7nzsXPCZNvLXy8VfIn6TT/oe8SibzepP0O3Wts
 /mT9/tyz479XcFaGrwFB2MXROTRlvBu2RN++UJ0ulN8ZIxvwk2SN0xdul8r2qbrdlcfJirfLTcr
 bSiAIKexCGkYwTvNvMdnpsrnIp+RZ+ypgdSh0tJs9Ur+6Sr/FfDQTeVNZHg5H7VWYQAsverFO6y
 Map41ee8d/d2SXBk3vu4pPWwgo+m09d4kX6y6e8XqDna3bTwjf33S2VPQEZjVMGPC0JdaJvni3/
 badMnAEfuRDv9fuRexJ55UpRYP+uU04niopSMdDlNzTmpP7SLeIGw0RGNiHeIerYEOS1XqZp3mK
 WNnWOQplD8/1b85FiE3kBdNJi4XFnLrI6U0QF+hL18sj9WBDimaPvWyIVsraGgg+Olk3lZfda1Y
 DNqqlsQAhd9OwNLGdG8D7+gVIOYwPwLqK4l5+uocWhwIyGFODKaZxlANJcPLIy6TAgESSU1f+M0
 KMc/w0eNzHADb1QSHGJQO4/w0Je8/2DAxfirfj70zOn5Ph6o1XxHKJdJ4CvcR6tY9JUqBy3kX5c
 =
X-Received: by 2002:a05:600c:37ce:b0:4bd:81b8:d7ea with SMTP id
 5b1f17b1804b1-4bdcf8da812mr564135535e9.27.1798762892274; 
 Thu, 31 Dec 2026 16:21:32 -0800 (PST)
Received: from archlinux.tail29d403.ts.net ([24.133.120.15])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm613168715e9.0.2026.12.31.16.21.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 16:21:31 -0800 (PST)
From: =?UTF-8?q?Orkun=20Emin=20Sar=C4=B1?= <sariorkunemin@gmail.com>
To: Jesse Zhang <Jesse.Zhang@amd.com>
Cc: =?UTF-8?q?Orkun=20Emin=20Sar=C4=B1?= <sariorkunemin@gmail.com>,
 amd-gfx@lists.freedesktop.org, Prike Liang <Prike.Liang@amd.com>,
 Vitaly Prosyak <vitaly.prosyak@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Subject: Re: [PATCH 1/2] drm/amdgpu/userq: avoid deadlock with GPU reset on
 queue unmap
Date: Fri,  1 Jan 2027 03:21:30 +0300
Message-ID: <20270101002130.320518-1-sariorkunemin@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223080741.1001806-1-Jesse.Zhang@amd.com>
References: <20261223080741.1001806-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:51:37 +0000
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jesse,

Not about the deadlock itself, but this touches the ordering in
amdgpu_userq_destroy(), so I'll mention it here.

Since commit 38f4fe785b5d ("drm/amdgpu: cancel hang_detect_work before
taking userq_mutex"), the sync cancel of hang_detect_work runs before
the queue is removed from userq_doorbell_xa. Between the two,
amdgpu_userq_process_reset_irq() and amdgpu_userq_process_fence_irq()
(r == 1) can still find the queue and call
amdgpu_userq_start_hang_detect_work(). Nothing cancels the work after
that point, and the queue is freed at the end of destroy, so the timer
can fire on freed memory.

With this patch the window is smaller, since the fence wait moves before
the cancel, but it is still there: after cancel_delayed_work_sync() the
queue stays in userq_doorbell_xa while destroy waits for userq_mutex and
takes the reset semaphore, and the reset IRQ can be raised by the
queue's own commands in that time.

One option would be a second cancel_delayed_work_sync() after the queue
is erased from the xarray and userq_mutex is dropped, before the fence
driver is freed, but I'm not sure that ordering fits your rework.

Found while reading the code; I have no hardware to test it on.

Assisted-by: Claude:claude-opus-5-5

Thanks,
Orkun
