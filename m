Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C78A606A327
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 09:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=integralblue.com header.i=@integralblue.com header.a=rsa-sha256 header.s=s202612 header.b=hWRkYIz0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D6643112676;
	Wed, 16 Dec 2026 09:39:34 +0000 (UTC)
Received: from smtpauth.rollernet.us (smtpauth.rollernet.us [208.79.240.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6BDBD11244C;
 Wed, 16 Dec 2026 02:23:03 +0000 (UTC)
Received: from smtpauth.rollernet.us (localhost [127.0.0.1])
 by smtpauth.rollernet.us (Postfix) with ESMTP id A73272801E2A;
 Tue, 15 Dec 2026 18:22:56 -0800 (PST)
Received: from irrational.integralblue.com
 (pool-173-76-3-207.bstnma.fios.verizon.net [173.76.3.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by smtpauth.rollernet.us (Postfix) with ESMTPSA;
 Tue, 15 Dec 2026 18:22:56 -0800 (PST)
Received: by irrational.integralblue.com (Postfix, from userid 1000)
 id 472C24AEEB0; Tue, 15 Dec 2026 21:22:44 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=integralblue.com;
 s=s202612; t=1797387764;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=YNiDahCt2AgtTCdYg964yhvtGXu7ivEQclCU1NHI8Ac=;
 b=hWRkYIz0o82Ic12I+sjkEBOmuisOwxqHHnZ2E+Ud4RDHF0StIy8qBHKChGPT9Ge57priOe
 KOkcJXFNG/PKbZF1ObfVWYTmOw21gf+siO42sNQhchczCqav4YEYdrlEATDLzXSYGqn26H
 rbiwsafaRIuAqXS6f5ZaTUkiNWUUXvWUG7vb0DECLuXmTBsVciMlPL8VaeKTVrgS4hWO7k
 kEOUrHrpxwTawmGCPEMKvut02Or559d9UCJq/fmJpvsp6H3ujed+5WdH+WMRTjPjJyqOTX
 CHcP5mbmybdHfrvr6DVW/CY2iDdexmeX50jmz3Je4niAG1Vs5VZX5JjbEf1CFQfAKBfuOq
 1boqLPmuIPTDvxkyfnoV+khjPQj4olpnIojZZohHFEfPErfwdaWHIprdcMKeMLNcyObreH
 WZjYmYN6RtUhQwGoVdSxuSfV5yxfR6cG3KUJWVuP8ct6g+HauLrTKUQUn7GIAUKpe/494s
 xJsjgeksng5jwfGutYJoiALbHSAOFpRp9mwhudD59acgCOXqclt5aL/iZNxZe+hXCZakWC
 Q3OIA9ZSLc1jVgJIIYkDGjkeyho594gTkMgxD4BhmjZcuMeWLthbPr5924s7Zjia5HpqNV
 WcYsUWcGM0KbbUm8IVTzE9WqSOjDNl9OkJ2+asrGEUmz7VsFi1+Dc=
From: Craig Andrews <candrews@integralblue.com>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 ZhenGuo Yin <zhenguo.yin@amd.com>
Subject: Re: [PATCH v2] drm/amdgpu: fail the guilty context's queued jobs on
 soft recovery
Date: Tue, 15 Dec 2026 21:22:44 -0500
Message-ID: <20261216022244.1472243-1-candrews@integralblue.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <bc507ca7-c9ac-437e-a568-ae9ca7215026@amd.com>
References: <bc507ca7-c9ac-437e-a568-ae9ca7215026@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Rollernet-Abuse: mailto:abuse@rollernet.us https://www.rollernet.us/policy
X-Rollernet-Submit: Submit ID 1a262f.6b21f600.8c190.0
X-Mailman-Approved-At: Wed, 16 Dec 2026 09:39:08 +0000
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

On 12/15/26, Christian K=C3=B6nig wrote:=0D
> No, with soft recovery VK_ERROR_DEVICE_LOST is not expected behavior.=0D
>=0D
> Vulkan doesn't have a concept for killing only parts of a submission=0D
> chain, so the current behavior of only setting -ENODATA on the fence=0D
> which has killed waves is already correct.=0D
=0D
Thanks, that's helpful; however, two things still confuse me:=0D
=0D
First, the kernel already returns an error after a soft recovery in=0D
some cases. When nothing is queued behind the killed job, the next CS=0D
ioctl fails with -ENODATA from the drm_sched_entity_error() check in=0D
amdgpu_ctx_get_entity(), and RADV reports VK_ERROR_DEVICE_LOST. When=0D
one or more jobs are queued behind it, the error is not seen and every=0D
later submit succeeds. So today the result depends on queue depth. Is=0D
the check in amdgpu_ctx_get_entity() meant to fire after a soft=0D
recovery, or should it ignore -ENODATA?=0D
=0D
Second, if the application is meant to continue, how should it find=0D
out that one submission did not complete? As far as I can tell, RADV=0D
waits on syncobjs, which don't report the fence error, so the=0D
application gets VK_SUCCESS and uses incomplete results. In my case=0D
that was llama.cpp silently producing wrong output. Is there an=0D
interface userspace should use for this, or is silent loss of one=0D
submission the accepted cost of soft recovery?=0D
=0D
> We also wanted to drop soft recovery and use queue recovery instead=0D
> exactly because of such issues.=0D
=0D
For Polaris, gfx_v8_0 has no per-queue reset, so I assume that means=0D
a full GPU reset there. That would at least give the application=0D
VK_ERROR_DEVICE_LOST.=0D
=0D
Thanks,=0D
Craig=0D
