Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97523606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 21:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J8jpE5Nr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 34B6010E0B9;
	Wed,  9 Dec 2026 21:56:37 +0000 (UTC)
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com
 [209.85.161.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D3B8E10E0B9
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 21:56:30 +0000 (UTC)
Received: by mail-oo1-f54.google.com with SMTP id
 006d021491bc7-71ac9be615eso71965eaf.0
 for <amd-gfx@lists.freedesktop.org>; Wed, 09 Dec 2026 13:56:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796853390; cv=none;
 d=google.com; s=arc-20260327;
 b=qsHkVOvn0UDeHJPpxak4vJ8RRo9+9O/+XJDwLwdngB5cqEmc8iIa42DarTjmow0KoD
 hNZiRmQmw7XnGzhjTGPUnhUADfsRHwu7KpzpphnlL9OpcbyNGk4orLZevog47W3CcPyP
 4Is50w4pvKq8m78BGW+owwCAEgLsFXB2/UqV3PIYUEDenwRC7VQP/kO2zkPGkwB+EPx6
 Zhk2k/PJ/oCqwwUNGjmce/BzdaA6GmFtQkBnS0hIs24+KwseZNipZJ9IDvhOzw+Liyd4
 kMt7R7xhq5Gk8oh734Kx/PVp2E1pvyxO5/hoKQVlir/qR2ChWax01UsmxjM4eqgMDMcd
 L41g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=o0xAT3FeImzUyUNbVK29bZUMRYivEG4EOEGw709/vG4=;
 fh=ySU7VlJf68RBMJG6C+sLZU222tU1PgRcCG/6pGD+Z4w=;
 b=sGvhpFVoHSKj/2RpU6ZM41snY9R876dkWm5CRldoGvhyqfh0sVppjlEB0bWsG8Ivni
 77kEdW+D1Fx4iiE6yY35pwbCYlIIhM7++p3a5heBtkBz6Nr31hTTT0qIDWig/zWNgCOU
 +kSdf4A5r2yGyzMHhbH+yZbh84IwvodV5vnOQkVJD4Aw1G9u260Jl3MLeuTAdTZUcyIt
 giySIoEMeARoXLZnm2Tg0Nmg1HleMWuj44fKKEeh7bjmSZz/6YhOGqqUvJthmirj2GPh
 nZBHL3GCHHRm0NVShfClJGW2MXIXMk4vV+gufgxKFKJ+N7ubwXQodv7UASh1/rEw9pyj
 IWnA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796853390; x=1797458190; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=o0xAT3FeImzUyUNbVK29bZUMRYivEG4EOEGw709/vG4=;
 b=J8jpE5NrzmN0OUBUNjbNX01YcKUwYYntna1zBbQlFiJPZS5YzyIuViLB01s3Wv4Moy
 9A5Stotg9I5546NFoJzu2ympGTKzpC9ChokP3rI+2GvuWHwwA2D8PZnfSLbhvtlVL/wD
 eI8xH96M3iZEYuK74gDu1c+IPDkJaJlhdh7xxKV3KwCC27qPRHuU6B7w6OMALM4q1L2C
 UdH8YP7IQVLHhR/LBK7pRL6tlSa955+TosiqckyEwr/RGnVy6nGlTA2SdhIfQpb2XQhl
 LSBbGqr1D5WnnHWhDxDZ+AUAM406P+U2tJvfK6/CVK2oOvTEvvXCRfqE72/4ywxwfIAt
 wOyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796853390; x=1797458190;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=o0xAT3FeImzUyUNbVK29bZUMRYivEG4EOEGw709/vG4=;
 b=jT2ECBZiEuADrmSu/o+NSyaaqXeVrlIFSnumLLuMdhriaBkr8ZGskP769d23+OAkKq
 Y9PYx92IKt8Ad16vwFfAh92sB2i+VBsgD6I4XHLXnT0sO1ZWjoAcxyvpsw+K3hpnFVh5
 S5DMNSYWg413RYCEQa8X+q7Qx/y/9ymipKiKwLQPlZe3RUCHSL1xs9xMrE1xxUic+Jft
 JTQLPNZcJVFJYo9BaCdJMsEsGJdgaWn9Kq4DZ5MnxJmzPEL2mpWgLKK63fEnmMLhByep
 M432OaNOOA9tIfRKjzPTWBdzULw7nHBLVvpVwbGNhAp0JXKm560gN33eYCpuruelKKW3
 IqSw==
X-Forwarded-Encrypted: i=1;
 AL+hErF/Bu9zzRWkV/WKx6ICAvdLs1kqOF4LKf9KgUv7liC+bn5dSpv60yMl5iby6E1emZWaSajwsDop@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/mILEtHAZ9/xMKN6Q5KndIe2zBP5K6N7TI7nT7S7OsnaoE3f1q
 435Cax7H2RpSZiu6l5GVBvRC/Pkmur3hrbUwNHZktH9sbNH5aHrhH5vBwawHJiexkz6io5kKYKr
 uroZ7eAHXUc1ysSgNc1Wq5Z6MEAx3SIo=
X-Gm-Gg: AZFdTZdR38oAUIIKU5YD8BVcc0Qqj8sMFM2IuY5HPEhOUEXnDrpq2GycoAdK2T5Ki3A
 QZu4tGSOxY7NpkmVL9HnLOW1+08SSAX6SxrC6HRDrs9fJZZHitk5lWi2goTCjeRjd5MNCjLsjt2
 om+aFSoo2o8bNSAZwii+1WwKg0sv8O/BqzO51PQeG2adhv2taNAVhykd2JI5GmSy70bQPIuXwH+
 q9LJzprIGmmQ7t3eErUF3idikDnmNEn4gQN9QpXRv8+E6ala0DXp7v9sy8KkmrCb0wVMki0UOz1
 aEqbld/49YyhHTEznJ0foVXwWuNJ4sROAszAru07V4KWzio5dQMOwlp10jE2IPVDkldwkS5VM3S
 S20CqQ2Vii5a7F5ueWEkb788te2VSpmMTMkSBb7ojfKFlLeFbGrynxdo2Hy6oTcWbls8isV5Q5b
 bK/PO2apVtoSvv6SCy066T2m58KBxubIB05GrbTqziPLZrO/p/0HyEz6J37RA=
X-Received: by 2002:a05:6820:3399:10b0:71c:279f:c8b7 with SMTP id
 006d021491bc7-71c30a1e115mr2444561eaf.0.1796853389914; Wed, 09 Dec 2026
 13:56:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-amdgpu-gart-v2-1-cc05c81ee75c@gmail.com>
In-Reply-To: <20261209-amdgpu-gart-v2-1-cc05c81ee75c@gmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Wed, 9 Dec 2026 16:56:18 -0500
X-Gm-Features: Aa3M54qv6dVy8g14Vd-t9aRtss7eqbJhTmvlJT1vSALL5gPsf64P208VaTCJIbA
Message-ID: <CADnq5_ODSOyaKJ_DNADpWx0Csv+A=yL_O5dVn7-C0hN1GgCg4Q@mail.gmail.com>
Subject: Re: [PATCH v2] drm/amdgpu: Unreserve the GART BO before freeing it on
 bind failure
To: shyckless@gmail.com
Cc: alexander.deucher@amd.com, christian.koenig@amd.com, simona@ffwll.ch, 
 Felix.Kuehling@amd.com, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 airlied@gmail.com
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied.  Thanks!

On Wed, Dec 9, 2026 at 10:31=E2=80=AFAM Suyuan Wang via B4 Relay
<devnull+shyckless.gmail.com@kernel.org> wrote:
>
> From: Suyuan Wang <stevewong@hust.edu.cn>
>
> When amdgpu_ttm_alloc_gart() fails in amdgpu_gart_table_ram_alloc(),
> the code calls amdgpu_gart_table_ram_free() while the BO is still
> reserved:
>
>         ret =3D amdgpu_ttm_alloc_gart(&adev->gart.bo->tbo);
>         if (ret)
>                 amdgpu_gart_table_ram_free(adev);
>         amdgpu_bo_unreserve(bo);
>
>         return 0;
>
> amdgpu_gart_table_ram_free() reserves the same BO again, so it waits
> for a reservation that the current task already holds. If the wait is
> interrupted and the cleanup returns, amdgpu_gart_table_ram_alloc()
> still returns success although adev->gart.bo has been cleared, and
> gmc_v9_0_sw_init() goes on without the GART table.
>
> Unreserve the BO before calling amdgpu_gart_table_ram_free(), and return
> the error from amdgpu_ttm_alloc_gart() instead of reporting success.
>
> Found with a static analysis tool and checked by hand.
>
> Fixes: c9a502e981a9 ("drm/amdgpu: Allocate GART table in RAM for AMD APU"=
)
> Cc: stable@vger.kernel.org
> Reviewed-by: Christian K=C3=B6nig <christian.koenig@amd.com>
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> Changes in v2:
> - Return ret at the end instead of a separate return in the error
>   branch, and add Christian's Reviewed-by (Christian).
>
> v1: https://lore.kernel.org/all/20261209-amdgpu-gart-v1-1-873601df54d7@gm=
ail.com/
>
> Compile tested on x86_64 (W=3D1, no new warnings). This path is only
> used when gmc_v9_0 puts the GART table in system memory
> (adev->gmc.real_vram_size =3D=3D 0), and I don't have such a system to te=
st
> it.
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_gart.c
> index c4c21dbbbdbf..614c112062e8 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
> @@ -200,11 +200,11 @@ int amdgpu_gart_table_ram_alloc(struct amdgpu_devic=
e *adev)
>         adev->gart.ptr =3D page_to_virt(p);
>         /* Make GART table accessible in VMID0 */
>         ret =3D amdgpu_ttm_alloc_gart(&adev->gart.bo->tbo);
> +       amdgpu_bo_unreserve(bo);
>         if (ret)
>                 amdgpu_gart_table_ram_free(adev);
> -       amdgpu_bo_unreserve(bo);
>
> -       return 0;
> +       return ret;
>
>  error_resv:
>         amdgpu_bo_unreserve(bo);
>
>
>
>
