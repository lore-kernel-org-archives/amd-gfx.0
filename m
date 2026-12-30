Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF52606A31F
	for <amd-gfx@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YI1qyTC9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7BEB710EC35;
	Sat,  2 Jan 2027 10:51:37 +0000 (UTC)
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com
 [209.85.161.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C246310E073
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 11:57:27 +0000 (UTC)
Received: by mail-oo1-f49.google.com with SMTP id
 006d021491bc7-732af8e9c59so3737792eaf.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 03:57:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798631847; cv=none;
 d=google.com; s=arc-20260327;
 b=UpA2xefLFDaQnJgORGKETizapYVCIloKs/ahhXF4c6iRyMnSsLgYT0E4Y69IpX3/jy
 d7AZQ3+iKR8xhZVPeIgaDW7sJYBNR7LGgqHY6eIbgQ+gl3WhpFiwuA6esVYBSUUcoo1o
 qX65i77hiDcT4U1v9msMLexBZku9pbIxN90zr6vLlYt837x/Z83k/vFT3ikObkPeSXDM
 JvoRKrwyXSB6XTwOtfc498gxrunLY3A5HYoIX4m62Q3eMLo5PdtIjArQFQLd3o13n0AI
 zETFZ/wBS+lOUhotKm+rjeo0yRMEhXog0gMEn/AzAJXc+pMGdyzSu2XdAB5ztTJAW0A/
 fnUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=2Uz17WEiXpmaYDZH+dZ6J8IbAYUl9PN+9kNLbBAgme8=;
 fh=/pAmlJ2+0bTZjReaOaxWIwfgw0KkOQLgqrD8YxErewU=;
 b=WR5n1idDRCxOyGbYf/j7ft1wG4vW5X5mRCKvmqGsUeyv74aqlWf6f1czeKSeerYUKg
 lXi+PxzKEOHqca74u4nFf/4g+5eDTwA6rH4zUOdcPqYN6l5+Ev+eEdNzSLtZ0AgMrwm7
 OetEXk5TOMcC1ACdiSWH9aVPEzCfjvTnAEDWw7JMAEk8mh3+JNfUB6I3KnSZz/ErW+98
 w4+x4nzKb+uwqhQQ+UHlGc2D2KkLKA5c6+jZh1fvhXiE5cHkfFHjpoFz6FP0UQPqYocM
 nkzcyEZPPtwwAnCtECPaiFVjDhsdXSpkxtyYzb6wBA1yZ9qSk8CqRFB1rdaM4fzDbRAV
 GLDw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798631847; x=1799236647; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=2Uz17WEiXpmaYDZH+dZ6J8IbAYUl9PN+9kNLbBAgme8=;
 b=YI1qyTC9qlPLiJLfJ1tlxTvOfVlOw+iCCLcIHZBM/Z/5alNxZcCQ8pGVTwQ8iaifOP
 +w0RkcL+MnfSh+Ls2mdMyLQpCsSMHPbH6omlv3jR/KbVFvrTJvQRo//GWRFQmM4VBReq
 1jjj8fyiwa4da7ypt/oaTJn9jz911Km3L19ePfPdXWzT83zTlnPNg5ggRYgyfbyHiIMz
 MPgZeZyZMyjiTpwPqZcrIN+gKSUf/q47PFfVaQ9gQ1EZn1SbpHZh3S8YRy4ku41KIsxN
 87hKHxO30m9uKxjq2uqwB8CXzx+pAnZgS9S8oZUz0D6DaciplK9+yIju4KAQ98iau+8q
 4C2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798631847; x=1799236647;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=2Uz17WEiXpmaYDZH+dZ6J8IbAYUl9PN+9kNLbBAgme8=;
 b=WM7KB0HrFxmMG/fN+ZnjY/OM/PPPeIFTv9tq3OtCfOClf5eIVCcyi0Jp10uhpFVPLb
 VmPL2DnHZNMi5Bk8qA2JBBnfPbwIztJt9wbcDohojgsEo1Wzo9ybEcX63qy4WFCaFz+h
 /DYRhPUhRus5omPZPJiZxnfyiQy2jDeL6cGfqvfJ/3I0Tu2dZTB88KZBXZHzHcIS41ca
 N33nxzlMM6cSsjfplIr82TacAC0vowIz2JGBnlV7e46CXL9TPLrOd9cMcuMQJSmQ3ep2
 saotlCAcMdrSKmpMGJcdmljOLpC6WjoilASU5K4abIDa0m7zSlxIJuhPhCu/Mc9PRZSr
 lR5Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFGFWEBODqHjINdItjqBmOYmvBp/r8RMi5oLASETyUhaUxRH6UOaYc4q6QzPpLXzKe/PGQYnVoD@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFCKcC2IiHWThTeGpqIhENNZnKFVJc5+drdlUcY/5t0xgVth+4T
 /n576K0TxnYhjiHdP/ak2GvQd48bubMhpt788tBljgUp1VUhTHHscIcek6YljsiJMrsMdAO/aSu
 932jK8tJFskuDGdprtgzJB6S7sKVD15LCLAxUcObrKg==
X-Gm-Gg: AZFdTZe5ENxQYLQJE//3Maox+dYvqDn5VmKCPSJlXzqLKMFEhEzu+6qdND/YWaJsAb3
 CKCMTY6MD2SJJv8E7d5J6JDOnA6v0rLftOduiDq1RAxj86yp0i5KcwkBxgk43O/friPaexIlr6y
 bqLIA0uWrlvc4yDmXyDIFlgom5L+uzsW5ihOqCm1mO6u6K8UyHbLOUSnnWRVtuB2TTTIYzOi5Er
 cZvwk7O1l1dH/rRRaduAAJtZ6b6hxIGBSk8J+FW282R0250mcn9DV87ltisT/GQDG6sXVh0/2vK
 zoTTpkowF+lGBM0BAv0Xt9bnacj93SmH5fefCNmIOwuugPaphKRLDzQqdECUkPAynG6rwXvMTHv
 ndVR5YpbAEN+ZS6gRywI9uHVsdf1NPGACQz6fqBULmLMhnOcwz8U+Qfo=
X-Received: by 2002:a05:6820:c44d:10b0:73a:eccd:d846 with SMTP id
 006d021491bc7-73aeccdddf8mr14961367eaf.32.1798631846790; Wed, 30 Dec 2026
 03:57:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CA+JtMhHMmp7A8SriH-_GT_YduhunJTWrQotgbh0dopO2dvfDzA@mail.gmail.com>
 <0e1a31ea-fc80-4cd9-9bc7-87e0eafd780a@arm.com>
 <CA+JtMhERv8OT_enxWdSQQ_fmBR+t1koohw1E9vwBk80dMY2PNQ@mail.gmail.com>
In-Reply-To: <CA+JtMhERv8OT_enxWdSQQ_fmBR+t1koohw1E9vwBk80dMY2PNQ@mail.gmail.com>
From: Jorge Corte-Real Palma Dias <jorge.palmadias@gmail.com>
Date: Wed, 30 Dec 2026 11:56:50 +0000
X-Gm-Features: Aa3M54pCDNcc62IKOpZmHKEke_q4naGa0JIHQY1YPh3vpbPnQ2aTQXzit3Z5ygs
Message-ID: <CA+JtMhEAN87DGB-sayCRovub6MS7PBN-SDwXRadrCWB3410PhA@mail.gmail.com>
Subject: Re: [BUG] iommu/iova: millisecond IRQ latency after AMD GPU workloads
To: Robin Murphy <robin.murphy@arm.com>
Cc: iommu@lists.linux.dev, joro@8bytes.org, riel@surriel.com, 
 amd-gfx@lists.freedesktop.org, Felix.Kuehling@amd.com, Philip.Yang@amd.com
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:51:37 +0000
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Robin, hi Felix and Philip,

Following up on Robin's suggestion to look at the GPU mapping pattern,
I collected additional traces on the updated kernel. I'm adding amd-gfx
because the results involve both KFD SVM restoration and large IOVA
allocations in the desktop graphics path.

The practical problem is still desktop responsiveness: during the
tests I observed choppy desktop animations and disrupted video
playback. The traces show IRQ delays of up to 154 ms overlapping IOVA
allocations in KWin. Similar delays also occurred after the compute
process had exited.

For the people added to the thread, the original report and discussion
are here:

https://lore-kernel.gnuweeb.org/linux-iommu/CA%2BJtMhHMmp7A8SriH-_GT_YduhunJTWrQotgbh0dopO2dvfDzA%40mail.gmail.com/T/

System and workload
-------------------

- Ryzen 7 5800X, 32 GiB RAM, RX 7900 XTX (gfx1100, 24 GiB VRAM).
- Manjaro kernel 7.4.0-1-MANJARO, AMD IOMMU in translated DMA-FQ mode,
  4 KiB IOVA granule. The GPU is alone in its IOMMU group; desktop
  graphics and compute share its domain.
- ROCm 10.2, with libamdhip64 7.17.0 and libhsa-runtime64 1.21.0
  actually loaded. rocminfo reported XNACK disabled.
- KDE Plasma/Wayland, with KWin using the same GPU.

The main workload was Strata running Qwen3.8-Flash-Next IQ3_XXS. It
allocated a 512k-cell KV capacity, including 4.78 GiB of pinned host
memory. The three test prompts were 27, 1,948 and 8,491 tokens: the
512k capacity was not filled by these requests.

I tested my locally built engine 0.1.75.2, from a checkout at
209be8e61 with local changes, and a separately extracted 0.1.98 engine
from the v0.2.46 release. Both used the same system ROCm libraries.
The newer engine still showed the problem; this was not a test of the
complete distributed application and bundled runtime.

For these 512k runs, HSA_USERPTR_FOR_PAGED_MEM=0 and
GPU_PINNED_MIN_XFER_SIZE=1000000 were set. In the table below, "default"
means HSA_SVM_FOR_PAGED_MEM was unset; the other runs set it to 0.

Depending on the run, minimum MemAvailable was 2.26-3.59 GiB and
minimum free VRAM was 0.13-0.22 GiB. Swap I/O was observed.

Desktop impact and individual latency events
--------------------------------------------

During the 0.1.98 run with HSA_SVM_FOR_PAGED_MEM=0, a KWin compositor
thread made an IOVA allocation for 7,710 pages. The alloc_iova()
entry-to-return time was 160.187 ms. A timerlat sample on the CPU where
the call entered recorded a 154.130 ms IRQ delay overlapping the call.
The caller stack included amdgpu_bo_move, dma_buf_map_attachment and
dma_map_sgtable.

In the 0.1.98 run with the SVM setting unset, a 7,710-page allocation
on the same compositor path took 103.601 ms. It overlapped a 102.278 ms
timer IRQ delay, 11.467 seconds after the engine had exited.

My observations of video and animation stutter were recorded only to
the nearest minute, so I cannot match an individual visible stutter to
a particular timerlat event.

Results across the 512k runs
----------------------------

The first count below is the total number of one-page
alloc_iova_fast() calls in the GPU domain during each capture, including
other tasks and the post-exit period. It is not a count of distinct
live mappings. IRQ values are maxima in milliseconds.

                                      IRQ max       IRQ max
Engine    SVM       1-page calls      while alive   after exit
0.1.75.2  default   31,300,940        77.963        59.295
0.1.75.2  0          5,850,537       122.908         0.970
0.1.98    default   27,697,417        93.574       102.278
0.1.98    0          6,078,323       154.130        91.472

Setting HSA_SVM_FOR_PAGED_MEM=0 was associated with fewer one-page
calls, but did not eliminate SVM restoration or the large latencies.
These are sequential single runs with different initial cache states,
so the table is not a controlled performance ranking.

Origin of the one-page calls
----------------------------

I made one additional instrumented run of the installed engine with
HSA_SVM_FOR_PAGED_MEM unset. Of 27,587,866 one-page
alloc_iova_fast() calls in the GPU domain:

- 25,277,188 were nested in SVM validation during
  svm_range_restore_work(). Only 4,547 of those entered alloc_iova(),
  consistent with most being served from the cache.
- Validation under hipHostMalloc accounted for 1,685,781 fast calls,
  including 150,765 entries into alloc_iova().
- Validation under hipHostRegister accounted for 527,394 fast calls,
  including 392,479 entries into alloc_iova(). The observed host
  registration was for 2,160,204,800 bytes.

Thus, in this run, restoration dominated the number of one-page fast
calls, while initial host registration accounted for a much larger
share of the calls reaching alloc_iova(). The trace does not establish
how many pages actually needed revalidation or identify every page's
owner.

Retention and smaller controls
------------------------------

In the 0.1.98 run with the SVM setting unset, a post-exit walk found
2,668,230 IOVA tree nodes, including 2,631,504 single-page ranges.
About 80 seconds later, 2,502,154 addresses read from the depot were
found in the subsequent tree walk. These readings were not atomic.
They indicate retained IOVA reservations, not necessarily active DMA
mappings or retained physical pages; I am not claiming a leak.

A separate 1-GiB HIP-only test made 262,144 one-page fast calls during
hipHostMalloc(). A 5.604 ms IRQ delay overlapped a 1,024-page allocation
in KWin about 68 seconds after the HIP process exited. The depot then
returned close to its initial size in about 215 seconds.

In a different 4.25-GiB HIP test, the resident walk found 1,118,462
single-page ranges, while the maximum recorded IRQ delay stayed below
1 ms. The tree population alone did not predict the observed maximum.

For another reference, the installed engine with a 128k capacity and
no HSA environment overrides at launch produced 2,424,396 one-page
fast calls and a 17.875 ms maximum IRQ delay. That was a different
workload, not a controlled comparison with the 512k runs.

Measurement and limits
----------------------

Timerlat sampled 16 CPUs at a 10 ms period. The new captures did not
stop at the old 2 ms threshold. The IOVA counts use domain-filtered
ftrace histograms; the path attribution uses nested eBPF probes and
sampled stacks. No buffer overruns or fprobe misses were reported.

For the targeted attribution run, the one-page eBPF totals matched
ftrace. Some other runs had small discrepancies whose exact cause
remains unknown.

The alloc_iova() durations are entry-to-return wall times, not
measurements of lock hold time. The IRQ overlap does not by itself
separate lock wait from time spent searching under the lock.
Instrumentation and desktop activity can affect the measurements.
Only the Manjaro kernel was tested; no alternative allocator or driver
patch was tested.

I hope these additional observations are useful for understanding the
interaction between the SVM workload and the IOVA allocator. I can
provide the HIP test and selected trace excerpts if useful.

I would also be happy to test an IOVA allocator revision on this
workstation if that would help the ongoing work.

As in my original report, OpenAI Codex and ChatGPT assisted with the
instrumentation, analysis and drafting. All measurements were collected
on my workstation.

Thanks,
Jorge


On Tue, 8 Dec 2026 at 17:48, Jorge Corte-Real Palma Dias
<jorge.palmadias@gmail.com> wrote:
>
> Hi Robin,
>
> Sorry, I wasn't clear about what those numbers represented.
>
> Each run makes one 1-GiB hipHostMalloc(), but many IOVA allocation calls.
> The quoted figures describe the individual alloc_iova() call overlapping
> the timerlat IRQ event that tripped the 2 ms guard in each run:
>
>   A: 7,963 pages, 8.629 ms entry-to-return, 6.018 ms timer IRQ delay.
>      KWin, 4.678 s after normal HIP process exit.
>
>   B: 128 pages, 6.179 ms entry-to-return, 5.933 ms timer IRQ delay.
>      The HIP process, during the initial hipMemset(), before cleanup.
>
> These are individual events, not accumulated times or a comparison of
> identical operations. Separate counters recorded about 265,000 one-page
> alloc_iova_fast() calls in the HIP main thread in each run, including
> runtime allocations.
>
> It is the latter IRQ scenario you describe. The mapping calls are in
> process context, through ioctl. The captured stack shows the timer
> interrupt being taken at _raw_spin_unlock_irqrestore() in alloc_iova().
> I meant delayed handling of that CPU's timer interrupt, not mapping
> from an IRQ handler. The entry-to-return measurements do not separate
> lock-wait time from lock-hold time.
>
> I should also clarify the tree/depot comparison: the 277,078-node walk
> was taken while the host buffer was still allocated, with the 4-KiB
> depot reading zero. The depot peak came after cleanup. Their numerical
> match does not establish that cached reservations caused the initial
> tree growth, or that there is a separate depot defect. The drainage
> fits the reclaim policy you describe.
>
> The retained kernel log already contains, for this GPU on the same boot:
>
>   amdgpu 0000:0d:00.0: Using 44-bit DMA addresses
>
> Both selected calls also used limit_pfn=0xffffffff with a 4-KiB granule,
> consistent with that 44-bit limit. I have not tested iommu=forcedac.
>
> I agree that the GPU mapping pattern needs consideration too. The
> measurements support your observation about page-sized mappings, but
> do not establish whether changing the driver, the allocator, or both
> would best address the latency.
>
> Thanks,
>
> Jorge Corte-Real Palma Dias
>
> On Tue, 8 Dec 2026 at 17:18, Robin Murphy <robin.murphy@arm.com> wrote:
> >
> > On 2026-12-08 3:19 am, Jorge Corte-Real Palma Dias wrote:
> > > Hello,
> > >
> > > I have experienced persistent desktop and audio stalls after local GPU
> > > inference workloads using Strata and llama.cpp on an RX 7900 XTX.
> > >
> > > During the investigation, a timerlat capture recorded 82.957 ms IRQ
> > > latency returning through alloc_iova() in the AMDGPU DMA mapping path.
> > >
> > > A smaller HIP workload subsequently reproduced approximately 6 ms IRQ
> > > latency, including after the triggering process had exited, without
> > > significant RAM or VRAM pressure.
> > >
> > > System configuration:
> > >
> > > AMD Ryzen 7 5800X
> > >
> > > 32 GiB RAM
> > >
> > > AMD Radeon RX 7900 XTX (24 GiB VRAM)
> > >
> > > AMD IOMMU, DMA-FQ mode
> > >
> > > 44-bit DMA mask, 4-KiB IOVA granule
> > >
> > > Manjaro Testing, KDE Plasma/Wayland
> > >
> > > Kernel: 7.4.0-rc5-1-MANJARO
> > >
> > > Upstream base: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> > >
> > > HIP package: 10.2-1
> > >
> > > Loaded runtime: libamdhip64.so.7.17.0-0000000
> > >
> > > The Manjaro kernel patches do not appear to modify iova.c or
> > > dma-iommu.c directly.
> > >
> > > The HIP workload allocates 1 GiB of mapped, portable host memory,
> > > touches it on the CPU, and allocates and clears a 256-MiB device
> > > buffer. The full workload also includes four bounded copy rounds and
> > > cleanup. HSA_USERPTR_FOR_PAGED_MEM=0.
> > >
> > > Two runs at this configuration recorded:
> > >
> > > Run A:
> > >
> > > IRQ latency: 6.018 ms in KWin, 4.678 s after normal HIP process exit.
> > >
> > > IOVA allocation request: 7,963 pages.
> > >
> > > alloc_iova() wall time: 8.629 ms.
> > >
> > > Run B:
> > >
> > > IRQ latency: 5.933 ms in the HIP process during the initial hipMemset().
> > >
> > > IOVA allocation request: 128 pages.
> > >
> > > alloc_iova() wall time: 6.179 ms.
> >
> > Sorry, I don't follow what you mean here. Do these numbers represent
> > each workload only making this one allocation call, accumulated totals
> > over multiple calls, or just two arbitrary single data points out of many?
> >
> > And what's the significance of IRQ latency? Do you mean this massive
> > amount of DMA mappings is all happening _in_ an IRQ handler? Or just
> > that the lock being help is preventing some other IRQ from being handled
> > by the given CPU?
> >
> > > Selected stack frames from Run B:
> > >
> > > _raw_spin_unlock_irqrestore
> > > alloc_iova
> > > alloc_iova_fast
> > > iommu_dma_alloc_iova
> > > __iommu_dma_map
> > > iommu_dma_map_phys
> > > dma_map_phys
> > > __ttm_pool_alloc
> > > ttm_pool_alloc
> > > amdgpu_ttm_tt_populate
> > > ...
> > > amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu
> > >
> > > Available RAM remained above 14.7 GiB and free VRAM above 21.2 GiB
> > > throughout both runs.
> > >
> > > In Run A, the IOVA tree grew from 14,469 to 277,078 nodes. The 4-KiB
> > > rcache depot peaked at 2,078 magazines in Run A and 2,081 in Run B.
> > >
> > > The increase of 262,609 tree nodes in Run A closely matches the
> > > 263,906 IOVA ranges represented by 2,078 full magazines. Although the
> > > snapshots were not simultaneous, this suggests that cached IOVA
> > > reservations account for much of the observed tree growth.
> >
> > Those numbers sound consistent with ~1GB of memory being DMA-mapped
> > mostly as individual page-sized mappings, which frankly is as about as
> > pathological as it sounds. Indeed that is going to create significant
> > fragmentation in the tree which will impact any allocations for larger
> > mappings, especially above dma_opt_mapping_size(). If you're not already
> > seeing the "Using %d-bit DMA addresses" message then I'd also suggest
> > tying "iommu=forcedac" for comparison, as the pci_32bit_workaround
> > definitely doesn't do any favours once the lower IOVA space starts to
> > get full (however, beware that you might have other devices that do go
> > wrong without it).
> >
> > The fact that the IOVAs end up in the rcache depot doesn't necessarily
> > mean anything other than that they were all unmapped within a short
> > period of time, which for instance at the end of a workload would be
> > entirely expected.
> >
> > > Both depots returned near their initial occupancy approximately 216
> > > seconds after cleanup, without reboot or GPU reset.
> >
> > Nice to hear that my 100ms delay does indeed lead to a rate of about 10
> > per second :)
> >
> > Yes, the depot reclaim runs pretty gradually, as the main aim is to
> > minimise additional allocator contention, and to help smooth out
> > "bursty" workloads by still optimising for shorter-term reuse. It's more
> > just to ensure that resources don't stay "leaked" forever if the system
> > does switch to entirely differently-shaped workloads.
> >
> > However if a driver itself is switching between mapping/unmapping
> > thousands of small buffers at once, and then trying to map larger ones
> > such that it trips over its own fragmentation _during_ a job, then it's
> > almost going out of its way to create the worst possible scenario. If
> > that is the situation then it might be even better off using the
> > IOMMU-aware dma_iova API to control the mapping of individual pages
> > within one large persistent IOVA region.
> >
> > In summary, sure the IOVA tree has room to be better, but the evidence
> > so far doesn't rule out the GPU driver also being able to do better to
> > avoid contending on it so much in the first place.
> >
> > Thanks,
> > Robin.
> >
> > > A passive 30-second capture after recovery recorded a maximum IRQ
> > > latency of 18.519 us. One 7,963-page allocation took 171 us, compared
> > > with 8.629 ms for the same-sized allocation associated with the
> > > latency event in Run A.
> > >
> > > During the original, more severe Strata incident, the IOVA tree
> > > contained approximately 1.1 million nodes, and a subsequent depot
> > > snapshot counted 7,345 magazines. The depot declined at approximately
> > > 9.6 magazines per second, and desktop and audio responsiveness
> > > gradually recovered without a reset.
> > >
> > > The existing IOVA allocator work, including Rik van Riel's Maple Tree
> > > v5 series and the October 9 hardware validation results, appears
> > > particularly relevant:
> > >
> > > https://lore.kernel.org/all/20260818152505.1057922-1-riel@surriel.com/
> > >
> > > https://lists.openwall.net/linux-kernel/2026/10/09/755
> > >
> > > Does this behaviour correspond to the known IOVA allocator latency problem?
> > >
> > > Would the prolonged retention of IOVA ranges in the rcache depot
> > > warrant separate consideration, or is the allocator replacement
> > > expected to address its latency consequences sufficiently?
> > >
> > > The attached technical appendix provides further experimental results,
> > > methodology and measurement limitations. The tested HIP source, traces
> > > and complete experimental records are available on request.
> > >
> > > I have not tested an alternative IOVA allocator, but I would be
> > > interested in contributing hardware validation on this workstation if
> > > useful.
> > >
> > > OpenAI Codex and ChatGPT assisted with source analysis,
> > > instrumentation, experimental design, interpretation of measurements
> > > and preparation of this report. The investigation was initiated in
> > > response to a problem I personally experienced, and all reported
> > > hardware measurements were obtained on my workstation.
> > >
> > > Thank you for your time and for your work on the IOMMU subsystem.
> > >
> > > Best regards,
> > >
> > > Jorge Corte-Real Palma Dias
> >
