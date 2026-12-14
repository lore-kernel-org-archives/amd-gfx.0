Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C4C606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=integralblue.com header.i=@integralblue.com header.a=rsa-sha256 header.s=s202612 header.b=Z2HZNi6W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8ABAA10FC1D;
	Tue, 15 Dec 2026 08:05:24 +0000 (UTC)
Received: from smtpauth.rollernet.us (smtpauth.rollernet.us [208.79.240.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 707FA10E845;
 Mon, 14 Dec 2026 15:47:41 +0000 (UTC)
Received: from smtpauth.rollernet.us (localhost [127.0.0.1])
 by smtpauth.rollernet.us (Postfix) with ESMTP id 51F262801E09;
 Mon, 14 Dec 2026 07:47:34 -0800 (PST)
Received: from irrational.integralblue.com
 (pool-173-76-3-207.bstnma.fios.verizon.net [173.76.3.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by smtpauth.rollernet.us (Postfix) with ESMTPSA;
 Mon, 14 Dec 2026 07:47:31 -0800 (PST)
Received: from www.integralblue.com (irrational [IPv6:::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature ECDSA (secp384r1) server-digest
 SHA384) (No client certificate requested)
 by irrational.integralblue.com (Postfix) with ESMTPSA id AB221494874;
 Mon, 14 Dec 2026 10:47:27 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=integralblue.com;
 s=s202612; t=1797263248;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=t3FGB+lDIG1LrV2Vx3ZxcANelgbmNbdbAMxg6P5ZoyQ=;
 b=Z2HZNi6WCwvMUt9og7zTum8WfT/kli+eK7qsiQFjZV5gpAZj5RtwTlKZt1lHr4F/Me4T+G
 T0tvylbJ1APCvzVeBJYmBhT30v7M08f8lj6z2j5cVMZmsmD7mhP6OP7o7BCGu2B03quPFQ
 8N1SvKHzwTpuosxp2xqU2WS/UmDpiB3P/GEN1YrLqLnEKdCZiW+NMxKlv3kPcivkSx02xZ
 c2UkW3BQz7NUYd1zGufKCp+jjq5YS/0OIlNyrJzSdF7y8WPD4hgwi4s2HrNzrR2UJa5I4I
 vwKHEh8I/+8ua3Eo1QsCOaM5ntygLTs/ceQ5E4ZAmr4/M/1jBPWjdejzv/ezrHsjor7mmf
 Hma1qtyCoa8LIsTA6uW5kV3yq1wdtDYLikax5J8oEUoPuV78imPb+jvoRnLUWQQ78KRpbU
 g1maiYZzEH9bHLJHm+zLSMqyYpdsVlGcAMAszayBnecBYFdHZfa27X1g3Phql+1N1px3Lk
 iKsIxuHDxnBqRvt3suroQYLnBVRrrTEC2qqEoYlFJ8e9V2aBsyVONa6rwXXwEPCaNTe61m
 pCEiEaGjwDb6x1c1Rwtn2Y9l52CVC2Negpfpk+JK+g3bwSUV+UqaG+lEfgmuEheXor/MV/
 d3DrwJ9CJWuHD2LU8sxomeChR3zSuGzH6S43KDzb3OosZ4JT4/MDg=
ARC-Seal: i=1; a=rsa-sha256; d=integralblue.com; s=irrational; cv=none;
 t=1797263248;
 b=o42v/ytE6+r0D4QnjQsz73HKTmPZrgTmBYzi6Qavj4zlAu3WP31dt5/f/iOmXOdy1z5xyI
 TnxjLFHj5PbwKfL1CTcULDgIyuIvRmNNkdyGfjXcXVaojAe1aLcqDfCXwIY6VEIa+IeZc7
 x8uSzAJubNvvfN0Bc1tTo/dDtksByEc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=integralblue.com;
 s=irrational; t=1797263248;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=t3FGB+lDIG1LrV2Vx3ZxcANelgbmNbdbAMxg6P5ZoyQ=;
 b=bSr6TAuxek/cs49JFtGCqKHxqYjs8fhKt6ayolzBYJMNRPJXDHHrOt2qfT8q86RNsvGOri
 vhNR9+4PJfLuPKcgHXm7HgoqAyykOVVJUnSjeSL2Hb4yG4A9GZ0h8f2A0u5EgR5UlABDbS
 WDFlXLtG2CYeI7qjBJBEpxjAwQCvpmU=
ARC-Authentication-Results: i=1; irrational.integralblue.com;
 auth=pass smtp.auth=candrews smtp.mailfrom=candrews@integralblue.com
Received: from craigworking.lan (2600:4040:550c:3b00::ca0) by localhost with
 HTTP (HTTP/2.0 POST); Mon, 14 Dec 2026 15:47:27 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:47:27 -0500
From: Craig Andrews <candrews@integralblue.com>
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, ZhenGuo Yin <zhenguo.yin@amd.com>
Subject: Re: [PATCH] drm/amdgpu: don't miss job errors hidden behind later
 queued jobs
In-Reply-To: <171d6572-1b25-4f20-b46f-014580e56b83@amd.com>
References: <20261213193223.66958-1-candrews@integralblue.com>
 <171d6572-1b25-4f20-b46f-014580e56b83@amd.com>
Message-ID: <a5fdb0a0623556db6529a08008e79d2e@integralblue.com>
X-Sender: candrews@integralblue.com
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 8bit
X-Rollernet-Abuse: mailto:abuse@rollernet.us https://www.rollernet.us/policy
X-Rollernet-Submit: Submit ID 199501.6b200f93.9fcdc.0
X-Mailman-Approved-At: Tue, 15 Dec 2026 08:05:18 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/13/26, Christian König wrote:
> Yeah and that is completely intentional.
> 
> And error on a previous submission bubbles up to all following
> submissions and results in a clean tear down sequence.

Thanks for looking at this. I agree that this is the intent, but the
bubbling only reaches jobs that are still in the entity queue when the
error is set.

As far as I can tell, the propagation happens in
amdgpu_job_prepare_job(), which checks drm_sched_entity_error() when
the scheduler pops the next job. With sched_hw_submission = 2, the job
after the hung one is usually popped and on the ring before the
timeout, so its check sees no error. After soft recovery that job
executes normally, signals without an error and becomes
last_scheduled. From then on every check sees 0 and the error is gone.

The repro attached to the bug shows this on an unpatched 7.3.8
(RX 580, compute queue, default lockup_timeout):

   probe:  long job, then one short submit -> VK_ERROR_DEVICE_LOST
   queued: long job, short job queued right behind it, then a short
           submit -> all VK_SUCCESS, the long job's results are missing

In practice this is what llama.cpp hit: Vulkan keeps several submits in
flight, the soft-recovered job was always followed by one already on
the ring, and the app kept running with silently wrong results instead
of getting DEVICE_LOST.

https://gitlab.freedesktop.org/drm/amd/-/work_items/6294

If scanning the entity's fences[] in amdgpu_ctx_get_entity() is the
wrong place for this, I am happy to rework it. Just point me in the
direction you want this to go.

Thank you,
Craig
