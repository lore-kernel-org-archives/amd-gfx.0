Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140CD606A332
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 15:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwLcsshx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F8E711316A;
	Thu, 17 Dec 2026 15:00:43 +0000 (UTC)
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com
 [209.85.210.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6EBE610EE9F
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 15:00:37 +0000 (UTC)
Received: by mail-ot1-f48.google.com with SMTP id
 46e09a7af769-8643c9b8a28so129022a34.2
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 07:00:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797519636; cv=none;
 d=google.com; s=arc-20260327;
 b=VtajMup12o2Ut+znKFNnwHEmEpJKUOK7RpkGFJvGLIXR/8GfiQiykYZTtU4RgtlnZ/
 rb1pUswz0frx2DHf1GYB6qix/ooO9oow+ODcFxB661YE6MmUFiT8g3vYesXCLPBL9Vn0
 hCe9jOcPBYpKHct5nD96NsDXQIttU4geRB2gH1+XN1ObX+I4hYdQKxOt7LvhL3XhW11h
 L2yETyV+aqXwjIbwsNkjlnP5i4lmCb8wl4z6/22R+vF96VeuvCE4BwFYZ1jy839N/deK
 kCbTGXGOTzFJnsYfcHPZTTNBoSax6LMPM1KB5qLQ6n6V9t/Gu+APROqHMrUjDImFjOhg
 vrow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=FTAVOuC/PAVDVlLrU0WSyxQvAivF4bPInDy1q33CsZw=;
 fh=YLZ9rxfSS4jyJEbKahGqfJQuVri2U/W6b7l1G9q+QcU=;
 b=RmWE1cLjrjRPJYusCjmhpMp4X03/6a/9TvJM9NM+6dBqIf7APpf9SUqTcaZpZV22gG
 7pIgUJPJZMAgpPxM8/yXoCFwNU2qKc8sCcU6yeLN1zr0msX7MM9RrxhF471yS83PyuzJ
 RFSFpWDlMsyqnr6XAQhPAP5LF3ioHLHZrEMr4FbllE+ey51p0KomJ5ADcDnFBRWNNGuQ
 BKs+naQEFSRpNS6btf+ahAjQLwUX7wiMxS7iWHbwWZedCaz0E1h8d6GnIGGmcO9Ktktx
 bu03LgNqA8zsjHvvbfEGnpjQU9zoppZWJorvevLVfkhevkPuhotYPWLvaHyZxgCf8o9w
 xSYQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797519636; x=1798124436; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FTAVOuC/PAVDVlLrU0WSyxQvAivF4bPInDy1q33CsZw=;
 b=uwLcsshx7PMlFjL7qDR7fhrQZ7+SJ9+MesFqJgSqlKDUMid4pRnXE++eiBZwKsHndf
 Tx3Nnp+Yyi+uGYcCFElwRSo1z8m+ytqsdFYy3vPbFcT8awg8BHOv2rFdsWPGA/pKJxTs
 03SHdSsXVxNiJWmSY7coxldg9dim2fnFfDqxvKsclXaYtwXSoRKA2jIgOoe2iqianXwj
 G71NGPwyqaJPTgDYcr2X9jBiOqeMhJ4IHKzgXZk+fuGEKkhBAg5GfdBWYtEfR1tgsvWm
 XwlyYejFIf2mYRvM2SKzQ/SXZQDhU51nuNRu5cp57kkEjjFUU4Ejb7rZorDqozJ7zn6c
 LnxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797519636; x=1798124436;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FTAVOuC/PAVDVlLrU0WSyxQvAivF4bPInDy1q33CsZw=;
 b=LjVnHINPG9lH1v+yj9eSScj30WyTd9Ok6zqgKwG0yOX/OvLZL6bTjsqOo9+GOOgDab
 KO4kD3DzSltxDg06uHH6v0P6rTPtqRvmQgO9a++aJ4rnxw2+ccLycauprEBEu0lE73g6
 7btagIEJg4IUxed7XZaILfcATp40LVsuMltzGFLQl+4UIRyj4z3v8rUU2KddosGd6Mr3
 Zbq0AD6H1jna+76c2H6Q+FVRtBlvIG6UyTpjJWrqzX03VGhmild9Wi9OgbShibV0nVSh
 OE90wHKfz5dEQcat7TArZDy20wPGO70zPQfvYSxUJFKSk6/rE32mEt8cyYrZ/ilipCZ5
 HGZA==
X-Forwarded-Encrypted: i=1;
 AL+hErHcB9ar2X28xEjjPKaMOHKILyr/qdE29Xv5Qu/3ApTBOkyXdwTp4PXqrgC4TSLIqdjZzg+qbn4S@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFTEAMdHvA3RKxVMljcl1Ybm1TwuzpsJ98cLSnVwPHfen94aAXN
 9DK8vX52eyBrw7bSZ4tATRUXMGjy3B9JFBX92HkiBaMQ4Vd77SLCPlIO24ArUJjZLFdCOxq+YFw
 sjM9AEJl4kbqE3v//9MD+ZOmJNpCU9A0=
X-Gm-Gg: AZFdTZcgsZdrpsDzEhBjdf3AobCUVlqBnUo2cG1UM4I1NXjOB8avSRSb3yPWnnxEzj1
 bDeJ5V5sQljbQnf803PDWI09l4HZNOQMAe54mvGu7evbwCeUEvzyPreVTwNDOC6HJ4b7iM1Oww7
 Ibqsoe/M8Iix7SlABLcE3qCQGJIUo6YqkhcqknIBEydXrgjs1zrTp6C/AR6F0MlXxVJz+nkOB8t
 cf1+np34UQKb5vdWTlVfMu2wGsp1g2druCuTCrqlVfkkjgES3/CEhr5Evxx3JhSSa3wAFLrBocz
 J0d5uK8meHoKvzqasa9OY6d1nEHMdU79r+Z4OPOu3yY9AJgk7kEHZ0GqsmsDFs8E/iRExo1nuKI
 JYSWAPj/ld06YpAnPURfu6TvqJSkXsUssoZFLduRcrTp52cTelGKYRcXzO84ykbSfp0zQvUT5FH
 o/y/db85pL4ppyTRcYLURyektUzv5cNDjOIr2mW+fYuckXcU+sNb7HCL4EnficjP/Wy9he9rEm0
 88wzje6
X-Received: by 2002:a05:6820:c2c4:20b0:71a:ef18:ef3 with SMTP id
 006d021491bc7-725c23ceb59mr1555470eaf.0.1797519634808; Thu, 17 Dec 2026
 07:00:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216212923.29653-1-zakaria.belkadi@inria.fr>
 <b3a9fdbf-4693-447f-b50a-6c67f72dde45@amd.com>
In-Reply-To: <b3a9fdbf-4693-447f-b50a-6c67f72dde45@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 17 Dec 2026 10:00:23 -0500
X-Gm-Features: Aa3M54qwNUWPaQ7__UtCt9zUgq3ADmVwof-qdEzx8u46DxmvylyeL2-9rapvaso
Message-ID: <CADnq5_OwECh+HnkPYU_KETr9tBRyUgh2GApi9Y4oFmT6RdAXGA@mail.gmail.com>
Subject: Re: [PATCH v2] drm/amdgpu: Reject userptr BOs in
 amdgpu_cs_find_mapping()
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Zakaria <zakaria.belkadi@inria.fr>,
 Alex Deucher <alexander.deucher@amd.com>, 
 amd-gfx@lists.freedesktop.org, florence.schadle@ssi.gouv.fr, 
 frederic.tronel@centralesupelec.fr, louis.rilling@irisa.fr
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

Applied.  Thanks!

On Thu, Dec 17, 2026 at 4:56=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 12/16/26 22:29, Zakaria wrote:
> > From: Zakaria Belkadi <zakaria.belkadi@inria.fr>
> >
> > The kernel must not write to a read-only userptr BO: its backing pages
> > were obtained without requesting write access. On the second UVD 7
> > instance (Vega20 only), the decode ring patches the IB in place, and
> > nothing prevents the IB from being such a BO.
> >
> > Userptr BOs are not supported by the UVD, VCE and VCN rings that
> > parse or patch their IBs. Reject them when these paths look up a BO.
> >
> > Suggested-by: Christian K=C3=B6nig <christian.koenig@amd.com>
> > Fixes: 66c28d6df2d8 ("drm/amdgpu: patch the IBs for the second UVD inst=
ance v2")
>
> Please drop that, this problem is much older. It is most likely already a=
round since amdgpu exists.
>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Zakaria Belkadi <zakaria.belkadi@inria.fr>
>
> Reviewed-by: Christian K=C3=B6nig <christian.koenig@amd.com>
>
> Regards,
> Christian.
>
> > ---
> > v2: reject every userptr BO in amdgpu_cs_find_mapping() instead of a
> >     read-only one in the UVD 7 hook (Christian)
> >
> > v1: https://lore.kernel.org/amd-gfx/20261216095042.253728-1-zakaria.bel=
kadi@inria.fr/
> >
> > Compile-tested only on x86_64, as I don't have access to the MI50 at th=
e
> > moment.
> >
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_cs.c
> > index e552ee0..229d521 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> > @@ -1836,6 +1836,9 @@ int amdgpu_cs_find_mapping(struct amdgpu_cs_parse=
r *parser,
> >       *bo =3D mapping->bo_va->base.bo;
> >       *map =3D mapping;
> >
> > +     if (amdgpu_ttm_tt_is_userptr((*bo)->tbo.ttm))
> > +             return -EINVAL;
> > +
> >       /* Double check that the BO is reserved by this CS */
> >       if (dma_resv_locking_ctx((*bo)->tbo.base.resv) !=3D drm_exec_tick=
et(&parser->exec))
> >               return -EINVAL;
>
