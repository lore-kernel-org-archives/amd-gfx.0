Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 536B0606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 08:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=integralblue.com header.i=@integralblue.com header.a=rsa-sha256 header.s=s202612 header.b=nrsT4wwt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D1E43112DC1;
	Thu, 17 Dec 2026 08:06:26 +0000 (UTC)
Received: from smtpauth.rollernet.us (smtpauth.rollernet.us [208.79.240.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4D6DE112827;
 Thu, 17 Dec 2026 06:10:37 +0000 (UTC)
Received: from smtpauth.rollernet.us (localhost [127.0.0.1])
 by smtpauth.rollernet.us (Postfix) with ESMTP id 05618280280B;
 Wed, 16 Dec 2026 22:10:29 -0800 (PST)
Received: from irrational.integralblue.com
 (pool-173-76-3-207.bstnma.fios.verizon.net [173.76.3.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by smtpauth.rollernet.us (Postfix) with ESMTPSA;
 Wed, 16 Dec 2026 22:10:28 -0800 (PST)
Received: by irrational.integralblue.com (Postfix, from userid 1000)
 id 302F95AAB30; Thu, 17 Dec 2026 01:10:15 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=integralblue.com;
 s=s202612; t=1797487815;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=v9Su8GLxOLzOYMmRN+Pv5ZLTTxAvIkrJC+iPtaiNN5w=;
 b=nrsT4wwtcTvftdkQ5OfPN/cyIJkCQD47DgNd6SvmqQD6dbygJ4Ifbm3BSJrAkFRe4XM4ht
 wxuJsJmcLMwR//qeSkQumP7ppKZRJ+kRctAeZOC0MSinKU6qToGkrJWtpNxTNLWgC3U0w1
 beMHQgd7oV003PRcrNLtbc/y2IqK1CwKiIWRJOlUFgxJAvjr5DsorpANjVKBddosi3i84J
 sv7kh4lKYHusURUrKcGi2kBZrhFkuSRh9d2Z2iubfYeR+ruiG0DqsRFFrpSkCJb95zqjHY
 FIdTFyHAIJA8i/7cq7WcU6ftsvvhM2uxFhcjCxFQJViCSeYe4D+e6bFJdARHQ8SMSNH1No
 f2CKxf1MU/vbm42U6Iya+4BWSX110tvU8xdeH4uUX/ndTvb864mbMTeXuYDrxs5PkDTp4L
 Up03gTd+NXYlqhx9WXAyTKQLw+w5zp4VyLg9+uitbkn60iGkeilU9YLPQly29xvql6aJb+
 DZ5w1TMGrHTgQFPEp8wKwWh2Tw8RQrJN2iqTh2NGqeusg/zpnSVqnkGhvyrDFszuO9WXeR
 MIENnbprY0GIqAldo5/grwNKNWskjb2/HoswOev0ngHB+ftNc53mnmO/4Em3lpLYB8C6CB
 ATzFGSdQWH91DetjiIepbDGD1kEHmLk43PR/LgBL9cbwb18Agyq6U=
From: Craig Andrews <candrews@integralblue.com>
To: =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 ZhenGuo Yin <zhenguo.yin@amd.com>
Subject: Re: [PATCH v2] drm/amdgpu: fail the guilty context's queued jobs on
 soft recovery
Date: Thu, 17 Dec 2026 01:10:15 -0500
Message-ID: <20261217061015.18591-1-candrews@integralblue.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <957c31156290bd69c6ead089a8779192012a7a42.camel@gmail.com>
References: <957c31156290bd69c6ead089a8779192012a7a42.camel@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rollernet-Abuse: mailto:abuse@rollernet.us https://www.rollernet.us/policy
X-Rollernet-Submit: Submit ID 1a8e5e.6b237cd4.e0c48.0
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:05:59 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-16 at 16:10 +0100, Timur Kristóf wrote:
> If we both agree, I can send a series to delete soft recovery for good.
> What do you guys think about that?

That would fix my problem, so I'm in favor. Thanks to both of you for
explaining.

To check what that would look like on Polaris, I booted 7.3.8 with
amdgpu.debug_mask=0x4 (soft recovery disabled) and ran the reproducer
from the issue again. Every timeout went to the gfx_v8_0 IP block soft
reset, and every reset worked:

  amdgpu 0000:08:00.0: ring comp_1.1.0 timeout, signaled seq=42, emitted seq=44
  amdgpu 0000:08:00.0: Starting gfx_v8_0 IP block soft reset
  amdgpu 0000:08:00.0: GRBM_SOFT_RESET=0x000F0005
  amdgpu 0000:08:00.0: SRBM_SOFT_RESET=0x00008100
  amdgpu 0000:08:00.0: Successful gfx_v8_0 IP block soft reset
  amdgpu 0000:08:00.0: [drm] device wedged, but no recovery needed

That was 4 resets in a row (with 0, 1 and 4 jobs queued behind the
timed out one, and once with no later submit). The desktop on the same
GPU kept running. In each case where the application submitted again,
vkQueueSubmit() returned VK_ERROR_DEVICE_LOST, also with jobs queued,
so the result no longer depends on queue depth.

Two things I noticed, in case they matter:

- vkWaitForFences() on the killed submission still returns VK_SUCCESS;
  the application only sees the error at its next submit. That matches
  what Christian said about syncobjs.
- RADV printed "This context is guilty of a hard recovery" when nothing
  was queued behind the killed job, but "This context is innocent" when
  jobs were queued, although the same context timed out in both cases.

I can test the series on Polaris10 when you send it.

Thanks,
Craig
