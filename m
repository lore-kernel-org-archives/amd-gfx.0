Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A92FD606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 20:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mLuwhrYW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 455AD112260;
	Tue, 15 Dec 2026 20:01:38 +0000 (UTC)
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com
 [209.85.210.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8FB5B112260
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 20:01:32 +0000 (UTC)
Received: by mail-ot1-f54.google.com with SMTP id
 46e09a7af769-862b273ed58so58261a34.2
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 12:01:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797364892; cv=none;
 d=google.com; s=arc-20260327;
 b=dnttrQPUZ2FqmgkTgOIvUto/sgPRVeWlaAWTTpxGKgQaXneBriDpREfrIfvONCBwHF
 jbWX1H241DLQU5etut5fUGg7lSe1CZr5lLlKdaAVRwQ+8wxqWVh7zL9lQ8yIyCkmVftQ
 SoUbwKPOhT27gbg5YUC3ebIIduElGVd2gVxmXCMT95/sB8OwCt1npQKfMPK/IthQRtpe
 D1sCz2Qiog++Y02nFILSjT0WrUdGBvAphxTpxYAIuCXbx00GxjwU4Jt7cOTMMg1Z2f+f
 ryYOk26852XCl2K+sO2CkmFzM5QMlnPpKfxV4qbMHmR9EK1sUk2pdd9Q7nWWl+rZBdrb
 jp5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=xLfMV/DazWnOeBUlXKEQcYAHfQFJ+/PFSknZQmY/VGg=;
 fh=06vUfRu6qgHISIAzuMaslbiDjpHG0m2gv0jlQWu/+mU=;
 b=YIfV/itB8ynlOyjiHGqw8KStkMdnhN1LOIWA4vPCLdGKvnSf4vTgftCB8d5Rn8C+dM
 xJcPCoJbZMt09+at9cVNLOIb98YykVRLd6VGuUivmq4X8ZN6RNe4M2qMxE0dSETDJdKJ
 oRruc6uAGMcgLitoo0eyho5Gi7iSHuOaSyoNkbOsCNZMeweNrKoM9iBgLJ496wlqwPz5
 l6zYWxJS/zuPnv0s0O4irrO/X6BiQgaPVEZb0dVj0+MPKNernzDbYssmZ+VXL2Rsz0jX
 2KXUhM8MEGlOQ9vr1QIphLsTNV82nxPyQym10k2XozpDRBv8cUD/1sCLp761RXU9PHGk
 lSKg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797364892; x=1797969692; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xLfMV/DazWnOeBUlXKEQcYAHfQFJ+/PFSknZQmY/VGg=;
 b=mLuwhrYWF//b0VxFxhGEpqyJ55tczbdxmMCCaJPea0ZQLSByC4pEZqCARJDtUxrDK8
 eGI3eY3ltj4vYBFZhvfDo/et2dO9Ao+WokyD6d/KDTn8m2jTrnV0FgrsvhoCknh98KNU
 VFw+7mqFW5yuEYNDIWpJ0kmb5nUkxMku0eaALqBugEfKDvbK8Uy4v9vfyhVETghe+IX1
 DeUhLa5oeZFKwMupfknSh5UldKomw+Wp7lXX7cZjSW7Feq4h/zJOzj0zXGrxhptmcuaF
 TZ92glNrUeIT1BydTIADTHZL9HSI5+AFx7meOgDdwzRYX1e0MUz5WGO2UMqLkfevvRss
 e+ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797364892; x=1797969692;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xLfMV/DazWnOeBUlXKEQcYAHfQFJ+/PFSknZQmY/VGg=;
 b=15nF11yZiGdjuK+F4RcfEnHr9iPinLc9PSaEKwsXw0zgksoX6AouPDdD9v7zfDk4Pi
 Ud/i4xckL8uMmALwEopzD57qvpUzN5oWi6gNMG4e8fE+kta3nlnRpnbOi3uOfFPGMOu7
 xbQDQBxKw+5mUOqpiORxItqRbxyBV6q3z+WlcuIeeaep6lsYounHVrgEi/7DKbobiUnV
 o8TOsIiOh6YibzWRNOFJ1lKUWeU0iY1/4KWxH+SxIzJ6kIobmghBYnKW0oBkiUPY8e9P
 tS3VWUXdPzv1Ug53nHKz/M6oPfxqSNC3omfn56x3KTVtYyYuGCKjYk+mEV3yCbiootuC
 nW+Q==
X-Gm-Message-State: AB4q+uGBsc7D1mBkGyHcyhQvrg8A7BTGoT5z3AayJFBSiLDp30exmLTT
 CZmAFDD+jkJrA8i1ZnT919LPQWgqlCTOb2/MgcXDztfd5ZxK1xNGL/51NNbv6NOLt4Gq/nOBREl
 Aj3UXXAymIjxP2OacWxZyxp81Eo5TXiE=
X-Gm-Gg: AZFdTZddcQgy8cC2qzIE+6rMf/S/eJKK1hNEsbmr6jnmmmAgVTdqz8Qtung9a2rUrMm
 N2TDEk8Ea36vjaacTOFC4lp3xXfmDtw1O5QlScCh/+ilOsA21tbqtJvaMDAhq5kGkuLlyCyLUjs
 Lfe+PR1jpOx9Y1blimMZKFAC90wkhX9inkr6Tay4218/vTrnlUwyRorYvqfJpsWE/N7Fc9ExUw5
 dh8QCOtXzQFCOhVUUnRd7Is1lS+Cv4unUP5LbJs1jrMcD/tcLY5FnfjMSfFpJziIMdbUhKXAPzt
 eH85UjVLx+Nj2DVvrKHyd/9S6/aHpvzr9mQEb/gtIOowhIrDohy7dWXlDdA+G/ijQW7SCw86Jll
 yk8zBK1TCrkQft3Rr7F0z0yAubtuX+GVa751pipYhNyIEudOI5g4MvLHiCIeAtd6daMDNQuylhX
 sfoNNkzomlGkOrSpfVRWCIfrT2B2HKtO9/Hgfuko7mYtT1BDFUaVJVcl4uUEKI
X-Received: by 2002:a9d:7f8f:0:b0:864:4499:f5ca with SMTP id
 46e09a7af769-866193f3774mr586139a34.0.1797364891522; Tue, 15 Dec 2026
 12:01:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <d3c0cac5-f44e-4fea-a99f-db0f40f9f840@amd.com>
 <20261215152749.1342-1-anaathan@amd.com>
 <20261215152749.1342-4-anaathan@amd.com>
In-Reply-To: <20261215152749.1342-4-anaathan@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Tue, 15 Dec 2026 15:01:17 -0500
X-Gm-Features: Aa3M54qLcg4F_RtsoE9cbgCSQT6xJOds_AdBrKHrpXCFdDnSezCKXySiRbcfVdQ
Message-ID: <CADnq5_M+3O9VHj2qYtfvm-uKWuYTL7T1gNMPvB8A4+_MSfSWMg@mail.gmail.com>
Subject: Re: [RFC PATCH 3/3] drm/amdgpu: exit s2idle BACO in resume_noirq
To: Abishek Naathan <anaathan@amd.com>
Cc: amd-gfx@lists.freedesktop.org, alexander.deucher@amd.com, 
 mario.limonciello@amd.com, Maharshii.Patel@amd.com, christian.koenig@amd.com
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

On Tue, Dec 15, 2026 at 10:46=E2=80=AFAM Abishek Naathan <anaathan@amd.com>=
 wrote:
>
> The HDA (audio) function of the GPU restores its PCI state in its
> resume_noirq callback, which runs right after the GPU's. With BACO
> exited from amdgpu_pmops_resume(), the chip is still in BACO at that
> point, the HDA state gets lost and the HDA driver reads all ones on
> resume, producing an error:
>
>   snd_hda_intel 0000:0b:00.1: CORB reset timeout#2, CORBRP =3D 65535
>
> Exiting BACO from a new resume_noirq callback instead. The device link
> between the two functions orders it before the HDA function's.
>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Abishek Naathan <anaathan@amd.com>

I would squash this into patch 2.

Alex

> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 17 ++++++++++++++---
>  1 file changed, 14 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_drv.c
> index d88aa4334..56afb093e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> @@ -2744,6 +2744,18 @@ static int amdgpu_pmops_suspend_noirq(struct devic=
e *dev)
>         return 0;
>  }
>
> +static int amdgpu_pmops_resume_noirq(struct device *dev)
> +{
> +       struct drm_device *drm_dev =3D dev_get_drvdata(dev);
> +       struct amdgpu_device *adev =3D drm_to_adev(drm_dev);
> +
> +       /* Leave BACO before the HDA function restores its state in resum=
e_noirq */
> +       if (!adev->in_s2idle_baco)
> +               return 0;
> +
> +       return amdgpu_device_baco_exit(adev);
> +}
> +
>  static int amdgpu_pmops_resume(struct device *dev)
>  {
>         struct drm_device *drm_dev =3D dev_get_drvdata(dev);
> @@ -2751,9 +2763,7 @@ static int amdgpu_pmops_resume(struct device *dev)
>         int r;
>
>         if (adev->in_s2idle_baco) {
> -               r =3D amdgpu_device_baco_exit(adev);
> -               if (!r)
> -                       r =3D amdgpu_device_resume(drm_dev, true);
> +               r =3D amdgpu_device_resume(drm_dev, true);
>                 adev->in_runpm =3D false;
>                 adev->in_s2idle_baco =3D false;
>                 return r;
> @@ -3172,6 +3182,7 @@ static const struct dev_pm_ops amdgpu_pm_ops =3D {
>         .complete =3D pm_sleep_ptr(amdgpu_pmops_complete),
>         .suspend =3D pm_sleep_ptr(amdgpu_pmops_suspend),
>         .suspend_noirq =3D pm_sleep_ptr(amdgpu_pmops_suspend_noirq),
> +       .resume_noirq =3D pm_sleep_ptr(amdgpu_pmops_resume_noirq),
>         .resume =3D pm_sleep_ptr(amdgpu_pmops_resume),
>         .freeze =3D pm_sleep_ptr(amdgpu_pmops_freeze),
>         .thaw =3D pm_sleep_ptr(amdgpu_pmops_thaw),
> --
> 2.43.0
>
