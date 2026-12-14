Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7463E606A33E
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 17:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K10NcMfi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F1CC410F8EC;
	Mon, 14 Dec 2026 17:31:12 +0000 (UTC)
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com
 [209.85.208.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37C5010F8EF
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 17:31:06 +0000 (UTC)
Received: by mail-lj1-f173.google.com with SMTP id
 38308e7fff4ca-3b22635df33so36113741fa.1
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 09:31:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797269464; cv=none;
 d=google.com; s=arc-20260327;
 b=CXp7+7eoCO8o9IPxaHpU/q3LOuHzCPB0eZKV1vIDIMro3+FT1s2sDzvCoZVC+itO/r
 oVaaoA6v+BfLg5mAnxU8OxD+9hq/iyNbXcK+6p5jQdL8dRagbWS/B1xNEt+ljLYiUZSK
 nHd/aP5emYKg6BRoZZ7Njb7qTdS3oP8NdzibPi8r5gM2VILCvsgER5IlS/Tn9Vg47u1A
 VHu0E+152a47kQIX/NE1RuZIsLzZpOc0XfreoAS99/NYQP5MAd3Eg+6hGs/gre4AVGaU
 rQXpQME1IiTA4kn21gIg9fndW/qZ2rmYvcJ8tIKTmyEqeJafdJ4Yg5RRzNSlTkfAhDr9
 CFxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=t53CrOVMqckw8R/N75/GdEq43vI8XmCxbHSnTYTH6/4=;
 fh=sne6str9PeZpC29AkRJtdTlcpgEBtgWJ5x1H5msVLSs=;
 b=K+H64mmmV5O+LMkIycuMCJMhNzL8u9sXB8uyOOyk+1RwWVTpLxTmoNMbCxKzyMtgLW
 IOovYNTPk3UgTmCJcemrZMSzXEDIL24G3yOJ2l9/CcXvO/b94WBO+yCYjhTMD4fHnL/2
 gv2DfC/is767sJ91pNmX5vfi+inRB4t8hmVWJk9cGLqNyxlzcJ//XQtgHGYhw/nqSdAB
 exeI6K6Udr1iNkXEtTWXoWznJNT8McrQS15vFaOwEV3cVFmhB5zVxBakBQ77YrKgIOYi
 UuSfJjHa+MscHuBKeC5UYYjLXyZkR3iVI0HAxaSgNygro4maBCwDyve9hjPeosUlCb9g
 L5sg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797269464; x=1797874264; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=t53CrOVMqckw8R/N75/GdEq43vI8XmCxbHSnTYTH6/4=;
 b=K10NcMfiVjASFB+2K2CXCH7JhwZCrq7fO/SUxY2Ewp3ZR7h9ZSXVazAGYDULrR7egx
 3rQpFfmpJ3LWhWDBhyKzgncNGEAPJ5jTNwT1NsbLGuplmLqRMVT1Ahdo9NmXHCigu45b
 vyh4oicDrL+eL1b3jp4pJ8uHixV2d9KH7docmj658gOl3JVDGHFTW+bYrQgziLnOTRtm
 Xp15WT3WVXQVM7g0POFBsJmJE3OKOgZpG44pnkgkt1YHRU/8YeLqPdN1FSh7clFfKyA9
 X0XLLaptky1Ln86unnXoQyZP9+uJ37qE/R8PRrsTcl1tYZegDhE3TVTG2vSP1B9f2l3t
 V/rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797269464; x=1797874264;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=t53CrOVMqckw8R/N75/GdEq43vI8XmCxbHSnTYTH6/4=;
 b=b1txsbx8vActi1+JDXkb6yEd54O4sU5eqZTyTjEGhMkmSHQ0cDyaLPuYLUVZ3oJbRN
 b3+gAiiWqTn6sYa3V6GT+IePzFJab+//zxZkI7OtXPKpx7QATK/VB2476mpkPoZTaERn
 fIas+JRnz4cNmKE6UwH7Gc6+GM74EeYOtA2URSnuwwzqfZ0G/xW8HVOY9J7ZcMm/EsR1
 7eOUnUQ2AeY+3eBoX+eInYO3+REx3tRynFMRzasO5XME4qhaAxXAsT4c8/qzCAayNNmU
 m0j81giNbJrobce1BDgyxwry8TOi+dR7iZz9pWpcSoBXZ+ptZAQTjvq4GKFGcnw3iWPw
 e8vw==
X-Gm-Message-State: AB4q+uG07X41MVgAQ06domapJ4NJSPC/pJM8N4e7h/HbfbeG/cG/BO0e
 z94UsBGyrIlXo2ErqfO8Ccrm4o5VKbR6JnkJycg7I3ogcC1nB0aOw3lD92bIuaUIqfg3fsJtCC6
 nbyUB18IoFpwGOMhMfXZIVnLIn02j65U=
X-Gm-Gg: AZFdTZcFY4ky+lmiKz0IEwSbnoYHh3RTI3U73aMfPnBJsR76dpqs76KtowbsBNZI59Y
 E042wOeDU98aYqTNMn3uqV7T6H0mgzJxhkaEUgpnaVx6Z6lmTRYqSdegKEv9J9/uh5mnLCiJJcP
 IUgo8bTn1fHvhLPEcT8SXcRapyMzQoD6lfEzYReRuz53ZdsW0cC8RwT9F8Atj4fgEz57onEZaHm
 gkfE1h+FcVgQiJaUwNA7sTU40+G7iLCY8vir10Syc634yYqF8LivrwzaesA9u+ccn0l96s1yrQ6
 0rc/0LTioxO9ASqm8pDMDCOYXbk9+qqgarc21xNyp9VVV3VLGjIdaPAM+rsnNlLD+1ARsnEShNX
 oBqro9TRIK0NTTtzTMMBw/ozUW93sZtYhiVfkSX2Aa/bxR7ud6/cc/hICFW/xmHrIXZfTO0yA/M
 MK3Sg+Dp3J0pfvB5idC4e4dK4/XR2tA8vbFNIgb7kzUkKuXMW+8bvH8kNTh+EQ+FpJssFt9NXdB
 DKSHIRaA/M/
X-Received: by 2002:a05:6512:2209:b0:5c3:7b2a:f83d with SMTP id
 2adb3069b0e04-5c5160e5301mr1798287e87.47.1797269464325; Mon, 14 Dec 2026
 09:31:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
 <20261214-amdgpu-devcoredump-fixes-v4-2-e9f6e2f55a06@gmail.com>
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v4-2-e9f6e2f55a06@gmail.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 12:30:52 -0500
X-Gm-Features: Aa3M54o0ONwE41sLzf5qiCgGaqCZ4Xkref9zB3-aH_quSRdHGUI8y2-pWnOLDhA
Message-ID: <CAEdQ38HkW4TEnfGnKxacFG8jRXYp=HwwEg2wauZNShrcWrNavA@mail.gmail.com>
Subject: Re: [PATCH v4 2/3] drm/amdgpu: don't read VRAM for the devcoredump
 during a reset
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
 Le Ma <le.ma@amd.com>, 
 Lijo Lazar <lijo.lazar@amd.com>, Hawking Zhang <Hawking.Zhang@amd.com>, 
 Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 12:05=E2=80=AFPM Matt Turner <mattst88@gmail.com> w=
rote:
>
> amdgpu_coredump() queues the coredump worker right before
> amdgpu_device_gpu_recover() takes the reset domain lock, so the worker
> reads the IBs from VRAM while the GPU is being reset. Through the CPU
> visible aperture that reads the BAR, and writes the HDP invalidate
> register, in the middle of the reset, and through MM_INDEX/MM_DATA it
> programs registers of a GPU that is being reset. Both trip the lockdep
> assertion in amdgpu_device_skip_hw_access(), and a reset that loses
> VRAM leaves nothing worth dumping anyway.
>
> Wait for the reset to finish before reading. This has to happen before
> the reservations of the VM and the IB BOs are taken, since the reset
> can need those, so take and drop the reset domain lock first, and then
> only trylock it around the VRAM read, skipping the read if another
> reset has started since. Skip it as well if a reset lost VRAM since the
> hang, which the VRAM lost counter recorded in amdgpu_coredump() tells.
>
> Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")

Signed-off-by: Matt Turner <mattst88@gmail.com>
