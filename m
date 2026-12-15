Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6063606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 16:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LxRk92W2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D88211209E;
	Tue, 15 Dec 2026 16:02:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 58FB7112064
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 16:02:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D12EA40BA3;
 Tue, 15 Dec 2026 16:02:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A10FC1F01567;
 Tue, 15 Dec 2026 16:02:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797350527;
 bh=xgjuIcSLsxy8ZILwliq96DxEkVl8w7Z4g4unzxtIwnw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=LxRk92W2FLp23gDpQBGaRyKRDp5gUM07zDTCsg+cIBBpJMGZh+Wq2J70gbYNpsABI
 bo6XLUE6RzfaYBy49f9Medrmu9Hr8X5Brg+S0e3bP11k76uXWanqB0P53kOXL/zlPO
 sQlYWhv805Vg0/5CV1VCAGlyGz0QclgAPqKuBVgpIM12+GnOPDWEjrOi7PGocjrwxc
 T64BM9KaBWym9OaqZ39EnK+o0UNSltdOUjHiNxFofHqj75ZWW0tHCiRpUkQEXeTxPl
 YPqIvJcxcCYJFMwhmORrdrPRVp/TLicGsrW+8FymH6CGZt+rsO1RRqWmwQqxv3RnrI
 B15cZtlP8iZGQ==
Message-ID: <sashiko-outbox-271035@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: explain why amdgpu_vm_clear_freed() frees
 mappings on error
To: "Amir Shetaia" <amir.shetaia@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215154914.1599833-1-amir.shetaia@amd.com>
References: <20261215154914.1599833-1-amir.shetaia@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 16:02:07 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: inaccurate comment and commit message in
  amdgpu_vm_clear_freed()
--

commit 0c11e5294a4a1e19229d5dad951a2205d4b542aa
Author: Amir Shetaia <amir.shetaia@amd.com>

drm/amdgpu: explain why amdgpu_vm_clear_freed() frees mappings on error

This commit adds a comment in amdgpu_vm_clear_freed() documenting why
freed mappings are not kept on vm->freed when amdgpu_vm_update_range()
returns an error.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd=
/amdgpu/amdgpu_vm.c
> index 1a90f1b057ce8..c3fbf22a26859 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -1648,6 +1648,9 @@ int amdgpu_vm_clear_freed(struct amdgpu_device *ade=
v,
>  		r =3D amdgpu_vm_update_range(adev, vm, false, false, true, false,
>  					   &sync, mapping->start, mapping->last,
>  					   0, 0, 0, NULL, NULL, &f);
> +		/* Clearing only fails on device removal or IB allocation failure,
> +		 * both leave the VM unusable, so free the mapping either way.
> +		 */
>  		amdgpu_vm_free_mapping(adev, vm, mapping, f);
>  		if (r) {
>  			dma_fence_put(f);

[Severity: Low]
Are the comment and commit message accurate about when clearing a freed
range can fail and whether the VM becomes unusable?

In CPU VM update mode, amdgpu_vm_update_range() -> amdgpu_vm_cpu_prepare()
calls amdgpu_sync_wait(sync, true), returning -ERESTARTSYS on a pending
signal while the VM stays usable.  amdgpu_vm_begin_critical() also returns
transient -EBUSY when vm->evicting is set.

With unlocked=3Dfalse, amdgpu_vm_ptes_update() can also call
amdgpu_vm_pt_alloc(), and kmalloc_obj(*tlb_cb) or amdgpu_sa_bo_new() can
return -ENOMEM without marking the VM unusable.  Documenting these errors
as fatal discourages fixing stale PTEs left after a recoverable failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215154914.1599=
833-1-amir.shetaia@amd.com?part=3D1
