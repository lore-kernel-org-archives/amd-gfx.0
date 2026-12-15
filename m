Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17ED606A322
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 15:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTxBL8u/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 82C8911201B;
	Tue, 15 Dec 2026 15:38:07 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D0C7112026;
 Tue, 15 Dec 2026 15:38:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A9DE660CEA;
 Tue, 15 Dec 2026 15:37:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42E0E1F01567;
 Tue, 15 Dec 2026 15:37:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797349079;
 bh=oTximzKBQOKsuqEuN41/0Laud98xWe2X9fqRVR/une8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=PTxBL8u/nM3uj/oY5LPxLfX5/PMooO3Rv5fApc/Wf9KAwOfGYkg+Ds1KCqudYFLSA
 rbT2K8/7ToYrvq3JIW56lumfv2WzAeSOQ8+7nQDsHpWv9+JD3suxU+QXH4nV/xSuRr
 h5ke9HepXkYZzTCNKlS7maYKsF7bef0WYf175RJncwkgY4wB05WZq0yr9E7YZ9fzzp
 iLZ14Wy+2XdtwK9XGMOSs1t9aD9PZuz9No/rGT66SRRrx1OxeEWZ21gr+xdyBljGBs
 4nEubC08hq6HgNIjnlpyP70kAii9WdTtQPpLiRxdyTYksAkfu9c60IsY/N/E/bGX74
 wooV+1Jy2zEEA==
Message-ID: <sashiko-outbox-270982@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/amdgpu: unmap GART dma pages before free
To: "Suyuan Wang" <shyckless@gmail.com>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215-amdgpu-gart-unmap-v3-1-91da7fd2c7a0@gmail.com>
References: <20261215-amdgpu-gart-unmap-v3-1-91da7fd2c7a0@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 15:37:58 +0000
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
- [Medium] drm/amdgpu: dma_unmap_page() races with async TTM SG BO
  unbind
- [Medium] drm/amdgpu: dma_unmap_page() runs in sw_fini after PCI/IOMMU
  teardown
--

commit c11d94b70db20242149f269a837e1e9c55bff8cc
Author: Michail Tatas <michail.tatas@gmail.com>

drm/amdgpu: unmap GART dma pages before free

This commit adds dma_unmap_page() calls to the error path of
amdgpu_gart_table_ram_alloc() and to amdgpu_gart_table_ram_free() so the
system-RAM GART pages are unmapped before they are freed.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_gart.c
> index c4c21dbbbdbf8..116c646b86a88 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c

[ ... ]

> @@ -240,6 +242,8 @@ void amdgpu_gart_table_ram_free(struct amdgpu_device =
*adev)
>  		amdgpu_bo_unreserve(adev->gart.bo);
>  	}
>  	amdgpu_bo_unref(&adev->gart.bo);
> +	dma_unmap_page(&adev->pdev->dev, sg_dma_address(sg->sgl), adev->gart.ta=
ble_size,
> +		       DMA_BIDIRECTIONAL);
>  	sg_free_table(sg);
>  	kfree(sg);
>  	p =3D virt_to_page(adev->gart.ptr);

[Severity: Medium]
Can dma_unmap_page() race here with asynchronous GART unbind on
adev->mman.bdev.wq?

adev->gart.bo is created with ttm_bo_type_sg, so ttm_bo_release() always
defers its teardown to ttm_bo_delayed_delete() on bdev->wq rather than
unbinding it synchronously.  On the gmc_v9_0_sw_init() error-unwind path,
ttm_device_clear_dma_mappings() has not run yet, so the unbind happens
after or concurrently with dma_unmap_page():

CPU0                                kworker (bdev->wq)
gmc_v9_0_sw_init() (err_bo_fini)
  amdgpu_gart_table_ram_free()
    amdgpu_bo_unref(&adev->gart.bo)
      ttm_bo_release()
        queue_work(..., &bo->delayed_delete)
    dma_unmap_page(...)  <-- unmapped while still bound
                                    ttm_bo_delayed_delete()
                                      ...
                                      amdgpu_gart_unbind()
                                      amdgpu_gart_invalidate_tlb()

This tears down the DMA mapping while the GART BO is still bound in the
GART table and before GPU TLB invalidation completes.  Synchronously
moving the BO back to AMDGPU_GEM_DOMAIN_CPU via ttm_bo_validate() before
unmapping, as kfd_mem_dmaunmap_sg_bo() does, or flushing bdev->wq would
order the unbind ahead of dma_unmap_page().

As a minor note, the error path in amdgpu_gart_table_ram_alloc() calls
dma_unmap_page() before amdgpu_bo_unref(&bo), which is the reverse of
the order here.

[Severity: Medium]
Does this dma_unmap_page() run too late during driver unbind or device
removal, after PCI and IOMMU teardown?

amdgpu_gart_table_ram_free() is called from gmc_v9_0_sw_fini() via
amdgpu_driver_release_kms(), unlike ttm_device_clear_dma_mappings() and
amdgpu_gart_dummy_page_fini() which run synchronously in
amdgpu_device_fini_hw().  In __device_release_driver(), pci_dma_cleanup()
releases the default IOMMU domain before device_unbind_cleanup() drops the
last drm_device reference.

If a DRM file descriptor stays open across PCI device removal,
iommu_deinit_device() clears dev->dma_iommu before the final close runs
amdgpu_gart_table_ram_free(), causing dma_unmap_page() to fall through to
dma_direct_unmap_phys() with a stale IOMMU IOVA.  Unmapping the GART
pages during amdgpu_device_fini_hw() before amdgpu_pci_remove() returns
would avoid running DMA unmap after IOMMU teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-amdgpu-gar=
t-unmap-v3-1-91da7fd2c7a0@gmail.com?part=3D1
