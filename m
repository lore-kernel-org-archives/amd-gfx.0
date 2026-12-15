Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 654FD606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 16:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3IV0IoY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0266C1120B0;
	Tue, 15 Dec 2026 16:06:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB1B01120B0
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 16:06:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D823760F36;
 Tue, 15 Dec 2026 16:06:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AF871F01564;
 Tue, 15 Dec 2026 16:06:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797350791;
 bh=NOjg06vx6bifNfgjkhz4Sr6NMTUai9r3ET46RRFXFO0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=I3IV0IoYvC1M4W/fDZ33pdvY0qUgigb0LZgCC5iU0kgi+0hAxg4g/o+VXz4KMe6ps
 u+ZUbO2PzyaXIOJv3qfxAgQv2nefLP3VyIk0KVBa3JRYCqu6HN8C+90rNwbO8AvyW8
 XkpG4sMDK3Kdq0WkOnulwe++ayFH27rbnf3ym8p8PPpg1495ZnWJARVqiUU+eX6rYu
 ce4aRLWAZSUUDruJT6gVzt3TlkgXOeOabqV7ZEglZ3fPjVzCAQVcIAMgSkiSoLeuAq
 yTlJdUtcTPatuzXCegBjI4YlDtMzpUTTILhOJ0VyOalwRd8tGgBz5Cqy4G2NVabeRs
 ZMQEqCKmXa91g==
Message-ID: <sashiko-outbox-271042@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/amdkfd: clear freed mappings before restarting
 KFD queues
To: "Amir Shetaia" <amir.shetaia@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215154741.1597626-1-amir.shetaia@amd.com>
References: <20261213223446.684391-1-amir.shetaia@amd.com>
 <20261215154741.1597626-1-amir.shetaia@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 16:06:31 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] drm/amdkfd: vm_clear_freed() skips vm->last_tlb_inv wait
  when vm->freed empty
- [Medium] drm/amdkfd: per-mapping flush_tlb in amdgpu_vm_clear_freed()
  causes KIQ storm
--

commit 5a5dcbc7080f5ebed3fb3e8c0d29a97148f97f88
Author: Amir Shetaia <amir.shetaia@amd.com>

drm/amdkfd: clear freed mappings before restarting KFD queues

This commit adds vm_clear_freed() to drain vm->freed and sync its TLB
invalidation fence in KFD's VM validation and GPU mapping paths, and runs
validate_invalid_user_pages() even when userptr_inval_list is empty.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> index b5e9647911827..5bd304ed9c50e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> @@ -1361,8 +1361,30 @@ static int map_bo_to_gpuvm(struct kgd_mem *mem,
>  	return ret;
>  }
> =20
> +/* DELAY_UPDATE unmaps leave valid PTEs on vm->freed and KFD has no CS t=
o clear
> + * them. If the VM can't be updated, fail so the queues stay stopped.
> + */
> +static int vm_clear_freed(struct amdgpu_vm *vm, struct amdgpu_sync *sync)
> +{
> +	int ret;
> +
> +	if (list_empty(&vm->freed))
> +		return 0;
> +	if (!amdgpu_vm_ready(vm))
> +		return -EBUSY;
> +
> +	ret =3D amdgpu_vm_clear_freed(amdgpu_ttm_adev(vm->root.bo->tbo.bdev),
> +				    vm, &vm->last_update);

[Severity: Medium]
Can calling amdgpu_vm_clear_freed() on a compute VM with many delayed unmaps
cause a storm of KIQ TLB flushes?

amdgpu_vm_clear_freed() passes flush_tlb =3D true to amdgpu_vm_update_range=
()
for every entry on vm->freed.  Since amdgpu_vm_make_compute() sets
vm->need_tlb_fence =3D true, draining N delayed unmaps queues N separate
amdgpu_tlb_fence_work items, each issuing an all-hub PASID TLB flush.

Under memory pressure during eviction restore, amdgpu_vm_tlb_fence_create()
falls back to inline dma_fence_wait() and TLB flushes per mapping while
holding process_info->lock and all BO/PD locks.  Coalescing the TLB flush to
the final cleared mapping would avoid this.

> +	if (ret)
> +		return ret;
> +
> +	/* Compute VMs invalidate the TLB asynchronously, wait for that too */
> +	return amdgpu_sync_fence(sync, vm->last_tlb_inv, GFP_KERNEL);
> +}

[Severity: Critical]
Can returning early on an empty vm->freed let KFD queues restart before an
in-flight vm->last_tlb_inv completes?

In amdgpu_amdkfd_gpuvm_restore_process_bos(), process_validate_vms() can
drain vm->freed for one VM and then fail on a later VM or PTE update.  The
validate_map_fail path frees sync_obj without waiting, so on the retry
vm->freed is empty and vm_clear_freed() skips syncing vm->last_tlb_inv.

Nothing else in the restore path waits for it: amdgpu_vm_tlb_flush() attach=
es
vm->last_tlb_inv with DMA_RESV_USAGE_BOOKKEEP, which amdgpu_sync_resv()
skips, and restore_process_queues_cpsch() does not flush the TLB.  Queues c=
an
then resume with stale TLB entries pointing to freed physical pages.

Always syncing vm->last_tlb_inv even when vm->freed is empty would close th=
is
gap, since it starts as a signaled stub fence in amdgpu_vm_init().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215154741.1597=
626-1-amir.shetaia@amd.com?part=3D1
