Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B23F606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 19:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQqqdd/6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E812510E63F;
	Sat, 12 Dec 2026 19:16:42 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 955CA10E63F
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 19:16:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 770C560D9D;
 Sat, 12 Dec 2026 19:16:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CB301F00936;
 Sat, 12 Dec 2026 19:16:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797102995;
 bh=y0+9miwsOr04E5PkD5hS8BUolJd+4YDkYlb/oY4dLDg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=SQqqdd/62fIQ0ExwdU+1Fm7ZBhlKUdwsCInIrOcPsy+D1YNc2vey5KBt38LnR++oQ
 Da+SVakTJvMvmHB3GC/rrar/O+0PvL8iaPkgAUz78ia+I08Vk6FvVJEyhY5K/v9jho
 YjURPW+BiRYfWASphGm1SYenFb2bVFl2d4pnHojsdieaytfNsiVEL4IwLs2gT6bQ09
 +w8hK95T/D1AH5cD/oIcK8tnh/RxXMW0TZxQW/LJrETWz7MtOHkFUhJZvPl4AjO0jn
 Q3OUUH1UICi4k1znn4QjAsyRl8YmzGwqYEXH77XmZcqKdHD7iACKny+LEStDrttWBA
 EtfCJlaAnefoA==
Message-ID: <sashiko-outbox-265951@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] drm/amdkfd: DMA map an MMIO_REMAP BO on its own GPU
 too
To: =?utf-8?b?VmFsbGVtLCBQcmFuZWV0aA==?= <Praneeth.Vallem@amd.com>,
 =?utf-8?b?YW1kLWdmeEBsaXN0cy5mcmVlZGVza3RvcC5vcmc=?=
 <amd-gfx@lists.freedesktop.org>
In-Reply-To: <c153d4578f822d0d84fc62d30745d515281b4b65.1797102002.git.praneeth.vallem@amd.com>
References: <cover.1797102002.git.praneeth.vallem@amd.com>
 <c153d4578f822d0d84fc62d30745d515281b4b65.1797102002.git.praneeth.vallem@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 19:16:34 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/amdkfd: GTT|MMIO_REMAP BO mutates mem->bo->flags in
  kfd_mem_attach_dmabuf()
--

commit f6917d1536cb0de7a1cba5db3438ffb30d968b0c
Author: Vallem, Praneeth <Praneeth.Vallem@amd.com>

drm/amdkfd: DMA map an MMIO_REMAP BO on its own GPU too

This commit excludes MMIO_REMAP BOs from the GTT DMA-map reuse check in
kfd_mem_attach() so they take the KFD_MEM_ATT_SG path, and copies the
caching flags from the original MMIO_REMAP BO in create_dmamap_sg_bo().

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> index ebbe44051097f..e74a4cceaa5fd 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c

[ ... ]

> @@ -927,11 +934,16 @@ static int kfd_mem_attach(struct amdgpu_device *ade=
v, struct kgd_mem *mem,
> =20
>  		if ((adev =3D=3D bo_adev && !(mem->alloc_flags & KFD_IOC_ALLOC_MEM_FLA=
GS_MMIO_REMAP)) ||
>  		    (amdgpu_ttm_tt_get_usermm(mem->bo->tbo.ttm) && reuse_dmamap(adev, =
bo_adev)) ||
> -		    (mem->domain =3D=3D AMDGPU_GEM_DOMAIN_GTT && reuse_dmamap(adev, bo=
_adev)) ||
> +		    (mem->domain =3D=3D AMDGPU_GEM_DOMAIN_GTT &&
> +		     !(mem->alloc_flags & KFD_IOC_ALLOC_MEM_FLAGS_MMIO_REMAP) &&
> +		     reuse_dmamap(adev, bo_adev)) ||
>  		    same_hive) {

[Severity: High]
Can a BO allocated with both KFD_IOC_ALLOC_MEM_FLAGS_GTT and
KFD_IOC_ALLOC_MEM_FLAGS_MMIO_REMAP now fall into kfd_mem_attach_dmabuf() on
its owning GPU and corrupt mem->bo->flags?

kfd_ioctl_alloc_memory_of_gpu() and amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu=
()
do not reject combining those flags when size =3D=3D PAGE_SIZE.  That creat=
es a
pinned ttm_bo_type_device BO in AMDGPU_GEM_DOMAIN_GTT while keeping
KFD_IOC_ALLOC_MEM_FLAGS_MMIO_REMAP in mem->alloc_flags.

With this change, kfd_mem_attach() skips both KFD_MEM_ATT_SHARED and
ttm_bo_type_sg and calls kfd_mem_attach_dmabuf() with adev =3D=3D bo_adev. =
 On
self-import, amdgpu_gem_prime_import() returns mem->bo directly, and
kfd_mem_attach_dmabuf() locklessly sets AMDGPU_GEM_CREATE_PREEMPTIBLE on it.

That causes a data race on mem->bo->flags and makes ttm_bo_validate() fail
with -EINVAL because amdgpu_bo_placement_from_domain() now requests
AMDGPU_PL_PREEMPT for the pinned TTM_PL_TT BO, leaving
restore_process_worker() looping after an eviction.

An unprivileged user can also export the BO via AMDKFD_IOC_EXPORT_DMABUF,
unpin it by freeing the KFD handle, and import it as a DRM GEM BO to move
host memory into non-evictable AMDGPU_PL_PREEMPT and bypass GTT accounting.

Should kfd_ioctl_alloc_memory_of_gpu() reject combining GTT and MMIO_REMAP,
or should kfd_mem_attach() check mem->bo->tbo.type =3D=3D ttm_bo_type_sg he=
re?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797102002.gi=
t.praneeth.vallem@amd.com?part=3D6
