Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0AFB606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 14:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wfy7GCdm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8BBA610E8D4;
	Tue, 15 Dec 2026 14:49:02 +0000 (UTC)
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com
 [209.85.210.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 48C4E10E8D4
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 14:48:57 +0000 (UTC)
Received: by mail-ot1-f53.google.com with SMTP id
 46e09a7af769-8643ef9bbc5so116611a34.0
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 06:48:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797346136; cv=none;
 d=google.com; s=arc-20260327;
 b=Y7aQf0Kw7FQeoBhF/ve/BXWziXNHMVKnsBKyAY1ebyAvrJBwrWOE9E1H6M34INWhcz
 inP6cKihbN5vv8t0P92uYkAEUobWXNlEOTnRXCYb/d7XSdg69NUfyUFeArC9WZmfSLjy
 syNk0JbGH61x7DeDVTYwSYHyWa4XjJOzVj8x4PQAXZJ7pNpx5pZGsXUckjQkLm1XI7gX
 E3jR/O7esWp1PTnPl1QJOdu1Ivx7ppSttSHrjBDNYEs/uXtkvjzCpUcmkauI8kDFisqH
 oFfd8Bdnm1pAucj+QR5K2ze3LuCblcw2aRHkoSUtuqgfOD8zMz8eNJ7zcF+6ltbWN7CM
 H6ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=DiUrwHZkVatq9TqpWcWCeX4Vk2J0D20n1sMZcqbbPEU=;
 fh=DJnaUn245OCCKCSs3TswbOFAr78wsZ3+p6lpbKW8uws=;
 b=BsLRB3QUGCENLWUt7qSmgxK+7dgXg+dyDTUHbr3impGFbvvrYrdD5RUc4KdK2XTVPA
 9fwAcj9z7MX8dg1UhFoTXcn8sAZ8+N6f+VT3WeeESpUloCdDdh7I0NsYo2lRmbitWZmM
 FzlP4zU+yTtENZnxKDh5axFg+D16UOdUcJO6zE/f7jXWMIN7oXA24ILGiwUb0sra6/vz
 vlesuVn32dKuzNVe3mqPRJHo1kNN/k9EAg0fbrvIAn9U36xIu4yLxYLks43UJr4VUcmG
 1GeQieCMTZWSLMBOf3W9Va1pg5W0g9OK/R9aOTy00qeoh+DYrgrIj0S1P6MmCcqKR3mN
 hQqg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797346136; x=1797950936; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=DiUrwHZkVatq9TqpWcWCeX4Vk2J0D20n1sMZcqbbPEU=;
 b=Wfy7GCdmKOp9LSqhSIgRd2A7CoidZ/tiBjq4Wyq5HCnyw0yVuGWdL1yRwcPnSQunZO
 /uMhB8FKPs74lCnSnmaBMtXOIvRJj5SsgJBoXcZghsKQiPnTT9K+xnEQd+XEFPTq1Pr0
 dtEb3kisyQu2g+FX5NIjzF+goVVzBUYxvHrbiA06MrvICfWiRyEJyORzgozmF/ynEIaX
 NJOPQdLnYfoOe/tJ2bKO3IEKL/avRbr36jwtY+WVDHKKL7pQBCRGQ2dZM9e3CmpU+3nV
 kdTdHYQd5Ej7XN6ZxJUMEacJSUGVTXaiBixtsF1LCyRYyxNCqzKwRBK7b3KAkkUu2lTv
 jirQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346136; x=1797950936;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DiUrwHZkVatq9TqpWcWCeX4Vk2J0D20n1sMZcqbbPEU=;
 b=BawRQ9FStLi2Rge+YfzeNRlDlT3OT0wOWjL6nfrXXZClYnJMeg1AEDtgU/SaLHOfrD
 ywBY1T9tuBIh2bVpmmtj8BpQtno1ja5Ik/vNwpX+sfVoHkkUFGv1t9NKPUs3uRr0rG2N
 EuHkvHdNJnzL4TjL9x1zpxUlJr6hP97bgYMD5+b/uvhYvYYdZxAKgB8uFglS/JXvosqA
 xxTEGdjK8sf7TMVXAMKs9mm6E4PDUtvDMA4Tfv/TNpWYvQosaKFZHwY5veGvTfPmNTlW
 SvcvzZYEqBhMf6DGawKg1WkM8hnjNiJnL9kIobjiOj3WHxHhNZZgpH4ApKOv/1vlWrd6
 fdyA==
X-Forwarded-Encrypted: i=1;
 AL+hErFI5fMw/YOBC+D/PrpsZ+oe5OgNdRUxeBKw7KRte1cb0Zt1YqkUkaTwStytw60g34/3tcPpuWvo@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEdG/VX1erkSZUISFEQ6cZENj3ltF7JRwlJ11bNIIpFW08PYCNn
 Pjofg7N3ONuF4y6yuEyak9laYZhARt130BCkT2sWOQMbW1XTidaAPMnqkTzt+3zApPlOKYghdQf
 ch06DM80RIPn3OJ7hB113dfDWel5WpGc=
X-Gm-Gg: AZFdTZeSVAvwt9tSeFg5eox8Z8umR6CeSK+EeGIu1PertPw3dnjUmd3sp2evcVyQvFJ
 APmbkCd7IW3WiuWiPdXKMlNe788sAefV8MWNU8PgXyEgvMdJJlLXjitPM32UNT9R6DQCJdcTgWr
 E8e+L4wzIBFDwrLiiNv+O/SQHjeZRdnnpX/axk9wQb+hHUaMKh1pstzEHCRWJFMFjgd9UsjGY+U
 zBRGeWW9Yzvf1+l8rng7Rmbv3/PRHvFWyt18JHCtUgoaBFlnjGdviHqbkNyDmwG9cW3JtAQooyc
 pjd9uaKXeIspp06aRyAjOwMtcsjhza77LT2klyAlrSd45wNAgh6EhXPt4MVnuWv2N7nTyfO5vip
 8P3v8q7TW7A9fQRIlR/LyqUK0BhxABvPhmuaR72zdigYhknjhTmbMwL3ExBv9piTlpOJkfBhIUR
 ANhM6TbjSxcpOj3lxsxWwfOfc03/ZNKYd/29VCgdxg31sFehG632GwZU4O9Us=
X-Received: by 2002:a05:6820:7614:b0:71a:e311:e842 with SMTP id
 006d021491bc7-71dfa0ba352mr1946256eaf.1.1797346136098; Tue, 15 Dec 2026
 06:48:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126093417.192538-1-Jesse.Zhang@amd.com>
 <20261126093417.192538-2-Jesse.Zhang@amd.com>
 <sashiko-outbox-235187@kernel.org>
 <CADnq5_PLjisR_34szOrmeg3fCQb-AZMwfLD0z0XaLZQrgUQw4w@mail.gmail.com>
In-Reply-To: <CADnq5_PLjisR_34szOrmeg3fCQb-AZMwfLD0z0XaLZQrgUQw4w@mail.gmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Tue, 15 Dec 2026 09:48:44 -0500
X-Gm-Features: Aa3M54obsYMu5MkhrpQawFWpeCuLrPAG-QFbUnLkgR5i6MSFXM6UmDsejLHNKzA
Message-ID: <CADnq5_Nc5vyP4vaoyyGTdG8wBmjN07FOzTmJL=qMg80OFygiSg@mail.gmail.com>
Subject: Re: [PATCH v5 02/15] drm/amdgpu/ring: During multi-queue reset, only
 call begin helper if needed
To: sashiko-reviews@lists.linux.dev, 
 =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>
Cc: Jesse Zhang <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

+ Timur

On Tue, Dec 15, 2026 at 9:47=E2=80=AFAM Alex Deucher <alexdeucher@gmail.com=
> wrote:
>
> On Thu, Nov 26, 2026 at 5:16=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
> >
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [High] drm/amdgpu: ring->guilty_fence check in
> >   amdgpu_multi_ring_reset_helper_begin()
> > --
> >
> > commit 142729efa2e6db09ea45e10147ee07f2ee131c88
> > Author: Timur Krist=C3=B3f <timur.kristof@gmail.com>
> >
> > drm/amdgpu/ring: During multi-queue reset, only call begin helper if ne=
eded
> >
> > This commit skips calling amdgpu_ring_reset_helper_begin() in
> > amdgpu_multi_ring_reset_helper_begin() when ring =3D=3D guilty_ring and
> > ring->guilty_fence =3D=3D guilty_fence, to preserve the ring backup fro=
m a
> > prior failed per-queue reset.
> >
> > > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/d=
rm/amd/amdgpu/amdgpu_ring.c
> > > index edae764eb0c42..c71e1c3b6d7bb 100644
> > > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> > > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> > > @@ -1027,8 +1027,10 @@ void amdgpu_multi_ring_reset_helper_begin(stru=
ct amdgpu_device *adev,
> > >                * Backup current contents of the ring.
> > >                * The helper takes care to only reemit unsignalled fen=
ces
> > >                * so we don't have to worry about that here.
> > > +              * A failed ring reset of the same job already backed i=
t up.
> > >                */
> > > -             amdgpu_ring_reset_helper_begin(ring, ring_guilty_fence)=
;
> > > +             if (ring !=3D guilty_ring || ring->guilty_fence !=3D gu=
ilty_fence)
> > > +                     amdgpu_ring_reset_helper_begin(ring, ring_guilt=
y_fence);
> > >       }
> > >  }
> >
> > [Severity: High]
> > Can checking ring->guilty_fence =3D=3D guilty_fence distinguish an unco=
nsumed
> > backup from a failed queue reset in the current timeout from a prior re=
set
> > of the same fence that already completed?
>
> @Zhang, Jesse(Jie) Can you double check this?  It looks like it could hap=
pen.
>
> Thanks,
>
> Alex
>
> >
> > amdgpu_ring_set_fence_errors_and_reemit() leaves ring->guilty_fence and
> > ring->ring_backup_entries_to_copy unchanged after re-emitting a ring so
> > that amdgpu_ring_backup_unprocessed_commands() can detect a second time=
out
> > of the same fence and stop replaying:
> >
> > drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c:amdgpu_ring_backup_unprocesse=
d_commands() {
> >         ...
> >         ring->ring_backup_entries_to_copy =3D 0;
> >
> >         if (guilty_fence && ring->guilty_fence =3D=3D guilty_fence) {
> >                 ring->guilty_fence =3D NULL;
> >                 return;
> >         }
> >         ring->guilty_fence =3D guilty_fence;
> >         ...
> > }
> >
> > When a soft reset succeeds and the re-emitted command stream times out
> > again before guilty_fence signals, ring->guilty_fence is still
> > guilty_fence. Skipping amdgpu_ring_reset_helper_begin() bypasses that c=
heck
> > and leaves ring->ring_backup_entries_to_copy at its previous non-zero c=
ount,
> > so amdgpu_multi_ring_reset_helper_end() keeps re-emitting the stale bac=
kup
> > in an infinite soft-reset loop. If new jobs were submitted after
> > drm_sched_wqueue_start() at the end of the first reset, their fences
> > advance ring->fence_drv.sync_seq without being backed up;
> > amdgpu_ring_set_fence_errors_and_reemit() then allocates the smaller st=
ale
> > ring_backup_entries_to_copy DWord count while re-emitting all unsignale=
d
> > fences up to sync_seq, underflowing ring->count_dw and re-emitting stal=
e
> > commands from ring->ring_backup[0..] for the new jobs.
> >
> > Conversely, if a second timeout runs a per-queue reset first,
> > amdgpu_ring_backup_unprocessed_commands() sees ring->guilty_fence =3D=
=3D
> > guilty_fence and clears ring->guilty_fence to NULL; if that per-queue r=
eset
> > then fails and falls back to amdgpu_device_ip_soft_reset(), this condit=
ion
> > sees ring->guilty_fence !=3D guilty_fence and backs up the ring again i=
nstead
> > of terminating the replay loop. Also, if an engine-wide per-ring reset
> > callback (such as amdgpu_sdma_reset_queue_legacy() or
> > amdgpu_vcn_ring_reset()) fails after calling
> > amdgpu_ring_reset_helper_begin() on a collateral ring with a non-NULL
> > ring_guilty_fence, this condition still calls
> > amdgpu_ring_reset_helper_begin() for ring !=3D guilty_ring and clears t=
hat
> > collateral ring's backup.
> >
> > --
> > Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261126093417.=
192538-1-Jesse.Zhang@amd.com?part=3D2
