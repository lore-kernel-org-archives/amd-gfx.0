Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36DF0606A322
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 14:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VSjyb1VD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C9A1B10E35A;
	Tue, 15 Dec 2026 14:47:36 +0000 (UTC)
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com
 [209.85.210.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9916410E35A
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 14:47:30 +0000 (UTC)
Received: by mail-ot1-f51.google.com with SMTP id
 46e09a7af769-86346e86670so131935a34.3
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 06:47:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797346049; cv=none;
 d=google.com; s=arc-20260327;
 b=ZKPwmTfoglAEWugxh27lnwy8zCwS3/iKEeTZ0eEXLYoo3TljFzGjN0gLx4+4Bg9H3+
 1YJb/Jl8kWDjB9EHPBJJ3FuAv0aRnKzfyosYryolpjTl+oVLM3kQFpAig3B0QpCAgJuC
 wCzS/2DKc/jQO1t++c1hNqQsO/sujVgCFJmiwaeSHt5yHlvYNaBIKknJvZyq1VOK+Ic6
 7U6gRisF0Mb1OR3kcBw5/VN1AqC4CARmkqK8ongJlKUp4hb1FMbmFyW9SBdXvCgmLkJ3
 7g0bvYoyOle7l2Cy8TX/PXpHNQmo6Q0zV+pIFX7LEprx6zO7fNf8LiS2KQcN4t2mS702
 NgBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=8VqH0YXX8bUi3JsQFL0vX3xPuMzQN5eYZL6KarUz/H0=;
 fh=LKhlJKoJDYuLu/KZ7LmpF8HuOxD5YCKmt2AS21JngQg=;
 b=kxzec2G2UBkgeZX1bLhlUoQ3F3DfJFahUF7Ud/cjLFjU9retZKhBZH8oWJOOTgzUzZ
 G1yT428kUDlcFTNoQoPLC3ga7XPdhXUfsopEWTuJnherZIw8uf2KpRN+QAXldCWACiPV
 gnSOzxeYb27241LXT7+fBYcroft/QM+vbsDdEgB7jJwEPRlVpi+6tn4LPf9e7D3kveuo
 fAg7Nqra6/KQRPF8dZEqbEGvHaYIHWN5wjYTqKPpMucCyq3cJRhL/faby7OYsIkBeupp
 Rwr6A+vw0ZB75/ZjMVIHCR1CwyRzZYXN2JWLc6uxeN9Bqg6gI/hoZUKB1IVCi5wvuqfR
 23Zw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797346049; x=1797950849; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=8VqH0YXX8bUi3JsQFL0vX3xPuMzQN5eYZL6KarUz/H0=;
 b=VSjyb1VDm347XnDItaAfrDYmtP0u6LtalTzU5UFRyf9b5NasDPqpSP/ZsCj1zWfA0L
 +grvnf/Yy5hQDMdFphCYqQBYHx9eBI2KOs3bTz/z8m28E1Hgz7iXtcufj9eIBTpPqbRd
 hwBNogUpu32863bMyZT3FPO2RnERGwgBYggx+JN/ktDfjGW2QGuVXlHJoik9Y4AE9hfn
 rjJb9WcbxTbNfQ6sI6DYHgDk3lbAobSsc2CI0Vl90EzUiDGAiv+Pc78uzMyCvA5leNmk
 ff1r/MAg08PBMl3LI0KR/PqGg9QsqJNsVoJeLcBmkA9EfFdX5qRBqUod9iVoH2Aaucct
 0LFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346049; x=1797950849;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8VqH0YXX8bUi3JsQFL0vX3xPuMzQN5eYZL6KarUz/H0=;
 b=CvyzH+GuT45PdmMVjjNOOlZqLhpUvyg+TzBZQXWn8Zw9WGayl9rk2AH+LsgT7UdeLA
 NU4sqzeEGIlTDTNeKCyYLH75ErZbRErqFfAJ6uV1EdWDg0BcY/QfIT0aMA5fMlfgIDgd
 eFwOinYAnLcuRGplgka1EJaX042iAPiEUJVCS1v4/tbVtQAP/6Rnoj1qqN8JFgMUwn7P
 pmfK1If1oLLhgslKADOqg14WZE4up1n6lfFAM5DYYRIDk55MCApk0Ztvgdt8ozZoouYC
 Ebr9OxI0iX6G2be1JJAjrYOrDK0U93jpInoMjeksa6Z0D9oQlbFAE57AaxOFDBNRJ9Kk
 o5uA==
X-Forwarded-Encrypted: i=1;
 AL+hErFk9Q95D4uHgHOtlugH9QTjo1rss4wtnpNwQwT0q48uYiviq/b3iQIAJOjPTqzywEKODMZuzmoL@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF4z09RFlgRIfSLNzKJ4U0xR+6nmXkoqumYg3zvTlsO5ZWdfvs4
 lfRHdDMSxbv0aVyeWddHqkeo0hu4B6c3zr13rdev2JPvgfcREwMQjKXc037FFRl+LIZ17TXWL54
 gqJ0nIz3PgAxF6iNVzo1+tSdK+6OvLN0=
X-Gm-Gg: AZFdTZcd+CQqXyCFudFoO5MOHsClsDZhOHSUbXHZ872EG/uWysg1UJ9bjStMXJbxiyf
 EmpBrfT4cf1COExDyE1v5aAUJiV9fvoqPR0TRgrvofymzgFJk0vuYzH3XFqzN6v31Zu/eiNK3tT
 KUcrwCQB9YvTzHlxPI9liTS2XDEeQVmCi+qIL7LoN+VNdW67FVUzpcZh8yB68CHA90BAczgML/f
 1X3hoNQRv2pLXfOvJuzQ26FyeEsM0DkMrdnAVrrrDNntYwgQdzdV50H8yrGqbz5UyyvEb9ghMR5
 3eABBhCsKKe0YRit5QJ95uwWv4o0TrzAgjmjJq7q4LrktlQSaxNbxcxBokyVse1oaidu9OqsD2w
 UzuXMbSmOr8spORloLiAgnvTWxyVeS6ook9gfP4yV3EBTg6AD73dtt37z6yib/NdRYFbgJzuAD0
 kuRtYaqxYjuZmBIaG1/ki+dSmaEg1IOK8l9ijdsrZM3ZplRtOJF6jNInwr6aY=
X-Received: by 2002:a05:6830:6404:b0:7e9:d593:896f with SMTP id
 46e09a7af769-8657412d25cmr3065012a34.1.1797346049375; Tue, 15 Dec 2026
 06:47:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126093417.192538-1-Jesse.Zhang@amd.com>
 <20261126093417.192538-2-Jesse.Zhang@amd.com>
 <sashiko-outbox-235187@kernel.org>
In-Reply-To: <sashiko-outbox-235187@kernel.org>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Tue, 15 Dec 2026 09:47:18 -0500
X-Gm-Features: Aa3M54qHwIxOQyZLAhyEf8KtKyLW3e9G2X7V4Cp-WuT_OxUeyMUIE7M4rARWHJU
Message-ID: <CADnq5_PLjisR_34szOrmeg3fCQb-AZMwfLD0z0XaLZQrgUQw4w@mail.gmail.com>
Subject: Re: [PATCH v5 02/15] drm/amdgpu/ring: During multi-queue reset, only
 call begin helper if needed
To: sashiko-reviews@lists.linux.dev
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

On Thu, Nov 26, 2026 at 5:16=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] drm/amdgpu: ring->guilty_fence check in
>   amdgpu_multi_ring_reset_helper_begin()
> --
>
> commit 142729efa2e6db09ea45e10147ee07f2ee131c88
> Author: Timur Krist=C3=B3f <timur.kristof@gmail.com>
>
> drm/amdgpu/ring: During multi-queue reset, only call begin helper if need=
ed
>
> This commit skips calling amdgpu_ring_reset_helper_begin() in
> amdgpu_multi_ring_reset_helper_begin() when ring =3D=3D guilty_ring and
> ring->guilty_fence =3D=3D guilty_fence, to preserve the ring backup from =
a
> prior failed per-queue reset.
>
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_ring.c
> > index edae764eb0c42..c71e1c3b6d7bb 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> > @@ -1027,8 +1027,10 @@ void amdgpu_multi_ring_reset_helper_begin(struct=
 amdgpu_device *adev,
> >                * Backup current contents of the ring.
> >                * The helper takes care to only reemit unsignalled fence=
s
> >                * so we don't have to worry about that here.
> > +              * A failed ring reset of the same job already backed it =
up.
> >                */
> > -             amdgpu_ring_reset_helper_begin(ring, ring_guilty_fence);
> > +             if (ring !=3D guilty_ring || ring->guilty_fence !=3D guil=
ty_fence)
> > +                     amdgpu_ring_reset_helper_begin(ring, ring_guilty_=
fence);
> >       }
> >  }
>
> [Severity: High]
> Can checking ring->guilty_fence =3D=3D guilty_fence distinguish an uncons=
umed
> backup from a failed queue reset in the current timeout from a prior rese=
t
> of the same fence that already completed?

@Zhang, Jesse(Jie) Can you double check this?  It looks like it could happe=
n.

Thanks,

Alex

>
> amdgpu_ring_set_fence_errors_and_reemit() leaves ring->guilty_fence and
> ring->ring_backup_entries_to_copy unchanged after re-emitting a ring so
> that amdgpu_ring_backup_unprocessed_commands() can detect a second timeou=
t
> of the same fence and stop replaying:
>
> drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c:amdgpu_ring_backup_unprocessed_=
commands() {
>         ...
>         ring->ring_backup_entries_to_copy =3D 0;
>
>         if (guilty_fence && ring->guilty_fence =3D=3D guilty_fence) {
>                 ring->guilty_fence =3D NULL;
>                 return;
>         }
>         ring->guilty_fence =3D guilty_fence;
>         ...
> }
>
> When a soft reset succeeds and the re-emitted command stream times out
> again before guilty_fence signals, ring->guilty_fence is still
> guilty_fence. Skipping amdgpu_ring_reset_helper_begin() bypasses that che=
ck
> and leaves ring->ring_backup_entries_to_copy at its previous non-zero cou=
nt,
> so amdgpu_multi_ring_reset_helper_end() keeps re-emitting the stale backu=
p
> in an infinite soft-reset loop. If new jobs were submitted after
> drm_sched_wqueue_start() at the end of the first reset, their fences
> advance ring->fence_drv.sync_seq without being backed up;
> amdgpu_ring_set_fence_errors_and_reemit() then allocates the smaller stal=
e
> ring_backup_entries_to_copy DWord count while re-emitting all unsignaled
> fences up to sync_seq, underflowing ring->count_dw and re-emitting stale
> commands from ring->ring_backup[0..] for the new jobs.
>
> Conversely, if a second timeout runs a per-queue reset first,
> amdgpu_ring_backup_unprocessed_commands() sees ring->guilty_fence =3D=3D
> guilty_fence and clears ring->guilty_fence to NULL; if that per-queue res=
et
> then fails and falls back to amdgpu_device_ip_soft_reset(), this conditio=
n
> sees ring->guilty_fence !=3D guilty_fence and backs up the ring again ins=
tead
> of terminating the replay loop. Also, if an engine-wide per-ring reset
> callback (such as amdgpu_sdma_reset_queue_legacy() or
> amdgpu_vcn_ring_reset()) fails after calling
> amdgpu_ring_reset_helper_begin() on a collateral ring with a non-NULL
> ring_guilty_fence, this condition still calls
> amdgpu_ring_reset_helper_begin() for ring !=3D guilty_ring and clears tha=
t
> collateral ring's backup.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261126093417.19=
2538-1-Jesse.Zhang@amd.com?part=3D2
