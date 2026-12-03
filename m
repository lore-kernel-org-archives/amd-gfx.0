Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9A7606A32C
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 21:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k12brN6n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 539B910E6AB;
	Thu,  3 Dec 2026 21:39:54 +0000 (UTC)
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com
 [209.85.210.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 65CA310E6AB
 for <amd-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 21:39:48 +0000 (UTC)
Received: by mail-ot1-f53.google.com with SMTP id
 46e09a7af769-86287bb539fso43593a34.0
 for <amd-gfx@lists.freedesktop.org>; Thu, 03 Dec 2026 13:39:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796333987; cv=none;
 d=google.com; s=arc-20260327;
 b=fEq2nY6GZJDfC2C56RRZQ2cBzUgdRX/2yjUiR+JUySuX3Q4yNBDxEhoo65w+GW19C+
 raStWeM9S95ukfFBb+BiFwjy73YXdf1sPM524Z4M6yxk8lJqAXcxunVBq6avP+nSgfnM
 u0WjuDa6xPha6JjyQ9exhQIQQlPCUvxzlmKRtUR1R9FtlpgiE/hcfaX0UMBj0HnYJ0u5
 HcO6qw1FYDrPsH/ciAXyknYRrRQRplGYD2Bk4lXilAOqPnlH2c4P1gUKCaiL88+7rXZW
 XZYOvSA+eKDiryRw4a5oe8BsS/QyHPsSs4II3hv3BodiE+zpWPjRXM/LM25SRagtSVy8
 9Udw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=HrUiqkZEb+SxjnLX8ZSaOB6bfSpou6Em/c/7i5hVCLU=;
 fh=/45gjGuTsRXXuy9qHMYursEbba++w8jxKF79kzzPP3M=;
 b=WxHgr17QrVLLbRJLIHDK6v079HGbLzthTDYGAdoZBPaLE6DBPLs9zOOiseJVd8ziK8
 IDUt+t/lZ8HSrbBZ9FavfH26yog9udAOH37S75Oc/XQn4/s7q7D8802jgOK7fAZRJWRQ
 N2Q+7DwrVvG9ZUP2R+cvhTECdIg+WgJkZdgElr8zOJB1OTKXIvtfoF3fBRHN3e6FzZmu
 oMR8mKP8/QS3lhPDMfls/9NWds4I0nJqbCn98H5ZT2H3jv/79CyEtvXZedescvpoHT8R
 PPW1OcyOc7glc5tU5VWBTt21PbQgusnlv4+9tLq8H5KnXyLDBv3iBrtQXHIV4fRkCphk
 5gog==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796333987; x=1796938787; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HrUiqkZEb+SxjnLX8ZSaOB6bfSpou6Em/c/7i5hVCLU=;
 b=k12brN6njnIDYt4rjMvtnqnN+Shj3HEmRyCHP+cya39Zk5c+2TNngC887S0czDtBHA
 ZbWcvF1fkYmmDqI3d4rqqaGMGbo+W2F88TwJxU0lGXgDrqGGm1ESN34ACSOn69Lwg2Gt
 3MGxmExyxBpp5kKDeEKwtceLrH4QKxwsZY3ehaoct4PzxR90ZQzeZRTV74McYCdj8OVU
 JgnwpoTpJ/c6ruVroP15jVq6NMmQM7qOzuAYNJqu6Jz14vl00gtKv4uOJX89H4v3x8tP
 vgshKjzticONilsA0G1Ec9K4O4AwtBKCWAzmPN6dvDsSowMs+SOsGIt4q/E0LOX2SzKw
 +RZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796333987; x=1796938787;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HrUiqkZEb+SxjnLX8ZSaOB6bfSpou6Em/c/7i5hVCLU=;
 b=gDwVUKLQz21xXveM0GPSg5BeHoheiUIVJA9aGvot54F/0D1m5OU+TTJkiuoni3oV6P
 Afrmdhyb/n7ocCwa5ogLTaAlrdX917IhVGVRbnHl22Ev7i4p37OviB3YO2gJz5GQ2o+P
 dAX0gbUgZRtgWTEB+WR76gC1eSRvNpxNk0FvpF1Bma/TiWrwvFsmzK+R6SVZXz7yi/3s
 XVVe8F2GqdRvDaoDC5PAV4vscO2W0MZsGqUU0BgybHygRVRofG4+2IR9tuanAkvUAsIN
 XfZdLPw6/gYh4UyBEtDfoAT0SAYLqFKXEKGPDic0OVgYveZEezC6ZeG7m4aq0stCmoPU
 5DOg==
X-Forwarded-Encrypted: i=1;
 AL+hErHItqUBqkMIxSToVy0pJqqQaOj3A3SJ4B2tbWhp6WZe8tD259YaVjGZm/Ovnvg2tIUDzycIRsj9@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/TpmUB49Uoah3Zv61DT0D0fxxSyp1wgfNoEUHqW15TG0P3zZFP
 wnxBStaBW43h2HSlJugIHps1oCpCPq+RuVRNP5+80jnhjAWsoS9PdfCWlfJH2LA454TjHiDW8oR
 2gsffEBvPBn7XJMlzphHl3iVw4D3fdvY=
X-Gm-Gg: AZFdTZcsFuyadojFfNoBQdI/Kg5HHh9Pcj4CVsvUgJtRK79/S8A/sTdLfda9UOzuyK9
 sWmyM8dg3/pU8dBIC/hOCdRISzVxAqx5zgDEj6SaDhQxhZV1IEufYsISW4qfeyrxIZ4sC9G1M2p
 LQHd7tnGglird9DaUwbrmcc2mF6u1Hf7+SLGDr3wrnxuQqjC1lydsM5Tdc+je91uqkJx2jyLp9J
 p3XuE2r7mbCJvXrq1p6obb0R8FnCNeHzuMiNwsMBTVizauvdhcUSsFEH+v+yY5W6YukZwopBPre
 4yZsRXPFYjqZEdYdNk31QE4FM71PBSCJoQhWBMSztJu0pzr9NfaccMgdDfJFdNE0S4kmo+7LWWn
 BjV75/GdEbdPdpmoe+rwOyBjGMzBd8d4AfAPnSpH7ANGQhf3G15tvI63WGsT0fbTSuwhn3OVFKV
 2vjWDpuF91sQhObiQ+fzFxD/u6EkjtpA5xRdrvyFauM30z4IepMiInqeya3cI=
X-Received: by 2002:a05:6820:5291:b0:71b:c1a8:c624 with SMTP id
 006d021491bc7-71be2d0c596mr2965081eaf.2.1796333987377; Thu, 03 Dec 2026
 13:39:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202212247.2174902-1-julianbraha@gmail.com>
In-Reply-To: <20261202212247.2174902-1-julianbraha@gmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 3 Dec 2026 16:39:36 -0500
X-Gm-Features: Aa3M54pNhhXNLgwbbaDsh1x2rInHcnIoPcyZtpxv5-A_FFic-te4J6Q--PuZ2Ho
Message-ID: <CADnq5_MRZJAtgp8Uh+2oQBXP+jYvQbDy+O3gvvACokz5NmZGXg@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: cleanup dead dimgrey_cavefish_reg_init.c
To: Julian Braha <julianbraha@gmail.com>
Cc: alexander.deucher@amd.com, christian.koenig@amd.com, airlied@gmail.com, 
 simona@ffwll.ch, linux-kernel@vger.kernel.org, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org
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

On Wed, Dec 2, 2026 at 4:23=E2=80=AFPM Julian Braha <julianbraha@gmail.com>=
 wrote:
>
> Commit 0d055f09e121 ("drm/amdgpu: drop navi reg init functions") removed
> several other navi register init files, but seems to have accidentally
> missed this file:
>     drivers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c
>
> It is not referenced in any Makefiles and not included by any other
> C source files, making it dead code. Let's remove it.
>
> Signed-off-by: Julian Braha <julianbraha@gmail.com>
> ---
>  .../amd/amdgpu/dimgrey_cavefish_reg_init.c    | 54 -------------------
>  1 file changed, 54 deletions(-)
>  delete mode 100644 drivers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.=
c
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c b/dri=
vers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c
> deleted file mode 100644
> index e9f177e9e3cf..000000000000
> --- a/drivers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c
> +++ /dev/null
> @@ -1,54 +0,0 @@
> -/*
> - * Copyright 2020 Advanced Micro Devices, Inc.
> - *
> - * Permission is hereby granted, free of charge, to any person obtaining=
 a
> - * copy of this software and associated documentation files (the "Softwa=
re"),
> - * to deal in the Software without restriction, including without limita=
tion
> - * the rights to use, copy, modify, merge, publish, distribute, sublicen=
se,
> - * and/or sell copies of the Software, and to permit persons to whom the
> - * Software is furnished to do so, subject to the following conditions:
> - *
> - * The above copyright notice and this permission notice shall be includ=
ed in
> - * all copies or substantial portions of the Software.
> - *
> - * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRE=
SS OR
> - * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILI=
TY,
> - * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SH=
ALL
> - * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES=
 OR
> - * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
> - * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
> - * OTHER DEALINGS IN THE SOFTWARE.
> - *
> - */
> -#include "amdgpu.h"
> -#include "nv.h"
> -
> -#include "soc15_common.h"
> -#include "soc15_hw_ip.h"
> -#include "dimgrey_cavefish_ip_offset.h"
> -
> -int dimgrey_cavefish_reg_base_init(struct amdgpu_device *adev)
> -{
> -       /* HW has more IP blocks,  only initialize the block needed by dr=
iver */
> -       uint32_t i;
> -       for (i =3D 0 ; i < MAX_INSTANCE ; ++i) {
> -               adev->reg_offset[GC_HWIP][i] =3D (uint32_t *)(&(GC_BASE.i=
nstance[i]));
> -               adev->reg_offset[HDP_HWIP][i] =3D (uint32_t *)(&(HDP_BASE=
.instance[i]));
> -               adev->reg_offset[MMHUB_HWIP][i] =3D (uint32_t *)(&(MMHUB_=
BASE.instance[i]));
> -               adev->reg_offset[ATHUB_HWIP][i] =3D (uint32_t *)(&(ATHUB_=
BASE.instance[i]));
> -               adev->reg_offset[NBIO_HWIP][i] =3D (uint32_t *)(&(NBIO_BA=
SE.instance[i]));
> -               adev->reg_offset[MP0_HWIP][i] =3D (uint32_t *)(&(MP0_BASE=
.instance[i]));
> -               adev->reg_offset[MP1_HWIP][i] =3D (uint32_t *)(&(MP1_BASE=
.instance[i]));
> -               adev->reg_offset[VCN_HWIP][i] =3D (uint32_t *)(&(VCN0_BAS=
E.instance[i]));
> -               adev->reg_offset[DF_HWIP][i] =3D (uint32_t *)(&(DF_BASE.i=
nstance[i]));
> -               adev->reg_offset[DCE_HWIP][i] =3D (uint32_t *)(&(DCN_BASE=
.instance[i]));
> -               adev->reg_offset[OSSSYS_HWIP][i] =3D (uint32_t *)(&(OSSSY=
S_BASE.instance[i]));
> -               adev->reg_offset[SDMA0_HWIP][i] =3D (uint32_t *)(&(GC_BAS=
E.instance[i]));
> -               adev->reg_offset[SDMA1_HWIP][i] =3D (uint32_t *)(&(GC_BAS=
E.instance[i]));
> -               adev->reg_offset[SDMA2_HWIP][i] =3D (uint32_t *)(&(GC_BAS=
E.instance[i]));
> -               adev->reg_offset[SDMA3_HWIP][i] =3D (uint32_t *)(&(GC_BAS=
E.instance[i]));
> -               adev->reg_offset[SMUIO_HWIP][i] =3D (uint32_t *)(&(SMUIO_=
BASE.instance[i]));
> -               adev->reg_offset[THM_HWIP][i] =3D (uint32_t *)(&(THM_BASE=
.instance[i]));
> -       }
> -       return 0;
> -}
> --
> 2.56.0
>
