Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4202D606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 13:36:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePJBQA98
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D6CFC10E59E;
	Wed,  2 Dec 2026 13:36:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 67DEF10E59E
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 13:36:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 66023609EA;
 Wed,  2 Dec 2026 13:36:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C88C1F000C1;
 Wed,  2 Dec 2026 13:36:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796218574;
 bh=Spcl96TkyDJqYItETmFWDXOs2R2J3qcYQKagk4VJte8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ePJBQA98ZBJajbI99CkTJW2NjRcVGAeVvKt3eelCGRi1s6plWfi75I2xMhB+sVT0S
 gOpaBQPyMYswSN+g8kMjRXZT6TQwkMDFq7K/sY/Nhx+efcC6xrOW9ct/pkCYdlqK00
 GKuM8cfjkcEL3t1/FOFsKWCM9ML1sUJz/NFvzwLtToVdT6CpIDFpBM5UlsalR6Zjma
 3sqDRSMBQ8fLPkKzeBKC3JDUjQMiyiB46UoLUK5EahXFyoL1Pfz0rMgQrBv+ov5Mm0
 CNB7Y5Aq85YUq1nblr1HqTtzu/kMNFrWTeHuJOmwySZt5thZAwVd/jUrjr88Tk58Vq
 ycl2qiMuFYIVw==
Message-ID: <sashiko-outbox-245888@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] drm/amdgpu: Don't let kernel jobs inherit entity
 errors
To: "Arunpravin Paneer Selvam" <Arunpravin.PaneerSelvam@amd.com>,
 amd-gfx@lists.freedesktop.org
In-Reply-To: <20261202132224.217180-1-Arunpravin.PaneerSelvam@amd.com>
References: <20261202132224.217180-1-Arunpravin.PaneerSelvam@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 13:36:13 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/amdgpu: GART mapping jobs skipped on reset entity before
  copy or fill
--

commit 8e8b892180ec2dcc253bf2cd1dc6c2ab470bab03
Author: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>

drm/amdgpu: Don't let kernel jobs inherit entity errors

This commit adds a kernel_job flag to struct amdgpu_job and sets it in
amdgpu_copy_buffer() and amdgpu_ttm_fill_mem() so that TTM copy and fill
jobs ignore prior errors on their scheduler entity in
amdgpu_job_prepare_job().

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_ttm.c
> index 4d0b9897a5233..9d8f7008c6f64 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> @@ -2595,6 +2595,8 @@ int amdgpu_copy_buffer(struct amdgpu_device *adev,
>  	if (r)
>  		goto error_free;
> =20
> +	job->kernel_job =3D true;
> +
>  	for (i =3D 0; i < num_loops; i++) {
>  		uint32_t cur_size_in_bytes =3D min(byte_count, max_bytes);
> =20
> @@ -2639,6 +2641,8 @@ static int amdgpu_ttm_fill_mem(struct amdgpu_device=
 *adev,
>  	if (r)
>  		return r;
> =20
> +	job->kernel_job =3D true;
> +
>  	for (i =3D 0; i < num_loops; i++) {
>  		uint32_t cur_size =3D min(byte_count, max_bytes);

[Severity: High]
Can this cause amdgpu_copy_buffer() and amdgpu_ttm_fill_mem() to DMA
through stale GART window PTEs after a GPU reset?

When a move, clear, or KFD SVM migration needs a GART window (for example
in amdgpu_ttm_copy_mem_to_mem(), amdgpu_ttm_clear_buffer(), or
svm_migrate_copy_memory_gart()), it first queues a GART PTE update job on
the same entity via amdgpu_ttm_map_buffer() or svm_migrate_gart_map().
Those functions do not set job->kernel_job =3D true.

If a prior GPU reset left an error on that entity, amdgpu_job_prepare_job()
fails the GART mapping job and skips the PTE update, but the paired
amdgpu_copy_buffer() or amdgpu_ttm_fill_mem() job now ignores the entity
error and runs SDMA against the unupdated GART window address, reading or
writing physical memory mapped by a previous transfer.

Kernel jobs submitted on adev->mman.default_entity by
amdgpu_ttm_access_memory_sdma() and amdgpu_gmc_flush_gpu_tlb() also leave
job->kernel_job unset and will still be skipped after an error on that
entity.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202132224.2171=
80-1-Arunpravin.PaneerSelvam@amd.com?part=3D1
