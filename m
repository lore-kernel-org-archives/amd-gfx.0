Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21CB8606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 14:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nijrUt88
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB64210F621;
	Mon, 14 Dec 2026 14:13:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0610E10F621
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 14:13:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 30A8B618FD;
 Mon, 14 Dec 2026 14:13:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9DCB1F01564;
 Mon, 14 Dec 2026 14:13:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797257603;
 bh=nYATFMpVQPMLbFWm2wmftzioSchGNCeWiaJhai+eXU8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=nijrUt88MYYfGTqaXv/7kWBNkUnuIlFSRbAGHsa1m2SC1stMtkdyFrWuRbEKKMnCq
 6V20182ZGa/I4SD7yRe7GN84KDPdV8wjv57wK5xMML5+vwGiMbRPUqzRWuGuZ0L+eM
 egRSCapxrbNQjj9EF4KnBRvOjKAOMFvOIvZjRXY5lsGAArw/IE3USDvui7il1J8NLc
 JqMBcyhLO+v6NMeAl3pkfvKJYEa19CXPiu73kmM9Buy0HsKJyfBMjVEv6X5Jq6n97u
 pW+ulelZbFDXQlrv1MRoYKNlLqnUudaEO1oe2sGtLqHAHXPhD/66q4ZIAS0LO32la2
 zM80eCqTBfCCw==
Message-ID: <sashiko-outbox-268673@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] drm/amdkfd: add a secondary local memory pool on APUs
To: "Satya Devineni" <meghasri.devineni@gmail.com>,
 amd-gfx@lists.freedesktop.org
In-Reply-To: <20261213194302.42173-4-meghasri.devineni@gmail.com>
References: <20261213194302.42173-1-meghasri.devineni@gmail.com>
 <20261213194302.42173-4-meghasri.devineni@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 14:13:23 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/amdkfd: validating repurposed pad field breaks
  AVAILABLE_MEMORY UAPI
- [Medium] drm/amdkfd: __get_secondary_available_memory() overreports
  secondary GTT
- [Medium] drm/amdkfd: conflicting LOCAL_SECONDARY flags bypass
  accounting and pinning
- [Medium] drm/amdkfd: wrong small-BAR PUBLIC check for LOCAL_SECONDARY
  allocations
- [Medium] drm/amdkfd: amdgpu_amdkfd_account_vram_pin() over-credits GTT
  KFD BOs
--

commit c560073c042dded86b87eb9281111bd0e5156d2c
Author: Satya Devineni <meghasri.devineni@gmail.com>

drm/amdkfd: add a secondary local memory pool on APUs

This commit exposes the smaller of the VRAM carve-out and GTT on APUs as a
secondary local memory pool via a new topology heap type, allocation flag,
and available-memory ioctl flag.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> index 86a7f7748209f..2581f2500bf4a 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c

[ ... ]

> @@ -1751,6 +1776,64 @@ static size_t __get_available_memory(struct amdgpu=
_device *adev,

[ ... ]

> +static u64 __get_secondary_available_memory(struct amdgpu_device *adev)
> +{
> +	struct amdgpu_ras *con =3D amdgpu_ras_get_context(adev);
> +	u64 size =3D amdgpu_amdkfd_secondary_mem_size(adev);
> +	s64 available;
> +
> +	lockdep_assert_held(&kfd_mem_limit.mem_limit_lock);
> +
> +	if (amdgpu_amdkfd_secondary_mem_domain(adev) =3D=3D AMDGPU_GEM_DOMAIN_G=
TT)
> +		return min(__get_gtt_available_memory(), size);

[Severity: Medium]
Can this overreport free secondary GTT memory when the GTT resource manager
size is smaller than kfd_mem_limit.max_ttm_mem_limit, or when non-KFD
allocations use TTM_PL_TT?

__get_gtt_available_memory() subtracts kfd_mem_limit.ttm_mem_used from
max_ttm_mem_limit, so clamping to size afterward means the first
(max_ttm_mem_limit - size) bytes of GTT usage do not reduce the reported
available memory (for example when ttm.pages_limit exceeds system RAM or
amdgpu.gttsize caps GTT).  Non-KFD graphics allocations also consume
TTM_PL_TT without updating ttm_mem_used.

Subsequent secondary GTT allocations within the reported available size then
fail in amdgpu_gtt_mgr_new() with -ENOSPC.

> +
> +	/* An APU has one partition, so KFD VRAM pins are counted at index 0 */
> +	available =3D size
> +		- adev->kfd.secondary_vram_used
> +		- atomic64_read(&adev->vram_pin_size_xcp[0])
> +		- atomic64_read(&adev->vram_pin_size_common)
> +		+ atomic64_read(&adev->kfd.vram_pinned[0])
> +		- ESTIMATE_PT_SIZE(amdgpu_amdkfd_total_mem_size)
> +		- (con ? con->reserved_pages_in_bytes : 0);

[Severity: Medium]
Can adding back adev->kfd.vram_pinned[0] over-credit GTT-placed KFD BOs
that get pinned into VRAM?

amdgpu_amdkfd_account_vram_pin() credits kfd.vram_pinned[xcp_id] whenever
bo->kfd_bo is non-NULL, without checking whether bo->kfd_bo->domain is
AMDGPU_GEM_DOMAIN_VRAM.  If a GTT-placed KFD BO on an apu_prefer_gtt APU is
exported via dma-buf, imported into DRM on the same device, and pinned into
VRAM for display scanout, vram_pin_size_xcp[0] and kfd.vram_pinned[0] cancel
out even though the BO is not charged to secondary_vram_used.

That hides the pinned VRAM footprint from __get_secondary_available_memory()
and lets __amdgpu_amdkfd_reserve_mem_limit() admit secondary VRAM
allocations that later fail in TTM.  Checking bo->kfd_bo->domain !=3D
AMDGPU_GEM_DOMAIN_VRAM in amdgpu_amdkfd_account_vram_pin() and
amdgpu_amdkfd_account_vram_unpin() would keep the accounting symmetric.

[ ... ]

> @@ -1803,7 +1886,21 @@ int amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu(
>  	/*
>  	 * Check on which domain to allocate BO
>  	 */
> -	if (flags & KFD_IOC_ALLOC_MEM_FLAGS_VRAM) {
> +	if ((flags & KFD_IOC_ALLOC_MEM_FLAGS_LOCAL_SECONDARY) &&
> +	    (!(flags & KFD_IOC_ALLOC_MEM_FLAGS_VRAM) ||
> +	     !amdgpu_amdkfd_secondary_mem_size(adev)))
> +		return -EINVAL;

[Severity: Medium]
Does requiring KFD_IOC_ALLOC_MEM_FLAGS_VRAM break the small-BAR check in
kfd_ioctl_alloc_memory_of_gpu() for secondary allocations?

kfd_ioctl_alloc_memory_of_gpu() rejects any allocation with both
KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC and KFD_IOC_ALLOC_MEM_FLAGS_VRAM when
!kfd_dev_is_large_bar(dev), which only inspects local_mem_size_private of
the primary pool.  On a small-BAR APU with apu_prefer_gtt false, a secondary
allocation targets host-visible GTT yet is rejected with -EINVAL when PUBLIC
is set.

Conversely, with apu_prefer_gtt true, local_mem_size_private is 0, so
LOCAL_SECONDARY | VRAM | PUBLIC bypasses the small-BAR check and requests
AMDGPU_GEM_CREATE_CPU_ACCESS_REQUIRED on a small-BAR VRAM carve-out.  Gating
PUBLIC on the resolved target domain and actual VRAM visibility would handle
both cases.

> +
> +	if (flags & KFD_IOC_ALLOC_MEM_FLAGS_LOCAL_SECONDARY) {
> +		domain =3D alloc_domain =3D amdgpu_amdkfd_secondary_mem_domain(adev);

[Severity: Medium]
Can combining KFD_IOC_ALLOC_MEM_FLAGS_LOCAL_SECONDARY |
KFD_IOC_ALLOC_MEM_FLAGS_VRAM with other memory-type flags bypass secondary
VRAM accounting or pin a regular BO into GTT?

Nothing enforces mutual exclusivity among the memory-type flags.  Passing
LOCAL_SECONDARY | VRAM | GTT on an apu_prefer_gtt APU allocates in
AMDGPU_GEM_DOMAIN_VRAM here, but __amdgpu_amdkfd_reserve_mem_limit() checks
KFD_IOC_ALLOC_MEM_FLAGS_GTT before VRAM, leaving secondary_needed at 0 and
skipping the secondary VRAM limit check and secondary_vram_used accounting.

Similarly, combining LOCAL_SECONDARY | VRAM with DOORBELL or MMIO_REMAP
creates a regular VRAM-charged BO and then enters the doorbell/MMIO pin path
later in amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu(), pinning it into GTT
without an eviction fence or system/TTM accounting.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/a=
md/amdkfd/kfd_chardev.c
> index 2d4d05b601ddc..cd61320895f10 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
> @@ -1109,16 +1109,34 @@ static int kfd_ioctl_get_available_memory(struct =
file *filep,
>  					  struct kfd_process *p, void *data)
>  {
>  	struct kfd_ioctl_get_available_memory_args *args =3D data;
> -	struct kfd_process_device *pdd =3D kfd_lock_pdd_by_id(p, args->gpu_id);
> +	struct kfd_process_device *pdd;
>  	struct amdgpu_device *adev;
>  	size_t available;
> +	u32 domain;
> +
> +	if (args->flags & ~KFD_IOC_AVAILABLE_MEMORY_LOCAL_SECONDARY)
> +		return -EINVAL;

[Severity: High]
Does validating the repurposed pad field break existing userspace callers of
AMDKFD_IOC_AVAILABLE_MEMORY?

struct kfd_ioctl_get_available_memory_args previously had an unchecked __u32
pad field, and kfd_ioctl() copies the full _IOWR struct from userspace.
Existing binaries that allocate the struct on the stack and only initialize
gpu_id pass uninitialized bytes in args->flags, which will now fail with
-EINVAL or silently query the secondary pool instead of the primary one.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213194302.4217=
3-1-meghasri.devineni@gmail.com?part=3D3
