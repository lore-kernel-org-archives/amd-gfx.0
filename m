Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03FBA606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 16:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wy44L553
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 91D1010E752;
	Fri, 18 Dec 2026 16:17:44 +0000 (UTC)
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com
 [209.85.210.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D234710F220
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 16:17:38 +0000 (UTC)
Received: by mail-ot1-f51.google.com with SMTP id
 46e09a7af769-8661aa3ff7dso310888a34.2
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 08:17:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797610658; cv=none;
 d=google.com; s=arc-20260327;
 b=OqzXd/MNphKYio77lFWdEOcB3Tcp5we+dKFXcNjDd+cqOqj/UgschXvG8hqs5a2uNO
 PAJWuWLB7LaDDXMbUc12oGAw/RBowBSeRNUZjAfkvor4nsGL0c3NKztMq0ZmD50OZUan
 SIxiihxOdxTNht09+uH0180BF6pr6ucOACHF3CmTjcuy2Ut/bLi5man0bbdQbxVCn9bn
 nYEFvE9kWjJ4U8Ozp1/NMPmUtyuBMLDHskPC3DHdEsK2kZUeXXzK5DwSMnCiZVbCztRd
 Ov8U3oYfIgrv9146T21admjadpkaHNzvzifEy8wJWZcVMJwQHWQM8WSFf915WmxJXNFL
 KQMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=XP+3z9KTKNyyIoh/u3s19G4o8tkvhI6+cuQsUlKlBIY=;
 fh=UGhhb317E3B+LO/EyS539SKlVDfkdPtxRUPoyG8/S7k=;
 b=Hd8UzD2B/nRvP+hl427V15Rvzfz3AXYV3uCwwEukargyeAK3irK8s98uHVPI9uTwMm
 j0fao1+n9H+jfGqQFi+HSlYzdYSCEhFS//aMYHsVRuqPZ1fOpVPbvgHL4twQiWPhP4sc
 muyHodQgFDupebLZz9gLmps3Gq2zllNiwyU3QuM2wae6Q5jBsV+7h5l5J4sLFINOXcFr
 4hQYDXMEB36t4JwFh8eAFVPeRBeE+nJGRzNahQ7VXidhukgUKWHuhOzyajId20F79Fyy
 MT+USfJBGQgbeflqI4NlqPdvfxg67fyR8TbQV1IkxhOtqsCFP24ucD//Jua7kQdY2Wpw
 fDqQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797610658; x=1798215458; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XP+3z9KTKNyyIoh/u3s19G4o8tkvhI6+cuQsUlKlBIY=;
 b=wy44L55385NiPHyIG8DwMHjuyBVtAU99SDlwL78ocy/XDe4wTFFucDAQTNmaw0X+b9
 SuLRUeR8HUbifqMNkCwFJqC6TPfusgPPe8clwdrLxswnI9OKVHncAv20UJx6GL4rs+t3
 U/DZaJtjx/31fxZLgr2gXJx3JWUTBS+KDBGeBVws/KQ1vyDzEIn7OgmTcORa6EIo0tML
 dXvx0BuC4V2v5YnlGC1qGj5guNoV9eXZlqVPHfQ8zIEuO5RBrIHmv5zHzKBqh41cRQ5J
 ALMZb400OKAdlbAPwFiFAPSYudLqqeqnEYt8UQ5ulDzE6VU0vPFCNzHYeYBEl/k4qO/N
 YOgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610658; x=1798215458;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XP+3z9KTKNyyIoh/u3s19G4o8tkvhI6+cuQsUlKlBIY=;
 b=wBVx0q92Nv9ohCx8J3FLgoAD6E6OlOVp1mIRuk//bYvp4+APTk6tXZb8dXX8KHamht
 ix59Nm5dCzSG0AzfFhPYaJNwLTboXm0PmFjY+yerQhnIu8ZvunXzO/o/7YLaHSKZenni
 Y6Xe+2Itv0Xicf37yGowHcioAG1lii9q4PfJFoB8hvvgZGOC/y1ZmZFAMacYmr6Wv0zR
 8PvkhrHnwDvQ6T6UAlnEko+6rvryHvleIyKlZzRvuvowLP1c5ieoBLtpOZ4BKRpSf5T5
 TZ56caXR2l7Wy0F2d8RKdYG4Ie8vO2Jru1duxQK2mEAxM5v1imMLfkFo/lJxnroOGtib
 Hx+g==
X-Forwarded-Encrypted: i=1;
 AL+hErF3EUbRngxLIRxOnhXrv4FQ5yKCaBjL8xZFhBkXPvdgsdF0wqYI1tr/lo3+yVCY67nVxxFxd1PL@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGsbUOsgJsGS802fKsnERaVyexPFk9AQ454ijAAn8e1g3pt7kns
 m+xQCSwszedhbKh75l8OAdaQpFkrXDmQ/H7J556cRFUlIDFtHReWWpzNr6I9iVbJbAb7YC3CBS3
 r+57ugZ9s3QBwLNDEl7nZUJ+1g1GkNAZYXA==
X-Gm-Gg: AZFdTZcvQ7uyfeynM2kJPLqYIVPyVQhVDuGzopnM4r5PKGOUpXXZSl/eOBpJylXUU/v
 9EDqrp7lqqqe5OFjP9Th5VuwREe8lKa8wzdDL+t15e+ulWrUuj0ZWe/YRYRLlvI2rruP2o3rYGI
 y3+VV8erOTqVx9o7Dj1hS8FcY4mhTVhhPsSJrbgDc6EnsJLn4cCUgyLwYcIyRn9PGZygpAaYZdf
 B3aA7Kfpq2H74xokIon5WtZ3d28Fq4YJ36ITbjnOgy4HdSNm7wHWAPLELUFFs6sLOuzosOqTOB6
 323tKPtQi6u/eLkCyunqM2IgKfrVAgZZ7+cl+nkmGqrKEr8p0mbNlk8X4yXRi9rsgOIsq4GzIb9
 GOjutiovXH7p4RTsHD9Y61i8/oVCxt1aU0D0j47C9wfb5/rBM9Mo5kQ7s11OVHvsMYxAm02BPLL
 r14x051CITSM0XYaHaIQXAeYifJAnd9J2xNdvvUtis8SErUm3WpwH5VtqUn582KviMQT0jg8sCP
 Pvs2FN1
X-Received: by 2002:a05:6830:a20c:20b0:85d:4f96:48b3 with SMTP id
 46e09a7af769-8663033ff32mr5117849a34.1.1797610657867; Fri, 18 Dec 2026
 08:17:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218142442.53824-1-tvrtko.ursulin@igalia.com>
 <20261218142442.53824-2-tvrtko.ursulin@igalia.com>
 <4f2ad5a9-51d2-4839-95ec-d29a4c493ce1@amd.com>
In-Reply-To: <4f2ad5a9-51d2-4839-95ec-d29a4c493ce1@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Fri, 18 Dec 2026 11:17:25 -0500
X-Gm-Features: Aa3M54qVr4wHKkXdgsXr43n6HqbJar1yb8KcmEVFd4FgKr-O-J_YwLv8-vl18AU
Message-ID: <CADnq5_Mwr9_BgoDB0EdnM_tZ8XNRd+-oGig=F4zCQWTfTVDVpw@mail.gmail.com>
Subject: Re: [PATCH 1/3] drm/amdgpu: Remove unused
 AMDGPU_AMDKFD_CREATE_USERPTR_BO
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org, 
 kernel-dev@igalia.com, Felix Kuehling <felix.kuehling@amd.com>, 
 Alex Deucher <alexander.deucher@amd.com>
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

On Fri, Dec 18, 2026 at 10:21=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 12/18/26 15:24, Tvrtko Ursulin wrote:
> > AMDGPU_AMDKFD_CREATE_USERPTR_BO is not used any more so lets remove it.
> >
> > Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> > Cc: Christian K=C3=B6nig <christian.koenig@amd.com>
> > Cc: Felix Kuehling <felix.kuehling@amd.com>
> > Cc: Alex Deucher <alexander.deucher@amd.com>
>
> Reviewed-by: Christian K=C3=B6nig <christian.koenig@amd.com>
>
> > ---
> >  drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c | 3 ---
> >  drivers/gpu/drm/amd/amdgpu/amdgpu_object.h       | 3 ---
> >  2 files changed, 6 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers=
/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> > index 105feec705f5..5555b44f8c20 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> > @@ -1890,9 +1890,6 @@ int amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu(
> >       }
> >       bo->kfd_bo =3D *mem;
> >       (*mem)->bo =3D bo;
> > -     if (user_addr)
> > -             bo->flags |=3D AMDGPU_AMDKFD_CREATE_USERPTR_BO;
> > -
> >       (*mem)->va =3D va;
> >       (*mem)->domain =3D domain;
> >       (*mem)->mapped_to_gpu_memory =3D 0;
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.h b/drivers/gpu/d=
rm/amd/amdgpu/amdgpu_object.h
> > index 33a1bfce79e1..94c9d1f0f089 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.h
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.h
> > @@ -39,9 +39,6 @@
> >  #define AMDGPU_BO_INVALID_OFFSET     LONG_MAX
> >  #define AMDGPU_BO_MAX_PLACEMENTS     3
> >
> > -/* BO flag to indicate a KFD userptr BO */
> > -#define AMDGPU_AMDKFD_CREATE_USERPTR_BO      (1ULL << 63)
> > -
> >  #define to_amdgpu_bo_user(abo) container_of((abo), struct amdgpu_bo_us=
er, bo)
> >  #define to_amdgpu_bo_vm(abo) container_of((abo), struct amdgpu_bo_vm, =
bo)
> >
>
