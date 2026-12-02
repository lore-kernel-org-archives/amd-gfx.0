Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A44606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 14:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFRvugQB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1DF8510EA90;
	Wed,  2 Dec 2026 14:27:57 +0000 (UTC)
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com
 [209.85.161.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9837310EA90
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 14:27:51 +0000 (UTC)
Received: by mail-oo1-f50.google.com with SMTP id
 006d021491bc7-6dc6099b5f1so779561eaf.0
 for <amd-gfx@lists.freedesktop.org>; Wed, 02 Dec 2026 06:27:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796221671; cv=none;
 d=google.com; s=arc-20260327;
 b=Wn7sqEy+P0sxWdtIRwCNJOH9Pc1j2RMxfw6jJI1QSv8Z3wfvGxxkfQwR+6oTLOKELI
 d9PcnGu3owvg8RtUsIGD8NObX13AE7vazSdtxM3Br+yfh6Nmo1P6gi55twh0ArArP9NU
 52yoovrN+DNkqE1/1CbDP4KUb0CTUWxSskCPNW8L+la/iPUN6Fm0/tsqX4KbyN1e5KUN
 EDs0M2CeGHvBhFEwUP2t7d7rTnJJALcdMNBjCgdzs4XmQnsnHOKMyRLMph6bnrxynVRk
 JYjLORiSspaXfE3y+8Nb9rt2+j2VpRNL5vtT2V43t0YX+PAhAq+bcYKT3MGJr0dV/7oc
 sdlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=gUJ96OCcCUuvjhLFhVDjBRB3rHW3GRxWfuebVHFPXnw=;
 fh=2MT7WTksXW6+7QD6OTzc/q/4kWbSGWJZL3UMjCxUn4U=;
 b=WPsjQRU05bNhwYrugzHSiH/K2A9TFZH0P0mUeXKK4eVMqFXaJq+9zx4WdsSVwgQ/rZ
 UK9N31ba9hYM5bJAYmTV0BN79r7Q7L/R4RRXYoiPcQEUHIv6XDrcCbyrVkbYUOvN71Nb
 W6hyKXNbT2vr1y9doPnfPEm2zN5zNo/t1XwYUBeKj9iZHLTLyXAy7EliQZVbzFy3txQu
 gaGAINvEb7u94pHlwP8TsDSLpqvu1+TDLVSkeRiDD7N39jrsts0qpLJeRg2vtU4AaK2/
 SGy/P6aCeYbbH8Sp6nQQen/vBm+6+ehdcmOg/mIUYTzWopugYOiIKDF7xoh0Qc9bwN0/
 OTZQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796221671; x=1796826471; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=gUJ96OCcCUuvjhLFhVDjBRB3rHW3GRxWfuebVHFPXnw=;
 b=mFRvugQB91x3+wOyiiMkk9CPjlUMv4VE143701PzlpdY582onxwsiWDghxykFdjQyx
 jbL5zy8UDje0uBtFk/OvIaVpGVqfekXBb+0pqc+6Do6vHpzAdv3e4oPJ9MQNzD562c00
 r5Rv5Z+rLtUYWHy8zC357PuFlH+G3/loFqGfxExoVt0JE/vWNHPFJjdFtXMcrCKcQ1Cl
 BY4cxc/5kKk/rqFr0uEKkX1rj9xHkxnKoScHqVOv0upWJgRM6mZkjiC1hTGjAypCaV7G
 8sGDUD6pgi5lsytWU74xd3Nd37LIWxFd9mWUHFUJ0VNVf/2lxVFVas8sSVV/WgR5BKpK
 ZS0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796221671; x=1796826471;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gUJ96OCcCUuvjhLFhVDjBRB3rHW3GRxWfuebVHFPXnw=;
 b=yrer3Xzms9KYRI62jiJwSZRuK5fsD5iwTPnRCqFRoPJIaFgxPf7kHvs9rbrVnR5F9t
 TEYIQe9JvFR4TIB5EkWWBLttfkwd8fQwXFBzeOcft32gtPOV9rMcIMZ+ZNGlGb7d0LHo
 B8xe3SpaEkBtePCmFMsJ+zIwrGSq2Usfocy/bmdEddRcW2q6HX4CLHcPwhcBjFIVO+wW
 6Sbv75gV8x3N/w/+E2bvV2t2wN1FzWagJEjKGqjnj3Z4BT1QQeyNTvB0jlXv4Pg1m/qs
 5ryLugweSUMUQQQfpHUsy40w8bW3Wnf1c6EoAKvIUVR05RePEZ4VTWHQCMKhm+QZm+YS
 SBfg==
X-Gm-Message-State: APuU4Z/jigG0K1pJFjmvhzMgWJUl2MEB0ugEaWgOp2fx9PIwdm7mTtKA
 rmKY/RXwKG8LnVkX+b6kmASXICswb/bvsBRdRfvZUaA95q4MAsc0T11ng5KCEF5m2P0Ly7gHjrQ
 5TQk+MmTM65oxVHKZPi8o7xeUeSe6ha8=
X-Gm-Gg: AZFdTZfrRJ7Odyp5DaHuOnOJLvFHk/aEMPs6U02gTeef0adrb4IG1Yus+OZWZJQ6F6i
 gP3HAAh94IVedUr47NHTc5FdYdVplF210gC/LryQmDNxl9YA0xVBCgHEXkDd7pdHOb6ldVtaTU/
 3KMcCk8CZ/7WamjvuXe2Wwe67zNU1H4Kb/gouhZ9UD6cQWvpcO0B3Wvwuh0vTIUEVUPy2wx0/eW
 GkRtx0ZJgnZSvY/fgq4sd7P4223TaSukJV5nPTICzBRvxT6RwIbDRSu843Gn9XBZd6KasQPQ1cC
 Fl0Tqub9IVDQ/8K8GHFxo4DvZy4ekLXlfRoenvgmHC6YszJbuXvPthZlZNnbMS0P8aBAIxU7aol
 F1P0oKcEwFhQTKmhx+TTC3Ht5ie+WwT6uLu9IcEBt0uXP8uRIv/NqDrzzHj+NUHqsqjFRW1rsfj
 RliVuG6hVzy1ZsqEFA7QI2YUbhqGdkVuEGxgUXi6bbybbZ5M+AgzE987OEBOU=
X-Received: by 2002:a05:6820:83d7:20b0:71a:e311:e842 with SMTP id
 006d021491bc7-71b393ca9b4mr39880467eaf.1.1796221670720; Wed, 02 Dec 2026
 06:27:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202092457.713512-1-kevin.wang@amd.com>
In-Reply-To: <20261202092457.713512-1-kevin.wang@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Wed, 2 Dec 2026 09:27:39 -0500
X-Gm-Features: Aa3M54oDVmIxSXIKyDiEGDUhxGztmdSoF3lvpYj1sXancovQFnG0UPK8Qd7MdkQ
Message-ID: <CADnq5_Mk==tQh6oJd0XOmWcW+bFaUBMHMUYhVToZSNMbkkTi1g@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: preserve userqueue WPTR BO relative offset
To: Kevin Wang <kevin.wang@amd.com>
Cc: amd-gfx@lists.freedesktop.org, alexander.deucher@amd.com, 
 Jesse.Zhang@amd.com, christian.koenig@amd.com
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 4:31=E2=80=AFAM Kevin Wang <kevin.wang@amd.com> wrot=
e:
>
> The WPTR producer word may live at a non-zero offset inside its backing B=
O,
> e.g. when the user shares the BO with RPTR or the queue buffers.
> MES polled the start of the BO instead of the actual producer word,
> so pending work incorrectly appeared idle.
>
> Track the offset of the producer word in the queue and apply it
> when computing the WPTR GPU address at mapping and restore time.
>
> Fixes: 5fb2f7fc21a3 ("drm/amdgpu: map wptr BO into GART")
> Signed-off-by: Kevin Wang <kevin.wang@amd.com>

Reviewed-by: Alex Deucher <alexander.deucher@amd.com>

> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c  | 2 +-
>  drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h  | 2 ++
>  drivers/gpu/drm/amd/amdgpu/mes_userqueue.c | 4 +++-
>  3 files changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_userq.c
> index ed6f3b67e872..44807c703b71 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> @@ -1224,7 +1224,7 @@ amdgpu_userq_vm_validate_and_restore_queue(struct a=
mdgpu_userq_mgr *uq_mgr)
>                         goto unlock_all;
>                 }
>
> -               queue->wptr_obj.gpu_addr =3D amdgpu_bo_gpu_offset(bo);
> +               queue->wptr_obj.gpu_addr =3D amdgpu_bo_gpu_offset(bo) + q=
ueue->wptr_offset;
>         }
>
>         ret =3D amdgpu_evf_mgr_rearm(&fpriv->evf_mgr, &exec);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_userq.h
> index 488dc21d7c81..e3c14e784f24 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
> @@ -62,6 +62,8 @@ struct amdgpu_usermode_queue {
>         struct amdgpu_userq_obj db_obj;
>         struct amdgpu_userq_obj fw_obj;
>         struct amdgpu_userq_obj wptr_obj;
> +       /* Byte offset of the producer word in the retained WPTR BO. */
> +       u64 wptr_offset;
>
>         /**
>          * @fence_drv_lock: Protecting @fence_drv_xa.
> diff --git a/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c b/drivers/gpu/drm=
/amd/amdgpu/mes_userqueue.c
> index 7abb9d95ef59..450d26ffc527 100644
> --- a/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
> +++ b/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
> @@ -77,6 +77,8 @@ mes_userq_create_wptr_mapping(struct amdgpu_device *ade=
v,
>                 ret =3D -EINVAL;
>                 goto fail_map;
>         }
> +       queue->wptr_offset =3D wptr - (wptr_mapping->start << AMDGPU_GPU_=
PAGE_SHIFT);
> +       queue->wptr_offset +=3D wptr_mapping->offset;
>         /* Keep WPTR BO under eviction-fence control instead of pinning. =
*/
>         ret =3D amdgpu_evf_mgr_attach_fence(&uq_mgr_to_fpriv(uq_mgr)->evf=
_mgr, wptr_obj->obj);
>         if (ret) {
> @@ -90,7 +92,7 @@ mes_userq_create_wptr_mapping(struct amdgpu_device *ade=
v,
>                 goto fail_map;
>         }
>
> -       queue->wptr_obj.gpu_addr =3D amdgpu_bo_gpu_offset(wptr_obj->obj);
> +       queue->wptr_obj.gpu_addr =3D amdgpu_bo_gpu_offset(wptr_obj->obj) =
+ queue->wptr_offset;
>
>         drm_exec_fini(&exec);
>         return 0;
> --
> 2.56.0
>
