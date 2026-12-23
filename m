Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 967CD606A320
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 09:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZahRKvnm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EBEA910F377;
	Fri, 25 Dec 2026 09:34:15 +0000 (UTC)
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com
 [209.85.218.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4AB5910E41B
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 10:56:23 +0000 (UTC)
Received: by mail-ej1-f51.google.com with SMTP id
 a640c23a62f3a-c5552e47aa3so241758666b.3
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 02:56:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798023382; cv=none;
 d=google.com; s=arc-20260327;
 b=Ps+39Im0LxInYo7ow70GFnNS+gHQGEAuJdgqVLkdKp0fPczo7A9DnEK31WQG7IvO4u
 v/A+/Ufa/Zo1Y/15v5MEKzPK+TTsQ2FPICZrQouCyA/tDT9bPFdfL8zpz0mAXOP7/tRM
 txr8Uj3QS02OZnOdCYioL7gvRlSSLKGASCkiOEl5XRrRZA4HeamKcQslG10Y5Jo5DLQL
 X2bq0SCl5Og6d73eOWzp/j9FyEU/zrtODBIU8M8k7M7TFpEJvo1iBHnAhRgePDY+7PQQ
 OaYI3q85pCzczaxqsA9KbJVQgegVIdnNR5av2hjTceKulm9xFBgznecJ7t00IgOYf/tp
 h2uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=DBSbZR/akoT2lVS0oocuK7dsIDO6Rqoa6epI445x5Xk=;
 fh=MfuDEyd0h+x7UnBVVFJKkjKp+TMDuiUKv2dHn/+RAeg=;
 b=omNgow7oRg+InVKrf8B0FJbbzLecTqCmDMg//0A8wBcyvgXeZ6gDcpwBlGYLxbHJVR
 juXMSS3dU871xlvmN0DrnazlZ/Pi6i51EmALUyNyWF3FWss+NGI17Xme3IaM4HXndhpm
 XQnNnericqHSEXNPVk6V55Ys0IWPH5Ta2Gv/BNZupZNE+vS4nxLI92WmvjKB7N9inV6d
 +bhsYkrpi0ekE4+AwRH8vLCTeQz0QBMtpAz2//qcdJmjBrG+uw3cIZYLFgTiY+qasobY
 b7SIBQlFo9NqIR3wpjzKVtnok9k3c64U+Nd6VVg12ysDt5udr01+MpOTUOoZO68b0Ejh
 J7XA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798023382; x=1798628182; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=DBSbZR/akoT2lVS0oocuK7dsIDO6Rqoa6epI445x5Xk=;
 b=ZahRKvnmLFK3VX2Dvspu6yWCyVJFWSfzlEk8Z7dDkun/edAdOdYhJVMdlgALsyA0uv
 q+S/5smKaaGrWlqHlZFUhjJRKXUM0a4SeaQrPr1rGGTlghJtxSb4sE8xU14hLrqgCcZV
 cYpHSCXl7N25H28ot4NXxt6XmKO72i/0Dj0o1WLtmRVFCkhZgjMk+79Ey8dSnXqtbS/9
 Dxb4UiHQu/mI8a8GDxAJIvYVP0Z0a8EV5OsBOekyDY+9l+4l1PuEdDYbf4Y3fZAE4h2X
 8P2ruXYk3N2DE9Df5o6VNFkS1Qm2lly6gDNNiq7zV13fUEadidCqCScIpBChxycBxwH5
 PAGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798023382; x=1798628182;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DBSbZR/akoT2lVS0oocuK7dsIDO6Rqoa6epI445x5Xk=;
 b=I02dGJwgVTk2j4Ib414TpkpLx2+SUf3XMuu8VwHEXNqZb2hOATlQWPu3q+ftFUKuYN
 HfqfIFG8E4MNS3TYo6fjViSm7idwj/9KZN2iZAP4vk8mzHgPa8DNEm0QfYi3DGD4pPdk
 eof5jm+VoJpFZ+3YDnDGxH2vxjww0g/EvOf/a0VBlaxBd/jgAbZm63GyFN2qOjBN88n5
 7jzpBzoU+YzUz9UKZhWw6kFgc1G/jfJw6C8UCZUqvFzujF6Mi2GDnPyhHCRfVX2PTqha
 uam8/mjORWLqwedCfBCDM9dwfhEGY+ZdC77P8IaTuM5YbWXDoiw1MeHaLp1XxAPZEEOT
 6rSg==
X-Forwarded-Encrypted: i=1;
 AL+hErEvOzwHK+VOF0OMxcd9Q4bfNFOsAGKZR481e899dbVXr+wOMk2RT68l0SrdzH32C5FtBEDxRdsQ@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFMNe5MC+tv6WRoMsk4zpqBdTImPYUGROsBGh91M+iMo7CGJ/Vj
 TNnbjILd3SNbzHO0Cr9a8x2Ve5750xhblE7/sPsH9bI9qAdhev0zrVTo9U/9qUAya7u56fyNFcZ
 pC0pIYnPVraxYx3WTj3uYG8Mp+IRKLeI=
X-Gm-Gg: AZFdTZfctgty7bfflKZDE54ZZjABx3Gz2cIm7ViN104I3nwfbuF9aGGiN5zHVOnSq0u
 Ki6O5U8utAjtraZkV4HiNwTxv0SdNDlgihfpuoMpbr4+2VaeM44Sf+ANStdQESM+gTrUYNn523l
 LPsgW7MbkQaWHqxx51SjWW6hdsuCr3a/u5JnDf2Q9TlSpDQ6qDAywVaMsdHr43zPuIk0deIK2RC
 4iXKpr4iHJB1KIQI512YSXNdtuv5kB/ZmkUvz7mlX57vIzTZgojSylJJBqjiCfz+vsxBJl94HSG
 eaLw/5kolQ1dMFhcKlNvMwCm4k8uWFEnvOKRhbvvcEWxcvQlCsCfPau5W9HIWxZI9It4S8i33Ft
 kmRd+4HVlDBo1QlwyPhiHYq1M20AQT2TIm7YYYYNu1kHfZ51Q2nsf1Z38bRrMdV1Ibk7qznrvha
 BepiEx1K4BVNvT2D66uBtrAcBXJ1P7SmRzNnGBoZpcq/a1
X-Received: by 2002:a17:907:d649:b0:c56:883b:26 with SMTP id
 a640c23a62f3a-c59ea5fda60mr321283366b.7.1798023381223; Wed, 23 Dec 2026
 02:56:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
In-Reply-To: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Wed, 23 Dec 2026 11:56:09 +0100
X-Gm-Features: Aa3M54rIKH41qWzrPappmKo6eXdP2k1YRMQQ19jwVLMiSRdEy-R6VEFbq9kN5Os
Message-ID: <CA+=Fv5RZzZFmyg8pEzWD+8GDEZSS9p5bCQAuOaBg73AYuAnfhQ@mail.gmail.com>
Subject: Re: [PATCH RFC 0/5] parisc,
 drm/radeon: make GTT buffers coherent on PA-RISC
To: Matt Turner <mattst88@gmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, 
 "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
 Helge Deller <deller@gmx.de>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-parisc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:34:04 +0000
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Matt,

Seeing these patches for HPPA inspired me to dig out my HP C8000 from
storage, after some cabling and moving stuff around in the basement it's
running again. Anyway after getting things in order, I had to take it for a=
 spin
so I tested your patch series, below is some feedback.

On Tue, Dec 22, 2026 at 9:21=E2=80=AFPM Matt Turner <mattst88@gmail.com> wr=
ote:
>
> With these patches, a Radeon HD 4650 AGP (RV730) works in my HP C8000
> with Mesa's r600 driver. Without them, radeon fails its ring test.
>
> On PA-RISC, DMA snoops the data cache at the address a page has in the
> kernel's linear map. The caches on PA8800 and PA8900 are virtually
> indexed, so if the CPU accesses the page through a vmap or a userspace
> mapping, its data can be in cache lines that the GPU doesn't snoop. TTM
> and radeon use both kinds of mapping for GTT buffers.
>
> Patch 1 turns off write-combined GTT, because the GPU hangs on the first
> draw with it. Patch 2 makes the kernel write the ring and IBs through
> the linear map. Patches 3 and 4 flush the userspace mappings of every
> GTT BO in a command stream. For BOs the GPU only reads, patch 5 flushes
> only the pages userspace has written.
>
> I'm posting this as an RFC because I'm not sure about the approach:
>
> - Should this be in TTM or the DMA layer instead of radeon?
>   ttm_bo_kmap() could return the linear map address for contiguous
>   cached pages, and the flush could be an arch hook instead of an
>   #ifdef CONFIG_PARISC.
>
> - The flush happens only when a command stream is submitted. If
>   userspace reads a BO while the GPU is still writing to it, the cache
>   lines it loads go stale. Do we also need to flush before the CPU reads
>   the results, for example after the GEM wait ioctl?
>
> - Would it be better to map GTT BOs uncached into userspace on parisc?
>   I haven't tried it, so I don't know what it costs.
>

I reproduced the ring failure on my C8000 with a FireGL T2 (RV350 GL,
1002:4154, 128 MiB). With all five patches, the ring and IB tests
passed (1 and 0 usecs respectively). Without them, scratch 0x15E4
stayed at 0xCAFEDEAD. RADEON_INFO_ACCEL_WORKING2 went from 0 to 1.

I booted Helge's for-next at 99c5e75c77b8 (7.4-rc6) both ways, with
all seven IOMMU patches and no separate Radeon fixes. Both runs used
four PA8800 CPUs online, 64-bit SMP, R300_cp.bin and PCI GART
(agpmode=3D-1, gartsize=3D64). This path already clears WC, which points
to 2/5, though I didn't bisect.

My 32-bit test passed 320 NOP IB submissions (64 solo, 256 across
four concurrent clients). Each client wrote to a mapped 64 KiB GTT
BO from the CPU and used both read-only and write-domain relocations.
All GEM_WAIT_IDLE calls and CPU readbacks passed. The GPU never touched
the payload, so GPU-to-CPU visibility remains open. I didn't run Mesa
or Piglit.

> - Patch 3 clears _PAGE_DIRTY under the PTE lock, but the TLB miss
>   handlers don't take that lock unless CONFIG_TLB_PTLOCK=3Dy. A miss on

Would enabling it be enough? I had TLB_PTLOCK off and split PTE locks
on (PA20, NR_CPUS=3D32). With TLB_PTLOCK=3Dy, entry.S would take
mm->page_table_lock via CR28, while pte_offset_map_lock() takes the
per-table lock. I'd keep 4/5's full flush on SMP until TLB fills and the
dirty-bit clearings are serialized.

On 2/5, should we flush the vmap alias or fail the mapping if a
fragmented ring or IB pool forces a fallback to ttm_bo_kmap()?

Does your VRAM fix cover r300_mc_init()? VRAM is at 0xffffffffc0000000
and GTT at 0xffffffffbc000000. In r100_copy_blit(), offset >> 10
appears to spill into the pitch field (0xfff00000 vs 0x10300000 for
a 4 KiB stride at the VRAM base). I left the move test off for that
reason. The baseline skipped it when acceleration failed.

>   another CPU can leave a dirty TLB entry for a clean PTE, and we then
>   miss a flush. Is that acceptable, or should this depend on
>   CONFIG_TLB_PTLOCK? On the C8000 that option made no measurable
>   difference with one thread, but TLB misses took 6 to 7 times as long
>   with four threads in one process.
>
> Userptr BOs and BOs mapped through a dma-buf are not flushed. Mesa's
> r600 driver doesn't expose userptr on big-endian.
>
> The series applies on its own, but a C8000 also needs "parisc: iommu:
> fixes for large mappings and IOVA exhaustion", "drm/radeon: bug fixes
> found on an HP C8000" and big-endian fixes for Mesa's r600 driver. With
> those, my GPU reset series and a patch that clears new VRAM buffers, a
> full piglit run had 11652 passes, 6 warnings and no failures. The
> warnings are all from ext_framebuffer_multisample_blit_scaled. With only
> patches 1 and 2 of this series, texwrap and fbo-generatemipmap-formats
> fail.
>
> I used Claude to write these patches.
>Also there as been some work on the use of Use strscpy() instead of the de=
precated strcpy().
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
> Matt Turner (5):
>       drm: disable write-combined GTT memory on parisc
>       drm/radeon: make ring and IB writes visible to the GPU on parisc
>       parisc: add flush_mapping_user_aliases()
>       drm/radeon: flush userspace aliases of GTT BOs in each command stre=
am
>       drm/radeon: flush only written pages of GPU-read GTT BOs
>
>  arch/parisc/include/asm/cacheflush.h   |  3 ++
>  arch/parisc/kernel/cache.c             | 65 ++++++++++++++++++++++++++++=
+
>  drivers/gpu/drm/radeon/radeon_cs.c     |  4 ++
>  drivers/gpu/drm/radeon/radeon_object.c | 75 ++++++++++++++++++++++++++++=
++++--
>  drivers/gpu/drm/radeon/radeon_object.h |  6 +++
>  include/drm/drm_cache.h                |  8 ++++
>  6 files changed, 157 insertions(+), 4 deletions(-)
> ---
> base-commit: 1fe77ae4352dad3841cca7eba06b14d7e08d4147
> change-id: 20261220-b4-parisc-radeon-coherency-4062026e5714
>
> Best regards,
> --
> Matt Turner <mattst88@gmail.com>
>
>

Magnus Lindholm
