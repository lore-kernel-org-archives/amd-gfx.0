Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3977606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 23:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1UinrKc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4008C10F0F9;
	Thu, 17 Dec 2026 23:03:09 +0000 (UTC)
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com
 [209.85.161.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B80DF11348A
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 23:03:03 +0000 (UTC)
Received: by mail-oo1-f43.google.com with SMTP id
 006d021491bc7-6dd8e918218so33892eaf.1
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 15:03:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548583; cv=none;
 d=google.com; s=arc-20260327;
 b=gxAgdAOAFG9ycEfvDG/pm/l67DjyRvWCeTTc4uwzp1g+wUVkPvScP2dzmBSgGG4s6/
 JW+sCNJLGgp2K3bSA9H7TPimUFKd8nUULaB4aIjrz6aG8aL0DQ5QRFEPOz1BrUlxzosX
 1qNDqEya/o5ASs9nPPGsLaBgMDfJ4mQBSK6WOLN5c1REWarp7zeWlkVCng8yMTjzsvpl
 r5IqkuJAN99ov/N/DTcwzAYOqaYiqbWFfOgfzcpGTT7uQVjqOHR+VVLqKkYrJRtic2LX
 4XJYmb/y5dsTz7H4eVyNBxn1SlHmkQ6+IyHEoCeRLMM9VzmK3vOZLI1MOz3Nr7UyoXhX
 Bi5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=gaC+mF9dKHp91DQtyPhKNS+qFpvbcQjkuRNuFi+g/8Y=;
 fh=plgmoM0sqEZx0CtqHN57iaUh6a1JPi6Iqvzhw6iylD4=;
 b=Ij1F5J8RK9dyB83jr3/OFNPu5o8qq7uh/kDpwAxVlE1ncR0afbTkUqicV/5MOjPlUR
 sBq0Z4jfzqjAXMWYVM5akqlgLd1l81Gx6VztV7SiEyiORVYB2I58nJWY72X86Qt5rb6G
 sFnmRdNIbpgLkKZAYw/bI4cGKde0E+GgJAn6LqP4bgiM9cA/Vq/cuqubWAgSD9oI/EmU
 171M84ULwrhjx42+iNTS5HrRDHzVwD596QC+oT0KdKCI2fIaefD6F78vTUOQid1InCny
 Fl2Jb8KJBE0NAsaAuKzS+bBDVVTgYPNYsljlIWrjf0mAGNd9FXwvk+rzmTIaEMZj3tbJ
 LkMQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797548583; x=1798153383; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=gaC+mF9dKHp91DQtyPhKNS+qFpvbcQjkuRNuFi+g/8Y=;
 b=Z1UinrKcMwMlMHTrVt/4JtOS0egRvrkXe3NEkfPuDmeATFLxt3c1aTjexaqP2jt5RS
 E9kCd+xio3I8RS2oQ4IiqTsAcIv8JH6DDxrrwpEDFabCnByPOzQ0thakuRz7BP+HLm1A
 tVcKS68GQW5AI8HQAEmqiVJUlBPlhrmEfAJ9RUsJCDxRvFcC5BOqFVbo49LO/bk8aEEA
 15Y+O9AFjisLdIAXz46+wElRhUgxrKImn6HdCrn13YI/2CDlVY1FfJI5vVLzDtcAECFT
 oJHeJbl5nLctbvLodYxHt5JQvSEvVi9dK/WpOIarmtLS3yzca8vzTs9dUKJcYeLfU5mB
 xiWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797548583; x=1798153383;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gaC+mF9dKHp91DQtyPhKNS+qFpvbcQjkuRNuFi+g/8Y=;
 b=KGQoDcBPFLyWczuWqrpHS99nPknSLT81f7wgt0lyfSVfzCbT5pDzIJOeDwd940I3bg
 Kqg4nn9U4QxYEnyEXJrtHkE9vBYVY0x//FL0VSy+fOMDaUHwhWRy+OtJPjlylkoSF76D
 Fd7WRTNBtJFjjlkhssogmuc0RxZYx4jXg/3voHVC/cs51PxK8cCYz7nbtJtNx3t9wks5
 cMxZoShdIi8mgSdOm7Z7Wwsikfp/uOLF4doqQsCDYf5UKB38y0CfhONLJqzbWpxwNlaq
 FdbEh6uiZBKof8DCG8qquG4FMEboZDpUJl/KhsDjoFCMOE6PLlGpK7JIyboKMReK6Ym6
 z18Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHRKBUszc0g5or67iE0MON4S0isNjutvTOc8/DgWqT4UFVj8nMWmQiytPVmjgFS4EpLUS+VOVqV@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGKyLhhnLJRny+NRq0BIpQA2J5HPcStgjAqJI6GHDpSa/KIMos2
 qgZiU9jA+dsb68KdUSyq8/LqOyol+DOxJuKDeZ5HpXDop4U2xmLRJFiYHITbPvLPLoW5+gv0CK2
 uK/mSNVO8fD6Jr2sB7PP9Xw9O70+F0z4=
X-Gm-Gg: AZFdTZfuSkeikJhTyHfVxqHwVcx+Rar6AXwTPOmoaR87NLcR7IF1TG6muNFKltsNESi
 pkrGHl6eMbPqxG9x55lCjtM4jH3CLE1DbLsr94uPRHyDmn/uA2sZsuhVyy8QTArfyylN3vq4zBi
 FAvDWmctS+cGwj6/cEvXzsFnTh81MlHvg0F5gSTwzpmICe25qHvEhwpfkwHTQf7i9d1HOGGqZP7
 Ff82tmo4FWzXCwTbWL6NBN6E5xhH4jXPzorMvjE7Zh2H0yA/NU7mGja1LxloPybz/UdcaVNy0gM
 Mzc9LljaW6xkbVN4feL7Psa3e9nqAkm5HrVCmYIkthBUwHGnSx86ANZ2blkOt8B5Os5KC3evLr1
 XCnILSlSPz+KOq5eEp4L8GX8k0BZoTBl79kFWQ5ybnaXq1p4PD051ZW17EwGuUrFpaM7Oh64C15
 UaRlvl37DqLsQ3NmgdxSnx0I1Jzpgr2bMevT2po/km2QExcPMScMqDunifOHOkYqlRkWoJIqEa5
 Dopfn94
X-Received: by 2002:a05:6820:13b:b0:722:898e:44a9 with SMTP id
 006d021491bc7-725d4f94fcbmr2945090eaf.2.1797548582729; Thu, 17 Dec 2026
 15:03:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-gfx-frame-cntl-v2-1-5543883833dd@protonmail.com>
 <9LNAK-iwkjuZsdDqk3oTMs6KPG2G3Bx_-skoOrK4bUCk54m115VThZEqy25WHpyk9Y8c-4g4KiOLHpj1A_c1qJl4qsryJfbz2bBr-EYmjyw=@protonmail.com>
In-Reply-To: <9LNAK-iwkjuZsdDqk3oTMs6KPG2G3Bx_-skoOrK4bUCk54m115VThZEqy25WHpyk9Y8c-4g4KiOLHpj1A_c1qJl4qsryJfbz2bBr-EYmjyw=@protonmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 17 Dec 2026 18:02:51 -0500
X-Gm-Features: Aa3M54om6h-ieCLt7HXFTc2oi9onzEbmpc3DYzTNUFa7qhP7pe-QVuzwSYcM08w
Message-ID: <CADnq5_Oy4yGYwRwz2hK3Mw9Qebyzyi_RmbAa8cTPQvY8f=DGww@mail.gmail.com>
Subject: Re: [PATCH v2] drm/amdgpu: count FRAME_CONTROL in the gfx ring frame
 and IB sizes
To: =?UTF-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Huang Rui <ray.huang@amd.com>, Luben Tuikov <ltuikov89@gmail.com>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
 amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed and applied.  Sorry for the delay, I'm way behind on patch
review these days due to the increased volume.

Thanks,

Alex

On Thu, Dec 17, 2026 at 12:11=E2=80=AFAM Eren =C3=96zen <erenozen@protonmai=
l.com> wrote:
>
> Hi Alex, Christian,
>
> Gentle ping on this one. It still applies cleanly to
> amd-staging-drm-next (e7b61e848adb).
>
> Alex, v2 leaves gfx13 to your "drm/amdgpu/gfx13: remove frame cntl",
> which hasn't landed yet, so gfx13 still writes FRAME_CONTROL without
> counting it.
>
> Thanks,
> Eren
>
