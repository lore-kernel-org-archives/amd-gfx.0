Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2135606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 18:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6XfveC7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 20C1310E9F3;
	Tue, 15 Dec 2026 18:24:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5816D10E2E2;
 Tue, 15 Dec 2026 18:24:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AD1126129B;
 Tue, 15 Dec 2026 18:24:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B6FF1F01564;
 Tue, 15 Dec 2026 18:24:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797359072;
 bh=2UNChRsqoHE9wA9IV9pzsPYpPO+IZLeW4GloqykpqXk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=a6XfveC7xq2UCVC7GhPV+dJoVIGg2halW3lt+Z+p6vU5LfVjSuoCTgOaq2lU6Nk/L
 on6m5Wd0g4VYMZ+tiFcNZsSCAM0QOWu8USqb3QsDSLFOgjmcuZVGPDIpt7VqPCpjMo
 JUTABjDfRJIXrw3orofhNWzT0pJz1VJRqOW2ZzGxHUNlRYBlQ85GgPZnYxmvxRrkyS
 UEBqtEwbp6+yLNNa2MU0lZEysC1NpxHfy/2XKffjX7Z4GCCuyzpFOXuyWJ1/iKd7gu
 hJKJI5jAkHm0TuYp1u6WILB2sQOv6ZOIpUpyV2pLmspCbRJVxC6bT1Shb6BC3TY3Ey
 x41WTNIXHLqlg==
Message-ID: <sashiko-outbox-271229@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/5] drm/amdgpu: fix IB content read in the devcoredump
To: "Matt Turner" <mattst88@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 media-ci@linuxtv.org
In-Reply-To: <20261215-amdgpu-devcoredump-fixes-v6-1-c26b64697cb3@gmail.com>
References: <20261215-amdgpu-devcoredump-fixes-v6-0-c26b64697cb3@gmail.com>
 <20261215-amdgpu-devcoredump-fixes-v6-1-c26b64697cb3@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 18:24:31 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/amdgpu: VRAM IB dumps always skipped when CONFIG_PM is
  disabled
- [Medium] drm/amdgpu: devcoredump VRAM reads race with system suspend
- [Low] drm/amdgpu: devcoredump BAR0 aperture read bypasses no_hw_access
--

commit f71fcdc8da6fbb55800c6d6a9f7c1764cc2eda68
Author: Matt Turner <mattst88@gmail.com>

drm/amdgpu: fix IB content read in the devcoredump

This commit reworks amdgpu_devcoredump_print_ibs() to validate IB mappings
and offsets, read VRAM through the BO's owning device in 4 KiB chunks under
drm_dev_enter() and runtime PM, and map only the IB pages for GTT and
populated system memory BOs.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> index 30a8b4c5591dd..3ebda0ccbe98c 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c

[ ... ]

> @@ -209,6 +212,33 @@ static void amdgpu_devcoredump_fw_info(struct amdgpu=
_device *adev,

[ ... ]

> +/*
> + * Read VRAM into dwords in host byte order. On big endian hosts the CP =
and
> + * SDMA swap the dwords of an IB as they fetch it, so an IB is stored in=
 host
> + * byte order, which the CPU visible aperture gives as is. MM_DATA reads=
 a
> + * dword as the GPU sees it, and readl() swaps that again, so swap it ba=
ck.
> + */
> +static void amdgpu_devcoredump_read_vram(struct amdgpu_device *adev,
> +					 loff_t pos, u32 *buf, size_t size)
> +{
> +	size_t count =3D amdgpu_device_aper_access(adev, pos, buf, size, false);
> +
> +	if (count =3D=3D size)
> +		return;
> +
> +	amdgpu_device_mm_access(adev, pos + count, buf + count / 4,
> +				size - count, false);
> +	for (size_t i =3D count / 4; i < size / 4; i++)
> +		le32_to_cpus(&buf[i]);
> +}

[Severity: Low]
Can amdgpu_devcoredump_read_vram() issue BAR0 reads while
bo_adev->no_hw_access is set?

Fault paths such as amdgpu_pmops_resume() when !pci_device_is_present() set
bo_adev->no_hw_access without calling drm_dev_unplug(), so drm_dev_enter()
still succeeds.

Unlike amdgpu_device_mm_access(), amdgpu_device_aper_access() issues
memcpy_fromio() on BAR0 without checking no_hw_access.  That can dump
0xffffffff garbage or trigger PCIe errors on a detached or DPC-frozen devic=
e.

Checking bo_adev->no_hw_access before reading VRAM would avoid accessing the
BAR in that state.

[ ... ]

> @@ -271,51 +301,118 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,

[ ... ]

> +		switch (abo->tbo.resource->mem_type) {
> +		case TTM_PL_VRAM: {
> +			/*
> +			 * The BO can be in the VRAM of another device in the
> +			 * XGMI hive, which KFD maps into this VM directly.
> +			 */
> +			struct amdgpu_device *bo_adev =3D
> +				amdgpu_ttm_adev(abo->tbo.bdev);
> +			struct amdgpu_res_cursor cursor;
> +			int idx, pm;
> +
> +			/* The aperture path doesn't check for unplug itself. */
> +			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx))
> +				break;
> +
> +			/*
> +			 * Nothing keeps the device awake once the recovery is
> +			 * done, and VRAM is evicted before runtime suspend.
> +			 * The PM core disables runtime PM during system suspend,
> +			 * when the device can be powered down as well.
> +			 */
> +			pm =3D pm_runtime_get_if_active(bo_adev->dev);
> +			if (pm <=3D 0) {
> +				drm_dev_exit(idx);
> +				break;
> +			}

[Severity: Medium]
Does this skip all VRAM IB dumps when CONFIG_PM is disabled?

DRM_AMDGPU does not depend on or select CONFIG_PM, and the !CONFIG_PM stub =
for
pm_runtime_get_if_active() returns -EINVAL.  Treating pm <=3D 0 as a bailout
therefore skips every VRAM-resident IB on CONFIG_PM=3Dn builds even though
neither runtime nor system suspend can occur.

Guarding the runtime PM check with IS_ENABLED(CONFIG_PM) and only calling
pm_runtime_put_autosuspend() when pm > 0 would preserve the suspend bailout
without breaking !CONFIG_PM builds.

> +			off =3D 0;
> +			amdgpu_res_first(abo->tbo.resource, offset, size,
> +					 &cursor);
>  			while (cursor.remaining) {
> +				/*
> +				 * The MM_INDEX/MM_DATA fallback for CPU invisible
> +				 * VRAM keeps interrupts disabled for the whole
> +				 * call, so read 4 KiB at a time.
> +				 */
> +				u64 len =3D min_t(u64, cursor.size, SZ_4K);
> +
> +				amdgpu_devcoredump_read_vram(bo_adev, cursor.start,
> +							     &ib_content[off], len);
> +				off +=3D len / 4;
> +				amdgpu_res_next(&cursor, len);
> +				cond_resched();
>  			}
> +			pm_runtime_put_autosuspend(bo_adev->dev);
> +			drm_dev_exit(idx);

[Severity: Medium]
Can these VRAM reads still race with system suspend?

device_suspend() runs amdgpu_device_suspend() before device_suspend_late()
calls pm_runtime_disable(), and pm_runtime_disable() does not wait for
references from pm_runtime_get_if_active() to drop.

Because adev->coredump_work runs on the non-freezable system_dfl_wq and is =
not
flushed during suspend, the 4 KiB read loop can keep accessing bo_adev while
it is being powered down:

kworker                           system suspend
-------                           --------------
amdgpu_devcoredump_print_ibs()
  pm_runtime_get_if_active() -> 1
                                  device_suspend()
                                    amdgpu_device_suspend()
                                      amdgpu_device_ip_suspend_phase1()
                                      ...
                                      amdgpu_device_ip_suspend_phase2()
  amdgpu_devcoredump_read_vram()
    amdgpu_device_aper_access()   <-- BAR0/HDP access to suspending GPU

Holding abo->tbo.base.resv does not prevent this either, since
amdgpu_device_ip_suspend_phase1() runs before amdgpu_device_evict_resources=
()
and APUs skip VRAM eviction in S3/S0ix.

Issuing HDP MMIO, BAR0, or MM_INDEX/MM_DATA accesses to a suspending GPU can
cause PCIe AER errors, bus hangs, or corrupted IB dumps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-amdgpu-dev=
coredump-fixes-v6-0-c26b64697cb3@gmail.com?part=3D1
