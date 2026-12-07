Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 328DE606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 22:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dI/u0sKM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0E0410F6FA;
	Mon,  7 Dec 2026 22:44:48 +0000 (UTC)
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com
 [209.85.210.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 86EDE10F706
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 22:44:42 +0000 (UTC)
Received: by mail-ot1-f50.google.com with SMTP id
 46e09a7af769-86156081432so1429433a34.0
 for <amd-gfx@lists.freedesktop.org>; Mon, 07 Dec 2026 14:44:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796683481; cv=none;
 d=google.com; s=arc-20260327;
 b=bX5LdECJKDsI1047WoEPHY7oETWp7Ouhpv4w1fDeI9ofC15SsqRVqbN+TKlZ7dUR0U
 4kOf/8KYoSUx0jcdsjC9AVZHGE6FkhvYxNph5d8O6686EhKrGlsBTBD/AiPFAsaYUcKL
 SEFzz6pgsC5tZwWelkLkXHM+O3H+bXq3vU9NsNdNksu/n2b4HCueNpQmyPORe4TfgY83
 tBU5FXMFhTA6gIGwEYoMiTz+hbN5ONVqBzQkcev15MYu1rEIIBieUX3uuWROyIU60puJ
 bwPRt+FwXepz16XhyEXC1QMzv2kh+FBpLs0uPuXC61gt4i1vB17mT7Vj1e6hFhcZkFkm
 +ssQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=uOqvWgOm7utDsTf20xAKJjecpjIbuBWeyMveIykArC4=;
 fh=7dtObA3PYfiixOYlJ+p4WhfQLX3r8tGZRZlhqpKAywI=;
 b=SnL9FQ52WYs72pTH+/fr/wkeAcWrkNri94sRXVA+PBZz/HmI6eMCpGhdRkSprmGMkz
 sqsgNL+vBunbz9H7eiqKiRd4ztUFz3+HrS7bTefuzhOblk/48ubEEsc7YTb5ZN5CZm21
 uR35Z525ySEPTFJtynU3b1nS+ynrq8R/Q6svkGJEAQFU8kl6Ijv14HknaVwZyw+SWzgG
 4oA7ndiqnng/ynwcFfClCGs11s2MKbVw0aLoWZ842hI7cBy7dzO2Z5g/BdqQ90iH+pxi
 /rkGi05x3PJLcnBkRc2me8W8NXiaj4ojPTWFQ6Y4E7g1D7v0FFgFlVOXtDWR+evquHMR
 bSng==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796683481; x=1797288281; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=uOqvWgOm7utDsTf20xAKJjecpjIbuBWeyMveIykArC4=;
 b=dI/u0sKMBYUQ4Ss7B9pPm+ZK96G0ApobYjxbHjEjA1+Pf+Z15l6LmsylY/CGNmvUBZ
 JCX130ZpX2DXQkYeJdiIQHwGZVCIXlKaCYip6C4odUAtC8prrwuOn93X1ic4CCzxOsI2
 uvKGjzEneC1/RsHjJvdzeaKNqfmitQIRqWqG9qwooUUkLZBHofEkZmYsoVLN2Ew3ChNR
 C4q7I+vKUEyKGIRmaHgn+ctF+/ZwN3ITCFhi+ZNQgYJWAulcI63G15zzA6PPQIWH7xK4
 84JTcT+WR1vpKxs8QuQH9r9RkKBKzL0LBbjhlzDcMKeXkO2HKB1d4ug8z+6B4OaumzS5
 TaCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796683481; x=1797288281;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uOqvWgOm7utDsTf20xAKJjecpjIbuBWeyMveIykArC4=;
 b=RJE3xtOJT1HIGSYQa7MrgFG5PPOrVssWGlSzQlYVd/+fzjcskx0kq07LrhPSxVxy0H
 sVtgyld7DRYlTSZjy4vNa+68EcKLqdQkCt/7k4RbVDYzuuMRV44B16eiEHfSetM3FSOz
 CRwXtch2w/JpSV6JucuMioDNJF5P12Rt50b1LxVsVEDtisEySWuTpmR1Ka/PDafbd7Y3
 LmgTCAE/flf0WhcMD+/k+6ShEPmBQXfkiwFWiRw1aE0dirXZRBqGyologkdrr9ja9Shd
 gqjeqVI2dePQByVU7Diq412eWExQvr7nEsWhaowqhk6jcU/m3SM010ZjVIoLUtc+zcMl
 U/YQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEYiVhed2Vl+31fzwTznUMOeFUsXnMQ5MQdVWIMlMOQG4jct4lpzcYwIT3ybdD5SK/hZmhiCOWS@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8utq5x0g0LDHe/9t4fHO1lpoVqiaWJB54dSOa4qk31Iig8EB8u
 YzlxP/VSUFO3HYSREVz4MUCvUmjo7yhpQwDL/KSyFH+//nLMb7oNzg/3x4lpznNCKjjHoqQh17B
 pMdhyryy5nz6HKdLJ0ry0dIseICqYjto=
X-Gm-Gg: AZFdTZeH8l8ZXDvDBwCPkIky9JwNV4X0BtX8ZUsOmGJHB5ItfOyXblQAfxRbDYdadZn
 B34V7/WSwqgYwrNyg3k1McRY627876fMUG0XlinZQcYajMi9uc/Mb9MuXYE+3rovO2qbcw29Vut
 k3yG1cVhoTTe4hkdouWFZQzqer4+ioXtz6wPAgfn7/xle9xjOtLyHDYzWTz1HvlfkXR1koXRGSx
 aV+wkqcqPTXPH0rKSOEfLoeCB/cv8hxhgtMCbQLPCDpBqsgQH8ZEdR2p3hTvwtBPV6o+UIzPiuB
 id/qL4YCFDqfFudKlj0z4qgu/MsrpsfNnyEa24Ui/ktUGGVxmzaK/ajMl85sR6u8Y5SDnikmWry
 Xo/AXYsvLFU4pCyPCrNJDVpTo/Do038y/Vse1En2A9l+y8ko0BM1Vp4vQ+eZayLFFMdKsQlPpVJ
 QgoLd7hy9GIK9K7l67Qmeq6BQDspJ95DinTSUmGoEFopsvuqrRWT/R1j6hXs+/X3Dto0atbfxuP
 SOOZGYM
X-Received: by 2002:a4a:d802:0:b0:6d4:d6ba:c744 with SMTP id
 006d021491bc7-71bfac6859emr8359110eaf.0.1796683481413; Mon, 07 Dec 2026
 14:44:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207164616.342131-1-siwei.he@amd.com>
 <sashiko-outbox-254671@kernel.org>
In-Reply-To: <sashiko-outbox-254671@kernel.org>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Mon, 7 Dec 2026 17:44:30 -0500
X-Gm-Features: Aa3M54p8mAqQ9IDhTP00gLVgZT9HjGaTiZbVkVLMjQkex_bw-WNHLMS3nO6Qx9k
Message-ID: <CADnq5_Pr-mDjW27K1mfgT2YzfQq_Pd_E=Sa0R1K=+ZVC5_0t1w@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: add AMDGPU_INFO_CU_BITMAP query for per-XCC
 CU masks
To: sashiko-reviews@lists.linux.dev
Cc: Siwei He <siwei.he@amd.com>, amd-gfx@lists.freedesktop.org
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 1:51=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/amdgpu: unlocked xcp_mgr and fpriv->xcp_id read in
>   AMDGPU_INFO_CU_BITMAP
> - [Medium] drm/amdgpu: unsynchronized cu_info.bitmap read in
>   AMDGPU_INFO_CU_BITMAP
> --
>
> commit 9136819ee01b46141572e7646bc11c38e4e16309
> Author: Siwei He <siwei.he@amd.com>
>
> drm/amdgpu: add AMDGPU_INFO_CU_BITMAP query for per-XCC CU masks
>
> This commit adds the AMDGPU_INFO_CU_BITMAP query to amdgpu_info_ioctl()
> along with amdgpu_gfx_get_cu_bitmap() to return un-folded per-XCC active =
CU
> masks scoped to the file descriptor's partition.
>
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_kms.c
> > index d442a2d963945..b00b25abb74b8 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> > @@ -1452,6 +1452,70 @@ int amdgpu_info_ioctl(struct drm_device *dev, vo=
id *data, struct drm_file *filp)
> >                       return -EINVAL;
> >               }
> >       }
> > +     case AMDGPU_INFO_CU_BITMAP: {
> > +             struct drm_amdgpu_info_cu_bitmap *cu_bitmap;
> > +             u32 num_xcc, num_se, num_sa, nent;
> > +             size_t sz;
> > +
> > +             fpriv =3D (struct amdgpu_fpriv *)filp->driver_priv;
> > +
> > +             /* scope the reply to the partition this fd was opened ag=
ainst */
> > +             if (adev->xcp_mgr && adev->xcp_mgr->num_xcps > 0 &&
> > +                 fpriv->xcp_id !=3D AMDGPU_XCP_NO_PARTITION) {
> > +                     /*
> > +                      * A mode switch is not blocked on open file
> > +                      * descriptors, so an fd outlives the partition i=
t was
> > +                      * opened against. Widening the reply to the whol=
e
> > +                      * device would break the scoping this query prom=
ises,
> > +                      * so report the partition as gone instead.
> > +                      */
> > +                     if (fpriv->xcp_id >=3D adev->xcp_mgr->num_xcps)
> > +                             return -ENODEV;
> > +
> > +                     xcp =3D &adev->xcp_mgr->xcp[fpriv->xcp_id];
> > +                     ret =3D amdgpu_xcp_get_inst_details(xcp, AMDGPU_X=
CP_GFX,
> > +                                                       &inst_mask);
> > +                     if (ret)
> > +                             return ret;
> > +             } else {
>
> [Severity: Medium]
> Can this lookup race with partition switches or lazy partition assignment
> because adev->xcp_mgr->xcp_lock is not held?
>
> During a compute partition switch, __amdgpu_xcp_switch_partition_mode()
> holds xcp_lock and calls amdgpu_xcp_init(), which clears xcp[].valid and
> rebuilds xcp[].ip[] before updating num_xcps:
>
> CPU0                                 CPU1
> __amdgpu_xcp_switch_partition_mode()
>   mutex_lock(&xcp_mgr->xcp_lock)
>   amdgpu_xcp_init()
>     xcp[i].valid =3D false
>                                      amdgpu_info_ioctl()
>                                        if (fpriv->xcp_id >=3D num_xcps)
>                                        amdgpu_xcp_get_inst_details()
>                                          !xcp->valid  <-- spurious -EINVA=
L
>     __amdgpu_xcp_add_block(...)
>       xcp->valid =3D true
>     xcp_mgr->num_xcps =3D num_xcps
>
> Running between the AMDGPU_XCP_GFXHUB and AMDGPU_XCP_GFX block updates ca=
n
> also read a stale or torn inst_mask, and on a primary-node fd
> amdgpu_xcp_select_scheds() mutates fpriv->xcp_id in place across loop
> iterations under xcp_lock.
>
> Holding adev->xcp_mgr->xcp_lock around reading fpriv->xcp_id, checking
> num_xcps, and calling amdgpu_xcp_get_inst_details() would serialize this
> with both paths.

This should probably be fixed and I think we should fix the
AMDGPU_INFO_HW_IP_COUNT case as well in a separate patch.

>
> [ ... ]
>
> > +             ret =3D amdgpu_gfx_get_cu_bitmap(adev, inst_mask,
> > +                                            cu_bitmap->bitmap, nent);
>
> [Severity: Medium]
> Should this acquire runtime PM or adev->reset_domain->sem before reading
> adev->gfx.cu_info.bitmap?

This should probably be fixed as well. The AMDGPU_INFO_DEV_INFO cause
already calls PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND(dev->dev, pm);
to make sure the GPU is powered up.  Alternatively, we could drop the
cu bitmap cache update on resume for the affected chips.  The cu
bitmap should not change at runtime.  The values from init time should
not need to be updated again.

Alex

>
> amdgpu_driver_open_kms() drops its runtime PM reference via
> pm_runtime_put_autosuspend(), so runtime resume can run concurrently with
> AMDGPU_INFO_CU_BITMAP.  On GFX6, GFX7, and GFX8, gfx_v{6,7,8}_0_resume()
> reaches gfx_v{6,7,8}_0_get_cu_info(), which zeroes cu_info in place befor=
e
> repopulating bitmap[] over MMIO:
>
> CPU0                                  CPU1
> amdgpu_pmops_runtime_resume()
>   ...
>   gfx_v8_0_get_cu_info()
>     memset(cu_info, 0, ...)
>                                       amdgpu_info_ioctl()
>                                         amdgpu_gfx_get_cu_bitmap()
>                                           reads cu_info.bitmap[]  <-- zer=
os
>     /* repopulates bitmap via MMIO */
>
> The same race occurs during a full GPU reset under adev->reset_domain->se=
m,
> allowing AMDGPU_INFO_CU_BITMAP to return 0 with an all-zero or partially
> zeroed CU bitmap to userspace.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207164616.34=
2131-1-siwei.he@amd.com?part=3D1
