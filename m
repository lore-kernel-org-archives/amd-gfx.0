Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1C9606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 09:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UxSRU89c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2664E1134E7;
	Fri, 18 Dec 2026 09:09:18 +0000 (UTC)
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com
 [209.85.160.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5FDFD10E044
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 20:39:30 +0000 (UTC)
Received: by mail-oa1-f45.google.com with SMTP id
 586e51a60fabf-4877837890fso676058fac.2
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 12:39:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797539969; cv=none;
 d=google.com; s=arc-20260327;
 b=TI/SWBSlYKikV7+nEcNFSMrCIvM0p23Vijv7wKZq4DlZmRPiFpZsoC+yVCuWwuVCpk
 0g9fRRQ2Uw/Jrh3gOnH6/2dg6I1qxSZyRch9arKfoUA2zKdarhRpi/A3GMziM84VMNXu
 KpBRkGWwDfB1+RIvWpD0UZr81daZTLpLmR3lTj/8/29FtqizNZhjOhNqnVcsc/8zs8kT
 KxYuynuKiB7JX7NUSqTU5K1XuUPNjWaOUVlUjjiGHS9zrEJEYsgTwhthJuTOM+VZCs+v
 1jpQYByXFdpq/QDvzYvu7dobcru/xQgl2LnENCCQEvr7QQAPNGRDULYFi7rCsSLQrMtf
 6zCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=bB3xhvBx62gkC1BpxjJyI/OkXhLwy2kU4p4e2f4ujyY=;
 fh=LxsQwtE1yILCvOUufl7yBtErM4b1D87zGbTKoG3YEu4=;
 b=d2Tm9qCIVMa5wpJvzScfQXHw0Z2dyGmVU3INNNu50g88OVFRG60WLuVGmiN8TnC2ko
 Qc7NYzQuTnS7Vs/e6PIt1uQ8+syojDMYH9udgUNknr9dD2gbMn50e1x6npLETudkrd07
 ftjit6M+xVoOUlOyJ6j2OqTKpQ0Vb9odxkf8KSs19WPngvH+1cxEhTQyEVuNKn6ZHijZ
 ZNF+hq3noLfkZx1F0UZBDEmbQXQKj8tFpkWclGXJrzS9bGI0R5H39Wa+vBoITmqpn5ny
 dUEi0q+J0DHqhlq+XjMJ6UcJZGTBrvmfOxWVlN7eYlpwxEzxHV0Vs9N0H8UbVqpILclr
 gRnA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797539969; x=1798144769; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=bB3xhvBx62gkC1BpxjJyI/OkXhLwy2kU4p4e2f4ujyY=;
 b=UxSRU89cLssHCFgNxSLAlkSO9zvLJtiHIWQzXRgIn1tZWSKfQXl2hwfP2dYHlZl/A8
 5muXjB2FZrPjqFx2u+Vq27fL1+XIz/EM1wPiCCb6CEGgmHPL1wk2FZ742TGeWVYmb2Vl
 z+rG667Nf/dQv6j/zlWGZSaeQC6x0vQgAQnbU4XVcqFIAtEGQOzzQsEWzB7FzABxKAv6
 P7e6PcixGeZU5r1dqMlegI2ufZ8PnZgWgrapPPeYZsks9DrDpGNwlzsIrUdeBG0tSSl7
 MUanmzi6An4sbODrdyRpxf9QGiIQTEnDe3JI03ocmeP7iZr+tK58pZcx5hSlDmIUJk8H
 pB4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797539969; x=1798144769;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=bB3xhvBx62gkC1BpxjJyI/OkXhLwy2kU4p4e2f4ujyY=;
 b=AOP7j3HCra6lT0US5wC3gB0XnMo0YTyb23dD/rJFZIZO63CpN334flLPC6fmRf3W4h
 7mP/N0sBtiSoYEiPPXgJaIuTpEOQcA7+IWbKP3x0e8K4X6TBY8FDc+48gOUxbIVG/RoS
 mFcs98cjlH58y2ZOkfbX9pMqqHFwH9S1l3rBzT+nzbpVtX4kHzkbg3SazR2DaqYQP+2s
 vfH3XdOhcFZ/f3qLt9TJPlPBD2V198NLd8D8l3QHFQba21cRP2qwDHEem15gn8YPGWLM
 cq1lj/L/AFl6S/XIckwlBAss1AKVopuWxoRBohiZXZPvmW0IU6ZSrxwcWOSfZV3x77sY
 lClA==
X-Forwarded-Encrypted: i=1;
 AL+hErGBxm2JtJ1CDuacN43PFisZYcI5Rf0J7fojiUNstk4O69jjmSMWuyBwVzod9ZCmu7p/bLzwQRuQ@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGMyIz/8W3tBAJ260NHOLV9JRl/tXlaVWSYidxA1JG5iS5DIBgk
 5KBAXQqm36iO3iRZWNczLyCTlIFcYvVSuT44g2s0lgdMAgC1Ij2/VABMHOrTHTzdCs7HYZYEa3a
 dK2PALytDraAtkqy1HF9IGw4oq7FLovc=
X-Gm-Gg: AZFdTZeyWFaZ4hc3kcRHrR6Wlv2vJHfG41t+AoNBv/K7N+RVw+2c2xeuqCrY4l7mC59
 byho3zqsWxaOExZ/mpTzlMQ89kA0kuKlML4cp5hNk3YR6cXaHgfMiGUIpaJdTfjqV4LkLgTIj9E
 tvOktKqLS0opzhiZOcfuesItgeEbpJglJH4wc1litdvhX7ViLA+11Y15dv7JeGL8iyIf2H2aQB0
 HqFjY3THTGUk7GOhR31PX1ssMmZ/7MIpUH9G59E5Xzozn/y10rVYp5ZG5nFGJMgZ2Y8PhuBdT+0
 zJgvDVK6AX1eDTGh9XmlsDBPSit1VEm1lNnb/F/Voa19jhpWqOj+LY11f4uulDqiLlxVV80jNGu
 VjFIFX0LvXhdAfJnaJv4+QCcTHMsu8kUwlR3N3fb9InXDM8G5lHSURGJhLvIY9gMVNwMe9jPE3i
 11JPkGLPIU+mo=
X-Received: by 2002:a05:6808:308c:b0:571:dd6a:378f with SMTP id
 5614622812f47-582733d6247mr1835706b6e.62.1797539968981; Thu, 17 Dec 2026
 12:39:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213194302.42173-1-meghasri.devineni@gmail.com>
 <ccefe090-27cd-418a-bdcd-5c721472f8c3@amd.com>
 <38b7dd5f-727e-45eb-af77-7a68c532ac2c@amd.com>
 <582d4625-a5a9-4c6a-bfbb-c1b48bd046c4@amd.com>
 <4503839c-3e92-4d54-b551-2ec4b32cbd39@amd.com>
 <efb44f13-883e-4622-82a2-dc5a25850964@amd.com>
In-Reply-To: <efb44f13-883e-4622-82a2-dc5a25850964@amd.com>
From: MSS <meghasri.devineni@gmail.com>
Date: Thu, 17 Dec 2026 12:39:16 -0800
X-Gm-Features: Aa3M54rJhT8TdtoX7dWawoSYfifkxaLGsdfrUxuNrrnV1zBcR3xhjBZBFZsLbmo
Message-ID: <CA+G9uUYMtyPz6woox5Fhf7TsK2EEL3oFsw8uEzLvzMcnrh_8SQ@mail.gmail.com>
Subject: Re: [PATCH 0/3] drm/amdkfd: add a secondary local memory pool on APUs
To: "Kuehling, Felix" <felix.kuehling@amd.com>
Cc: Mario Limonciello <mario.limonciello@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 amd-gfx@lists.freedesktop.org, Alex Deucher <alexander.deucher@amd.com>
Content-Type: multipart/alternative; boundary="0000000000005221080662da633b"
X-Mailman-Approved-At: Fri, 18 Dec 2026 09:08:53 +0000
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000005221080662da633b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Felix,

Thank you for reviewing! My first prototype did what you suggest: it
allocated those blocks with KFD_IOC_ALLOC_MEM_FLAGS_GTT(
https://github.com/ROCm/rocm-systems/pull/18174). It works on current
kernels. Qwen3.5-122B loads fully on the GPU, with 61.9 GiB in the
carve-out and 17.4 GiB in GTT. One issue: when GTT is larger than the
carve-out (apu_prefer_gtt), KFD places VRAM-flag BOs in GTT, so user mode
cannot reach the carve-out at all. That is why I proposed the secondary
pool.

After Christian's and Mario's feedback, I tried another way: allocate
device memory through the render node (GEM_CREATE with VM_ALWAYS_VALID,
domain VRAM|GTT) and use KFD only for queues. I have a prototype of that
too, and it also works on 6.17.

Questions:

1. For the overflow blocks, do you prefer GTT BOs or userptr BOs? userptr
avoids the TTM limit (31 GiB here, the default half of RAM). But the pages
stay pageable. Is that OK for model weights that the GPU reads all the time=
?

2. @Mario Limonciello <mario.limonciello@amd.com>  the render node path
loses IPC for all device memory, because per-VM BOs cannot be exported. Is
the KFD GTT path acceptable to you
   for gfx1151, or do you still prefer the render node?

Thanks,
Satya

On Wed, 16 Dec 2026 at 07:52, Kuehling, Felix <felix.kuehling@amd.com>
wrote:

> On 2026-12-15 09:07, Mario Limonciello wrote:
> >
> >
> > On 12/15/26 02:39, Christian K=C3=B6nig wrote:
> >> On 12/14/26 15:33, Mario Limonciello wrote:
> >>> On 12/14/26 05:13, Christian K=C3=B6nig wrote:
> >>>> On 12/13/26 20:42, Satya Devineni wrote:
> >>>>> On APUs, KFD local memory is either the VRAM carve-out or GTT,
> >>>>> whichever
> >>>>> is larger. A compute buffer cannot use the other one.
> >>>>
> >>>> Yes it can, over allocation of a pool is perfectly supported by the
> >>>> kernel but intentionally blocked for KFD.
> >>>>
> >>>>> Large language
> >>>>> model weights often do not fit in either pool alone. Example:
> >>>>> Strix Halo
> >>>>> (gfx1151) with a 64 GiB carve-out and 31 GiB of GTT. llama.cpp's HI=
P
> >>>>> backend puts the weights of Qwen3.5-122B (Q4_K_XL) in one 71 GiB
> >>>>> allocation. It fits in neither pool, so layers go to the CPU. The
> >>>>> same
> >>>>> model loads fully on the GPU with Vulkan, and with HIP on Windows,
> >>>>> because those use both pools.
> >>>>>
> >>>>> This series exposes the smaller pool as a secondary local memory
> >>>>> pool.
> >>>>> User mode selects it explicitly:
> >>>>
> >>>> Absolutely clear NAK to such hacks.
> >>>>
> >>>> If you don't want the over allocation be blocked on KFD then
> >>>> disable that instead.
> >>>>
> >>>> Regards,
> >>>> Christian.
> >>>
> >>> I don't think it's just about overallocation of the pool. Userspace
> >>> needs to know how much is really available.
> >>
> >> It does, we have well defined DRM render node interfaces for that.
> >>
> >> So you can query things like the size and usage of the VRAM and GTT
> >> pools and on allocation time even specify VRAM|GTT as flags for the
> >> allocation and the kernel will do exactly what expected here.
> >>
> >> The problem is that KFD came up with their own interfaces and memory
> >> allocation model which roughly matches the model used on Windows
> >> instead of that used on Linux.
> >>
> >> But that memory management model on Windows is running into the exact
> >> those issues now and on Linux we are in the process to completely
> >> deprecate the KFD interfaces.
> >>
> >> So yes the kernel driver can perfectly do all of that already, it's
> >> just that ROCm doesn't make use of it.
> >
> > Got it.  This series should totally be discarded then.
> >
> >>
> >>> If you have a 192GB system and configure carveout to 32GB then what
> >>> will happen is that you get 160GB system memory.  This would mean
> >>> that KFD advertises from the 160GB pool (we have a path that offers
> >>> the bigger of GTT or carveout for APUs).
> >>>
> >>> Userspace would think it needs to work from that pool, since KFD
> >>> wouldn't spill over to the 32GB, so you'll be limited to what those
> >>> models could load.
> >>>
> >>> Satya and I did talk about this and it doesn't seem to be only a
> >>> kernel change to offer the bigger pool.  ROCm userspace shouldn't be
> >>> trying to make the bigger one shot allocation in the first place.
> >>> It should do smaller chunks like Vulkan does.
> >>
> >> Yes that is also a problem. The issue is simply that ROCm doesn't
> >> know which resources might be exporter to other drivers and therefore
> >> need to be backed by a single allocation.
> >>
> >> All of this is currently WIP and driven by Jenny kernel interface
> >> unification project.
> >
> > Ah, I didn't realize there was something like that going on.  If the
> > render node has everything needed why does rocr-runtime still talk to
> > kfd?  I would think just pure userspace changes switching that to
> > render nodes would work.
>
> I don't see why you need a secondary VRAM pool in the first place. The
> existing KFD API can already allocate GTT BOs. Or create userptr BOs or
> SVM mappings, which is the preferred way to map system memory without
> running into the TTM pages limit.
>
> Regards,
>    Felix
>
>
> >
> >>
> >> Regards,
> >> Christian.
> >>
> >>>
> >>>>
> >>>>>
> >>>>> - The topology reports it as a separate memory bank with a new heap
> >>>>>     type, HSA_MEM_HEAP_TYPE_LOCAL_SECONDARY (8).
> >>>>> - KFD_IOC_ALLOC_MEM_FLAGS_LOCAL_SECONDARY, together with
> >>>>>     KFD_IOC_ALLOC_MEM_FLAGS_VRAM, places a BO in it.
> >>>>> - AMDKFD_IOC_AVAILABLE_MEMORY reports its free memory when
> >>>>>     KFD_IOC_AVAILABLE_MEMORY_LOCAL_SECONDARY is set in the former p=
ad
> >>>>>     field.
> >>>>> - The KFD ioctl version becomes 1.26.
> >>>>>
> >>>>> Patches 1 and 2 prepare the accounting, with no functional change. =
A
> >>>>> VRAM-flag BO is charged by the domain it is placed in, and that
> >>>>> domain
> >>>>> is recorded in the BO. Patch 3 adds the pool.
> >>>>>
> >>>>> Design choices:
> >>>>>
> >>>>> - The primary pool does not change. Old user mode sees the same ban=
k
> >>>>>     sizes, the same free memory and the same gpu_id as before. It
> >>>>> ignores
> >>>>>     the new bank.
> >>>>> - There is no automatic fallback between pools. Allocations
> >>>>> without the
> >>>>>     new flag are placed as before.
> >>>>> - One BO is still in one pool. User mode splits a large allocation
> >>>>> into
> >>>>>     several BOs and fills the primary pool first, then the
> >>>>> secondary pool.
> >>>>>
> >>>>> User mode: libhsakmt.
> >>>>> - Split large allocations:
> >>>>> https://github.com/ROCm/rocm-systems/pull/18260
> >>>>> - Use the secondary pool:
> >>>>> https://github.com/ROCm/rocm-systems/pull/18301
> >>>>>
> >>>>> Tested on Strix Halo (gfx1151) with a 64 GiB carve-out (secondary
> >>>>> pool
> >>>>> =3D GTT) and with a 32 GiB carve-out (GTT is the primary pool,
> >>>>> secondary
> >>>>> pool =3D VRAM):
> >>>>>
> >>>>> - A standalone ioctl test covers topology, free memory, allocation =
in
> >>>>>     each pool, invalid flag combinations and accounting after free.
> >>>>> - kfdtest KFDMemoryTest.*: same results as without the series
> >>>>>     (FlatScratchAccess fails on this system with or without it).
> >>>>> - With the libhsakmt changes: single allocations up to 90 GiB (64 G=
iB
> >>>>>     carve-out) and up to 74 GiB (32 GiB carve-out), with data
> >>>>> checked.
> >>>>>     HIP IPC of a BO in the secondary pool works. Several llama.cpp
> >>>>> models
> >>>>>     load at the same time, across both pools.
> >>>>> - Stock ROCm 7.2.1 user mode on the patched kernel reports the same
> >>>>>     memory as on an unpatched kernel.
> >>>>>
> >>>>> Mario Limonciello (2):
> >>>>>     drm/amdkfd: charge VRAM allocations by the domain they are
> >>>>> placed in
> >>>>>     drm/amdkfd: factor out the BO create flags for VRAM allocations
> >>>>>
> >>>>> Satya Devineni (1):
> >>>>>     drm/amdkfd: add a secondary local memory pool on APUs
> >>>>>
> >>>>>    drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c    |  32 ++-
> >>>>>    drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h    |   5 +
> >>>>>    .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 242
> >>>>> ++++++++++++++----
> >>>>>    drivers/gpu/drm/amd/amdkfd/kfd_chardev.c      |  24 +-
> >>>>>    drivers/gpu/drm/amd/amdkfd/kfd_crat.c         |  19 ++
> >>>>>    .../gpu/drm/amd/include/kgd_kfd_interface.h   |   1 +
> >>>>>    include/uapi/linux/kfd_ioctl.h                |  12 +-
> >>>>>    include/uapi/linux/kfd_sysfs.h                |   5 +
> >>>>>    8 files changed, 281 insertions(+), 59 deletions(-)
> >>>>>
> >>>>>
> >>>>> base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
> >>>>> --
> >>>>> 2.43.0
> >>>>>
> >>>>
> >>>
> >>
> >
>

--0000000000005221080662da633b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Felix,<br><br>Thank you for reviewing! My first prototy=
pe did what you suggest: it allocated those blocks with KFD_IOC_ALLOC_MEM_F=
LAGS_GTT(<a href=3D"https://github.com/ROCm/rocm-systems/pull/18174">https:=
//github.com/ROCm/rocm-systems/pull/18174</a>). It works on current kernels=
. Qwen3.5-122B loads fully on the GPU, with 61.9 GiB in the carve-out and 1=
7.4 GiB in GTT. One issue: when GTT is larger than the carve-out (apu_prefe=
r_gtt), KFD places VRAM-flag BOs in GTT, so user mode cannot reach the carv=
e-out at all. That is why I proposed the secondary pool.<br><br>After Chris=
tian&#39;s and Mario&#39;s feedback, I tried another way: allocate device m=
emory through the render node (GEM_CREATE with VM_ALWAYS_VALID,<br>domain V=
RAM|GTT) and use KFD only for queues. I have a prototype of that too, and i=
t also works on 6.17.<br><br>Questions:<br><br>1. For the overflow blocks, =
do you prefer GTT BOs or userptr BOs? userptr avoids the TTM limit (31 GiB =
here, the default half of RAM). But the pages stay pageable. Is that OK for=
 model weights that the GPU reads all the time?<br><br>2.=C2=A0<a class=3D"=
gmail_plusreply" id=3D"plusReplyChip-1" href=3D"mailto:mario.limonciello@am=
d.com" tabindex=3D"-1">@Mario Limonciello</a>=C2=A0=C2=A0the render node pa=
th loses IPC for all device memory, because per-VM BOs cannot be exported. =
Is the KFD GTT path acceptable to you<br>=C2=A0 =C2=A0for gfx1151, or do yo=
u still prefer the render node?<br><br>Thanks,<br>Satya</div><br><div class=
=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr=
">On Wed, 16 Dec 2026 at 07:52, Kuehling, Felix &lt;<a href=3D"mailto:felix=
.kuehling@amd.com">felix.kuehling@amd.com</a>&gt; wrote:<br></div><blockquo=
te class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px =
solid rgb(204,204,204);padding-left:1ex">On 2026-12-15 09:07, Mario Limonci=
ello wrote:<br>
&gt;<br>
&gt;<br>
&gt; On 12/15/26 02:39, Christian K=C3=B6nig wrote:<br>
&gt;&gt; On 12/14/26 15:33, Mario Limonciello wrote:<br>
&gt;&gt;&gt; On 12/14/26 05:13, Christian K=C3=B6nig wrote:<br>
&gt;&gt;&gt;&gt; On 12/13/26 20:42, Satya Devineni wrote:<br>
&gt;&gt;&gt;&gt;&gt; On APUs, KFD local memory is either the VRAM carve-out=
 or GTT, <br>
&gt;&gt;&gt;&gt;&gt; whichever<br>
&gt;&gt;&gt;&gt;&gt; is larger. A compute buffer cannot use the other one.<=
br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; Yes it can, over allocation of a pool is perfectly support=
ed by the <br>
&gt;&gt;&gt;&gt; kernel but intentionally blocked for KFD.<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; Large language<br>
&gt;&gt;&gt;&gt;&gt; model weights often do not fit in either pool alone. E=
xample: <br>
&gt;&gt;&gt;&gt;&gt; Strix Halo<br>
&gt;&gt;&gt;&gt;&gt; (gfx1151) with a 64 GiB carve-out and 31 GiB of GTT. l=
lama.cpp&#39;s HIP<br>
&gt;&gt;&gt;&gt;&gt; backend puts the weights of Qwen3.5-122B (Q4_K_XL) in =
one 71 GiB<br>
&gt;&gt;&gt;&gt;&gt; allocation. It fits in neither pool, so layers go to t=
he CPU. The <br>
&gt;&gt;&gt;&gt;&gt; same<br>
&gt;&gt;&gt;&gt;&gt; model loads fully on the GPU with Vulkan, and with HIP=
 on Windows,<br>
&gt;&gt;&gt;&gt;&gt; because those use both pools.<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; This series exposes the smaller pool as a secondary lo=
cal memory <br>
&gt;&gt;&gt;&gt;&gt; pool.<br>
&gt;&gt;&gt;&gt;&gt; User mode selects it explicitly:<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; Absolutely clear NAK to such hacks.<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; If you don&#39;t want the over allocation be blocked on KF=
D then <br>
&gt;&gt;&gt;&gt; disable that instead.<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; Regards,<br>
&gt;&gt;&gt;&gt; Christian.<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; I don&#39;t think it&#39;s just about overallocation of the po=
ol. Userspace <br>
&gt;&gt;&gt; needs to know how much is really available.<br>
&gt;&gt;<br>
&gt;&gt; It does, we have well defined DRM render node interfaces for that.=
<br>
&gt;&gt;<br>
&gt;&gt; So you can query things like the size and usage of the VRAM and GT=
T <br>
&gt;&gt; pools and on allocation time even specify VRAM|GTT as flags for th=
e <br>
&gt;&gt; allocation and the kernel will do exactly what expected here.<br>
&gt;&gt;<br>
&gt;&gt; The problem is that KFD came up with their own interfaces and memo=
ry <br>
&gt;&gt; allocation model which roughly matches the model used on Windows <=
br>
&gt;&gt; instead of that used on Linux.<br>
&gt;&gt;<br>
&gt;&gt; But that memory management model on Windows is running into the ex=
act <br>
&gt;&gt; those issues now and on Linux we are in the process to completely =
<br>
&gt;&gt; deprecate the KFD interfaces.<br>
&gt;&gt;<br>
&gt;&gt; So yes the kernel driver can perfectly do all of that already, it&=
#39;s <br>
&gt;&gt; just that ROCm doesn&#39;t make use of it.<br>
&gt;<br>
&gt; Got it.=C2=A0 This series should totally be discarded then.<br>
&gt;<br>
&gt;&gt;<br>
&gt;&gt;&gt; If you have a 192GB system and configure carveout to 32GB then=
 what <br>
&gt;&gt;&gt; will happen is that you get 160GB system memory.=C2=A0 This wo=
uld mean <br>
&gt;&gt;&gt; that KFD advertises from the 160GB pool (we have a path that o=
ffers <br>
&gt;&gt;&gt; the bigger of GTT or carveout for APUs).<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Userspace would think it needs to work from that pool, since K=
FD <br>
&gt;&gt;&gt; wouldn&#39;t spill over to the 32GB, so you&#39;ll be limited =
to what those <br>
&gt;&gt;&gt; models could load.<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Satya and I did talk about this and it doesn&#39;t seem to be =
only a <br>
&gt;&gt;&gt; kernel change to offer the bigger pool.=C2=A0 ROCm userspace s=
houldn&#39;t be <br>
&gt;&gt;&gt; trying to make the bigger one shot allocation in the first pla=
ce.=C2=A0 <br>
&gt;&gt;&gt; It should do smaller chunks like Vulkan does.<br>
&gt;&gt;<br>
&gt;&gt; Yes that is also a problem. The issue is simply that ROCm doesn&#3=
9;t <br>
&gt;&gt; know which resources might be exporter to other drivers and theref=
ore <br>
&gt;&gt; need to be backed by a single allocation.<br>
&gt;&gt;<br>
&gt;&gt; All of this is currently WIP and driven by Jenny kernel interface =
<br>
&gt;&gt; unification project.<br>
&gt;<br>
&gt; Ah, I didn&#39;t realize there was something like that going on.=C2=A0=
 If the <br>
&gt; render node has everything needed why does rocr-runtime still talk to =
<br>
&gt; kfd?=C2=A0 I would think just pure userspace changes switching that to=
 <br>
&gt; render nodes would work.<br>
<br>
I don&#39;t see why you need a secondary VRAM pool in the first place. The =
<br>
existing KFD API can already allocate GTT BOs. Or create userptr BOs or <br=
>
SVM mappings, which is the preferred way to map system memory without <br>
running into the TTM pages limit.<br>
<br>
Regards,<br>
=C2=A0=C2=A0 Felix<br>
<br>
<br>
&gt;<br>
&gt;&gt;<br>
&gt;&gt; Regards,<br>
&gt;&gt; Christian.<br>
&gt;&gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; - The topology reports it as a separate memory bank wi=
th a new heap<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0=C2=A0=C2=A0 type, HSA_MEM_HEAP_TYPE_LOCAL_SECON=
DARY (8).<br>
&gt;&gt;&gt;&gt;&gt; - KFD_IOC_ALLOC_MEM_FLAGS_LOCAL_SECONDARY, together wi=
th<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0=C2=A0=C2=A0 KFD_IOC_ALLOC_MEM_FLAGS_VRAM, place=
s a BO in it.<br>
&gt;&gt;&gt;&gt;&gt; - AMDKFD_IOC_AVAILABLE_MEMORY reports its free memory =
when<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0=C2=A0=C2=A0 KFD_IOC_AVAILABLE_MEMORY_LOCAL_SECO=
NDARY is set in the former pad<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0=C2=A0=C2=A0 field.<br>
&gt;&gt;&gt;&gt;&gt; - The KFD ioctl version becomes 1.26.<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; Patches 1 and 2 prepare the accounting, with no functi=
onal change. A<br>
&gt;&gt;&gt;&gt;&gt; VRAM-flag BO is charged by the domain it is placed in,=
 and that <br>
&gt;&gt;&gt;&gt;&gt; domain<br>
&gt;&gt;&gt;&gt;&gt; is recorded in the BO. Patch 3 adds the pool.<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; Design choices:<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; - The primary pool does not change. Old user mode sees=
 the same bank<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0=C2=A0=C2=A0 sizes, the same free memory and the=
 same gpu_id as before. It <br>
&gt;&gt;&gt;&gt;&gt; ignores<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0=C2=A0=C2=A0 the new bank.<br>
&gt;&gt;&gt;&gt;&gt; - There is no automatic fallback between pools. Alloca=
tions <br>
&gt;&gt;&gt;&gt;&gt; without the<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0=C2=A0=C2=A0 new flag are placed as before.<br>
&gt;&gt;&gt;&gt;&gt; - One BO is still in one pool. User mode splits a larg=
e allocation <br>
&gt;&gt;&gt;&gt;&gt; into<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0=C2=A0=C2=A0 several BOs and fills the primary p=
ool first, then the <br>
&gt;&gt;&gt;&gt;&gt; secondary pool.<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; User mode: libhsakmt.<br>
&gt;&gt;&gt;&gt;&gt; - Split large allocations: <br>
&gt;&gt;&gt;&gt;&gt; <a href=3D"https://github.com/ROCm/rocm-systems/pull/1=
8260" rel=3D"noreferrer" target=3D"_blank">https://github.com/ROCm/rocm-sys=
tems/pull/18260</a><br>
&gt;&gt;&gt;&gt;&gt; - Use the secondary pool: <br>
&gt;&gt;&gt;&gt;&gt; <a href=3D"https://github.com/ROCm/rocm-systems/pull/1=
8301" rel=3D"noreferrer" target=3D"_blank">https://github.com/ROCm/rocm-sys=
tems/pull/18301</a><br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; Tested on Strix Halo (gfx1151) with a 64 GiB carve-out=
 (secondary <br>
&gt;&gt;&gt;&gt;&gt; pool<br>
&gt;&gt;&gt;&gt;&gt; =3D GTT) and with a 32 GiB carve-out (GTT is the prima=
ry pool, <br>
&gt;&gt;&gt;&gt;&gt; secondary<br>
&gt;&gt;&gt;&gt;&gt; pool =3D VRAM):<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; - A standalone ioctl test covers topology, free memory=
, allocation in<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0=C2=A0=C2=A0 each pool, invalid flag combination=
s and accounting after free.<br>
&gt;&gt;&gt;&gt;&gt; - kfdtest KFDMemoryTest.*: same results as without the=
 series<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0=C2=A0=C2=A0 (FlatScratchAccess fails on this sy=
stem with or without it).<br>
&gt;&gt;&gt;&gt;&gt; - With the libhsakmt changes: single allocations up to=
 90 GiB (64 GiB<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0=C2=A0=C2=A0 carve-out) and up to 74 GiB (32 GiB=
 carve-out), with data <br>
&gt;&gt;&gt;&gt;&gt; checked.<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0=C2=A0=C2=A0 HIP IPC of a BO in the secondary po=
ol works. Several llama.cpp <br>
&gt;&gt;&gt;&gt;&gt; models<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0=C2=A0=C2=A0 load at the same time, across both =
pools.<br>
&gt;&gt;&gt;&gt;&gt; - Stock ROCm 7.2.1 user mode on the patched kernel rep=
orts the same<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0=C2=A0=C2=A0 memory as on an unpatched kernel.<b=
r>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; Mario Limonciello (2):<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0=C2=A0=C2=A0 drm/amdkfd: charge VRAM allocations=
 by the domain they are <br>
&gt;&gt;&gt;&gt;&gt; placed in<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0=C2=A0=C2=A0 drm/amdkfd: factor out the BO creat=
e flags for VRAM allocations<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; Satya Devineni (1):<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0=C2=A0=C2=A0 drm/amdkfd: add a secondary local m=
emory pool on APUs<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0=C2=A0 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.=
c=C2=A0=C2=A0=C2=A0 |=C2=A0 32 ++-<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0=C2=A0 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.=
h=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 5 +<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0=C2=A0 .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuv=
m.c=C2=A0 | 242 <br>
&gt;&gt;&gt;&gt;&gt; ++++++++++++++----<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0=C2=A0 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 24 +-<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0=C2=A0 drivers/gpu/drm/amd/amdkfd/kfd_crat.c=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 19 ++<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0=C2=A0 .../gpu/drm/amd/include/kgd_kfd_interface=
.h=C2=A0=C2=A0 |=C2=A0=C2=A0 1 +<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0=C2=A0 include/uapi/linux/kfd_ioctl.h=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 |=C2=A0 12 +-<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0=C2=A0 include/uapi/linux/kfd_sysfs.h=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 |=C2=A0=C2=A0 5 +<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0=C2=A0 8 files changed, 281 insertions(+), 59 de=
letions(-)<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9<=
br>
&gt;&gt;&gt;&gt;&gt; -- <br>
&gt;&gt;&gt;&gt;&gt; 2.43.0<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;<br>
&gt;<br>
</blockquote></div>

--0000000000005221080662da633b--
