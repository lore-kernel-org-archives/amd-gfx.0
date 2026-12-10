Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2823606A32D
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 14:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rv9mcODp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 74FB610E8AE;
	Thu, 10 Dec 2026 14:29:07 +0000 (UTC)
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com
 [209.85.210.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6470610E8AE
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 14:29:01 +0000 (UTC)
Received: by mail-ot1-f53.google.com with SMTP id
 46e09a7af769-85d6d6d855bso192519a34.1
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 06:29:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796912940; cv=none;
 d=google.com; s=arc-20260327;
 b=iATzsqrQ1fHYTxDefa5nniKZHX/nTeCJkbzch1NMYlD32uo4C/iMbbrZQ+1DkOatbY
 DJRcBNF1xGmsOk8x/GJ/ULGUNW+3dTDABbfb053zFVoTBq9oPxHJs7EYzz7mkYCvdV9g
 Tu4KN/dOKg9m+wyjLCR0jMPByNPk2F45NGyysmk/8+2CWpldStqT1VdDiyX8F+xlDaNn
 IN4UqciocCBU5MN/W8tjG0BZ/qMvf4UvDqlZoDvicoLSkXh/JJrxZ1Za+u+uDpsrvCYW
 N0IGvhi9Tc1wjhY9VSrA7/9X5o+LZDklpB2rJ1NpgZkS94L5/DAyokFgho3C8JhC5e6o
 37/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=blNi1FN7G1XH/t5OWtmbGRVhCsZMBKzQTLfFs+S4hBs=;
 fh=IY98SR0cNO93Tj0qH750yd04bAXFkNbDKtBTzSqo1Bw=;
 b=PBw9ejDwd5LKyJEMxXvKD/JKPYOsp0SJSeoxhMzGzTdOCXWxpaFPN3HRNeJN10DGci
 coPP+GvmdNKf0KLh/dDk5MHSZ9NWOzf29aLon7ONC3+qEOEjWpYTZ90F3GuN5jj+n1+Q
 Izu8Y1Qa9uI1NgxkZ18rzGCXQQSY2BCc5eaJEFBU9jX3hpnRYfnBfRZY1ZRHmnaMLHco
 KCBFNUJp2i1IZn0ilutk8FwmZFIFMKbOx9qQwv9zP0IgclszDFLTFzRLtETb9ganOIuR
 lKtqCAcZk/sV/GW6eSPF7Y7HcnBlhzVhKNgHSelqPROTiN1JsA6nq+4qR6+FN3XytS7k
 WwOw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796912940; x=1797517740; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=blNi1FN7G1XH/t5OWtmbGRVhCsZMBKzQTLfFs+S4hBs=;
 b=rv9mcODpnnH2qrg29r/ynsJHkY7yZaYfi34eOULsyJVDYs3MAUejJb2Nz90nuNqF3y
 Jge32v61e7/5mV30JlmOQrL10LwSA/kr0Kaf9NNTXr3q3y8679m124OdKhc72j6GMg+W
 0SVWJisCNLKdBfoc+Wq+IQmJi3GBXCxapRi4Pr/tz3JOo3emRd5fU1LFY/9Q7wQeWItJ
 7rZv0Nv62Ism1NEbmJNcayVOnku7rkiencTI9cx7IlzykmjKlMDB7ebtgD6lp05EbbQt
 z2umYhEJNAGibcCKmwfsWeIh9F0weShBIkBGhTdIo6Adj0Au3APGhR0k4Rd93O2bbZhk
 g2EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796912940; x=1797517740;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=blNi1FN7G1XH/t5OWtmbGRVhCsZMBKzQTLfFs+S4hBs=;
 b=SliLEFeABAtsaYfprPdr3dTJ0enMHqXgwzyqb+j5LRUgrpeWY502FT2I8P+ujfZQ3W
 AgGENIekf+/sDKmQYBEJp0hPaSe6VPkkUDCSXlRwNBdrCmffQ2DlbG9y4WxLdf+XLLpP
 eHZtg3gircL6T37QNG89eWYqv6wJqHZpTWZNwJK4CFgy2O21DTF1k2dGgnIguVGP7haP
 7tIgF55WVhmSjz8fMKnLB0OPzdFJjat87eXjfW0yVL1U+OKQetX4CJUFcxzQaUpr9DP3
 r0Ebr6eB2SjzwTjJVopkgu7gW7CN1LQ/Rm7nV7yPH4r/RQNIF8xLQQfLTm6w/Y8kQc13
 o4aA==
X-Gm-Message-State: APuU4Z9r8YvLcYnIjI1lxwo8i4SQVirpd0EmrfAJUwBsMOV2jifZfZTc
 9ekNOyUSlJn9cE6AjUFPegXz72Jgg+ND+EveL9PfeF+X4qq0DEsNWjSwCFg5IZJpEGGfjYh8QyL
 k8SrTWrglUtpFe1jcKOIM9hPpU7OdnCk=
X-Gm-Gg: AZFdTZe96H2PeqH5DIELcSb7KipZfgnRjI9nRoJuxQQI5qDmG8PGZ/4PONxxVgQg0Dc
 B0ZhvR+9DfBg7uyh+NVsj1TEzZHbSCLpgL+PPsYPqecSIfx9fuCtz/Hc+Rvv05pNXwzKKeyraC9
 KlzQyX19pQxw3k8zlWWMAsTRhEASMg8w+dZLKvAa/kfS/qsvB38qAJk1U+4qUXUqcHBVLdV315u
 rpjR+doZXfavHB2Yct1TQ5SKzO7CTx5eXMTEJZFsrf0pYkMKfARH6rgEgiOVGNZxj6q38+KkFI4
 ieQUhgn9njRbmQSOq3Vt7r9MoK5nZWg6RUNcgWUESqBexAVT+7w32TB+mIFVI7fIMw6G08hHY+h
 r5H1Gz3mSBtRLJGIdfeSvDNjgmYIAeBxNEBoFxQSYzVG4UFJKgldl61vH9LKF1jIOSMd4jZlbQa
 jnQRwP65ZHhqphsxaHiNhoLwGoa4DaTzZ68rXvzTxTvgO7Ocoob+jB5+l5fmY=
X-Received: by 2002:a4a:d10c:0:b0:70d:73e2:ff02 with SMTP id
 006d021491bc7-71c30bb655dmr3779642eaf.1.1796912940153; Thu, 10 Dec 2026
 06:29:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208181010.1883998-1-alexander.deucher@amd.com>
In-Reply-To: <20261208181010.1883998-1-alexander.deucher@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 10 Dec 2026 09:28:47 -0500
X-Gm-Features: Aa3M54qM80ttagQhFhzXZiqEBBv9OV8Du2rVKNUmjV-uFmw1orVFbVGRYP4idYU
Message-ID: <CADnq5_OhjrEWufuho5eXguwNz7q7TEWsL-QKb=BM1t1ZPLtQ2A@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu/gfx11: disable gfx pipe1 support
To: Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ping?

On Tue, Dec 8, 2026 at 1:16=E2=80=AFPM Alex Deucher <alexander.deucher@amd.=
com> wrote:
>
> Several users have reported problems with pipe1. Since
> other OSes don't use pipe1, best to align with them as well.
>
> Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6107
> Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6241
> Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6220
> Fixes: fec62b5e1425 ("drm/amdgpu/gfx11: enable gfx pipe1 hardware support=
")
> Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c | 19 +++----------------
>  1 file changed, 3 insertions(+), 16 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v11_0.c
> index 89ba11a144ea4..802506f6e0f35 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> @@ -51,7 +51,7 @@
>  #include "mes_userqueue.h"
>  #include "amdgpu_userq_fence.h"
>
> -#define GFX11_NUM_GFX_RINGS            2
> +#define GFX11_NUM_GFX_RINGS            1
>  #define GFX11_MEC_HPD_SIZE     2048
>
>  #define RLCG_UCODE_LOADING_START_ADDRESS       0x00002000L
> @@ -1692,11 +1692,7 @@ static int gfx_v11_0_sw_init(struct amdgpu_ip_bloc=
k *ip_block)
>         case IP_VERSION(11, 7, 0):
>         case IP_VERSION(11, 7, 1):
>                 adev->gfx.me.num_me =3D 1;
> -               if (adev->gfx.rs64_enable ||
> -                   adev->gmc.tmz_enabled)
> -                       adev->gfx.me.num_pipe_per_me =3D 1;
> -               else
> -                       adev->gfx.me.num_pipe_per_me =3D 2;
> +               adev->gfx.me.num_pipe_per_me =3D 1;
>                 adev->gfx.me.num_queue_per_pipe =3D 2;
>                 adev->gfx.mec.num_mec =3D 1;
>                 adev->gfx.mec.num_pipe_per_mec =3D 4;
> @@ -5338,16 +5334,7 @@ static int gfx_v11_0_early_init(struct amdgpu_ip_b=
lock *ip_block)
>                 adev->gfx.num_gfx_rings =3D 1;
>                 adev->gfx.num_compute_rings =3D 0;
>         } else {
> -               /* rs64 only supports one gfx pipe */
> -               if (adev->gfx.rs64_enable) {
> -                       adev->gfx.num_gfx_rings =3D 1;
> -               } else {
> -                       /* FW doesn't support TMZ on gfx pipe1 */
> -                       if (adev->gmc.tmz_enabled)
> -                               adev->gfx.num_gfx_rings =3D 1;
> -                       else
> -                               adev->gfx.num_gfx_rings =3D GFX11_NUM_GFX=
_RINGS;
> -               }
> +               adev->gfx.num_gfx_rings =3D GFX11_NUM_GFX_RINGS;
>                 adev->gfx.num_compute_rings =3D min(amdgpu_gfx_get_num_kc=
q(adev),
>                                                   AMDGPU_MAX_COMPUTE_RING=
S);
>         }
> --
> 2.56.1
>
