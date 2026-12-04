Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FEC5606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 16:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0vkez7Z3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 24BE81130C7;
	Fri,  4 Dec 2026 16:05:57 +0000 (UTC)
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com
 [209.85.160.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F89B1130C7
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 16:05:51 +0000 (UTC)
Received: by mail-oa1-f47.google.com with SMTP id
 586e51a60fabf-4bdbc87e007so36225fac.1
 for <amd-gfx@lists.freedesktop.org>; Fri, 04 Dec 2026 08:05:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796400350; cv=none;
 d=google.com; s=arc-20260327;
 b=HWKIgn5bvv1IhvbLixoM9SMu1Z9RwzIcIuD3LlXhYS3LFQ33eXWbXPbUk9QqZpfGze
 IbCKlYpFxeAl0zHDfCZWNOAfEtIozGhnCeRpjROMhGZ/Tzg5Cxqd55cJtKiVW3s3K2Eo
 zUfQxzfIuelaU6+FNSC+vmRbSAcmzteD6s38Qi1dpg+U2kYktx0Uf89n9h/HzCKDuEDp
 FduzLNl7q5gn0/YR/fcCt1XSNtEzfDdjQ+Bf/i3RjbXwDKDMStQ3D1h9ofEWrubcO3Qj
 TxcXPU8Jr0DB/PQTf7x8Cwgmool+pz7DWktvR9oQnOYA9HCBVhasI++D3R7l9Aln6Fxn
 H5oQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=TkB/6xhgrL4rX4i0PdvlZ7auml0A/l01+koMSPJqptk=;
 fh=yOFbcYdm4HDo8TRYPYDhXEvSpqZ/dcZEcioWJ5jeazY=;
 b=ib5GCFvAV8xv2ZfnKuIcZnOMgRf+A5fs9TV/olqMJXSCzSjFO66sIb4Y9hgZSTRf7A
 i7vJz3dtMACYnAlqGdrAb8+aHyHaXdhJd++3bMRf3OfTIiXgBtJ6nc3EWhHa61LxtAFY
 tmNkv13TntxLfl4RMQ/9oTGuOup23E8lF5ksAebUnn5RXrkB4K1a/mUBhWg8J3gTduGn
 LOi/uMFGWNL/58cjd+onqd13ulmPLqsgjHUynfZ8EakKHOda82CzhVusNnO4b9fyXUMN
 bMRkBbBKaCM0cFQWqCfLwjnuYczuA3eJu2LbLpnjQODuo8UA9Wyvpc0UiY+BcbbL87k1
 y1vQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796400350; x=1797005150; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=TkB/6xhgrL4rX4i0PdvlZ7auml0A/l01+koMSPJqptk=;
 b=0vkez7Z3ERqJF/Tj6IOj+ZzvBV4jfqjGRdCsvf9ygyKfS2OKy/JMubCKzrjPBQV21q
 NPpHRdR5L4r4/iQR3daPJdpe/DGgDmQFMCV2YAAbnEI7G0vTIxBZEk4oxAuTVBOYl7Kw
 H64TaQvJ4X++hxnhOdpOLYxVyQye+4z/vHMGMl5cbYA1tzPT/LIA+7vc0WWAfVP+hJfl
 Tw56CKzG4SE9nVnoZV6aYCd2Yr4/uC1Lv9ericxPNIewAaoZ0bUjF7SWb4H8GuW2EA58
 1/qaaKxV7VQBnjSsCT8WXgokLVHbIK5L1Dx+Jg4yx9xRjyIx8LKgJp1DrlFaxSgLMEEy
 J8ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796400350; x=1797005150;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TkB/6xhgrL4rX4i0PdvlZ7auml0A/l01+koMSPJqptk=;
 b=TmtM1nAj2hdrsPjabTEQ9ET2X9eKk5ut0sp4lXE4qAcoNyjy1CsWsxvtDAMkF3mVRX
 0LWQBCjprP/0W8CDGCdnGGmGnpHFjmYlfnQPxWySo6BaTI27SQCilzvlJE/WDGLhLrNz
 SMjSlOl2SRDC5ybzHlEERg+V+GIgdOukIL7gJYoC3RSd6sLyt/yFVvK6F397aehceRET
 iTp9SlrGPNJAYGNacHTsxuSAZuYQeyMur1/wMVUu1DruXioi8auw6pQ5HqbFWT1mpnC3
 MPRzFLu476/r1NdGfAm49vvZI1YfN/8Hv4ug7dH1nz/AWOUXqr3gOLOSx5/yrEUsNAZ4
 RO0g==
X-Gm-Message-State: APuU4Z/ilrMau5lmca8zuVllkoc6AGhdZL54Z+4JXkggVl5ZV42Xqmbc
 cqeuivuWqCQ8dCEQ0LZf7oGtshpatsMxztLxuM/I2NsZkztMIhkSy5Fu7Bm7owQVIbj4/ceVXcE
 P/b9RfQZsJ3SKlZsQn/Pn7JPC+4Hk1tc=
X-Gm-Gg: AZFdTZek6SuhqZtBDAOMuTCWGRpNwptRRyw66/UCnA/rdRu3hbiId7NXEYKN8xxneKm
 1/LpBg5mKJdiCM+Pspy15gXeDSARfS9n9MFFhT3lPJizmGbD6FHo+9XKGWD9NbT7JEma2JWaBYZ
 rfEkIlMbJ1JkUQQTZhPTpWaJCll7AJv92LAptN168Vm+PoZu+QZ4Z+//ADKRX8rLSSI6QXbjfYY
 ozcBoRybOPSRI7nC8khTTCfgRNFZfLcJzkF1yXuAKj6C4E9DA0EY2Y69sAYVTdVKA3h//xdIfRN
 vStdJMYI1Ai6n8HmcCrDKy/igIkrsZGTWpCDOD7HajlC88FThdrD5gaH35PDOht+JO8MT6mVU5v
 HnlRobtQq7DHRu6fWrmjnihqji6Ep34Rrh/VTI18b8W8XyUvOxx4FalAZ5YtrPJF0GWYuiaUoTI
 XkQG4jWp8vYFe+KMABS24lM++ryKvZHuVMgCfwoI+wnG46PU5Fx3DawEnLxnt8
X-Received: by 2002:a05:6820:c2ce:10b0:71a:ef18:ef3 with SMTP id
 006d021491bc7-71bf18d0827mr2407523eaf.0.1796400350043; Fri, 04 Dec 2026
 08:05:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204142408.988734-1-Frank.Min@amd.com>
 <20261204142408.988734-2-Frank.Min@amd.com>
In-Reply-To: <20261204142408.988734-2-Frank.Min@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Fri, 4 Dec 2026 11:05:38 -0500
X-Gm-Features: Aa3M54qw8-eT4L_5wh331cG-8F-eiti6aaMzpppZdroOo3htk5rxIiBoOKxMVvQ
Message-ID: <CADnq5_N+XB8YPyRLLcW-m8ocxfZKrYa+OHAwyYg+Ub5QOwc6_Q@mail.gmail.com>
Subject: Re: [PATCH 2/9] drm/amdgpu: disable gfx 13 pipe 1 ring
To: Frank Min <Frank.Min@amd.com>
Cc: amd-gfx@lists.freedesktop.org, Hawking Zhang <Hawking.Zhang@amd.com>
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

On Fri, Dec 4, 2026 at 9:31=E2=80=AFAM Frank Min <Frank.Min@amd.com> wrote:
>
> Disable gfx13 pipe 1 ring usage from the driver.
>
> Signed-off-by: Frank Min <Frank.Min@amd.com>
> Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c | 3 ++-
>  drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c  | 9 +++++++--
>  2 files changed, 9 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_gmc.c
> index 75c3ded068db5..1a1d176357b30 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
> @@ -676,7 +676,8 @@ int amdgpu_gmc_allocate_vm_inv_eng(struct amdgpu_devi=
ce *adev)
>                     ring =3D=3D &adev->mes.ring[1] ||
>                     ring =3D=3D &adev->umsch_mm.ring ||
>                     ring =3D=3D &adev->cper.ring_buf ||
> -                   ring =3D=3D &adev->gfx.kiq[0].ring)
> +                   ring =3D=3D &adev->gfx.kiq[0].ring ||
> +                   ring =3D=3D &adev->gfx.gfx_ring[1])

Won't this break other parts which use gfx ring 1?  I think this patch
should be dropped.

Alex

>                         continue;
>
>                 /* Skip if the ring is a shared ring */
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v13_0.c
> index c06fa6b9b2991..f0ac919a43480 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
> @@ -990,10 +990,13 @@ static int gfx_v13_0_gfx_ring_init(struct amdgpu_de=
vice *adev, int ring_id,
>         ring->ring_obj =3D NULL;
>         ring->use_doorbell =3D true;
>
> -       if (!ring_id)
> +       if (!ring_id) {
>                 ring->doorbell_index =3D adev->doorbell_index.gfx_ring0 <=
< 1;
> -       else
> +       } else {
>                 ring->doorbell_index =3D adev->doorbell_index.gfx_ring1 <=
< 1;
> +               ring->no_scheduler =3D true;
> +       }
> +
>         ring->vm_hub =3D AMDGPU_GFXHUB(0);
>         sprintf(ring->name, "gfx_%d.%d.%d", ring->me, ring->pipe, ring->q=
ueue);
>
> @@ -3658,6 +3661,8 @@ static int gfx_v13_0_hw_init(struct amdgpu_ip_block=
 *ip_block)
>         if (r)
>                 return r;
>
> +       adev->gfx.gfx_ring[1].sched.ready =3D false;
> +
>         return r;
>  }
>
> --
> 2.43.0
>
