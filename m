Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E8D660A3812
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 16:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwbAlbtA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F74610EC2F;
	Fri,  4 Dec 2026 16:16:23 +0000 (UTC)
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com
 [209.85.161.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D6A2E10EC2F
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 16:16:16 +0000 (UTC)
Received: by mail-oo1-f53.google.com with SMTP id
 006d021491bc7-6b199e4ba99so46414eaf.1
 for <amd-gfx@lists.freedesktop.org>; Fri, 04 Dec 2026 08:16:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796400976; cv=none;
 d=google.com; s=arc-20260327;
 b=kEH6moJSxnBLYvPkb0ODpMYdS7JaRKqttLLhQK2Qbhf/jVqUAEgGBH4djOuPo46TII
 c8Guqn+HLoxQ1f38VDT6jLIPcqGY5rywPmbJvAvB5Lz6R4u7jBlRxKBzKXBeu3jZ2me6
 Yay0XAK78DEMA5mNJcqZQYCO/LiUhefmVghseOH88h1rupKtfK1Jkt1x3o9bdS9USnU7
 KBERoqBI4exCbd+ynVDOAHctcr77wAokbVbqYzHY06KKMs6k7ccLp2V4CC+0bui3AxVK
 c/uC1O7uDSEagb4A6dMIRxKjX5fD10jYlxv2ltrz3jNN4LD/Or9InMnG9qm3LQFYwLlx
 HgyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=iM9lOGOkv0Nqp+9zso3n5JvpxsYnulrvJ8jYvNSWnzM=;
 fh=yOFbcYdm4HDo8TRYPYDhXEvSpqZ/dcZEcioWJ5jeazY=;
 b=Nv1hAr+CeER7IM8btNQK+Z9uiu3Kpu7OqNp71IVUcxR5f/MUucwF2Dsx9lZuvrL0gI
 qFVuazQbiZjbbtZY1pAJC0aC9l+cljpoPZpobAhYd+aq1FDlUuuCK31zDe7fP+SgTn2v
 Vcirsy8h++lkh0ZyWrTOE3fmybOmJtp7wcRm8x18RdjLYdPmLHA0CKRvzSf/+an7HDnZ
 F+YxhFBqwuHjsgYbd+BoCwdSGrT1Wp1l2GsJ56d04Z/9Q6aMPTfd5M3vZ8kuwJKiIcvM
 BPD1DFhpLpnsAew32XoX3uL1bpdhePk+SYnmGZT7dKHuIZkNw28fSexrj6bxqm2G+C1c
 gD3Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796400976; x=1797005776; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=iM9lOGOkv0Nqp+9zso3n5JvpxsYnulrvJ8jYvNSWnzM=;
 b=BwbAlbtALCwvY/qMvzuk3Xr7PidduonOzSXB2+u9wAgBigu+yIyP9JWt6k2RMS65qR
 ZIf27mYSPFoxZ2OJqDTcd7LVaaFe5Dr2jB0ARioyCjVFEPIKRhM2pD7xFj90rplGBxdH
 ZkYKsMaAxTttv3mQVxWxW8+0zRZoR+VELEKtSLp5yhdisjkDv/7L6AfMsnI73rxnqpHq
 vDLxK9sz4bHp4Hdcu8oS2DUqH2hOITiwHVh66XpOY1nRiWL+fKvFPSVPka7c+sVRDaui
 yYm/6ndi0cp7TrMrujGt59oKvD+tz4/iSrdywY0d5FdZazhum1UqRPYgSfhy3XdsHU2I
 hHTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796400976; x=1797005776;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iM9lOGOkv0Nqp+9zso3n5JvpxsYnulrvJ8jYvNSWnzM=;
 b=QD89IUuuN1SAgDaTSZrRRTyHlm3PGLLgSipUcSSxauiohsV2ahz+5f0UgK3eskb4QH
 hrNqMdHXJrPUFAzvJAadkRKp5jG3XmsV93iFkMP6uAVBPFp3e4oOSZg45vQYHk3IPpRu
 +J27blUhlhXr7oHnCkkJvsbKVw3zRd36fZmfWIsC8qVG1wgIVRhTS/Nkkoe8rEA/eKwD
 JLY9JXkctHJP6pbBGYN45MwGico0H7ZIFROXzffxXZrp3FGfZ2a2ttn2RRKC6y0seGtC
 EFUhOKEfaz0RyOQSNzyjl3+ewcQr++bi8KRZ+J8GpaYIaeovcyTQSa0xDY3CuCHeNPjJ
 j9Cw==
X-Gm-Message-State: APuU4Z8CHoD/q0VM+t7eeKGLJxWGxNUmOrmCDN05ejn0AcnH/aAnK3Fw
 3geFwq5+Iu+pCnNwNV8AKHUL0EKOPhVUYF1SVZOCAXfws1Oj8wU9JojfptpoA6mDuZ9ZKt/8BIf
 pm1Hkw96IgpK+GMyWggT+S+VlXKRTJPenbjjg
X-Gm-Gg: AZFdTZfbEJ7Zz5ZDRzUz87UYU9Y8J9m76svPqLVKUS9KNiFgser8ldlp1sslrw2LaKw
 qK1rFhipoSfHJ+5jY3lSHq0vqnPynMGR9NILGTuBWnuEPt+i7tnkHmCMX2W2zTqVrW3AKx2dMyb
 9YUUyLQBpNZ3/8o/ygWeU+dOFA4TcNNlSphlDoZZYDMIMQGxf5mwD90MtV8duLq4PuoSqQf0xBx
 eY4Y7a/kgHFf6cm4KAbxLhtDEUjEEHV+hhz2gJyOV62WsHISVkue7Ei9mYvU2knOTUNjHZLXW1F
 nnHMKlRtgQ/FrFR/C2QVyMGPcU3aMdSaf4w96Y21vxyFgv1NSlh5ZXEDNRXrPL3PJ+wG9n7hwiU
 GpKpp/gJ5J6Gb+HqaFdh1vordOe3t4DTM18+u6Q2crJ5zNJExUBei7X8gU70Bmf3dAnw0xwBBSp
 7s6QoGDWWJ+g0M9E8u5NJrwuobtonulUX9ks6Kfzfz/zK4y1feVtSyx7dSgyg=
X-Received: by 2002:a05:6820:c2ce:10b0:71a:ef18:ef3 with SMTP id
 006d021491bc7-71bf18d0827mr2456295eaf.0.1796400975810; Fri, 04 Dec 2026
 08:16:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204142408.988734-1-Frank.Min@amd.com>
In-Reply-To: <20261204142408.988734-1-Frank.Min@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Fri, 4 Dec 2026 11:16:03 -0500
X-Gm-Features: Aa3M54pC9RsJB3Iyjgn4zta8bBILym7sH4Yu8PNG_Ye8yFfJlz6rJUUJ2UXMcF0
Message-ID: <CADnq5_MGV5tqQEqq6VD9Yajd6VCTJv52BiEs3ADVDozBAXBxZA@mail.gmail.com>
Subject: Re: [PATCH 1/9] drm/amdgpu: skip vm inv for kiq ring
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

On Fri, Dec 4, 2026 at 10:01=E2=80=AFAM Frank Min <Frank.Min@amd.com> wrote=
:
>
> skip vm inv for kiq ring
>
> Signed-off-by: Frank Min <Frank.Min@amd.com>
> Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
> --->  drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_gmc.c
> index 23354bf366880..75c3ded068db5 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
> @@ -675,7 +675,8 @@ int amdgpu_gmc_allocate_vm_inv_eng(struct amdgpu_devi=
ce *adev)
>                 if (ring =3D=3D &adev->mes.ring[0] ||
>                     ring =3D=3D &adev->mes.ring[1] ||
>                     ring =3D=3D &adev->umsch_mm.ring ||
> -                   ring =3D=3D &adev->cper.ring_buf)
> +                   ring =3D=3D &adev->cper.ring_buf ||
> +                   ring =3D=3D &adev->gfx.kiq[0].ring)

Per Sashiko's comments, I think this skip all KIQ rings.

Alex

>                         continue;
>
>                 /* Skip if the ring is a shared ring */
> --
> 2.43.0
>
