Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E276606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9UtJaO0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E1E8310E84A;
	Mon, 14 Dec 2026 13:43:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F99F10E84A;
 Mon, 14 Dec 2026 13:43:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5BC2B44F0C;
 Mon, 14 Dec 2026 13:43:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 239761F01563;
 Mon, 14 Dec 2026 13:43:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797255792;
 bh=ptonH/Cw8+5Ls2mV/DPwWh1dCRFvkYyweNzZfoffyWg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=O9UtJaO08yPXlBoeCS6PIVy3n4MMRO2ZNUtpbB479nPGwWHsPoqtPoLtpzlcNgaBu
 RV038EI3EkjRDG0vBlm67ZQMiWGtTwXEYszQxjzTeY7vye5uDiitEpwdENJPv2mwrw
 ImzmlkvvXh0scAR05hu2Ci+ffozKjRuo/7IYKXmTFcbffW09n74OJeE877oCSkPMn6
 OZNvluiUIAVPpPvEBtoqroj3nkMWXgoT/UaJLFEgUMRhIBz3zD2rJvYdlsQ92GZHfI
 17bSNTGWn47eyDXx8zXo5O/TpyBz1GS0YQWJ3NNW1EamB47qTmzzkjQEL65gRO/zDc
 1YvGWGY6bJKPg==
Message-ID: <sashiko-outbox-268629@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: cancel bad page works before releasing virt
 RAS data
To: "Ziheng Wei" <zihengw03@163.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261214132647.227888-1-zihengw03@163.com>
References: <20261214132647.227888-1-zihengw03@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 13:43:11 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/amdgpu: ras_init_done guard in amdgpu_device_ip_fini()
  skips work cancel
- [High] drm/amdgpu: bad-page works canceled in fini_sw() after
  fini_hw() teardown
- [Medium] drm/amdgpu: cancel_work_sync() deadlocks on mailbox ACK poll
  or NULL rmmio
- [Medium] drm/amdgpu: virt RAS teardown races with reset_domain->wq and
  GPU reset
- [Low] drm/amdgpu: probing work.func internals and duplicating vf2pf
  teardown
--

commit 6d3b1bcc9c1d62fa5861fb94e860a066f5cb9c0e
Author: Ziheng Wei <zihengw03@163.com>

drm/amdgpu: cancel bad page works before releasing virt RAS data

This commit cancels virt->req_bad_pages_work, virt->handle_bad_pages_work,
and virt->vf2pf_work in amdgpu_virt_release_ras_err_handler_data() before
clearing virt->ras_init_done and freeing virt->virt_eh_data.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_virt.c
> index 21a935d9d32dd..100e9303287aa 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
> @@ -436,9 +436,19 @@ static void amdgpu_virt_ras_release_bp(struct amdgpu=
_device *adev)
>  void amdgpu_virt_release_ras_err_handler_data(struct amdgpu_device *adev)
>  {
>  	struct amdgpu_virt *virt =3D &adev->virt;
> -	struct amdgpu_virt_ras_err_handler_data *data =3D virt->virt_eh_data;
> +	struct amdgpu_virt_ras_err_handler_data *data;
> +
> +	if (virt->req_bad_pages_work.func)
> +		cancel_work_sync(&virt->req_bad_pages_work);

[Severity: Medium]
Can cancel_work_sync() deadlock here if the VF is already disconnected or
in D3?

amdgpu_virt_release_ras_err_handler_data() runs during
amdgpu_device_fini_sw(), after pci_disable_device().  When
req_bad_pages_work executes, xgpu_nv_mailbox_trans_msg() (and the
equivalent loop in mxgpu_ai.c) polls xgpu_nv_peek_ack() in an unbounded
do/while loop with no timeout or disconnect check.  On a D3 or
disconnected VF, PCIe reads return 0xff so trn stays 2 forever and
cancel_work_sync() hangs device release indefinitely.

In addition, amdgpu_device_fini_hw() calls amdgpu_device_unmap_mmio() on
disconnect without setting adev->no_hw_access or clearing
adev->rmmio_size, so an in-flight req_bad_pages_work calling
amdgpu_mm_rreg8() or amdgpu_mm_wreg8() hits a NULL pointer dereference on
adev->rmmio.

> +	if (virt->handle_bad_pages_work.func)
> +		cancel_work_sync(&virt->handle_bad_pages_work);
> +	if (virt->vf2pf_work.work.func) {
> +		cancel_delayed_work_sync(&virt->vf2pf_work);
> +		virt->vf2pf_update_interval_ms =3D 0;
> +	}

[Severity: Low]
Inspecting work_struct.func reaches into private workqueue internals that
callers are not meant to depend on.  Initializing these work items once
during software init would allow calling cancel_work_sync() and
cancel_delayed_work_sync() unconditionally.

The vf2pf_work cancellation here also duplicates
amdgpu_virt_fini_data_exchange() with a different guard instead of reusing
it.

> =20
>  	virt->ras_init_done =3D false;
> +	data =3D virt->virt_eh_data;

[Severity: High]
Are all three cancel_work_sync() calls skipped whenever ras_init_done is
false at teardown?

The only caller of amdgpu_virt_release_ras_err_handler_data() guards it on
virt.ras_init_done:

drivers/gpu/drm/amd/amdgpu/amdgpu_device.c:amdgpu_device_ip_fini() {
    ...
	if (amdgpu_sriov_vf(adev) && adev->virt.ras_init_done)
		amdgpu_virt_release_ras_err_handler_data(adev);
    ...
}

virt.ras_init_done starts false and is only set inside
amdgpu_virt_init_ras_err_handler_data(), which amdgpu_virt_exchange_data()
only calls when bp_block_size is non-zero and !adev->virt.ras_init_done.
So the case the commit message tries to catch, an in-flight
handle_bad_pages_work allocating virt_eh_data, is the exact case where
amdgpu_device_ip_fini() skips this function.  The same happens if a
bad-page work was queued before interrupts were disabled while
ras_init_done was still false.

amdgpu_device_fini_sw() then frees and clears adev->reset_domain and
releases adev, leaving the uncanceled work item to dereference NULL
adev->reset_domain->sem or freed adev and leak any newly allocated
virt_eh_data and bad-page BOs.

[Severity: High]
Isn't canceling these work items in amdgpu_device_fini_sw() too late once
amdgpu_device_fini_hw() has already torn down hardware and MMIO mappings?

On PCI remove or hot-unplug, amdgpu_pci_remove() runs
amdgpu_device_fini_hw() and pci_disable_device(), while
amdgpu_device_fini_sw() is deferred until amdgpu_driver_release_kms() runs
when the last DRM file descriptor closes.  During amdgpu_device_fini_hw(),
amdgpu_virt_fini_data_exchange() runs before amdgpu_irq_fini_hw(), and
then ttm_device_clear_dma_mappings() and amdgpu_device_unmap_mmio() tear
down TTM DMA mappings and unmap adev->rmmio and adev->mman.aper_base_kaddr
(which backs fw_va and drv_va).

Even when ras_init_done is true, a bad-page work queued before
amdgpu_irq_fini_hw() can run after fini_hw() and fault on unmapped
fw_va/drv_va or MMIO registers, reserve BOs after TTM teardown, or re-arm
vf2pf_work.  These work items should be canceled unconditionally for
SR-IOV VFs in amdgpu_device_fini_hw() after amdgpu_irq_fini_hw() and
before TTM/MMIO teardown.

[Severity: Medium]
Can cancel_delayed_work_sync(&virt->vf2pf_work) and the virt_eh_data
teardown race with a GPU reset on adev->reset_domain->wq?

amdgpu_device_fini_sw() calls amdgpu_device_ip_fini() before
amdgpu_reset_put_reset_domain() destroys reset_domain->wq, without
draining virt->flr_work or kfd.reset_work or holding reset_domain->sem.
While cancel_delayed_work_sync() drains vf2pf_work,
amdgpu_virt_update_vf2pf_work_item() can itself queue kfd.reset_work onto
reset_domain->wq and return:

CPU0                                CPU1 (reset_domain->wq)
amdgpu_device_fini_sw()
  amdgpu_device_ip_fini()
    ..._release_ras_err_handler_data()
      cancel_delayed_work_sync(...)
                                    amdgpu_amdkfd_reset_work()
                                      ...
                                        amdgpu_device_reset_sriov()
                                          amdgpu_virt_init_data_exchange()
                                            INIT_DELAYED_WORK(&vf2pf_work)
      kfree(data)                           amdgpu_virt_exchange_data()
                                              <-- use-after-free

Because amdgpu_device_reset_sriov() calls amdgpu_virt_init_data_exchange()
without checking adev->shutdown, it can reinitialize and re-arm vf2pf_work
in place or dereference freed virt->virt_eh_data inside
amdgpu_virt_add_bad_page().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214132647.2278=
88-1-zihengw03@163.com?part=3D1
