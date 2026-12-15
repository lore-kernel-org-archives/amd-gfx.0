Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE94606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 18:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMLwFv4u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71510112187;
	Tue, 15 Dec 2026 18:07:41 +0000 (UTC)
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com
 [209.85.167.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A2495112185
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 18:07:34 +0000 (UTC)
Received: by mail-lf1-f49.google.com with SMTP id
 2adb3069b0e04-5be3ed646a5so869359e87.1
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 10:07:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797358053; cv=none;
 d=google.com; s=arc-20260327;
 b=EOK0xAcn6lwlffxEnzaMoRxiqSo9a//tk3PmXzV++FQIJQEzE/2+cu26tNOmh3xL/U
 rD1zfdqQmNT+nxjxM2Yv5T7FJzlmHxa2nfLq+q9DwfXl0tdrjuszfP1oiLCBXFx1M4vJ
 r3+kRGN4258wa15ICgwxVUhzAQEVDTgnCjAmZRXu+5krjz7nVqsdlp0hymDmKXu2YF5C
 PCT5nMEB4cxeRnjA+Z9GQYHm3wain4j+AzwuWvNIaQA3/ABlyskT2wWW06+fVFH2h93Q
 mGoLM8lBDDVYd+fHtJZS3KQfguvoYGSZTcJjHgvrhdVqwbms+WdsOfoKns73KqwW2UOA
 Dd6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=kwVfEDuGPumYUJ8oj7sQmuTRoIodnHcZJemneo+6nh0=;
 fh=gZqxUPzIK2I2Zrluur80xLpR0lCfxrrKLUeNxNbFlhk=;
 b=l2L0GElKVBf+nhjBqnrWEFOuFUr6cEYs4XSYJbwC5/yw09nNLN5GeIWttMnKNW4qAC
 vXBnMv0m+zl+qjc4LfVJyt2H2M3Miak5YVkMXboy/nQgvkzyFZ+XUj7x3OKGbqUHN0qx
 NzENkR92KawZdrdiCwAsngGJWD4t4gij/2VAFNNlUxhK/1v+1YUn1zGfWPNEpaxHdicd
 svvZHGSvPhAINZd6Hg71BGg/KWFPEue8bjnRVzpC+3J74iV25/OYm4n+gkcQsFN2ON+F
 M2iNMluokXAXy8z6JX59+EMxLbXqdbAHdCQW2pf02xurzfdXPfrE/MHDr04JUjX+rM/x
 XI6w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797358053; x=1797962853; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=kwVfEDuGPumYUJ8oj7sQmuTRoIodnHcZJemneo+6nh0=;
 b=yMLwFv4uWXzrpaEO/uj3wgAJcizq2iHrL6Gk+1cWiXg810ahjLtWSFS8e0F3ghrRWz
 41lBTsY9CbMgOFChbWbtGtj33qGoXiKk3lK6aqLcmsUoFgacEBwXsYPpiph7GVVSggHG
 PPGNTj3jYKiBlyL5lgqvBpVMrSS8kPGup3laUI7+tUx/sWCUoK/ZGfvX+3TOA6eNZbjw
 xUMXOiR+Iqh+cX1TdrD+IxJ+1qJzf+q00zKUmD5rXzPkdLwCt/VQ2ld6cbHFKr7oFuKL
 //7H74M4NH/x7C3e3mqQKhgzQWnpX69stkQ42ieEGxaBwKY/akvp0GsfEhRa4RxHckFD
 kl0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797358053; x=1797962853;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kwVfEDuGPumYUJ8oj7sQmuTRoIodnHcZJemneo+6nh0=;
 b=EioLe6lffelmqcUZ0mNqqpmNojYqLB8okgYbZThDKVfoLwCo99veeBuMDLCQ8ECgHj
 g7ZhOGYnTw1b9VBk6ETHiUQ4pSzSo/D5ZDW3R1kT31Tev/I0d0v5E43I9ARgKPtvHXQ2
 RhyxL7NqPW5NMtFc/6K/KSH8AC5scK7g9/fcimFJrTQ1kxwVH7gImkdA+/4ZaP+PuceS
 5Yjjx82R5voMeXlgRgbGIabWWw0PfTtAnEl4emBQR7NfZ8eewE27n96cvueYOe+Djxky
 eZYRysmGIvC2hUv4dhSmSs+sG1dyqaDDTsgH1BmrrVgk/jPyQ00ai7UeUMzHtbQw3YpW
 1hSw==
X-Forwarded-Encrypted: i=1;
 AL+hErFrG+C7Lfr5Bri/hzlyJ6e/cfqz/gR1Vv8yF+H7zjboL66FQ6knVfpHN5mFrN5rKz1ANNsJhFL8@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHtyu8Oubc5RtOiPT32nEcCRzaDDJuP9xh3F1tPci6rYSHqEFyD
 Sg7nl+uTYR8RjD1Dp1KGtu34pO4wfo+d5hVZ+xmkpbmkfED0K+CqLIeJkcA0mkhk92j2I6Wp2h6
 VXAS6ToD/oVl8HuiKHxa7mj48B1Z9S/A=
X-Gm-Gg: AZFdTZdp5Arin3H3AequWg31mAq7L3pWcaiJKiGzUEPoPHU+ohjwWF3VqsNBtzbMjAz
 Y8zANpHZZhNGlQD0Ui8pFwbP8X1z4NyBzuDrh5jmuW5Tivy2V7T2+RRrkIpCsdkeB0nRv0t3TTR
 rHI3qzrZA93f0G1AVr/qxggLg1K+7VoVWKKoE6NlAiTbV1ZTG6CVIXCZnD/CKukTbcIFACcO7v8
 5iu12NsOivZKKxM16B5cnppQqDpgvfQQx70oG3ZLbW2HxYdKE02MPGU0KxFAsJiKcC9qOnIdwHX
 F1OW5wxC7vlhniWdxT5v0gWAFCaeBEZKVtwCv60YgY2iDlOpZggvVEsuWRqKXoI2FwPpP0SCa+r
 DKn1vCS28drKVvL2t59yyUDYRENbdwhatLSp2SqMk4+GM7gWM+PSro3e/RbsKNjIWExcuCvg4nf
 nmdCR+WZXxli+tKVzadFKUjqnbanCdOSGQIlmzpzmF/048pLGcMlRwSiBOBd1bk1a2oS77LJrTv
 BS9mQM4NS94Jqaa+hDHWHaNrmkfXIxwaQ==
X-Received: by 2002:a05:6512:32c9:b0:5c3:9af1:3558 with SMTP id
 2adb3069b0e04-5c51894d2f0mr2854450e87.22.1797358052215; Tue, 15 Dec 2026
 10:07:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
 <20261214-amdgpu-devcoredump-fixes-v4-2-e9f6e2f55a06@gmail.com>
 <c29076b6-0375-4c03-a361-45d4d4078956@amd.com>
 <CAEdQ38FZ_67DXCL5PwchAru3_OgJtxZQO9UPuA4giY2z5T4iWw@mail.gmail.com>
 <a38323a3-dfcd-4e12-b482-a777bc325cd2@amd.com>
In-Reply-To: <a38323a3-dfcd-4e12-b482-a777bc325cd2@amd.com>
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 13:07:19 -0500
X-Gm-Features: Aa3M54pM21iG73ulFBwpuBeyuoYai_OkbXwtkiAgcUkkPTb-mnXDHztR22ytRu0
Message-ID: <CAEdQ38FwrHdLCi27JVqgi=owg0uu6Ldg2bY613xyaCTRf_sHjA@mail.gmail.com>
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

On Tue, Dec 15, 2026 at 4:54=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
> We can't wait for a worker which holds resource locks with the device
> lock held even when you convert the down_read() into a trylock.
>
> That is just fundamental broken as far as I can see.
>
> Is amdgpu_pci_remove() already called with the device lock held?

Yes. device_release_driver_internal() takes it before calling
->remove().

And the trylock didn't fix anything, because the worker still waited
for the root PD and IB BO reservations in drm_exec.
amdgpu_userq_vm_validate_and_restore_queue() holds the root PD while it
takes the reset domain lock, so a PCI reset holding that lock for write
and waiting for the device lock completes the cycle. That has been
possible since 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the
devcoredump").

v6 has a new patch that makes the worker trylock the root PD and each
IB's BO, along with the reset domain lock it already trylocked. If any
of them is busy, that IB's contents are left out of the dump. The
worker then never waits for a reservation or the reset domain lock, so
amdgpu_pci_remove() can flush it safely.

Cancelling the worker instead of flushing it wouldn't help, since
cancel_work_sync() also waits for a worker that is already running.

Matt
