Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 648FC606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=integralblue.com header.i=@integralblue.com header.a=rsa-sha256 header.s=s202612 header.b=RU77vrgp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA1B610F83F;
	Tue, 22 Dec 2026 08:35:40 +0000 (UTC)
Received: from smtpauth.rollernet.us (smtpauth.rollernet.us [208.79.240.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 710C810E439
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 02:26:03 +0000 (UTC)
Received: from smtpauth.rollernet.us (localhost [127.0.0.1])
 by smtpauth.rollernet.us (Postfix) with ESMTP id A81862802805;
 Mon, 21 Dec 2026 18:25:59 -0800 (PST)
Received: from irrational.integralblue.com
 (pool-173-76-3-207.bstnma.fios.verizon.net [173.76.3.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by smtpauth.rollernet.us (Postfix) with ESMTPSA;
 Mon, 21 Dec 2026 18:25:59 -0800 (PST)
Received: by irrational.integralblue.com (Postfix, from userid 1000)
 id A2D8C608932; Mon, 21 Dec 2026 21:25:53 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=integralblue.com;
 s=s202612; t=1797906353;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=c10YzfzV/Wz+D9uFCbI8j0y1ktD2eD/vrmaEKqMMTt4=;
 b=RU77vrgp4PUBr/8T4027zethET+FihL5eHftZcBzKCYkIICLpLGirs0wVjczEvO6TRDiAD
 NUbDJdKowd+t0F9VkhYmN2EGzkhVKinP/x/D76pKOr6YULroBKe7u7f+t0Fgx31KYHWiUq
 LFb9Ur+dsMvTXpcDzgrRi+XTKgdRnjwbS56W0/hoo7aVy+Eb8mwI8vd1ueAdApVicTPUbc
 WItDq1xMPcXLRU92fXshnhX6MOvQn9yDQy4846KaiITJ+HazQRyz0YMuNu9XSi0pQq3T2L
 iXaP6wjbHrvukFrnpXMqYHhrKHju9IfZ1uZCAfdsT7Vr78h6fLgr0LeIfZ9O3Y2s1MfVrk
 Cf4NmTRjkBlkO1Jed2uEtJzkEi3em7tw1NJd5uVhGjcBthRx5cSngl21Jbb31xTLjoYhAK
 oxTPWIL/ZMOrK725eOv2ONemWXgzxeVv3qK3W4pUcBBeLaOrDXmd7PVPzupBg/a2XXEfQj
 T540Ky9N6PRvjNVqgndie1ZVqQ5LZ0ao+u+/oACgRUlVqXHTMNDTejzv0j4afJiEdf4WYd
 HbSWO6V9CJXrdU54t6Lib29OaqTz1IhyBV5SRFFZzBYwzCHb1ADYhuzkQAHbodrCzoZzma
 TGzCdyLifWxHCGqnz+FeL9Z2VwJioBi2mYevzPNMVQb54FgocDnuQ=
From: Craig Andrews <candrews@integralblue.com>
To: timur.kristof@gmail.com,
	amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, christian.koenig@amd.com,
 candrews@integralblue.com
Subject: Re: [PATCH 0/3] drm/amdgpu: limit the collateral damage of multi-ring
 resets
Date: Mon, 21 Dec 2026 21:25:52 -0500
Message-ID: <20261222022552.24854-1-candrews@integralblue.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <e3c8d3366309510c94ad801d2890ab29845ec52a.camel@gmail.com>
References: <e3c8d3366309510c94ad801d2890ab29845ec52a.camel@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rollernet-Abuse: mailto:abuse@rollernet.us https://www.rollernet.us/policy
X-Rollernet-Submit: Submit ID 1ca9a1.6b29dfb7.9ac11.0
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:35:39 +0000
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-21 at 21:39 +0100, Timur Kristof wrote:
> On Mon, 2026-12-21 at 01:02 -0500, Craig Andrews wrote:
>> - the multi-ring reset treats the running job of every busy ring as
>>   guilty (patch 2),
>
> This is not an accurate description of what it does. First,
> amdgpu_job_timedout() calls soft recovery, which kills all shader waves
> from the timed out job. Afterwards, jobs from other queues get a chance
> to finish before the reset (and no new jobs are allowed to be started).

Thank you for that clarification.

My tests ran with soft recovery disabled (amdgpu.debug_mask=0x4), so I
only saw the jobs that were still running after the drain wait, and I
described the result too broadly. Your atomic_add example on 2/3 also
makes clear why re-running them is wrong; therefore, I'm dropping 2/3 and
3/3.

>> - a job completed by one reset can trigger another reset (patch 1),
>
> This is a valid point.

I've sent v2 of that patch on its own. You asked there why it needs
amdgpu_fence_process(). I first thought you were right and dropped the
call, but then some pending timeouts still caused a second reset. In a
trace without the call, on Polaris with soft recovery disabled, 2 of 10
pending timeouts ran before the fence interrupt was handled. One of them,
with times relative to amdgpu_multi_ring_reset_helper_end():

  102 us  amdgpu_job_timedout()   comp_1.1.0 fence in memory 17960,
                                  last_seq 17959, sync_seq 17960
  116 us  amdgpu_device_ip_soft_reset()
  298 us  amdgpu_fence_process()  from the interrupt

The interrupt does arrive, but too late to avoid the second reset, so v2
keeps the call and explains it. In the other 8 cases the interrupt was
handled only 26 to 54 us before the check. With v2 as sent, all 12
pending timeouts in 123 resets were skipped.

> If you want to really solve that then I suggest to enable enforce
> isolation on your system. Without that option, it is actually
> impossible to identify which job is really guilty.
>
> Alternatively, if your compute jobs are actually not buggy and don't
> need to be reset but just run for a longer time then I suggest to
> simply raise the timeout on your system.

Enforce isolation solves it here. I ran VA-API transcodes next to a 3 s
compute dispatch on the RX 580 (7.4.0, soft recovery enabled, default
lockup_timeout, 18 runs per setting over 6 scenarios):

  enforce_isolation off: 10 of 15 transcodes lost their context
  enforce_isolation=1:   0 of 15; only the long dispatch was killed, by
                         soft recovery, and no IP block reset was needed

Thanks,
Craig
