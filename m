Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C13C606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 20:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hqL7Rxao
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 383C510E9FD;
	Mon, 21 Dec 2026 20:23:14 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B7C9010E9FD
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 20:23:07 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4eb2bb4c578so31874f8f.0
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 12:23:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797884586; x=1798489386; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=f4772UA23hKgwFp+gbu3u+RKT5FzrXTWu6pPoJPmxEQ=;
 b=hqL7RxaolpctE3MuM9O1t3JokmSf51lUsfp0LWLUZurvGQQPQqwpCK8uxoXwR3WVS4
 Bm2ySGw+ptjTz1abEDqb6zEJ8BaYuPT0lJ2bLozPxWFPw4/FWpCzir+SBOAIy+r59t15
 UQ5lMCV5qm/SiJgljvhGBjh81gafUl/ZkFaGx9JT1a4S/SYDjKUX4NmqmCRm+3zFBWdE
 9/SEy0ndugFy3AAMeLACJJEtQ9ObecPSOukwwk32mcFNUTgpHHhiMbCZiCpS2W8M1Hoa
 PzrW6vdtod2DNsq37WaFOz4U1dZWSF9z6xwggkdXDY7iAM+5rAmMvhyfFPiZqeFQlo0m
 eWPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797884586; x=1798489386;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=f4772UA23hKgwFp+gbu3u+RKT5FzrXTWu6pPoJPmxEQ=;
 b=J9SdFgHdSWKaKC3SJngF9bw2sy8o2A/Y43yur6ELz3oRgeEnCrxmYJq3zjiOSu+j+t
 iIODXqGrK3m3H8R1XBfgaHvN7vP7ymiykRRNpwkd49JMRx2yXYusXZ4+xHgdGMA/JQwC
 fRhAg55aA7HHYdEf2U0c3mZzmKAhpDZ9RRQMLI5pnABvPRAGmJSuq0xSQBR+ALiedINp
 OrRc+zIZZYUwUgKJseYZ7jMjPc3Wpw2GGSXNrmOyFVWd9MacmiaWgT43pOOXBGb3G4U5
 AoLEN0ZWfE8m9YTtvbWNeEf+Q6kqyI5Vu1uJdQpxdWbO/L2UZNu+Rnz3K8LCjO9jydly
 34bA==
X-Forwarded-Encrypted: i=1;
 AL+hErHTr/lZzxoy9yIaOjCj9jB5FkOtUpuNsu93dKOUW8JQo9QARGl+BMrm+w4+vYjeHSiE5MEwR8YH@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGnBeM4T5WFWPswS7A0Y+QqsiPRcwKzvd+pefn5yqXPPcgANSY+
 x4nTWUCnwPBYUOC8KMr4O94KXvTppvHMcMQLQWOf0LD9FnqkOn6+MSYA
X-Gm-Gg: AZFdTZdahxNpem4JB54NvIWKwqKNe7dQL4dA9Pj2LD2EhIqq10W1buL3xFBoB8Hx019
 asx9Quw3U+wsZDP6K4XTmIYzg+Kh8/aIGN1Tbm0YzMIstDZH/DqjIFdvLNC/fkJIQL0AXH5Q1ds
 51woNGsz4S8r8Zd4NaRJ/BRVPIU8U+jw0LvTkIkXTRNOVZUxIFkmlUS1yj1M33RVqfiP3AaS37q
 a4mwG53m5dvwWprUu1a/QWc5buG/LHkWtBkjl06ch+8yXONviVT9Za9ey/DIQK65HCvxKydevnw
 DVmT/5F0szhZoJUpxBMuW3KvibR/dpVoUm95zFDJ593K4L6av90bU7ztN/AJy5PFJgpejjRsIoi
 XxsPv7qDIfVwxpXcxVxGT8/R4xq9XKs8IDQVjEWm7MibT+TrexdqoajwVZtR+IUvX8U5XZjWVOc
 F/7VMPSWKo8WVCqwGyI10y4dgZ1SnSR7tC9FE797+PC/TEfdWU68PDI6NdJLdoCQPASL3FTVrmV
 Yd2zIBsao7OBKu/dllcA89kCbkd0G4ZBDlR/rUgWRhIoaiWo/ITYc/e7CLK6ho/VQQevLVKt8F6
 mVazOuhsim1/z7F3jYnqTbcszTZk1vnLPOpQRIk+GGk1eGMMjPOCwndld2hs+7Er7Ga0GfdBNW2
 zjVjIoq6TBTxa1w37lQFI471KEnj/raJ60FhS
X-Received: by 2002:a05:600c:621b:b0:4bd:ca5b:aa59 with SMTP id
 5b1f17b1804b1-4bdca5baae2mr43138555e9.32.1797884585843; 
 Mon, 21 Dec 2026 12:23:05 -0800 (PST)
Received: from ?IPv6:2a0a:f640:1900:d5a8:4d06:2c3b:e4e7:56ff?
 ([2a0a:f640:1900:d5a8:4d06:2c3b:e4e7:56ff])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb0dd40a5sm198282655e9.1.2026.12.21.12.23.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 12:23:05 -0800 (PST)
Message-ID: <2388fbf28a78a4068143cb160fc0e69661a113b5.camel@gmail.com>
Subject: Re: [PATCH 2/3] drm/amdgpu: re-run the jobs of collateral rings in
 a multi-ring reset
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: Craig Andrews <candrews@integralblue.com>, amd-gfx@lists.freedesktop.org
Cc: Alex Deucher <alexander.deucher@amd.com>, Christian
 =?ISO-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>
Date: Mon, 21 Dec 2026 21:23:04 +0100
In-Reply-To: <20261221060209.195066-3-candrews@integralblue.com>
References: <20261221060209.195066-1-candrews@integralblue.com>
 <20261221060209.195066-3-candrews@integralblue.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-21 at 01:02 -0500, Craig Andrews wrote:
> amdgpu_multi_ring_reset_helper_begin() treats the first unsignaled
> job
> of every affected ring as guilty, not only the job that timed out.
> After
> the reset, that job gets -ETIME, the other jobs of its context get
> -ECANCELED and their IBs are skipped. The next submission of each of
> those contexts fails, and userspace sees a lost context.
>=20
> On gfx8 the IP block soft reset covers the gfx ring and all compute
> rings. When one process runs a compute dispatch longer than
> lockup_timeout, every other process that has work on any GFX or
> compute
> ring at that moment loses its context. Reproduced on an RX 580 with a
> VA-API transcode (radeonsi uses a compute ring for it) and a long
> Vulkan
> compute dispatch from another process: the transcode is killed with
>=20
> =C2=A0 amdgpu: The CS has cancelled because the context is lost. This
> context is innocent.
>=20
> The helpers already support a collateral ring: with a NULL guilty
> fence,
> amdgpu_ring_backup_unprocessed_commands() backs up all unsignaled
> jobs
> and amdgpu_ring_set_fence_errors_and_reemit() re-emits them without
> an
> error. Use that for every ring except the one that timed out. This
> matches a full GPU reset, which resubmits the innocent jobs. A job
> that
> was running is restarted from its beginning; if it was the real cause
> of
> the hang, it times out again and is then the guilty job.
>=20
> Because the job that was running on a collateral ring now runs again
> instead of being skipped, its ring's timeout must start over too.
> Before, the skipped job signaled at once and the scheduler re-armed
> the
> timeout for the next job. Now the re-emitted job would be judged by
> the
> time it spent before the reset, and its timeout could fire right
> after
> it. Give the other rings a full timeout when their scheduler is
> started
> again; the scheduler re-arms the timeout of the guilty ring itself.
>=20
> Signed-off-by: Craig Andrews <candrews@integralblue.com>
> ---
> =C2=A0drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c | 23 ++++++++++++++++-----=
-
> -
> =C2=A01 file changed, 16 insertions(+), 7 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> index e5ecf0c0d538..538c6a7f4159 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> @@ -1023,14 +1023,13 @@ void
> amdgpu_multi_ring_reset_helper_begin(const u32 ring_type_mask,
> =C2=A0			continue;
> =C2=A0
> =C2=A0		/*
> -		 * Find guilty fences, ie. the fences that didn't
> signal
> -		 * on each ring. At this point there is no way to
> know
> -		 * which one is really responsible for the hang, and
> no
> -		 * way to save any of them, so we treat all of them
> as guilty.
> +		 * Only the job that timed out is guilty. The other
> rings
> +		 * are collateral: their unfinished jobs are backed
> up and
> +		 * re-emitted from the start, like a full GPU reset
> +		 * resubmits innocent jobs. If one of them was the
> real
> +		 * cause, it hangs again and is caught by its own
> timeout.
> =C2=A0		 */

Unfortunately, this is technically wrong, for two reasons:

1. The comments here already explain that it is really impossible to
know which job was guilty, because multiple jobs running concurrently
on different queues can affect each other (eg. they can starve each
other from compute resources). So it is very possible that the "real"
guilty job causes a job of a different queue to time out first.
Note that this is why we give some time for non-guilty jobs to finish
running, to try to minimize collateral damage.

2. Repeating a job that had already started WILL result in WRONG
results from the application's perspective. As a basic example think
about a compute shader with an atomic_add opcode, which will now seem
to produce a result that is greater than what was expected.


> -		ring_guilty_fence =3D
> -			ring =3D=3D guilty_ring ? guilty_fence :
> -			amdgpu_ring_find_guilty_fence(ring);
> +		ring_guilty_fence =3D ring =3D=3D guilty_ring ?
> guilty_fence : NULL;
> =C2=A0
> =C2=A0		/*
> =C2=A0		 * Backup current contents of the ring.
> @@ -1109,6 +1108,16 @@ int amdgpu_multi_ring_reset_helper_end(const
> u32 ring_type_mask,
> =C2=A0			continue;
> =C2=A0
> =C2=A0		drm_sched_wqueue_start(&ring->sched);
> +
> +		/*
> +		 * The jobs of the other rings were re-emitted and
> start over,
> +		 * so give them a full timeout. Otherwise a job that
> was running
> +		 * before the reset is judged by the time it already
> spent, and
> +		 * its timeout can fire right after this reset. The
> scheduler
> +		 * re-arms the timeout of the guilty ring itself.
> +		 */
> +		if (ring !=3D guilty_ring)
> +			drm_sched_resume_timeout(&ring->sched, ring-
> >sched.timeout);
> =C2=A0	}
> =C2=A0
> =C2=A0	return 0;
