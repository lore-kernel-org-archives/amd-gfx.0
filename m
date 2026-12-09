Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07771606A329
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 22:28:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vVR8FVTF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9743B10ECA9;
	Wed,  9 Dec 2026 22:28:11 +0000 (UTC)
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com
 [209.85.161.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D5FA10E810
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 22:28:05 +0000 (UTC)
Received: by mail-oo1-f48.google.com with SMTP id
 006d021491bc7-71adbc33515so62462eaf.2
 for <amd-gfx@lists.freedesktop.org>; Wed, 09 Dec 2026 14:28:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796855284; cv=none;
 d=google.com; s=arc-20260327;
 b=NCDdiOMfdW1NQiTOToaYV+eHyPjpl3B3Vu8L92/Z4+CuVSP2BBpGJVf4nNe37epgGi
 3sSKfWvQTKUuATbqU0lFwyfVAgdR2QmHHu9uwHkrgpEnSV/gNCIQ2B25Q9kbETPvAZ9f
 UYCTQGpGE9tYefqyavKNPm878svA15Sw2RAPzc7StZ6/OYCicdJGb3D5UmEN89HlsLeB
 BaUuJSI/XYeAQKE/cfxGgJ3qRhSAFBdeLOonZDK3sqegARQeL7GITq2crPZTaZeR0MTr
 opqm1lmlHyRVc0hWGEL1XIy69CatVr+bMZD+cZ/W0TKtbj/20j3jLmsITmAskrotIEKr
 /7XA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=xTURENN6bBo7BqCByyE2lrASvmBmZESZgklQhherTjY=;
 fh=eTF7LU92NxBTujPKZhCNB9nZhcAaueCCDvsbAhRhY5k=;
 b=MJMJSNd86IN+qJy3OrDvu+wPRTVGAXGKL3WPsNMyyOYUlsgJX8XFBWNNBe7NmmtADr
 FA8rMp04nASAk0owlOCtDzbMs1w7AziW4KiU8lKIEuPBZ6Nfd4SYmHiLg+O7zDG7/Ter
 lkola9i6LYNc7l+lnmL9dQTfg88ypZXOlHQ2zOg/+vBkYaiqCWumTp3I+Q0UnogVngFh
 34dhVTut3spmnNhY1omCAUfmwgDCu/+Hor9yRi1LIbzw0RhmU0hAa9uyK64/WcTvg9Wf
 t6GPTK6XYfpK1fqy7FBTelsvMTCdQtvSKiYuGePvgELLVfwKsP2BAIkfbODxU1UtZx2C
 YDsg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796855284; x=1797460084; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xTURENN6bBo7BqCByyE2lrASvmBmZESZgklQhherTjY=;
 b=vVR8FVTF5WQ+Lm2FLP8Jq/D4ucfhTZ9lK/s7R6Bgro++F5bKRXu6M9e1khQSmXjGsK
 ljdTMH/fUvUMMjicfzRlER4ZO/tDDz1hEEqIyUYEftWSjfCqJKMbcn84wpyIqa/nKzw5
 ctNcLqBXxSofhk8MhKfRLL9Dysj6JYUvO8FzOI5eRKC9zM3rnoxSL4ADqFJuf5ZoJfBZ
 4LBrofTly1fT8J0lIqmKh8D3/3dbXbdsYwAqZFEolzhy1cq3thZylTgP2OWMSlIHhT2t
 tMVNk0rOFORP2v3AE0Scp1LK7ZiUyWpcFXxHzaPfIvqomPyUc7YqMYZ+MvcFswIfz9yG
 funA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796855284; x=1797460084;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xTURENN6bBo7BqCByyE2lrASvmBmZESZgklQhherTjY=;
 b=jdm0eidt6jNhXwUh4+bHIliwQJLPlneEkNSbzc4jBTMlXrPPo///eyj0cYdbW0Q7n8
 jML1yOfm8p6D2JDhqKddy7qBDb3VB4uJTx/INZ8ST/U/66CpfI3vCrBz9kl274q1oWCm
 59WvEY0yibfmTM1wRwHUv/17iyR20CsDseCv0qQ4VNrLEEOYnivPocsAS1W99SzWVHFh
 pdggtOX/ZjbaCWf2l9jaO70bC1N/GSzINKNfFoqyDjKOXCjEzm49yFRa5Aw2abR8T0Fr
 AylSuvmQu+39Ozdl1cCR6gtfzGEFJcPuDPKTcqcxrfn1ExwvuV7zhJSD+H/ic3WRXokb
 6Itw==
X-Forwarded-Encrypted: i=1;
 AL+hErFvXDxq55BFmJO8LKmcqVkSbktco/NA22olO/LgEv9rSLQpKa3mqdUwanelkklfK1sI3iAd3qlw@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8J8nBjUcs7gGIuOl201C7m9UNYTUrZhdUTleWA60vUTO39rfA1
 e2RIzsxe0QMLdizd2xdCh6aJm0cI0BvipDPFE7hcjias1ydgt+kMLvOV2O7a0syWX9tEV8QGWqt
 WTLqzOY9SWwEr9YoHdDTh+2ewMdpS+OQ=
X-Gm-Gg: AZFdTZfT6/jLwHeP+HR/myiyssr7hWNU/GkcypsNb3Zu7r5tit6uigsBPw4qibzYIPD
 NtgSSj89gcPWWNra5LDZKQH3jIh1DPq87SITJCmAn0C8FG0Wcd6WkvhaU5KpOG+aQTjXbNrNHQM
 aY2ZrCT5h5Rrc2GGc89py11FwG2l8N8mQsPsyNYkJ4T4z8TsKFCSJCS1ZYZpfGkAtX5fxKeBIuW
 bcqmnTtviFu1qi1F8cU4WzwqNiyz8OsMMKjF0/nnG5Ia1KNLFZwEdFd+rx84CpBrPgoQztOG2eK
 Vd5++ZTmOJk7t52RUEvZn4tAvQPA7Ck6tJuervuPTyAA/JMAOZB30r7YjVHopbN1K+g20itvWuA
 JU0i9DsTGltBuPGxhivdPhHzIXLB7vDqo9ZY2V6HkDj1uzp077dlaMC5FDZltAjn2E2BsrhW8U2
 mD1LLtibVTOb/DwX5LuH539LeKx62JS2pyneXGhm5xVzYbb6vrIejIbUYy9bU=
X-Received: by 2002:a05:6820:858a:20b0:71a:ee8a:5d26 with SMTP id
 006d021491bc7-71c2a7cee3fmr3692906eaf.0.1796855284462; Wed, 09 Dec 2026
 14:28:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-amdgpu-devcoredump-fixes-v1-0-59f622a29769@gmail.com>
 <ea8cdb14-21f7-4379-9ca1-620e4b946b18@damsy.net>
In-Reply-To: <ea8cdb14-21f7-4379-9ca1-620e4b946b18@damsy.net>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Wed, 9 Dec 2026 17:27:52 -0500
X-Gm-Features: Aa3M54qbdW_p3JMc3daJZ4_890W_QtrXtxL6DXgsbL7H-jJtPV6CYpfVA7kReIQ
Message-ID: <CADnq5_NKY7jqVKQCPJgFbko-pguV0yfPqHWH9JJ10Ss9EZHaPA@mail.gmail.com>
Subject: Re: [PATCH 0/3] drm/amdgpu: devcoredump and reset fixes
To: Pierre-Eric Pelloux-Prayer <pierre-eric@damsy.net>
Cc: Matt Turner <mattst88@gmail.com>, Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
 Le Ma <le.ma@amd.com>, 
 Lijo Lazar <lijo.lazar@amd.com>, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Gregoire Pean <gpean@netflix.com>, Jatin Kataria <jkataria@netflix.com>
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

Thanks!  I've applied patch 2, but please double check the sashiko
comments on patches 1 and 3.

Alex

On Wed, Dec 9, 2026 at 6:32=E2=80=AFAM Pierre-Eric Pelloux-Prayer
<pierre-eric@damsy.net> wrote:
>
> Hi,
>
> Le 02/12/2026 =C3=A0 23:34, Matt Turner a =C3=A9crit :
> > Three small fixes found while working on the amdgpu devcoredump.
> >
> > Patch 1 fixes reading the IB contents into the devcoredump: a NULL
> > dereference for PRT mappings and purged BOs, a wrong offset for
> > mappings that don't start at the beginning of their BO, no bounds
> > check of the IB against its mapping, and clobbering abo->kmap.
> >
> > Patch 2 clears the JPEG and VCN1 IP dump pointers after freeing them,
> > as the other VCN versions already do.
> >
> > Patch 3 skips the MES legacy queue unmap during a GPU reset, as the
> > KIQ path already does, so a hung MES doesn't add about 2.1 seconds per
> > queue to recovery.
>
> The series is 'Acked-by: Pierre-Eric Pelloux-Prayer
> <pierre-eric.pelloux-prayer@amd.com'.
>
> Thanks!
>
> Pierre-Eric
>
>
> >
> > Signed-off-by: Matt Turner <mattst88@gmail.com>
> > ---
> > Matt Turner (3):
> >        drm/amdgpu: fix IB content read in the devcoredump
> >        drm/amdgpu: clear stale JPEG and VCN1 IP dump pointers
> >        drm/amdgpu: don't unmap legacy queues through MES during reset
> >
> >   drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 67 +++++++++++++++=
+--------
> >   drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c          |  8 +++
> >   drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c         |  1 +
> >   drivers/gpu/drm/amd/amdgpu/vcn_v1_0.c            |  1 +
> >   4 files changed, 56 insertions(+), 21 deletions(-)
> > ---
> > base-commit: a69db917063c539fa09325ea22f3ff7b0626b478
> > change-id: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2
> >
> > Best regards,
> > --
> > Matt Turner <mattst88@gmail.com>
>
