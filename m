Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F36C1606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 14:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q7gx7LRg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C72A112286;
	Wed,  2 Dec 2026 14:58:29 +0000 (UTC)
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com
 [209.85.210.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5319F10E906
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 14:58:22 +0000 (UTC)
Received: by mail-ot1-f52.google.com with SMTP id
 46e09a7af769-861967d1845so1536242a34.2
 for <amd-gfx@lists.freedesktop.org>; Wed, 02 Dec 2026 06:58:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796223501; cv=none;
 d=google.com; s=arc-20260327;
 b=pG3tN14ejkamv0nbyB0lTefVj9rMAlPd9NrmEOb5+3nhPi8vRVuTSQJnMyXST4ClPR
 uydavGFt3MorbxRR2A7cSHx7fwHNmRyi9Sb/YuNr67bKikG59nWZpwuIyy75LsrtxzKW
 cwT8ZB8cyz4pBhS9LHqAdWy5yRkDuIZ1nm62c1y54zbidR9Kz/i5tALCTaAt7HjpMoGa
 nEnaexuNyTUQdcwMifi+dHOvuW3oOV5Vx3ueIgJme1BYJV1NRPdiQURxr2s5CN4p6t4U
 1uC0u7BFSedH8o3p79seTsLCZkmQr8uP4zf8u8phT3w2hZgJTCWsP5M0swelFPrc4StS
 BfVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=0iZD7kTmOjFFkb1B1dEAriSrbtaC7ptr2wGqAtkBS2A=;
 fh=+EukrS1AKCx73dHL2hWnCcVp+aLyxTSKgdKALRA06C8=;
 b=gZF/zmT1UI+97nM1/mJRE86pCWxn0/RJFsNTehGMMQEmTgZEzggM1gOei1yAMapahM
 BOllr0GKgc4Jc+LP/xcjeiSQlKTmo7oQTO/Ev2oqANj+0L1fV10aOu0Mh3t+q0pi36S3
 GQkUUqgK1A9sc/cC7VUvvC/fJqahgrV5KRTfEJN82Wi/Y+W/gAFHej488HmcC+zQ0Ug9
 hdxsNinXQvBH22GH+znnV9WmLE3xsfrkN/8IuUdt3HtR8G6j/1bPHnxDx4NxIa5sLgKy
 IbX3jIVzrmNfS47FSEVZFPn3KZ0jPnuT90QZ3thu28B+isA4GDCZrxBghl7PZhCgteL7
 taig==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796223501; x=1796828301; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=0iZD7kTmOjFFkb1B1dEAriSrbtaC7ptr2wGqAtkBS2A=;
 b=Q7gx7LRgEdNym3qFQkUM0jmds4pmuzij+VajifKxKMq3Az5btmGag1QPehOgpPPLwo
 R6paSOz01+iD/S6KqlJgcXwuThB/ZAn/0/fVDHgLerZRYg6bq7kkhK/B6+2VBLtKrvnd
 FOUll1mvXSM4bzptMmxyDuH2kEUg9yvF1K3Wk9QpvwAyiQbyZLYt3SybKbC7Cr1sb7QE
 rvWGHypXpKrwQtJwAjmkXIdf6f1ruoa0cc/moHr8r3OKL9/eGDbABwHB4nCwX7rL7vfB
 E8GlJ5DHy9jS29fmk08KNkQplkn6Gjwl4JbZh3YhkaXY6PpYYb9/AmKNbJkZNXCDeWZA
 JExQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796223501; x=1796828301;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0iZD7kTmOjFFkb1B1dEAriSrbtaC7ptr2wGqAtkBS2A=;
 b=kQBcQ4DbM5Wb95UfAu1lQxCTqJjQ2fg8q79Z2d9xDWAokslJmd55izrik9y6HhmrmB
 45j5E/xRi8iWof9apeIkrAGkAY0XCYpbmKL76rcrBIBUnYzb5V9PmkaYm5xHd3ocxeXD
 fWuJcZYgM/PGF2fhEOacFD9HH9nTg+ohzMgFL0PJVNd8pEvvk38+LbKju/yM3HsQHu8W
 fXSMQ76Jg5X7rwiDXEDUlH78wU0pOHB4L3lt2fzz5sxxP70EWusWiN2GP7bxF6AYHwnV
 DM66syvECi7F49x2pc+o3qv1CUazgpWNAt+g3On3UnFXQkXhSi5MY6ZS6bP8KSM7q+oc
 xvLQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHBcRpBjqnh3JhRsCeQjw7IRDI2VEXDMlGFvuGE8878u7q1WcktdA6DQw75ezT3zgDHnFOieozl@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/+1DMne7/dUvotSzATAwigZblY4JkRI8ZbJaoMUtsvq+461Ypk
 FQ4hk7hmaeCFHhELxuN3s8kafmtQD3BpZidqhuv7jd10RMUqqOcF3wWtEZQyCH0cbon/vNVs8zJ
 ZC/LRK3sUhWTl/g3UA3PeMtHSo0Ja6vk=
X-Gm-Gg: AZFdTZdYXwd9ZkYN1xSawGIWuz25J88bW8jNa+zXLRTgLpsHI6aiP5v/2sFODbW92xD
 veT2kMrCyw/65wOfrnFiWEsn69FlmOrrUbT6hZKieVCQPU8Iq8IkRGcMbGYwcTeblRhAE3/f740
 Y4lFPebAJIxyKe69IbJTwAUnwJnup0G9wDid3gGF8U9aTzNq3X9voONJpiQaGpfJdebwOp9YYXF
 oRrBR2N/tCg245UakmpGWbupjtfor4SCZXVZTZ8OKkvL8yLMF1frEY+wZp/WEH8pRT4QCrJbiPJ
 fiMdv3sUUOCtamPN7aGw89rg3E8+1DxBrLwidpl4qWcJ9xnOdTVAuLdTR4eCyVFvobkNq+XuPXZ
 M+tjpYeB/Wb8inFS2pWusUrw5vbLjhZ0y1ym929mab7pBX96ZSru2Vife/vV3YoQa4Xm14fZxlZ
 3OU8xSa5DGZHUf3+F9/dFIavUXjfM3Z00cteE5+uG5dU8lqWrFxUCV/eHIeZs=
X-Received: by 2002:a05:6808:3008:b0:574:6f37:6720 with SMTP id
 5614622812f47-57a084184f0mr60081865b6e.2.1796223501292; Wed, 02 Dec 2026
 06:58:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-gfx-frame-cntl-v1-1-a3a8891e01ed@protonmail.com>
In-Reply-To: <20261202-gfx-frame-cntl-v1-1-a3a8891e01ed@protonmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Wed, 2 Dec 2026 09:58:08 -0500
X-Gm-Features: Aa3M54rQ8AKWUMGF-RZi4B10o9tzRZD0g33Bf2SOskBowcGyqwoz0Qyv6qsjsR4
Message-ID: <CADnq5_Pq55y=okbOnSJEXD4FLmoDjHjL_V66PweN-zOmAFmUOA@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: count FRAME_CONTROL in the gfx ring frame and
 IB sizes
To: erenozen@protonmail.com
Cc: Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Huang Rui <ray.huang@amd.com>, Luben Tuikov <ltuikov89@gmail.com>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
 amd-gfx@lists.freedesktop.org, 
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

On Wed, Dec 2, 2026 at 1:39=E2=80=AFAM Eren =C3=96zen via B4 Relay
<devnull+erenozen.protonmail.com@kernel.org> wrote:
>
> From: Eren =C3=96zen <erenozen@protonmail.com>
>
> On rings with emit_frame_cntl, amdgpu_ib_schedule() writes a
> FRAME_CONTROL start before the first IB and an end after the last one,
> and whenever AMDGPU_IB_FLAGS_SECURE changes between two IBs of a job it
> writes an end and a start back to back. Each FRAME_CONTROL is 2 dwords
> on gfx9, gfx10, gfx11 and gfx13, but neither the gfx emit_frame_size
> nor emit_ib_size of these rings counts them. Userspace sets the secure
> flag per IB (amdgpu_cs.c copies the IB flags unchanged), and nothing
> requires the IBs of a job to agree, so a job that switches the flag
> often enough between its IBs writes more than amdgpu_ring_alloc()
> reserved for it.
>
> On gfx9, one job of 63 NOP IBs that alternate the flag makes
> amdgpu_ring_commit() report "writing more dwords to the ring than
> expected!". A job of 192 such IBs, the gfx limit, needs up to about 1740
> dwords, while the reservation and max_dw are 1024. With the default
> sched_hw_submission of 2 the gfx ring holds 2048 dwords, so such a job
> can overwrite commands of another job that is still in flight
> (inferred, not tested).
>
> Count 4 dwords for the start and end in emit_frame_size, and 4 more per
> IB in emit_ib_size for the end and start of a switch. The worst cases
> become 208 + 192 * 8 =3D 1744 dwords on gfx9 (also for the gfx9 software
> rings used with MCBP), 1741 on gfx10, 1765 on gfx11 and 1699 on gfx13,
> so raise the max_dw of these gfx rings from 1024 to 2048 (otherwise
> amdgpu_ring_init() WARNs). With the default sched_hw_submission of 2
> that makes each gfx ring 16 KiB instead of 8 KiB.
>
> Tested on a Ryzen 7 5800H (Cezanne, GC 9.3.0) with one job per IB
> count on the gfx ring, every other IB secure. Before this change every
> job of 53 to 63 IBs made amdgpu_ring_commit() report the error (larger
> jobs were not submitted on that kernel); with it, no job of 1 to 192
> IBs did. The same jobs without secure IBs stayed clean on both kernels.
> No WARNs at boot, the gfx ring is 16 KiB (debugfs amdgpu_ring_gfx is
> 16396 bytes), and the IB tests in debugfs amdgpu_test_ib pass. gfx10,
> gfx11, gfx13 and the gfx9 MCBP software rings are not tested.
>
> Fixes: 0bb5d5b03f78 ("drm/amdgpu: Move to a per-IB secure flag (TMZ)")
> Fixes: f77c9aff85ca ("drm/amdgpu: Fix per-IB secure flag GFX hang")
> Signed-off-by: Eren =C3=96zen <erenozen@protonmail.com>
> ---
> An alternative is to limit the secure-flag switches per job in
> amdgpu_cs and count only that limit. Rejecting mixed flags outright
> would break RADV, which does not set the flag on its postamble IBs, so
> a secure RADV submission can already switch once. I chose the static
> count because the ring has to be sized for the worst case anyway, but I
> can rework it if you prefer a limit.
>
> The test kernel also carried three unrelated amdgpu compute ring
> patches.
>
> I found this with an AI coding assistant while reviewing the ring frame
> sizes. A small test program that triggers the message is available on
> request.
> ---
>  drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c |  8 +++++---
>  drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c |  8 +++++---
>  drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c |  8 +++++---

You can drop the gfx13 changes.  I just sent a patch to remove
frame_cntl from gfx13.  It doesn't support TMZ on a per frame basis,
same as gfx12.

Alex

>  drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c  | 16 ++++++++++------
>  4 files changed, 25 insertions(+), 15 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v10_0.c
> index b28dd5eaf1bb..fb87fd059b3f 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c
> @@ -4680,7 +4680,7 @@ static int gfx_v10_0_gfx_ring_init(struct amdgpu_de=
vice *adev, int ring_id,
>         irq_type =3D AMDGPU_CP_IRQ_GFX_ME0_PIPE0_EOP + ring->pipe;
>         hw_prio =3D amdgpu_gfx_is_high_priority_graphics_queue(adev, ring=
) ?
>                         AMDGPU_GFX_PIPE_PRIO_HIGH : AMDGPU_GFX_PIPE_PRIO_=
NORMAL;
> -       return amdgpu_ring_init(adev, ring, 1024, &adev->gfx.eop_irq, irq=
_type,
> +       return amdgpu_ring_init(adev, ring, 2048, &adev->gfx.eop_irq, irq=
_type,
>                                 hw_prio, NULL);
>  }
>
> @@ -9724,8 +9724,10 @@ static const struct amdgpu_ring_funcs gfx_v10_0_ri=
ng_funcs_gfx =3D {
>                 8 + 8 + /* FENCE x2 */
>                 2 + /* SWITCH_BUFFER */
>                 8 + /* gfx_v10_0_emit_mem_sync */
> -               2, /* gfx_v10_0_ring_emit_cleaner_shader */
> -       .emit_ib_size =3D 4, /* gfx_v10_0_ring_emit_ib_gfx */
> +               2 + /* gfx_v10_0_ring_emit_cleaner_shader */
> +               4, /* FRAME_CONTROL start and end */
> +       .emit_ib_size =3D 4 + /* gfx_v10_0_ring_emit_ib_gfx */
> +               4, /* FRAME_CONTROL end and start when the secure flag ch=
anges */
>         .emit_ib =3D gfx_v10_0_ring_emit_ib_gfx,
>         .emit_fence =3D gfx_v10_0_ring_emit_fence,
>         .emit_pipeline_sync =3D gfx_v10_0_ring_emit_pipeline_sync,
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v11_0.c
> index 16b211174c8d..24495d07fd6a 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> @@ -1247,7 +1247,7 @@ static int gfx_v11_0_gfx_ring_init(struct amdgpu_de=
vice *adev, int ring_id,
>         irq_type =3D AMDGPU_CP_IRQ_GFX_ME0_PIPE0_EOP + ring->pipe;
>         hw_prio =3D amdgpu_gfx_is_high_priority_graphics_queue(adev, ring=
) ?
>                 AMDGPU_GFX_PIPE_PRIO_HIGH : AMDGPU_GFX_PIPE_PRIO_NORMAL;
> -       return amdgpu_ring_init(adev, ring, 1024, &adev->gfx.eop_irq, irq=
_type,
> +       return amdgpu_ring_init(adev, ring, 2048, &adev->gfx.eop_irq, irq=
_type,
>                                 hw_prio, NULL);
>  }
>
> @@ -7047,8 +7047,10 @@ static const struct amdgpu_ring_funcs gfx_v11_0_ri=
ng_funcs_gfx =3D {
>                 22 + /* SET_Q_PREEMPTION_MODE */
>                 8 + 8 + /* FENCE x2 */
>                 8 + /* gfx_v11_0_emit_mem_sync */
> -               2, /* gfx_v11_0_ring_emit_cleaner_shader */
> -       .emit_ib_size =3D 4, /* gfx_v11_0_ring_emit_ib_gfx */
> +               2 + /* gfx_v11_0_ring_emit_cleaner_shader */
> +               4, /* FRAME_CONTROL start and end */
> +       .emit_ib_size =3D 4 + /* gfx_v11_0_ring_emit_ib_gfx */
> +               4, /* FRAME_CONTROL end and start when the secure flag ch=
anges */
>         .emit_ib =3D gfx_v11_0_ring_emit_ib_gfx,
>         .emit_fence =3D gfx_v11_0_ring_emit_fence,
>         .emit_pipeline_sync =3D gfx_v11_0_ring_emit_pipeline_sync,
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v13_0.c
> index c06fa6b9b299..48bb10bba677 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
> @@ -998,7 +998,7 @@ static int gfx_v13_0_gfx_ring_init(struct amdgpu_devi=
ce *adev, int ring_id,
>         sprintf(ring->name, "gfx_%d.%d.%d", ring->me, ring->pipe, ring->q=
ueue);
>
>         irq_type =3D AMDGPU_CP_IRQ_GFX_ME0_PIPE0_EOP + ring->pipe;
> -       r =3D amdgpu_ring_init(adev, ring, 1024, &adev->gfx.eop_irq, irq_=
type,
> +       r =3D amdgpu_ring_init(adev, ring, 2048, &adev->gfx.eop_irq, irq_=
type,
>                              AMDGPU_RING_PRIO_DEFAULT, NULL);
>         if (r)
>                 return r;
> @@ -5524,8 +5524,10 @@ static const struct amdgpu_ring_funcs gfx_v13_0_ri=
ng_funcs_gfx =3D {
>                 5 + /* HDP_INVL */
>                 8 + 8 + /* FENCE x2 */
>                 8 + /* gfx_v13_0_emit_mem_sync */
> -               2, /* gfx_v13_0_ring_emit_cleaner_shader */
> -       .emit_ib_size =3D 4, /* gfx_v13_0_ring_emit_ib_gfx */
> +               2 + /* gfx_v13_0_ring_emit_cleaner_shader */
> +               4, /* FRAME_CONTROL start and end */
> +       .emit_ib_size =3D 4 + /* gfx_v13_0_ring_emit_ib_gfx */
> +               4, /* FRAME_CONTROL end and start when the secure flag ch=
anges */
>         .emit_ib =3D gfx_v13_0_ring_emit_ib_gfx,
>         .emit_fence =3D gfx_v13_0_ring_emit_fence,
>         .emit_pipeline_sync =3D gfx_v13_0_ring_emit_pipeline_sync,
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c b/drivers/gpu/drm/amd/=
amdgpu/gfx_v9_0.c
> index c343224423d3..7b90715a2060 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
> @@ -2355,7 +2355,7 @@ static int gfx_v9_0_sw_init(struct amdgpu_ip_block =
*ip_block)
>                 /* disable scheduler on the real ring */
>                 ring->no_scheduler =3D adev->gfx.mcbp;
>                 ring->vm_hub =3D AMDGPU_GFXHUB(0);
> -               r =3D amdgpu_ring_init(adev, ring, 1024, &adev->gfx.eop_i=
rq,
> +               r =3D amdgpu_ring_init(adev, ring, 2048, &adev->gfx.eop_i=
rq,
>                                      AMDGPU_CP_IRQ_GFX_ME0_PIPE0_EOP,
>                                      AMDGPU_RING_PRIO_DEFAULT, NULL);
>                 if (r)
> @@ -2373,7 +2373,7 @@ static int gfx_v9_0_sw_init(struct amdgpu_ip_block =
*ip_block)
>                         ring->is_sw_ring =3D true;
>                         hw_prio =3D amdgpu_sw_ring_priority(i);
>                         ring->vm_hub =3D AMDGPU_GFXHUB(0);
> -                       r =3D amdgpu_ring_init(adev, ring, 1024, &adev->g=
fx.eop_irq,
> +                       r =3D amdgpu_ring_init(adev, ring, 2048, &adev->g=
fx.eop_irq,
>                                              AMDGPU_CP_IRQ_GFX_ME0_PIPE0_=
EOP, hw_prio,
>                                              NULL);
>                         if (r)
> @@ -7631,8 +7631,10 @@ static const struct amdgpu_ring_funcs gfx_v9_0_rin=
g_funcs_gfx =3D {
>                 8 + 8 + /* FENCE x2 */
>                 2 + /* SWITCH_BUFFER */
>                 7 + /* gfx_v9_0_emit_mem_sync */
> -               2, /* gfx_v9_0_ring_emit_cleaner_shader */
> -       .emit_ib_size =3D 4, /* gfx_v9_0_ring_emit_ib_gfx */
> +               2 + /* gfx_v9_0_ring_emit_cleaner_shader */
> +               4, /* FRAME_CONTROL start and end */
> +       .emit_ib_size =3D 4 + /* gfx_v9_0_ring_emit_ib_gfx */
> +               4, /* FRAME_CONTROL end and start when the secure flag ch=
anges */
>         .emit_ib =3D gfx_v9_0_ring_emit_ib_gfx,
>         .emit_fence =3D gfx_v9_0_ring_emit_fence,
>         .emit_pipeline_sync =3D gfx_v9_0_ring_emit_pipeline_sync,
> @@ -7689,8 +7691,10 @@ static const struct amdgpu_ring_funcs gfx_v9_0_sw_=
ring_funcs_gfx =3D {
>                 8 + 8 + /* FENCE x2 */
>                 2 + /* SWITCH_BUFFER */
>                 7 + /* gfx_v9_0_emit_mem_sync */
> -               2, /* gfx_v9_0_ring_emit_cleaner_shader */
> -       .emit_ib_size =3D 4, /* gfx_v9_0_ring_emit_ib_gfx */
> +               2 + /* gfx_v9_0_ring_emit_cleaner_shader */
> +               4, /* FRAME_CONTROL start and end */
> +       .emit_ib_size =3D 4 + /* gfx_v9_0_ring_emit_ib_gfx */
> +               4, /* FRAME_CONTROL end and start when the secure flag ch=
anges */
>         .emit_ib =3D gfx_v9_0_ring_emit_ib_gfx,
>         .emit_fence =3D gfx_v9_0_ring_emit_fence,
>         .emit_pipeline_sync =3D gfx_v9_0_ring_emit_pipeline_sync,
>
> ---
> base-commit: 38541b3d475e3eac453e1064014d5d4356383075
> change-id: 20261202-gfx-frame-cntl-d0b829405080
>
> Best regards,
> --
> Eren =C3=96zen <erenozen@protonmail.com>
>
>
