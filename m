Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCE0606A330
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 19:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RpUsYdHm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2DF0910F9D5;
	Mon, 21 Dec 2026 19:38:44 +0000 (UTC)
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com
 [209.85.218.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6448010EE9E
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 19:38:38 +0000 (UTC)
Received: by mail-ej1-f50.google.com with SMTP id
 a640c23a62f3a-c5678b92ac1so19045666b.0
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 11:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797881917; x=1798486717; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=LcL/Ylzz+ThYwRls3whuWHJmLPY7uAzcEFgQxN9So+Y=;
 b=RpUsYdHmBY9OPezYTJ3QcVu43iUZywEnhMgG/8SzlsO+5ryXL32vVJQz42j4nyTbQp
 h4EI6aFpVNZau2vdccWVwOa//HZehZYNUGRxf0hGpHTBvKcTGciARnLi/eu0QHht8PHz
 1guY8v+afPDFLMpGch34mhLptitG98SuSL2Z4mE6sLR3Vc3FHgZ811PQ0ANwoBJV5FYK
 LbtMNCQ7rDrOR5oGkOSh2RuPMmEP/S/Bz7Nsdyo5oDdvhCH0Y8ntJj/PPmzXvm+8YLW1
 vmXpVDAA58Gq92F99hEPf4oTcFDGNsKgawQKCq4afS9ieh89z69M1UMxZLvJ3S3tJ7si
 Q4RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797881917; x=1798486717;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LcL/Ylzz+ThYwRls3whuWHJmLPY7uAzcEFgQxN9So+Y=;
 b=EYb6TRaMuYoJbgvj1EVKBlJEdluNqJe1P8n1RSmZxcfV+0HuX1CVHFvneofazj/6z9
 OwRgQBjpN5rYti9Bp+zsMESA8iRXqvac2fz+G2hKUMQ0fYFZ+kd3J3y7+4/PuL1tsq9I
 IeblMZt+9MSxbbO+xG10NxQzmehLDhdUxbj8A4hHjzXDxfELxiXsFIGr5R1eS4AA/C1E
 WySvX9gG4pV1mERgec0WWAA8VfMfoVTX/7o4PAXBDEPeUVeJjjZVh4vyG4XSiH2ETFJb
 RVvzu+v9L4V/uF3Qo7eHxRdnpm5yntiWqTv+Xnk/Ov31SjwQUGz2xqaQnXtWju3Ip3Zv
 lpzQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHXrqNDxJijgCvk7MBBtR9MEHI+LTnQNuJdG02zFaXQoAi9HoabxU7YwwU6wGjuDbj1OUtFVr4m@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEfjEgkgA4uMy+GRGLFljvQdOUIvI66Tld20csRWCLRfDHZbxqA
 5zoOzV+hrItjMrBAMFNkqBQeM/vHOMpbw07uXw1GRhAwa+ijOKDkD6dX
X-Gm-Gg: AZFdTZcNj7fc6KbMC9QMn+EfN8k2wJqvtGFe3f7e6WIR9qNMmH8OZXf3h5ARqr4Fd4o
 KUY8UNniV1T5I3EHLWFFghI1BNP5DOmexAVyk6EhUh8wcqrbVR9Wo3ze8sDhJQoGakdBNzRBaKk
 DN3dJD6DsiExOz7yIBl2lMqhwAbr1KtYB7XRQ4ncJjTqEgVDp8IuA9Ub4yGLqRpValCwHtnIna0
 loK9gvZ5XnvWbNstDrhe1AaIVI397eNUIwSfu1NfQs4z7l5U1Ek8F1BYHZ6gI6wq5TnMETSPSoo
 EOqugSRP9lezEPgJ8ZDg1CBOu+59is0o0ndV6wMm9RKq9Ib1zlAjCZ1O0ZZwv2+WJZPhJj2AKub
 3o23SsmDQ3BLQ9LhGG81RGvMej0GPVlUVS0JcOydjDXXOtllAl+XipeQzLFoax4EX4Mm8S0ciqO
 EW50Drn9Qx6L7uDqQ4sNDjTaSFTQHa8BG9yMFLh104/cnGsSMbxFZcDGp88U5rEDht3JK9F2qOJ
 AwBAacPJiHts+OsK3jNN5uHtxmnAeGmv/lDlp/C4kiNSJfZTu1/pr/wOeE+C6OAFKyby+bIZN0K
 u5F7gPjvBYqRrEZChoBy7nepKaZOBsav/Tj/HqTpyoIchMHcznOgReTMv9Xhhra90/Q6nWr7a/w
 nh8GC6b9sRsZ7iwS5ExWOtMDJGEeoud6Mg+mRV/gKSz+Oa/B8avewPWgckGMzDhl+Mwrh
X-Received: by 2002:a17:907:3daa:b0:c59:db12:1dcd with SMTP id
 a640c23a62f3a-c59db122741mr150941366b.24.1797881916354; 
 Mon, 21 Dec 2026 11:38:36 -0800 (PST)
Received: from localhost ([178.214.243.78]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5ca76bsm186874266b.19.2026.12.21.11.38.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 11:38:35 -0800 (PST)
From: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
To: christian.koenig@amd.com
Cc: alexander.deucher@amd.com, phasta@kernel.org, sumit.semwal@linaro.org,
 Chong.Li@amd.com, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org
Subject: [RFC PATCH 0/2] drm/amdgpu: Prune VM TLB fences in the background
Date: Tue, 22 Dec 2026 00:38:31 +0500
Message-ID: <20261221193833.208416-1-mikhail.v.gavrilov@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Christian and all,

On my RX 7900 XTX, the first UNMAP after a burst of page table updates
can take almost 20 ms. If each update hits a busy predecessor, completed
fences accumulate behind it. The next update after a pause can end up
releasing thousands of them.

I first compared commit 512bf5c2e57d
("drm/amdgpu: switch vm->tlb_seq to dma_fence_chain handling v4")
with its parent. Four processes each repeatedly mapped and unmapped a
4 KiB GTT BO in their own VM with amdgpu_bo_va_op_raw(), without CS.
After 200, 800 or 1700 ms they paused for 150 ms and resumed with MAP
or UNMAP. I timed the first UNMAP in either case.

  Kernel                 First UNMAP >= 1 ms     Maximum
  Parent                         0/144           0.273 ms
  With the change               94/144          17.127 ms

Patch 1 lets a caller prune completed links in batches. Patch 2 checks
every 128th update whether to queue a per-VM worker. The worker takes
a reference to the head and revisits it about 8 ms later, so a busy
new predecessor need not block cleanup of older links. The limit of
256 unlink attempts per pass cannot bound the cost of dropping a
reference. The synchronous walk stays in place.

A standalone reproducer for the second test is available at [1].
Run it on the above commit with and without both patches. Use the same
config and four cores away from the GPU IRQ. I used a Ryzen 9 7950X with
KASAN off. The test needs Python 3.8+, 4 KiB pages, libdrm_amdgpu and
render node access. It takes about a minute. Substitute your PCI address
and CPUs.

  python3 -I -S amdgpu-va-repro.py --list
  python3 -I -S amdgpu-va-repro.py --pci 0000:03:00.0 --cpus 9,8,11,12

Each burst lasts 1.7 s. The UNMAP test ends on MAP and pauses for 20,
40, 50, 55, 60, 80 or 150 ms. Separate bursts end on UNMAP and time
client teardown (VA range, BO, device and fd) after 0, 45, 55 or 150 ms.
I ran three rounds with four clients each, without tracing.

  First UNMAP            >= 1 ms        Maximum before / after
  IRQ not controlled     59/84 -> 0/84      19.111 -> 0.942 ms
  GPU IRQ on CPU 26      58/84 -> 0/84      19.627 -> 0.305 ms

With the IRQ on CPU 26, at least one client took >= 1 ms in each of
the 21 UNMAP phases before the series and none did afterwards.
Teardown after a pause went from 28/36 to 0/36 at that threshold.
Immediate teardown still hit it in 10/12 cases on each kernel.

During bursts, the longest call went from 56 to 308 ms in the runs
without IRQ control. A separate test reproduced long stalls on both
kernels when a client shared a CPU with the GPU IRQ. With the IRQ on
CPU 26, the longest calls during bursts were 27 ms before and 31 ms
after. The reproducer reports IRQ placement where available and
leaves it unchanged.

In a separate A/B/B/A test, mean VA calls/s by SDMA ring distribution
were as follows (number of bursts in parentheses).

  SDMA           Unpatched          Patched
  2+2           209116 (22)        209023 (18)
  3+1           131734 (13)        131683 (22)

In the 3+1 group, 12 calls took at least 5 ms in two patched bursts,
versus none in the unpatched group. Separate traces caught repeated
fence waits in drm_suballoc_insert() on both kernels. I don't know
whether the series affects how often this happens.

In a separate trace I measured 476 ms of aggregate elapsed time in
the worker during 3.58 million VA calls. That includes preemption
and does not measure the net change in CPU cost.

I want to preserve the ordering guarantees needed for drm/amd#6077 [2].
In QEMU, all 162 completion patterns in a reduced software fence model
matched the original sequence lookup and kept unsignaled updates
reachable. This does not exercise hardware TLB invalidation.

Five Shadow of the Tomb Raider benchmarks under Proton/DX12 completed
with this series without a reported GPUVM fault or timeout. I saw one
gfx timeout on the unmodified commit and could not reproduce it.
I tested the full game on Navi 31. The original report used Navi 10.

Is the borrowed-reference helper a reasonable interface for dma-buf?
Do you see any ordering or lifetime issue with pruning from an older
head? I'd also appreciate a test on the affected RX 5700 XT, or a
suggestion for exercising out-of-order PDE/PTE completion on Navi 31.

[1] https://gist.github.com/NTMan/caba38fed06b7e4753bd4dce3d533844
[2] https://gitlab.freedesktop.org/drm/amd/-/work_items/6077

Mikhail Gavrilov (2):
  dma-buf: Add dma_fence_chain_prune() for batched cleanup
  drm/amdgpu: Prune signaled TLB fences from a per-VM worker

 drivers/dma-buf/dma-fence-chain.c      | 64 +++++++++++++++++++-------
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 58 ++++++++++++++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h |  5 ++
 include/linux/dma-fence-chain.h        |  1 +
 4 files changed, 111 insertions(+), 17 deletions(-)

-- 
2.56.1

