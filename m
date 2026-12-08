Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454F1606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 15:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZVU8NMHf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D9C6F10FB88;
	Tue,  8 Dec 2026 15:26:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB3E710FB88
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 15:26:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A6987441D1;
 Tue,  8 Dec 2026 15:26:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C4811F00A12;
 Tue,  8 Dec 2026 15:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796743576;
 bh=FFIBHI1NFd0MgPX/3uLl0b8Qr3vi/CVLRbIpmWezE3g=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ZVU8NMHf2/GcQy4BdIh8qNdKuxYRehpTdYPyOu00xfKmYJc6FO6BZBNnLz9T+ygSE
 FnS4Bs9oSICzLUUPUfCFiGyE5XQ2UMbdJSBfHi2GdbqGbJx4xdaSjfNarj8k2ccCs8
 CUuAm3uDzNWO+2v+I5jDC2tIylTmmB7OQU/Bom1sttX6HDJyVQ502ZN38A2l45CRVe
 IAxMkexGKFVYDo3INsJJ37vKJ/K2C8HCXZWqsTm/6MucgfxzHU1h/bGmVOILO1vydV
 6WciAeXel5wqEfFCR5i27gK/WB/DMCFh0ekoRbBK3VEIoT0XhiycwL4ZbnfmlEme+L
 gO+IWKhZY4q5A==
Message-ID: <sashiko-outbox-256891@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/7] drm/amdgpu: Extend listing of buffer handles
 with the userptr object flag
To: "Tvrtko Ursulin" <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261208150920.40443-5-tvrtko.ursulin@igalia.com>
References: <20261208150920.40443-1-tvrtko.ursulin@igalia.com>
 <20261208150920.40443-5-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 15:26:16 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/amdgpu: unlocked bo->tbo.ttm UAF in
  amdgpu_gem_list_handles_ioctl()
- [Medium] drm/amdgpu: stubbed amdgpu_ttm_tt_is_userptr() misclassifies
  userptr BOs
- [Low] drm/amdgpu: commit message names wrong ioctl and omits userptr
  union field
--

commit baf8f4556b17e983a277fbb4a57c9e7fe0641c2e
Author: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

drm/amdgpu: Extend listing of buffer handles with the userptr object flag

This commit adds AMDGPU_GEM_LIST_HANDLES_FLAG_IS_USERPTR to
DRM_IOCTL_AMDGPU_GEM_LIST_HANDLES and reports userptr flags and userspace
addresses via a new userptr union member in
struct drm_amdgpu_gem_list_handles_entry.

> Add a new flag (AMDGPU_GEM_LIST_HANDLES_FLAG_IS_USERPTR) to the
> DRM_IOCTL_AMDGPU_GEM_LIST_CONTEXTS ioctl.
>
> This is required to allow for checkpoint and restore of userptr objects.
>
> The existing struct drm_amdgpu_gem_list_handles_entry is used with the
> userptr creation flags places in alloc_flags, while the alignment field
> contains the userspace address.

[Severity: Low]
The commit message names DRM_IOCTL_AMDGPU_GEM_LIST_CONTEXTS, whereas this
patch extends DRM_IOCTL_AMDGPU_GEM_LIST_HANDLES.  It also says the
alignment field holds the userspace address, while the patch turns
alignment into an anonymous union with a new userptr field.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_gem.c
> index 65e7dd4aa14f6..deaffdf66e5a9 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> @@ -1295,14 +1295,23 @@ int amdgpu_gem_list_handles_ioctl(struct drm_devi=
ce *dev, void *data,
> =20
>  		bo_entry =3D &bo_entries[bo_index];
> =20
> -		bo_entry->size =3D amdgpu_bo_size(bo);
> -		bo_entry->alloc_flags =3D bo->flags & AMDGPU_GEM_CREATE_SETTABLE_MASK;
> -		bo_entry->preferred_domains =3D bo->preferred_domains;
>  		bo_entry->gem_handle =3D id;
> -		bo_entry->alignment =3D (u64)bo->tbo.page_alignment << PAGE_SHIFT;
> -
> -		if (bo->tbo.base.import_attach)
> -			bo_entry->flags |=3D AMDGPU_GEM_LIST_HANDLES_FLAG_IS_IMPORT;
> +		bo_entry->size =3D amdgpu_bo_size(bo);
> +		if (amdgpu_ttm_tt_is_userptr(bo->tbo.ttm)) {

[Severity: Medium]
Can amdgpu_ttm_tt_is_userptr() misclassify live userptr BOs when
CONFIG_HMM_MIRROR=3Dy and CONFIG_DRM_AMDGPU_USERPTR=3Dn?

Commit "drm/amdgpu: Move amdgpu_ttm_tt_is_userptr() under conditional
compilation" stubs amdgpu_ttm_tt_is_userptr() to return false when
CONFIG_DRM_AMDGPU_USERPTR is disabled.

However, amdgpu_hmm.o is built under CONFIG_HMM_MIRROR and
amdgpu_gem_userptr_ioctl() is always compiled.  Calling
DRM_IOCTL_AMDGPU_GEM_USERPTR without AMDGPU_GEM_USERPTR_VALIDATE still
creates a live userptr BO with an active MMU notifier.

In that configuration, amdgpu_gem_list_handles_ioctl() takes the
non-userptr branch and omits the userptr flag, address, and flags.  For the
same reason, amdgpu_vm_bo_del() skips adev->notifier_lock despite an active
MMU notifier, and amdgpu_cs_p1_user_fence() fails to reject such BOs.

> +			u32 flags;
> +
> +			bo_entry->flags =3D AMDGPU_GEM_LIST_HANDLES_FLAG_IS_USERPTR;
> +			amdgpu_ttm_tt_get_userptr(&bo->tbo, &bo_entry->userptr,
> +						  &flags);
> +			bo_entry->alloc_flags =3D flags;

[Severity: High]
Can reading bo->tbo.ttm without bo->tbo.base.resv trigger a use-after-free
and leak kernel stack or slab memory to userspace?

amdgpu_gem_list_handles_ioctl() holds only filp->table_lock, which does not
protect bo->tbo.ttm (protected by bo->tbo.base.resv).  An unprivileged
render-node user can race DRM_IOCTL_AMDGPU_GEM_LIST_HANDLES against a
thread moving a normal GTT or SYSTEM BO to VRAM:

CPU0                                  CPU1
amdgpu_gem_list_handles_ioctl()       ...
  spin_lock(&filp->table_lock)          dma_resv_lock(bo->tbo.base.resv)
                                        ttm_bo_tt_destroy(&bo->tbo)
                                          amdgpu_ttm_backend_destroy()
                                            kfree(gtt)
  amdgpu_ttm_tt_is_userptr(...)
    gtt->usertask  <-- use-after-free
                                          bo->tbo.ttm =3D NULL
  amdgpu_ttm_tt_get_userptr(...)
    returns -EINVAL
  bo_entry->alloc_flags =3D flags  <-- uninitialized stack leak

Because amdgpu_ttm_tt_get_userptr() re-reads bo->tbo.ttm unlocked and its
-EINVAL return is ignored, an uninitialized 32-bit stack value in flags is
copied to userspace if bo->tbo.ttm became NULL in between.  If bo->tbo.ttm
is still dangling, gtt->userptr and gtt->userflags copy freed or
reallocated slab memory to userspace instead.

Collecting GEM references under filp->table_lock, dropping the spinlock,
and taking dma_resv_lock() before inspecting bo->tbo.ttm (while checking
amdgpu_ttm_tt_get_userptr() errors), or storing immutable userptr metadata
on struct amdgpu_bo, would avoid this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208150920.4044=
3-1-tvrtko.ursulin@igalia.com?part=3D4
