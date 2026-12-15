Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F25F9606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 14:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdFQ4LTP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E7D410E46B;
	Tue, 15 Dec 2026 14:24:03 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3B9FF10E46B
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 14:23:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9AF6D43447;
 Tue, 15 Dec 2026 14:23:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B15A1F01564;
 Tue, 15 Dec 2026 14:23:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797344636;
 bh=hjWTqNUrlB6ogPrA5oCqkDItYgnRBZnDHK2WZjZr070=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=AdFQ4LTPQbfnMcvJuLCX4D+xU4U13uAluInwFOv/mstUX0ohivWbkgdos6N+EvDHp
 d0LeSg9R3eAkYDqXwFI/TLwvwhHW5qLLwB/jWjbwTndHVaiGboxVUrEqXGSjKqPP0k
 rqDRJK0vP3avbAtFq0CmB9b4mHxD1mLdBg2aFUi/cnH1LVA9ggmQeuKl9H3UZZxQl7
 4sfjMVQgH7+t6VvP0VYyRp0U0xz52z9eckV/YQSPCNwF/wYlCTFUx2aR8hdixzwbPk
 HvLwmCkS9+zKC1+wMnjXFy2GqJHyfY4VX8FnYN9aA+E4PASZUWjBSHM4Qk2RAUQ2k1
 TKpbm4hHvSpdw==
Message-ID: <sashiko-outbox-270795@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: add a reschedule point to the HMM range walk
To: YuanShang <YuanShang.Mao@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215141054.1117685-1-YuanShang.Mao@amd.com>
References: <20261215141054.1117685-1-YuanShang.Mao@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 14:23:56 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/amdgpu: cond_resched() after break skips <=3D SZ_2G ranges
  in caller loops
- [Low] drm/amdgpu: missing Fixes tag for 0c8c0e7a9eeb in commit message
- [Low] drm/amdgpu: commit message wrongly claims only mmap_read_lock()
  is held
--

commit 87d3da8e8b1f7b33fec63040cc7c5b4e7637d373
Author: YuanShang <YuanShang.Mao@amd.com>

> drm/amdgpu: add a reschedule point to the HMM range walk
>
> amdgpu_hmm_range_get_pages() faults a userptr range in SZ_2G chunks
> with no reschedule point between iterations. KFD does not bound the
> size of a USERPTR allocation, so a 119.5 GiB userptr (95% of a 128 GB
> guest) takes about 60 chunks and close to a minute in one ioctl.
>
> On PREEMPT_NONE nothing breaks that up and the soft lockup watchdog
> fires:
>
>   watchdog: BUG: soft lockup - CPU#15 stuck for 26s! [kfdtest:2072]
>    kfd_ioctl_alloc_memory_of_gpu
>    amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu
>    amdgpu_ttm_tt_get_user_pages
>    amdgpu_hmm_range_get_pages
>    hmm_range_fault
>
> The allocation completes normally; only the reschedule point is
> missing. PREEMPT_VOLUNTARY kernels do not warn because might_resched()
> yields on the page allocation path there.
>
> The loop holds only mmap_read_lock() and hmm_range_fault() may sleep,
> so rescheduling between chunks is safe.

[Severity: Low]
Is this accurate about the locks held across the loop?

Even on the KFD allocation path shown above, kfd_ioctl_alloc_memory_of_gpu()
holds p->mutex and init_user_pages() holds process_info->lock, while
svm_range_restore_work() holds mmap_write_lock() along with several mutexes
and dma_resv locks.

All of those are sleepable locks so cond_resched() is still safe, but the
commit message should say that callers only hold sleepable locks.

>
> Signed-off-by: YuanShang <YuanShang.Mao@amd.com>

[Severity: Low]
Commit 0c8c0e7a9eeb ("drm/amdgpu: make an improvement on
amdgpu_hmm_range_get_pages") removed the schedule() call at the end of the
chunk loop.  Should this include:

  Fixes: 0c8c0e7a9eeb ("drm/amdgpu: make an improvement on amdgpu_hmm_range=
_get_pages")

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_hmm.c
> index 7badbdf2252c4..e0883af42473d 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
> @@ -207,6 +207,7 @@ int amdgpu_hmm_range_get_pages(struct mmu_interval_no=
tifier *notifier,
>  			break;
>  		hmm_range->hmm_pfns +=3D max_bytes >> PAGE_SHIFT;
>  		hmm_range->start =3D hmm_range->end;
> +		cond_resched();
>  	} while (hmm_range->end < end);
> =20
>  	hmm_range->start =3D start;

[Severity: Medium]
Can placing cond_resched() after the break still trigger soft lockups when
faulting many ranges of SZ_2G or smaller?

Any call covering SZ_2G or less exits through the break without reschedulin=
g.
Callers like amdgpu_cs_parser_bos(), where GEM userptr BOs are capped at
1 GiB by default, have no cond_resched() of their own, so faulting a large
working set on CONFIG_PREEMPT_NONE still triggers soft lockups or RCU stall=
s.

Moving cond_resched() before the hmm_range->end =3D=3D end check covers both
multi-chunk ranges and multi-BO caller loops.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215141054.1117=
685-1-YuanShang.Mao@amd.com?part=3D1
