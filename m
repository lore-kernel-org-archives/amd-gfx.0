Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBF3606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 14:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bh83+SRS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7FE3510EFFC;
	Thu, 17 Dec 2026 14:42:24 +0000 (UTC)
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com
 [209.85.161.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E6661129EA
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 14:42:18 +0000 (UTC)
Received: by mail-oo1-f54.google.com with SMTP id
 006d021491bc7-71ba0a93dc4so64432eaf.1
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:42:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797518537; cv=none;
 d=google.com; s=arc-20260327;
 b=I67HmFLgQXG4UzfYBwQEc7KoJ0orjwhOi+luoOrqXwBliKmM6gBw52lrmcmhJhYn5x
 nQnuiJqQ21TEMtRIicd+bbRJJfXhkuyZjENvaSs0I7ApiEgfZ9q5gTlm+szM5LWrqrRZ
 P29DVlw4yA1GlJBg+TJQ1M4RhDc1cn0qd6duRMYYaHqsBMdP478SWUl3/1B7zFrTfSCo
 sWHvupwdDbDqB3lNWiZl+bSHH8g7PVZKOSad2DJfhyp28It4jMVgBgDxsinD4PIcVLnA
 ABxBYowXITpi+mZt68sMMVts2w5VI9z1D9iuWqDRfK5mL93B1KW62zbBc4F0X8yKXoEu
 T4QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=v6ip8D4A4jvo8xYXxqeYMTL7i1kTh/7mPucv+hnpQ1M=;
 fh=IPDE6g27mDvKR8FYmge8YDslp1UpA8XgQNMLpqGJTV0=;
 b=gGhPCS+eiSgEi4DKd+h+2SSERSEXeJ4saCkP3wb5EjPPhNtDcHfSjVRkGgxmbKqV57
 5g5FHqToxoUMUvWpswg5Vz+llUlFf5HHsCLValaHM8xqcVRP35QYp/LPtwb5AtgXX/8f
 nNUp7T8SE2cV/tn6a4mHjqfHHiMOeqtaXJ2IyPkZSldjb1gLZ3dYDugqgCLCzTC3WlNv
 qEyaGCIfthk96ywbKl3emOS1zWXh8jkpciwy39CKH7+98HRKERWxtSeO16xGRb2y4Fji
 U2tHjlRoBQuC5Z2fE5v++eeRhsVAy6I7Mmf+AyeKn0RXL9tPbGW9IAoFCovb+inPa1bW
 0YFw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797518537; x=1798123337; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=v6ip8D4A4jvo8xYXxqeYMTL7i1kTh/7mPucv+hnpQ1M=;
 b=Bh83+SRSZz+8zat2bCTWZjP/cUuNPIEyWaKK02NIsdpoKuZdhqGgCnTgFjbsduzG+Q
 63PipaIsALaPlqUwVd14lpvu4yITaHr7darhzwz7MOH+ADl5kR1oExW9jLj1DT93J5lu
 8+ObK3nB5bJjVj5aoyGP+gMY/mC0SkFu0GZsLqN+0WvUomZb0ctVJbskU4vgEjWfORHS
 Huzd1fhhnSoxS+yUZPpaLzWn+CQs0mwBqOHd99DM4d98KbscfmPFCPwtt95+UfvvDH+B
 QfHdOEA/bA43C13tCDl5mAQVI1KnPZ+Tzah3XTYbBhAgTBqRYX8V70gPeAnyF72HxfbU
 F6Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797518537; x=1798123337;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=v6ip8D4A4jvo8xYXxqeYMTL7i1kTh/7mPucv+hnpQ1M=;
 b=IUyZ+8omT5X3/BLh5i6EdcAcUMXixl9mGDYnoE2J0+ccf2pTQXAlBNZEbsBGBbNof1
 AFKSn0V9K/cghJHmyEbtm9fuu6QKlov6VQfG7YxMfCRbnX8uTV8HJtJA+0hsWf32MaFq
 z3CLyIlXnUmpBzBbSLZ1Edf5il9YMb03nZ2C9DWe17BNUZYyvtNG1+ubcDDDbHYNpmod
 1jxH3qjE/opxs7zAZVd6b7A0oxPupSNCWAe+ekzjdDRZ7iBhz0obhmGSK0TGrDa1RgOm
 U/7BpwMpAtUUfZ+WK4or2vN2TT6VxCwKUEm9otvAt8TfxkR3qChE6l2oZI/zfESVuw8l
 aXpQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFACtCbhPIuDaD1VD3o0d4nDo4WU5bWJCuGvBFj/1qGkpmMoI7rxwuxUZ8a4+TbpxU+Hk3UgjTR@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFoKEIbST/DRhklMYLpOMGUP8qBI6w2gY+GbMDrN101ESwtyeSx
 inty5Ri6c+mtpBdtqBzvSVNImnRSIhaxtLIRI29gPB+bipRgSw8xeej5wL5CBkiH/DxljclKTLZ
 FHBLvEJmygqvA92PwVjjnxDF204iX6OE=
X-Gm-Gg: AZFdTZfIqqNwQ4eKJRH+537QvMhLiwIFNsiEz/hyRLC95Sa9gWp9sAvS2MyaTw7Uijh
 y3I9AxfZm+QgX8zk4AsYeB0xL3z5TO+OoLu4HsEBGYjhWs1cJ1J6C4ddO2X+2ylkSLaTlbmwbq4
 gkNm1n4s0CYj0WFNbpLIovBRMrROO5MxKLwa5jP1WdegZuQvyjXEDdJTxkGLgyCxt77W7vaa9K0
 laBI7NefuE/hVxPp5V90Wzz/gDwhVNPRFGfoB+JikyaRba8v1eSCfu2RtgQOCFBTkQS77ibQDSQ
 cSU4kMHA8Slxf58JXToOFuLC1oA2tJabKiT/ov4Gyk31fKiHTu834qHNkeYvVB6pJg2haFRE0vf
 D8IUpTcSoYE/objbEZsiLTfsu+VC/xKQ2Dbqpa8DbodQRj5Z1FOvrCe2UJ/b8hNaLtjd9e0dBeN
 fLsgTfJ7+YKiF16XMcr8WZtYDe6NdgQhxqjXo8f/7MBaE0OSgKMyNlckEhJtvO14OOXDkyJDWAU
 7SEsIw3hgVdxGw/tgGVEObVNZ52sQ==
X-Received: by 2002:a4a:d1e1:0:b0:71a:ed80:f0 with SMTP id
 006d021491bc7-725d51016d6mr1663655eaf.2.1797518537058; 
 Thu, 17 Dec 2026 06:42:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216151801.418652-1-ekffu200098@gmail.com>
 <20261216151801.418652-2-ekffu200098@gmail.com>
 <36cf1f42-9ef0-4e69-9579-0994f257fa3c@amd.com>
In-Reply-To: <36cf1f42-9ef0-4e69-9579-0994f257fa3c@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 17 Dec 2026 09:42:05 -0500
X-Gm-Features: Aa3M54oIUVMwhswe-YP6epfPxfYCXxRo5Lf5wvQH0Ci_mqteKYV4EL3yGRTKLYA
Message-ID: <CADnq5_Muf_obMdFoSKME+jH3f7b23fGTJ2SHm1Qucu-0Wtqnjg@mail.gmail.com>
Subject: Re: [PATCH 1/2] drm/amdgpu: remove unused doorbell_ida
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Sang-Heon Jeon <ekffu200098@gmail.com>,
 Alex Deucher <alexander.deucher@amd.com>, 
 David Airlie <airlied@gmail.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
 Simona Vetter <simona@ffwll.ch>, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied, Thanks!

On Wed, Dec 16, 2026 at 11:41=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 12/16/26 16:17, Sang-Heon Jeon wrote:
> > Since commit 664c3b03f9ca ("drm/amdgpu: cleanup MES process level
> > doorbells") and commit 2105a15a2046 ("drm/amdgpu: use doorbell mgr for =
kfd
> > process doorbells"), doorbell_ida and max_doorbell_slices in struct
> > amdgpu_mes and struct kfd_dev are unused.
> >
> > So remove them.
> >
> > No functional change.
> >
> > Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
>
> Reviewed-by: Christian K=C3=B6nig <christian.koenig@amd.com> for both pat=
ches.
>
> > ---
> >  drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c | 3 ---
> >  drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h | 3 ---
> >  drivers/gpu/drm/amd/amdkfd/kfd_device.c | 2 --
> >  drivers/gpu/drm/amd/amdkfd/kfd_priv.h   | 3 ---
> >  4 files changed, 11 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_mes.c
> > index 9ff3c1dd4842..f9379029d9a1 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
> > @@ -144,7 +144,6 @@ int amdgpu_mes_init(struct amdgpu_device *adev)
> >
> >       adev->mes.adev =3D adev;
> >
> > -     ida_init(&adev->mes.doorbell_ida);
> >       spin_lock_init(&adev->mes.queue_id_lock);
> >       mutex_init(&adev->mes.mutex_hidden);
> >       mutex_init(&adev->mes.dbgext_lock);
> > @@ -302,7 +301,6 @@ int amdgpu_mes_init(struct amdgpu_device *adev)
> >                                     &adev->mes.hung_queue_db_array_gpu_=
addr,
> >                                     &adev->mes.hung_queue_db_array_cpu_=
addr);
> >
> > -     ida_destroy(&adev->mes.doorbell_ida);
> >       mutex_destroy(&adev->mes.mutex_hidden);
> >       return r;
> >  }
> > @@ -338,7 +336,6 @@ void amdgpu_mes_fini(struct amdgpu_device *adev)
> >       if (adev->mes.use_rs64mem)
> >               amdgpu_mes_rs64mem_fini(&adev->mes);
> >
> > -     ida_destroy(&adev->mes.doorbell_ida);
> >       mutex_destroy(&adev->mes.mutex_hidden);
> >       mutex_destroy(&adev->mes.dbgext_lock);
> >       mutex_destroy(&adev->mes.dbgext_drain_lock);
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_mes.h
> > index b29633ede051..d87315f6a153 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
> > @@ -79,8 +79,6 @@ struct amdgpu_mes {
> >
> >       struct mutex                    mutex_hidden;
> >
> > -     struct ida                      doorbell_ida;
> > -
> >       spinlock_t                      queue_id_lock;
> >
> >       uint32_t                        sched_version;
> > @@ -89,7 +87,6 @@ struct amdgpu_mes {
> >       bool                            enable_legacy_queue_map;
> >
> >       uint32_t                        total_max_queue;
> > -     uint32_t                        max_doorbell_slices;
> >
> >       /* GFX11 usermode queue oversubscription notify timer */
> >       atomic_t                        userq_hw_queue_count;
> > diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/=
amd/amdkfd/kfd_device.c
> > index 2200f5c7c38d..b418c2f3c65c 100644
> > --- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
> > +++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
> > @@ -515,7 +515,6 @@ struct kfd_dev *kgd2kfd_probe(struct amdgpu_device =
*adev, bool vf)
> >
> >       mutex_init(&kfd->doorbell_mutex);
> >
> > -     ida_init(&kfd->doorbell_ida);
> >       atomic_set(&kfd->kfd_processes_count, 0);
> >
> >       return kfd;
> > @@ -1008,7 +1007,6 @@ void kgd2kfd_device_fini(struct kfd_dev *kfd)
> >               kfd_cleanup_nodes(kfd, kfd->num_nodes);
> >               /* Cleanup common/shared resources */
> >               kfd_doorbell_fini(kfd);
> > -             ida_destroy(&kfd->doorbell_ida);
> >               kfd_gtt_sa_fini(kfd);
> >               amdgpu_amdkfd_free_kernel_mem(kfd->adev, &kfd->gtt_mem);
> >               mutex_destroy(&kfd->profiler_lock);
> > diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/am=
d/amdkfd/kfd_priv.h
> > index 4950a8b9d162..59a67a35870f 100644
> > --- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> > +++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> > @@ -371,9 +371,6 @@ struct kfd_dev {
> >       /* Compute Profile ref. count */
> >       atomic_t compute_profile;
> >
> > -     struct ida doorbell_ida;
> > -     unsigned int max_doorbell_slices;
> > -
> >       int noretry;
> >
> >       struct kfd_node *nodes[MAX_KFD_NODES];
>
