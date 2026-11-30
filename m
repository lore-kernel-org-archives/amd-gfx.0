Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76AC0606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 20:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JAGRe4qV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 15E0B10E2D9;
	Mon, 30 Nov 2026 20:03:25 +0000 (UTC)
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com
 [209.85.161.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 087F610E2D9
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 20:03:18 +0000 (UTC)
Received: by mail-oo1-f53.google.com with SMTP id
 006d021491bc7-71adbc33515so460251eaf.2
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 12:03:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796068998; cv=none;
 d=google.com; s=arc-20260327;
 b=gbQIpIIvSYkYJEfCje9B3pR9hR16uIyS9G0Wtw9ud4HWB/Ivdx+5OuPu6xd86sakZv
 b2IuKkBbvlbCKSE4woFl28l7+onwRgKiZn80rWs00sKDhgDp9dAikvACLtjaSE2Y/lSv
 cxNYNxqjyqXYh7rZFPE6wZDa0YfdkjtAZsfbSmyHvpIUxGaDVFYsr9SbnfLuO/+YS3J+
 sk1bPX0ad2N/ki4XQ1EFuzN7wlWk4MHE+VMphcfwxzY9OmHU3GqX6/9w8Rxx8+1Lepv9
 uLHSDCWFheWeBTp2f1pGwtG7O43PlUUsozs595QurJT2dxLMvCvG+RxurfIJOyDXoNyQ
 BP4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Elp1skpWL0rDlKa029+rePbsr6C4anBwjEqAYRhzOa4=;
 fh=3wuv5t/25dfslDevE6bGrkYtShPRACbmyBqGVxi5gVI=;
 b=OcQ76FRMEEzDGDfx4UVVInR9vrVPBzXiuykvSDkJa3c5qTWADpN7REb9NJegEj1TqI
 CTcZmTagUUAwY2EtvKhiLki+vHMY9lrEmVwCoww9TuuK7KTWcG+b7q9RjWcurcNFeTdM
 J7vXpGhHN0je7eo+LBY1z0OouqjwyVwM540OfwLDn6QaKQzrdGHUyiVc6v4T2UBN88WC
 EjbRH2wZLPcmm5/8V/Fk40ltgtb8lOB2fREtrlrHwPGHR1UeEA2mIT6nAONUJk0yBxvQ
 D3XQ2x2iEjACJMw6foBi/zyVM0TEq96dBqPvjsTmQGF9C/+rpSYIZGwK/KcnuJhEeITk
 XhiQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796068998; x=1796673798; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Elp1skpWL0rDlKa029+rePbsr6C4anBwjEqAYRhzOa4=;
 b=JAGRe4qVMSyvEUN5HGph+u2dD4CzT9BGfmRWSbG55A5eTdrisL1beO/46TQhxWHH89
 RV7+MbC1uJRPJs2WO5gVIscqX9GCYh5edlUYtoEqdx5OEnx4dn5Ji9xpplVIv61XUKyy
 OIBj50nc4TJFHjWpLbdI0Jkrj6I7pcbXtNSQcDWBd64scTOB3GRKRORm6/ADHGydBMEC
 xr/JkIUo+rdlZydiKUwx29dSbdGwWx/DrqRwgfUO9+0ZULkXC6ovQPZf5yGcfL/4d87I
 9rvmMT+TXrmE6FvFLEdEiKVClaMOLbOqBvHjvpXuPq8t7liswfq/hT9G62MyGftA7BKI
 HCPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796068998; x=1796673798;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Elp1skpWL0rDlKa029+rePbsr6C4anBwjEqAYRhzOa4=;
 b=z5gjnH+b3PAMQNpvB37nhyFjQ+ntAwbdOB4qq3Rk/U/FKcIG4egz2BlhOOymOiO/Qa
 cEAO6Tp0LaqI8cXsN2pHpdCBEhyduOgyrWR1JSslS5weMIXL2Ef7oh2Of+Yrye1o73x8
 6CkSIN2AEZ/0LluCGUadoUPLOrJWGLG1TDq2G0xhJCUXGMZ6p5Nv7qC6ZsbeHSlpamZ+
 aoqxnloMePSR5OqR94R6g+8RmprnfUh/sFuFeg/dzvU7TxMeBuSH4NvYh0pHG1nkNPPU
 /bT03SwzWJPjEleXUqXWVtDyKGLWF0k1iH0qmQHxjw6NHv4FjsmdSSSJb9RRM2WbVLyV
 O/dg==
X-Forwarded-Encrypted: i=1;
 AL+hErER5xiHhx3X2J7j8fpM580Yrbqof3JDbgMZ5Z7hslGHuKaP/RsEIMGSJuw3LPXIGMIKR0FFbB65@lists.freedesktop.org
X-Gm-Message-State: APuU4Z85OroI7uQnNKrVpykuUMyImaMfvvk9K/MJbIXRK79EtC8CbiGT
 WxBpfKRwVXbrQUBr4Cuzt1LOX8OXEuiHVxHWX5kjQHFP0i+YSR7I71TpnzYkZvX0YgdCWFUcSH5
 eKSdvOjz883zvGbAAhzjOVo+CAboCUKU=
X-Gm-Gg: AZFdTZeSUS7AuRIbiATecYIP9yRZqKpvIYLtabXhAQAkSwDXTV1vvC6xk1AfWHtnGpY
 79lJWjXGNnz1CnN+YWiv86hEFbM42kJPyFsrNGX+5CzpzdJJsruOv7XTNMuCyxgmpPQdiMBotmr
 OVgoOUImr0+tN3NzpgPt7EKRHjC1+yttKPgit2kzLoKyTkCnqY4HY02jTZDk+VLMaVFF6U29YY0
 ILi70xkfA96MsC1f/6KwT+cMAKWWLkYMeaRferh6G67Gr0iYvZu+20/OdFk6VlIzqSL4hYwgdf9
 PzeGKUC8oV+lt0n+h+A/TJEZWzIzLR/oTf2aVZvwlUrgeXnAuZo9ntXvqYX8xqpDLlnCu4Nn2iT
 hbb8AntCnYGkZeuQc9Ahngeo3H4iCltFrSEZMAjnF06OsJq9XkmN0SiJ7u13Em44ZCHKK5vk1a8
 D6jOAgRIJcqm/x6Tg4SXilcNcn0sanynrdG/RN0XNkCw714AeN0aA4l8sasjI=
X-Received: by 2002:a05:6820:7092:20b0:71b:c1a8:c624 with SMTP id
 006d021491bc7-71bc1a9043bmr2154158eaf.2.1796068997815; Mon, 30 Nov 2026
 12:03:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261128-amdgpu-uninitialized-data-imu_v13_0-v1-1-e2c0ddb75ee7@kernel.org>
 <CADnq5_OZ=hEgN19jW92i8mQtNHPE0vGHPwDkKONNioOgqyaVLQ@mail.gmail.com>
 <20261130195618.GA1098533@ax162>
In-Reply-To: <20261130195618.GA1098533@ax162>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Mon, 30 Nov 2026 15:03:05 -0500
X-Gm-Features: Aa3M54qDOh7Pg_pAZ6bBsn9GBXOtC9W1P6zMVPcMPc0FNHfwGOZsKQ7TjhDM_UA
Message-ID: <CADnq5_PhcPdA9bn7ECOxrD3ffQLW401YV6Df5yE68tw-KT94mw@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: Initialize data to NULL in
 imu_v13_0_program_rlc_ram()
To: Nathan Chancellor <nathan@kernel.org>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, Frank Min <Frank.Min@amd.com>,
 Likun Gao <Likun.Gao@amd.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 llvm@lists.linux.dev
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 2:56=E2=80=AFPM Nathan Chancellor <nathan@kernel.or=
g> wrote:
>
> On Mon, Nov 30, 2026 at 11:58:38AM -0500, Alex Deucher wrote:
> > On Sat, Nov 28, 2026 at 11:26=E2=80=AFAM Nathan Chancellor <nathan@kern=
el.org> wrote:
> > >
> > > Clang warns (or errors with CONFIG_WERROR=3Dy / W=3De):
> > >
> > >   drivers/gpu/drm/amd/amdgpu/imu_v13_0.c:264:30: error: variable 'dat=
a' is uninitialized when used here [-Werror,-Wuninitialized]
> > >     264 |                         program_imu_rlc_ram(adev, data, (co=
nst u32)size);
> > >         |                                                   ^~~~
> > >
> > > It is not wrong that data is passed to program_imu_rlc_ram()
> > > uninitialized but since this warning happens early in clang's fronten=
d,
> > > it cannot see program_imu_rlc_ram() is meber called due to r being
> > > -EINVAL and even if it were, data would not be dereferenced because s=
ize
> > > is 0, so it is never actually used uninitialized.
> > >
> > > It is bad form to pass uninitialized values to functions even if they
> > > are not used, so just initialize data to NULL to silence the warning,=
 as
> > > it will need to be properly set up when support for calling
> > > program_imu_rlc_ram() is added.
> > >
> > > Fixes: 9caddf5f7de7 ("drm/amdgpu: Add imu v13 ip block v2")
> > > Signed-off-by: Nathan Chancellor <nathan@kernel.org>
> >
> > I already squashed the identical change into the original patch last we=
ek.
>
> Ah, my apologies. I used the tree that -next pulls in as a base (the
> drm-next branch of your agd5f/linux.git) but I see now that the
> drm-amdgpu-next branch of drm/amdgpu/kernel has the correction. Sorry
> for the noise. I assume a sync will happen at some point to make this go
> away for -next?

Yes.  Sorry.  I forgot to update the agd5f/linux.git mirror when I
updated the drm/amdgpu branch.  Will do it now.

Alex
