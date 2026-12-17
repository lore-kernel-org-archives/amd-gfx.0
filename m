Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE23C606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 08:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wEx3fxPv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E818112DBE;
	Thu, 17 Dec 2026 08:06:22 +0000 (UTC)
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com
 [74.125.224.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5FD2E10E2F5
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 00:45:56 +0000 (UTC)
Received: by mail-yx1-f43.google.com with SMTP id
 956f58d0204a3-67db3a48dc6so147586d50.3
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 16:45:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797468355; cv=none;
 d=google.com; s=arc-20260327;
 b=ljztom0KsFPZ3iee1VxwBJ7M1l9yJ2VvISZuP5SZ10KW4JrfWxX5H007OPRS8yzx4m
 EHOwY4DvH/zeKsDNXZnNxro0euNP+smizXggYNR7QhekkBBdZPXoN4ZhLnEJtNfXx6h9
 lIZkhi1ZhwkDDuhExnKaAAzOv3ofAraXTeCEeP3jWVYB2tYMAEmmX75gAA1bpyCz4PXo
 H5RMNXwfTox4AmywOlbZzwyzM9jhMyTLUMpXnf2BSz1W46mE11mdFibvXsh6l9O7anpo
 I7tG6kLmrubPL2gxWwyOfsJiwE5uXJlHWZ7Vgh21V+24XO5+S8Zh3FESfNj6xW6S4ZIb
 u5og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
 :from:dkim-signature;
 bh=PHGDqBht3Rfek6YmUBx/PQCoAUasq34+0hQacMncEF0=;
 fh=KqxlIruoLzV8QedtzR/zD63qk+sv1fnREQw+VCEwdVc=;
 b=GVqe2ZSem6ymOqbariVcsc+/gRYHCd3bW2uA0g2Etc+UOi2/1CdPiFS5L3l7LPPx56
 Zl/X0lxztiAsPTSW8qnM90qQFtA7c6UYfJKq6WEb7Mv1Gfevk9PFgmVG9d7BIUysbrXY
 WxH2+AzKwmi3D/SGsA32BO9u9AvpzlnBe6GCmM/w+/DDRZfOKKyx45V5YzXozKxQ4Nzi
 nJ/G4NeZKMWvyKf86PJshUL+2s/IgLaifAAaN56WRAyHUsulVRsfTXv1DJjIgL0Omnxy
 4SvsRY8rjyuRVvGWdA/z3QzjZFgrp+wbMChAPtNlAYEK60XXWYIfaqzhsIRH/5UrtLtk
 Od2g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797468355; x=1798073155; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=PHGDqBht3Rfek6YmUBx/PQCoAUasq34+0hQacMncEF0=;
 b=wEx3fxPvn5ZYvwOtDd6aeS4TPUoN+GcMYIDasD/uw5hP3LjUe/rtLcUR3VTcxnRRx+
 3leNUO+EQbDgEu+kAr9bpN+N0+JzMKBa6r5wkr+qLQefRqEOMsR/Lkj3NiPjZdexUWW2
 Odbg/4ShM4ZZtRH3VAUyFWF8wLuOX1FAR5XhCf5nqhuzs8Z8IVlJKJd45WtmzluOTmyU
 B523ach5yISq/xadObzmWy8ySaaVXW7qk+EASkOMk0SwMZJ7wLZLRrCR7w/CjL0RPjC6
 XTV6S1RnLNBYZ2s+6yDbqaW5ZIHurjHPRr3JW36jRCngHuO4XPO3jCBUxFsRoBHqKohT
 AP7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797468355; x=1798073155;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PHGDqBht3Rfek6YmUBx/PQCoAUasq34+0hQacMncEF0=;
 b=BH4/XjMsc+mUdDy7sqTfPEvhv4Z9GBiDaPCwVWhCWsq83proULlMjaB2AXvvGt7h4Y
 39czxP0VUtPnbLasdsjrkugCKQ/j289tVinFKpy9DGGCpt5S5q5Cag202C151Np12eNO
 UX0HWh30ad7HGJsJSU/kAZ7Y+pZIncCOupO6FjvFt/b+Zo7TA8c9rx6DEGZxJozG6OI6
 BFcrB0qv0gPvxTX4OsVrLfPQJefpsgaHr2qMqsk9hFtV34tGZRSdQh65pGT+y/t4itbW
 fMMHSHXbcgqaUAPeVzQ1M0Rb3mDsFLsVR6Hyvj+ApIPmS87+C0+enoCKWvXA23b/uD2Y
 ZfEw==
X-Gm-Message-State: AB4q+uH4tCCMySB6ldTjSWr8/UNJ4IhtHKsL/C2JumfDAYWiNNt2ZKFW
 ApUzYPx8ryqbx8weLmnmcdCP2UnobzthWc64Hi79FTj7Qk5SKtZSnZBgOcI6klTrBPdlbyYALjL
 8JQUkdYnZtiyHC2fqkrGvm17DUsrHjYA=
X-Gm-Gg: AZFdTZcSF7fzoEGIJCIXjrmy7exWflsJtlu3aZ7rIHgzfmlxwDPrHBjX3XHd7SNyyt9
 IcrjN/MLOPqlde+ybkED7l+4ONYHGr3qRNXviqTan7wn2Kc/Z4LgYRn6ap8PC7mpz4u6BWIC83r
 5Dzdw/VDFC3dcRPx/aXgOe8I/wM5nQ97xrVO1VC0ZoXCrcBB7GQL4TOMG593Zr/PB15VySMOAMJ
 Tj/l5D6zg4ffbCFjDh8A2b40p7Cfej1zWo/LIcNMB1hWzdCM1lGrS1L/2fUwwkiPMRWkYE2hHSy
 nmpeZU6R+1tZB91detI+leSe+hlHPAeUqeh2n+0oMDSrkOQDracHB25Cn4rpdNglzicrRqfdyI8
 ytNAw+fbZQondetozy6OzrMM0AbHr8iB+lXkkHW22lVhwxA5BuDNsuH1co4dnC16K66ecE62RGU
 ko
X-Received: by 2002:a05:690e:4007:b0:67d:f3eb:9e80 with SMTP id
 956f58d0204a3-680bd5c567dmr74136d50.61.1797468354953; Wed, 16 Dec 2026
 16:45:54 -0800 (PST)
Received: from unknown named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 16:45:53 -0800
Received: from unknown named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 16:45:53 -0800
From: Acite Li <acitewhite@gmail.com>
In-Reply-To: <20261214141339.43426-1-gang.ba@amd.com>
References: <20261214141339.43426-1-gang.ba@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:45:53 -0800
X-Gm-Features: Aa3M54rhg-dz8SjyuGASSqxFCkzhz6Si4cVpdXN_kI3MiFXcAenv70-AXMwm3VI
Message-ID: <CAGM2RKFW50mM8pGnaXKEa_qZnRsQynkvGSc-FCpwxySxjoeNbQ@mail.gmail.com>
Subject: Re: [PATCH v2] drm/amdkfd: Add eviction fence on TTM move to prevent
 cross-process VRAM aliasing
To: gang.ba@amd.com
Cc: amd-gfx@lists.freedesktop.org, Alexander.Deucher@amd.com, 
 Kent.Russell@amd.com
Content-Type: multipart/alternative; boundary="000000000000cac61e0662c9b6cc"
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:05:59 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,HTML_OBFUSCATE_10_20,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000cac61e0662c9b6cc
Content-Type: text/plain; charset="UTF-8"

Hi Gang,

Thanks for sending out v2. The From: and Signed-off-by: tags look good to
me, and I appreciate you carrying this forward.

Best,
Shiyuan

On Mon, Dec 14, 2026 10:14 PM, Gang Ba <gang.ba@amd.com> wrote:

> From: Shiyuan Li <acitewhite@gmail.com>
>
> When a buffer allocated via VMM API (hipMemCreate) is evicted by TTM,
> the KFD process's eviction fence is not in the buffer's reservation
> object. This allows TTM to hand the physical frames to another process
> before the original process's page tables are updated, causing two
> processes to access the same physical memory.
>
> Add amdgpu_amdkfd_bo_fence_on_evict() which attaches the KFD process's
> eviction fence to the buffer's reservation object at eviction time.
> This ensures TTM waits for the process's queues to be evicted and page
> tables repainted before reusing the frames.
>
> The fix uses the same fence mechanism as the existing KFD allocation
> path (amdgpu_amdkfd_bo_validate_and_fence), with mutex_trylock to avoid
> ABBA deadlock with the restore path.
>
> Reported-by: Shiyuan Li <acitewhite@gmail.com>
> Closes: https://amd.atlassian.net/browse/AILIKFD-906
> Signed-off-by: Shiyuan Li <acitewhite@gmail.com>
> Co-developed-by: Gang Ba <gang.ba@amd.com>
> Signed-off-by: Gang Ba <gang.ba@amd.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h    |  5 +++
>  .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 40 +++++++++++++++++++
>  drivers/gpu/drm/amd/amdgpu/amdgpu_object.c    |  8 ++++
>  3 files changed, 53 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
> index 74dc307e5140..166009c0c255 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
> @@ -215,6 +215,7 @@ int amdgpu_amdkfd_bo_validate_and_fence(struct
> amdgpu_bo *bo,
>                                         uint32_t domain,
>                                         struct dma_fence *fence);
>  int amdgpu_amdkfd_set_sigbus_delay(struct task_struct *task, u32 ms);
> +void amdgpu_amdkfd_bo_fence_on_evict(struct amdgpu_bo *bo);
>  #else
>  static inline
>  bool amdkfd_fence_check_mm(struct dma_fence *f, struct mm_struct *mm)
> @@ -251,6 +252,10 @@ int amdgpu_amdkfd_set_sigbus_delay(struct
> task_struct *task, u32 ms)
>  {
>         return -EOPNOTSUPP;
>  }
> +static inline
> +void amdgpu_amdkfd_bo_fence_on_evict(struct amdgpu_bo *bo)
> +{
> +}
>  #endif
>  /* Shared API */
>  int amdgpu_amdkfd_alloc_kernel_mem(struct amdgpu_device *adev, size_t
> size,
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> index b39e7fd7bc32..72bc6cea0725 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> @@ -477,6 +477,46 @@ int amdgpu_amdkfd_bo_validate_and_fence(struct
> amdgpu_bo *bo,
>         return ret;
>  }
>
> +/**
> + * amdgpu_amdkfd_bo_fence_on_evict - Add eviction fence when buffer is
> evicted
> + *
> + * @bo: The buffer object being evicted
> + *
> + * When TTM evicts a buffer that is mapped by a KFD process, add the
> process's
> + * eviction fence to the buffer's reservation object. This ensures TTM
> waits
> + * for the KFD process's queues to be evicted before handing the physical
> + * frames to another process, preventing cross-process VRAM aliasing.
> + */
> +void amdgpu_amdkfd_bo_fence_on_evict(struct amdgpu_bo *bo)
> +{
> +       struct amdkfd_process_info *process_info = NULL;
> +       struct amdgpu_vm_bo_base *base;
> +       struct amdgpu_amdkfd_fence *ef;
> +
> +       for (base = bo->vm_bo; base; base = base->next) {
> +               if (base->vm && base->vm->process_info) {
> +                       process_info = base->vm->process_info;
> +                       break;
> +               }
> +       }
> +       if (!process_info)
> +               return;
> +
> +       if (amdgpu_vm_is_bo_always_valid(bo->vm_bo->vm, bo))
> +               return;
> +
> +       if (!mutex_trylock(&process_info->lock))
> +               return;
> +
> +       ef = process_info->eviction_fence;
> +       if (ef && !dma_fence_is_signaled(&ef->base) &&
> +           !dma_resv_reserve_fences(bo->tbo.base.resv, 1))
> +               dma_resv_add_fence(bo->tbo.base.resv, &ef->base,
> +                                  DMA_RESV_USAGE_BOOKKEEP);
> +
> +       mutex_unlock(&process_info->lock);
> +}
> +
>  static int amdgpu_amdkfd_validate_vm_bo(void *_unused, struct amdgpu_bo
> *bo)
>  {
>         return amdgpu_amdkfd_bo_validate(bo, bo->allowed_domains, false);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
> index c1b5a4019077..e777ecaef84f 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
> @@ -1357,6 +1357,14 @@ void amdgpu_bo_move_notify(struct ttm_buffer_object
> *bo,
>         abo = ttm_to_amdgpu_bo(bo);
>         amdgpu_vm_bo_move(abo, new_mem, evict);
>
> +       /*
> +        * An eviction hands this buffer's frames to whoever comes next; a
> KFD
> +        * process's queues read and write it through its own page tables,
> so
> +        * make TTM wait for them.
> +        */
> +       if (evict)
> +               amdgpu_amdkfd_bo_fence_on_evict(abo);
> +
>         amdgpu_bo_kunmap(abo);
>
>         if (abo->tbo.base.dma_buf && !drm_gem_is_imported(&abo->tbo.base)
> &&
> --
> 2.56.1
>
>

--000000000000cac61e0662c9b6cc
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi Gang,<br><br>Thanks for sending out v2. Th=
e From: and Signed-off-by: tags look good to me, and I appreciate you carry=
ing this forward.<br><br>Best,<br>Shiyuan</div></body></html><br><div class=
=3D"gmail_extra"><div>On Mon, Dec 14, 2026 10:14 PM, Gang Ba &lt;<a href=3D=
"mailto:gang.ba@amd.com">gang.ba@amd.com</a>&gt; wrote:<br><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pad=
ding-left:1ex">From: Shiyuan Li &lt;<a href=3D"mailto:acitewhite@gmail.com"=
 target=3D"_blank">acitewhite@gmail.com</a>&gt;<br>
<br>
When a buffer allocated via VMM API (hipMemCreate) is evicted by TTM,<br>
the KFD process&#39;s eviction fence is not in the buffer&#39;s reservation=
<br>
object. This allows TTM to hand the physical frames to another process<br>
before the original process&#39;s page tables are updated, causing two<br>
processes to access the same physical memory.<br>
<br>
Add amdgpu_amdkfd_bo_fence_on_evic<wbr>t() which attaches the KFD process&#=
39;s<br>
eviction fence to the buffer&#39;s reservation object at eviction time.<br>
This ensures TTM waits for the process&#39;s queues to be evicted and page<=
br>
tables repainted before reusing the frames.<br>
<br>
The fix uses the same fence mechanism as the existing KFD allocation<br>
path (amdgpu_amdkfd_bo_validate_and<wbr>_fence), with mutex_trylock to avoi=
d<br>
ABBA deadlock with the restore path.<br>
<br>
Reported-by: Shiyuan Li &lt;<a href=3D"mailto:acitewhite@gmail.com" target=
=3D"_blank">acitewhite@gmail.com</a>&gt;<br>
Closes: <a href=3D"https://amd.atlassian.net/browse/AILIKFD-906" rel=3D"nor=
eferrer" target=3D"_blank">https://amd.atlassian.net/brow<wbr>se/AILIKFD-90=
6</a><br>
Signed-off-by: Shiyuan Li &lt;<a href=3D"mailto:acitewhite@gmail.com" targe=
t=3D"_blank">acitewhite@gmail.com</a>&gt;<br>
Co-developed-by: Gang Ba &lt;<a href=3D"mailto:gang.ba@amd.com" target=3D"_=
blank">gang.ba@amd.com</a>&gt;<br>
Signed-off-by: Gang Ba &lt;<a href=3D"mailto:gang.ba@amd.com" target=3D"_bl=
ank">gang.ba@amd.com</a>&gt;<br>
---<br>
=C2=A0drivers/gpu/drm/amd/amdgpu/am<wbr>dgpu_amdkfd.h=C2=A0 =C2=A0 |=C2=A0 =
5 +++<br>
=C2=A0.../gpu/drm/amd/amdgpu/<wbr>amdgpu_amdkfd_gpuvm.c=C2=A0 | 40 ++++++++=
+++++++++++<br>
=C2=A0drivers/gpu/drm/amd/amdgpu/am<wbr>dgpu_object.c=C2=A0 =C2=A0 |=C2=A0 =
8 ++++<br>
=C2=A03 files changed, 53 insertions(+)<br>
<br>
diff --git a/drivers/gpu/drm/amd/amdgpu/a<wbr>mdgpu_amdkfd.h b/drivers/gpu/=
drm/amd/amdgpu/a<wbr>mdgpu_amdkfd.h<br>
index 74dc307e5140..166009c0c255 100644<br>
--- a/drivers/gpu/drm/amd/amdgpu/a<wbr>mdgpu_amdkfd.h<br>
+++ b/drivers/gpu/drm/amd/amdgpu/a<wbr>mdgpu_amdkfd.h<br>
@@ -215,6 +215,7 @@ int amdgpu_amdkfd_bo_validate_and_<wbr>fence(struct amd=
gpu_bo *bo,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 uint32_t=
 domain,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct d=
ma_fence *fence);<br>
=C2=A0int amdgpu_amdkfd_set_sigbus_delay<wbr>(struct task_struct *task, u32=
 ms);<br>
+void amdgpu_amdkfd_bo_fence_on_evic<wbr>t(struct amdgpu_bo *bo);<br>
=C2=A0#else<br>
=C2=A0static inline<br>
=C2=A0bool amdkfd_fence_check_mm(struct dma_fence *f, struct mm_struct *mm)=
<br>
@@ -251,6 +252,10 @@ int amdgpu_amdkfd_set_sigbus_delay<wbr>(struct task_st=
ruct *task, u32 ms)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 return -EOPNOTSUPP;<br>
=C2=A0}<br>
+static inline<br>
+void amdgpu_amdkfd_bo_fence_on_evic<wbr>t(struct amdgpu_bo *bo)<br>
+{<br>
+}<br>
=C2=A0#endif<br>
=C2=A0/* Shared API */<br>
=C2=A0int amdgpu_amdkfd_alloc_kernel_mem<wbr>(struct amdgpu_device *adev, s=
ize_t size,<br>
diff --git a/drivers/gpu/drm/amd/amdgpu/a<wbr>mdgpu_amdkfd_gpuvm.c b/driver=
s/gpu/drm/amd/amdgpu/a<wbr>mdgpu_amdkfd_gpuvm.c<br>
index b39e7fd7bc32..72bc6cea0725 100644<br>
--- a/drivers/gpu/drm/amd/amdgpu/a<wbr>mdgpu_amdkfd_gpuvm.c<br>
+++ b/drivers/gpu/drm/amd/amdgpu/a<wbr>mdgpu_amdkfd_gpuvm.c<br>
@@ -477,6 +477,46 @@ int amdgpu_amdkfd_bo_validate_and_<wbr>fence(struct am=
dgpu_bo *bo,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 return ret;<br>
=C2=A0}<br>
<br>
+/**<br>
+ * amdgpu_amdkfd_bo_fence_on_evic<wbr>t - Add eviction fence when buffer i=
s evicted<br>
+ *<br>
+ * @bo: The buffer object being evicted<br>
+ *<br>
+ * When TTM evicts a buffer that is mapped by a KFD process, add the proce=
ss&#39;s<br>
+ * eviction fence to the buffer&#39;s reservation object. This ensures TTM=
 waits<br>
+ * for the KFD process&#39;s queues to be evicted before handing the physi=
cal<br>
+ * frames to another process, preventing cross-process VRAM aliasing.<br>
+ */<br>
+void amdgpu_amdkfd_bo_fence_on_evic<wbr>t(struct amdgpu_bo *bo)<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct amdkfd_process_info *process_info =3D NU=
LL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct amdgpu_vm_bo_base *base;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct amdgpu_amdkfd_fence *ef;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0for (base =3D bo-&gt;vm_bo; base; base =3D base=
-&gt;next) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (base-&gt;vm &am=
p;&amp; base-&gt;vm-&gt;process_info) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0process_info =3D base-&gt;vm-&gt;process_info;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!process_info)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (amdgpu_vm_is_bo_always_valid(<wbr>bo-&gt;vm=
_bo-&gt;vm, bo))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!mutex_trylock(&amp;process_info-<wbr>&gt;l=
ock))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ef =3D process_info-&gt;eviction_fence;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (ef &amp;&amp; !dma_fence_is_signaled(&amp;e=
f-&gt;ba<wbr>se) &amp;&amp;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0!dma_resv_reserve_fences(bo-&gt;<=
wbr>tbo.base.resv, 1))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dma_resv_add_fence(=
bo-&gt;<a href=3D"http://tbo.ba">tbo.ba</a><wbr>se.resv, &amp;ef-&gt;base,<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 DMA_RESV_USAGE_BOOKKEEP);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0mutex_unlock(&amp;process_info-&gt;l<wbr>ock);<=
br>
+}<br>
+<br>
=C2=A0static int amdgpu_amdkfd_validate_vm_bo(v<wbr>oid *_unused, struct am=
dgpu_bo *bo)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 return amdgpu_amdkfd_bo_validate(bo, bo-&gt;all=
owed_domains, false);<br>
diff --git a/drivers/gpu/drm/amd/amdgpu/a<wbr>mdgpu_object.c b/drivers/gpu/=
drm/amd/amdgpu/a<wbr>mdgpu_object.c<br>
index c1b5a4019077..e777ecaef84f 100644<br>
--- a/drivers/gpu/drm/amd/amdgpu/a<wbr>mdgpu_object.c<br>
+++ b/drivers/gpu/drm/amd/amdgpu/a<wbr>mdgpu_object.c<br>
@@ -1357,6 +1357,14 @@ void amdgpu_bo_move_notify(struct ttm_buffer_object =
*bo,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 abo =3D ttm_to_amdgpu_bo(bo);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 amdgpu_vm_bo_move(abo, new_mem, evict);<br>
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/*<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 * An eviction hands this buffer&#39;s frames t=
o whoever comes next; a KFD<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 * process&#39;s queues read and write it throu=
gh its own page tables, so<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 * make TTM wait for them.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (evict)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0amdgpu_amdkfd_bo_fe=
nce_on_evi<wbr>ct(abo);<br>
+<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 amdgpu_bo_kunmap(abo);<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (abo-&gt;tbo.base.dma_buf &amp;&amp; !drm_ge=
m_is_imported(&amp;abo-&gt;tbo<wbr>.base) &amp;&amp;<br>
-- <br>
2.56.1<br>
<br>
</blockquote></div></div>

--000000000000cac61e0662c9b6cc--
