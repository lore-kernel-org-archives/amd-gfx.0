Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D9B606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 15:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gph1YQzh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D68C410FB80;
	Tue,  8 Dec 2026 15:24:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B0E510FB80
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 15:24:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 52C8E40989;
 Tue,  8 Dec 2026 15:24:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 245B61F00936;
 Tue,  8 Dec 2026 15:24:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796743466;
 bh=F+evV0v3Sf7S2QaBMC35ElX+cSAXgMBlqH+eXh3PCAI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=gph1YQzhXYk7wM8Wf+9Fqc7Lq0tQ06g1MEBZJgL29jE7MNIoBQU0SbayKHJscVk/K
 j2HWXMmythyBvV1jVF3/W4X0dOa1wcJJ+RmNUolTjXiTjA8E7emmMSb0z7zZZcrRnF
 f+bwidKQyJhNtWVwZ49TjjIxbc9abBR9GkJSkqxlEHoJh1RuwF5n3XSpKB9jiflTFR
 LWg3xw/7jOefMIB798VGlFiY8XyxVYOBRiW8BhrxUq1xoe+47Rh+CfS7QjdWEB9VWc
 UT7qeL2dINwOhAPIv02WmJegy184X/CMG8/DrX7b6JKtRget2Xm0Ph2NHzgEWVRkI8
 1pC0TqOQUJQ9Q==
Message-ID: <sashiko-outbox-256885@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/7] drm/amdgpu: Move amdgpu_ttm_tt_is_userptr()
 under conditional compilation
To: "Tvrtko Ursulin" <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261208150920.40443-3-tvrtko.ursulin@igalia.com>
References: <20261208150920.40443-1-tvrtko.ursulin@igalia.com>
 <20261208150920.40443-3-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 15:24:25 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] drm/amdgpu: amdgpu_ttm_tt_is_userptr() stub causes UAF in
  amdgpu_vm_bo_del()
- [Critical] drm/amdgpu: amdgpu_ttm_tt_is_userptr() stub breaks
  amdgpu_cs_p1_user_fence()
--

commit 1762b6079474ac66f258eabfe57bf0e65427f78a
Author: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

drm/amdgpu: Move amdgpu_ttm_tt_is_userptr() under conditional compilation

This commit moves amdgpu_ttm_tt_is_userptr() under
CONFIG_DRM_AMDGPU_USERPTR and adds a static inline stub returning false
when that option is disabled.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_ttm.h
> index 9856a2fc2d084..9e5addc9ca99b 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
> @@ -214,12 +214,18 @@ uint64_t amdgpu_ttm_domain_start(struct amdgpu_devi=
ce *adev, uint32_t type);
>  #if IS_ENABLED(CONFIG_DRM_AMDGPU_USERPTR)
>  int amdgpu_ttm_tt_get_user_pages(struct amdgpu_bo *bo,
>  				 struct amdgpu_hmm_range *range);
> +bool amdgpu_ttm_tt_is_userptr(struct ttm_tt *ttm);
>  #else
>  static inline int amdgpu_ttm_tt_get_user_pages(struct amdgpu_bo *bo,
>  					       struct amdgpu_hmm_range *range)
>  {
>  	return -EPERM;
>  }
> +
> +static inline bool amdgpu_ttm_tt_is_userptr(struct ttm_tt *ttm)
> +{
> +	return false;
> +}
>  #endif

[Severity: Critical]
Can this stub reintroduce a use-after-free of bo_va in amdgpu_vm_bo_del()
when CONFIG_DRM_AMDGPU_USERPTR is disabled but CONFIG_HMM_MIRROR is
enabled?

CONFIG_HMM_MIRROR can be selected independently by other drivers, leaving
amdgpu_gem_userptr_ioctl() and amdgpu_hmm_register() active.  Creating a
userptr BO without AMDGPU_GEM_USERPTR_VALIDATE skips
amdgpu_ttm_tt_get_user_pages(), registers the notifier, and adds a bo_va.

When userspace closes the handle, amdgpu_vm_bo_del() sees
amdgpu_ttm_tt_is_userptr() return false and skips adev->notifier_lock
before unlinking and freeing bo_va, racing with an MMU invalidation:

CPU0                              CPU1
amdgpu_gem_object_close()
  amdgpu_vm_bo_del()
    /* notifier_lock skipped */
    /* unlinks bo_va */
                                  madvise(MADV_DONTNEED)
                                    amdgpu_hmm_invalidate_gfx()
                                      mutex_lock(&adev->notifier_lock)
                                      amdgpu_vm_bo_invalidate()
  kfree(bo_va)
                                        amdgpu_vm_bo_needs_update()
                                          <-- use-after-free

This reintroduces the slab use-after-free fixed by 2d5be782e120
("drm/amdgpu: unlink userptr bo_vas under the notifier_lock").

[Severity: Critical]
Does returning false here also bypass the userptr check in
amdgpu_cs_p1_user_fence() and pass NULL pages to dma_map_sgtable()?

With CONFIG_DRM_AMDGPU_USERPTR=3Dn and CONFIG_HMM_MIRROR=3Dy, a userptr BO
created without AMDGPU_GEM_USERPTR_VALIDATE has gtt->userptr set and
ttm->pages NULL.  Passing it in AMDGPU_CHUNK_ID_FENCE outside the CS BO
list now bypasses the rejection in amdgpu_cs_p1_user_fence().

When amdgpu_cs_parser_bos() validates p->uf_bo into GTT,
amdgpu_ttm_tt_populate() sees gtt->userptr and returns 0 without
allocating pages, so amdgpu_ttm_backend_bind() ->
amdgpu_ttm_tt_pin_userptr() passes NULL pages to dma_map_sgtable().

With CONFIG_PCI_P2PDMA=3Dy this triggers a NULL pointer dereference in
is_pci_p2pdma_page(); otherwise it maps a bogus physical address into
GART for the GPU user-fence write.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208150920.4044=
3-1-tvrtko.ursulin@igalia.com?part=3D2
