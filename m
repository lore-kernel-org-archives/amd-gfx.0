Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FAA606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 22:06:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xvPm2Naa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3168010E790;
	Wed,  9 Dec 2026 22:06:52 +0000 (UTC)
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com
 [209.85.161.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD30D10ECB5
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 22:06:45 +0000 (UTC)
Received: by mail-oo1-f53.google.com with SMTP id
 006d021491bc7-6ddaf3b8defso100908eaf.3
 for <amd-gfx@lists.freedesktop.org>; Wed, 09 Dec 2026 14:06:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796854005; cv=none;
 d=google.com; s=arc-20260327;
 b=ao78MzhffmuqAusPexNTA+FLXLxxJQc0sNb7eX5/H1ouEYB08/z5jHkN14qJgvI0vi
 h+qBM3PgXpR7nelATn27EXW3YuXILgXgLIYC/NSYIe5Ozc6ORLZoEUHOAMyG25rtUAc9
 ZvStwgnXp0eEJdbwIX/9Stan8wTQ9jUq0p0ndXItyoDH2mUpNQpJQLoQ1Sh0G5uLChAr
 jU7wbZku8p9mcKfvPEM4NnfBCOa/4c8+vthfu1BWTgDczjzrQIe/IwRatOalxgDq5ZUp
 bmxVVGOH6PMaG8JdG6Xr717lcbk7D91pzlkeOG9KQU46P2HYtcMl83f1SId4tQQTbwDs
 6usQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=C+Mk7OQKiIQx5TakX3qoVZ286JdN6xMEHy1RWMJdCJk=;
 fh=frqUQmjqptvN9EHETHod6QNqpUXBwNPuCpXKa2gGiDE=;
 b=iGwxOpKcIU4R+L5/ld+mLtnnEmwOq8mG8t9z76Z/7sGIwVR9lY0KNiqo3d+pyBff9z
 1Mskt17Mrxtn/30NbPwoTFqtfyBZ5V5BPHrYU14rCt2SevG4bqhqhkxIoZZ70FrvSWrU
 AMhmxbwptf1XqLunxnlJY4qwVcw7Paa26rtw+bV903X4eSsqjmE9KGnUq8lHTECb01PC
 HyXHVePHya93EfJZ0CtkZlvmJvVz3l7zBd942np7rhD6E5O6g1ebqcGzgzXQM4WcdRZS
 yz+Hugmy6wii4oykadk/5XhO77IZaKOADKg88SCrcrpADToKLAOT++7ksBPNVDjDTTVm
 j55g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796854005; x=1797458805; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=C+Mk7OQKiIQx5TakX3qoVZ286JdN6xMEHy1RWMJdCJk=;
 b=xvPm2NaafaHyNpathN+3SfLQQsiVOdWSt4cnt4+dTcMTwRIYfBGe9tva9NcNlU/K49
 7FlmuzHKmUtCtEJHydh6+K/O0EhI7MtzRX2pVx7NikLwuQ0dVj+FQr9+LbXbRKYKMGSJ
 c+T4ODC8QUpHka0l+DirAqNrk9g0Rrrp02oy6RxXyo9kp2KkfSzLTBWgoPUbLT3BU2Si
 kumFHeg45HVAlW42uivBrjHMvBfksIrp14mgXkC6acTpbHGeh0ZnfTrpHSFzzytKfRuU
 ZUyMgUwZ2KQpWCvrOrxzw+R80L8/wLcVC5BUtUVHYq5+0OxAhqEi8rlEtnQbk/TFOe3x
 Tdvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796854005; x=1797458805;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=C+Mk7OQKiIQx5TakX3qoVZ286JdN6xMEHy1RWMJdCJk=;
 b=zh0D1kibVXAZstYGG0j9bbZdsx5EkEMkOmCfAdTF41m1AxnAxFDjpuJid6DmAyxLEs
 MmLt37XZ8iOo2O8CyEmlxs8LIrd29wW3hf0JqxXzbdtuxWl4vY34lSEF3yw+sE/wscYn
 7cvFUWC/NgXswNmsY+/gPyg0kEbVsZ9jsKkIw1W9+Lg5gsJDtrP3rrVCOTWeAWgCER9M
 VzFcSRQM/mj+BO1FRBDHjPsmPa827a2JkucfPvJsdo2ioimiQpS5TQga59izwcL2fKeL
 bl2JBBLcYopfDyjSRftDVSyuT0nB23ziJCrWdRJaas0YvWCd/KLEoU+g12Hbi8o7DLU4
 2imw==
X-Forwarded-Encrypted: i=1;
 AL+hErGFpuRvos8pOUd3QO9tJHtvrOx1lJna6JPnT37yq67u3O/q6Q3VdYUfD1d4HVBx7vdduR6bIxYh@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9rPl725p5lIO3kiBoqdepGVguj5KLVMPlbT5L+FdiqNuP3GJJx
 3N/H28gg6O7gONUEECXf+nzmu5gx5/gJV4gAkbtIME9y6AFffFiz445iRFIxQH68sYWzY6xnOW+
 s42t1U91BgtT5W/1iP/mk49pJXdwnMZ0=
X-Gm-Gg: AZFdTZdReLh028+myo9MGuVfCKFHKphUPvjmZ30MpvdLE0/Ji9i+3wajGZbBFw0BV1J
 zecyAFfvQAw0a6gWLF96K7bNT/YEqNxXTgk172p5OOFff/ypWT6X/7L3GWTyvqLvPpL3llVmrF3
 356u9N2QvZMXE/tAWTnbrgUmiqACaKacRwOFXv2RSzVLvQyuf6C99fYtlwOebJZ/7cm2rJrmz9Z
 3kRI53roDMV0delwX5NVbVwfglzPhn58S9/OzCZSUs9pGKMW3u02M/qSGW763RVm6A+azYdOWc9
 II0by0xWYrFsvvV3O6u69TAYpxrzUkboVPw5RuQsPpEnS+Rvkxdf+546l5XcCn3Q0fg4DBdZE1u
 Wbq43/Zo9pczI48xi/BefHc0/WnIS5gjo27LMUcFKSV2p7kPcur+/66/VbqYu8y+yYdV+11dVIH
 jqmtnEugCjWdONOVNvT8QzuLh7UXZDaVtslC64BbsE+ipEgFDfXVgxQiMOlXE=
X-Received: by 2002:a05:6820:8585:20b0:71a:ed80:f0 with SMTP id
 006d021491bc7-71c30c12179mr2261701eaf.2.1796854004961; Wed, 09 Dec 2026
 14:06:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202155137.1102730-1-alexander.deucher@amd.com>
 <20261202155137.1102730-9-alexander.deucher@amd.com>
 <CH1PPF2C6B99E0C5DFBE6D74CE2BBDF23D9FF4C2@CH1PPF2C6B99E0C.namprd12.prod.outlook.com>
 <CADnq5_OTE8sF9cCnuZVH_YrpRcqha6CF_ORgitB_1m-uoZBkZw@mail.gmail.com>
 <CH1PPF2C6B99E0C4FAB657B7A5BE70ED1E2FF4B2@CH1PPF2C6B99E0C.namprd12.prod.outlook.com>
In-Reply-To: <CH1PPF2C6B99E0C4FAB657B7A5BE70ED1E2FF4B2@CH1PPF2C6B99E0C.namprd12.prod.outlook.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Wed, 9 Dec 2026 17:06:33 -0500
X-Gm-Features: Aa3M54onrRACSfqQHs26sW0g9orq07VO4zBVYR97mSUzRsNzxqdSh1zMnv_Prek
Message-ID: <CADnq5_OJXqUA_ZfDwc7vX2Uv=A57=UPO0gvtw8wYOs0dT7P2OQ@mail.gmail.com>
Subject: Re: [PATCH 09/11] drm/amdgpu: add UAPI to create user queue gangs
To: "Mohan Marimuthu, Yogesh" <Yogesh.Mohanmarimuthu@amd.com>
Cc: "Deucher, Alexander" <Alexander.Deucher@amd.com>, 
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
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

Thanks.  What about the doorbell offset query?

Alex

On Wed, Dec 2, 2026 at 11:26=E2=80=AFPM Mohan Marimuthu, Yogesh
<Yogesh.Mohanmarimuthu@amd.com> wrote:
>
> Public
>
> Hi Alex,
>
> mesa MR for gang submission is https://gitlab.freedesktop.org/mesa/mesa/-=
/merge_requests/46550.
>
> Thank you,
> Yogesh
>
> ________________________________
> From: Alex Deucher <alexdeucher@gmail.com>
> Sent: Thursday, December 3, 2026 4:32 AM
> To: Mohan Marimuthu, Yogesh <Yogesh.Mohanmarimuthu@amd.com>
> Cc: Deucher, Alexander <Alexander.Deucher@amd.com>; amd-gfx@lists.freedes=
ktop.org <amd-gfx@lists.freedesktop.org>
> Subject: Re: [PATCH 09/11] drm/amdgpu: add UAPI to create user queue gang=
s
>
> On Wed, Dec 2, 2026 at 11:26=E2=80=AFAM Mohan Marimuthu, Yogesh
> <Yogesh.Mohanmarimuthu@amd.com> wrote:
> >
> > Public
> >
> >
> > This patch is Acked-by: Yogesh Mohan Marimuthu <yogesh.mohanmarimuthu@a=
md.com>
>
> Do you have a link to the mesa MRs which use these?
>
> Alex
>
> >
> > ________________________________
> > From: Alex Deucher <alexander.deucher@amd.com>
> > Sent: Wednesday, December 2, 2026 9:21 PM
> > To: amd-gfx@lists.freedesktop.org <amd-gfx@lists.freedesktop.org>
> > Cc: Deucher, Alexander <Alexander.Deucher@amd.com>; Mohan Marimuthu, Yo=
gesh <Yogesh.Mohanmarimuthu@amd.com>
> > Subject: [PATCH 09/11] drm/amdgpu: add UAPI to create user queue gangs
> >
> > Queues in a gang will schedule together.
> >
> > v2: leader/follower rename
> >
> > Cc: Yogesh Mohan Marimuthu <yogesh.mohanmarimuthu@amd.com>
> > Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
> > ---
> >  include/uapi/drm/amdgpu_drm.h | 11 +++++++++++
> >  1 file changed, 11 insertions(+)
> >
> > diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_dr=
m.h
> > index 2379618f5df1f..b805b05e9e45e 100644
> > --- a/include/uapi/drm/amdgpu_drm.h
> > +++ b/include/uapi/drm/amdgpu_drm.h
> > @@ -340,6 +340,7 @@ union drm_amdgpu_ctx {
> >  /* user queue IOCTL operations */
> >  #define AMDGPU_USERQ_OP_CREATE  1
> >  #define AMDGPU_USERQ_OP_FREE    2
> > +#define AMDGPU_USERQ_OP_CREATE_GANG    3
> >
> >  /* queue priority levels */
> >  /* low < normal low < normal high < high */
> > @@ -422,6 +423,15 @@ struct drm_amdgpu_userq_in {
> >          __u64 mqd_size;
> >  };
> >
> > +struct drm_amdgpu_userq_in_create_gang {
> > +       /** AMDGPU_USERQ_OP_* */
> > +       __u32   op;
> > +       __u32   pad;
> > +       /** Queue ids passed for operation USERQ_OP_CREATE_GANG */
> > +       __u32   leader_queue_id;
> > +       __u32   follower_queue_id;
> > +};
> > +
> >  /* The structure to carry output of userqueue ops */
> >  struct drm_amdgpu_userq_out {
> >          /**
> > @@ -435,6 +445,7 @@ struct drm_amdgpu_userq_out {
> >
> >  union drm_amdgpu_userq {
> >          struct drm_amdgpu_userq_in in;
> > +       struct drm_amdgpu_userq_in_create_gang in_cg;
> >          struct drm_amdgpu_userq_out out;
> >  };
> >
> > --
> > 2.56.1
> >
