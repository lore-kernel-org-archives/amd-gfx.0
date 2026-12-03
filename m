Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D884606A322
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 21:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z38Opb34
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 09DC0112C1A;
	Thu,  3 Dec 2026 21:18:21 +0000 (UTC)
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com
 [209.85.210.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 27F4310E6C5
 for <amd-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 21:18:15 +0000 (UTC)
Received: by mail-ot1-f50.google.com with SMTP id
 46e09a7af769-83c1a9bd428so42962a34.2
 for <amd-gfx@lists.freedesktop.org>; Thu, 03 Dec 2026 13:18:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796332694; cv=none;
 d=google.com; s=arc-20260327;
 b=hK2WadyBScxXGyks/XmQQ4Xo8rVhCymLooBym3OtNq+tWDYMle8+gBGlI8+d0GE/TP
 OJSbajtmcKjM6jUtKlJ41VhR/CfzpFpSNt/UPjvpu9rx8MO7dViDqqje69NlZ2zuTRnL
 vByHTjTY/7IfuFd+y1qGQPDCrpzpqfz10+wwjNgowp+RR9WhACh1/OrRPs6eJDBTh/Aa
 hks7Wvv+Pv8G+7miEnQrIlltL7bpVuKuaVGyUPAdI2sd1gxSVOtTI768PTo73A4dtFex
 cpbxmDjrxwPvZTw02UmGIVqwQbGE5Pj4OLLDbjmfH4VDWAASJYPwlOnHrUrFQVoxf+te
 9Mww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=2L2I3HArHY/FwcGg3eLKX+nQekXtSePzZNop6WMf81A=;
 fh=/jXuF6kkEzGc76I89MWDwYajZhHhstOH8SMMdzCQivY=;
 b=qufqju96kJI62MxGjhtCmstmUyo0Xlh/EDoPnyPqjK4dBeTxPSO5ZQdi7v2vcLY0qn
 SdJUumOdZvb0+9+P+gkw4mHkCf8jRK0jv5f1MeTxBCnNiq5FIuaT0e0uv5ColkVKBUNo
 FRj65TB2WZNHGzZDcpEs2A6Dfd5jo1zDjPc0oukdnc5X4AqNXhUhmFaczifUqYFqd3co
 PSFIhm/KnaVZNWgCwIcybk7iPwW4EXYt+WkTC7c1tKti2E917KkS50gEioaU5IIHHpzG
 zw0gYO0aViZtt03te10p0TCmlzNx7BRiq43RghfJCerT2thc7O3U8p9j7y3GFRJjZuYt
 RqHg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796332694; x=1796937494; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2L2I3HArHY/FwcGg3eLKX+nQekXtSePzZNop6WMf81A=;
 b=Z38Opb34GpzEUc/i+194prjorSlpc2SW8vCV+49awY+gTyMzIoZgCwg5PhbHi2dymw
 8RnG65cnmOUsU51XcmAsNY0TYGDy2jxPWuPl+WXW2pClWV85NmJ0b5hdCPUBG8Z5sB6f
 WurC5feTGa4UX/XXOwErMLRDYhSOovUnCPEP/0Fvom8MhzmyXxWhpUjWpbEOfsrmxoij
 fz8B3/9OTELPe3W4I/yRgNE7zWhZ4FiZo6a8TlwBIClEhJCfPat1DdOE7/6xcKrM8tCK
 vFB82Z2twCB1H0qnIRrrY3wP93cqX9I9GHx49iOpCiBCpx+I1LKYp7VBI/9LTbdwlhGY
 QsRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796332694; x=1796937494;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2L2I3HArHY/FwcGg3eLKX+nQekXtSePzZNop6WMf81A=;
 b=Y/erIbEjIGEp3+JI6RMHFdJyrNPtp7u3+06ETzl5U3rZAn+RD6AVDz0LVhfCA9wkfA
 mbFjULO89BMKYTFXYII4MzObHCmqc3LzA08EjwDGPLn7Vbnq/RHqEhNJo3SzBQ3vG22R
 gtpqdWSJby4GrTmCsJYgU617lM4HwyRKvFy3vhpUZ9AAXaI8utwVxZrk8gyo4LZvTeiI
 WQJ0pIIA6ziGJWQ1v8keJT/kw7Qand5FlPyGT4iHZ5KK800hha7bUk+kekvw5BoAbDE6
 xCXiAYbYQohdvrgvFChIdQQNqBtiwFjKb029G7YUKBv+6rmh6mkD5Sv1RenTb4+pszC3
 kRXQ==
X-Gm-Message-State: APuU4Z+aorXY48WgQCAMRB/hLaGs8DmosH8EfYAZ5FtjurR2EIM1AiO4
 dTE3uWZ2zFbiR6WvS4iKGjr6HiJqCgqA2hdP6DuoRxoueBcvg3CqFeiVkiKsUFskSIWzUo2mD3f
 LE/Mg0WYOM59/n6IUgIyjtEMGdVyhJmY=
X-Gm-Gg: AZFdTZd97upxE3OYcNvOlzI0eoTr9WjsbEojCiXU5ebKqsWuO5CxswiRXlq7OM9jStM
 E6WnrwJR0i1PXGAhb7+rsjQCEPUhCMCKhy/AWEp4vkwbbjzn8MvUnbfELjNs3UVSXFm3+rDgr06
 jp+HBmBBpuSrFcUlS7EskYr4pMvukp6kossne4cTBXK0taSQzbjo+TnECIR823hOV1XlC6q7RQw
 D2+cAxtcg1w8KRD9/icf5TWIg3hOLD1FZkWt1AbEtX2J/9tdFPFzXsuxLhYkZdiVfZbTNYevPAD
 +NxJXLHhfV9T5OHZSbusX7sQqlkhaSnALE9m5RWTGFdcyDYaoUotQ9Z4vD+Ejezhrr2ZSBR7Xta
 n8x+OpxxfvIEy2zoyQ1gFxAt8hdmOqfhBdKybgvkrPM1QAGnbzkOdjlMBuMG6l1N6EdcA3zhvrU
 i3hYIJ/A4XB82a2czfswKhG28r6Cf/egY13vK6pOJ4nHj0gVAYjO2FgDmgAvU=
X-Received: by 2002:a05:6808:1789:b0:572:f9ab:c2c5 with SMTP id
 5614622812f47-57f0d3d18f3mr4091568b6e.4.1796332694152; Thu, 03 Dec 2026
 13:18:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202233927.947719-1-mario.limonciello@amd.com>
In-Reply-To: <20261202233927.947719-1-mario.limonciello@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 3 Dec 2026 16:18:02 -0500
X-Gm-Features: Aa3M54p3v4uhR5JyLj8A-lW4AluKTdvxKafexFLH2CPi819VZgJ2NK72ZY4zUG4
Message-ID: <CADnq5_PE4KNvG7VYOpS80cmFJJU8Ri2brQyrBC2WKprTXYPm7Q@mail.gmail.com>
Subject: Re: [PATCH] drm/amd: Apply the suspend state guard to dGPUs
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: amd-gfx@lists.freedesktop.org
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

On Wed, Dec 2, 2026 at 6:46=E2=80=AFPM Mario Limonciello
<mario.limonciello@amd.com> wrote:
>
> Commit 1657793def101 ("drm/amd: Forbid suspending into non-default
> suspend states") refuses to suspend into a different state than the
> previous one, so that a failed 'deep' suspend isn't followed by an
> 's2idle' fallback.  The check lives in the branch taken when neither
> in_s0ix nor in_s3 is set.
>
> amdgpu_acpi_is_s3_active() is always true for a dGPU, so in_s3 is
> always set and the guard is never evaluated.  A dGPU whose S3 attempt
> is aborted (e.g. "Wakeup pending. Abort CPU freeze" after the noirq
> ASIC reset) is then allowed to suspend to s2idle, and fails to resume
> with an unresponsive SMU and a failed GPU reset.
>
> Evaluate the guard before in_s0ix/in_s3 are decided so it applies to
> all devices, and so that a rejected suspend doesn't leave a stale flag
> behind.
>
> Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6202
> Fixes: 1657793def101 ("drm/amd: Forbid suspending into non-default suspen=
d states")
> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>

Acked-by: Alex Deucher <alexander.deucher@amd.com>

> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 26 ++++++++++++++-----------
>  1 file changed, 15 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_drv.c
> index 2a86142699842..5223cc4d38492 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> @@ -2655,22 +2655,26 @@ static int amdgpu_pmops_suspend(struct device *de=
v)
>         struct drm_device *drm_dev =3D dev_get_drvdata(dev);
>         struct amdgpu_device *adev =3D drm_to_adev(drm_dev);
>
> +#if IS_ENABLED(CONFIG_SUSPEND)
> +       /*
> +        * Don't allow going deep first time followed by s2idle the next =
time.
> +        * This needs to be checked before in_s0ix/in_s3 are decided, as
> +        * amdgpu_acpi_is_s3_active() is always true for a dGPU.
> +        */
> +       if (adev->last_suspend_state !=3D PM_SUSPEND_ON &&
> +           adev->last_suspend_state !=3D pm_suspend_target_state) {
> +               drm_err_once(drm_dev, "Unsupported suspend state %d\n",
> +                            pm_suspend_target_state);
> +               return -EINVAL;
> +       }
> +#endif
> +
>         if (amdgpu_acpi_is_s0ix_active(adev))
>                 adev->in_s0ix =3D true;
>         else if (amdgpu_acpi_is_s3_active(adev))
>                 adev->in_s3 =3D true;
> -       if (!adev->in_s0ix && !adev->in_s3) {
> -#if IS_ENABLED(CONFIG_SUSPEND)
> -               /* don't allow going deep first time followed by s2idle t=
he next time */
> -               if (adev->last_suspend_state !=3D PM_SUSPEND_ON &&
> -                   adev->last_suspend_state !=3D pm_suspend_target_state=
) {
> -                       drm_err_once(drm_dev, "Unsupported suspend state =
%d\n",
> -                                    pm_suspend_target_state);
> -                       return -EINVAL;
> -               }
> -#endif
> +       if (!adev->in_s0ix && !adev->in_s3)
>                 return 0;
> -       }
>
>  #if IS_ENABLED(CONFIG_SUSPEND)
>         /* cache the state last used for suspend */
> --
> 2.43.0
>
