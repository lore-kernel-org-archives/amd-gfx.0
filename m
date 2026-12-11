Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF418606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 21:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GcDWp+8q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7FCEA10EF0A;
	Fri, 11 Dec 2026 21:31:44 +0000 (UTC)
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com
 [209.85.210.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA29510EF14
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 21:31:37 +0000 (UTC)
Received: by mail-ot1-f46.google.com with SMTP id
 46e09a7af769-86346e86670so236246a34.3
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 13:31:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797024697; cv=none;
 d=google.com; s=arc-20260327;
 b=PlIeWt5I+Z5ZECMiKCJPn7K0cYXLQSM5mHODxoJYplMu/hmGZU7YdOI9pnkJ2MOnnD
 PYtFg5gWKOD2aYHGkxSwYunfTPaLuUfsPUkvcSWHhaa+Ie73eqX+fiZKGCUSGP+bTJRC
 ybz1ElAClhHdu3R1xtpk26f77GRfDN1biCzXUexr9iQ1JMw7353b41BfIg2Rmfw9ucby
 TRVWVDU/NZCHTrXZdxgzVUU1Uckkk6+bMwu4lpSd/OCkBYZiTTAoSvs4JVkQA9HI6hyJ
 SBFZ/Qs8bHNm0IFqTrRBhIsmsC8B77sGZF2UA1SrG+SMV6lvbR1cmTzeab1PqGTu9cm7
 Pilg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=6/Tr0OqKisqU9yfJZz2axe8SIFvWQW8jF4avW7BZYyg=;
 fh=8FwUKQprkAWbZO2vuZ9NN+AR9LoDms5gMieI0HbpBwg=;
 b=Ajpds2eXGzRBO8vIVkAAEInC30w+xaocrX1qoM8hcivzkGCmko6fPk10uJ2TDIOrs6
 ihSKTWW4cb8Jt7o/rdBOWxVperPXQjURTt+QTliKlbPfzg8fPiChJv6dRyT1GJ2B6QAf
 TdL7n46mnHimRcgY0Ng5y9xhMISJ486d+KhLOZ0GY5vWUoJFfvpge6hUa2t+TH0n+qM9
 Dhs4jD9J8rEh4unNns3iOQqeWk0MPGocHkeSzZLLuM4Nx4hJwWaU4CBlCqRvxLHvJpxG
 bKAI+aP4fAQ22UU0Uo56BlXUEWtE0TayxP7ccVYGMLVEIZH3QiaIMhmmjK3wpWvrbbIZ
 mZ/Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797024697; x=1797629497; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6/Tr0OqKisqU9yfJZz2axe8SIFvWQW8jF4avW7BZYyg=;
 b=GcDWp+8qEfQ7q+Cdoi4Pm4fQ/1cwsZl0BpjJbh+5BhWFT+qpQanoeFiohTe6QPnHvi
 eDkjUgeUmMBDzAgKViQzeh1nZACQb9EjGSr0t1ds+jjlD9L6+EWqZ+lc8e/qoPbh2/vX
 ljmo75nMpfiBRK/4g8KoGwXtIHTtMj88+o0eiKBDi2ggJ1stJIzpNcktjyDwM5IzbtGO
 7DJHKPh/WYsXi823Kb75eqyu7jXztDJt+yo0ZDUtfZYYOrcoDgrww4lxNh0GGaRs0XFQ
 7pGcov4dIM374R/AE3+L41jHlEZEaQ6ZMcfisq83bHhcCQYCYq1BGrS2BNy03/GIc09m
 oqfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797024697; x=1797629497;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6/Tr0OqKisqU9yfJZz2axe8SIFvWQW8jF4avW7BZYyg=;
 b=G4sMEBqasNOY+Kj/4GrMCJLIyY6NBjEUR8KZNA1sz0nA1UVgW8SNXzSugT8kj0kMqh
 Whrnj6kQa8SeBWLuLOBWEWAqTxJ31x9ajyM49/GLfTPf1SdkSfnFzQ70ZeSOn4jAnOcn
 JGIXmsNvyhuxUfo7yXQQQCwPxFBDmZNzzacyEYmxxXlCqecbc/nNvbTCvWC+gi0eNzwA
 MxCao8/c5mN1U6nRAfZmlFZC7KwcVdVP7aVjsYvixNVIAQtLpxAQJeTXT688OBZ9tkHm
 G8Vgl03Bk9PFkfw85mtG0OaiLHzPwvB8FrKE40ASqWkY9NS0OcjFkwljtkl7E4GjGGGG
 m/yA==
X-Gm-Message-State: APuU4Z9xn+q89+I/Wtwyt69WqHXvG1SKpu45K/NHuKR6IY+Y6Fkp6ES1
 alXQBLiAT3nyIUmMXm/k/scEjipNBRf9McfaDMpf58UqsjGrgcP1ZhHx0ZBiieI2TKMDK0ktEes
 YSnarWArRbeZ35/mBICHvfcVJwYz6BBc=
X-Gm-Gg: AZFdTZd35xmR9KpxipftAKWCqmt10AcW41m9D10ggl4e2oaKwW4NhR2u2NcNsLGW019
 xw0slqyfQBIdMYn/phDNuEGXXY9eapB7ub3laTZGLDRaQtevl0U7zH2lC4VSAQF9DbtP7YIWWE2
 +9fVv10WktyLwPfWEktPSpfIqxI50txs3Va7vesm02ium0sYyZdMWWKR7FnaQgmf4ueCsuSzRPZ
 5po+icJ7HuQpEjR7Tj7tb7HoRKd4hPYIzE9GBIuCs1AwM+NvBHhAvXkF7kOumydB3wOtGeZTM17
 N3vIE3VvNhK/S2UQ+14UpCKhDoeROiitg9Cq3xMn0D9Zo7sD5zc6HrMc2J0xsHa875WVWed8t0z
 ZTX/Zy/4RGlg0l0diGjF2Jw8KXuRUk6Huw2d+K1z6FYuaCDz7w5OaSUB5R/S5fXhuP3Wsg2HGaB
 p10PbDShpGAEaY8QF10Ug7UafeSNeu95wHMTU8DSxn95HNpvXWR2ojlthA3bw=
X-Received: by 2002:a4a:d667:0:b0:71a:ef18:ef3 with SMTP id
 006d021491bc7-71c5b1142ecmr525128eaf.0.1797024696969; Fri, 11 Dec 2026
 13:31:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209171337.57970-1-tvrtko.ursulin@igalia.com>
 <20261209171337.57970-2-tvrtko.ursulin@igalia.com>
In-Reply-To: <20261209171337.57970-2-tvrtko.ursulin@igalia.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Fri, 11 Dec 2026 16:31:24 -0500
X-Gm-Features: Aa3M54rPbrwlqhG5N3707cm2e8Z-wRPUpWoQLvXUnMYC8Np_UmZsGYHQKVe2EF8
Message-ID: <CADnq5_M9OJjiircbK7zrAi67dpNkdKgMb+S7CKMDAm+B+T3xGA@mail.gmail.com>
Subject: Re: [PATCH v6 1/7] drm/amdgpu: Check correct field in
 amdgpu_ttm_tt_is_userptr()
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: amd-gfx@lists.freedesktop.org, kernel-dev@igalia.com, 
 David Francis <David.Francis@amd.com>, 
 Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied patches 1 and 2.

Thanks!

Alex

On Wed, Dec 9, 2026 at 12:21=E2=80=AFPM Tvrtko Ursulin
<tvrtko.ursulin@igalia.com> wrote:
>
> Presence of a task is a better indicator whether something is a userptr
> than the address of an userspace VMA.
>
> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Suggested-by: Christian K=C3=B6nig <christian.koenig@amd.com>
> Reviewed-by: Christian K=C3=B6nig <christian.koenig@amd.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_ttm.c
> index aafc120cf4f0..4061e9c4688c 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> @@ -1418,7 +1418,7 @@ bool amdgpu_ttm_tt_is_userptr(struct ttm_tt *ttm)
>  {
>         struct amdgpu_ttm_tt *gtt =3D ttm_to_amdgpu_ttm_tt(ttm);
>
> -       if (gtt =3D=3D NULL || !gtt->userptr)
> +       if (gtt =3D=3D NULL || !gtt->usertask)
>                 return false;
>
>         return true;
> --
> 2.56.0
>
