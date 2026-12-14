Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32A15606A33F
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 21:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pL0Es8ni
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA70A10E536;
	Mon, 14 Dec 2026 21:09:48 +0000 (UTC)
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com
 [209.85.208.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA3A710E536
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 21:09:42 +0000 (UTC)
Received: by mail-lj1-f170.google.com with SMTP id
 38308e7fff4ca-3b471f641e1so888091fa.1
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 13:09:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797282580; cv=none;
 d=google.com; s=arc-20260327;
 b=Fug4KM/Sv1ySh8mOmD1dKiVA9ajJQ+HugLUISvrq50wxK5AMKB1nnhUPe1U7/Rm7Rn
 fDTyOomwWHth0zIom0JWmV7mLveG5sBfYACk/nq4mmsxKw/7y+IB3nS04O9M5gKrgqGP
 XNt8PrTflbntNyxi6miX1w5kEcG2XvyrFOEPr2zZqgWOkfrTjs1zgkFJ//EaJhLHOQyZ
 UnBvge8hrN1KBHuTeu6TgC9ncSSeSTsv+dXqet0Y5PvOAYG5vB84djoAHZVubBYNgr+9
 /k+xCKEsZ1R/GkSME9dWABvE6+POM/YQzV5sv+zD2xvB423ziVKR8HDIrahFesouMyP3
 ihhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=jjByXjq0YKRl5Unsx7dyu6vhasHZxxtVOqg9+QzAx50=;
 fh=P3upOIkX3Hdkz23eZ6qBSb7IQzhxXBdgvJvOU4cdoRQ=;
 b=hqar1NvozP0uX1cYC5ZWtnvJ+oyXTPM7XZRYzOyjg3OezNTZ2KWfljJkR/jacMUz6B
 ec+mAf8kcA3xJKE9X4Tm2vogB3MhCu6AnEJZna47qlCMuFHyVfhya0bIQNvDPh70XMrC
 WIPOQg0zFRB/AvdXHdO9rDKwxtpmErUMhuinB3H5yywNiLdKFnJGordtNHWHmRMlNrJa
 8rhzs01vz7blBMNEi28y+9smJrVPlFjgaVfzmP3oeZemmAi4n0BAqO6p12YGmQYmBoQ3
 Ogq866B5bcb1x0IQ/7FPaFeWFYArG7g/LrsaKcxGwzQPZwd0GcoKRxobeu8SKOfLd6UX
 Hx9w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797282580; x=1797887380; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jjByXjq0YKRl5Unsx7dyu6vhasHZxxtVOqg9+QzAx50=;
 b=pL0Es8niHtpu8VFCZEY0k9rXbeiUgDebV/E8id9SKCVC84LDqeqoUX5BaYAOfcr3yd
 3yfXXsPmu6bUL1gQLwq7tti38KdYcbfQWa9XAaUDPQC8F4G31mO9mv9NElBOs4+mXZlT
 YSoYUzWpQc6Bk+z/5Brpul3fbpYtnCKIwKJT+apSjo9c6UP9vOnfEi8irCINuKgnjCeV
 yaN2Xp4LL0rfxU6v96zCBlIti0VC+6rTiWBZ2vrc/Ng15uUtAmhO7tg0lW9nrN5Q7ul6
 Ilfruid+eWvIBXUuJZYf0TTRN03UosTo65cjuGx0HDXG41VcESjInqfhhIiTaLjjZIAI
 rLVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797282580; x=1797887380;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jjByXjq0YKRl5Unsx7dyu6vhasHZxxtVOqg9+QzAx50=;
 b=Qr1GzX5JI/AYGyy7bRf2evgf8lwA36qK8xWOK0mZksjgVb6epPglrzMe6r0jtHV33u
 ycr1qissqWUlStqFxwLh7Gc5VeE7VnPUbmnSV4xKshjzo8LoUN4WPGeg7D3JTj/4E3DA
 +fKzbfDJTInx2Y8OuVRkKeyYhXmEtrmP6dwW1cd2gCCMllVQiRZIQRoawMSv8nAwsoqk
 zZEVY5a3dc97a/FeW9b1A++A/5ZYZWDfKmY6/h/zE4kv+VJuRf1h4KXWR8u2MZLuBaYu
 1jhrhrczxGNHYIbNRrSvCZG/e8iB+lc66SNMT0T8OJvjLFkqQwM/3dGgINK+YBY+yqBi
 tHhA==
X-Forwarded-Encrypted: i=1;
 AL+hErEX2+L3Jk2dPxyx6cXgtoqd2rYLEzwmRYrzFeRP/D12og1Ohy7p0WSPGfaeiC5w+1fcBMNiAwD5@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGoiDKGV91ue/4svQugod9Cb1VbMUjwdSntPaDc8IPpVdLJQh9f
 H/BLSdef5G70FDtLh6H0XLhDXmwmw48XBryRQEQOeqfaYMH4WR+crm9beF4uenbkM/f+ocQDXMc
 WjfJbiNtyL4DVS6VH4b6TRaMvdrasBA4=
X-Gm-Gg: AZFdTZfgGsDH4CwYw9ehJN0VxErmJcGRh4Dmn2G8n/vlWrCIU9QwKQhkC8nJ3zqnkjL
 WBlsBgEzrGrDSqSeEUqGtPMSo02v4kjF222TrMvVtGqRHSUUf7WmnTZ9Gs/jW9PvlouCTMORXmI
 MvKK6IuxTBJ4simCZNl6YIPO5u3ft5kZsYcvaTlgp2wnhsSSwzNCtEx5J3IjI7/El9GdMmigl87
 X5Q0nOSBGNmTMpspI8KnlSekGQhHTDgaw1QjntrgTPavxThsTLruZLRGnSVb4/Hju0lIJ0spZyO
 vhVJbUPcOizoEJ+rFP7cTuM297MaRqxTBzKGBb8FAhVN0XsrdbFoTA4+2s8e89pLUaQUPgBMXkO
 U9XBStBYTy5Wdz6H1gCQy0qkEc+uYqJXqB9KPm0yFGpGXAxkwDivdT6BmtEaEvMbD/QLlj6cYGl
 qMITJJvqobekH5CvEIousivzv2oifOmRvSSRSBOVQ2Ep8N/djyy06r4/1DGecbAFOrl6Nqg2P3c
 e/3mO6eSQxQenX8JmrwHmSGHZThImHr5w==
X-Received: by 2002:a05:651c:3127:b0:3ab:2d74:720 with SMTP id
 38308e7fff4ca-3b4c294ded5mr18149251fa.19.1797282580236; Mon, 14 Dec 2026
 13:09:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
 <20261214-amdgpu-devcoredump-fixes-v4-2-e9f6e2f55a06@gmail.com>
 <c29076b6-0375-4c03-a361-45d4d4078956@amd.com>
In-Reply-To: <c29076b6-0375-4c03-a361-45d4d4078956@amd.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 16:09:27 -0500
X-Gm-Features: Aa3M54rfLKClbSlFRP5mXJ5Tv2oP5pg-qkBA8Rnn_nuo8mzPpYyyVm8gUoDJtqo
Message-ID: <CAEdQ38FZ_67DXCL5PwchAru3_OgJtxZQO9UPuA4giY2z5T4iWw@mail.gmail.com>
Subject: Re: [PATCH v4 2/3] drm/amdgpu: don't read VRAM for the devcoredump
 during a reset
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
 Le Ma <le.ma@amd.com>, 
 Lijo Lazar <lijo.lazar@amd.com>, Hawking Zhang <Hawking.Zhang@amd.com>, 
 Jack Xiao <Jack.Xiao@amd.com>, amd-gfx@lists.freedesktop.org, 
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

On Mon, Dec 14, 2026 at 1:48=E2=80=AFPM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
> First of all the worker must only be sheduled after the reset is
> completed, if that isn't done then that is clearly a bug.

Right, amdgpu_coredump() queues it from the timeout handler before any
recovery has been tried. In v5 a separate patch fixes that:
amdgpu_coredump() only captures the state, and the worker is queued at
the end of amdgpu_job_timedout(), or at the end of
amdgpu_device_gpu_recover() for dumps taken during the reset.

> Then it is correct that we should hold the read lock, but we shouldn't
> drop that until all VRAM reads are done.
>
> Otherwise it is possible that a new reset starts while we are still
> trying to dump VRAM.

v4 held it across the reads of each IB but dropped it in between. v5
takes it once and holds it until all the VRAM reads are done.

It still has to be taken after the VM and IB BOs are reserved, and as a
trylock. amdgpu_userq_vm_validate_and_restore_queue() reserves the root
PD and then takes reset_domain->sem for read in
amdgpu_userq_map_helper(). If the coredump worker took the semaphore
first and then waited for the same root PD while a reset was waiting
for the write lock, they'd deadlock.

A blocking down_read() can deadlock as well: amdgpu_pci_remove()
flushes the coredump worker with the device lock held, and a PCI reset
takes the device lock while holding the semaphore for write. If the
trylock fails, a new reset has started and the dump just has no IB
contents.

Matt
