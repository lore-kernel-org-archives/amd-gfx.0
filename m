Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA0B606A69F
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 17:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UjnBuvdX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 87D1210E772;
	Fri,  4 Dec 2026 17:25:15 +0000 (UTC)
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com
 [209.85.167.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A13B10E772
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 17:25:09 +0000 (UTC)
Received: by mail-oi1-f172.google.com with SMTP id
 5614622812f47-4b2b01478d0so71202b6e.2
 for <amd-gfx@lists.freedesktop.org>; Fri, 04 Dec 2026 09:25:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796405108; cv=none;
 d=google.com; s=arc-20260327;
 b=QXy6ipPakL5hRzieKCxH6NmrPf5UeeBJYyn3mGlVJLtbbCFwLNcK2suU/qLR4cQiLF
 StBeHnrl9V7aJqa756h0DPzyhQL+1DugtJQILwng6Dxd51CghVnRVrbEG7UOZKx8WOgA
 FhG/aLBgGYqRX10mCAyadjDUKyXZ19CeNUov8uaTKzX75p5fltjiNSDvTEcK7VdMNnxq
 AMK6+jrnfoprwVrENnovBoSjJeXXVVqq8Fdn2TRne9pp9MPlrcYyJubzqLhkDevgzc5b
 DB7lHoqXrSrspV4Lna1uhd3iftwgsjFPVY3kxQBGy61axk5SXQjRrafhI2MhU2Bxq9sg
 HP7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=axxWZm6mHNiTfRfCrTsr431eXRlHszEQ/K7tvObQcQc=;
 fh=bgp+Oy1FESLatqH9Qe55/9dTFVQDpG29OCDWmIZpeJU=;
 b=TvLoh9DWCtA83+H7bi5A6ayse5Ir/gLg5/6+EgXKZ4eIAAfV6vvmyTMVCtNVoeJYYp
 MoOA7jHnlNb1itkMIElnsrOKgopZPwgiRPI/uUSEKLnvjYrZANilnufAUXLUqPYnlBGS
 1Il0eD/AfW4AZPHioSfjtOfhL4KAZfe98WmHkpULx7pPYv42rG+jVhQpJPjLAZt9ajfb
 ZMWdrU0dFtJ3sk8Gwtq43y97nU2On8OgI3JkYuYYPX1xovcFIBjcovQw9GigrG6L5qlz
 /xAc+XWkHW+/gE/SS5q0XlWjtpVZk6RrTaFg3n1ScRS/v4d5ohu2LruZ7ZF7l5rSsDt/
 p+mw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796405108; x=1797009908; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=axxWZm6mHNiTfRfCrTsr431eXRlHszEQ/K7tvObQcQc=;
 b=UjnBuvdX1tFN6hkf/CP0oDeyGd9mLRr+332tpppeMb86avstQ9VZ/nDxVutho4PNk5
 OjzBIRyqprVwji1I5c0qPsA8lzBDtdomz0n+gi/2pLOp6uwtODGggIEg69wT77HqNrlt
 KqLMXghmVc55lzj0iieX0WYrHxOaU1NBXBLaVHmS9h/7v/i+blXRKNInsglg1oNrsvFf
 QTHWyu3p4+kdY9KjLANzqjvaKD0vYa2XUJ3Ek6VzmjVYIDtE8451fcSwiinWRm/ZsY2B
 QuleMDEA66H6PnJ3eI9eTITi/JbN+askYURQ/qI0R/6spIQmQ1AG4PHlcf9uEjQK2vox
 ZkXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796405108; x=1797009908;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=axxWZm6mHNiTfRfCrTsr431eXRlHszEQ/K7tvObQcQc=;
 b=xf/M2vnhiGHxAz7IJNLFSlRfqRiXcAZPmMKrFvUfDaa6t0dZFUFJNhdT3gpx/8jPmn
 Q8my7V9cVBOFGCZCx4crq0ic1STYYScn6RGMsaKlUJEI/CzgOSf7ro9nrHzPC9Efn7+R
 N+lmrozfNQly+Nd+IDJq90WCooNz6O8niFO2InIzJ6AEolFc1d0ONNL8bP2cVpvcSxlx
 39sMnN9SOkoHhgmJ0LKKzzofHTTiFxzyf6chntwShWvoV9M0zUn3OG0HlAvMF6qxrFTC
 fhPCLvhysZm6dBYt3/+GD4x8FGv4NYOk0V0RD9l3HOvT5JQNLigV3oNatIiEhP26IVPT
 QAXw==
X-Gm-Message-State: APuU4Z/9+R+qmhurI8Hn543vlfflQdQEK5TkCyTpfaakZvzsbHSdtACA
 3Q93CqKtY5PL2wEoyOC432sgUCY5aSlDjz4FMOJOO6At8L/v+qm3o/QDfC7or5DPL98zgX8LRsk
 xkmNyGaCcCDe2egCHwNu5egWW39RlnV7noQ==
X-Gm-Gg: AZFdTZcqTEuSGvQUAz+V1/+1qOpLEj3dCkWOhxI0Dcz0hjctmGrXhx2GNO1nNSYoHVv
 GZEuXQOIKcIbsTJ2BRV1wUtsuvHAriISksRj7IYRNilNJdtrCJvdZ+D9ISnqlGIaeYO1PwT8Mss
 K52v0GgeQpm0DMNBiAPOcKn+yyXTPWh4LlYkEGAvKgdUFaPp5tdQgXzchYRMbAZ4opoQuSzfUPx
 2HwsNBnENEP1ZxWVKoZeyFlpYxXa6a78ZiNV2eGILILkJfFMA50soWbvHofoTSEbjo2Hn3rYNq7
 GVAXPNI6UE1b/JkcQsTSWx2uaV25ldNVBC86sQjEMyctpY8koBWEmzmOInvgiMT5FPMc/JFpT4T
 xx5CIymvd0700lvx5hJWM5Nh5iY4vjiZD4dQOUo0pYhTcL5pAjeBGcd+vQyYwmj6rwEZmR3GClA
 OoHm/riqsjQOMTFIeO2tNb//n48g6jAi3Zo6pl2t0WBACs9qgOnCli673TqfM=
X-Received: by 2002:a05:6808:23ce:b0:574:6f37:6720 with SMTP id
 5614622812f47-57f3300bc42mr792490b6e.2.1796405108212; Fri, 04 Dec 2026
 09:25:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204142408.988734-1-Frank.Min@amd.com>
 <20261204142408.988734-8-Frank.Min@amd.com>
In-Reply-To: <20261204142408.988734-8-Frank.Min@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Fri, 4 Dec 2026 12:24:57 -0500
X-Gm-Features: Aa3M54pq5lLYPrRbB6EgGW3INS9jdyp5lBYyICTdimvHjwQ0fTzHoNw4H2ft22s
Message-ID: <CADnq5_PrGGOfuQp0VoCAwDsaC6Chnm_2PwX9d8uc69x9tZhTFA@mail.gmail.com>
Subject: Re: [PATCH 8/9] drm/amdgpu: enable uni-mes for gfx13
To: Frank Min <Frank.Min@amd.com>
Cc: amd-gfx@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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

On Fri, Dec 4, 2026 at 9:24=E2=80=AFAM Frank Min <Frank.Min@amd.com> wrote:
>
> Enable uni-mes for gfx13.
>
> Signed-off-by: Frank Min <Frank.Min@amd.com>

Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
We may want to get rid of the amdgpu_uni_mes parameter at some point?
I don't think any of the chips that support uni-mes actually support
non-uni-mes in production.

Alex

> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/=
drm/amd/amdgpu/amdgpu_discovery.c
> index 50b0112825c42..c8fe1cb45dd95 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> @@ -3424,10 +3424,10 @@ static int amdgpu_discovery_set_mes_ip_blocks(str=
uct amdgpu_device *adev)
>         case IP_VERSION(13, 0, 1):
>         case IP_VERSION(13, 0, 4):
>                 amdgpu_device_ip_block_add(adev, &mes_v13_0_ip_block);
> -               adev->enable_mes =3D false;
> -               adev->enable_mes_kiq =3D false;
> +               adev->enable_mes =3D true;
> +               adev->enable_mes_kiq =3D true;
>                 if (amdgpu_uni_mes)
> -                       adev->enable_uni_mes =3D false;
> +                       adev->enable_uni_mes =3D true;
>                 break;
>         default:
>                 break;
> --
> 2.43.0
>
