Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC9D606A690
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 20:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f9hT6PMJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 282FF11243D;
	Wed,  9 Dec 2026 20:50:27 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8AF0D10EC63
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 20:10:50 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4a2d6d01ecbso8851165e9.0
 for <amd-gfx@lists.freedesktop.org>; Wed, 09 Dec 2026 12:10:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796847049; cv=none;
 d=google.com; s=arc-20260327;
 b=mOFqaoP/r/fFXiDBEkLCLtx/gEzny4fyTNwbGa8bJDDFg+JhzX0ddnmSeAIwTFpzSg
 I4kOitnJulIaEK9DFV0JYurN5IBBGILfjcLRdz5lUw/PE/WAsJvxVbvFHBE6UFGS3q/q
 KAViF6MOJ/IdiPSJ+pNISHTh9vULASE51b9Sxag91tVF1LV/YT3Blv7E8RkghWhyoYQF
 MfhxCgQAPof+P5MPYJK4W1tTJ9kgnJ2DSywOtPzKYsIzSRnPK62uEGbdkB9QyFmlwX0L
 PMJ3HJVuYYRPFZYySgIuGHpgrlFFNN/ANYdCBO+6mQbspyIfH5bqRra9V/f/W4trYcte
 vjiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
 :from:dkim-signature;
 bh=U/V1F1T+PFHH7SekEMTzjl4IiAfUm77LqK21pWffAEU=;
 fh=PVhzIZjOzBdf5rt/krzIZQ9MAQI80kuC/t7gYjGJAl0=;
 b=HGgtxprBqQd9gEg7AKwV8vmRwhYDmgFBKTsrO0trGADo5+RukYrGwyPhFMKflXI4M0
 Pq+VPYv6dlgL+yBNag9cq495IHuAt9Q89VVbpCkKpkEZmIFM685+qVBE5fxa+wXfZUOf
 tFIvl+JrqCUp6vHHVmGkwKWq+0O+SdBnwiAS/kkNitePbAjXIyJ2LBTJx0ugNBhTafIv
 aTIltPL7IPdYyXkTWJT2SdPxjNYe7IFASk8fCQr6x166NWoygBPkiov+PfiHyZf81+rX
 s1XizZo+IL4HU/KrnleO12P0e/XIZqP9yuFpEE04GGcywWT0hGpnU6VKiLbQS+wLmqKN
 TyBA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796847049; x=1797451849; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=U/V1F1T+PFHH7SekEMTzjl4IiAfUm77LqK21pWffAEU=;
 b=f9hT6PMJS/s2Swv4ctLr2rSJSEL4QS6x2W7BCwWdCQsjW0RjHEe3+E//WpyWNLME9r
 burQOU11JORZjteJoqA2VMiNl4l50WxtiVFwGjFnx+fWgBhi1LiCuZFMGG9a9ERFdxCK
 1se74tSifdP6esWrAXuNT8npao5YYcBMIvxldl3jo+7udMl7Qz9RZxpiyyOxjNO8Wz4Z
 /hDFz4xlA8MtXdjyWgq5aiGOuYiSlBtCa02p/zi9h+qkd0S3mIN7xmLVKi9gohR926df
 hEkgHxcfhxVmC8w/O+ctwYKPrTxFxFq8OGAOc/hJopBhllvN8BBoclh91MN6gCrQR9Vl
 7w1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847049; x=1797451849;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U/V1F1T+PFHH7SekEMTzjl4IiAfUm77LqK21pWffAEU=;
 b=yT4VprneMMqi0awlI4lBxGkwB4LeyWZhGT0fPvz18/rtvf/5mRO5Ht6hHckkBF1OmG
 yykC+nhVZ6BEgDOvuLL9bVUfN5O6jO/yUCMRzz+qOw5WsScohrbLwrQwSuegGClXanHE
 7OOi9vS32LSQ/voCKfcj7yyrlNJEIMIZuIwhpQTJPgyHXH6De6sTL611eTNBYBm1gnXR
 xS610i18QmiOX/Epr3aMODiRfPdLrfrNeZdGhzuPGp5u7zA78UFIRc/519FrPzeE/2Fj
 Bb1KFS0gaJZj0tLu5rhOn5yuY/0KnDNeoHes0umcwoCRUkyn4J6IriXo9Uln6TBcoo7t
 5s1g==
X-Gm-Message-State: APuU4Z/Cm8aJr9c8MR5hXUCB4H5OJmSsUH9epUfVIPTx3BhiJQC3MBIO
 MJ/xNaBA5w0J5UM0JT3r06D9IKr2cBpjm04d8XAPTaGUVMY5J1WuMTEpFY/i92FT4lBr4Jx3eDG
 nP6WyQpDJB2mB95+wlE6oZ7yv2gxxn68=
X-Gm-Gg: AZFdTZebArj9JvZM0lPI2Jj424ROr/uHCUhyIpM3Cl/HJyFhwnrgRxvM3mOhkP7NAXO
 XpW1zbCxbqWqJbEvoP31M/JvT3NLMsqtc/CjbfgXQdAeG2kDIPA7bjJ1Lcm4Vy+313op7B0Xenf
 FN5MM/8/Z9petw6BJTosEq6Tiqt0rBva1E+vPENs5sXHFwWJaQI5Mam1a7WzF+1sieET6suDbu2
 JKccaKFbhHfb5dlbNfF22QlEpkDoKksPN2JN3e7kZ4k7vFkLxUUIhAuPkb+EDXbjIgnu7jgi+7o
 H9ztPVYUGhZMJ+qnh2PfAQ6Oi+xyOmZVlYC98LnOQU7hkxg5qw78t8VPF1F71qPnGjthJoLpQg0
 KlKlcNn/l1NpQca26wb0hcrMv8ypiQFMQ8J33XhKwuh2zJRz6E+I6RHthINOXb2TsLF7eLPAQeY
 YOA/Gd5hc=
X-Received: by 2002:a05:600c:46cd:b0:4bc:8f7:5e5f with SMTP id
 5b1f17b1804b1-4bc0ed5198cmr73421695e9.29.1796847048644; Wed, 09 Dec 2026
 12:10:48 -0800 (PST)
Received: from 398721038863 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 9 Dec 2026 12:10:47 -0800
Received: from 398721038863 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 9 Dec 2026 15:10:46 -0500
From: Acite Li <acitewhite@gmail.com>
In-Reply-To: <20261209163220.12819-1-gang.ba@amd.com>
References: <20261209163220.12819-1-gang.ba@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 9 Dec 2026 12:10:47 -0800
X-Gm-Features: Aa3M54pKIQT9OTT--SlTyLVGKZdbLcpqhEOahQ5bW_HVTFcjSogWzkqUNtEQMLs
Message-ID: <CAGM2RKEq4UVL_5EQqSGOOwikoU_x5gOiAsoO5UMa-8kYV_5YwQ@mail.gmail.com>
Subject: Re: [PATCH] drm/amdkfd: Add eviction fence on TTM move to prevent
 cross-process VRAM aliasing
To: gang.ba@amd.com
Cc: amd-gfx@lists.freedesktop.org, alexander.deucher@amd.com, 
 kent.russell@amd.com
Content-Type: multipart/alternative; boundary="0000000000000cdd710662390e9c"
X-Mailman-Approved-At: Wed, 09 Dec 2026 20:50:22 +0000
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

--0000000000000cdd710662390e9c
Content-Type: text/plain; charset="UTF-8"

Hi Gang,

Thank you for picking this up and working to get the fix upstream.

I have one polite request regarding attribution before this is merged.
Aside from moving the call after amdgpu_vm_bo_move() and trimming the
comments, the implementation of amdgpu_amdkfd_bo_fence_on_evict() and the
inline comment in amdgpu_object.c appear to be taken almost verbatim from
the patch I submitted with my original report.

In my earlier correspondence with AMD PSIRT, I requested that my authorship
(From: Shiyuan Li <acitewhite@gmail.com>) be preserved if the upstream
patch is substantially based on my submission, or at least that my
contribution be reflected with a Co-developed-by tag rather than only
Reported-by.

Since my original patch was missing a Signed-off-by line, I am happy to
provide it here to satisfy the DCO:

Signed-off-by: Shiyuan Li <acitewhite@gmail.com>

Could you please update the author/attribution tags in a v2?

Thanks again for your help.

Best regards,
Shiyuan Li

On Thu, Dec 10, 2026 12:32 AM, Gang Ba <gang.ba@amd.com> wrote:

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
> Assisted-by: Claude:Sonnet-4-5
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
> 2.43.0
>
>

--0000000000000cdd710662390e9c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi Gang,<br><br>Thank you for picking this up=
 and working to get the fix upstream.<br><br>I have one polite request rega=
rding attribution before this is merged. Aside from moving the call after a=
mdgpu_vm_bo_move() and trimming the comments, the implementation of amdgpu_=
amdkfd_bo_fence_on_evict() and the inline comment in amdgpu_object.c appear=
 to be taken almost verbatim from the patch I submitted with my original re=
port.<br><br>In my earlier correspondence with AMD PSIRT, I requested that =
my authorship (From: Shiyuan Li &lt;<a href=3D"mailto:acitewhite@gmail.com"=
>acitewhite@gmail.com</a>&gt;) be preserved if the upstream patch is substa=
ntially based on my submission, or at least that my contribution be reflect=
ed with a Co-developed-by tag rather than only Reported-by.<br><br>Since my=
 original patch was missing a Signed-off-by line, I am happy to provide it =
here to satisfy the DCO:<br><br>Signed-off-by: Shiyuan Li &lt;<a href=3D"ma=
ilto:acitewhite@gmail.com">acitewhite@gmail.com</a>&gt;<br><br>Could you pl=
ease update the author/attribution tags in a v2?<br><br>Thanks again for yo=
ur help.<br><br>Best regards,<br>Shiyuan Li</div></body></html><br><div cla=
ss=3D"gmail_extra"><div>On Thu, Dec 10, 2026 12:32 AM, Gang Ba &lt;<a href=
=3D"mailto:gang.ba@amd.com">gang.ba@amd.com</a>&gt; wrote:<br><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;=
padding-left:1ex">When a buffer allocated via VMM API (hipMemCreate) is evi=
cted by TTM,<br>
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
Assisted-by: Claude:Sonnet-4-5<br>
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
2.43.0<br>
<br>
</blockquote></div></div>

--0000000000000cdd710662390e9c--
