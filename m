Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D2C4606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 14:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LboIn16s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1168A10EC4C;
	Tue, 15 Dec 2026 14:51:34 +0000 (UTC)
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com
 [209.85.210.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D39CD10EC4C
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 14:51:27 +0000 (UTC)
Received: by mail-ot1-f41.google.com with SMTP id
 46e09a7af769-8644ba86a4bso26792a34.3
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 06:51:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797346287; cv=none;
 d=google.com; s=arc-20260327;
 b=SQAPyEhTiHHqKhDaP9mleJGCl7y/OvSrDKu7rLrEE0bTaBGwYTE/6DqY8c/TxSjwBu
 30AL1+ciodvxWinjWEloct6rleLRPJyDYJv2ScZ2Bgirx7lG7PvJ6KMlwZ+qY5dFGm+s
 VWG0GLGKfWqUn2whwrXjYcvYJ/l8QyClslOnEnwg4X1xwRSuobUIVpFhSL8o8dRMV8vf
 9h3myjCFk0tnSLIyTxRkI5R2Rn+Pn2Q5DonjJZuXv4c0RrV8w28CosJhjE51taV4pnQw
 kchFxecMP8WaT7c8SVFwU7mM+ZV20RsMG6L1S/Bto0/qpbMSvv4+gjvq6dOHqOtyexJO
 6Aog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=bAMG3pc8AQxQeSdxNmU4hLblpusb/Ne/g7Nm9jnpLcg=;
 fh=CwAggtY08kgOKsDWOX2hRUibk402pgf7SyuLx8MypgI=;
 b=SHGcVl3SRSu2QF7Y+gMgC1hT/S14Z2tHRJh79W1NXTYs2dUmMd6cdazqL3wky9pM4r
 6yKO7UaqldcZhDc57oB13yMps1upclknzYBcCsiNA61OzGlfBFtilJNmLFMZX7UV+ymm
 Ar77/74XfXbYYvsqHjffF6YTbyY9SSndg4DFMnE+4Vb5gd4vz99qGBiqARCSe/DKEVj4
 D9uw/dwOxHmj0/gGHGzBiwk6n513YgNL/1opOn0aM2wlICYVDL30hJ0KDHz6SToj3Izo
 F3cxQMRy033iJDe/YFRFzTw9QrWr/+ddTsc+OS8itB71LTk0lAO8szHoVzhwu4a1w4YR
 XT1A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797346287; x=1797951087; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=bAMG3pc8AQxQeSdxNmU4hLblpusb/Ne/g7Nm9jnpLcg=;
 b=LboIn16sINyD8ivo8YuuGOZz1yMwDCJtHPXgv8CMXXkzE3IAFlnmouJJyX8YHhc9xw
 VDmRmJ+fiLNJPQzfkbe5USGKWW4oIX0AlEuqi+/InIy7xXQamimgiTwYxuNfvYOK2417
 ZerwkImrMaW8Fsuh5fXhnWEYM2Q7wxLOVDpaC8/ooqBMU1g0Uo9jiCNHzKWQSWLlsM1J
 rG8Tgbtprj5CBPliZHF5EJao8GhjZgtSWN+aMCHmDPy0JUvwZg61nZMXc7UsCG/JaeIf
 yGpQqpT481nyaabHuJzgmmKyc69sQ0ivChIjjzfBUjQEONAFkMEjJV0KPN2Ydx2jmR37
 oBiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346287; x=1797951087;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bAMG3pc8AQxQeSdxNmU4hLblpusb/Ne/g7Nm9jnpLcg=;
 b=xcASKrfFj8KL8R+a5aSfKbs+8DRYmETomWh3hX2evWH/jHgZOXu5a/r48K3rQL5XjJ
 xF3Tn2Q5aNtj0GCywGJNkbWlSwcs5WUOXdCBqJPFB+c1YnwMVrvhStpH45NZtFnMyCKV
 YGRgccABxCo9381ddQmXAfWxoihDYOFamgtJeTfy/u0iEw7OT8uMV+vSeM24S07WZxge
 PxFjMc4zGLGMK1czNTkuJCVlfv3vFeLbU4JDrDx0P7wnnCxDGZztgXE4MJMNy6y1R2GX
 ezHQm32Ub392kphhzElHYMl0zTKpzpC3aYs8BXUHg9PviX9VahGlzXinjy02CzPSO6m6
 7eeQ==
X-Gm-Message-State: AB4q+uHpz3guf1FDPkSFjxCCkNNL5MWNwrCoqR+m1fVJ41H3eO05HVrN
 zIVYjCHTpyUMD69c3eiIe5sC6cNEBHf7IxmSb/HxDgMgdjWUcDNxFxJFK4AtsZhlv8JfN0/9AA+
 U6PYRNdH4S9LPumS2/r9lbyPwWGrs3i4=
X-Gm-Gg: AZFdTZfX+AGhxqtWZcuZkzbie4ZhjvFMnD3yoIRbyHyVh0dy/biZXhFaOeITf8sRhnt
 JbezKcZiazBKV57T521240t9CwGZkSFJFotSQ6pdhQn3hzUqf6K0/HongkQ1ooVpA9ge13rsFbk
 HYmfiBut91O3hc2srj86n49pMUo4gb4pQptPv1MKtgwX6bzL8N3uF6J1y94hRqSBD8DB8ApCXan
 k7jTp4btoMsCiLCigByeSGSPTMFsXrbQMQAC+tlgA/d0/mrvWn878C3VlB4jkAumq4PW3Vy2Viq
 1afMBMmriqdibwpnDFEoxQjAxqbiFs4M+TQcbP6xk0lGqmpxiIKqjiS1kqLqmYGRyWGRXTewjz8
 NNiNrrsrGNcpNSDAGwJapranmmtCmlbLRySCHcgDV7DxRZWgDSSJN97UeDpQoZq4wii3fIVo196
 4Ou20B4wpsNtTRSlzuvicCuh8quqUG8nn+NzR+TNMNGCqPJzTlsdFHL7L4r51I
X-Received: by 2002:a05:6830:a150:20b0:863:6bf7:c262 with SMTP id
 46e09a7af769-86463a8539cmr15315155a34.3.1797346286921; Tue, 15 Dec 2026
 06:51:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214085122.1146437-1-Prike.Liang@amd.com>
 <20261214085122.1146437-2-Prike.Liang@amd.com>
 <MW4SPRMB0025C053A38E956FE8C09F2AFB5F2@MW4SPRMB0025.namprd12.prod.outlook.com>
In-Reply-To: <MW4SPRMB0025C053A38E956FE8C09F2AFB5F2@MW4SPRMB0025.namprd12.prod.outlook.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Tue, 15 Dec 2026 09:51:15 -0500
X-Gm-Features: Aa3M54qbWzjORMsv6PDq7dFNroUCfZPfWjGZfFI8hzQ89HPNv37_XoPb-N8mIJU
Message-ID: <CADnq5_P7kiuQpGcZFn_3V1UB5Xg8tduwijKsbKZTahznmbc7gA@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/amdgpu/userq: implement the queue status query
To: "Liang, Prike" <Prike.Liang@amd.com>
Cc: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>, 
 "Deucher, Alexander" <Alexander.Deucher@amd.com>, 
 "Pelloux-Prayer, Pierre-Eric" <Pierre-eric.Pelloux-prayer@amd.com>, "Khatri,
 Sunil" <Sunil.Khatri@amd.com>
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

On Tue, Dec 15, 2026 at 7:31=E2=80=AFAM Liang, Prike <Prike.Liang@amd.com> =
wrote:
>
> AMD General
>
> Hi @Deucher, Alexander,
>
> Could we cherry-pick these patches into drm-misc-next to unblock the corr=
esponding libdrm merge?

Why do they need to go through drm-misc?  Just land them in the AMD tree.

Alex

>
> Regards,
>       Prike
>
> > -----Original Message-----
> > From: Liang, Prike <Prike.Liang@amd.com>
> > Sent: Monday, December 14, 2026 4:51 PM
> > To: amd-gfx@lists.freedesktop.org
> > Cc: Pelloux-Prayer, Pierre-Eric <Pierre-eric.Pelloux-prayer@amd.com>; L=
iang, Prike
> > <Prike.Liang@amd.com>; Deucher, Alexander <Alexander.Deucher@amd.com>;
> > Khatri, Sunil <Sunil.Khatri@amd.com>
> > Subject: [PATCH 2/2] drm/amdgpu/userq: implement the queue status query
> >
> > Save the VM generation at queue creation. Report BROKEN if the queue is=
 hung,
> > has an invalid VA, or its saved generation differs from the current VM =
generation. Set
> > RESET_IN_PROGRESS whenever the device is in reset, including when the q=
ueue
> > is still usable.
> >
> > Validate the query inputs like a queue free and look up the queue by ID=
 under
> > userq_mutex. Drop the queue reference after unlocking because the final=
 put may
> > destroy the queue and acquire the same mutex.
> >
> > Link: https://lists.freedesktop.org/archives/amd-gfx/2026-September/153=
422.html #
> > Mesa design discussion
> > Link: https://gitlab.freedesktop.org/mesa/libdrm/-/merge_requests/487
> > Link: https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47411
> > Co-developed-by: Alex Deucher <alexander.deucher@amd.com>
> > Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
> > Reviewed-by: Sunil Khatri <sunil.khatri@amd.com>
> > Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
> > Signed-off-by: Prike Liang <Prike.Liang@amd.com>
> > ---
> >  drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c | 39 +++++++++++++++++++++++
> > drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h |  1 +
> >  2 files changed, 40 insertions(+)
> >
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> > b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> > index 902be400d2b7..783459f1c841 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> > @@ -726,6 +726,7 @@ amdgpu_userq_create(struct drm_file *filp, union
> > drm_amdgpu_userq *args)
> >       queue->queue_type =3D args->in.ip_type;
> >       queue->vm =3D &fpriv->vm;
> >       queue->priority =3D priority;
> > +     queue->generation =3D amdgpu_vm_generation(adev, &fpriv->vm);
> >       queue->xcp_id =3D (fpriv->xcp_id !=3D AMDGPU_XCP_NO_PARTITION) ?
> >                               fpriv->xcp_id : 0;
> >       queue->userq_mgr =3D uq_mgr;
> > @@ -841,6 +842,37 @@ amdgpu_userq_create(struct drm_file *filp, union
> > drm_amdgpu_userq *args)
> >       return r;
> >  }
> >
> > +static int
> > +amdgpu_userq_query_status(struct drm_file *filp, union drm_amdgpu_user=
q
> > +*args) {
> > +     struct amdgpu_fpriv *fpriv =3D filp->driver_priv;
> > +     struct amdgpu_userq_mgr *uq_mgr =3D &fpriv->userq_mgr;
> > +     struct amdgpu_device *adev =3D uq_mgr->adev;
> > +     struct amdgpu_usermode_queue *queue;
> > +     int queue_id =3D args->in.queue_id;
> > +
> > +     mutex_lock(&uq_mgr->userq_mutex);
> > +
> > +     queue =3D amdgpu_userq_get(uq_mgr, queue_id);
> > +     if (!queue) {
> > +             mutex_unlock(&uq_mgr->userq_mutex);
> > +             return -EINVAL;
> > +     }
> > +
> > +     args->out_qs.flags =3D 0;
> > +     if (queue->state =3D=3D AMDGPU_USERQ_STATE_HUNG ||
> > +         queue->state =3D=3D AMDGPU_USERQ_STATE_INVALID_VA ||
> > +         queue->generation !=3D amdgpu_vm_generation(adev, &fpriv->vm)=
)
> > +             args->out_qs.flags |=3D
> > AMDGPU_USERQ_QUERY_STATUS_FLAGS_BROKEN;
> > +     if (amdgpu_in_reset(adev))
> > +             args->out_qs.flags |=3D
> > AMDGPU_USERQ_QUERY_STATUS_FLAGS_RESET_IN_PROGRESS;
> > +     mutex_unlock(&uq_mgr->userq_mutex);
> > +     /* The final put may destroy the queue and take userq_mutex. */
> > +     amdgpu_userq_put(queue);
> > +
> > +     return 0;
> > +}
> > +
> >  static int amdgpu_userq_input_args_validate(struct drm_device *dev,
> >                                       union drm_amdgpu_userq *args,
> >                                       struct drm_file *filp)
> > @@ -898,6 +930,7 @@ static int amdgpu_userq_input_args_validate(struct
> > drm_device *dev,
> >               }
> >               break;
> >       case AMDGPU_USERQ_OP_FREE:
> > +     case AMDGPU_USERQ_OP_QUERY_STATUS:
> >               if (args->in.ip_type ||
> >                   args->in.doorbell_handle ||
> >                   args->in.doorbell_offset ||
> > @@ -962,6 +995,12 @@ int amdgpu_userq_ioctl(struct drm_device *dev, voi=
d
> > *data,
> >               break;
> >       }
> >
> > +     case AMDGPU_USERQ_OP_QUERY_STATUS:
> > +             r =3D amdgpu_userq_query_status(filp, args);
> > +             if (r)
> > +                     drm_dbg_driver(dev, "Failed to query usermode que=
ue
> > status\n");
> > +             break;
> > +
> >       default:
> >               drm_dbg_driver(dev, "Invalid user queue op specified: %d\=
n", args-
> > >in.op);
> >               return -EINVAL;
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
> > b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
> > index 9878ee038500..bc763da006bd 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
> > @@ -82,6 +82,7 @@ struct amdgpu_usermode_queue {
> >       struct dma_fence        *last_fence;
> >       u32                     xcp_id;
> >       int                     priority;
> > +     uint64_t                generation;
> >       struct dentry           *debugfs_queue;
> >
> >       /**
> > --
> > 2.34.1
>
