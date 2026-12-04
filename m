Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F7C606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 21:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLMIHKrB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E5B710E5CC;
	Fri,  4 Dec 2026 21:42:49 +0000 (UTC)
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com
 [209.85.210.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9499210E89F
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 21:42:42 +0000 (UTC)
Received: by mail-ot1-f50.google.com with SMTP id
 46e09a7af769-86156081432so466957a34.0
 for <amd-gfx@lists.freedesktop.org>; Fri, 04 Dec 2026 13:42:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796420561; cv=none;
 d=google.com; s=arc-20260327;
 b=EfyN7swPFU4lJCs01KBkph7y5ErJTJucAmh5RmYcNui5MeevHTuzB7uOhF3DmPg5cn
 X+Qp4jud7y51CNDo7d3737q7LQZHMibC3yHVl0NLKsLYJMD3JszKgYzVSNCgb/AWp0aM
 ctq86RoIzgZOfbweitupbyELzTioaPu6DKFAQxVH/4PpVIFu3UglNbcGsmYeq35YYbtj
 zQptb24Lpv9IA+23L8QlKFX0eXaV+DsitPQHefWHrzqRotVq5DOjjw4ZWOaDfIw9d22i
 etNU9BU4bi6jgIYSmQkyNRoKNtAuZXnMILnQuCfnvmI5EUzHCpl7AmZLCHnk28+KbTcP
 nVXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=B4irVNczXeaXelcbfkbTxFHLeTaw01ec0suuEmZy9mM=;
 fh=POcIuvJpSg81ayGZd0ykdlzo7Q940VAptrHNRaCkIF0=;
 b=eSMhliL3unosmeNm1BrecV33UTHD2/84/fco7XnyEmds8Rr3AS8fIanO4Bogs8s8QC
 0rQQIEjI0LWuHDKkaLn22ei84YL6Z+KcLkDfBlR9ZAd6w2iCIHrnbjIUM6Shmw0gTD3q
 jhienQmyMHk27Mg3i+We3d+rIZpZCcRC+Cbc1olb/3fcVqN6TG//z78QUWnlLKlwdtOO
 5SCkr9+uM1Cov2VmLe8IayFlRjzjQePAtORdQnNKI3YDSkb3o8eqL/Kz1QLxZWFftOTU
 1mJATs/rRhiCo544kq/37dR84YYUufz4E4IbIGRQcWPwUr2KKzaQcpZk+UX+sBdFuNAS
 x0BQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796420561; x=1797025361; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=B4irVNczXeaXelcbfkbTxFHLeTaw01ec0suuEmZy9mM=;
 b=oLMIHKrBo04SNwpWFz+If1xG8YphKl/Hiiiuqhf4BSah9sHrzokARPRfjrl7NLuSXO
 nTRqJnpILmjsFXB/0dxldkDcuwkqus0NKHrYyF8VpJ1UPxOmqGQw6M4JPGz+I26l8Xg8
 xhW+avuLcwUNl+Wv5mXw+hef000sCI8+D8VpqHpBffQq3BIY3HmyDg78VeBEyHSOJxwW
 92f8Fw95ctxVnmkd9oJVIqpx2O9iFLrRW4+SlwUpFmTFDEfKZq6T75f9q4079kZ7LSh9
 jrgiEojcT0zH6PzWZd8cewGA9W5jLUqjXWDuQD/cW/T3XZiKcUZRLiTscdeB2QK5DOqY
 okww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796420561; x=1797025361;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=B4irVNczXeaXelcbfkbTxFHLeTaw01ec0suuEmZy9mM=;
 b=bSLMaRWECtjn/ATL5u/eX5sZkXq+uHModc/hI+uIZpJUgFvatXURE0vcabGEqZm63P
 ljBbsDlWtAckRzeUrPmlFHnLiNt1dIR4ncWcBqczKpcxnSzw+QZ6ged9QfeB3ZNiY7km
 9qHTKDicsJUZ0OQRfxf7La2XwK+tbIFkis16qNkZ9a0X/iU61jryFv8WfyZ3xkyV3HF6
 h6w3cQsc2wL43mKLWl2TjktU6jNeQRLehdGHa9d9bxFaakmZtBXXf6rd0/4Zzv7Oaxbf
 EDDzWcPfYG2kRn4SfApw+yAuH6YMhnMKE7tpqqPluXyQrEXHJg69V+TzUQ3xc18myrdi
 y+bw==
X-Forwarded-Encrypted: i=1;
 AL+hErG0hJjLFpxru9jXoKSrLcvxjq4wIceqC/BYRoZ/7G8KLZiv+GjGD4NbOz7SnRxGrmjQumPneW/9@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8O265QnILy2WvNMu14vzQQE1nRfGAj9qNIOntNbeM5TiF+jOD5
 UzmCdDeFGMdrzs6nGnZIGfzS6AjMkh3phgWmgyiDwQ3UtY+hKcAjKa7sh8FJ7iEKz/cEBhhf8kx
 cMU7bUxvKIMQdOEG/Aw7A+WWIQaCQw7k=
X-Gm-Gg: AZFdTZfdeR4MPAa1Z1AG/45kOIvkj3FVAFf+2PsOHEpsZ5GfwSFQhOFgRH4A8u/GzzN
 92LjwO/GUbBjYUSOTS/wFRQZHQAbHyyKH8n0SVbshADfc/gjU7GjI+aSFvEqZo13WLBJMlG9Rh8
 +6SHbEB0PPBr5KZ8UKTL65/+r7qd+slQ3O7Ek21yUMMQUqmxcDsm28js285w0NCapBWTNn2DBZA
 arx3nE7vQtaZ+LwCmfVFCguYBn2v1UBpbCACW1BQNP+svFVhVNENPvuNLKzj/ZEGEIna0hnhhzc
 6aOUjwWCDiE1lQy7hdcUw7o0JtVj4mb20H4RtI0aGzB7uLvRHffzDc65u92BnR/5LTNNWMPzY12
 eqg5n2dGtoTlaJf+DSm+kRXbLqA7lF+Yq+WVNxquWSTrk71DwUoTPMDTLXtJuw9+SEqliuGi+s4
 47iUCRHr1f9Qooz7NiFfVDoiP/yJBEHXYC2r23yCr4ukCkLyEfRXJePeL+uwgFnq1TdyIwdTg6P
 yfsRrTk
X-Received: by 2002:a4a:d802:0:b0:6d4:d6ba:c744 with SMTP id
 006d021491bc7-71bfac6859emr908526eaf.0.1796420561501; Fri, 04 Dec 2026
 13:42:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-amdgpu-apu-s4-prepare-v1-1-1658fb81d9c9@amd.com>
In-Reply-To: <20261204-amdgpu-apu-s4-prepare-v1-1-1658fb81d9c9@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Fri, 4 Dec 2026 16:42:30 -0500
X-Gm-Features: Aa3M54pKz1m7MDK6eM0pi8AD9zlgCOTsxVe_3BQgHQYDDNQlktVD8VNtCVN_jow
Message-ID: <CADnq5_PXVGkzRHkJCi6LBCbmj7=pgQFCUFVb-JdM72Ghi+U1mA@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: run prepare-phase eviction for hibernation on
 APUs
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 4:16=E2=80=AFPM Mario Limonciello
<mario.limonciello@amd.com> wrote:
>
> amdgpu_pmops_prepare() returns early when neither s0ix nor s3 is
> active.  On an APU both helpers test pm_suspend_target_state, which is
> only set by suspend_devices_and_enter() and so is PM_SUSPEND_ON
> throughout hibernation_snapshot().  As a result amdgpu_device_prepare()
> is skipped for hibernation on APUs, and with it the VRAM eviction and
> ttm_device_prepare_hibernation() that the PM notifier sets in_s4 up for.
>
> The eviction instead happens from amdgpu_pmops_freeze(), after
> hibernate_preallocate_memory() has already sized the image and after
> pm_restrict_gfp_mask() has made it impossible to swap anything out.
> Everything evicted into shmem/TTM pools at that point lands in the
> image unaccounted for, and under memory pressure snapshot creation
> fails:
>
>   PM: hibernation: Not enough free memory for image creation
>   PM: hibernation: Error -12 creating image
>
> Discrete GPUs are unaffected as amdgpu_acpi_is_s3_active() is
> unconditionally true for them.
>
> Don't take the early return when adev->in_s4 is set, so the eviction
> runs in the prepare phase, before the image is preallocated.
>
> Fixes: 06f2dcc241e7 ("drm/amdgpu: fix pm notifier handling"),
> Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/4711
> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>

Reviewed-by: Alex Deucher <alexander.deucher@amd.com>

> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_drv.c
> index 9c14008720063..60d1c194d8cff 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> @@ -2636,9 +2636,11 @@ static int amdgpu_pmops_prepare(struct device *dev=
)
>                 return 1;
>
>         /* if we will not support s3 or s2i for the device
> -        *  then skip suspend
> +        *  then skip suspend, but not for hibernation: resources need to=
 be
> +        *  evicted here, before the hibernation image is sized.
>          */
> -       if (!amdgpu_acpi_is_s0ix_active(adev) &&
> +       if (!adev->in_s4 &&
> +           !amdgpu_acpi_is_s0ix_active(adev) &&
>             !amdgpu_acpi_is_s3_active(adev))
>                 return 1;
>
>
> ---
> base-commit: a64568f32390f7480e31d3a303167f9b5cba9151
> change-id: 20261204-amdgpu-apu-s4-prepare-9402402a15aa
>
> Best regards,
> --
> Mario Limonciello <mario.limonciello@amd.com>
>
