Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01984606A320
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 13:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FcHSm395
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 88B1B10E28A;
	Wed, 16 Dec 2026 13:58:47 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9196710E28A
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 13:58:41 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bc1ec9e134so11847135e9.3
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 05:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797429520; x=1798034320; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=XX+TpRIzgMp88XF5d+48ABETrFwBLUswCjkGi3ZP+Bk=;
 b=FcHSm395njZQuz9Kk9CCn/rfmcuWN62B3yuXruAYSba8xZf3T4otmvY7nD1jaMdp91
 lm8Kb7sQ110vqQBXRCMvI66EZwK/9Jm/HlMeBUJeN8BCqQPQ6fmpkb3UFz7UBx+6HYk+
 oSMpf0m+/Ob2mV7+ZLHVPldqGrzVXfMOvA0R6AYoAp8Y4Lhyf/FNCfvZnbc6GzdZtr2V
 /LQXe/6lUxV6i+n0x83/U2W5GqGrk42oB9EGrvuU9reSaoE67b4mrBjGiOQKWuHUnwmr
 5gRAh+D9137gF6RN6/2Y1KSaDwERmvWzROk8UuPTggVSZixbyvz8o/3lN0raWzcrCTgB
 ws7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797429520; x=1798034320;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XX+TpRIzgMp88XF5d+48ABETrFwBLUswCjkGi3ZP+Bk=;
 b=KgzpbFDQvaR+kAYqHtoOZauJqhWDz1szhLS+tn4ARY4AI1A/eG6SRX7uyu+sok5nUa
 /TaCcYTQ36CTxP3Er6rt8eJsg/KwBYNmXskACdN/+yBhvyrla3iOBiA9usQTANgt1XeT
 rocEjaBghtWfpYzyN4jtTJY5hf/IumUM34RlFBctTBdFP6gp5dyDbhy1/anPD+UfRP/Q
 nsLVCdv4jebMFhPzBdWaGgeo28MJYT15nEivMGLw0un3nMC11P8vLrJ55MmqB00O5+ox
 AWWNpjnGvQhF+Q3eejMc7E21Xf9QBS0VmaoOjVH9x8sniP6vKoO/tra64pJfNWgj+arq
 EO9A==
X-Forwarded-Encrypted: i=1;
 AL+hErHDim/2yTTYpGD3fvNVb3Fza7wCtUWYjZKZzJ6Enq9+3l57vOLk35fBKCxWd5lI+U59tcVpckkO@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFLSkLXhco5G7qwpKAyw5yB/nyX3wcHymSZODJlhLmVz2u9zOAN
 Cps44E4PxkgyrP9SAgIDJ7t9EFwbCvMmluyBcJhQbLf/AzaNLYTGAHZ+CpIsjwwn
X-Gm-Gg: AZFdTZcjljPr5F7/5QdnGJolgTX8x6jZZ1VaDsTskP3GSgAmDjitCZtBuJ5en7Yh/bO
 zHouw/DlgFej/LCtNpykFDTBqFdOIa14D5Cxk+CqEBqODZZxMtXNshqusFuQhIvY6hgcvxkB0xR
 DETZ6a6SC7QPcaWtdUvEHo6WAHCMscVpT2Yzo5DHXo7VujrSC9sRW/08fxRty3qVcXG4nHQ0iqt
 I337ZIoWnu7oqnn5j5o7fh5fRornmWrJcWl9q576wl7gShCd2MZ5goORKoKnOLsgZ85gbZqp6WM
 l/YtMmFGMAzf56CR9y2SzguK6ospYI7tt2sbh7i5ef6ck672428I6Qa7WLzsPohjVof4AyuIxRf
 zntu5QiFxRKfMwBqQBRozgG2yABpDEo7bwSWKzEcqr5zlZqyiFysL6hy0mOEL9EavlG+aB86E3t
 /4YI0CHsQMnme289pbp5vqWft4QMscU+cpeligitoK9NeyS1OVa5wAOPoMRpfQj3zI2szMg50Ux
 XSbHjOireEZc7FxNwzgA1hgUjNz1T4SpfJ/BFNsn24uJeQCsiikdp/FUsLDDeZGl0cCg0rXJaLa
 +5A9oy6xOTYk0AJGywmExDdNK/mdqv1vmDFh3+oOS8NWgJL4CWbceHguclAqZYlyf8No5IJUxFk
 pZKEL0OWWfF0uSw0qRv7LnYVPqg==
X-Received: by 2002:a05:600c:3f08:b0:4bc:67b9:d1ed with SMTP id
 5b1f17b1804b1-4bd936d7fb8mr48601895e9.35.1797429519788; 
 Wed, 16 Dec 2026 05:58:39 -0800 (PST)
Received: from [192.168.1.74] (115.red-2-136-224.staticip.rima-tde.net.
 [2.136.224.115]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd9287041fsm54274465e9.1.2026.12.16.05.58.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 05:58:39 -0800 (PST)
Message-ID: <9b10d9b42c14218f340c15f83b3989473ff69313.camel@gmail.com>
Subject: Re: [PATCH v6 07/14] drm/amdgpu/userq: add a helper to signal the
 fences of a queue up to a point
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: Christian =?ISO-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>, Jesse
 Zhang <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Alexander.Deucher@amd.com, lijo.lazar@amd.com, mnovales@amd.com
Date: Wed, 16 Dec 2026 14:58:38 +0100
In-Reply-To: <b3b322fc-e753-412a-b576-99894e3412fb@amd.com>
References: <20261216081405.1981029-1-Jesse.Zhang@amd.com>
 <20261216081405.1981029-7-Jesse.Zhang@amd.com>
 <b3b322fc-e753-412a-b576-99894e3412fb@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

On Wed, 2026-12-16 at 13:22 +0100, Christian K=C3=B6nig wrote:
> On 12/16/26 09:13, Jesse Zhang wrote:
> > The fence value of a user queue is the write pointer of the queue
> > when
> > the work was submitted.
> > amdgpu_userq_fence_driver_force_completion()
> > signals all the fences of a queue, as after a reset that dropped
> > all its
> > work.
> >=20
> > Add amdgpu_userq_fence_driver_force_completion_with_seqno(), which
> > only
> > signals the fences of the work up to a write pointer, with an
> > error, for
> > a reset that drops only part of the work of a queue: the work
> > submitted
> > after that write pointer still runs.
>=20
> No work on an userqueue should ever run after a reset has canceled
> previous work.
>=20
> If userspace wants to keep using an userqueue it needs to create a
> new one.

That should be mentioned in the documentation here:
https://docs.kernel.org/gpu/amdgpu/userq.html

>=20
> So clear NAK to that patch here.
>=20
> Regards,
> Christian.
>=20
> >=20
> > Reviewed-by: Timur Krist=C3=B3f <timur.kristof@gmail.com>
> > Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
> > ---
> > =C2=A0.../gpu/drm/amd/amdgpu/amdgpu_userq_fence.c=C2=A0=C2=A0 | 31
> > +++++++++++++++++++
> > =C2=A0.../gpu/drm/amd/amdgpu/amdgpu_userq_fence.h=C2=A0=C2=A0 |=C2=A0 2=
 ++
> > =C2=A02 files changed, 33 insertions(+)
> >=20
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
> > b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
> > index dd976a50e053..d20dce32168b 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
> > @@ -460,6 +460,37 @@
> > amdgpu_userq_fence_driver_force_completion(struct
> > amdgpu_usermode_queue *userq)
> > =C2=A0	}
> > =C2=A0}
> > =C2=A0
> > +/*
> > + * Signal the fences of @userq with a seqno up to @seqno with -
> > ECANCELED, eg.
> > + * when a reset dropped the work that would have signaled them.
> > + */
> > +void
> > +amdgpu_userq_fence_driver_force_completion_with_seqno(struct
> > amdgpu_usermode_queue *userq,
> > +						=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 u64 seqno)
> > +{
> > +	struct amdgpu_userq_fence_driver *fence_drv =3D userq-
> > >fence_drv;
> > +	struct amdgpu_userq_fence *fence;
> > +	unsigned long flags;
> > +
> > +	if (!fence_drv)
> > +		return;
> > +
> > +	spin_lock_irqsave(&fence_drv->fence_list_lock, flags);
> > +	list_for_each_entry(fence, &fence_drv->fences, link) {
> > +		if (fence->base.seqno > seqno)
> > +			break;
> > +		spin_lock(dma_fence_spinlock(&fence->base));
> > +		if (!dma_fence_is_signaled_locked(&fence->base))
> > +			dma_fence_set_error(&fence->base, -
> > ECANCELED);
> > +		spin_unlock(dma_fence_spinlock(&fence->base));
> > +	}
> > +	if (amdgpu_userq_fence_read(fence_drv) < seqno)
> > +		amdgpu_userq_fence_write(fence_drv, seqno);
> > +	spin_unlock_irqrestore(&fence_drv->fence_list_lock,
> > flags);
> > +
> > +	amdgpu_userq_fence_driver_process(fence_drv);
> > +}
> > +
> > =C2=A0int amdgpu_userq_signal_ioctl(struct drm_device *dev, void *data,
> > =C2=A0			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct drm_file *filp)
> > =C2=A0{
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.h
> > b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.h
> > index 0bd51616cef1..0407c8c2575f 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.h
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.h
> > @@ -65,6 +65,8 @@ int amdgpu_userq_fence_driver_alloc(struct
> > amdgpu_device *adev,
> > =C2=A0void amdgpu_userq_fence_driver_free(struct amdgpu_usermode_queue
> > *userq);
> > =C2=A0int amdgpu_userq_fence_driver_process(struct
> > amdgpu_userq_fence_driver *fence_drv);
> > =C2=A0void amdgpu_userq_fence_driver_force_completion(struct
> > amdgpu_usermode_queue *userq);
> > +void amdgpu_userq_fence_driver_force_completion_with_seqno(struct
> > amdgpu_usermode_queue *userq,
> > +							=C2=A0=C2=A0 u64
> > seqno);
> > =C2=A0void amdgpu_userq_fence_driver_destroy(struct kref *ref);
> > =C2=A0int amdgpu_userq_signal_ioctl(struct drm_device *dev, void *data,
> > =C2=A0			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct drm_file *filp);
