Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 361F5606A33B
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 15:04:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cIrzzFxx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C7F4E10F9AE;
	Tue,  1 Dec 2026 15:04:43 +0000 (UTC)
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com
 [209.85.167.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4EC8D10F9AE
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 15:04:37 +0000 (UTC)
Received: by mail-oi1-f172.google.com with SMTP id
 5614622812f47-4c1ff2eabc0so390100b6e.1
 for <amd-gfx@lists.freedesktop.org>; Tue, 01 Dec 2026 07:04:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796137476; cv=none;
 d=google.com; s=arc-20260327;
 b=XAERasV6pDpKES1CqbOujVA1PZTHlDbmImCc7aXOs9+tmqqn/F0n90zuCqh5q1Yovm
 499jOlvyJXKWtbjJEl1twhMcwbLQU1v88+Xe6qUQ8q/ZOQsSGaQmX9urlq1ZOsMXFnhH
 7G0bdNv6qQakIZgGrQwyR8ZrzYPOrirCuoAUp0dXH9eLIN7DFZj+pcrxkeQhILI6TwPp
 BHkAfzkBWkPq1+6qzVrU2+sdVK9SVnYah9srw/Rtz7626bUEykY4vTC8b4WUBL49Ec4o
 3swZ8/xra69X+T+5bag9cyzmd91G+4qzeBUrFrwMyZWaCt6R98qLhs6b1H2gp+6WY++V
 mTtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=uuFf7QUqYAJUL97E0tXLRxp3ZwrVyiil6LMOoYKkhpc=;
 fh=LfhjTNv397zgfavAwjtcPPMEYm8bvuUibtTbQVXQ47M=;
 b=UrQYmnr3DEQADPKatzhzheyzTyFMVNHbdJ3tOWPQkPw/JDbqMxBnZOTt7gUniJrqOc
 dfUIKCnCU30LLIomEMCQZtLnMzt7d3tokDZ022xC4EUKeQcbFTMWwPkzWySagyYTtmT+
 tFjpip+fIKlYPORmx+U4pNG8DTKSrXUoOp9kGA6BRATun5CjVpzuKd4B2EbKtmc0PHjj
 qmtSEDcL50ogq0MhQX3UVesRctMRSecW5nccXMvZfbA88Rxf0zPXVvZfyrAeQ97dJ/fH
 rCxi8W9I+BGZt0m6ejZaa/PWQ3WTtIWm/BWSbef6386yZGETVaArEfTZgiH2jzvo0NWj
 ysAg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796137476; x=1796742276; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=uuFf7QUqYAJUL97E0tXLRxp3ZwrVyiil6LMOoYKkhpc=;
 b=cIrzzFxxFItX6UGs8N6v3zrgIoobK8MS8jKj4q8wVAnrJjL3xQNcPFVGCUPWJSEbpS
 IZI4wewHey+ElZC4AbA4vre9lPQDnKxvIPFNk5gLhrcxwoa/G+MfrJcscmyseHyfgy2z
 h5FrVxRkwXTeICg4xWwhsZ1AgnLkxDFMAHKMZIa2fNCS28A/oHuHIhHj2x3bodJi6MLg
 tVwUiEtTa2s+evOo98DVqLLYt+wekMdAsnRzTbjbVwhXFl0xi+e7uJqHjLwAw3xNa9lk
 T7+WFYisLrDSuXn6N2Xo7qqNbQa4J6aGo651OApO1EIlTKMmugBq9FY0qNP0sL90cmBC
 t8zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796137476; x=1796742276;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uuFf7QUqYAJUL97E0tXLRxp3ZwrVyiil6LMOoYKkhpc=;
 b=KYsZxsp2sJxxzAbUB/qBhnMGghzASuHeoinjsixCz3znhIUP2LAEXVzXRATKugHq9e
 jWQsMWWa43Lez+TVsu58ZwEbxYwJ+6bnEdLFo5pBGJ67XJ4Ss08EayTBJFA5vrA3to3T
 2c7D+N/+esSUmtOf/pvQA9UIUFH5FAtPUp79HhlIsSQhHdJCQhbx61bKOrJJ/7e/5jbi
 AGfAgGCbNrZYDHNRHdm5Q7yQ8K7hSjuyiUhYCxD9mHr5qx5KpQ/jDqHR83xX2QASgZzp
 5297bhToEvsCqCu6g6ERw2QVKEB/sOWG72DEu76uaTLkh43ir6MmR5E0Lidyi4RIwxOt
 pnRw==
X-Gm-Message-State: APuU4Z94ey5b6l7ZqKIctz/F85rhX3hzyT6bRsHA9BqB6OE5KuQMw8u+
 O423lqqTTXq6RxnCQaWqyiRi9PigoMSmJ8roPkZwLSoBNMUXG4iWCZVoBYErOaVWrpbETUUt9Yg
 13VKhr7+yjjXylSfmBGajCSmbGJDNCoE=
X-Gm-Gg: AZFdTZfHCDd0cMIoBWpNkcnFp8k295pgAIucxkg4uR+Vo9TZmlV5106s93dSoN+zxVN
 XUVMfioZFbeKRvbdY6MDi2gyAi0G3rTFoarpsPnMt/8xWy3NTn0JCybIj6yrK08mIZD4TpeZrb5
 WLHHntsZuMqD2PTxF1hAWFviaoTbivJjRVD7vBRKm2cojkXXC6yqb/izACFtJFHMVglq9/lk0j/
 W49+0SE7YOWelLYyZe7SiDJU+OAMOZ0roi9+witQZy4/eK6HWbrl/4yiqmE8Nb8OysAcI264vcg
 XM9WzwPbLvDHiXirYy7t++540Z/A38ygfNiB6VZahDnr49ETtaGSgyc1lwQ50OeCge2VlXPPNYT
 XTxQrqLY2uXx6wRKACIIkTO9NQYvIJFfBO5CP1Hd3GHxfsnE6Zk56oJSfXPvO2QU7vRZsW1WNe3
 rr0i37dI8vopR9iNuEWgaRy2MckoonLF/KlY6XIiWJf9of1Gc0QvjrqKkPexf6S44hrQOl/jte2
 RCFlySe
X-Received: by 2002:a05:6808:1991:b0:4b5:7880:14ef with SMTP id
 5614622812f47-57a0bb52760mr55894081b6e.6.1796137476023; Tue, 01 Dec 2026
 07:04:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130214040.61052-1-caberliner@gmail.com>
In-Reply-To: <20261130214040.61052-1-caberliner@gmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Tue, 1 Dec 2026 10:04:24 -0500
X-Gm-Features: Aa3M54pVq5VmiHc1Z_SbQ8pUNkdtILu05iZeoqjO9DXaWEhqwTrtur7cgdxONDU
Message-ID: <CADnq5_N5KgLiywVp-AYq0XBLhajj5c+6LGvLXjAwCHuuwpHsLA@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu/gfx9: deactivate the KIQ before MODE2 on APUs
To: Christoph Berliner <caberliner@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, alexander.deucher@amd.com, 
 christian.koenig@amd.com, Jiqian.Chen@amd.com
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

Reviewed and applied.  Thanks!

Alex

On Mon, Nov 30, 2026 at 4:46=E2=80=AFPM Christoph Berliner <caberliner@gmai=
l.com> wrote:
>
> MODE2 does not reset the CP HQD registers on gfx9 APUs. "drm/amdgpu/gfx9:
> deactivate all compute HQDs before MODE2 on APUs" deactivates all compute
> HQDs before MODE2 except the KIQ, on the assumption that
> gfx_v9_0_kiq_init_register() reprograms it on resume. It does, but the
> KIQ HQD is then still active, so kiq_init_register() takes its "disable
> the queue if it's active" branch and issues CP_HQD_DEQUEUE_REQUEST right
> after gfx_v9_0_cp_resume() has halted the MEC and put its pipes into
> reset. Recovery itself succeeds, but the CP fetcher never becomes idle
> again. Right after the KIQ setup CP_CPF_BUSY_STAT shows a pending HQD
> message (HQD_MESSAGE_BUSY, HQD_ROQ_ALIGN_BUSY, HQD_ROQ_PQ_BUSY,
> HQD_FETCHER_ARB_BUSY). From then on CP_CPF_STATUS keeps HQD_BUSY,
> CP_CPF_BUSY_STAT keeps HQD_ROQ_PQ_BUSY/HQD_FETCHER_ARB_BUSY and GRBM
> reports CP_BUSY, while CP_STAT and CP_CPC_BUSY_STAT are 0 and no HQD has
> pending work. The RLC therefore never sees the GFX block idle: clock
> gating and light sleep stay off (RLC_GPM_STAT), gpu_busy_percent reads 99
> and the sclk stays at the top DPM level until the next reboot.
>
> On a fresh boot the KIQ HQD starts inactive and the CPF stays idle after
> the KIQ setup. Run the CAIL deinitialize sequence that is already used
> when unbinding the driver (gfx_v9_0_kiq_fini_register()) before MODE2 on
> APUs as well. The dequeue is then handled while the MEC is still running,
> exactly like on unbind, and the KIQ is set up after the reset the same
> way as on boot. Nothing uses the KIQ after this point of gfx hw_fini
> during a reset: KCQ unmapping and the GMC TLB flushes are skipped while
> the reset domain is locked, and KFD only uses the KIQ again in post-reset=
,
> after it has been set up again.
>
> Tested on Ryzen 5 5600G (Cezanne, gfx90c, GC 9.3.0), MEC firmware 0x1e3,
> HWS enabled, amdgpu.noretry=3D1, with forced MODE2 resets on an idle GPU =
via
> amdgpu_gpu_recover. Without this change the GPU stayed at 99 % / max sclk
> after every reset (5 forced resets, each from a fresh boot; one run
> instrumented: CPF idle at the start of gfx_v9_0_hw_init() and busy right
> after gfx_v9_0_kiq_resume()). With it (3 forced resets, two of them in th=
e
> same boot without a reboot in between): the KIQ HQD is inactive at
> hw_init, the CPF is idle after the KIQ setup, and after the resets the GP=
U
> idles at 0 % / 400 MHz as after boot, with RLC_GPM_STAT back to its
> pre-reset value. HIP/rocBLAS and Vulkan work afterwards. Not tested on
> other gfx9 APUs, and not tested with a reset after a real hang.
>
> Fixes: c3988a7ad479 ("drm/amdgpu/gfx9: Fix Ring and IB test fail after mo=
de2")
> Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6206
> Assisted-by: Claude:Opus 5.5
> Signed-off-by: Christoph Berliner <caberliner@gmail.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c | 13 ++++++++++---
>  1 file changed, 10 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c b/drivers/gpu/drm/amd/=
amdgpu/gfx_v9_0.c
> index 2d8ab438c..c34322442 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
> @@ -4110,7 +4110,8 @@ static bool gfx_v9_0_deactivate_hqd(struct amdgpu_d=
evice *adev,
>   * active, because KFD cannot unmap/destroy them while the reset domain =
is
>   * locked. After MODE2 the MEC then resumes with stale HQDs and the HWS =
no
>   * longer answers (qcm fence timeout on the next KFD queue). Deactivate =
every
> - * active HQD of all MECs except the KIQ, which is reprogrammed on resum=
e.
> + * active HQD of all MECs except the KIQ, which gfx_v9_0_hw_fini() deact=
ivates
> + * separately with the CAIL deinitialize sequence.
>   */
>  static void gfx_v9_0_deactivate_all_hqd(struct amdgpu_device *adev)
>  {
> @@ -4180,9 +4181,15 @@ static int gfx_v9_0_hw_fini(struct amdgpu_ip_block=
 *ip_block)
>                 gfx_v9_0_deactivate_all_hqd(adev);
>
>         /* Use deinitialize sequence from CAIL when unbinding device from=
 driver,
> -        * otherwise KIQ is hanging when binding back
> +        * otherwise KIQ is hanging when binding back. MODE2 does not res=
et the
> +        * HQD registers on APUs either, so do the same before MODE2: oth=
erwise
> +        * the KIQ HQD is still active after the reset, kiq_init_register=
()
> +        * dequeues it while the MEC is halted, and the CPF stays busy, s=
o GFX
> +        * never goes idle again until reboot.
>          */
> -       if (!amdgpu_in_reset(adev) && !adev->in_suspend) {
> +       if ((!amdgpu_in_reset(adev) && !adev->in_suspend) ||
> +           ((adev->flags & AMD_IS_APU) && amdgpu_in_reset(adev) &&
> +            amdgpu_asic_reset_method(adev) =3D=3D AMD_RESET_METHOD_MODE2=
)) {
>                 mutex_lock(&adev->srbm_mutex);
>                 soc15_grbm_select(adev, adev->gfx.kiq[0].ring.me,
>                                 adev->gfx.kiq[0].ring.pipe,
> --
> 2.56.1
>
