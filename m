Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFDF606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 12:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZjdwkpR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B5962112849;
	Wed, 16 Dec 2026 12:24:47 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C5DA10E95A
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 12:24:36 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bc28257948so18500865e9.3
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 04:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797423875; x=1798028675; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=bvAdPXoWwG+bXAhnzlwtyrUhYkfTVunPiTaK4MeodCg=;
 b=0ZjdwkpRJ9B3/+stkhfZ/3W/7dq/OiaaZ2hS0MHvRLWHltmxxqIhsIoHakHorQnYW0
 q4pb1P9d2bs3h56i+5nuxH8kfCIwpGd9ahL58ifXPG0q6ZIlsEjrxS1OceCm1THjDojc
 m1Czeiizr6KwCl3w0xidG4RbuvGDkhMU6E5m5z4qE45m12fVSAhGPYe1HvRntNUStEMP
 X+3yE+3JL1DVUx45hW3ny+/eTQfyILKqf7UnSNglBZOaA/UxMAI7Daru/PBUkm9eEUxB
 ce/vnZBjFuh06VKL901SblNOYAdXlNNXtqt6ZjMog0seawpiZpahM7BC/JPV6kG73jhE
 l88A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797423875; x=1798028675;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bvAdPXoWwG+bXAhnzlwtyrUhYkfTVunPiTaK4MeodCg=;
 b=dvrS6gX+EjHRBw/JicONaDWy7PT9NZc3UPR9NO4+kILvVofxiuHdfYK4B2W94ZdAvQ
 V7ZU59EY1VppiJhIK1MsO7Q9UMKLK2fH7BuioWLNhqStad6NUu/1TCFPScWRSciIL1SA
 j4snW91YoraU9tUJ0oel0v7IWQ8/uu6VGhIK31eAVA9bN44AUwx4FEsNQJ97pxdU/DiZ
 BkP0JlSogK7vLZ6pXtqHJg+R6bMbwG3njLzMwTW6wVdWRQpGun1Im33WnFAFHXoyRtmH
 92KH78zosFx/ZzBDaz7ZwIkb9VXxe/B+1Udob5NR0zrljyZVvspvo8DYUlqdZZnibqwQ
 Ec3w==
X-Gm-Message-State: AB4q+uGnBHpSobg2nuFRKQfUEDaVmdahkEURclWjSovfPbBtsi6nJ97F
 h+A4T2i56tBV5blO2P9O8QfUjkDnDL5ZkXq8q8PP6JgaUjo6gEqo4N3B
X-Gm-Gg: AZFdTZfErddiCYObO78PRawfGme6GvqMo3WfA6qaLccxkUg7I1dEOsKSwVaaaupdM7W
 BICd3FrzNJtpHe6EowEZo1sXaYLW2ymWpoT34BGyghCnauzF7b26B+bDAvoeWfj6S7FtaMYgUKp
 AQyjIAs4eZtb2zpHIflBjRaPQB2ydOAHw4RhQh/VMaeTdTGnpQ8JXuHg+EDXZRtlcLt/f0jN+yg
 57WEw7fxhNOSmSCt1QbQICPZQ8PrgV7xc+OYjS+Ufgn0D1doC5vv1SmOiO5hrO4qBmDKPi18law
 ZSg87DpTzR6zRVeOIeIAsOs+CBELslbCCqIFX8qSVereaLzUiNCkmEGxKAJV1uPyW8aboCEJ249
 EI7E3793ycp1YVHg/2uMJl0F17GFZ20lYoDwTyqeKZNqNuiGeLMSRCRY0Qkd6FvGqyBrKiEBLIs
 xKsmT4OzxGqSWIxDHT9LrATUSWeXaE41nbnB/Bg27KjRl+qtG+aNawgCwqbBz1P2Pw/3T986erM
 FSOVKzqYEj7NvhqqfAFjFoQNVb9rMDV0+p0srxyeWEWbZXlWr4+p5Jgsa41kdto2vzccfwJRI5d
 H2vUmXCpr7PLEWx5O3jH0P7bV1PmVQctYfhLlh0TRPp28sntBNvo/jLZzHmAG11eG7PYv0GqvR+
 ze67V1sulBNs8SNyap/a2VrW5+g==
X-Received: by 2002:a05:600c:6610:b0:4a7:7f3f:6f8e with SMTP id
 5b1f17b1804b1-4bd92bf739dmr46224905e9.0.1797423874715; 
 Wed, 16 Dec 2026 04:24:34 -0800 (PST)
Received: from [192.168.1.43] (115.red-2-136-224.staticip.rima-tde.net.
 [2.136.224.115]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd934852a2sm25826555e9.2.2026.12.16.04.24.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:24:34 -0800 (PST)
Message-ID: <dc9cdec5911ff1ededd7ef83bde0001172d9fbdc.camel@gmail.com>
Subject: Re: [PATCH v2] drm/amdgpu: fail the guilty context's queued jobs on
 soft recovery
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: Christian =?ISO-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>, Craig
 Andrews <candrews@integralblue.com>, Alex Deucher
 <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, ZhenGuo
 Yin	 <zhenguo.yin@amd.com>
Date: Wed, 16 Dec 2026 13:24:32 +0100
In-Reply-To: <3067972a-2bfb-4732-ab26-f9e112fe2195@amd.com>
References: <bc507ca7-c9ac-437e-a568-ae9ca7215026@amd.com>
 <20261216022244.1472243-1-candrews@integralblue.com>
 <3067972a-2bfb-4732-ab26-f9e112fe2195@amd.com>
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-16 at 13:07 +0100, Christian K=C3=B6nig wrote:
> On 12/16/26 03:22, Craig Andrews wrote:
> > On 12/15/26, Christian K=C3=B6nig wrote:
> > > No, with soft recovery VK_ERROR_DEVICE_LOST is not expected
> > > behavior.
> > >=20
> > > Vulkan doesn't have a concept for killing only parts of a
> > > submission
> > > chain, so the current behavior of only setting -ENODATA on the
> > > fence
> > > which has killed waves is already correct.
> >=20
> > Thanks, that's helpful; however, two things still confuse me:
> >=20
> > First, the kernel already returns an error after a soft recovery in
> > some cases. When nothing is queued behind the killed job, the next
> > CS
> > ioctl fails with -ENODATA from the drm_sched_entity_error() check
> > in
> > amdgpu_ctx_get_entity(), and RADV reports VK_ERROR_DEVICE_LOST.
> > When
> > one or more jobs are queued behind it, the error is not seen and
> > every
> > later submit succeeds. So today the result depends on queue depth.
> > Is
> > the check in amdgpu_ctx_get_entity() meant to fire after a soft
> > recovery, or should it ignore -ENODATA?
>=20
> Yeah I realized that as well while writing the response.
>=20
> It is quite inconsistent but makes sense from the technical side.
>=20
> > Second, if the application is meant to continue, how should it find
> > out that one submission did not complete? As far as I can tell,
> > RADV
> > waits on syncobjs, which don't report the fence error, so the
> > application gets VK_SUCCESS and uses incomplete results. In my case
> > that was llama.cpp silently producing wrong output. Is there an
> > interface userspace should use for this, or is silent loss of one
> > submission the accepted cost of soft recovery?
>=20
> The syncfiles framework has an interface for that and syncobjs can
> export a fence as syncfile.
>=20
> We have proposal patches on the mailing list to add a proper
> interface to syncobjs as well (IIRC I've updated the link in the TODO
> list for the item), but so far nobody implemented the userspace side.
>=20
> > > We also wanted to drop soft recovery and use queue recovery
> > > instead
> > > exactly because of such issues.
> >=20
> > For Polaris, gfx_v8_0 has no per-queue reset, so I assume that
> > means
> > a full GPU reset there. That would at least give the application
> > VK_ERROR_DEVICE_LOST.
> Timur worked on that but I'm not sure what the status is now.

Starting from Linux 7.3 on all GFX6-8 we now have soft reset (the
naming not to be confused with soft recovery), which resets the GFX
block without disturbing other blocks and without clearing VRAM.
See amdgpu_device_ip_soft_reset()

(In theory, GFX7-8 could support queue reset but I couldn't get it to
work reliably yet. In practice the soft reset works well enough.)

My 20 cents on the soft recovery is that now that we have a decent
recovery method (other than full ASIC reset) on every GPU generation we
should just remove the soft recovery because it's harmful. I say it's
harmful because the kernel has no way of really knowing if it actually
worked. So it can repeatedly fail and get into a loop of failed soft
recoveries.

>=20
> Queue reset is basically soft reset but instead of resetting just the
> currently running waves until the fence in question signals with an
> error we cancel everything submitted by the same VMID (e.g.
> application).

You are mixing up soft reset vs. soft recovery here.
soft recovery =3D kill all waves running under a given VMID
queue reset =3D reset a single HW queue
soft reset =3D reset an entire IP block

Thanks & best regards,
Timur
