Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A976606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 20:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FmykDriD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 96D5910E7EF;
	Fri, 18 Dec 2026 20:48:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD6C010E7EF
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 20:48:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6CB1A43643;
 Fri, 18 Dec 2026 20:48:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E0711F000D9;
 Fri, 18 Dec 2026 20:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797626910;
 bh=tAII6nHLgd1epoGARe+4NboijPT3hHp+5tDb0NQfGic=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=FmykDriDTxyUZe4O9RY3j2dbtKCDoNf2hg+vAI8ZFvRXqz6wmSC7aShnXqF9UJcrk
 wT1quVVc80NSoLjprRL3oTUpFYthWWR9eBLlZkfntrkbV1940KqMvdId8UzSkw2bD3
 hytZ77fjlfwbGiLuO9LkkLNtGzoPMm3AnXyK0jIn9DbHtunun22MMiGRXIjBt28+nX
 dVGERNCvnnvcqJpa0JpZryULJiBFrDsbo8S8xqQfpxnCDgH+hbTlWQ/ft7FNRuy0WD
 8UuFG4C+ISJ1vAzwqg1Q9B+nA5Al1XIfotarlnfwB685UGx+fhtVJ/j3TOlbGtPt6q
 QnHoY5pozIdXQ==
Message-ID: <sashiko-outbox-278650@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: attach KFD eviction fence for all compute
 context BOs
To: "Gang Ba" <gang.ba@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218202932.339205-1-gang.ba@amd.com>
References: <20261218202932.339205-1-gang.ba@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 20:48:29 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Critical] drm/amdgpu: KFD eviction fence lost on restore for
  non-kfd_bo_list GEM BOs
- [High] drm/amdgpu: userptr BO open in compute VM triggers WARN and
  -EINVAL
- [High] drm/amdgpu: sync GPU waits and process_info->lock in
  amdgpu_gem_object_open()
- [High] drm/amdgpu: amdgpu_gem_object_open() resurrects revoked UALink
  NPA BOs
- [Medium] drm/amdgpu: GDS/GWS/OA BOs eagerly validated on compute VM
  open
- [Medium] drm/amdgpu: KFD eviction fence not unwound when
  amdgpu_gem_object_open() fails
- [Medium] drm/amdgpu: KFD eviction fence not detached in
  amdgpu_gem_object_close()
- [Medium] drm/amdgpu: unlocked read of allowed_domains in
  amdgpu_gem_object_open()
--

commit a3dd20dba57f5cf4b8adca77eb1213708d1d9bf5
Author: Shiyuan Li <acitewhite@gmail.com>

drm/amdgpu: attach KFD eviction fence for all compute context BOs

This commit extends KFD eviction fence attachment in
amdgpu_gem_object_open() from dynamic DMA-buf imports to all
non-always-valid BOs in compute contexts, validating them in
abo->allowed_domains instead of forcing GTT.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_gem.c
> index 65e7dd4aa14f6..3025dd600da3e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> @@ -251,28 +251,26 @@ static int amdgpu_gem_object_open(struct drm_gem_ob=
ject *obj,
>  	    !amdgpu_vm_is_bo_always_valid(vm, abo))
>  		return -EPERM;
> =20
> -	/* Validate and add eviction fence to DMABuf imports with dynamic
> -	 * attachment in compute VMs. Re-validation will be done by
> -	 * amdgpu_vm_validate. Fences are on the reservation shared with the
> -	 * export, which is currently required to be validated and fenced
> -	 * already by amdgpu_amdkfd_gpuvm_restore_process_bos.
> +	/*
> +	 * Attach the KFD eviction fence for all non-always-valid BOs in
> +	 * compute contexts. This ensures TTM waits for the KFD process's
> +	 * queues to be evicted before handing physical frames to another
> +	 * process, preventing cross-process VRAM aliasing.
>  	 *
>  	 * This runs before the BO is added to the VM: drm_gem_handle_create_ta=
il()
>  	 * does not call the close() callback when open() fails, so nothing that
>  	 * would need unwinding may exist yet.
>  	 *
> -	 * Nested locking below for the case that a GEM object is opened in
> -	 * kfd_mem_export_dmabuf. Since the lock below is only taken for import=
s,
> -	 * but not for export, this is a different lock class that cannot lead =
to
> -	 * circular lock dependencies.
> +	 * Use nested locking for the case that a GEM object is opened in
> +	 * kfd_mem_export_dmabuf. This is a different lock class that cannot
> +	 * lead to circular lock dependencies.
>  	 */
>  	if (vm->is_compute_context && vm->process_info &&
> -	    drm_gem_is_imported(obj) &&
> -	    dma_buf_is_dynamic(obj->import_attach->dmabuf)) {
> +	    !amdgpu_vm_is_bo_always_valid(vm, abo)) {

[Severity: Critical]
Can non-kfd_bo_list BOs lose their KFD eviction fence after a restore
cycle?

Non-always-valid GEM BOs created via DRM_IOCTL_AMDGPU_GEM_CREATE (such as
hipMemCreate VMM buffers) are neither on process_info->kfd_bo_list nor
sharing peer_vm->root.bo->tbo.base.resv.  When an eviction signals
process_info->eviction_fence, amdgpu_amdkfd_gpuvm_restore_process_bos()
creates a new fence and only re-attaches it to kfd_bo_list entries and
peer_vm->root.bo, while amdgpu_vm_validate() skips unlocked BOs.

On the next TTM eviction, these BOs still hold only the old signaled
fence, so TTM can hand their physical VRAM frames to another process
without stopping KFD queues, causing cross-process VRAM aliasing.  Opening
a BO while process_info->eviction_fence is already signaled hits the same
gap because open() does not check dma_fence_is_signaled() and restore
never attaches the replacement fence.

[Severity: High]
Will opening a userptr BO in a compute VM trigger a WARN and return
-EINVAL?

amdgpu_gem_userptr_ioctl() allocates a non-always-valid BO, sets the
userptr via amdgpu_ttm_tt_set_userptr(), and calls drm_gem_handle_create()
-> amdgpu_gem_object_open().  Without the drm_gem_is_imported() check,
userptr BOs reach amdgpu_amdkfd_bo_validate_and_fence() ->
amdgpu_amdkfd_bo_validate(), which hits
WARN(amdgpu_ttm_tt_get_usermm(bo->tbo.ttm), "Called with userptr BO") and
returns -EINVAL.

This breaks DRM_IOCTL_AMDGPU_GEM_USERPTR on compute VM fds and panics
systems with panic_on_warn=3D1.  amdgpu_gem_userptr_ioctl() also drops its
runtime PM reference before drm_gem_handle_create(), so validating here
runs without a runtime PM reference.

[Severity: Medium]
Is vm->process_info->eviction_fence ever detached when the handle is
closed?

amdgpu_gem_object_close() only detaches the userqueue fence via
amdgpu_evf_mgr_detach_fence(), and amdgpu_amdkfd_remove_all_eviction_fences=
()
only runs on final BO destruction and only cleans the private
&bo->tbo.base._resv.  Closing a handle to a shared, exported, or imported
BO therefore leaves the compute process's eviction fence on the
reservation object, causing spurious KFD queue evictions whenever another
user moves or evicts the BO and pinning the fence's mmgrab(mm) reference.

>  		mutex_lock_nested(&vm->process_info->lock, 1);
>  		if (!WARN_ON(!vm->process_info->eviction_fence))
>  			r =3D amdgpu_amdkfd_bo_validate_and_fence(abo,
> -					AMDGPU_GEM_DOMAIN_GTT,
> +					abo->allowed_domains,
>  					&vm->process_info->eviction_fence->base);
>  		mutex_unlock(&vm->process_info->lock);

[Severity: High]
Can importing a revoked UALink NPA dmabuf on the same device resurrect it
with an arbitrary NPA address range?

amdgpu_ualink_map_npa_to_dmabuf() creates an unpinned
AMDGPU_GEM_DOMAIN_NPA BO bound to a remote-granted [npa_addr, npa_addr +
size) window, and amdgpu_ualink_invalidate_import_mappings() revokes it by
validating with an empty placement, gutting bo->tbo.resource to NULL.
When userspace later imports that dmabuf fd on the same device,
amdgpu_gem_prime_import() returns the original gutted BO directly and
amdgpu_gem_object_open() validates it with abo->allowed_domains.

amdgpu_bo_placement_from_domain() resets fpfn and lpfn to 0 for
AMDGPU_GEM_DOMAIN_NPA, so ttm_bo_validate() allocates an arbitrary free
NPA range starting from PFN 0, bypassing remote revocation and letting
AMDGPU_GEM_VA map ungranted NPA fabric addresses.

[Severity: High]
Does validating every compute-context BO here serialize allocations behind
vm->process_info->lock and synchronous SDMA clear waits?

amdgpu_gem_create_ioctl() sets AMDGPU_GEM_CREATE_VRAM_CLEARED, submitting
async SDMA clear jobs (AMDGPU_FENCE_OWNER_UNDEFINED) right before
drm_gem_handle_create() calls amdgpu_gem_object_open().
amdgpu_amdkfd_bo_validate_and_fence() calls
amdgpu_amdkfd_bo_validate(..., true) -> amdgpu_bo_sync_wait(bo,
AMDGPU_FENCE_OWNER_KFD, false), which blocks uninterruptibly on those SDMA
clear fences.

Every VRAM allocation touching dirty blocks now stalls the CPU until SDMA
finishes clearing, and holding the process-wide vm->process_info->lock
across uninterruptible validation and GPU waits serializes all concurrent
threads and GPUs in the KFD process.

[Severity: Medium]
Should GDS, GWS, and OA BOs be excluded from eager validation at open
time?

amdgpu_bo_create() places AMDGPU_GEM_DOMAIN_GDS, GWS, and OA BOs initially
in AMDGPU_GEM_DOMAIN_CPU so scarce on-chip slots are only claimed at
command submission.  On GPUs where those pools have zero size,
amdgpu_ttm_init_on_chip() skips registering the TTM manager, so validating
into abo->allowed_domains here makes DRM_IOCTL_AMDGPU_GEM_CREATE fail with
-ENOSPC.

On GPUs that have those pools, open() claims the scarce slots immediately
and amdgpu_ttm_bo_eviction_valuable() refuses to evict the process's own
KFD-fenced BOs, breaking overcommit within the process.

[Severity: Medium]
Is reading abo->allowed_domains without holding abo->tbo.base.resv a data
race with AMDGPU_GEM_OP_SET_PLACEMENT?

CPU0                              CPU1
amdgpu_gem_op_ioctl()             amdgpu_gem_object_open()
  drm_exec_lock_obj(bo)             mutex_lock_nested(&process_info->lock, =
1)
  bo->allowed_domains =3D VRAM
                                    read abo->allowed_domains  <-- data race
  bo->allowed_domains |=3D GTT
  drm_exec_fini()
                                    amdgpu_amdkfd_bo_validate_and_fence(
                                      abo, VRAM, ...)

On a same-device shared BO, CPU1 can observe the transient VRAM-only value
between the two stores and fail validation with -ENOMEM under VRAM
pressure instead of falling back to GTT.  Reading allowed_domains after
amdgpu_bo_reserve() avoids the race.

[Severity: Medium]
What happens to the attached KFD eviction fence if
amdgpu_gem_object_open() fails later?

After amdgpu_amdkfd_bo_validate_and_fence() adds
vm->process_info->eviction_fence to abo->tbo.base.resv, any failure in
drm_exec_prepare_obj(), amdgpu_vm_lock_pd(), amdgpu_vm_bo_add(), or
amdgpu_evf_mgr_attach_fence() jumps to out_unlock without removing it.
On a shared BO opened via DRM_IOCTL_GEM_OPEN or same-device PRIME import,
the failed process's eviction fence stays on the shared reservation
object, causing spurious KFD queue evictions and pinning its mmgrab(mm)
reference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218202932.3392=
05-1-gang.ba@amd.com?part=3D1
