Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2046D606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 17:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8obHn1p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B448D10EC29;
	Wed,  9 Dec 2026 17:43:20 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD3F010E898
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 17:43:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D610860E47;
 Wed,  9 Dec 2026 17:43:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D3DD1F0092B;
 Wed,  9 Dec 2026 17:43:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796838192;
 bh=LhqPqcdDk/pVr52ArSimALRy1yKU/a0Be2tQTiUa71c=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=I8obHn1pIvbri3pQnjfmrvpZX72oVr6755alAnnUMWyUxjKJF2uZrTUmBvIeH/D4F
 Ju9PaoeqmFqCnRLBzsZnP6V2Zhk9fWal85n6sW8nL4HOb1LjFqJfV34vQ7qXw/1l5F
 yl6uYSnRdwSRaYpLbXl6e2Vo1Sy2hWZNCcnyAh+YNQh/eY+vtfP6zZR04tBRKItHfV
 AjlbqvhNl8QUfNF/PetS+IWnA+EjrL9Mg5rpbQBVPFFpZvPgU0ET6mYRdu1Vh396C8
 7lKJh7ES/ozD98Wk1DoL15YR8LKm7/TluF35ryzCz0BO53zn02fq5XatvRgmuTa3Ti
 RSjA8qOnpHffA==
Message-ID: <sashiko-outbox-259311@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/7] drm/amdgpu: Extend listing of buffer handles
 with the userptr object flag
To: "Tvrtko Ursulin" <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209171337.57970-5-tvrtko.ursulin@igalia.com>
References: <20261209171337.57970-1-tvrtko.ursulin@igalia.com>
 <20261209171337.57970-5-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 17:43:12 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/amdgpu: unchecked/unlocked ttm read in
  amdgpu_gem_list_handles_ioctl()
- [High] drm/amdgpu: unlocked bo->tbo.ttm UAF in
  amdgpu_gem_list_handles_ioctl()
- [Medium] drm/amdgpu: internal AMDGPU_BO_FLAG_USERPTR leaked in
  amdgpu_gem_op_ioctl()
- [Medium] drm/amdgpu: AMDGPU_BO_FLAG_USERPTR leaks via
  AMDGPU_GEM_OP_GET_GEM_CREATE_INFO
- [Low] drm/amdgpu: AMDGPU_BO_FLAG_USERPTR collides with KFD bit 63 BO
  flag
- [Low] drm/amdgpu: commit message cites alignment instead of userptr
  union member
--

commit a6d00503d986388ded8fcdc5302c34d277c8c5ed
Author: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

drm/amdgpu: Extend listing of buffer handles with the userptr object flag

This commit adds AMDGPU_BO_FLAG_USERPTR to track userptr buffer objects and
extends DRM_IOCTL_AMDGPU_GEM_LIST_HANDLES to report userptr handles along
with their userspace address and creation flags.

> The existing struct drm_amdgpu_gem_list_handles_entry is used with the
> userptr creation flags places in alloc_flags, while the alignment field
> contains the userspace address.

[Severity: Low]
This isn't a bug, but the commit message says the alignment field contains
the userspace address, whereas the diff replaces alignment with an anonymous
union and populates the new userptr member instead.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_gem.c
> index 65e7dd4aa14f6..8ef04463cf12d 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
[ ... ]
> @@ -610,6 +613,7 @@ int amdgpu_gem_userptr_ioctl(struct drm_device *dev, =
void *data,
>  	bo->preferred_domains =3D AMDGPU_GEM_DOMAIN_GTT;
>  	bo->allowed_domains =3D AMDGPU_GEM_DOMAIN_GTT;
>  	bo->parent =3D amdgpu_bo_ref(fpriv->vm.root.bo);
> +	bo->flags |=3D AMDGPU_BO_FLAG_USERPTR;
>  	r =3D amdgpu_ttm_tt_set_userptr(&bo->tbo, args->addr, args->flags);

[Severity: Medium]
Does setting AMDGPU_BO_FLAG_USERPTR on bo->flags leak an internal flag bit
to userspace through amdgpu_gem_op_ioctl()?

In AMDGPU_GEM_OP_GET_GEM_CREATE_INFO, amdgpu_gem_op_ioctl() copies
robj->flags directly into info.domain_flags without masking out
AMDGPU_BO_INTERNAL_FLAGS.  Passing those returned domain_flags back into
DRM_IOCTL_AMDGPU_GEM_CREATE then fails with -EINVAL because bit 63 is not in
AMDGPU_GEM_CREATE_SETTABLE_MASK.  Masking with ~AMDGPU_BO_INTERNAL_FLAGS in
amdgpu_gem_op_ioctl() would keep internal flags out of the UAPI output.

[Severity: Medium]
Can AMDGPU_GEM_OP_GET_GEM_CREATE_INFO now expose bit 63 in
drm_amdgpu_gem_create_in.domain_flags for any GEM userptr BO?

Unlike amdgpu_gem_list_handles_ioctl(), AMDGPU_GEM_OP_GET_GEM_CREATE_INFO
does not filter robj->flags against UAPI-visible flags, so an unprivileged
render-node caller querying a userptr handle receives the undocumented
kernel-internal AMDGPU_BO_FLAG_USERPTR bit.

[ ... ]

> @@ -1295,14 +1299,23 @@ int amdgpu_gem_list_handles_ioctl(struct drm_devi=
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
> +		if (bo->flags & AMDGPU_BO_FLAG_USERPTR) {
> +			u32 flags;
> +
> +			bo_entry->flags =3D AMDGPU_GEM_LIST_HANDLES_FLAG_IS_USERPTR;
> +			amdgpu_ttm_tt_get_userptr(&bo->tbo, &bo_entry->userptr,
> +						  &flags);
> +			bo_entry->alloc_flags =3D flags;
> +		} else {

[Severity: High]
Can ignoring the return value of amdgpu_ttm_tt_get_userptr() leak 4 bytes of
uninitialized kernel stack memory to userspace in bo_entry->alloc_flags?

If the thread group leader that created a validated userptr BO exits while
another thread or process still holds the drm_file, gtt->usertask->mm
becomes NULL and amdgpu_ttm_tt_get_usermm() returns NULL.  That bypasses the
userptr checks in AMDGPU_GEM_OP_SET_PLACEMENT and amdgpu_bo_list_create(),
allowing a subsequent DRM_IOCTL_AMDGPU_CS to migrate the BO to VRAM via
ttm_bo_move_to_ghost(), which sets bo->tbo.ttm =3D NULL while
AMDGPU_BO_FLAG_USERPTR remains set.

On any later DRM_IOCTL_AMDGPU_GEM_LIST_HANDLES call,
amdgpu_ttm_tt_get_userptr() returns -EINVAL without writing *user_flags, so
the uninitialized stack variable flags is copied into bo_entry->alloc_flags
and returned to userspace via copy_to_user().

[Severity: High]
Can reading bo->tbo.ttm here without holding bo->tbo.base.resv cause a
use-after-free on struct amdgpu_ttm_tt?

amdgpu_gem_list_handles_ioctl() holds only filp->table_lock, which pins the
GEM object in filp->object_idr but does not protect bo->tbo.ttm.  Once the
creating process exits and gtt->usertask->mm becomes NULL, a second process
sharing the drm_file can set AMDGPU_GEM_DOMAIN_VRAM via
AMDGPU_GEM_OP_SET_PLACEMENT and submit a CS to migrate the BO to VRAM while
racing with DRM_IOCTL_AMDGPU_GEM_LIST_HANDLES:

CPU0                                CPU1
amdgpu_gem_list_handles_ioctl()
  spin_lock(&filp->table_lock)
  amdgpu_ttm_tt_get_userptr()
    if (!tbo->ttm)  /* non-NULL */
                                    amdgpu_cs_ioctl()
                                      dma_resv_lock(bo->tbo.base.resv)
                                      ...
                                        ttm_bo_move_to_ghost()
                                          bo->ttm =3D NULL
                                          ttm_bo_put(ghost_obj)
                                            ...
                                              amdgpu_ttm_backend_destroy()
                                                kfree(gtt)
    gtt =3D (void *)tbo->ttm
    *user_addr =3D gtt->userptr  <-- use-after-free

Because amdgpu_ttm_backend_destroy() frees gtt with plain kfree(), CPU0
reads freed or reallocated slab memory (and copies it to userspace) or hits
a NULL pointer dereference if tbo->ttm is reloaded.  Storing the immutable
userptr address and flags directly on struct amdgpu_bo (or locking
bo->tbo.base.resv after dropping filp->table_lock) and checking
AMDGPU_BO_FLAG_USERPTR instead of amdgpu_ttm_tt_get_usermm() in the
placement and BO-list paths would avoid this.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.h b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_object.h
> index 33a1bfce79e10..226e0d7b67d00 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.h
> @@ -100,6 +100,12 @@ struct amdgpu_bo_va {
>  	bool				userq_va_mapped;
>  };
> =20
> +/* Internal flags growing top-down, while UAPI flags grow bottom-up. */
> +#define AMDGPU_BO_FLAG_USERPTR BIT_ULL(63)
> +
> +/* Update when adding new internal flags. */
> +#define AMDGPU_BO_INTERNAL_FLAGS (AMDGPU_BO_FLAG_USERPTR)
> +
>  struct amdgpu_bo {

[Severity: Low]
Does AMDGPU_BO_FLAG_USERPTR collide with AMDGPU_AMDKFD_CREATE_USERPTR_BO
defined earlier in amdgpu_object.h as (1ULL << 63)?

amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu() sets
AMDGPU_AMDKFD_CREATE_USERPTR_BO on bo->flags for KFD userptr BOs, while
AMDGPU_BO_INTERNAL_FLAGS omits it.  Consolidating the two macros or
assigning a distinct internal bit would avoid silent aliasing between KFD
and GEM userptr flags.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209171337.5797=
0-1-tvrtko.ursulin@igalia.com?part=3D4
