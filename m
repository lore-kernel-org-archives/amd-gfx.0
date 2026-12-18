Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A0B0606A333
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 16:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fNoTkmLe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A3F410E38A;
	Fri, 18 Dec 2026 16:18:40 +0000 (UTC)
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com
 [209.85.210.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 947E410E38A
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 16:18:33 +0000 (UTC)
Received: by mail-ot1-f48.google.com with SMTP id
 46e09a7af769-8661aa3ff7dso310947a34.2
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 08:18:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797610713; cv=none;
 d=google.com; s=arc-20260327;
 b=e+CcZHwXcbkuqr7se4/MzHoLk3D7VwcNTviwt0G8l377LxYbThb43x/46yYYND0cUj
 5DcKaDccXP5ZRfYtc2DQ1GE75fAyEolGVkA44aG2yqn22asXA6YoCaQKbqcYnOjxy/Ma
 A32Umy6EjLCRCmmVlD2WXkdbQpIARF9LtkcvUFEXBdM5XGSNuGuPESrQ/DohRdSaXKGc
 LuAt4vuVTt3Pgxdmkk8JcO3YID3O77CWS9bBGatju/DCLX1TQZPbKhxonvdQtcKjoy0A
 EELeMfpEFGoN9K5jR9gi3n5ubwJSZpcChL1RFKpnWnQ8Kgwsm8igY9y5+vx4L1Od4Ufg
 sL0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=xAEksvvXalBTfO181IcEXqZuuWjbZtDXDkSkFv3wfJE=;
 fh=7BupRmcIfP1/8EetIy/W4vLO6yi6+Nbj1FESyqFaj3Q=;
 b=D5iK5Rzx9tq8sXkL2Ve2Eky+yJWrfuTuKQGcJgBnc6zNebOEwcpRl+oa/llEXMgy7I
 4V8lrgnj2oj4q1SrHiD1vQ0emvRaxgwBKFld0D63/pKpmlx6/fNVorjwM2+m7Pc5NNqe
 8qUNFp6zBdV4ijLWGUtZS2DxeMWmJE2a71xUouAuOMyEGdMAlkunN45fRmgwnylDKrRC
 PX8vg0Wcf7eZck2p3MxsxOBaldAhMQ5la5aQVdkhrj6Vp9AUMj9xl5DoYfhKbiKgL/pe
 F0ZiBcA5JxOAwUw2wwn0GEgK9qrlltPYub4UbgYhTV2J1RKkEk6YrU9xEOSIuwTPWvG9
 v+Nw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797610713; x=1798215513; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xAEksvvXalBTfO181IcEXqZuuWjbZtDXDkSkFv3wfJE=;
 b=fNoTkmLeS+Y+rEEnvcCVM+7tx2vnhgzn8JsR1OiXbZj6vwTx2hc06Jlve8B+stYUUE
 io6eI8xlTW1ME018scufHYsGwrdtXakaZLMIb+gAFz6R60xJqn/mx5dlUc+bn93A7N5S
 jffsqXFKJYfjY89lAhzx/1Ad6qvFBu3Q2RlGlwu3n2vH4Cs1rZMVDZfP4kt/zBqf98Bl
 m4Wh4iFt1HBA5RBbMZd/iiCXh5mvXKGQ7+NJNOx+yWX3kscO25BtnxKGjl1Sg27lU2oW
 znoG3tN0sPaDqnFTPtOXCwmn9fVnjBLFzLFjLaZoaKleR+EiLf5ZihqGe+XSD3aeNjKC
 GB5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610713; x=1798215513;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xAEksvvXalBTfO181IcEXqZuuWjbZtDXDkSkFv3wfJE=;
 b=MPW762rGGc3QwpXyCHZZnOfYrQwfksmB3Mf7shrCfsU0o7CaK5y2WJuix0gL7C6L5O
 bDVvcArkY+pD9lQCcV3rs2y3LbcpOyPxIkmJ5gq5KVycCan5InZhALM8Ry8/rYUz354W
 Nigvhe0RG+Q1GS7z0sKecq0MfujhSKZy5Nnpcz22QKoQX+ysrOk8P0jVCNdx9+U5OGF4
 1ZTdESP/US+r109ueNklqV1aroU6tfhmzdPxyzPBMBzWqul1u5M/NqCxZOxvbhynWbXQ
 Qs0mCAFLS46AnHVjHd0XBl9NNAYvFpcal2GaK4Qek9fuDgK8zvIePeGJ9nAQPK2ZnpWN
 VF+A==
X-Gm-Message-State: AB4q+uFhVD/c5EyH82qtlSC8xN5qhRYSDJy1DKWhNYv1oRIEd2GqbY+W
 rgA6xzkYXP6sbr+twt0xHpmYdTRvHPsskKheJqi3ajY82o2D2//o9CLHyMxX5o7BrPBdcEZlkjq
 n2/hpkDnNd4gOEBZ5omuw7HyvaR+eYlE=
X-Gm-Gg: AZFdTZcBJ88hGDh0rJzoaGuMbl8zsiSRCYBl74AQtjhOwZnvcdvGmmHeSvok822V7Z9
 gCi8yc/B0D2iMRi1dHHXRkOD4XmCkR4v+jfAEvvp3DV2nvcec/cRuVdLB7H8zqfOLsLBbAD8KNO
 pdprWTGGb8IGO1UhuB0oHIGo/zCagthDgdmsk1ZIpwlCrMiRsKJwFbrCyhTfvui4pOI36BTmkQh
 Vin7D97CrnanE52Ka+GE3wyMx9qy0zPnv+Qu+FtZ2EOjjnUlO4aTxrDjpIwRiFdDglBRJtRAZAh
 nyJwCdsQpIgY9sK56id6U0CxN8Stz4eI4Kr+qw7aMQhHv0+LBeRSiLClrlbIq0ABuqr8lXnfnFS
 xEEt4P0c82VYwbN0+SHI6EiF8PHFSsIZlASRgzLiw6JJ3izxi1rzgqbXyktZe36l20oVWSAdCea
 R+6FegAsFnls5CH5oHVJXmKNKvkBGmWq0Y2WUoesSjdFoUh4BOXGDCrSQtKJ2ZuyomSO3szWmte
 oEC6V0IzOZFeil8OOGMcVBNz3gbqw==
X-Received: by 2002:a05:6820:c2ca:10b0:71a:fbe0:a6d4 with SMTP id
 006d021491bc7-725d441e4a1mr4584107eaf.1.1797610712765; Fri, 18 Dec 2026
 08:18:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218143802.54189-1-tvrtko.ursulin@igalia.com>
In-Reply-To: <20261218143802.54189-1-tvrtko.ursulin@igalia.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Fri, 18 Dec 2026 11:18:21 -0500
X-Gm-Features: Aa3M54opu7B1dP0oLU7cB41OCJQqQHPkPINJfDsW4qioRQbADzaHNzMCTYU8_Ko
Message-ID: <CADnq5_MPqetkj2qbG8uPrMpm1O-08Sp66Ve6atTXrRsvB4MiDA@mail.gmail.com>
Subject: Re: [PATCH 0/3] drm/amdgpu: amdgpu_ring_init fixes and cleanup
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: amd-gfx@lists.freedesktop.org, kernel-dev@igalia.com, 
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>, 
 Yinjie Yao <yinjie.yao@amd.com>, Ruijing Dong <ruijing.dong@amd.com>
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed and applied the series.  Thanks!

Alex

On Fri, Dec 18, 2026 at 9:56=E2=80=AFAM Tvrtko Ursulin
<tvrtko.ursulin@igalia.com> wrote:
>
> I have sent these three before as part of an RFC, but noticed that since =
then
> AMD had spotted one of the bugs I was fixing and fixed it in commit:
> ae2f68e630bd ("drm/amdgpu: clear ring backup pointer on init failure")
>
> I've rebased my pathces on top and so I am sending them out standalone th=
is
> time. Because I think there are more bugs and oddities in this code.
>
> Last time round sashiko was silent. Whether it means no bugs or that it w=
asn't
> looking I don't know. So lets see what happens this time.
>
> Cc: Alex Deucher <alexander.deucher@amd.com>
> Cc: Christian K=C3=B6nig <christian.koenig@amd.com>
> Cc: Timur Krist=C3=B3f <timur.kristof@gmail.com>
> Cc: Yinjie Yao <yinjie.yao@amd.com>
> Cc: Ruijing Dong <ruijing.dong@amd.com>
>
> Tvrtko Ursulin (3):
>   drm/amdgpu: Free trail_fence_offs when freeing rings
>   drm/amdgpu: Remove return value from amdgpu_fence_driver_start_ring()
>   drm/amdgpu: Cleanup on ring failure properly
>
>  drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |  2 +
>  drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c  | 55 ++++++++------
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c   | 87 +++++++++++++---------
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h   | 10 ++-
>  4 files changed, 91 insertions(+), 63 deletions(-)
>
> --
> 2.56.1
>
