Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A70606A320
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 22:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xhb5koSJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 90F1610E48F;
	Mon, 30 Nov 2026 22:01:34 +0000 (UTC)
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com
 [209.85.210.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC96D10E4FA
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 22:01:28 +0000 (UTC)
Received: by mail-ot1-f45.google.com with SMTP id
 46e09a7af769-861967d1845so1276072a34.2
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 14:01:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796076088; cv=none;
 d=google.com; s=arc-20260327;
 b=FqxVZ7RVEfZ2qNewYodSPufRFdTW9+tYJ/+6cxv4vksHJH53kjZRaAXQjMw7MCuJ0a
 goG+4LFRjnSaBr9sa8CBB+en3w5xbjd+MMCpq07YZkGknugGspPLFYp0D81BkkqJI/PL
 BXeQSXwcM2Tj4Y0Icb0LMfFOGTgNukcUILbf+Kl7dCVjIZcgZFUZLHB8sA3mFc3nkOL3
 W75kaklSYyXuxa4gNm8I6MJKnuv98Cb+qKckdZTQA4cyjmYKD0BoO9BxjkKYw2oYt6gS
 ei4897UA7kj578byU0qtgoYTzGkVmnfxR+xmfw80EY2EuL1IOW337wyxa+UalwQ+N28e
 5omg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=9IUKmVYL0HJDoS9Npw5qof4NCrMm7Gym7iuNYWHP7X8=;
 fh=wEwjsk/betT7xZvy898jFGEPkuhSidfS49jM7vjbzWY=;
 b=rIVroDYRvxpvm6olyDAgDfCmBnbNpRH9Zm2xTzmrKzsH5FgvE8tYHRE2T7bFRivu9A
 g7JIn4cG1zptfVXZuKu6SVdo48GpASYAsLbBHeIKZD9aY03PqYImky9aC3ICoD552B3N
 y3uWdWH3hXb31DCqAVsVERgOVniBqBn99qAzGuC1pGdN7UsT54m6s31HkAJ3BGQI2Erm
 IIbRV2luZxkK0cGABo2agKwsFw3pYTL7gRahAwTHnDAbFfAOWjhBGIv4resvRfXS9mbI
 fbq6ilw8+29mjr6x9CEw3FsQQMsF0k9/A4NwPwzVhaXxi+yNjp7ydE9Z1GjvuFIU7exr
 qU6Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796076088; x=1796680888; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9IUKmVYL0HJDoS9Npw5qof4NCrMm7Gym7iuNYWHP7X8=;
 b=Xhb5koSJvVbifZD5GwemoaCMFTRVhe3zgWm9oc6mYu+vF/2GXBiZMMmb33XCGcuu6C
 NvCK1i7uTdcU0/7hw4lLsGdSaRCcREv4Ouqp2Xnhs+CL6MXMvh1zIwNevo6RqTroOhxd
 ceacwgwbRp+V+ovqfRYm/BDpl36KYYt+gKwtswZJeMW255XYB3rpmD+CpZ/o2fuxiXxD
 jg9nL2SWvNvU/uClPXGdME2lSTJSFIsyEWkqaSeaf0lbEDtkmT+zT/7U8qCPi6V/WEMD
 DsD3OFaabzCrtdQBSyGj7QxSu1mab2WTPzNy9ZtYEzxHRuUdtcasmKYnhEhe8jO+OozT
 wXCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796076088; x=1796680888;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9IUKmVYL0HJDoS9Npw5qof4NCrMm7Gym7iuNYWHP7X8=;
 b=hSVlcPBShWsmQVZGragiEHR7jKZyZe7/tR4ySPfpBXwgMMoezsfTy8OsmsAimZDuQ1
 KRcrmF/W418sluBzXs0wBhvPz115ipdUTMUtLifXKBHRGuxxZDR7EUTXzM22/Jkc0rLp
 LOani1QX8UoNACHV8F3vZR8MPTiDpjQIQt80vm5PwywhCw0ep/k1KamstWiq53g4P1ni
 fJDr/wXA5S7qqNGcnt5iGTLc4i7nvfwutj30TkMAYbMAprn8+KLzKbzZEbPZ6UBVems0
 DaxejwQjbP6qrfjqVxiX/xEJuJXG7/+FlR+NbwMhxS7SvqckDxrlakD9emkox26rg7dZ
 3NEQ==
X-Gm-Message-State: APuU4Z+k3pMquJpsSFTUo0aSTw86Rota1ks2vpC2GUBX/QqpMP4t1H11
 E0YeREsqtwM7eOyNK3BtnS8DvV7CWkN4eYzenm7PZM+zzdSF/tEGuxWU3bXJwzxVvm24umAEqQZ
 V9x2SsCkF4VkvyQR87c7EbUYSlbHX78U=
X-Gm-Gg: AZFdTZexFlxmpxAVWwIWbgi+iD/KO2Fj16XIKlxopyyMrAur7ETTgZwc7Ve3Hf3vL5f
 N1x9+fT1PEedK233UwBdJZGQExKKP7KeJQwVC7bIRUGEeJWiyWUn+/yPPjrvcz5gv0cejbqHmrx
 M4973ke+8cLtTT1KBOs9CMhIAGvdj3unZn23S8Cd3Ga+WJS36v+fh7Ehdwzg8t1TOGaJuCansMu
 CYysdJ9OFikrcI+k85BSRacSEQSf51A3b6Hr2J/PEvZwJQZq4NGuc+9dleKpM5dAgwdl+qshtWL
 XOrJJki56xvN64ZKxvQnCBUimqUS4UR+B8xaGOjfc9LLqx5mduFT/tNt1xPIgEnIO9rAvCwa5b5
 Yr9C9zWNe29YopFaLf/CTcxS/Xexn/ruhxYAIZUxOEuHnsZjfdxnS20LbKqwAKJ0Yk6T7MdpTto
 QPue3cz7qjcO9STHv0de/Tbg1HNA0UoJh5pS8UjNS9wOKGKuLGQPZP1UDdP8qRW8yvENBY1ES5G
 YeP8pFb
X-Received: by 2002:a05:6808:3199:b0:4e8:b729:3ebe with SMTP id
 5614622812f47-57a0b953d28mr54733733b6e.4.1796076087698; Mon, 30 Nov 2026
 14:01:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130204127.95599-1-shahyan.soltani@amd.com>
 <20261130204127.95599-2-shahyan.soltani@amd.com>
In-Reply-To: <20261130204127.95599-2-shahyan.soltani@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Mon, 30 Nov 2026 17:01:16 -0500
X-Gm-Features: Aa3M54oxaL1f1oMyuu2WLfnazlrSs84b1yzYCdl7Qp8QCpwaD4sdJYFr0BTafIc
Message-ID: <CADnq5_OgvT63mHqjYnj0pZnoU_PtjXz69oLP+De6yL+PCiL2OQ@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] drm/amdgpu: implement IOCTL specific skip resume
 list
To: Shahyan Soltani <shahyan.soltani@amd.com>
Cc: amd-gfx@lists.freedesktop.org, christian.koenig@amd.com, 
 alexander.deucher@amd.com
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

On Mon, Nov 30, 2026 at 4:06=E2=80=AFPM Shahyan Soltani <shahyan.soltani@am=
d.com> wrote:
>
> Commit a66aee8f3057 ("drm/amdgpu: get rid of amdgpu_drm_ioctl") removed
> the amdgpu IOCTL wrapper in favor of DRM upstream's IOCTL handler.
> Removing the wrapper allowed an amdgpu device to resume from BACO/BOCO
> mode only when required, however, it failed to account for DRM core
> IOCTL's which require the device to be active.
>
> Add back the amdgpu_ioctl wrappers for both 64bit and 32bit systems but
> conditionally resume the GPU only if the IOCTL is not specified in the
> newly introduced amdgpu_ioctls_skip_resume[] list.
>
> Fixes: a66aee8f3057 ("drm/amdgpu: get rid of amdgpu_drm_ioctl")
> Suggested-by: Alex Deucher <alexander.deucher@amd.com>
> Signed-off-by: Shahyan Soltani <shahyan.soltani@amd.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 102 +++++++++++++++++++++++-
>  drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h |   4 +
>  2 files changed, 104 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_drv.c
> index d2db20c172c6..5cfc857906fc 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> @@ -3009,6 +3009,104 @@ static int amdgpu_drm_release(struct inode *inode=
, struct file *filp)
>         return drm_release(inode, filp);
>  }
>
> +/**
> + * amdgpu_ioctls_skip_resume[] - List of IOCTLs that do not require hard=
ware access.
> + *
> + * This list needs to be maintained against the most recent DRM IOCTLs.
> + *
> + * If an IOCTL is specified within this list, a runtime reference will n=
ot be
> + * held for the IOCTL, preventing the GPU from being resumed upon entry.
> + *
> + * TODO: Add the remaining DRM IOCTLs which don't require hardware acces=
s.
> + */
> +static const bool amdgpu_ioctls_skip_resume[] =3D {
> +       /* DRM IOCTLs */
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_VERSION),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_GET_CLIENT),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_MODE_GETPROPERTY),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_MODE_GETRESOURCES),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_MODE_LIST_LESSEES),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_MODE_GETPLANE),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_MODE_OBJ_GETPROPERTIES),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_MODE_GETPROPBLOB),
> +       /* AMDGPU IOCTLs */
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_GEM_CREATE),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_CTX),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_VM),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_SCHED),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_BO_LIST),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_FENCE_TO_HANDLE),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_GEM_MMAP),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_GEM_WAIT_IDLE),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_CS),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_INFO),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_WAIT_CS),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_WAIT_FENCES),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_GEM_METADATA),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_GEM_VA),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_GEM_OP),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_GEM_USERPTR),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_USERQ),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_USERQ_SIGNAL),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_USERQ_WAIT),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_GEM_LIST_HANDLES),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_PROC_OPTIONS),
> +       AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_UALINK_HANDLE),
> +};
> +
> +long amdgpu_drm_ioctl(struct file *filp,
> +                     unsigned int cmd, unsigned long arg)
> +{
> +       struct drm_file *file_priv =3D filp->private_data;
> +       struct drm_device *dev;
> +       unsigned int nr =3D DRM_IOCTL_NR(cmd);
> +       bool pm_ref =3D nr >=3D ARRAY_SIZE(amdgpu_ioctls_skip_resume) ?
> +                     true : !amdgpu_ioctls_skip_resume[nr];
> +       long ret;
> +
> +       if (pm_ref) {
> +               dev =3D file_priv->minor->dev;
> +               ret =3D pm_runtime_resume_and_get(dev->dev);
> +               if (ret < 0)
> +                       goto out;
> +       }
> +
> +       ret =3D drm_ioctl(filp, cmd, arg);
> +
> +       if (pm_ref)
> +               pm_runtime_put_autosuspend(dev->dev);
> +out:
> +       return ret;
> +}
> +
> +#ifdef CONFIG_COMPAT
> +static long amdgpu_kms_compat_ioctl(struct file *filp, unsigned int cmd,=
 unsigned long arg)
> +{
> +       struct drm_file *file_priv =3D filp->private_data;
> +       struct drm_device *dev;
> +       unsigned int nr =3D DRM_IOCTL_NR(cmd);
> +       bool pm_ref =3D nr >=3D ARRAY_SIZE(amdgpu_ioctls_skip_resume) ?
> +                     true : !amdgpu_ioctls_skip_resume[nr];
> +       long ret;
> +
> +       if (nr < DRM_COMMAND_BASE) {
> +               if (pm_ref) {
> +                       dev =3D file_priv->minor->dev;
> +                       ret =3D pm_runtime_resume_and_get(dev->dev);
> +                       if (ret < 0)
> +                               goto out;
> +               }
> +
> +               ret =3D drm_compat_ioctl(filp, cmd, arg);
> +               if (pm_ref)
> +                       pm_runtime_put_autosuspend(dev->dev);
> +       } else
> +               ret =3D amdgpu_drm_ioctl(filp, cmd, arg);

Kernel coding style. please add the {} around the else block.  With that fi=
xed:
Reviewed-by: Alex Deucher <alexander.deucher@amd.com>

> +out:
> +       return ret;
> +}
> +#endif
> +
>  static const struct dev_pm_ops amdgpu_pm_ops =3D {
>         .prepare =3D pm_sleep_ptr(amdgpu_pmops_prepare),
>         .complete =3D pm_sleep_ptr(amdgpu_pmops_complete),
> @@ -3041,12 +3139,12 @@ static const struct file_operations amdgpu_driver=
_kms_fops =3D {
>         .open =3D drm_open,
>         .flush =3D amdgpu_flush,
>         .release =3D amdgpu_drm_release,
> -       .unlocked_ioctl =3D drm_ioctl,
> +       .unlocked_ioctl =3D amdgpu_drm_ioctl,
>         .mmap =3D drm_gem_mmap,
>         .poll =3D drm_poll,
>         .read =3D drm_read,
>  #ifdef CONFIG_COMPAT
> -       .compat_ioctl =3D drm_compat_ioctl,
> +       .compat_ioctl =3D amdgpu_kms_compat_ioctl,
>  #endif
>  #ifdef CONFIG_PROC_FS
>         .show_fdinfo =3D drm_show_fdinfo,
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_drv.h
> index 6b06c0956e48..d213b3b420ed 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h
> @@ -43,4 +43,8 @@
>
>  extern const struct drm_driver amdgpu_partition_driver;
>
> +#define AMDGPU_IOCTL_SKIP_RESUME(ioctl)        [DRM_IOCTL_NR(ioctl)] =3D=
 true
> +
> +long amdgpu_drm_ioctl(struct file *filp,
> +                     unsigned int cmd, unsigned long arg);
>  #endif
> --
> 2.56.0
>
