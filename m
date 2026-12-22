Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11758606A334
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NeMoVHRO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A59DB10F068;
	Tue, 22 Dec 2026 20:34:49 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 277D010F068;
 Tue, 22 Dec 2026 20:34:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7A4BC62113;
 Tue, 22 Dec 2026 20:34:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11BF01F000DA;
 Tue, 22 Dec 2026 20:34:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797971682;
 bh=7xxwKidCiS0R0hGxeVKLesPSQfcSqUA1G2FOTxskUwE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NeMoVHROgFSz6tIqeV4DR++8W7xVGVmXEmnxRxlVocKcAmvDv5oszR9PBHbh7Zkwj
 6Yl3D0rNOv9sj5bpHKTCoZwpAZypy3co51salFufxQymhElXslLpku2MlpLFMcTOgG
 ukGQ9MDsrsxwLEG5HHwYwR3NrUm8xl5pQ7SHCqontaZ7ZZweWT4RuVEfeCJj9CkdIR
 HaMKRxdVYeyVng711PB+Xg6NdqMmCi9gAtPMXS7Z9mMWllDaiPvHQOqTbJbIy6XC/m
 FTAwgXkYBcLlLBqPghR2OdPFxYvVoyVPAs8GBJAJ9D81zCTm1OMWOUwQdPDruxLWfc
 SKM1cztIe+/xw==
Message-ID: <sashiko-outbox-284937@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] drm/radeon: keep the rv770 GART enabled during a
 GPU reset
To: "Matt Turner" <mattst88@gmail.com>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261222-b4-radeon-reset-v1-5-7ad648958880@gmail.com>
References: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
 <20261222-b4-radeon-reset-v1-5-7ad648958880@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 20:34:41 +0000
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/radeon: DMA UAF when rv770_suspend() keeps GART on but
  clears gart.ptr
- [Medium] drm/radeon: unsynchronized rdev->asic_resetting race in
  rv770_suspend()
- [Low] drm/radeon: missing Fixes trailer for commit 90aca4d27402
--

commit d11d8584eed86b5a6b83758af63eb4255f1f80aa
Author: Matt Turner <mattst88@gmail.com>

> drm/radeon: keep the rv770 GART enabled during a GPU reset
>
> radeon_gpu_reset() calls rv770_suspend(), which disables the GART,
> before radeon_asic_reset() soft-resets the hung engines. With the GART
> disabled, the MC sends GTT addresses to the bus untranslated. If an
> engine is still fetching from GTT at that point, its requests go out
> with raw GTT addresses as DMA addresses, which no IOMMU mapping covers.
>
> On an HP C8000 (PA-RISC) with an RV730 (AGP, in PCIe mode, behind the
> Pluto IOC), this was an HPMC twice during piglit runs, after GPU
> lockups. The IOC logged an error on the GPU's rope with the raw GTT
> address as the target:
>
>   ERROR_STATUS        0x0000000000314000
>   TARGET_ID           0x000000004012eb80
>   ROPE4_ERROR         0x0000000000000240
>   ROPE4_REQ_ERR_LOG   0x800000004012eb8c
>
> In later boots, radeon_sa_info put the IB pool at GTT
> 0x40122000-0x40222000, which contains 0x4012eb80, and the GART mapped
> that page to IOVA 0x4860c000, not to 0x4012e000. The HPMC itself was
> reported at the next MMIO read through the rope, which happened to be
> r600_disable_interrupts() from another task's r600_irq_set().
>
> Removing r700_cp_stop() from rv770_suspend(), so that the CP kept
> polling a GTT buffer with WAIT_REG_MEM while the GART was disabled,
> reproduced the HPMC, with the same ERROR_STATUS and ROPE4_ERROR and the
> buffer's GTT address as the target. With this change, the same test
> resets and resumes, and the IB tests on the GFX and DMA rings pass.
> Which engine was still fetching from GTT in the two HPMCs during piglit
> runs is not known.
>
> Keep the GART enabled, and its table pinned, from radeon_suspend() to
> radeon_resume() in radeon_gpu_reset(). The soft reset halts the CP and,
> with "drm/radeon: always soft reset GFX when resetting an r600-r700 GPU"
> applied, resets GFX and every engine that is reported hung.
> rv770_startup() programs the GART registers again.
>
> Freeing a BO does not take exclusive_lock, so radeon_gart_unbind() can
> run while rv515_mc_stop() has CPU access to VRAM blocked. As before, it
> must not touch the table then, so clear gart.ptr in rv770_suspend(). On
> resume, rewrite every entry, which covers the updates skipped meanwhile
> and any damage the reset did to VRAM. radeon_gart_table_vram_pin()
> already does this; move that code to radeon_gart_restore_table().
> radeon_gart_bind() and radeon_gart_unbind() still test gart.ptr without
> a lock, so one that is already past the test can race with the reset, as
> before.
>
> rdev->in_reset does not cover this window, as it is set only after the
> ASIC has been resumed, so add rdev->asic_resetting.
>
> r600_suspend() and evergreen_suspend() disable the GART in the same
> order. They are left alone here because I cannot test them.
>
> Signed-off-by: Matt Turner <mattst88@gmail.com>

[Severity: Low]
This fixes a bug introduced when radeon_gpu_reset() started calling
radeon_suspend() before radeon_asic_reset().  Should this include:

  Fixes: 90aca4d27402 ("drm/radeon/kms: simplify & improve GPU reset V2")

[ ... ]

> diff --git a/drivers/gpu/drm/radeon/radeon_device.c b/drivers/gpu/drm/rad=
eon/radeon_device.c
> index 3bc90a29f6961..a0b246e22965d 100644
> --- a/drivers/gpu/drm/radeon/radeon_device.c
> +++ b/drivers/gpu/drm/radeon/radeon_device.c
> @@ -1771,6 +1771,7 @@ static int radeon_gpu_reset_once(struct radeon_devi=
ce *rdev, bool save_rings)
>  	atomic_inc(&rdev->gpu_reset_counter);
> =20
>  	radeon_save_bios_scratch_regs(rdev);
> +	rdev->asic_resetting =3D true;
>  	radeon_suspend(rdev);
>  	radeon_hpd_fini(rdev);
> =20
> @@ -1792,6 +1793,7 @@ static int radeon_gpu_reset_once(struct radeon_devi=
ce *rdev, bool save_rings)
>  		dev_info(rdev->dev, "GPU reset succeeded, trying to resume\n");
>  		radeon_resume(rdev);
>  	}
> +	rdev->asic_resetting =3D false;
> =20
>  	radeon_restore_bios_scratch_regs(rdev);

[Severity: Medium]
Can rdev->asic_resetting race with radeon_suspend_kms()?

radeon_gpu_reset_once() sets and clears rdev->asic_resetting under
rdev->exclusive_lock, but radeon_suspend_kms() does not take
exclusive_lock or flush the non-freezable radeon_crtc->flip_queue:

CPU0 (radeon-crtc)                CPU1 (suspend / shutdown)
radeon_flip_work_func()
  radeon_gpu_reset_once()
    down_write(&exclusive_lock)
    rdev->asic_resetting =3D true
                                  radeon_suspend_kms()
                                    rv770_suspend()
                                      if (rdev->asic_resetting) <-- true
                                        rdev->gart.ptr =3D NULL
                                    radeon_bo_evict_vram()
                                      <-- GART BO still pinned in VRAM

radeon_suspend_kms() then skips rv770_pcie_gart_disable() and leaves the
GART BO pinned in VRAM across power-down.  In the reverse ordering, it
can kunmap rdev->gart.robj while rv770_pcie_gart_enable() reads
rdev->gart.robj->kptr without reserving the BO, causing a fault.

[ ... ]

> diff --git a/drivers/gpu/drm/radeon/rv770.c b/drivers/gpu/drm/radeon/rv77=
0.c
> index 7d4b0bf591090..e2c7c5750f766 100644
> --- a/drivers/gpu/drm/radeon/rv770.c
> +++ b/drivers/gpu/drm/radeon/rv770.c
[ ... ]
> @@ -1891,7 +1897,19 @@ int rv770_suspend(struct radeon_device *rdev)
>  	r600_dma_stop(rdev);
>  	r600_irq_suspend(rdev);
>  	radeon_wb_disable(rdev);
> -	rv770_pcie_gart_disable(rdev);
> +	/*
> +	 * During a GPU reset an engine may still be fetching from GTT here,
> +	 * and with the GART off those fetches reach the bus untranslated.
> +	 * Resume reprograms the GART.
> +	 *
> +	 * The reset also blocks CPU access to VRAM, so clear gart.ptr to keep
> +	 * radeon_gart_bind() and radeon_gart_unbind() away from the table.
> +	 * Resume writes the entries they skipped.
> +	 */
> +	if (rdev->asic_resetting)
> +		rdev->gart.ptr =3D NULL;
> +	else
> +		rv770_pcie_gart_disable(rdev);
> =20
>  	return 0;
>  }

[Severity: High]
Does clearing rdev->gart.ptr while leaving the hardware GART enabled open
a DMA use-after-free?

Freeing an idle GTT BO via DRM_IOCTL_GEM_CLOSE runs
radeon_ttm_tt_unpopulate() without exclusive_lock.  Across ring backup
and the 50 ms delay in r600_gpu_soft_reset() before rv515_mc_stop(), the
GART stays on while radeon_gart_unbind() skips PTE and TLB updates:

CPU0 (GPU reset)                  CPU1 (GEM_CLOSE on idle GTT BO)
radeon_gpu_reset_once()
  rv770_suspend()
    rdev->gart.ptr =3D NULL
    (hardware GART stays on)
  ...
  r600_gpu_soft_reset()
    mdelay(50)
                                  radeon_ttm_tt_unpopulate()
                                    radeon_gart_unbind()
                                      if (rdev->gart.ptr) <-- NULL, skip
                                    ttm_pool_free()
                                      <-- pages freed while GART active

ttm_pool_free() returns the backing pages to the allocator while active
GART PTEs and TLBs still point to them, so a still-running engine can DMA
to freed memory (or fault the IOMMU).  If rv770_resume() fails before
rv770_pcie_gart_enable(), rdev->gart.ptr also stays NULL afterward.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-radeon-=
reset-v1-0-7ad648958880@gmail.com?part=3D5
