Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68314606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 18:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LAG+9Qyu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F33EE10E4BA;
	Wed, 30 Dec 2026 18:13:55 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F248910E580;
 Wed, 30 Dec 2026 18:13:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AB73840509;
 Wed, 30 Dec 2026 18:13:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 701C01F000CE;
 Wed, 30 Dec 2026 18:13:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798654429;
 bh=HkkGP2jgXkk1CvrNTXDwetLo8iodP9frtXET3egQURI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LAG+9Qyu91FvscBJBOXESNgF+EfmJqfMSrZNQrGh4HLZ60fvQThCMcG7yJeFKa+rG
 f3x67RMDgwLy5qxFPkSV//3FAupmvIykuq8xEYfjgjixHZrDzqaaWKBsxdQw69e+8M
 MKr2tDSUNtuMfPsNmsvCTG04HhvawL5pfIfGEMhddNe9/omv2769m/k6oLDUMmc2gd
 kEs1ZV7v3mvhz54+/ywsl0XLXvRV2cKRyszr5Y3CAOz2Ma7Ab4XW4nxAK4wo9LGELg
 aHYfEKuwS/ESZ8irh1NNm/d0xFprLIAvHvBfZAJu5UsykQ5yGs3smnnTgiFYIeCxnI
 y8ynMFvIoEyGA==
Message-ID: <sashiko-outbox-293178@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] drm/amdgpu: invalidate stale userptr mappings
 when a CS fails
To: "Gyula Sebok" <gyula.sbk@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261230175738.261074-4-gyula.sbk@gmail.com>
References: <20261230175738.261074-1-gyula.sbk@gmail.com>
 <20261230175738.261074-4-gyula.sbk@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 18:13:49 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: redundant notifier_lock and scan on
  amdgpu_cs_submit() -EAGAIN
--

commit 06e3d85e5f1fd335b469491ae6799c970ea64d33
Author: Gyula Sebok <gyula.sbk@gmail.com>

drm/amdgpu: invalidate stale userptr mappings when a CS fails

This commit adds amdgpu_cs_invalidate_userptrs() to mark invalidated userptr
BOs for VM update when a command submission fails after
amdgpu_cs_vm_handling(), amdgpu_cs_sync_rings(), or amdgpu_cs_submit().

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd=
/amdgpu/amdgpu_cs.c
> index 71cd630998a43..e8752eeb44d26 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> @@ -1466,6 +1466,23 @@ static void amdgpu_cs_parser_fini(struct amdgpu_cs=
_parser *parser)
>  	amdgpu_bo_unref(&parser->uf_bo);
>  }
> =20
> +/* Mark userptr BOs invalidated during the CS again, their PTEs can be s=
tale */
> +static void amdgpu_cs_invalidate_userptrs(struct amdgpu_cs_parser *p)
> +{
> +	struct amdgpu_bo_list_entry *e;
> +	unsigned int i =3D 0;
> +
> +	if (!p->num_ranges)
> +		return;
> +
> +	mutex_lock(&p->adev->notifier_lock);
> +	amdgpu_bo_list_for_each_userptr_entry(e, p->bo_list) {
> +		if (!amdgpu_hmm_range_valid(p->ranges[i++]))
> +			amdgpu_vm_bo_invalidate(e->bo, false);
> +	}
> +	mutex_unlock(&p->adev->notifier_lock);
> +}
> +
>  int amdgpu_cs_ioctl(struct drm_device *dev, void *data, struct drm_file =
*filp)
>  {
>  	struct amdgpu_device *adev =3D drm_to_adev(dev);
> @@ -1513,21 +1530,23 @@ int amdgpu_cs_ioctl(struct drm_device *dev, void =
*data, struct drm_file *filp)
> =20
>  	r =3D amdgpu_cs_vm_handling(&parser);
>  	if (r)
> -		goto error_fini;
> +		goto error_invalidate;
> =20
>  	r =3D amdgpu_cs_sync_rings(&parser);
>  	if (r)
> -		goto error_fini;
> +		goto error_invalidate;
> =20
>  	trace_amdgpu_cs_ibs(&parser);
> =20
>  	r =3D amdgpu_cs_submit(&parser, data);
>  	if (r)
> -		goto error_fini;
> +		goto error_invalidate;
> =20
>  	amdgpu_cs_parser_fini(&parser);
>  	return 0;
> =20
> +error_invalidate:
> +	amdgpu_cs_invalidate_userptrs(&parser);
>  error_fini:
>  	amdgpu_cs_parser_fini(&parser);
>  	return r;

[Severity: Medium]
When amdgpu_cs_submit() returns -EAGAIN, does routing through
error_invalidate re-acquire adev->notifier_lock and re-scan the userptr
ranges unnecessarily?

amdgpu_cs_submit() already holds the device-wide adev->notifier_lock and
checks amdgpu_hmm_range_valid() across p->ranges before unlocking.  Jumping
to error_invalidate drops and re-acquires that lock and scans the userptr
entries a second time while p->exec still holds the VM and BO locks.

Because amdgpu_hmm_invalidate_gfx() holds adev->notifier_lock across
dma_resv_wait_timeout(), releasing and re-acquiring it can stall the
retrying CS thread behind an unrelated MMU invalidation with those
reservation locks still held.

Invalidating stale userptr BOs inline inside amdgpu_cs_submit() before
unlocking adev->notifier_lock would avoid the extra lock acquisition,
duplicate scan, and lock-drop stall window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230175738.2610=
74-1-gyula.sbk@gmail.com?part=3D3
