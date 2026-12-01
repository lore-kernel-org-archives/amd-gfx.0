Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B639606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 14:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ztDetDN9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 00B3910F955;
	Tue,  1 Dec 2026 14:40:17 +0000 (UTC)
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com
 [209.85.161.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 103F310E9D8
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 14:40:11 +0000 (UTC)
Received: by mail-oo1-f41.google.com with SMTP id
 006d021491bc7-6b199e4ba99so714821eaf.1
 for <amd-gfx@lists.freedesktop.org>; Tue, 01 Dec 2026 06:40:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796136010; cv=none;
 d=google.com; s=arc-20260327;
 b=ZvmPUb0PlYZR2yePTpa7ECy0HQSBdPrYAwEBggBfriM4bLfuiLtRzasloHLF3Dfy2s
 WTHQ8OX+uKVQRBC0e0pZfOM8KKiPJMX09yLrTB9NdNPBCzaGTiMnoyGoRPhxSVibFLRT
 PklnltqyDhUUf5yv0uhqfZSfvyYYNtnw7gjRc7AFZ7ysNupj3wOyg2BSpKAxDs+CXDP8
 Rh1SnrGDH2ol1MwDlkBEJk1NvQw7QFYdy41qkjHGUD2uxAZCwVynKq6RnO5pYm/dEBFr
 Ymvwff+72IR687VUyemksPuVoAReQjiFw+qrEZKz5kM6YFGAF6fVDSlubW63dH+Vqwgx
 2y1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=BBLfA2II10XEx1yb4dGVTfMwFrHbJuXTHneis7SvJM0=;
 fh=0S9p8d/k2nmiOFl2MCD4DiGidIoRs9B3cFdLGnITAzI=;
 b=aRU38M7YA4ZQtF3clFlThY5rLSwLHvGGxrh26yh30vcnTuivlz3pZ0qja+/vrZBPeJ
 FkO6k7qSVf7WZzn8J4UUs/bkdR20Bap/s1DNM3v7srkmQywU+ZquC2SQBwf946q9ueHG
 QGgsupB8U6bmn6dluBXUzjcWbo0clU+xCNhkQ2SdhVjFfgxrRfXbazjLP3Vs5RcdBtWS
 smzCLJWmPcnCCZfqBy1w/7sTEY8zUvUlPJU3m339gS9bFT/Xh1qTAaBP4VRnzsqOwmc4
 ul3sGYOb4V74KdtiD62Kmyo4+n/GjofnSTpx0Hgh1lVzE30baZq5WayPxd/ia6ema2NC
 345g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796136010; x=1796740810; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=BBLfA2II10XEx1yb4dGVTfMwFrHbJuXTHneis7SvJM0=;
 b=ztDetDN9rHVv1oSu7SQ6uzGD9j2heWLRccZiF5jYj5qzH/rWA86+hqaCIyTIh3uOgg
 bAaV7eFmDPQnVz8C87L5LORHxvN1Z8hrK9BTlj2ij+6/qv7WpGrfeG0gV3O9O3ojDDHE
 n1S5Mhxfol5AVg3Vy2Ug9RBV02SttIwkeS6DomtvGPUhKkCiwGVHYmZvKvRyUCUYvtBJ
 uje/OMDCw+bF8XqkDa54/0jiTR32zY5HRAljrr+VZSvCGmlrAo/X7Xk4atbmMQSwRCBt
 kej37Gz9wZaCqkQwFJBOTbj96yOsjL2hxVly//mVzfMUndgUP8iHgrQUVEO2/0kTHoDE
 2KBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136010; x=1796740810;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BBLfA2II10XEx1yb4dGVTfMwFrHbJuXTHneis7SvJM0=;
 b=2U3WslGB2mRWwBRP2L9IouTOTaL8+n6YyvZ2VnNSHsVqCXj6vW3+Zs+qkqdLHQP11+
 1147pvxwQyInaSt+eZBIOh+++1EAPrmGaQ4r/B4jLVcxftTJF7GyMzPy59liAvwWbjlA
 5dgZBb64BCY23edZgk+w8vHHve6KkHpimU5di+FT+hCEqBlbAUPRiIeOLs5nynfZUX/b
 s0cyfyPV285jhWrHL0/1BSj8pgQ0aIzXXzZibTrqbQ0ddJoIXV3n3qFgxt7X4jC/P1DE
 6hm6DjtOLEE8MsK3WdlObjhbvma3tn0nh5zIHeZvnnuJqvzqxfo2z3FI+Li4r89R485g
 tq3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHyMGbNST5pk0Z2B8ywDnMC7JTlq86K5d3SMC/9wgZshffB2pKalm213nwCLoEnWukiQt4QTfpk@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/hXL9hKm6dQCk9Uyrb4YAkUGkzBitXSGmdyxd9icx2wG/8VHZm
 hsA/XUCx/KE2Sq9rZr5MRqJ6M07OJEQX/jeF91zTpoL3Wd7pga816KnfCYNIShjuwtaovNpTgY8
 hUDiDA1qf+JzgHyz7/9t/FsZ5mGPLmQE=
X-Gm-Gg: AZFdTZcr1T5GxCAV0RkFYXvLKocDuo7rzvq1wFB610OSZS4RLcWqD0/CXGuHy+x/UK+
 /ed/LpCOpGKF5LRCVx4WPvWtYGNbuPp63HyfVPnjmFWUfhGp5law3KB3emnD5TwigrXh+VMOz4f
 yIhFj/EepHA4cmq3ifB6oF0bz64ma6zFfOtW5zR0Lrow9xQmooPokxGv1KPP7MYNHZaQrmrPzVJ
 g9H336onYWT/6gK9MqKCAn/CN7T2m3mpQCEhdjLMFDhPvU0jmLUwcVF3rJoDor0fLWUrn1Puz70
 hyzkkfmjkkkzTp2uGncwpr6RbRuV0QCPXZpFQ5FrCHnj3WeV3f7EU38LXwALZm0dTVFzZgi6JHV
 Vbz+D1b+JH6Q3nW5ZOvL7vFj83LZrWt41xjUZA5RiyIvE3HchN07pPAYN25TM2r9pD7OlkWQsnk
 ggUISMhdA4y1jaX/Wq5T01jsHXCpsmQ3Tpw9olxf7dlT5aB3DKvH5xlM/xVbtDn8YAYaLIiM6I9
 KTVFqJm
X-Received: by 2002:a05:6820:7089:10b0:71a:e6d2:1e80 with SMTP id
 006d021491bc7-71b394307dcmr37198617eaf.2.1796136010021; Tue, 01 Dec 2026
 06:40:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201091609.898205-1-arnd@kernel.org>
In-Reply-To: <20261201091609.898205-1-arnd@kernel.org>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Tue, 1 Dec 2026 09:39:57 -0500
X-Gm-Features: Aa3M54r252m8ydF2JSGqhS9WMzDxRfjPTaFoZcWITdMl2Y-vuN8e4xnT1uQ2kFE
Message-ID: <CADnq5_OR0EgTxhs=XjeeDhKbZ2FBHrzVv8sDRRPi4h=w=DOr=A@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: avoid uninitialized pointer use
To: Arnd Bergmann <arnd@kernel.org>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Nathan Chancellor <nathan@kernel.org>, Hawking Zhang <Hawking.Zhang@amd.com>,
 Likun Gao <Likun.Gao@amd.com>, 
 Frank Min <Frank.Min@amd.com>, Arnd Bergmann <arnd@arndb.de>, 
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
 Justin Stitt <justinstitt@google.com>, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, llvm@lists.linux.dev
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 4:26=E2=80=AFAM Arnd Bergmann <arnd@kernel.org> wrot=
e:
>
> From: Arnd Bergmann <arnd@arndb.de>
>
> clang warns about passing an uninitialized pointer into another
> function, even when that function does not access the pointer:
>
> drivers/gpu/drm/amd/amdgpu/imu_v13_0.c:264:30: error: variable 'data' is =
uninitialized when used here [-Werror,-Wuninitialized]
>   264 |                         program_imu_rlc_ram(adev, data, (const u3=
2)size);
>       |                                                   ^~~~
>
> Presumably there are plans to add an actual register array later that wou=
ld
> make this similar to other versions of the imu code.  In the meantime,
> remove the unused/uninitialized pointer and just pass a hardcoded NULL/0
> argument to program_imu_rlc_ram.
>
> Fixes: 9caddf5f7de7 ("drm/amdgpu: Add imu v13 ip block v2")
> Signed-off-by: Arnd Bergmann <arnd@arndb.de>

Already fixed and squashed into the original patch.

Thanks,

Alex

> ---
>  drivers/gpu/drm/amd/amdgpu/imu_v13_0.c | 5 ++---
>  1 file changed, 2 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/imu_v13_0.c b/drivers/gpu/drm/amd=
/amdgpu/imu_v13_0.c
> index aea418be444a..660bd587c7d7 100644
> --- a/drivers/gpu/drm/amd/amdgpu/imu_v13_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/imu_v13_0.c
> @@ -252,8 +252,7 @@ static void program_imu_rlc_ram(struct amdgpu_device =
*adev,
>
>  static void imu_v13_0_program_rlc_ram(struct amdgpu_device *adev)
>  {
> -       u32 reg_data, size =3D 0;
> -       const u32 *data;
> +       u32 reg_data;
>         int r =3D -EINVAL;
>
>         WREG32_SOC15(GC, 0, regGFX_IMU_RLC_RAM_INDEX, 0x2);
> @@ -261,7 +260,7 @@ static void imu_v13_0_program_rlc_ram(struct amdgpu_d=
evice *adev)
>         switch (amdgpu_ip_version(adev, GC_HWIP, 0)) {
>         case IP_VERSION(13, 0, 1):
>                 if (!r)
> -                       program_imu_rlc_ram(adev, data, (const u32)size);
> +                       program_imu_rlc_ram(adev, NULL, 0);
>                 break;
>         default:
>                 BUG();
> --
> 2.53.0
>
