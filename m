Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C2B8606A329
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 08:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AoCaMTI6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F90D112DAC;
	Thu, 17 Dec 2026 08:06:12 +0000 (UTC)
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com
 [209.85.219.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 00B3D10E871
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 21:24:39 +0000 (UTC)
Received: by mail-qv1-f54.google.com with SMTP id
 6a1803df08f44-920fed989b2so21837616d6.2
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 13:24:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797456279; cv=none;
 d=google.com; s=arc-20260327;
 b=ePGYeZ7Za9WWDzauWlrTtC2qFT9h12YhT1E1ciZVxlXmlo0pGyzSbciifvD7BaY1c7
 fi7JzcXqGbQB7Xushj1QIxH/Tkib8cM5aNMuMlHB2UrlQZJBx4E3dAb3hhhXMrOaWIF8
 lUSTcSMNncgw1TeidfWFQjCWMoKkUbgeD/HnYLrf3k30KUD89M/cxsjRrAyw/LEoC4uU
 dej7H1pFPt5Nfje2DcTm1GqvaSxz2cxMHfTU/M8U7vU4GPMVCpGornLYxkkiYa6x6kDc
 iqcJIZ0u10MeEQOsFs7xiJowOgLhuozikrgnvI/U1VsAksncRi/CguKmBkREIvycEWna
 qcIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=Qnn6fnzjbQi5nJKnpL4ckkvUixr8pjuy8n3vyYOr1Ns=;
 fh=hs9oynQb3YjZT40omR8IZyt+l0QN8nu4Bye5abBVWug=;
 b=G1u3oPqkSQhUtMPkESO/5UakHeT3E4+K/a7aK8nFOvW0t/6bn1JKj5LxdfUEFFn86d
 /JF/DpO7Atz1prdbi2lsUw1sWHwNkOwP8blpCahnAR0PWy4Wetr8rl+6MOVJmd4bH2KJ
 xLorGdvNTAjDZaUcWpUez0ZpCRdpKNcVSVjxv83EKFxrqY2qoMg6L5iwzZTqfSgyT+t/
 QQQOmdHmk8v+mVxTyj/lzGZ9WUBjlgN5HqDcVDisknxr0je2jWHuavwklNXK+cT8QI6Z
 RLeDgrZQX3o5TRgRfFfoT6Az1cuusDqCNyuuIWIOGYYXyTo/hTYj5WUVpGnwDvyQSXTk
 Kluw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797456279; x=1798061079; darn=lists.freedesktop.org;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Qnn6fnzjbQi5nJKnpL4ckkvUixr8pjuy8n3vyYOr1Ns=;
 b=AoCaMTI6giRbsMmVEcQw+6VBvZmbTfxKrry6e6HiS9ruxeKRfCJHts6MJNRGpjLqq+
 Nc9ReoMWBAJhBGezazYKMpdFQPfiU6OpH9WMVyBB2Wv7W3nxUTBRdHE3KEeuUzmpnkff
 YJmP76M7n12sUvQ2YGRPifJstc2zZVRpPqjItVTU9FMSq5YqLSmAnJ/VWGjQLyHMAuZ5
 mjFgraLgXbe1cWDBLlThiToFPcXip688JKQgrX+xwsp9XYIgRTPxH0p3vNdmLxBmFL5o
 rU7LsZskziREQplzxIXD9Xif+dA/xr3NnAEpfEtS3dANOCeATnlqN7EcUDn7EUkeebq6
 GjfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797456279; x=1798061079;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Qnn6fnzjbQi5nJKnpL4ckkvUixr8pjuy8n3vyYOr1Ns=;
 b=I5V06ItLHFmUsH1vURRZQY7CDmFR51pA4kMBiBz7Wg8AcL2/JZ8UM59FJeWA0IE/lg
 V7c2S4xDiHet5oHYCfsoDimeXFO/3abqepUibtitDEhlxcrdkckTdjYJSo5APV7U4RlW
 IozndcpO42dOf0CrL4XxP9GtKpEgX+ShiG32wznxmYSUfp35OVDigBw/DywGWPcX7Gma
 EJnmsoyl2zA82XV//Rj7zRRQjSTDQfT2tHkpzebFDLTjRJYMvmEtcRz43H7Pu/tiFd1K
 Q1LPTFxYoLDol0CE/EF348eKsFxi0tAZjnZtPKbNm0AXSO6s4WhfA8tRPs7etaxEW1JQ
 AMDw==
X-Gm-Message-State: AB4q+uHyi+WUlWxEFxe+NBeqGdLEgbKDBvHYeRcAIa556WhjZZDJ1l3C
 Omk0oez2Z3Tm5QBvcLHy80Cm5JiajI9Oh7vR6s+wL6Gs6Pmc+P7sH6uL7GZjXjM2sKw9iTZa6Q9
 0OtsZtVKpVSt6ipva/RXmObBXFY0u+CEFSm0z0tU6+Q==
X-Gm-Gg: AZFdTZfQLWy2AqwJmFKF1ws155IJw90vA+5y51hS+qoPh/aR17Orl5vUKE+XjqRAfSp
 WyA2Ad6/jNZxxdHtFpqt0ZdPe1xrnjPuhQ62vqbLe7BKlVAAsdcf6OTtCA2Vgn5nCzQddbOduGw
 M9KKIv+B4O3QX50qsObLHKX8IsTMTM00A6AZcBCb7rgyGI/A4BNtvhNe0lH44HSjOo7Kmz2tlJK
 ELbBxKA1uWs+CPiYvDiUcXKSmJy6Wv6rX62eCh0tq2cs6HbakbeFQTEN4PLkmoo/HLnhy0UyKJ+
 h2R80J9osRzxiCxtwC3rVetbsSi1s2cdB+XOas2nON5VMuV/av9ETs8Id+30vSdN7RrfvSHNTxR
 IRVbQkn39FFYSwW8z5YsoCpqbovZW0H18GpE6jWdaF39zgBbHc7/HXNsD6BDcqQ7Q0ntlL/vA5O
 R3qo4BsG/fNLEQplxe+nE3/injq14=
X-Received: by 2002:a05:6214:5287:b0:924:3318:107f with SMTP id
 6a1803df08f44-92451cc2e93mr2624936d6.24.1797456278522; Wed, 16 Dec 2026
 13:24:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Alexey Kuznetsov <kuznetsov.alexey@gmail.com>
Date: Wed, 16 Dec 2026 21:24:02 +0000
X-Gm-Features: Aa3M54owPOibmiC-QOoLC3p9Cp50xmW9G5KKSk8r112JW8QMPITTCjYWlqtn3aU
Message-ID: <CAO1Zr+oOeeCQN+aArAh8N5PU=OBzPa9RJYiwMtCA-MOdh16czg@mail.gmail.com>
Subject: [Bug] drm/amdgpu: NULL deref in sg_alloc_table_from_pages_segment on
 KFD userptr restore retry
To: amd-gfx@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:05:59 +0000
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

Summary
-------
`amdgpu_ttm_tt_pin_userptr()` frees and NULLs `ttm->sg` when it fails.
If `dma_map_sgtable()` fails (for example due to an allocation failure
under memory pressure), `amdgpu_ttm_backend_bind()` returns the error,
but the KFD restore worker retries shortly afterwards without repopulating
the BO. The retry enters `amdgpu_ttm_tt_pin_userptr()` with `ttm->sg == NULL`,
and `sg_alloc_table_from_pages_segment()` dereferences it.

The Oops kills the restore kworker while it is holding
`process_info->lock`, so the KFD process is never torn down and its VRAM
allocation (~7.83 GiB in this case) remains stuck until reboot.

Environment
-----------
Kernel:  7.3.4+deb13-amd64 #1 SMP PREEMPT(lazy) Debian 7.3.4-1~bpo13+1
         (Debian package linux 7.3.4-1~bpo13+1)
GPU:     0000:03:00.0, PCI ID 1002:73ff (DIMGREY_CAVEFISH, gfx1030),
         RDNA2 / RX 6800, 8 GiB VRAM (mem_info_vram_total=8573157376)
System:  MSI MS-7E44/PRO H610M-S DDR4, BIOS 2.80 05/08/2026,
         32 GiB RAM (~49 GiB swap)
Cmdline: amdgpu.ppfeaturemask=0xffffffff mitigations=off
amdgpu.lockup_timeout=60000
Taint:   OOT module nct6687 loaded; stack is core amdgpu/ttm.

Workload:
  Strata HIP inference engine in a ROCm 7.0.2 container, using
  `--mmap-experts` to read mmap'ed expert data with HIP/KFD. The failure
  happened during host memory pressure (free RAM was only ~38 MiB; the
  later kswapd0 trace also showed allocation failure).

Relevant kernel log
-------------------
[2026-12-16T20:44:58,217299+00:00] kworker/0:3: page allocation
failure: order:0, mode:0x40920(GFP_ATOMIC|__GFP_ZERO|__GFP_COMP),
nodemask=(null),cpuset=/,mems_allowed=0
[2026-12-16T20:44:58,217316+00:00] Workqueue: events_freezable
amdgpu_amdkfd_restore_userptr_worker [amdgpu]
[2026-12-16T20:44:58,217625+00:00] Call Trace:
...
[2026-12-16T20:44:58,217644+00:00]  iommu_alloc_pages_node_sz+0x74/0x120
[2026-12-16T20:44:58,217647+00:00]  __map_range+0x21a/0x3d0
[2026-12-16T20:44:58,217653+00:00]  vtdss_map_range+0x2c9/0x590
[2026-12-16T20:44:58,217656+00:00]  iommu_map_nosync+0xac/0x310
[2026-12-16T20:44:58,217660+00:00]  iommu_map_sg+0xcb/0x180
[2026-12-16T20:44:58,217662+00:00]  iommu_dma_map_sg+0x24c/0x5e0
[2026-12-16T20:44:58,217663+00:00]  __dma_map_sg_attrs+0x142/0x1b0
[2026-12-16T20:44:58,217665+00:00]  dma_map_sgtable+0x1d/0x30
[2026-12-16T20:44:58,217666+00:00]  amdgpu_bo_move+0x2dc/0x850 [amdgpu]
[2026-12-16T20:44:58,217820+00:00]  ttm_bo_handle_move_mem+0xcf/0x1a0 [ttm]
[2026-12-16T20:44:58,217826+00:00]  ttm_bo_validate+0xe2/0x190 [ttm]
[2026-12-16T20:44:58,217831+00:00]
validate_invalid_user_pages+0x1d3/0x2b0 [amdgpu]
[2026-12-16T20:44:58,218064+00:00]
amdgpu_amdkfd_restore_userptr_worker+0x423/0x5e0 [amdgpu]

[2026-12-16T20:44:58,218807+00:00] amdgpu 0000:03:00.0: failed to pin userptr
[2026-12-16T20:44:58,218811+00:00] amdgpu:
validate_invalid_user_pages: failed to validate BO

[2026-12-16T20:44:58,231252+00:00] BUG: kernel NULL pointer
dereference, address: 0000000000000000
[2026-12-16T20:44:58,231257+00:00] #PF: supervisor write access in kernel mode
[2026-12-16T20:44:58,231259+00:00] #PF: error_code(0x0002) - not-present page
[2026-12-16T20:44:58,231263+00:00] Oops: Oops: 0002 [#1] SMP NOPTI
[2026-12-16T20:44:58,231265+00:00] CPU: 0 UID: 0 PID: 870 Comm:
kworker/0:3 Tainted: G S         OE       7.3.4+deb13-amd64 #1
PREEMPT(lazy)  Debian 7.3.4-1~bpo13+1
[2026-12-16T20:44:58,231271+00:00] Workqueue: events_freezable
amdgpu_amdkfd_restore_userptr_worker [amdgpu]
[2026-12-16T20:44:58,231576+00:00] RIP:
0010:sg_alloc_table_from_pages_segment+0x6e/0x110
[2026-12-16T20:44:58,231581+00:00] Code: 00 00 48 c7 45 c0 00 00 00 00
48 c7 45 c8 00 00 00 00 50 6a 00 e8 52 e9 ff ff 8b 5d c8 5a 41 89 c5
59 85 c0 75 42 48 8b 45 b0 <49> 89 04 24 48 8b 45 b8 48 89 c1 49 89 44
24 08 48 c1 e9 20 39 d9
[2026-12-16T20:44:58,231584+00:00] RAX: ffff8e48601b0000 RBX:
000000000000a1c5 RCX: 0000000000000cc0
[2026-12-16T20:44:58,231586+00:00] RDX: 0000000000000000 RSI:
fffff21589b9ea40 RDI: 0000000000010000
[2026-12-16T20:44:58,231587+00:00] RBP: ffffcf2d41eb7b20 R08:
ffff8e505fc39100 R09: ffff8e490007a400
[2026-12-16T20:44:58,231588+00:00] R10: ffff8e490007a540 R11:
0000000000000000 R12: 0000000000000000
[2026-12-16T20:44:58,231588+00:00] R13: 0000000000000000 R14:
ffff8e4a08d80000 R15: ffff8e49055c4d80
[2026-12-16T20:44:58,231593+00:00] Call Trace:
[2026-12-16T20:44:58,231594+00:00]  <TASK>
[2026-12-16T20:44:58,231596+00:00]  ? amdgpu_bo_move+0x2b6/0x850 [amdgpu]
[2026-12-16T20:44:58,231748+00:00]  amdgpu_bo_move+0x2b6/0x850 [amdgpu]
[2026-12-16T20:44:58,231900+00:00]  ttm_bo_handle_move_mem+0xcf/0x1a0 [ttm]
[2026-12-16T20:44:58,231908+00:00]  ttm_bo_validate+0xe2/0x190 [ttm]
[2026-12-16T20:44:58,231912+00:00]
validate_invalid_user_pages+0x1d3/0x2b0 [amdgpu]
[2026-12-16T20:44:58,232157+00:00]
amdgpu_amdkfd_restore_userptr_worker+0x423/0x5e0 [amdgpu]
[2026-12-16T20:44:58,232397+00:00]  process_one_work+0x1cd/0x3c0
[2026-12-16T20:44:58,232400+00:00]  worker_thread+0x1af/0x320
[2026-12-16T20:44:58,232404+00:00]  kthread+0xe5/0x120
[2026-12-16T20:44:58,232408+00:00]  ret_from_fork+0x2bc/0x350
[2026-12-16T20:44:58,232411+00:00]  ret_from_fork_asm+0x1a/0x30
[2026-12-16T20:44:58,232415+00:00]  </TASK>
...
[2026-12-16T20:44:58,299631+00:00] note: kworker/0:3[870] exited with
irqs disabled

Analysis
--------
The NULL dereference is in `sg_alloc_table_from_pages_segment()`'s
inlined write through `sgt->sgl` (`mov %rax,(%r12)` with R12=0),
called from `amdgpu_bo_move()`/`amdgpu_ttm_tt_pin_userptr()`.

Upstream source:

  drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c

  static int amdgpu_ttm_tt_pin_userptr(struct ttm_device *bdev,
                                       struct ttm_tt *ttm)
  {
          ...
          r = sg_alloc_table_from_pages(ttm->sg, ttm->pages, ttm->num_pages, 0,
                                        (u64)ttm->num_pages << PAGE_SHIFT,
                                        GFP_KERNEL);
          if (r)
                  goto release_sg;

          r = dma_map_sgtable(adev->dev, ttm->sg, direction, 0);
          if (r)
                  goto release_sg_table;
          ...
  release_sg_table:
          sg_free_table(ttm->sg);
  release_sg:
          kfree(ttm->sg);
          ttm->sg = NULL;
          return r;
  }

`amdgpu_ttm_tt_populate()` allocates `ttm->sg` once for userptr BOs, but
the failed validation does not repopulate the BO. On the next restore
retry, `amdgpu_ttm_backend_bind()` calls `amdgpu_ttm_tt_pin_userptr()`
again with `ttm->sg == NULL`.

`amdgpu_amdkfd_restore_userptr_worker()` retries every
`AMDGPU_USERPTR_RESTORE_DELAY_MS` (1 ms) while `evicted_bos` is nonzero,
which causes the retry and immediate NULL dereference.

The worker dies while holding `process_info->lock`, leaving the KFD
process stuck. The stale KFD entry remains visible:
  /sys/class/kfd/kfd/proc/5950/vram_19523 = 7832117248
and the VRAM used remains ~7.83 GiB until reboot.

Proposed fix
------------
Make `amdgpu_ttm_tt_pin_userptr()` allocate `ttm->sg` if it is missing,
so the failure path is safe to retry:

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -833,6 +833,12 @@ static int amdgpu_ttm_tt_pin_userptr(struct
ttm_device *bdev,
  enum dma_data_direction direction = write ?
  DMA_BIDIRECTIONAL : DMA_TO_DEVICE;
  int r;

+ if (!ttm->sg) {
+ ttm->sg = kzalloc_obj(struct sg_table);
+ if (!ttm->sg)
+ return -ENOMEM;
+ }
+
  /* Allocate an SG array and squash pages into it */
  r = sg_alloc_table_from_pages(ttm->sg, ttm->pages, ttm->num_pages, 0,
       (u64)ttm->num_pages << PAGE_SHIFT,
       GFP_KERNEL);

An alternative is to keep the `struct sg_table` allocation in place on
failure and only free its scatterlist (`sg_free_table()`), so retries can
reuse it. The `!ttm->sg` allocation above is the smaller change and
preserves the existing teardown path.

Also worth considering: the restore worker currently reschedules itself
every 1 ms indefinitely on validation failure, including persistent
`-ENOMEM`. It may be desirable to back off or stop retrying on allocation
failure, but the immediate NULL dereference is fixed by ensuring
`ttm->sg` exists on retry.

Expected behavior
-----------------
A failed `dma_map_sgtable()` should leave the BO in a retryable state with
no kernel Oops. The restore worker should either succeed on a later retry
or leave the process/BO state intact for normal teardown, rather than
killing the kworker and leaking VRAM until reboot.

Please let me know if you need the full dmesg or the exact test setup.
