Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89293606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 19:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9DR613r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27F8E10E502;
	Tue, 22 Dec 2026 19:53:32 +0000 (UTC)
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com
 [209.85.161.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24A5910E502
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 19:53:26 +0000 (UTC)
Received: by mail-oo1-f51.google.com with SMTP id
 006d021491bc7-71dfe85acf8so92437eaf.2
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 11:53:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797969205; cv=none;
 d=google.com; s=arc-20260327;
 b=RRwhqSwaKLUWoZCbhReAcLvFs7k35ltgaaASXjveHg+sWYdUODpFhh9KzBYg0wzylq
 OTAUDdqaOaSYzQloo+J15/XB9RSiUKmSjsay1FWJUQ20jfADtyFQMczHh6KEVdXjb7jv
 jM6EHkFJ0+wVHz+ahNV9PdTYmrsMjxAWJu6H74l2ZEFuxUkclFekAxCGtptt0QHo0RsP
 ALMLSVEtaFp5XbKatUEu26Zl392HEzxsEuHLb6Ot/WOMaPleg4oyRYl4VufPgb9EzCfR
 Kd2ficvk64qrkDMAN13c+YNHdqzl/PCokphHX5Y1ssl5v/ITAy1IDpaYnr4oFg7nNE/0
 SuHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=9GO5+tZBeftWFu9d5U9GZntgNK8JZe5cBtoMEGZJDMQ=;
 fh=rae4sihJq3E1SPyVYwwMSBsbLH/mdinsCp14Td0kkVE=;
 b=fR/1wqGGNrVA48A/r2tsz8gC1rHkNyEizIU1sjbjq9wmi0DNhHrBRl8hyQ5DkhVsHz
 OlNQTLTRb/Ep7LU5eoPK5DBQFJcUv4T6p8jMqKagUiMR5QYATwOqLxuPg0BZ0qdem+or
 4/Bdmf2L64WivFWYlzcdDjTnTJgv4os/in6jKGpvnN0hUhP+kXJut3aFCyOd0sAckzXl
 5WF2ewRvBA6bUASHX1JvYhlN/KpQQrtTZsu1Wv5h6Fj/ykI+SGg2es9H56Pl6qboc5yj
 fdfXSBQQo+sAs0FtQyG46MUJSEpwxvd2wZz6WXIGyhymU0CnEbtmZ0jltg3NMDTjg+hH
 9mCg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797969205; x=1798574005; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9GO5+tZBeftWFu9d5U9GZntgNK8JZe5cBtoMEGZJDMQ=;
 b=S9DR613rSiIYPoBS2AYUIuA+MYI/w9vj4stPp6J2wzKO7VmXM0tEFoYNPewTgZvyB4
 4ia4jWv+FaKXHP3449X5ljHDsZVGCtcmHaFwHy/2DVpQZ71DDF0V538wESzglv7lhfAT
 t2MIIdt5EOQEM+2SrZK/2EWL8MfKh7I5Y6ymkgzMaYqaTOK9nOv1eoamiasbuIF+IC2i
 FLvLzvwBtSg09UhNLo/AAtfBw0c3jZf3WFxoTAXMx97lh8+XDDch5rCR6U0LkvNb/Mp6
 6O6n50R+0kWaP3qjgwYGv9L/2WNGE5eYABXj1pDSYZGYxiiebkHjey8ej3JeFxivSdYZ
 Z55g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797969205; x=1798574005;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9GO5+tZBeftWFu9d5U9GZntgNK8JZe5cBtoMEGZJDMQ=;
 b=EqIyR89ccazOj/OqMLmdnrG0wtVgKE5VXU7Ew28N80WOnufT+iLFFRk7dLRnFzgFTb
 QLNEuPAZEkBFFNYC/je0cNvPduDqVmckXD0nCuF8TDCzMyjWZ3c1O2vw4byOBWtLRj5g
 gESFTX8Gwp51BXB6StMs+zKgjgWo3y4TBP4gA74v5F1tYTwEDeTJn6La9tu9iVK0cFAr
 N1Fgk4VBq+g+hWsHB8Cj9DN5KGgzQYdxYyBFUxNi/Htq5qJ7Zyl9mh/aVhWN5p/1fqY+
 +jFlmf9CXywBtb0DmGVmUmZDomVIEyoT29kiM8ps8bEjfi5dFgJNOv+u8sdltEGG72JX
 mYkA==
X-Forwarded-Encrypted: i=1;
 AL+hErEJuR/fbxWkbPrUq62NisvZguNYvzcP6sxQBBvr7F/VpiGJxiipaWXg4a2pTKe+lif4mv69wp/J@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGupIvDJbUpq5IhRYTKe15CgdBGGhozTmsGORVZV7MYndtvSGDq
 6sWEBJqD9Eucs1HfMdCnsCJdnS/JDPfPw5EL7nM7N1UUGiHhxfDuaheZ9011M17Se4oxsIQzuP6
 VlJyBIE8HylmGeDoliaU3+aiiPS2QYJk=
X-Gm-Gg: AZFdTZfwqfPvVVaJmRxq6MU1LCC7mneD0bE7bR70YUEEQUc7P3DbEgKemyi8FWGDNwt
 l7KhpdyzfyVvACM2D/7Bv7svH/nsQZIe76fSsoINGzq+qQY9PoWsVIHTQEQaWwu6/Es+S95tqkr
 h+kMzKfugvd0XeR7k/6SkcbZw9CLDsdxFycWmC2IKdWvYybE9HrRYTgqkShrNRjIwcf5ee3e/mh
 eHQjR9Qcd+1U2d3pmrB8inbM9qeHXONtRBBwKmM5z/yXf8XCI6iK6gI9h9rV0wOpxA/9UV98bDT
 T5DHQeujItX5oDi3GtjnfYyb5Im0jQwIJeAps1JUuujDQHGgAv0m2cNxO7v/maL9PF6bUiWpy/r
 ulchXjc0R3ipgaXZjeM8TMfmbbJPvrSjeF/niqSPPddLOcW/i50h/fgJGQZGGO+W5YlwcnRetAO
 6PwrbrBqxVDpJzu3rudPTc+sYMX5kAj56UZTfbn4r/K5xKSHX/5+KWX7bCU2AaNSl7V0TzNh5pm
 GEVGNti
X-Received: by 2002:a05:6820:7617:b0:71e:322:a632 with SMTP id
 006d021491bc7-73ac45c5d67mr3347563eaf.2.1797969205149; Tue, 22 Dec 2026
 11:53:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218162808.817335-1-alexander.deucher@amd.com>
 <1mcGomS2HXM0TsguuHmZKSkGQLi4Vk2NBqcQarrStM3295pZLBCbkionDvXl6DoATltnE4fHO68BNy14ZZT7bcoxtx3qNAzjuwiAweYFC5Y=@proton.me>
In-Reply-To: <1mcGomS2HXM0TsguuHmZKSkGQLi4Vk2NBqcQarrStM3295pZLBCbkionDvXl6DoATltnE4fHO68BNy14ZZT7bcoxtx3qNAzjuwiAweYFC5Y=@proton.me>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Tue, 22 Dec 2026 14:53:14 -0500
X-Gm-Features: Aa3M54q4pFeh0zTHQs7YF93NCqg4ZvXhcgN71K3aIsdeUuDLqjrj-2IY8N24aH4
Message-ID: <CADnq5_Mg_o-Qe6KVXRhTYD9ixtt2gLh+yK7R8NupYxp=Qiii3A@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu/mes12: send MES limit_single_process change on
 the scheduler pipe
To: asmslayer <asmslayer@proton.me>
Cc: Alex Deucher <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org, 
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>,
 Michael Chen <michael.chen@amd.com>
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

On Sun, Dec 20, 2026 at 6:11=E2=80=AFAM asmslayer <asmslayer@proton.me> wro=
te:
>
> Hi Alex,
>
> Thanks for tracking this down and fixing it.
>
> If you send a v2 (sashiko-bot flagged a missing Fixes: tag), could you ad=
d a Reported-by line?
>
> Reported-by: Erenay =C3=96zkan <asmslayer@proton.me>

Will add that when I commit it.  Thanks!

Alex

>
> The original report to security@kernel.org and AMD PSIRT that led to
> this investigation was submitted on 2026-11-29.
>
> Thanks,
> Erenay
>
>
>
>
> Alex Deucher <alexander.deucher@amd.com>, 18 Aral=C4=B1k 2026 Cuma saat 1=
0:28 =C3=96=C3=96 tarihinde =C5=9Funu yazd=C4=B1:
>
> > MESAPI_MISC__CHANGE_CONFIG was submitted on the KIQ pipe. Force it to
> > AMDGPU_MES_SCHED_PIPE, which is the scheduler that enforces
> > limit_single_process.
> >
> > Cc: <asmslayer@proton.me>
> > Cc: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
> > Cc: Michael Chen <michael.chen@amd.com>
> > Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
> > ---
> >  drivers/gpu/drm/amd/amdgpu/mes_v12_0.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c b/drivers/gpu/drm/a=
md/amdgpu/mes_v12_0.c
> > index 311c4e3cf9825..5803b9b782709 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
> > @@ -999,6 +999,8 @@ static int mes_v12_0_misc_op(struct amdgpu_mes *mes=
,
> >                               MESAPI_MISC__CHANGE_CONFIG_OPTION_LIMIT_S=
INGLE_PROCESS;
> >               misc_pkt.change_config.option.bits.limit_single_process =
=3D
> >                               input->change_config.option.limit_single_=
process;
> > +             /* The scheduler pipe is the one that enforces this. */
> > +             pipe =3D AMDGPU_MES_SCHED_PIPE;
> >               break;
> >       case MES_MISC_OP_SETUP_MES_DBGEXT:
> >               /* The log buffer attaches to the pipe that receives this=
 packet. */
> > --
> > 2.56.1
> >
> >
