Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57471606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 13:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g9OfIOeb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DFBF010EB8A;
	Thu, 10 Dec 2026 13:59:41 +0000 (UTC)
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com
 [209.85.208.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D0E0410E57C
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 23:36:05 +0000 (UTC)
Received: by mail-ed1-f44.google.com with SMTP id
 4fb4d7f45d1cf-6b547d6c07bso31335a12.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 09 Dec 2026 15:36:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796859364; cv=none;
 d=google.com; s=arc-20260327;
 b=K+KnL3ZNOY8VeopMX0LD+QS1Kquy1qFlG0yQnAvXQtM8ggF3gkn9Ybz3E1y8tQREDZ
 gaBHR71Btd8g2q9l+wEvIOEvt0aGx1EK8VOSuA/U0d9BzxOmBZSyFf/EU3RK4EV4iDIS
 rQ6lZQobUYpZuCCBpho+40QPOXcbplOFgr0GaRdHKTInKeokzbHRylwPoN9qb3oCcPe0
 rpUPNZ1vrGne/gImqP9pT7xBoUu+wty9WWLNy+KMy0PbXArgKHwNsN+IM8wYN1A1b84f
 MWdeKf2hNBgz/1WCEt9bvdramRhAm8hPc2bEJOn2WSLUskx9yjI3pbgcrMfa/gQEUrKZ
 /02w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=7P0K8CxI+lFR8JOLhuyoxNTaKKdnlPmFnj+9F6MUjMQ=;
 fh=qQaPjwvMfJjiIut8wZ8BEcZo07TIIkhcnxUvFc+V3Fw=;
 b=oluFzs3BWsPlCG7LuSCUtpOO547TGVRZgvSyRaqvaaxO6u2rySJoE3oaB4hdGKK0Fq
 ppaWX/AvYSrSZ+ueeXp+zR2qL6YFQ/BG4yVsfAi2dJY7J3w/fjdUaD672Tbbs3WavCPm
 yBQI0i7EobxVUlMMg1hVMXMwJERdr8BMBDB4Y1JoI+RsQIknImYGfV82qP3EzD7J2dnw
 IJ7yXxWhYcTDffknfcpByLsF8tcktaCOisGsn4gptd7d75Osi9R2eTZ4JHmHQf011ud9
 jcmZU1rZAbQpGnNmabiU8dYkfTjqakw1/fJVK/+hKghsJxalZjJNv83fWFeHGNoTbzLM
 Qbhg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796859364; x=1797464164; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7P0K8CxI+lFR8JOLhuyoxNTaKKdnlPmFnj+9F6MUjMQ=;
 b=g9OfIOebga1l7NJ6wB/Xnfx2T9efMkTjIED60jdz0aoYNdgpKoeIkDWg2xzqzRVlTK
 R8TDIHxgXW+hJiCkNuP4xWnZqGsyGrgEm9ICB6UvzWuASlUY69LPWN5O82YwREyaoUl0
 +u+CXMVN9EISp4fMLwPUsgubyXtT63N300qNdtWXY7QO0kOOvpIhsSDlHUmcHdYPOJQy
 I1xx3VxfKRpR023k0eHC75Gety5B/tFYxhrg1yVEHtnphSGh25VW0zwrBOXgCEXg2IYY
 QZ5nN+N3WduIBFbeFYw27NikBtryrp3m6UTZgXWZyYxaMXdrUtHezdEMhIpjBZQ66PWM
 NwMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796859364; x=1797464164;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7P0K8CxI+lFR8JOLhuyoxNTaKKdnlPmFnj+9F6MUjMQ=;
 b=W+2kG9gqsE3bzzketsSkp+llf0wD9VqTXUh+JX/z8rdZldtrn1zCo8J1k+CiS5KFy/
 BQXat9kds8Ybm1TbB5VPGuo33B8ukms0lwOwZ+6ZnvY0waC5Y86fOAT9Qyse9818ClyI
 Ze5g+j75YY1vlx1OwH61gKcwhLBSVMsdatD/5lg2w+MkTC3nj7rtI1/AFus5+kA1dvkV
 f+MBjflfON89VdpSQRcqxNHn8OjxdQFd+NDeT/Yc209KMZ4GnV9UO7ssemvJVZFhtwz0
 Q83fCuYcq0rUrnP7SCh5z4TH9gxUtWlhQjjYuoBvtiGSsOrusrM7WdilZwtpvbNPqybA
 aAgA==
X-Forwarded-Encrypted: i=1;
 AL+hErF9Mi6M3yp54T+g7tO8M2T/ZnlEz9go5pwVyAKccCyrCR5EgEwO/hYqw76bB9qsGB2ClqEQOAFh@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGsewbrShvDkZor0fuUTgBzxZ1oqZCLazTfXetvgf92VEigGk2E
 X6cQbM8TfuQ48N8I4HBqFFXfbk71N5wMAODODrcvcSBII7Cni6A+m6WuoE7QbCfdinYxRmIVq6+
 xamKaQiU2vCk00gRapkoZhar2LTCWXAs=
X-Gm-Gg: AZFdTZe3+O53/ixv+02Wf3WL8xSjTXlzpG0PjUS2dTozybkA2AS320xh4V4l26cEko0
 HCi7DIlN8gSV/tsGgEkqHruSyXMYqZvMSHOoEKYiHFvm+sQOKJ/s3AWdfspx//hm/3QeieC8viE
 OXUxtW6NAOI/YUp8wpYgCEZGwOZ7zTKnRUgdQUI9VXIaaqZLcmkb/EMN7epFLO+sFx8fZdpt8NT
 ujoKOjg9WIKYN3i5Uh+62mzAuYsaMGEJQ6LaQHVngePfZ7+e5so+h8KYzMJxWLE4cLppsraRhRQ
 HJ+bBtTkMc1WqshyWkdSaAf6qR7o3j7rRSRPTDw4cIdR1YMHkxYdLx12ehLRahbPmFPFuyLMiG1
 JHcZT0c72RP5z9dGPs1vZNz4DZ30L7mlSOheNcGv9bwSsepxuYS1T4gl7NAblFLZ3YZSFW1UsIt
 FNzhmBTPus+kQ+LTK/2Tg1FYduoXrp4fugDoeyJDUtMh3fOne1/BgIDLIlBWn07gAUhTuGiURDM
 RtHtijrcfIXWki/VYJfAIPsJriWyNauNvZ0YfVJ6aECKrR0XQ==
X-Received: by 2002:a05:6402:234b:b0:6bc:4863:5704 with SMTP id
 4fb4d7f45d1cf-6be6600f51fmr2848359a12.31.1796859363748; Wed, 09 Dec 2026
 15:36:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209040158.12894-1-rosenp@gmail.com>
 <cc78b1a5-e894-4e5a-adfa-c860f969401c@amd.com>
In-Reply-To: <cc78b1a5-e894-4e5a-adfa-c860f969401c@amd.com>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 9 Dec 2026 15:35:52 -0800
X-Gm-Features: Aa3M54ovS2-7d2rwHngtnBmh5DoBvioyF124YrQYAlnAV7b3beXtDMelRfJ03vM
Message-ID: <CAKxU2N_QGV9WdrnYT3sVvwDVN6c2Y2jhm9Z0vZcWZ5Zc4P2LCA@mail.gmail.com>
Subject: Re: [PATCH 0/2] drm/amdgpu: fix the S3 suspend abort reset on soc15
 dGPUs
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jiang Liu <gerry@linux.alibaba.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Thu, 10 Dec 2026 13:59:41 +0000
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 1:45=E2=80=AFPM Mario Limonciello
<mario.limonciello@amd.com> wrote:
>
>
>
> On 12/8/26 22:01, Rosen Penev wrote:
> > Since the S3 suspend abort reset was enabled for dGPUs, an aborted
> > suspend or a pm_test suspend leaves a Radeon VII (Vega 20) with a white
> > screen on every output and dead HDMI/DP audio. The reset undoes the
> > vbios init, which nothing redoes, and it clears the config space of the
> > HD audio function after the PCI core restored it.
> >
> > Tested on a Radeon VII with 7.3.8 and
> >
> >    echo devices > /sys/power/pm_test; echo mem > /sys/power/state
> >
> > Without the series the display is garbage and the audio controller
> > reads all ones; with it both work and the compositor keeps running.
> > On next-20261208 the series is build-tested only.
> >
> > Two problems on this path remain open; I could not find their cause:
> >
> > - After an abort before the noirq phase (pm_test=3Ddevices), UVD
> >    interrupts no longer reach the IH. Every UVD fence completes only
> >    through the fallback timer: the resume takes 4 s longer and VA-API
> >    H.264 decode of 30 frames takes 9.8 s instead of 0.13 s, until a
> >    reboot. UVD0 shows INT_OVERRUN in UVD_MASTINT_EN, and an amdgpu_iv
> >    trace has no entries from client 16. An abort after the noirq
> >    phase (pm_test=3Dplatform), whose noirq ASIC reset comes first,
> >    leaves UVD working. This happens with or without this series.
> >
> > - After a pm_test=3Dplatform cycle, whose resume-time reset fails with
> >    "psp is not working correctly before mode1 reset!", the next
> >    pm_test=3Ddevices abort fails its MODE1 reset with -ETIME and the GP=
U
> >    does not resume.
> >
> > soc21_common_resume() and soc24_common_resume() also reset the ASIC on
> > an aborted suspend without posting the card again, so they may have the
> > same problem. I have no hardware to check them.
> >
> > The analysis, patches and messages were written with Claude Code
> > (Claude Opus 5.5); I reproduced and tested the fixes on hardware.
> >
> > Rosen Penev (2):
> >    drm/amdgpu: post the card after the S3 suspend abort reset on soc15
> >    drm/amdgpu: restore the HD audio function after the S3 suspend abort
> >      reset
> >
> >   drivers/gpu/drm/amd/amdgpu/amdgpu.h        |  1 +
> >   drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |  2 +-
> >   drivers/gpu/drm/amd/amdgpu/soc15.c         | 36 +++++++++++++++++++++=
-
> >   3 files changed, 37 insertions(+), 2 deletions(-)
> >
>
> Which reset method does your device use?  I wonder if you force pci
> reset does it behave better?
I don't think forcing a PCI reset can work on this path.
soc15_common_resume() runs from the .resume callback, where the PM
core already holds the device lock, and amdgpu_device_pci_reset() ->
pci_reset_function() takes device_lock() on the same device. Also, the
only PCI reset method the card has is a secondary bus reset, and
pci_parent_bus_reset() refuses it because the HD audio function shares
the bus. Either way, a bus reset would also undo the vbios post and
clear the audio function's config space, so both fixes would still be
needed.
>
> FWIW there are some gotchas that Sashiko raises adding this flow you
> propose, you should look them over.
I'll fix and resend when 24 hours passes between patches. I think
that's the policy here.
>
> https://sashiko.dev/#/patchset/20261209040158.12894-1-rosenp%40gmail.com
