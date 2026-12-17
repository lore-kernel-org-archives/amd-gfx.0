Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E12606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 17:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMUZVNdp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D1DA113268;
	Thu, 17 Dec 2026 17:19:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F00D113259;
 Thu, 17 Dec 2026 17:19:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 40A216062B;
 Thu, 17 Dec 2026 17:19:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1B581F000D9;
 Thu, 17 Dec 2026 17:19:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797527971;
 bh=vmYo2pUX9T3oiDI28+gCifXqQIVUBhLDCs22wswaM30=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FMUZVNdp/6KcIocyUfN3n/V8vYAothI+3uPGFP390oy6pWNCVAHg4W955O9+cD4uR
 y6vWljMSzWrpVg3jzvQRrOO52YVdqsUmAcMg6kutLfkOxliq553Zal8huwJYxl672t
 UKyObObdk664Xrc4AHwTrJhAqRTIGMwkAdZsVfPa/AnLAxyLrS2agzEQQtFYmU4Zbm
 a33QR2tEZyjyo6MLoW7C+MTQAGqWpNfiufHnXFOYtSxlD8GNNLQAG0PGMfWavqKcwK
 x2x30G7IDQ0XE5niGfD4Qr5AP6h2zw/N8cvRJO9A9wfDPkQ7Fu2ujZYSzbg/pKje7l
 XOoITLp6nCfmA==
Message-ID: <sashiko-outbox-275750@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: keep GTT-fallback per-VM BOs on evicted list
To: "Kyle Bowers" <kyle@eski.dev>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-amdgpu-vm-gtt-fallback-v1-1-14dad87f7155@eski.dev>
References: <20261217-amdgpu-vm-gtt-fallback-v1-1-14dad87f7155@eski.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 17:19:30 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/amdgpu: per-CS PTE rewrite and TLB flush loop for
  GTT-fallback per-VM BOs
- [Medium] drm/amdgpu: missing visible VRAM and XCP size checks in
  preferred-domain check
--

commit 0ccc1b48983c973dbe0ff912dd01700e8ee807e8
Author: Kyle Bowers <kyle@eski.dev>

drm/amdgpu: keep GTT-fallback per-VM BOs on evicted list

This commit adds amdgpu_vm_bo_in_preferred_domain() to treat GTT as a
fallback domain for VRAM|GTT BOs on discrete GPUs, keeping GTT-resident
per-VM BOs on vm->always_valid.evicted so amdgpu_vm_validate() retries
moving them to VRAM.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd=
/amdgpu/amdgpu_vm.c
> index 592a018598baa..0321b00a71e31 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -389,6 +389,33 @@ void amdgpu_vm_update_stats(struct amdgpu_vm_bo_base=
 *base,
>  	spin_unlock(&vm->stats_lock);
>  }
> =20
> +/**
> + * amdgpu_vm_bo_in_preferred_domain - check if BO is in a preferred doma=
in
> + * @bo: BO to check
> + *
> + * On discrete GPUs, GTT is only a fallback when VRAM is also preferred
> + * (see amdgpu_bo_placement_from_domain()), so a GTT-resident VRAM|GTT BO
> + * is not in a preferred domain.
> + *
> + * Return: true if @bo is in a preferred domain, false otherwise.
> + */
> +static bool amdgpu_vm_bo_in_preferred_domain(struct amdgpu_bo *bo)
> +{
> +	struct amdgpu_device *adev =3D amdgpu_ttm_adev(bo->tbo.bdev);
> +	u32 domain;
> +
> +	if (!bo->tbo.resource)
> +		return false;
> +
> +	domain =3D amdgpu_mem_type_to_domain(bo->tbo.resource->mem_type);
> +	if (!(adev->flags & AMD_IS_APU) &&
> +	    (bo->preferred_domains & AMDGPU_GEM_DOMAIN_VRAM) &&
> +	    domain =3D=3D AMDGPU_GEM_DOMAIN_GTT)
> +		return false;
> +
> +	return (bo->preferred_domains & domain) !=3D 0;
> +}

[Severity: Medium]
Can this trap a BO permanently on vm->always_valid.evicted when it is too
large to fit in its VRAM placement window?

On non-ReBAR discrete GPUs, a VRAM|GTT per-VM BO larger than
visible_vram_size with AMDGPU_GEM_CREATE_CPU_ACCESS_REQUIRED (for example
after a CPU page fault in amdgpu_bo_fault_reserve_notify()) can never
migrate to VRAM.  The same holds for a BO larger than its XCP partition.

Because amdgpu_vm_bo_in_preferred_domain() still returns false, every
command submission enters amdgpu_vram_mgr_new() even when VRAM is empty,
acquires vram_mgr->lock, and runs gpu_buddy_alloc_blocks() until it fails
with -ENOSPC.

[ ... ]

> @@ -1459,9 +1485,7 @@ int amdgpu_vm_bo_update(struct amdgpu_device *adev,=
 struct amdgpu_bo_va *bo_va,
>  	 * next command submission.
>  	 */
>  	if (amdgpu_vm_is_bo_always_valid(vm, bo)) {
> -		if (bo->tbo.resource &&
> -		    !(bo->preferred_domains &
> -		      amdgpu_mem_type_to_domain(bo->tbo.resource->mem_type)))
> +		if (bo->tbo.resource && !amdgpu_vm_bo_in_preferred_domain(bo))
>  			amdgpu_vm_bo_evicted(&bo_va->base);
>  		else
>  			amdgpu_vm_bo_idle(&bo_va->base);

[Severity: High]
Will putting GTT-resident BOs back on vm->always_valid.evicted cause a
full PTE rewrite and GPU TLB flush on every command submission while VRAM
is full?

On each submission, amdgpu_vm_validate() validates every BO on
vm->always_valid.evicted and unconditionally marks it moved even when
ttm_bo_validate() keeps the existing GTT resource with zero bytes moved:

drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c:amdgpu_vm_validate() {
    ...
	list_for_each_entry_safe(bo_base, tmp, &vm->always_valid.evicted,
				 vm_status) {
		r =3D validate(param, bo_base->bo);
		if (r)
			return r;

		bo_base->moved =3D true;
		amdgpu_vm_bo_needs_update(bo_base);
	}
    ...
}

In the same submission, amdgpu_vm_handle_moved() calls
amdgpu_vm_bo_update(), which sees bo_va->base.moved, rewrites every PTE
over SDMA with DRM_SCHED_FENCE_DONT_PIPELINE on vm->last_update, bumps
vm->tlb_seq, and puts the BO back on vm->always_valid.evicted.

That stalls GFX and compute work behind redundant SDMA jobs and forces a
full VM TLB flush on every CS under VRAM pressure, or permanently for a
VRAM|GTT BO larger than total VRAM.  Only setting bo_base->moved and
moving to needs_update when the BO actually migrated would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-amdgpu-vm-=
gtt-fallback-v1-1-14dad87f7155@eski.dev?part=3D1
