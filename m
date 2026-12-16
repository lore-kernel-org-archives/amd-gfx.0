Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B241A606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 15:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OLCGsSSc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4AA0610E126;
	Wed, 16 Dec 2026 15:03:20 +0000 (UTC)
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com
 [209.85.210.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 138EA10E126
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 15:03:14 +0000 (UTC)
Received: by mail-ot1-f41.google.com with SMTP id
 46e09a7af769-7f4dda21facso157922a34.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 07:03:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797433393; cv=none;
 d=google.com; s=arc-20260327;
 b=GJi1vw6NjyCkHrIrNgBhe1OTgy0cTMBpZ1qxh18XTb5q0ceCmCd/QPTXuZaIUrH00z
 5xbVzak9ulvjZjdUxmYvf2kmEOaOLhlebj/qUf3Y+7rWNRHmNxMd9+Fkjc6F6qZEWRFN
 QAwqgj2uJr7N3xtyEZ7c02dfuD5qvnIe9lc17L31BB9KLLI7PGT5vc3MdScKRFnB97sP
 q8ZhrIcvGrF3GNNcSl1b23LVswl6ieUXXUjH0I3gnHzb8tDijLr+FN0N62G8L30fsLzh
 cIaE90nvxIZTfvW5YvLN9GuSfb0zl9bNpMRWAAhAfncX2rtUf/wuqWYw8oz36o4V0x98
 niNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=jns3EAN8PHFrQfUsXXo3/HaJZPqkxDxhI9KgjL1v7Do=;
 fh=hhFMl328JdU5tcwRNb2YoctU5lp+suKdPpcbMrancSY=;
 b=TmYKzmOeK7b3i9Dg667gvPO99uvJyRv8GSN0tKJ+45jFhzrTYQH0JfTgZ0wqtz6GPR
 dSY/ywGoEX3dd1c0JETfPcsyFeLoRjjmX/h1XBnVFywDpJbKsk/G0AxLZN61ppS1WbXa
 WIW4FruwQ/v+3yWTkxbIcmWjNRB3zdxHQzEre/i9YF0QCCqJVnzjxLQhsrS04Y8tqRsM
 gsKXm7FSo+81R8bd9LdaAOyv1KIM6es2nfuB2f2T58pUjmfVXfiaJtUYVQjt1gKkWmWN
 kAFNV7XD016UECrS0xyXTipPEHeUfF3jUdLEdHx8FPqGBrSLgKsdIFOR3REh9uH0G+Vw
 x3Jg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797433393; x=1798038193; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jns3EAN8PHFrQfUsXXo3/HaJZPqkxDxhI9KgjL1v7Do=;
 b=OLCGsSSc2Vc1poBfEGHGxtJKZ3vOH7H7Dsddh2dBIfVs9gIWfSWyJP43FUgaF/wG3T
 RAu36ThqZBeSDGyp3vz6qxL6ViFx91SmaKY/HWqyU4VmjhtY/qh9+MWedisXF51eojsX
 YgLZd5ckfR5Win7+oDLvrlRTMQgURSFZGBlFOzGJNQ4ld1BaV8ou1qBxXxVM1MkThR+T
 nTaKXDyVEb0GgBaN8afkfChFhOjUgbJzywfHuFCGiBXWdoNEYkU5IZATzAOTzhyZvROw
 BmVmiqPGEvRhH8Tmk0p6TFvNEQzkgdHgC0HyAjQCHh7OB4MLEHCzRIvQMEdHiuCyMr9I
 M5lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797433393; x=1798038193;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jns3EAN8PHFrQfUsXXo3/HaJZPqkxDxhI9KgjL1v7Do=;
 b=eMGBJf2H00LlOwYSCx05o5keBbjk9BOET03M9sbict5xZOobKLqebihs5hQtGA8p8H
 N7h0buvXdt0nXqpdmnGoZ3CkV86xAwM9iYCy9C8UqWZiCFSzFdzHPfSabYbcrJ7E1Cgz
 v01Fzziiv4IYuwBBJCFU+ONv7oaalVvowABUOYAG0QXMnwbbrEwWkMvg8jbetXCkdblj
 fetPBwN9wtC2aePFtgivCOXAJkIVFMwkWR/04kAZMyHxRklGNgJF8bJ2X2gopCxn2b6v
 9EYTssjpeCQSwdIBlx7seED4O5d7nj8vWbyMFklAOJV7lnoOGb2wf/1dHFu5R5Bn7Eu4
 iqGw==
X-Gm-Message-State: AB4q+uHJlqVf8uwst0WlJ6WjLHqvM3rdx1PlVGpiuRCBzsEoy7L2cxgZ
 busMIf3FE3ESEyWSz1UaMvdIB9HYqQuinUtLixmZ5JeDGB9d2CTG4OgR/5KhntXkRrr8/4gBXJ7
 LcslhhHZ2QWPntDtiR4C61bEnrq1AitI=
X-Gm-Gg: AZFdTZfZZvbcmZxAs6LMGB2KI+S7AQqLOXq6glnscXQcDvbWwKqmwzbDJ9BUfOtKa2o
 bDIBzBIKwaY8DpEHip6Na/hmNqZ+J4IMpxqDK6O8CafmUchE2YlTSPVXAwBzhgVLmuBx2INeP6a
 B2GtPwQjPR16oT4mUQaEp+j2mk28Wm/MCT3TlnkR+gJ5AOqD1Qm8qVQinmtTwVDk8oWvQcUJ7T7
 ac1B+zI78XLL2MfWeQnIdJL9rFaa/zZslfUHdbx3XnsxDZzyYqFdObXkZLXBIjMBA+8uNpXPf9/
 DOEpvN+2re3LeRIBfy4min/OKYi8bDa+nZZ8XLnvsJi7W+ZI0Rn5SjrocW89/MTyHYtyU/drYfN
 EqoaY5ugzCxoEnMqvSsoj5l0opjfxdRA5Akh1+NNbNiRH4NBbpP1zdkaXpWEhWo524RjDVFx23G
 nIz0qVoMjzIT6dmUJgbR9akSuzIlt4itlzEOK7ynhS2pDHH7QCNIOn0WLhOCOUV1oRgOw6C5S5X
 iem6yBLAN/rKBs3ZPh2uBt4j6WYHw==
X-Received: by 2002:a05:6830:a198:20b0:862:b556:3713 with SMTP id
 46e09a7af769-866195b253dmr3124377a34.1.1797433393085; Wed, 16 Dec 2026
 07:03:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216145454.1745759-1-lijo.lazar@amd.com>
In-Reply-To: <20261216145454.1745759-1-lijo.lazar@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Wed, 16 Dec 2026 10:03:01 -0500
X-Gm-Features: Aa3M54pgSrRf-I8FeEYsG3mgHf4upMsexprXBov1I294z2JiKzdygZIbDVkyP1U
Message-ID: <CADnq5_NTv5Jh_fTT4xPVWtVtOMKbyfiCnLj2xXfQaA7NfYx1Hg@mail.gmail.com>
Subject: Re: [PATCH] drm/amd/pm: Drop OD_MCLK reporting on aldebaran
To: Lijo Lazar <lijo.lazar@amd.com>
Cc: amd-gfx@lists.freedesktop.org, Hawking.Zhang@amd.com, 
 Alexander.Deucher@amd.com, Asad.Kamal@amd.com, kevinyang.wang@amd.com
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

On Wed, Dec 16, 2026 at 10:01=E2=80=AFAM Lijo Lazar <lijo.lazar@amd.com> wr=
ote:
>
> MCLK cannot be overridden/manually controlled on aldebaran. Stop
> printing it in pp_od_clk_voltage.
>
> Fixes: 8de7948da75c ("drm/amd/pm: Update uclk/sclk limit report format")
> Signed-off-by: Lijo Lazar <lijo.lazar@amd.com>

Acked-by: Alex Deucher <alexander.deucher@amd.com>

> ---
>  drivers/gpu/drm/amd/pm/swsmu/smu13/aldebaran_ppt.c | 7 -------
>  1 file changed, 7 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu13/aldebaran_ppt.c b/drivers=
/gpu/drm/amd/pm/swsmu/smu13/aldebaran_ppt.c
> index 1b1ffe19d002..eb6722fa8a52 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/smu13/aldebaran_ppt.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu13/aldebaran_ppt.c
> @@ -816,13 +816,6 @@ static int aldebaran_emit_clk_levels(struct smu_cont=
ext *smu,
>                                          pstate_table->gfxclk_pstate.curr=
.min,
>                                          pstate_table->gfxclk_pstate.curr=
.max);
>                 return 0;
> -       case SMU_OD_MCLK:
> -               *offset +=3D sysfs_emit_at(buf, *offset, "%s:\n", "OD_MCL=
K");
> -               *offset +=3D sysfs_emit_at(buf, *offset, "0: %uMhz\n1: %u=
Mhz\n",
> -                                        pstate_table->uclk_pstate.curr.m=
in,
> -                                        pstate_table->uclk_pstate.curr.m=
ax);
> -               return 0;
> -
>         case SMU_SCLK:
>                 single_dpm_table =3D &(dpm_context->dpm_tables.gfx_table)=
;
>                 break;
> --
> 2.49.0
>
