Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6E5606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 07:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPrWKVm+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 01BFF112D4B;
	Fri, 11 Dec 2026 07:21:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B0435112D6E
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 07:21:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 99A8944389;
 Fri, 11 Dec 2026 07:21:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D55D1F00A04;
 Fri, 11 Dec 2026 07:21:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973682;
 bh=rknC+ly64Ai5dv+ax/Nu03xQi7WOS9qCfMDHesyjPaY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=FPrWKVm+uT9+lBcvBgjzLX92E2gPTKoHCW6XhqghoREYa6sgUUTAz5u49wjdyGGfD
 luTg+w5ehFOONhE6u0dfOdEqFK0i0kCWfKNGQOsE83+y6oFp/PhjGk5n45Inzmh2iU
 BNAVu/eddfuwWplWWWuw8t7jXcssZmIncNit5mukbGMV6Fk95qs9rMy+CqphyUtPIZ
 +QqNqDNV0/JXC+0uCUP7dV+WJOqME9UepSbQ+1x7ZqMZlHwTj/VAhx02REqbe6z+D1
 oADPb2yuZ0t1UWvu0yN5w11PmS0LTrIhkR5pt6Am1xFFK4rApscuUcHf9QTv+F8qrv
 r1zcZvWHSK5aw==
Message-ID: <sashiko-outbox-262762@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: propagate VM PTE update errors from CPU
 updates
To: "Flora Cui" <flora.cui@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261211065706.2883683-1-flora.cui@amd.com>
References: <20261211065706.2883683-1-flora.cui@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 07:21:22 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Critical] drm/amdgpu: stack UAF on tlb_flush_waitlist in
  amdgpu_vm_update_range()
- [High] drm/amdgpu: missing HDP/TLB flush after partial CPU writes on
  update error
- [Medium] drm/amdgpu: SDMA job and IB leak in amdgpu_vm_update_range()
  on error
- [Medium] drm/amdkfd: keeping bitmap_mapped on unmap error remaps
  NO_ACCESS GPU
- [Low] drm/amdgpu: missing Fixes trailer on VM PTE error-propagation
  bug fix
--

commit fed4100d3eac7bc4ead21e1793c5c0a87a327dd9
Author: Flora Cui <flora.cui@amd.com>

> drm/amdgpu: propagate VM PTE update errors from CPU updates
>
> amdgpu_vm_pte_update_flags() discarded the return value of
> update_funcs->update(). With CPU page-table updates that wait is
> interruptible, so a signal can make amdgpu_vm_cpu_update() return
> before any PTE is written. Callers such as the KFD SVM MMU notifier
> (unlocked unmap, no sync object) then treated the update as success
> while GPU PTEs could still be valid, allowing the CPU side to free
> pages the GPU could still access.
>
> Return the update error from amdgpu_vm_pte_update_flags() and
> amdgpu_vm_ptes_update(). For unlocked updates use a non-interruptible
> reservation wait. In svm_range_unmap_from_gpus(), clear bitmap_mapped
> only after a successful unmap so a failed GPU is retried later.
>
> Signed-off-by: Flora Cui <flora.cui@amd.com>

[Severity: Low]
This fixes pre-existing bugs in VM PTE error propagation and SVM unmap
tracking.  Should it include Fixes tags?

  Fixes: c3546695830e ("drm/amdgpu: use the new VM backend for PTEs")
  Fixes: 81417bea8755 ("drm/amdgpu: explicitly sync VM update to PDs/PTs")
  Fixes: b96f26104946 ("drm/amdkfd: Unmap svm range from GPU set to no-acce=
ss")

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_vm_pt.c
> index 8f1e0bc7d65ae..b3f3d652d5930 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c

[ ... ]

> @@ -919,9 +919,11 @@ int amdgpu_vm_ptes_update(struct amdgpu_vm_update_pa=
rams *params,
>  			trace_amdgpu_vm_update_ptes(params, frag_start, upd_end,
>  						    min(nptes, 32u), dst, incr,
>  						    upd_flags);
> -			amdgpu_vm_pte_update_flags(params, to_amdgpu_bo_vm(pt),
> -						   cursor.level, pe_start, dst,
> -						   nptes, incr, upd_flags);
> +			r =3D amdgpu_vm_pte_update_flags(params, to_amdgpu_bo_vm(pt),
> +						       cursor.level, pe_start, dst,
> +						       nptes, incr, upd_flags);
> +			if (r)
> +				return r;

[Severity: Critical]
Can returning early here cause a stack use-after-free on
params->tlb_flush_waitlist in amdgpu_vm_update_range()?

During a locked multi-iteration update, an earlier iteration can overwrite
a parent PDE and move live child PT entries onto stack-allocated
params.tlb_flush_waitlist via amdgpu_vm_pt_add_list().

If a later iteration fails here (for example, a signal returning
-ERESTARTSYS from the interruptible wait in amdgpu_vm_cpu_update()),
amdgpu_vm_update_range() jumps to error_free and returns without calling
amdgpu_vm_pt_free_list().

Those live child PT entries remain linked into the freed stack frame, so a
subsequent list_del() in amdgpu_vm_pt_free() corrupts stack memory.

[Severity: High]
Does aborting mid-range on a CPU update leave partial page-table writes
unflushed?

Unlike SDMA updates, amdgpu_vm_cpu_update() writes PTEs directly on each
iteration via amdgpu_gmc_set_pte_pde().  If a later iteration returns
-ERESTARTSYS, amdgpu_vm_update_range() jumps to error_free and skips both
amdgpu_vm_cpu_commit() and amdgpu_vm_tlb_flush().

This leaves earlier page-table writes without an HDP flush, vm->tlb_seq
increment, or GPU TLB invalidation, breaking page-table and TLB coherency.

[Severity: Medium]
Does propagating an error from amdgpu_vm_sdma_update() leak params.job and
its IB suballocation?

amdgpu_vm_sdma_prepare() allocates params.job with an IB from
adev->ib_pools.  If drm_sched_job_add_dependency() fails with -ENOMEM in
amdgpu_vm_sdma_update(), amdgpu_vm_update_range() jumps to error_free
without calling amdgpu_job_free(params.job).

This leaks the job and permanently pins IB pool space.  Note that if
error_free frees params.job, amdgpu_vm_sdma_commit() also needs to clear
p->job =3D NULL after amdgpu_job_submit() to avoid a double free.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/a=
mdkfd/kfd_svm.c
> index 3356894ded960..4fa4b6b9abcf9 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c

[ ... ]

> @@ -1515,6 +1509,13 @@ svm_range_unmap_from_gpus(struct svm_range *prange=
, unsigned long start,
>  			if (r)
>  				break;
>  		}
> +
> +		/* Keep the bit on failure so a later unmap still visits this GPU. */
> +		if (prange->start =3D=3D start && prange->last =3D=3D last) {
> +			pr_debug("unmap svms 0x%p prange 0x%p from gpu_idx 0x%x\n",
> +				 prange->svms, prange, gpuidx);
> +			clear_bit(gpuidx, prange->bitmap_mapped);
> +		}

[Severity: Medium]
Can keeping gpuidx set in prange->bitmap_mapped on unmap failure cause a
NO_ACCESS GPU to be remapped?

When KFD_IOCTL_SVM_ATTR_NO_ACCESS is combined with
KFD_IOCTL_SVM_ATTR_SET_FLAGS, svm_range_needs_unmap() ignores the error
from svm_range_unmap_from_gpus(), clears bitmap_needs_unmap, and returns
false because bitmap_mapped is still non-empty.

svm_range_set_attr() then calls svm_range_validate_and_map(), whose
xnack_enabled branch builds ctx->bitmap from bitmap_mapped | bitmap_aip
without masking by bitmap_access, mapping valid PTEs back onto the
NO_ACCESS GPU.

Because bitmap_access, bitmap_aip, and bitmap_needs_unmap are already
cleared, a subsequent retry of KFD_IOCTL_SVM_ATTR_NO_ACCESS is also
treated as a no-op by svm_range_is_same_attrs().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211065706.2883=
683-1-flora.cui@amd.com?part=3D1
