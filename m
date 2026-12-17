Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6401606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 14:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T+uDWFva
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A2C210EA5C;
	Thu, 17 Dec 2026 14:45:22 +0000 (UTC)
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com
 [209.85.161.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 42D1310ED8A
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 14:45:16 +0000 (UTC)
Received: by mail-oo1-f52.google.com with SMTP id
 006d021491bc7-71dfb31eea0so131014eaf.3
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:45:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797518715; cv=none;
 d=google.com; s=arc-20260327;
 b=fn4pgskUxbY3yZu5ub4ZoTu1KoccoGuAdKNHgqhmcYxuReV1m4x+vlhsET9Y19V7Ai
 jsFBEH+4mKCoNy+iVgSQEPHEbEnguD4nE3JRPb4WFT6lk01YjUUT5DQty0qihXGEfGSd
 eVbnmFQAIxBYfqOS6Nx6dlAHTi/EI092IdiQWndKzZmPCtoa1MrZSOmSdYmYuTDtbhm0
 5ZEKlza4eml6BpI1xQXIzElQPK8N0yq8L7FQbNf3Pggm1+KYymST8ZqDisUBDZ5nEw0B
 IPPfSi/xtPm66sG2QavK2frbtCrVOkxsKOCVjriC+NrVKHUhhvt/pp+K1kK+ls297dBD
 MKhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=F1hWzsIAix1xYqZJ/8WUXPHkNrHA5ySXUHbNYS4zXCg=;
 fh=vzv0GkxdBQ/fs5p4WZbcDd/YVsrfu8vek3K5T7E7vI0=;
 b=cy1CG7ZjwD6kPQVUY7+v9N9rJlLcVwYq7srkMOkGlfVK94XK1U9f7vCzluc4vUNEDv
 QRGjyDwfVf9buhiyuEpuVh19Ie+jyU1s+62mCRH6NQXiu6zIIXW+VqwRNboD3RRCwj+E
 0HTfDTgKHCUt0PmiscNBTYtThuspHf8jf1Kmcb9mV4flhQY11grUOCcKxLO7L/i0U3zO
 E25hGsg1wgVAlgMfzMZQV/huUathNAvyCiY5X+eso/ToEryp7qPCxjJm+nxGsY9C7M8Y
 XQ1NyBYljnrUUnXrCOEhTQ4SmbZqfvfgLQ6Bc/hh7zPMsEouY9O3ZhQFidKMsl7t0VwU
 wkLg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797518715; x=1798123515; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=F1hWzsIAix1xYqZJ/8WUXPHkNrHA5ySXUHbNYS4zXCg=;
 b=T+uDWFvanogiYMTLLQwgNyEAAQZTqUBycjopLXllWRIWc7/ieLOOgUHnm9Y1hr0a+o
 slf/sUO4EYA/Wtz21RuT5KfcDOAl4WgFiJbPQ/DYMB1G9sDBik9hr5yK2zVa7H/sWNUn
 QlcPjxBW2tDRWfYlg8YdSbaZ5o8Li0+7AFay1uXZI9cT6w06LBRx2w1GG1Jq0qFPaIrY
 4SeR70pvwnjryrRWJai1doV7KtVbq9jbtNB83oDx0tbawIwTiBm1xQLBtLP85cp65OE7
 7k4iNvlXeHWKPtq/g7iIRk3BorjHqVNrfIzzR+7GAhGN+BgiF5z7HgbBCxXJNj4YsgTc
 n9JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797518715; x=1798123515;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=F1hWzsIAix1xYqZJ/8WUXPHkNrHA5ySXUHbNYS4zXCg=;
 b=EULhvxoCr8BLfWf1eoX0tEYRkaoXF+74q+OfahRd94xzO0SutVT6kSu+SaBHWDGPbB
 urcxG5JwXslnYp4sDh2770Jea9d3gkgBIU8hxYFBwbRSs7dTuHwnSOtRD1mneyiPTJ91
 x5sjV8Lva0EVUMUgSI3J1VauxkdgSjIQj/Wt9gBiuuqR39CRvhxpoMQ7+Nlo23/Vnb+C
 puMifAcIIBRbG5dnyzHfap6Cfa1tNpzGbLZ7Jg53bOgUPHaD91vZv73vbsBK/q4bJcmw
 xC2vhyfXGp4tIQn69n86IWkE03CVsj+bVDmvZ+mgjPl/05D9/fVLaHVLXeYEAoQS1LP+
 /hzg==
X-Forwarded-Encrypted: i=1;
 AL+hErFkxFRwRz74WA4/C6hG6ZcY8Nt525dJlcYdEOY08p2l0iIinAOwqcdi2y3fp4fx38LAGa/yaDSS@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGat4ePaB0gYo7c4ZRs5GrLjki8GpCXWvzr1TFNPBZiprgOGpmm
 OpNpDgmDPW+3WxrqT4E1kB90hna5IB61UOFmoCAYjVJ+O4Unmu4FpMc8xL0yi0eRBpHyp08eGSG
 sYNDmUny5qLIuApRowBuSqKlOBSKE14E=
X-Gm-Gg: AZFdTZfCNa3ydg7+Rm/Q/jCmEeUHc7arGhNcFX/fvM7vTSClS2gz1GBVR7YR9pWwrO2
 B0MxdmhxnqbH1dH5bm290boNnNZWvnHJpVWvAL2pvbtZpuWcPY9Y0rIlDyYUpvoCv4wnO7VNxl0
 NYL6hnJG82OWwrsr1pxyieXMjNuJHccuODl7DNr1EmQsQGob5CZXRL5h3Lx2W9kYohKGL22YqTc
 wdnWrWWGuDy0AgiF+xA4X5dCOcA6l7uW+RPuRNplpxxvsZKkMlCCs7q+id5NyZNOd5UVRp0R2wz
 DIfb2gJJAC8VV7viUS4mYURoNuwGsDv5rlaWqK2tIirZ6MDBn+eFZ3oay8qLa44aq7lA/YvtukI
 j63Yzg9Si5q/hdGt2dzx1S5sOM7g549OekytQvZoANV5XBNCuBOdd66iosKjONnimmHbDivFagZ
 h0d69x1MkHMbDfCFA8P2qXLmSN0LHn74CVW0bVCDSTdMiivLS7qU/0364oLslMkadv7Q0CR8exW
 3DCjXDZ
X-Received: by 2002:a05:6820:199a:b0:71e:322:a632 with SMTP id
 006d021491bc7-725d50fb490mr2061736eaf.2.1797518715342; Thu, 17 Dec 2026
 06:45:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215102414.1615620-1-christian.koenig@amd.com>
 <20261216231430.75603-1-zakaria.belkadi@inria.fr>
 <a79da1d9-6160-4cb6-943c-aec532723512@amd.com>
In-Reply-To: <a79da1d9-6160-4cb6-943c-aec532723512@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 17 Dec 2026 09:45:02 -0500
X-Gm-Features: Aa3M54pUNbY0EuWI7-Jivjrzfb3xiqYFW4Hh7B_Vr1q1bEE4t85cBQODofrM3LY
Message-ID: <CADnq5_Nmtj2DKiuc+NwB1HCnUY-XwCuUwX_9u4R6=Sz_S-mKbQ@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: Stop using the creator's mm in the userptr
 checks
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Zakaria <zakaria.belkadi@inria.fr>,
 Alex Deucher <alexander.deucher@amd.com>, 
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org, 
 florence.schadle@ssi.gouv.fr, frederic.tronel@centralesupelec.fr, 
 louis.rilling@irisa.fr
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

On Thu, Dec 17, 2026 at 5:21=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 12/17/26 00:14, Zakaria wrote:
> > From: Zakaria Belkadi <zakaria.belkadi@inria.fr>
> >
> > The checks which refuse mmap, export, pinning and a placement change of
> > a userptr BO test for the creator's mm, which is NULL once the creating
> > task's group leader has exited. The BO can then be mapped, and a write
> > through the mapping's access handler lands in user pages which may be
> > read-only.
> >
> > Test whether the BO is a userptr instead.
> >
> > The check in amdgpu_gem_object_open() compares the same mm with the
> > current one, and is skipped as well once the group leader has exited.
> > Compare with the mm the BO is registered for notifier updates instead,
> > which stays valid as long as the BO is registered.
> >
> > Fixes: 0919195f2b0d ("drm/amdgpu: Enable amdgpu_ttm_tt_get_user_pages i=
n worker threads")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Zakaria Belkadi <zakaria.belkadi@inria.fr>
>
> Reviewed-by: Christian K=C3=B6nig <christian.koenig@amd.com>
>
> > ---
> > The mmap and placement checks in amdgpu_gem.c are the ones from
> > Christian's patch [1]. Export and pin are added as Tvrtko suggested.
> >
> > For amdgpu_gem_object_open() the patch does not take the change from
> > [1], which refuses userptr creation from the remaining threads once the
> > group leader has exited. It compares with the notifier's mm instead, as
> > the Sashiko review of [1] suggested. The notifier is registered before
> > the handle is created.
> >
> > Compile-tested only on x86_64, with and without
> > CONFIG_DRM_AMDGPU_USERPTR.
> >
> > [1] https://lore.kernel.org/amd-gfx/20261215102414.1615620-1-christian.=
koenig@amd.com/
> >
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c b/drivers/gpu/=
drm/amd/amdgpu/amdgpu_dma_buf.c
> > index 7b85152d6..3c574c82b 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c
> > @@ -426,7 +426,7 @@ struct dma_buf *amdgpu_gem_prime_export(struct drm_=
gem_object *gobj,
> >       };
> >       int ret;
> >
> > -     if (amdgpu_ttm_tt_get_usermm(bo->tbo.ttm) ||
> > +     if (amdgpu_ttm_tt_is_userptr(bo->tbo.ttm) ||
> >           bo->flags & AMDGPU_GEM_CREATE_VM_ALWAYS_VALID)
> >               return ERR_PTR(-EPERM);
> >
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_gem.c
> > index 665175c35..d0cfb76a8 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> > @@ -239,12 +239,11 @@ static int amdgpu_gem_object_open(struct drm_gem_=
object *obj,
> >       struct amdgpu_fpriv *fpriv =3D file_priv->driver_priv;
> >       struct amdgpu_vm *vm =3D &fpriv->vm;
> >       struct amdgpu_bo_va *bo_va;
> > -     struct mm_struct *mm;
> >       struct drm_exec exec;
> >       int r =3D 0;
> >
> > -     mm =3D amdgpu_ttm_tt_get_usermm(abo->tbo.ttm);
> > -     if (mm && mm !=3D current->mm)
> > +     if (amdgpu_ttm_tt_is_userptr(abo->tbo.ttm) &&
> > +         !amdgpu_hmm_is_current_mm(abo))
> >               return -EPERM;
> >
> >       if (abo->flags & AMDGPU_GEM_CREATE_VM_ALWAYS_VALID &&
> > @@ -389,7 +388,7 @@ static int amdgpu_gem_object_mmap(struct drm_gem_ob=
ject *obj, struct vm_area_str
> >  {
> >       struct amdgpu_bo *bo =3D gem_to_amdgpu_bo(obj);
> >
> > -     if (amdgpu_ttm_tt_get_usermm(bo->tbo.ttm))
> > +     if (amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
> >               return -EPERM;
> >       if (bo->flags & AMDGPU_GEM_CREATE_NO_CPU_ACCESS)
> >               return -EPERM;
> > @@ -667,7 +666,7 @@ int amdgpu_mode_dumb_mmap(struct drm_file *filp,
> >               return -ENOENT;
> >
> >       robj =3D gem_to_amdgpu_bo(gobj);
> > -     if (amdgpu_ttm_tt_get_usermm(robj->tbo.ttm) ||
> > +     if (amdgpu_ttm_tt_is_userptr(robj->tbo.ttm) ||
> >           (robj->flags & AMDGPU_GEM_CREATE_NO_CPU_ACCESS)) {
> >               drm_gem_object_put(gobj);
> >               return -EPERM;
> > @@ -1131,7 +1130,7 @@ int amdgpu_gem_op_ioctl(struct drm_device *dev, v=
oid *data,
> >                       r =3D -EINVAL;
> >                       goto out_exec;
> >               }
> > -             if (amdgpu_ttm_tt_get_usermm(robj->tbo.ttm)) {
> > +             if (amdgpu_ttm_tt_is_userptr(robj->tbo.ttm)) {
> >                       r =3D -EPERM;
> >                       goto out_exec;
> >               }
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_hmm.c
> > index 7badbdf22..f3d495ed5 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
> > @@ -165,6 +165,21 @@ void amdgpu_hmm_unregister(struct amdgpu_bo *bo)
> >       bo->notifier.mm =3D NULL;
> >  }
> >
> > +/**
> > + * amdgpu_hmm_is_current_mm - check which mm a BO is registered for
> > + *
> > + * @bo: amdgpu buffer object
> > + *
> > + * Returns true if the BO is registered for notifier updates of the mm=
 of the
> > + * current task.
> > + */
> > +bool amdgpu_hmm_is_current_mm(struct amdgpu_bo *bo)
> > +{
> > +     struct mm_struct *mm =3D bo->notifier.mm;
> > +
> > +     return mm && mm =3D=3D current->mm;
> > +}
> > +
> >  int amdgpu_hmm_range_get_pages(struct mmu_interval_notifier *notifier,
> >                              uint64_t start, uint64_t npages, bool read=
only,
> >                              void *owner,
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.h b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_hmm.h
> > index 140bc9cd5..a40761438 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.h
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.h
> > @@ -47,6 +47,7 @@ struct amdgpu_hmm_range *amdgpu_hmm_range_alloc(struc=
t amdgpu_bo *bo);
> >  void amdgpu_hmm_range_free(struct amdgpu_hmm_range *range);
> >  int amdgpu_hmm_register(struct amdgpu_bo *bo, unsigned long addr);
> >  void amdgpu_hmm_unregister(struct amdgpu_bo *bo);
> > +bool amdgpu_hmm_is_current_mm(struct amdgpu_bo *bo);
> >  #else
> >  static inline int amdgpu_hmm_register(struct amdgpu_bo *bo, unsigned l=
ong addr)
> >  {
> > @@ -57,6 +58,11 @@ static inline int amdgpu_hmm_register(struct amdgpu_=
bo *bo, unsigned long addr)
> >
> >  static inline void amdgpu_hmm_unregister(struct amdgpu_bo *bo) {}
> >
> > +static inline bool amdgpu_hmm_is_current_mm(struct amdgpu_bo *bo)
> > +{
> > +     return false;
> > +}
> > +
> >  static inline bool amdgpu_hmm_range_valid(struct amdgpu_hmm_range *ran=
ge)
> >  {
> >       return false;
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c b/drivers/gpu/d=
rm/amd/amdgpu/amdgpu_object.c
> > index 6aa895f63..422953099 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
> > @@ -958,7 +958,7 @@ int amdgpu_bo_pin(struct amdgpu_bo *bo, u32 domain)
> >       struct ttm_operation_ctx ctx =3D { false, false };
> >       int r, i;
> >
> > -     if (amdgpu_ttm_tt_get_usermm(bo->tbo.ttm))
> > +     if (amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
> >               return -EPERM;
> >
> >       /* Check domain to be pinned to against preferred domains */
>
