Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7673C606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 17:06:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OaTWFaNp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0D3C110F800;
	Tue, 29 Dec 2026 17:06:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B10F10F800
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 17:06:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4182240209;
 Tue, 29 Dec 2026 17:06:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7426D1F000D9;
 Tue, 29 Dec 2026 17:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798563994;
 bh=58GZGjHJHAUC0/kk9sZC6pFEweZv0ZaUs56B62Y6DrM=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=OaTWFaNpeoBohdMQNI5mEMIslXpa40Es3IqXKAYlIQ9XqGFmfcCAltgKKyV0YuZ1o
 aoXblvKFtVDiqxSOqvx7ZO6Nh3gqNNFGN6/psxJPasoV28jx77DplaFM6jFpjKd7k6
 2uKBDMdobBfvyHv0JCllRZ3CZFXqruedqAbdKMiUYQg2PbXVK5OKMtuP7UelllkNyq
 TQEnhpRD+TJAQdNVrsB/p2UwEJ/h/aAVUY4BgqvnPXuV11wSplLtoUNo+bXDHZtCf0
 tZiSQsLzdJ3Wzx4Vq397bHIzAP9U4nVQ1ST5m9UO/6dk+Sfee1OIsYCz0Ar8FNZ0Dm
 46834Bq9q9wtw==
Message-ID: <95ca753b-13aa-4abd-aa46-33ed19277488@kernel.org>
Date: Tue, 29 Dec 2026 11:06:29 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amd/display: fix usage of DC_FPU_{BEGIN,END} with
 PREEMPT_RT
Content-Language: en-US
To: Cooper Morgan <ext-github@cwooper.dev>, Bert Karwatzki <spasswolf@web.de>
Cc: Alex Deucher <alexander.deucher@amd.com>,
 Rafal Ostrowski <rafal.ostrowski@amd.com>,
 Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Thomas Gleixner <tglx@linutronix.de>, amd-gfx@lists.freedesktop.org,
 linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20260807125832.157856-1-spasswolf@web.de>
 <20261223023314.16515-1-ext-github@cwooper.dev>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <20261223023314.16515-1-ext-github@cwooper.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/22/26 20:33, Cooper Morgan wrote:
> Hi Bert,
> 
> Your patch also fixes a problem on normal, non-RT kernels that a lot of
> people have started hitting on 7.3.9:
> 
> https://gitlab.freedesktop.org/drm/amd/-/issues/6307
> 
> Since commit 693c2e04e3f1 ("mm: kvmalloc: Bail if called with soft or hard
> IRQs disabled"), kvzalloc() can't fall back to vmalloc inside
> DC_FP_START(). So, when there's no free order-7 block, the phantom plane
> allocation fails, and the driver panics right after.
> 
> I tested your patch on an RX 9070 XT with Fedora's 7.3.9. I split up every
> free order-7 block in memory, then switched the refresh rate back and forth
> for a minute. Without your patch, 24 allocations failed. With it, 13 fell
> back to vmalloc and none failed.
> 
> Both runs also had a one-line fix for the panic itself, which I'm sending
> separately. It stops the crash, but the allocation would still fail without
> yours.
> 
> Tested-by: Cooper Morgan <ext-github@cwooper.dev>
> 
> It still applies to 7.3.10 and mainline. Alex, could this one get picked
> up?
> 
> Thanks,
> Cooper
> 

It doesn't apply anymore to amd-staging-drm-next, but I'll get it 
rebased and applied.

>  From mboxrd@z Thu Jan  1 00:00:00 1970
> Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
> 	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
> 	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
> 	(No client certificate requested)
> 	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 149AA606A31A
> 	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 08:47:19 +0000 (UTC)
> Authentication-Results: smtp.subspace.kernel.org;
> 	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=cwooper.dev header.i=@cwooper.dev header.a=rsa-sha256 header.s=key1 header.b=ihs8ZwKk
> Received: from gabe.freedesktop.org (localhost [127.0.0.1])
> 	by gabe.freedesktop.org (Postfix) with ESMTP id D298010F132;
> 	Wed, 23 Dec 2026 08:47:12 +0000 (UTC)
> Received: from mta1.migadu.com (out-156.mta1.migadu.com [95.215.58.156])
>   by gabe.freedesktop.org (Postfix) with ESMTPS id C61EB10EA6F
>   for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 02:33:27 +0000 (UTC)
> X-Envelope-To: amd-gfx@lists.freedesktop.org
> DKIM-Signature: a=rsa-sha256; bh=Ef3zsdcdy/CNE6t0hcCwBlxvzhGOII/ayLfbrpllJXY=;
>   c=simple/simple; d=cwooper.dev;
>   h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
>   t=1797993205; v=1; x=1798598005;
>   b=ihs8ZwKkTczMWwTfdl4mLbGsbsl/wN7E4W5eftS7zV5n2xjYMQEPDeXY7kkCylXwIwBMRtHZ
>   D0EsoSF39kJIM2gLh/ST2ORv06XraOvhr/3j4pMarI+QDzrVNxvZpdnb1Hfig041wRTLPTrjDm6
>   wq1FaZKRK5kFtmANJ02+2no8huT+t2XIs5KOYvy5i42odLM6lX8X7v/zAGSWqXD4nU7wJe63ihR
>   DVGgW9vH5sr1UQ9ewU9QRZRWhy7KvuepT8wKDJg18KN8YR0pDABaljIotbBDHmnpthUdAUarTVv
>   LA1dFDYoULc/N8WpW4x2ivUNbVnI4CP2CixAe8P6cRKzw==
> X-Envelope-To: amd-gfx@lists.freedesktop.org
> Received: by smtp.migadu.com with ESMTPS id aacfc5b5b8965250;
>   Wed, 23 Dec 2026 02:33:25 +0000
> X-Mizu-Trace-ID: aacfc5b5b8965250
> X-Migadu-Flow: FLOW_OUT
> From: Cooper Morgan <ext-github@cwooper.dev>
> To: Bert Karwatzki <spasswolf@web.de>
> Cc: Alex Deucher <alexander.deucher@amd.com>,
>   Rafal Ostrowski <rafal.ostrowski@amd.com>,
>   Mario Limonciello <mario.limonciello@amd.com>,
>   Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>,
>   Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
>   Thomas Gleixner <tglx@linutronix.de>, amd-gfx@lists.freedesktop.org,
>   linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
> Subject: Re: [PATCH] drm/amd/display: fix usage of DC_FPU_{BEGIN,
>   END} with PREEMPT_RT
> Date: Tue, 22 Dec 2026 18:33:13 -0800
> Message-ID: <20261223023314.16515-1-ext-github@cwooper.dev>
> X-Mailer: git-send-email 2.56.1
> In-Reply-To: <20260807125832.157856-1-spasswolf@web.de>
> References: <20260807125832.157856-1-spasswolf@web.de>
> X-Archived-By: <archiver.kernel.org>
> MIME-Version: 1.0
> Content-Transfer-Encoding: 8bit
> X-Mailman-Approved-At: Wed, 23 Dec 2026 08:46:20 +0000
> X-BeenThere: amd-gfx@lists.freedesktop.org
> X-Mailman-Version: 2.1.29
> Precedence: list
> List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
> List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
> List-Post: <mailto:amd-gfx@lists.freedesktop.org>
> List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
> List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
>   <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
> Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
> X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
> 	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
> 	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
> 	autolearn=unavailable autolearn_force=no version=4.0.1
> X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
> 	aws-us-west-2-korg-listserv-alma10-1
> 
> Hi Bert,
> 
> Your patch also fixes a problem on normal, non-RT kernels that a lot of
> people have started hitting on 7.3.9:
> 
> https://gitlab.freedesktop.org/drm/amd/-/issues/6307
> 
> Since commit 693c2e04e3f1 ("mm: kvmalloc: Bail if called with soft or hard
> IRQs disabled"), kvzalloc() can't fall back to vmalloc inside
> DC_FP_START(). So, when there's no free order-7 block, the phantom plane
> allocation fails, and the driver panics right after.
> 
> I tested your patch on an RX 9070 XT with Fedora's 7.3.9. I split up every
> free order-7 block in memory, then switched the refresh rate back and forth
> for a minute. Without your patch, 24 allocations failed. With it, 13 fell
> back to vmalloc and none failed.
> 
> Both runs also had a one-line fix for the panic itself, which I'm sending
> separately. It stops the crash, but the allocation would still fail without
> yours.
> 
> Tested-by: Cooper Morgan <ext-github@cwooper.dev>
> 
> It still applies to 7.3.10 and mainline. Alex, could this one get picked
> up?
> 
> Thanks,
> Cooper

