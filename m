Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9731606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 22:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oR/6e1+D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6C00110E408;
	Tue,  1 Dec 2026 22:43:57 +0000 (UTC)
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com
 [209.85.210.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E47D10E179
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 22:43:51 +0000 (UTC)
Received: by mail-ot1-f54.google.com with SMTP id
 46e09a7af769-86156081432so3409799a34.0
 for <amd-gfx@lists.freedesktop.org>; Tue, 01 Dec 2026 14:43:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796165030; cv=none;
 d=google.com; s=arc-20260327;
 b=GIh9uN+7YFaCWpP6JVwxnTzrqL+T0UnVOfg+mQ6bq3b7pU0xQ4l872Ldu5OZXia127
 UlELZvTrj39r08sHjwXbXVVRVLF8T47RZghnjZT9YuDA7gWaZnmVOyxtpNzKrQetNc6j
 pdyUzD/dri0GeIujthh+dFv+HgWmA6W3GmSgCoYayXitk9EGh+GRsvO2jNCJdkwVBkvA
 jfRsYjbW2aGZ2DYYdeeh0gnmODV+L2O/3ib9nGzjfxYZXG1xmvVxYoW5VpEgp5QocMXS
 S2dxGa3bGeLapZtoQCX1Hhf7x/+r5iIZenjUn4aWuRMPlfm/69jQ0rH6gdg0+1t1eOJB
 lhdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=HySDUJokjQ8MxWh9ebqAzhOe1vWsYOG/BoEomukakNw=;
 fh=mGyK606Qbjzv2dcx/5Uivc+ADc5CNuBpz2JN3W2cIZ0=;
 b=pbhUr/VK0b0QrQn4sDTJk2nwpXZdZfw2GwFtg5qhfczkFy4lBttVkGArvVdbI4OMyN
 QAl+3mGHnvqlJgj0m9omz3gti8KC4NUgw337gGraecpHxKFg3aC9RnU5Fc27RLcl/ofj
 Mfm/vg9aAcmly/60mbdwB7n6DqSKHbD49MrTBoaXlAygpHQYObtVofFseW4Itlr0HvnJ
 KCSCTSgBV+58T5Vy9EZSEfRnZ0n6Ge/JFM1vF7g9SCQF5dWs6HvOxBBV+LmrONl51tQJ
 TPVlTqzI8rczcTuuEfFN5JpH6atFN2IgMLRoPeOXJgNUO6ls4VNI145fk/x64b/9Cpu1
 talg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796165030; x=1796769830; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HySDUJokjQ8MxWh9ebqAzhOe1vWsYOG/BoEomukakNw=;
 b=oR/6e1+DfyYpsO2PiHMj5ZH1FCzl01/ycH8rGrf1roUArkGgV/UF3EHmkupc6S1B8I
 AkpPKPXjZio7/LxaqSEd9+2/FT0I+huvgGRznQCC3PvpXHX6WkagYc9WLbCpqiE6SFB8
 UXmoE8C5VBVwJ217TzLpXnEGugjTsPCdWEAQxAWOfflQHOZmHIUlqQa/BLw7lRZRocUf
 U+HpBkVdVdqrd0NdGsytDnn9NkQsxuDU5Dei5Ui2sPcLFWBQMUWKjCDUUx3F9ZpV2Xib
 gwF8UMykZw7lnqLW/Q0OmDVoFoxJ0ANDLY0KQMcajIsFr8hJZ0xNb+RecYQ66FIQUsfA
 6Xmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796165030; x=1796769830;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HySDUJokjQ8MxWh9ebqAzhOe1vWsYOG/BoEomukakNw=;
 b=cm8wH8/V9SGpG+vUIITxjtTxurw+QN/Bxq4JzR9ybjhCPxLd67hdnoTgLFWeEYLNfg
 sO9D3QAYan7FkdZ8bjGZVHorb/OI+msbFJF+iq43q5/gxrR92yGzmWhwL3N7vdXraJrU
 bPjrnni7HdvKzu7sXDgHamVnfmX1FLzuN3BY4tRC08RO6O59+RNVwbHAW5k+kM14AAyS
 Mo0AYp/0OR3SEkZPjJOcfCnXWR3dLwDZKuRrvYhRDetUxx8rxWs+Ha7dByVuSa1SrGLQ
 onHCzZQ59MEijbMuXtMCy3hfk03a/yWaFujObIz22M8vWBZ6SFy+q6EBy0LSBbHa1cw8
 D4RA==
X-Forwarded-Encrypted: i=1;
 AL+hErFH7ewTlV8aD/PHmTV2aP8GWqx6891TiSIPDQqWVS/6ukneYxkaXoahB0BW3ijTbWXjHVvMKRCW@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/lIHXnQN53JQInsrWLSNGx9C6nQYd0uhM2hi/WNr5Fk03hZNbE
 FDsCyoTEqAGRGuA8kFw8H4FZRpLwvzyBlyeZ6F08DUnWTolX4dbyOuYgK8N3H7yOcl8puPornWu
 4tCsUwCVjV7n+ojT7x42WT5COaWeF9Lk=
X-Gm-Gg: AZFdTZeIAqqGeAn+PcPMJn4f4/VxS0Tcs+FtZFSrLIC+N4l+DgAFN/o9DpRbwEbVDyt
 AFP8vm+jCje3cVJPzWHOcddUo0TEAzgPqcxMrUVoM0w4P6kA3B4Zp2ST2OxcDAOulvi7DjRSEwR
 hJR+0M12UNVcDPNmLU28ypCfzhVIJT+3rTNuJN07VZttWMOZWNUXNRkbuI0xXfwhv6zgcPQCKR1
 IvHBhZZTuk+DmqVStpdGZ35q2mU7ZfBo1x6I8QIh5XP35U9jpURN2lc0TyGXyz3SRl3cHGIm0pl
 MlbOfCEVTXhwdmgxqQHHFYgRKn0sPPhtVlrIQqWFzaZ+XtyuCVrs7iy4oJNN9VQxFpMO7JQwFJE
 Y+taF3MeNklB21mCM5nY7h2m7ENLCGHbTzqRAf4BF3snMQnvj2g8EXTDtLHDcJIuzu5GCus1NNR
 xoB2O1SklKUS7RV8Wf3rAHI0ZVLKFiY2VZJU02gbslZCF15+OvRyaFd54UdPI=
X-Received: by 2002:a05:6808:3096:b0:567:de70:d493 with SMTP id
 5614622812f47-57a0c0955afmr60337847b6e.5.1796165030110; Tue, 01 Dec 2026
 14:43:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129-gfx9-ring-max-dw-v1-1-76044838f8fb@protonmail.com>
In-Reply-To: <20261129-gfx9-ring-max-dw-v1-1-76044838f8fb@protonmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Tue, 1 Dec 2026 17:43:38 -0500
X-Gm-Features: Aa3M54rjoxKJ7buZAjDF6SW2Jauq3WKs6AjJ_g7C4gOwWvYw9NCn2qWgtPvnS8k
Message-ID: <CADnq5_PJUHJp0WEfNAjVKvVU1pVkjFExgF9Yx9S6FCzoJO_CiA@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu/gfx9: make room for the SPM VMID write in the
 compute rings
To: erenozen@protonmail.com
Cc: Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Vitaly Prosyak <vitaly.prosyak@amd.com>, amd-gfx@lists.freedesktop.org, 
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed and applied.  Thanks!

Alex

On Sun, Nov 29, 2026 at 2:51=E2=80=AFPM Eren =C3=96zen via B4 Relay
<devnull+erenozen.protonmail.com@kernel.org> wrote:
>
> From: Eren =C3=96zen <erenozen@protonmail.com>
>
> Commit f7053847051c ("drm/amdgpu: bring back the ring parameter for
> update_spm_vmid()") added 5 dwords for the RLC_SPM_MC_CNTL write to the
> emit_frame_size of the gfx9 compute rings, raising it from 145 to 150.
> With up to 125 IBs of 7 dwords each, a worst-case submission is now
> 150 + 125 * 7 =3D 1025 dwords, or 1280 after aligning to the 256-dword
> fetch size, but gfx_v9_0_compute_ring_init() still passes a max_dw of
> 1024. amdgpu_ring_init() therefore hits WARN_ON(max_ibs_dw > max_dw)
> once per compute ring on every GC 9.0.1 to 9.4.2 part (the ones that
> use gfx_v9_0_ring_funcs_compute): eight splats at every boot on a
> Cezanne laptop, and a panic with panic_on_warn.
>
> The rings still work, because the fallback after the WARN raises max_dw
> to 1280, so amdgpu_ring_alloc() does not reject a worst-case submission.
>
> Pass 2048 instead, as gfx_v6_0 already does for its gfx ring. The driver
> forces sched_hw_submission to a power of two, so
> roundup_pow_of_two(2048 * 4 * n) equals roundup_pow_of_two(1280 * 4 * n)
> and the ring keeps the size the fallback already gives it (16 KiB with
> the default of 2, up from 8 KiB before that commit). ring_size is again
> exactly sched_hw_submission * max_dw dwords.
>
> The other rings whose emit_frame_size that commit raised still fit in
> 1024 dwords: gfx9 gfx and sw gfx (972), gfx10 gfx/compute (969/1006)
> and gfx12.0 gfx/compute (927/986). gfx11 already counted the write.
>
> The Sashiko AI review pointed out this mismatch when that commit was
> posted.
>
> Tested on a Ryzen 7 5800H (Cezanne, GC 9.3.0): the eight WARNs are
> gone, the compute rings keep their 16 KiB size and the debugfs
> amdgpu_test_ib ring tests pass.
>
> Fixes: f7053847051c ("drm/amdgpu: bring back the ring parameter for updat=
e_spm_vmid()")
> Link: https://lore.kernel.org/all/sashiko-outbox-217433@kernel.org/
> Signed-off-by: Eren =C3=96zen <erenozen@protonmail.com>
> ---
> f7053847051c is also in the amd-drm-next-7.5-2026-11-19 pull request
> as e9ebb72a64b6, so the WARNs will reach 7.5 unless this fix goes in
> with it. Fixes: uses the amd-staging-drm-next hash; please swap it if
> you prefer the other one.
>
> While checking the frame sizes I noticed that amdgpu_ib_schedule()
> emits the wave limit twice on high-priority compute rings (set and
> restore, 20 dwords each on gfx8, gfx9 and gfx9.4.3), but their
> emit_frame_size counts it only once. This predates f7053847051c and is
> not fixed here. From reading the code (not tested): at some IB counts
> amdgpu_ring_commit() would print "writing more dwords to the ring than
> expected!", and on gfx9.4.3 a high-priority submission with 123 or more
> IBs needs 1040 dwords, padded to 1280, while max_dw is 1024 and the
> ring holds 2048, so two of them in flight could overwrite each other.
> I can send separate patches for that if you agree.
>
> I used an AI coding assistant to help analyse and draft this patch.
> ---
>  drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c b/drivers/gpu/drm/amd/=
amdgpu/gfx_v9_0.c
> index 2d8ab438c9f7..b6d9943a8c20 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
> @@ -2191,7 +2191,7 @@ static int gfx_v9_0_compute_ring_init(struct amdgpu=
_device *adev, int ring_id,
>         hw_prio =3D amdgpu_gfx_is_high_priority_compute_queue(adev, ring)=
 ?
>                         AMDGPU_RING_PRIO_2 : AMDGPU_RING_PRIO_DEFAULT;
>         /* type-2 packets are deprecated on MEC, use type-3 instead */
> -       return amdgpu_ring_init(adev, ring, 1024, &adev->gfx.eop_irq, irq=
_type,
> +       return amdgpu_ring_init(adev, ring, 2048, &adev->gfx.eop_irq, irq=
_type,
>                                 hw_prio, NULL);
>  }
>
>
> ---
> base-commit: da37959f4a22c6bb25a337fcc7946101c8a10f7b
> change-id: 20261129-gfx9-ring-max-dw-4e2e680b846e
>
> Best regards,
> --
> Eren =C3=96zen <erenozen@protonmail.com>
>
>
