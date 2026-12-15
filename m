Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6574606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 20:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=djdTwxX+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4991C10EDC2;
	Tue, 15 Dec 2026 20:20:19 +0000 (UTC)
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com
 [209.85.167.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B72410EDC2
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 20:20:13 +0000 (UTC)
Received: by mail-oi1-f182.google.com with SMTP id
 5614622812f47-4b2b01478d0so164744b6e.2
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 12:20:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797366012; cv=none;
 d=google.com; s=arc-20260327;
 b=SHnqKkg5sstxhYKxGj1rA0rlUcYLs8CHWZzs3q9RFEfcchnNS9PWq8xfL3XgstOg7x
 GNhPaA0pabl7n+Su+pVPH4NAqEK0HL8PeoMI7NBBPjuJopZltk6q+4xfx5hTblxjI45G
 6+vreMeqlOdZhPkJI3M6OPUEhhnemmy7Qbl7yos458gOk9suf0RzGPUMlCZe5bvnwuXK
 eGzFWw0oeNCONW9DD+jVmLlTxo1UXNtIBw5a/ZvKbSNLcLE2FtdzA+hZPHpCppNTCglT
 TI32YalG0KIKDWZKakE9PxCJH85vD+sKLAi/Js9NpSc59JCnVGvTZqfFqwOpRkGF+x1e
 W0Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=nSd8QqzC9/pX9Wm0iulv3KCEGUJKn0/y8mvKPVm0DhU=;
 fh=06vUfRu6qgHISIAzuMaslbiDjpHG0m2gv0jlQWu/+mU=;
 b=eZLvrl7NonN9+Idy9hggMKD9c5gWCFh2s2FeNn3OGTo1tE0toropZRgE/6XL5w6hTo
 mIflOeDnYgHICXKDXU93lJZkbSHos2WeUPphVlXF1hzJGp89lQDOVNM+8GQLMMyXcW0x
 xo36F45ksnY7/hfraFGVvelT9Lrem+rFn8VIMyTJR5iaT5O1Rj4AIGoPjxyES8cYmXiv
 4BI0+OZAhKRg0dFp4WDJqFazXfZg/oYJNTyV5P8BFd9JiZ9PT/z9OTcF5ZinB6dNfDvi
 aPRyrTSiPDS1kcxGNbBQYeud8rrT3FZLJZ4SFT02G7BRdaQ7FPaEDKG9d7T8a2P3uA75
 AKKA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797366012; x=1797970812; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nSd8QqzC9/pX9Wm0iulv3KCEGUJKn0/y8mvKPVm0DhU=;
 b=djdTwxX+lw3wvQNsEU9nhh0+QWKGjt1tB82fHOIcwE8oGMfz2eRUMKle7w5Dbn78VV
 TtYKKgw/QZpSKqn7/9uyZy5vU34+u/LAJQiDLJ0doCVz3GGR6//iSBB+5VSvzWFE69UY
 +2MryaJEt8xJS2MEffNscAQi3/NhZHjpNvG7DGAdrIJ9nagpCRL0mpEgQ5wKRLPKIo3S
 JpIWfQuGMtss3u/prCV/bR5QenR01dFQ6eWrhw+zew41aZhw98dlFwzNa1n/YH5T8Hrj
 mp3w2HicEn41ImBfUClhHuf9Tv4QBgfvRBPquikCfCS+PGexAv+ELw2/zKaGHBDW+3Pa
 RZTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797366012; x=1797970812;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nSd8QqzC9/pX9Wm0iulv3KCEGUJKn0/y8mvKPVm0DhU=;
 b=QQP/SHiTEM2eXaTHUwtqRfu+1W8h09276obMY4peXZhhDOXiLkgF3YR4LY3mfDywf/
 hSks1l9Zy16TElReNSS2Y/2EnIxNI1uCOMfH66WLQtC00SDLHUlDQ7ialjOKFqqH9RXm
 WnGO7Fm02+Q/+SsUSXLq5BDvPbyalHhJbe5WcCd8lRWge0PrD5NVF7CeJa4do3wB4RDY
 HRCFBqz8Hi4KAFim6vG+hXtli5IRnQM198BHoOZtfpCobWZaQCn2mBHyUXvv+hphsSdd
 HE5fvSTW9JRJU3mYBqII2ACDyDRHy9G/8zfxsdGaD3/DzBMlrpdlhdW1whDxocz7zW9x
 bqHQ==
X-Gm-Message-State: AB4q+uHNX/T+IC5H6mWB+KIR8XE31aKw0nGa7sBaCz48DRpRmdZYDI9t
 TYrrXdU/UKyXdyb5CIIf0BaU9mXISQ9+cAEmY5/nw5lmNFs5IA4/lKHq5P10E/UDDywXt6VtUGF
 Bm7E0T4VmNIxwrJn3mC1G/NY9HlY6J0Y=
X-Gm-Gg: AZFdTZfmw1GQ0w1cIqhMeeXtK2dYLuN9LUewo7qsl0fEVrDYGyvd92GjjypEhyoCqQH
 Au8J4O0/e1hxPJfPhpV+nuuWGfZgBhVNVw5jlazmDZCtXrZK8xlGOeenC/O2T2fw8e8pVWCFmi7
 zvjQcD5F0yl9TZKeevTiP/Rr6ucKPxyQ+nN6TFGF202Z+/0puVLy1XbfOpk5NszrhBV2jbsOs5u
 8wELt85vJcru+WPthQJ4o9iEKNSUcJURLwE4PiATat9OJ81rm/ZqFz4KCj+Ccfm3WrJSNNoKQuA
 +2cxdWvHyMfOiibVr4bKTzVpaBqJQA2RySIQbQ8UDVYOwphLu96rJbbMJSKSKWy96prb1y42Enf
 O6oYMm1S4LtHBki2ghjonJQWkJdCaQq1DZKtAX97UkfOeqXAbQwQxdMTaS4TqOxMhAqQQ2WPCYF
 Db/LXluEifa7iXpeoaKhrhRQMIIAbstDWDaNyS2nhLuB4OJjN5cFzTD3QUvNc=
X-Received: by 2002:a05:6808:871c:b0:57e:b862:3856 with SMTP id
 5614622812f47-581e56aa82emr973558b6e.3.1797366012437; Tue, 15 Dec 2026
 12:20:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <d3c0cac5-f44e-4fea-a99f-db0f40f9f840@amd.com>
 <20261215152749.1342-1-anaathan@amd.com>
In-Reply-To: <20261215152749.1342-1-anaathan@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Tue, 15 Dec 2026 15:20:00 -0500
X-Gm-Features: Aa3M54prCAWWHyzCFmA6qmbAYmLJCgD35EzAJMjxQGblZcqGi4aUX9R48LiImuk
Message-ID: <CADnq5_PvAnQLEGezEngZj8L1s+V63mTbZOPzS_g8_KVte7MWtg@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] drm/amdgpu: use BACO for dGPUs in s2idle
To: Abishek Naathan <anaathan@amd.com>
Cc: amd-gfx@lists.freedesktop.org, alexander.deucher@amd.com, 
 mario.limonciello@amd.com, Maharshii.Patel@amd.com, christian.koenig@amd.com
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 10:46=E2=80=AFAM Abishek Naathan <anaathan@amd.com>=
 wrote:
>
> Following up on Alex's suggestion in this thread to use the runtime
> power management path for dGPUs in s2idle. On desktop systems that keep
> the GPU powered in s2idle, the GPU takes the S3 path and is left
> powered on with the SMU turned off for the whole sleep. On an RX 9070
> the junction temperature rises roughly 13C over 60s and the fan
> ramps until the system wakes. On wake, the driver logs "S3 suspend
> aborted, resetting...". Reported in
> https://github.com/ROCm/TheRock/issues/9344 (and related #9296).
>
> The dgpu_s0i3 branch doesn't take effect on these GPUs. in_s3 is set
> for every dGPU on every system suspend, even when the system is really
> doing s2idle. amdgpu_dpm_is_baco_supported() returns 0 while in_s3
> because of the "no BACO in S3" rule, so amdgpu_bxcx_supported() is
> false. Since the suspend is labelled S3, the dgpu_s0i3 part of the code
> gets skipped.
>
> This set of patches instead puts BACO/BAMACO capable dGPUs into BACO in
> s2idle, after the suspend state guard and before in_s3 is decided.
>
> 1/3: allow the data fabric to sleep (DF cstates) again after a runtime
>      PM resume. The driver disallows it while suspending. After S3 the
>      SMU is reloaded on wake, which clears that, but in BACO the SMU
>      stays alive and the disallow sticks. This is also an existing
>      runtime PM bug.
> 2/3: enter BACO on s2idle suspend and resume through the runtime PM
>      path
> 3/3: exit BACO in resume_noirq, so the chip is out of BACO before the
>      GPU's HDMI audio (HDA) function restores its state. Otherwise the
>      restore happens while the chip is still in BACO, the state is
>      lost, and the HDA driver logs "CORB reset timeout".
>
> Tested on amd-staging-drm-next 64181d5f8, RX 9070, Ryzen 9 5900X.
>
> s2idle via rtcwake -m freeze, 60s per cycle, with a display attached
> and headless:
> - with the patches: stays around 40 C, fan 0 RPM while asleep, no
>   suspend-abort reset (tested 4/4 cycles with display, 5/5 headless)
> - without: 38 -> 51C, fan 0 -> 418 RPM, "S3 suspend aborted,
>   resetting..."
> - HDMI audio plays on all outputs after resume, no CORB errors
> - idle power 9.2 W before and 9.3 W after resume
> - display and ROCm compute work after resume
>
> Runtime PM (display off, GPU woken via power/control):
> - without 1/3: 8 W -> 14 W after one BACO cycle
> - with 1/3: stays at 8 W after every BACO cycle
>
> S3 via rtcwake -m mem: tested with the new changes, that path is
> unaffected (3/3 cycles, amdgpu suspend/resume log identical with and
> without the patches).
>
> Not yet tested: R9700, BOCO/PX. last_hw_sleep is not available on this
> desktop (no amd_pmc), so I can't answer Mario's question right now.
>
> Open question:
> - is reusing in_runpm for this acceptable, or would you prefer a
>   dedicated flag checked in the psp/smu paths?

I would prefer to minimize the number of flags.  I'd also like to
handle all of the BXCO variants rather than adding them one by one.  I
messed around with this a few years ago.  These patches may be a good
starting point to clean this up:
https://gitlab.freedesktop.org/agd5f/linux/-/commit/14c22100e01720de1a50f7f=
67de8db967fa344ec
https://gitlab.freedesktop.org/agd5f/linux/-/commit/52da2c2ec4da470a4b3548d=
7d73fecb7cb838670

Thanks for digging into this.

Alex

>
> Triaging, debugging and the code were AI-assisted (Claude Opus 5.5).
> I've reviewed and tested all changes.
>
>
> Abishek Naathan (3):
>   drm/amdgpu: re-allow DF cstates after runtime PM resume
>   drm/amdgpu: use BACO for dGPUs in s2idle
>   drm/amdgpu: exit s2idle BACO in resume_noirq
>
>  drivers/gpu/drm/amd/amdgpu/amdgpu.h        |  1 +
>  drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |  7 +++
>  drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c    | 54 ++++++++++++++++++++++
>  3 files changed, 62 insertions(+)
>
> --
> 2.43.0
>
