Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82EC0606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 19:13:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSlVCosq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27EFA10F98D;
	Mon, 14 Dec 2026 19:13:43 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F182C10EC5D
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 19:13:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 20A8A6185B;
 Mon, 14 Dec 2026 19:13:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8F0E1F00936;
 Mon, 14 Dec 2026 19:13:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797275615;
 bh=zvbVwc39g0gqemDHfEGDuIj/hSUN8MfgyXYyp3EctE0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=TSlVCosqth+mjG2dbwZ9JhBdBz+9fYz07tk/QS3VrDKNEG5G2wurVXk5OGpWZXOtO
 gY5C8Q81SwL10zCif1VZC0sbwsD3sozZo8/pEcsw6OZreoU8OEv9AZzhvZ49/Bbqc3
 ZwT3CsaECT925HiByZjKHjFUPuv4XJQ7CPOLMJzlrQAorIA6KFqJ1EKnOQjsR1ktnb
 ni+d0ODg1tSwOXQOOr+MAN0NsaugwRFMGX4lVN+Qi7vJ4AKKasLXWjzFbbUHC+TWRR
 wWO/dIzUy3reGuhSP7Rg0p5iBYHnUOImL5y6eL+3jwJykocmoE3km5tiQdZCS8Lw4U
 KnU6TZlyL1A3g==
Message-ID: <sashiko-outbox-269331@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/4] Revert "drm/amdkfd: move TBA/TMA back to system
 memory"
To: "James Zhu" <James.Zhu@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214185027.390012-5-James.Zhu@amd.com>
References: <20261214185027.390012-1-James.Zhu@amd.com>
 <20261214185027.390012-5-James.Zhu@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 19:13:35 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/amdkfd: VRAM CWSR permanently blocks runtime suspend from
  acquire_vm
- [Medium] drm/amdkfd: missing p->mutex in kfd_process_restore_cwsr()
  causes races
- [Medium] drm/amdkfd: kfd_process_device_init_cwsr_dgpu() pins
  small-BAR visible VRAM
- [Medium] drm/amdkfd: runtime PM ref not unwound on CWSR fallback or
  init failure
--

commit d17f8f881717e51ee3f87bd16c66144634fe3c49
Author: James Zhu <James.Zhu@amd.com>

Revert "drm/amdkfd: move TBA/TMA back to system memory"

This commit reverts commit c62502667469 ("drm/amdkfd: move TBA/TMA back to
system memory") so that CWSR TBA/TMA buffers are allocated in VRAM again
for GFX 9.4.2 and above unless apu_prefer_gtt is set.

Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/6116

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/a=
md/amdkfd/kfd_process.c
> index 886aa84a642d9..d0dc1750b0718 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> @@ -1663,12 +1663,7 @@ static int kfd_process_device_init_cwsr_dgpu(struc=
t kfd_process_device *pdd)
>  	if (!dev->kfd->cwsr_enabled || !iosys_map_is_null(&qpd->cwsr_map) || !q=
pd->cwsr_base)
>  		return 0;
> =20
> -	if ((KFD_GC_VERSION(dev) =3D=3D IP_VERSION(9, 4, 2) ||
> -	     KFD_GC_VERSION(dev) =3D=3D IP_VERSION(9, 4, 3) ||
> -	     KFD_GC_VERSION(dev) =3D=3D IP_VERSION(9, 4, 4) ||
> -	     KFD_GC_VERSION(dev) =3D=3D IP_VERSION(9, 5, 0) ||
> -	     KFD_GC_VERSION(dev) =3D=3D IP_VERSION(12, 1, 0)) &&
> -	    !dev->adev->apu_prefer_gtt)
> +	if (KFD_GC_VERSION(dev) >=3D IP_VERSION(9, 4, 2) && !dev->adev->apu_pre=
fer_gtt)
>  		flags |=3D KFD_IOC_ALLOC_MEM_FLAGS_VRAM;
>  	else
>  		flags |=3D KFD_IOC_ALLOC_MEM_FLAGS_GTT;

[Severity: Medium]
Does widening VRAM CWSR placement to all GFX 9.4.2+ dGPUs prevent idle
consumer and laptop dGPUs from entering runtime suspend?

Because kfd_process_device_init_cwsr_dgpu() calls
kfd_process_device_runtime_get(pdd) for VRAM allocations,
kfd_ioctl_acquire_vm() -> kfd_process_device_init_vm() now wakes each
enumerated dGPU and holds pdd->runtime_inuse until process exit.

Previously runtime PM was only held after kfd_bind_process_to_device(),
allowing idle dGPUs to stay in BOCO/BACO runtime suspend.  This change in
behavior is also not noted in the commit message.

[Severity: Medium]
Can kfd_process_restore_cwsr() race with CWSR teardown or TMA updates
because it does not hold p->mutex?

kfd_process_restore_cwsr() only holds kfd_processes_mutex while checking
pdd->qpd.cwsr_map.is_iomem and calling kfd_process_device_fill_cwsr(),
whereas all other CWSR and TMA mutators hold p->mutex.  Enabling VRAM
CWSR on hybrid dGPUs exposes vga_switcheroo resume with userspace unfrozen:

CPU0                            CPU1
amdgpu_switcheroo_set_state()   kfd_ioctl_acquire_vm()
  ...                             mutex_lock(&p->mutex)
  kfd_process_restore_cwsr()      ...
    lock(&kfd_processes_mutex)    kfd_process_free_gpuvm_map()
    if (qpd->cwsr_map.is_iomem)
                                  amdgpu_amdkfd_gpuvm_unmap_bo_from_kernel()
    kfd_process_device_fill_cwsr()
      <-- use-after-unmap write
                                  iosys_map_clear(map)

During system resume, an asynchronous debugger exit via mmput_async() can
also clear qpd->trap_debug_flag under target->mutex while restore rewrites
VRAM.  Holding p->mutex around the per-process rebuild in
kfd_process_restore_cwsr() would serialize these paths.

[Severity: Medium]
Can an unprivileged user exhaust CPU-visible VRAM on small-BAR dGPUs now
that kfd_process_device_init_cwsr_dgpu() allocates VRAM without checking
kfd_dev_is_large_bar(dev)?

Because this path sets KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC and
KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS, each AMDKFD_IOC_ACQUIRE_VM pins
visible VRAM, bypassing the small-BAR check in
kfd_ioctl_alloc_memory_of_gpu().

A local user can create thousands of secondary contexts via
AMDKFD_IOC_CREATE_PROCESS to fill or fragment a 256 MiB BAR.  Neither KFD
accounting nor amdgpu_bo_pin() caps pinned visible VRAM, starving KMS
pinning in dm_plane_helper_prepare_fb().

Gating VRAM CWSR placement on kfd_dev_is_large_bar(dev) would avoid
exposing small-BAR dGPUs.

[Severity: Medium]
Does kfd_process_device_init_cwsr_dgpu() leave pdd->runtime_inuse set
when VRAM allocation falls back to GTT or VM setup fails?

kfd_process_device_runtime_get(pdd) runs before kfd_process_alloc_gpuvm(),
so on runtime-PM-capable dGPUs pdd->runtime_inuse stays set if VRAM
allocation falls back to GTT, returns an error, or
kfd_process_device_init_vm() unwinds at err_get_pasid.

The dGPU then stays out of runtime suspend until process exit in
kfd_process_destroy_pdds() even though no CWSR buffer is in VRAM.
Latching pdd->runtime_inuse only after VRAM CWSR and VM setup succeed
would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214185027.3900=
12-1-James.Zhu@amd.com?part=3D4
