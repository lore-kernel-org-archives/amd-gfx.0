Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80FFD606A33C
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 17:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qU0Xo7y9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC5731132BA;
	Thu, 17 Dec 2026 17:40:29 +0000 (UTC)
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com
 [209.85.161.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 468D21132B4
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 17:40:24 +0000 (UTC)
Received: by mail-oo1-f44.google.com with SMTP id
 006d021491bc7-71dfb31eea0so144983eaf.3
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 09:40:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797529223; cv=none;
 d=google.com; s=arc-20260327;
 b=BkPLQu5MhMu0gdqnnHnABfrGOzqHAv7a/dlc6uf4FQmWUNuCeIhAj4Cn3yUSMIb+vi
 njLtIGl/ddyv1Qi2XztBThbr57h7Oz3vAysTUYu6mO7z+pzfe1AJWobNilH3QBQC3JKZ
 N28x5oYAfQeNwKYbWFpsE++YkYfn8FYEqUZJrQbfGZrzRHhYCl4e2fzHUpU4Cj2bQY+m
 9IfahPPNLAsD/OZwTJ0ycsfeSKUsO7kYRWb+fz3Jec9Zf4Lz6DegibxZ/h4yDN5mjgdt
 oJBsWK+Hda/CDneLXJzBFWkKwZBwXTUSKlB6X/ti4eJDLbTw53S+D4KF9RNSJhmuMcU1
 AYBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=rU5Yf5fgIkpv06ja5OYSwaB1NYL3bfI2WDNx+lCW6hc=;
 fh=TnJRxnSwZKlt2/x2r2/UAolVw57siwc86CZ5QwDwVcM=;
 b=PbeEVsyuAfQb1/Ap1xRaDbQ2rm55eRPRajn6M8gyfof0vaBZwOZ4rd++a+uUtoG9Qt
 AuEaD2qySvrDbz95OzGlXGDwtEdGg1g3UVnE+dtLVkS/UzF0+KbaANwtQzIJzzDwe/Vr
 UQMohOpNf/FcKXZPQ8U0hFgtHlMfsxM7vnyI1d7nL57gGYwoe+FjJ3ZlM2+MjL258lwo
 YICwpjk+qyph/uufgGmna/8mxhXj3f8fOZzPhpgXKRgWDDgd/Lcju94d4hu8bb10sqaO
 DcLz6Ou8SAVUi6vvgS5cuIxgByklXWqpyYn/N7l8gjaYYhTcuRTq0Se106WjGj9aAH5Q
 Y/mg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797529223; x=1798134023; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rU5Yf5fgIkpv06ja5OYSwaB1NYL3bfI2WDNx+lCW6hc=;
 b=qU0Xo7y95aD96nUReXiS61dFamy6sj/b9FDpXm7NsoC/i49clouwTpBNRXXLU6kcB1
 mxjrSPhRh/OuhT1lWqKxACshyvt3O3YIWS5z6f8s/vEYk6IUYm3EMfFHllhxdJEsaEEB
 sFFv8E2QQNb2UnV5bf63zMcvU5Hoq4CvczTelInn/Mv1c1rd4qK4XrJne8278FSFWBZy
 kdfQDWeljLXf1nTm0t2qBMEiDDQCi16GDsBNuF9ErfspDf4nQBwA6LQISDUy+7W4VcbV
 ycS/WSCSj5WyownFsGfqqIqsSPG91k+SqBIVexXz2k8fypR/HfLlYGUpL4XKviWrtLCE
 Rntg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797529223; x=1798134023;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rU5Yf5fgIkpv06ja5OYSwaB1NYL3bfI2WDNx+lCW6hc=;
 b=Bm/OGMxtUxFqowZDp5/IjqnkpBnyM7eXaYoamz9ZMLgGZAO/HtDYVqH+N63BJTAg4w
 VRVwFJGUGp4I0ZLB8dl3phSvHx7LfWysB32SfSfyhute/VQGMIbesQlDngJ6Ym440XXF
 jx3m3LkHZGguy7Nwue7oov4DLjc7iO8NtEZuLfsxqEeWSdcsDKwDfpIsbnuA1xu0/OU4
 3fuSYQsmXkeaosTteV7sNgXd+UNOBI1k8PsfEQvBROp+pk80+j2t5US+E2Fnf8aBNeKX
 we1V8Xu4xytvSdzU9xh0zxrwLFzxTd3n4CMBbIQD6x9IgGDYz5ldufsw/ieNKzIlM/iB
 IDmQ==
X-Gm-Message-State: AB4q+uGp5U7lFFCIBo+ymwqchWSC8B5tUbW4weuVlkfSBSwHHvLS6kt1
 c5TetahefTK57FvDy0NUaeZ993rAxAag5/hBzRUxS4RXZSQcQUg5zqzWlJklBKzOBd9yxnm/aZT
 KzEZommaNU/hw4Ur1hy0dkcRFjHZo9TE=
X-Gm-Gg: AZFdTZdEBo3XJg/h3Pnhu3LC/sdJKre7rEouxAyb/klKTFElA7PalajjcKd+Bp7TsYV
 IAY2cJAalllq7Ht4VuGkFYzN/5vKSFsi7Qb1Q3XbP4QlxaGAiSSZOXJWlreYbFv1va1euVU9MeT
 k8CwAE14fYVtMPHLC07N9pekxPas2oqoC/59HyndAvXk3i0f5izJ1at72eLMefrZGdx6brYizbW
 LgnjfFoOHojOjHh0/RuCGHwHsFHsGQUU6iGWccVGg3FeUQ0KvKtwkZK0u3dN46LXSyCk8bwg+uh
 GBHa8GyI8jAzRL3moOluB2plhfY3/AiLxaBa2hRi593j8J3WeHvKze4XVHXLAN7PRwcx2SSnHGR
 cQMt0/7rQloYnJGjFgCHOo0VOazaxJkb2IIATUaWEcGLcU6n+5tDcXKFVm2Ar+kLCgYn3zXpSiz
 koIgm+DXvy4IoL9G5k5jl1mpUdXmNhVmfEpKXYD21FaH5gPRRqeSQjqjiUiO50tziFS1T3/lMPk
 UxsIzYM
X-Received: by 2002:a05:6830:108d:b0:862:7464:69db with SMTP id
 46e09a7af769-86630432f33mr2595981a34.2.1797529223254; Thu, 17 Dec 2026
 09:40:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CADnq5_PvAnQLEGezEngZj8L1s+V63mTbZOPzS_g8_KVte7MWtg@mail.gmail.com>
 <20261217173708.521-1-anaathan@amd.com>
In-Reply-To: <20261217173708.521-1-anaathan@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 17 Dec 2026 12:40:11 -0500
X-Gm-Features: Aa3M54qHW5C6pgWm17KhLJviM4xvYfoqYg8nQec7rswKijxDIYWOvIrMCPHqJno
Message-ID: <CADnq5_Na=pZjvnCT-3VGfZfWQsahJgnHv4khybJrBTMkob3RRg@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] drm/amdgpu: use BACO for dGPUs in s2idle
To: Abishek Naathan <anaathan@amd.com>
Cc: amd-gfx@lists.freedesktop.org, 
 Alexander Deucher <alexander.deucher@amd.com>,
 Mario Limonciello <mario.limonciello@amd.com>, 
 Maharshii Patel <Maharshii.Patel@amd.com>,
 Christian Koenig <christian.koenig@amd.com>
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 12:37=E2=80=AFPM Abishek Naathan <anaathan@amd.com>=
 wrote:
>
> Alex Deucher wrote:
> > > Open question:
> > > - is reusing in_runpm for this acceptable, or would you prefer a
> > >   dedicated flag checked in the psp/smu paths?
> >
> > I would prefer to minimize the number of flags.  I'd also like to
> > handle all of the BXCO variants rather than adding them one by one.  I
> > messed around with this a few years ago.  These patches may be a good
> > starting point to clean this up:
> > https://gitlab.freedesktop.org/agd5f/linux/-/commit/14c22100e01720de1a5=
0f7f67de8db967fa344ec
> > https://gitlab.freedesktop.org/agd5f/linux/-/commit/52da2c2ec4da470a4b3=
548d7d73fecb7cb838670
>
> Thanks Alex. For the next version I'll rebase on top of your two
> commits and cover BACO/BAMACO/BOCO/PX through that path instead of a
> BACO-only special case. I'll also keep reusing in_runpm and drop the
> in_s2idle_baco flag, as per Mario's suggestion.
>
> From earlier testing, those commits didn't take effect on the RX 9070
> because amdgpu_dpm_is_baco_supported() returns 0 while in_s3 is set,
> which conflicts with the s2idle path, since a dGPU in s2idle also has
> in_s3 set.
>
> I only have a BACO desktop right now. I'm looking for a system to test
> the BOCO/PX path and to check hardware sleep.

Thanks, feel free to modify those patches as needed or even take
ownership of them.  They are just a suggestion.

Alex
