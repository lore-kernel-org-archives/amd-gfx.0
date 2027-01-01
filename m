Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77530606A31F
	for <amd-gfx@archiver.kernel.org>; Fri,  1 Jan 2027 22:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fdacfuxv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1055810EA38;
	Fri,  1 Jan 2027 22:28:15 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9552510EA38
 for <amd-gfx@lists.freedesktop.org>; Fri,  1 Jan 2027 22:28:09 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4ef523ef9aeso7937874f8f.1
 for <amd-gfx@lists.freedesktop.org>; Fri, 01 Jan 2027 14:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798842488; x=1799447288; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=y/DlIp+knuq8thfqnUuJaKFQP8Iaqcq2RWzH2VVILMg=;
 b=FdacfuxvD8TuOgMly8pYmUfbzbMtBMIV8LZLgSGxAA5fUiu6F2nrO1/6vzjEqvJNYz
 8HMIA5OIKspBl+V8vgU1dfVEJdfHyjr3pQCwleNqguGsNT4dP/gL5gGT1dByuL+kNmD5
 fR0EdU1thTsUUWjD3+TYCOgTyeiXbFF0iIcn2YudGATjU155RVQqkkWvYI/wP3X23M7t
 c7ws3RMsJf8fYSqBxT+nXGl+FjsUovLnJ2NLz7QdaKOFT+DYhYQqRHdOnFa6ah14ID0c
 +2dJUXxnm2Pd+Nq5/c5uyi3ys4z5aN229/kzXiYdqZkG1m+uMnh3B3J7zlixwruTXN3w
 alSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798842488; x=1799447288;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=y/DlIp+knuq8thfqnUuJaKFQP8Iaqcq2RWzH2VVILMg=;
 b=N0YSsTN/SFMjxJ796Tgy1fOEfTZDfbV5bmN1E+7Q1ULgF2BkcpCHfGDSU18IemrgoJ
 y1S5clS/ICBgZtE9MAy2kA3oJPQ54fU7QtBRGZxoUrXnrLctd0j2iP3ADr384mepPh7e
 S1Zq48zUOZ6MVB/Ovi6FNdE6U7ZZgd6yBIHOjJQiN2CYsg6M6rW6PA167QDhmMnSGfzD
 Zp/e/d4IMIkgRP7VwTy/vrKqKvzaw8oMTDeWCV1zCGevp2ztbznNAaWKKG3Wa40CdhPt
 PFa11gd3WbWVT9+A5zMfDEd4XT+4hpTcrvSCMtWQNAUIUApewpWspnhxPJuR5dE2o6fv
 clyA==
X-Forwarded-Encrypted: i=1;
 AL+hErHxdqbDyDKc0XSSbeRh9q2Ww3XUewLRfi8KOGHoZ1iF9hsbYT90qqMU22MD5yfvbDKwoThUM+CT@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFh/FX7b9xL4l7PVagK5BKTEAnkZiSULGmXFzbkEaqRWVGrSldl
 NZJr4yJk0TZJvIytRc8qKxN1Mt6ozykHmbEy5KjpdNk4nacXImIPTRPM
X-Gm-Gg: AZFdTZc1x/wPys5QlRWuvVCeOcbzuuIw+JUCxCr/gxWWaQCO5jFe0FK6k//EY40g9rl
 qh6pvdiyNdiJDOqf9FMEb4lUD58OlCmpWoHPUDIZqmWdHAxD77xB/bbaBXdrKoan6Dse0gxuJt2
 KQrpP7+noltguoNk/yxTW/dApxodz7YB7CYDEPSAbsljeQ9bdr064Gn1DHHJkrB5x098g/JeEON
 PvLai12WFTLlyse6eBBYi9rNGZvRa+TV94ixKM2M9DBv5IkjgVCS+A72iyPfdZl1y5TjG28fUQS
 gXywxLcYpsOgbGMLM3v+Hlwn2SvzHibtWgJz1gbEr7iMmxjhKKVSMMOZDPGRoJxXmYm1mH5GXxl
 CoSaF0g8YJUqIs4n3lbuOnPiDUMvraDru2E0lYgZJhQAFnEJy79IxjjyR+NPpzBOFltm3uFkgTl
 uOiM5IktH+PjGGlr+0u8v08dO66/X9PevjxmBym4AR6shOu6AlLrNiSfnaD1Ryb6mFY9eS0c9G0
 Vka0cXn4UemHIjWS9zIZ1ybdXtDFp+nuywoSEFyndYydbZ1czI5/XIT94cMwE+8UuPPOss7vPi2
 w76SnqQbyfWbWd3KDsbGFkpEs1SZHtkIA6HVeikewZ5gAsSrHdGg5gSoPSNs72I4gAqDPAQ4Mcg
 UvHjH9m4TGddZfMhxFCW+IsbMUdUmDMw=
X-Received: by 2002:a05:6000:420e:b0:4f1:5673:9c13 with SMTP id
 ffacd0b85a97d-4f16c2ca792mr26848433f8f.17.1798842487718; 
 Fri, 01 Jan 2027 14:28:07 -0800 (PST)
Received: from ?IPv6:2a0c:5a87:340b:a900:5d75:ba7d:6381:f5b5?
 ([2a0c:5a87:340b:a900:5d75:ba7d:6381:f5b5])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff4c22bf5sm74443635f8f.54.2027.01.01.14.28.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 14:28:06 -0800 (PST)
Message-ID: <e34b9ae765273579e52a237803065211811869f3.camel@gmail.com>
Subject: Re: [PATCH v7 14/14] drm/amdgpu/doc: document GFX user queue
 recovery after an engine reset
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: Jesse Zhang <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Alexander.Deucher@amd.com, Christian Koenig <christian.koenig@amd.com>, 
 lijo.lazar@amd.com, mnovales@amd.com
Date: Fri, 01 Jan 2027 23:28:04 +0100
In-Reply-To: <20261217063402.2388301-14-Jesse.Zhang@amd.com>
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
 <20261217063402.2388301-14-Jesse.Zhang@amd.com>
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-12-17 at 14:33 +0800, Jesse Zhang wrote:
> Explain when a GFX engine reset leaves a queue hung and requires
> userspace to create a replacement.
>=20
> v7: New patch.
>=20
> Suggested-by: Timur Krist=C3=B3f <timur.kristof@gmail.com>
> Suggested-by: Christian K=C3=B6nig <christian.koenig@amd.com>
> Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
> ---
> =C2=A0Documentation/gpu/amdgpu/userq.rst | 11 +++++++----
> =C2=A01 file changed, 7 insertions(+), 4 deletions(-)
>=20
> diff --git a/Documentation/gpu/amdgpu/userq.rst
> b/Documentation/gpu/amdgpu/userq.rst
> index 88f54393b220..ed9813e4eb4f 100644
> --- a/Documentation/gpu/amdgpu/userq.rst
> +++ b/Documentation/gpu/amdgpu/userq.rst
> @@ -145,10 +145,13 @@ the queues are preempted, if the queue is hung,
> the preemption will fail.
> =C2=A0Driver will then look up the queues that failed to preempt and rese=
t
> them and
> =C2=A0record which queues are hung.
> =C2=A0
> -On the UMD side, we will add a USERQ QUERY_STATUS IOCTL to query the
> queue
> -status.=C2=A0 UMD will provide the queue id in the IOCTL and the kernel
> driver
> -will check if it has already recorded the queue as hung (e.g., due
> to failed
> -peemption) and report back the status.
> +A GFX engine reset cancels any pending work on a user queue that is
> still
> +connected to a pipe.

I think this text needs to be clarified a little bit. I think other
reset types (eg. pipe reset, IP block soft reset, ASIC reset) also have
this effect not just the GFX engine soft reset.

> The driver leaves the queue unmapped, marks it as hung
> +and signals its outstanding fences. The same applies if the driver
> cannot
> +remap a queue after the reset. The UMD must create a new queue to
> continue.
> +
> +The USERQ ioctl currently returns ``-EINVAL`` for
> +``AMDGPU_USERQ_OP_QUERY_STATUS``.
> =C2=A0
> =C2=A0IOCTL Interfaces
> =C2=A0=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
