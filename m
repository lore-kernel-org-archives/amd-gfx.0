Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B87606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 18:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSCkldcB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0119F10ED77;
	Tue, 15 Dec 2026 18:35:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C649910ED1B;
 Tue, 15 Dec 2026 18:35:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BA74161B7F;
 Tue, 15 Dec 2026 18:35:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AF921F01564;
 Tue, 15 Dec 2026 18:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797359704;
 bh=N1T7t5mo0Ck0APoKcz5ptKLc41XvFKiWFOXQBWMHUMU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=eSCkldcBiBZIePE6lZq4KIECLgV/YXEpmsTWwksdhtfFuRnvvFh5pogBezovjMfFZ
 /ybH1QJR1sGJDLrEdtHpxPMpJDQui06taiNtKwzBMinDlC4vDcD3Uq6EnIXZby1U2R
 9Z4vZiL5+z0927PJlB6bZDVIE602fXhG3t8Yk/xsuOOmlQeJk8SBtAvF/YRiZVyES/
 BwALNFU5h/XLK444tFjOHtXlVK/sCleIL98dAxHB3Eknei3ao+ARk+IFSNM73gjNbh
 OjZ/iE3czkj3z9nheqsTKfgiElZaA5PwOiXJ+tUvWEpRXihVv4+tyYWh8TtC84qHg+
 PnJE3qmVMfFow==
Message-ID: <sashiko-outbox-271244@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/5] drm/amdgpu: don't read VRAM for the devcoredump
 during a reset
To: "Matt Turner" <mattst88@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 media-ci@linuxtv.org
In-Reply-To: <20261215-amdgpu-devcoredump-fixes-v6-4-c26b64697cb3@gmail.com>
References: <20261215-amdgpu-devcoredump-fixes-v6-0-c26b64697cb3@gmail.com>
 <20261215-amdgpu-devcoredump-fixes-v6-4-c26b64697cb3@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 18:35:03 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/amdgpu: pm_runtime_get_if_active() <=3D 0 skips VRAM IBs
  with PM disabled
- [Medium] drm/amdgpu: stale reset_res read in
  amdgpu_devcoredump_read_vram_ibs()
- [Medium] drm/amdgpu: missing cond_resched() in consolidated IB print
  loop
- [Low] drm/amdgpu: 93 MiB IB buffer pre-alloc and budget leak on kmap
  failure
--

commit 72495e21b01710e6558c4f9bc30026f5164ddb32
Author: Matt Turner <mattst88@gmail.com>

drm/amdgpu: don't read VRAM for the devcoredump during a reset

This commit splits IB reading in the devcoredump worker so that IB
buffers are allocated first and VRAM IBs are then read under
reset_domain->sem, skipping reads when a reset is running or has lost
the VRAM holding the IB.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> index 619c76048e185..565acb0e528ff 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> @@ -253,20 +253,202 @@ static bool amdgpu_devcoredump_can_read_vram(struc=
t amdgpu_device *adev)
>  	       !amdgpu_ras_is_err_state(adev, AMDGPU_RAS_BLOCK__ANY);
>  }
> =20
> +/*
> + * Each dword takes 11 bytes in the dump, so no more of the IBs than thi=
s fits
> + * in it.
> + */
> +#define AMDGPU_DEVCOREDUMP_IBS_MAX_BYTES (AMDGPU_CORE_DUMP_SIZE_MAX / 11=
 * 4)

[ ... ]

> +static bool amdgpu_devcoredump_alloc_ib(struct amdgpu_devcoredump_ib *ib,
> +					u64 size, u64 *budget)
> +{
> +	if (size > *budget)
> +		return false;
> +
> +	/* amdgpu_device_mm_access() can fail without telling us. */
> +	ib->content =3D kvzalloc(size, GFP_KERNEL);
> +	if (!ib->content)
> +		return false;
> +
> +	*budget -=3D size;
> +	return true;
> +}

[Severity: Low]
Can pre-allocating ib->content for every IB up to
AMDGPU_DEVCOREDUMP_IBS_MAX_BYTES (~93 MiB) cause unnecessary memory
pressure on top of the up to 256 MiB coredump->formatted buffer?

Previously each IB buffer was freed right after formatting, bounding
scratch memory to a single IB (~4 MiB for GFX).  Here kvzalloc(...,
GFP_KERNEL) allocates and zeroes all buffers up front while holding
root_resv and the BO's dma_resv, and before checking whether
reset_domain->sem can be trylocked.

Also, if ttm_bo_kmap() fails for a non-VRAM IB in
amdgpu_devcoredump_print_ibs(), ib->content is not freed until function
exit and its size is not refunded to budget, which can cause later
readable IBs to be skipped.

[ ... ]

> +static void
> +amdgpu_devcoredump_read_vram_ibs(struct amdgpu_coredump_info *coredump,
> +				 struct amdgpu_devcoredump_ib *ibs,
> +				 struct dma_resv *root_resv)
> +{
> +	struct amdgpu_reset_domain *reset_domain =3D coredump->adev->reset_doma=
in;

[ ... ]

> +	if (!down_read_trylock(&reset_domain->sem))
> +		return;

[ ... ]

> +		/* The IB is gone if a reset lost the VRAM since the hang. */
> +		if (!amdgpu_devcoredump_can_read_vram(bo_adev) ||
> +		    amdgpu_devcoredump_vram_lost(coredump, bo_adev))
> +			continue;

[Severity: Medium]
Can amdgpu_devcoredump_can_read_vram() observe a stale reset_res =3D=3D 0
after a concurrent GPU reset fails?

In amdgpu_device_gpu_recover(), amdgpu_device_recovery_put_reset_lock()
releases reset_domain->sem before atomic_set(&adev->reset_domain->reset_res=
, r)
records the failure:

CPU0 (reset)                      CPU1 (coredump worker)
amdgpu_device_gpu_recover()       amdgpu_devcoredump_read_vram_ibs()
  amdgpu_device_asic_reset()
    fails (vram_lost unchanged)
  ..._put_reset_lock()
                                    down_read_trylock(&...->sem)
                                    ..._can_read_vram()
                                      sees stale reset_res =3D=3D 0
                                    ..._read_vram()  <-- unrecovered GPU
  atomic_set(&...->reset_res, r)

CPU1 then performs BAR0 aperture reads, HDP invalidation writes, and
MM_INDEX/MM_DATA register accesses on an unrecovered GPU, risking bus
hangs or PCIe completion timeouts.  amdgpu_pci_slot_reset() also releases
reset_domain->sem on PCIe error recovery failure without updating
reset_domain->reset_res.

Updating reset_domain->reset_res while still holding reset_domain->sem
for write (and on failure in amdgpu_pci_slot_reset()) would close this
window.

[ ... ]

> +		if (pm_runtime_get_if_active(bo_adev->dev) <=3D 0)
> +			goto exit;

[Severity: Medium]
Does checking pm_runtime_get_if_active(bo_adev->dev) <=3D 0 skip all VRAM
IB reads when CONFIG_PM is disabled or runtime PM is disabled on the
device?

When CONFIG_PM=3Dn (DRM_AMDGPU only depends on DRM && PCI),
pm_runtime_get_if_active() is a stub that always returns -EINVAL, and
with CONFIG_PM=3Dy it returns -EINVAL whenever dev->power.disable_depth > 0
rather than 0 for an inactive device.  As a result, every VRAM IB is
silently omitted from the devcoredump after its scratch buffer has
already been allocated.

Handling ret < 0 separately from ret =3D=3D 0 (similar to
amdgpu_dma_buf_attach(), which takes pm_runtime_get_noresume() when
ret < 0 so the put remains balanced, while keeping system suspend in mind
under CONFIG_PM=3Dy) would avoid dropping VRAM IBs when runtime PM is
disabled.

[ ... ]

> +print:
> +	for (int i =3D 0; i < coredump->num_ibs; i++) {
>  		drm_printf(p, "\nIB #%d 0x%llx %d dw\n", i,
>  			   coredump->ibs[i].gpu_addr, coredump->ibs[i].ib_size_dw);
> -		if (emit_content) {
> +		if (ibs && ibs[i].valid) {
>  			for (int j =3D 0; j < coredump->ibs[i].ib_size_dw; j++)
> -				drm_printf(p, "0x%08x\n", ib_content[j]);
> +				drm_printf(p, "0x%08x\n", ibs[i].content[j]);
>  		}
> -		kvfree(ib_content);
>  	}

[Severity: Medium]
Can this consolidated print loop hog a CPU long enough to cause
scheduling latency spikes or softlockup warnings on CONFIG_PREEMPT_NONE
and CONFIG_PREEMPT_VOLUNTARY kernels?

Previously each IB was formatted inside the per-IB loop between
kvfree(), kvcalloc(), ttm_bo_kmap(), and cond_resched() calls during VRAM
reads.  Now up to ~24.4 million dwords across up to 192 IBs are formatted
in one uninterrupted loop, where each drm_printf() runs two
snprintf("%pV") calls in __drm_printfn_coredump() without a preemption
point.

Adding a periodic cond_resched() in the print loop would avoid starving
the worker CPU.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-amdgpu-dev=
coredump-fixes-v6-0-c26b64697cb3@gmail.com?part=3D4
