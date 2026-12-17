Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD20606A331
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 16:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XkqpGX11
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F11351131EE;
	Thu, 17 Dec 2026 16:02:13 +0000 (UTC)
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com
 [209.85.161.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F4A61131FB
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 16:02:07 +0000 (UTC)
Received: by mail-oo1-f41.google.com with SMTP id
 006d021491bc7-71dfb31eea0so139008eaf.3
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 08:02:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797523326; cv=none;
 d=google.com; s=arc-20260327;
 b=OgmMuFIlekeSPJIwejTH80+OxDBDvHNKRorSiCgeJf7tu52aQ8q9wDS2KNAyol3mMz
 Gh5P5txM2TBxZC5HFsheR434in1GRzusVo4Sc4C8rqP2s3lAzkAvpRERC1NDyoPjXC1J
 akNv3EoffFBWJilVT95c0j/n36rolm+hNVvxwqXOBubvL1MAsX3SpKTLyQLiaUYqQA/x
 c7KbUOvk0aDrziYE+wiCpGoNoMGIl+9v4bc19/M7a0sPvSEQiRTwgvLM8/+QGV3wu4uC
 7i0l0rvQCOf22Z2/xbuTyhYyX3VwRZBc8WEGBDbAnNxLjXgvGtaEhGeOSkjZAbFrtqXQ
 l0Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=H4yMYbKAX1zFX+/h7siYEujm2MZ8xI3l5Jj09G3ncpY=;
 fh=aYFHXyhdqQQFeMkRzQ+iQQm+CLHkqaIyiFYSDk7IOrw=;
 b=Hx5IovKl2lBsogxdSSLzNiDqtOwQB1joivMCQL2Tig5Y1nLXfy3hU1XDnKeJDdBqOQ
 SIChuEFH5lScwASlkVAKwd/NuxESShsMBo0Z5lbCMsvtW+b7ToBxadn4g4UtjR+hY7Ee
 Kfccmrs9pvvJEH9AWqvrQgQlulf4WE9WB8maq0ReyQMZsaJcRngWdHKhifhB6UBsEJYm
 kpMS9Ci4IDSt8y4qrYCpIS85am5UUq7h7qiK8TNQowJvcexew42mL5MtbicQ0B/0Pzam
 bM78oEqn6uiBLLUnoesiNaY4XdK+nVA4xHs7xIo+mxTYs+/8KtvGW2LNurw1muFyxV+c
 5x1g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797523326; x=1798128126; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=H4yMYbKAX1zFX+/h7siYEujm2MZ8xI3l5Jj09G3ncpY=;
 b=XkqpGX11+gZGBgChexuKleZni57oVeJL78dyzo88yqL1qaRIGRhyZn2TW5t4lV7KkJ
 HFJ4oUEsOC3E5wAeElxcikn/4rhFct01YF1oLgyMTwEUYdwCa7GGdjS8ivTnRMvT+JFs
 JKONg5oMrer+C5GeUUFBmMo51kyO7XhqGn1BteLK6lbJorL+skWnU5wwKYgHG8ZqN8iM
 P9qNRogKr1Ul0b46Rpb+KCvzZo3u6QteQbMpy89oLFWir1ni3yg3qOgmPYDBN5dOjbDJ
 Hu+jp1ai67OfHLphHmIdjYwdAmrXXudxlFuVqAj4SadGXWvaoJpe2gDTtnlqI5NrUDpR
 VsXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797523326; x=1798128126;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=H4yMYbKAX1zFX+/h7siYEujm2MZ8xI3l5Jj09G3ncpY=;
 b=g9idSq3ccjQecIC91FDfPWDy4W2gkJS8jNWnzJmAjf3krt0p6Ds/D/5TFLE0oXsVms
 YM4d1e7pm7yhOO569AWgatnFp+0k/bFJV4+jClWZhuzkYE8K9b4ra80vj/52DWG4L6DQ
 /qgN1UlTnh9FN1F038FVAQWhU59Vqzf0MIwslkF9I+C9yBkpowmpSmydtftB4hECtVPb
 jjY9xJGAZy0DvjjxTVMMBYZQJASC/ti6pvLluvaiQnnI/xgq52szdYUZ3t4pAbmekfD5
 zXSkmZVXSf2JWjcaFBdVkAXrOf3zYjNw8p/5+zY3mQKEiRZhb6mh74ETWQIoVOCzZoIv
 sE7g==
X-Forwarded-Encrypted: i=1;
 AL+hErHClAJ/VXLaRfLtyqZSl4vPVrYZ7GSHW7XtomVaeiaztaI9c4iJPTssrMKJvhxgfRh09JUU6fze@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE9Vq23QawuOE1Th00A6Xe7oMAmMPPHXdy40m+2RRrc9QYG8K5a
 djzINkR8H6dT0RSrPp0ldpeYKQLg9NVMEQOoz8TcUNVuxYy4sJo6LrmyLCMxFuLyYUQ8K81inba
 lQoGjv3dvWPlJ8QGo4vNeWW0J//ZkmeU=
X-Gm-Gg: AZFdTZcUN7zX1deOEH3mheI70343Zu/h2qMql0haiNfEY2LN/PTuKp8TiAkvcq0Ei7y
 c7J4V87I0jKb76QmZ13CuQwbmUg0Wk6Obr6ubBJms1rxbMmu5x1Z99v6rHYKBgOPRX0k7d3eagh
 G3wNYAmYiYfZJI6cgGz4qHcYqeEo6zG3uxypVlqStxc8/5MI9aQi80IFAmTj+rM4UB3W3aQ9tuX
 pP25OiTFaA8oVbDDD3osdXAnxZ0uI8grG9LkyJ6mUmtPw1vZf8bWV0GAKRAkPhHukhdGdnprgA+
 5C6ejrUawXRbGz+8itNoxZPPaX2fik6wVHHXEtKoMn3noiRnOW6CUdR4FQ/lFZabd8Vw2CDIrdi
 3NW3faHeNV3woz3UVPfHyyn5gHBqgJMdVqE5UQQ/z05+KQloa+3gZWuiQ4O7fTmAkc+2C3H/ech
 k+c/+h7qnMFQ6VZpYH/pk/llCIfWplP61wcdaWTNV29kTYg3A8sC2D1ShvJ7UXX1YlGWY9fqZ1O
 Rh1c9zy
X-Received: by 2002:a05:6820:c2cd:20b0:6d9:f62c:2698 with SMTP id
 006d021491bc7-725d4bc0d27mr1691326eaf.1.1797523326525; Thu, 17 Dec 2026
 08:02:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217152935.901203-1-wirsbf@gmail.com>
 <be5bdac2-93c8-4e79-b54b-251928361ad4@amd.com>
In-Reply-To: <be5bdac2-93c8-4e79-b54b-251928361ad4@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 17 Dec 2026 11:01:55 -0500
X-Gm-Features: Aa3M54qL5gSPB7P8MHhV7VLVFRAojguzjEbo97CYE-IxUslspqaiLI-DisO6mQ0
Message-ID: <CADnq5_MD5D=eeNymKu=OmEPMVjJ4BRSqvgM967gw_4s0pWnYJg@mail.gmail.com>
Subject: Re: [PATCH v2] drm/amdgpu: fix list walk race in
 amdgpu_vm_lock_individual()
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Li Sheng <wirsbf@gmail.com>, Alex Deucher <alexander.deucher@amd.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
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

On Thu, Dec 17, 2026 at 10:56=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 12/17/26 16:29, Li Sheng wrote:
> > While vm->individual_lock is dropped to lock a BO, the BO can be moved
> > from the individual idle list to the needs_update list. Advancing prev
> > unconditionally then skips the next BO and leaves prev pointing to a BO
> > which is not locked.
> >
> > Only advance prev if the BO is still the next entry on the list.
> >
> > Fixes: 4cdbba5a16aa ("drm/amdgpu: restructure VM state machine v4")
> > Signed-off-by: Li Sheng <wirsbf@gmail.com>
>
> Reviewed-by: Christian K=C3=B6nig <christian.koenig@amd.com>
>
> > ---
> > v2: keep the prev cursor and only advance it if the BO is still on the
> >     idle list (Christian)
> >
> >  drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 3 ++-
> >  1 file changed, 2 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_vm.c
> > index a99c2ef14..0a2c6aa47 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> > @@ -500,7 +500,8 @@ int amdgpu_vm_lock_individual(struct amdgpu_vm *vm,=
 struct drm_exec *exec,
> >
> >                       spin_lock(&vm->individual_lock);
> >               }
> > -             prev =3D prev->next;
> > +             if (prev->next =3D=3D &bo_va->base.vm_status)
> > +                     prev =3D prev->next;
> >       }
> >       spin_unlock(&vm->individual_lock);
> >
>
