Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B58D606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 18:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G/gmVL3W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AECF110E7AA;
	Mon, 14 Dec 2026 18:12:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B290610E7AA
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 18:12:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 613B74562A;
 Mon, 14 Dec 2026 18:12:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32F2C1F01568;
 Mon, 14 Dec 2026 18:12:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797271958;
 bh=IqlKp3apprH43TO4D2cuN94FVTFr7Klusb8rtzx5EV0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=G/gmVL3WCk11Wb1T4gFEaX/ZxyR+qCePmJ8D0oy5aOrYkl7UCvLVz92DiqqXn98hs
 1sIOePuKaF+Jj22IyL304OMOepnAfBIAC1ejFDaNReWiwqGvFCtokAHC8Om5GDyJ6j
 difIbZQh/WU3Xm/bju5v5GbfbH9OltQgfbiVMLOMSNyXkj3p1A7ke6xP+CUf94lFQS
 tUTm6F4NpmsOX3/kRu5tH+FDqnpBK7ZKMcrlKR9bFXJpwBom/6u7CjSo/SzEE7bcAU
 VZ2OIMJJeZ5Nd0KVJ7NLUnRowvy9J2GAuftJ9ts5jcmSI/gBSKAwgG7862PfHWOYAV
 yubI2TT7cCq2g==
Message-ID: <sashiko-outbox-269224@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] Revert "drm/amdkfd: move TBA/TMA back to system
 memory"
To: "James Zhu" <James.Zhu@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214170515.383611-5-James.Zhu@amd.com>
References: <20261207181319.4089368-1-James.Zhu@amd.com>
 <20261214170515.383611-1-James.Zhu@amd.com>
 <20261214170515.383611-5-James.Zhu@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 18:12:37 +0000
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
- [Medium] drm/amdkfd: VRAM CWSR permanently blocks runtime suspend from
  acquire_vm
- [Medium] drm/amdkfd: runtime PM ref not released on CWSR error or GTT
  fallback
- [Medium] drm/amdkfd: missing GTT fallback on visible VRAM CWSR
  allocation failure
- [Medium] drm/amdkfd: missing p->mutex in kfd_process_restore_cwsr()
  causes races
- [Medium] drm/amdkfd: kfd_process_device_init_cwsr_dgpu() pins
  small-BAR visible VRAM
--

commit 4efd528b5f600bbd6e537b00db13f347779f3e74
Author: James Zhu <James.Zhu@amd.com>

Revert "drm/amdkfd: move TBA/TMA back to system memory"

This commit reverts c62502667469 ("drm/amdkfd: move TBA/TMA back to system
memory"), changing kfd_process_device_init_cwsr_dgpu() to place CWSR TBA/TMA
buffers in VRAM for all GFX 9.4.2 and newer devices unless apu_prefer_gtt is
set.

Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/6116

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/a=
md/amdkfd/kfd_process.c
> index a62e622f872da..8d66192b176f4 100644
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
Does widening VRAM CWSR placement to all GFX >=3D 9.4.2 dGPUs keep idle
consumer and hybrid-laptop GPUs out of runtime suspend for the lifetime of
the process?

Because commit "drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after system
resume" skips CWSR restoration on runtime resume and instead calls
kfd_process_device_runtime_get() here, AMDKFD_IOC_ACQUIRE_VM
(kfd_ioctl_acquire_vm() -> kfd_process_device_init_vm()) now synchronously
wakes suspended GFX 10/11/12/13 dGPUs and sets pdd->runtime_inuse until
kfd_process_destroy_pdds() runs at process exit.

Previously, pdd->runtime_inuse was deferred until
kfd_bind_process_to_device(), so processes that merely initialize and
enumerate GPUs did not block BOCO/BACO runtime suspend.  This runtime PM
regression is also not mentioned in the commit message.

[Severity: Medium]
Can kfd_process_device_init_cwsr_dgpu() leak the runtime PM reference until
process exit when CWSR allocation fails or falls back to GTT?

kfd_process_device_runtime_get() sets pdd->runtime_inuse before
kfd_process_alloc_gpuvm(), but nothing releases it if the allocation fails,
if a fragmented VRAM BO falls back to GTT, or if
kfd_process_device_init_vm() unwinds on !avm->pasid.  With GFX 10/11/12/13
dGPUs now entering this path, a failed VM init or GTT fallback leaves the
GPU unable to runtime suspend until kfd_process_destroy_pdds().

Holding a temporary runtime PM reference during setup and committing
pdd->runtime_inuse only after a contiguous VRAM buffer and VM setup succeed
would avoid keeping the device awake unnecessarily.

[Severity: Medium]
Should kfd_process_device_init_cwsr_dgpu() fall back to GTT when the
initial CPU-visible VRAM allocation fails?

With KFD_IOC_ALLOC_MEM_FLAGS_VRAM | KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC,
amdgpu_bo_placement_from_domain() restricts the BO to CPU-visible VRAM with
no GTT fallback domain.  On small-BAR GFX 10/11/12/13 dGPUs where visible
VRAM is shared with display scanout buffers, or when another job fills VRAM,
kfd_process_alloc_gpuvm() returns -ENOMEM directly and fails
AMDKFD_IOC_ACQUIRE_VM where GTT previously succeeded.

[Severity: Medium]
Is p->mutex missing in kfd_process_restore_cwsr() when rebuilding CWSR
buffers?

With this change enabling VRAM CWSR on hybrid-graphics GFX 10/11/12 dGPUs,
amdgpu_switcheroo_set_state(VGA_SWITCHEROO_ON) calls amdgpu_device_resume()
-> kgd2kfd_resume() -> kfd_process_restore_cwsr() with in_suspend set,
in_runpm clear, and userspace unfrozen.  Because kfd_process_restore_cwsr()
only takes kfd_processes_mutex, it can race with concurrent KFD ioctls that
mutate qpd->cwsr_map under p->mutex:

CPU0 (vga_switcheroo)         CPU1 (AMDKFD_IOC_ACQUIRE_VM)
amdgpu_switcheroo_set_state() kfd_ioctl_acquire_vm()
  amdgpu_device_resume()        mutex_lock(&p->mutex)
    kgd2kfd_resume()            kfd_process_device_init_vm()
      kfd_process_restore_cwsr()  kfd_process_device_init_cwsr_dgpu()
        mutex_lock(                 /* sets qpd->cwsr_map */
          &kfd_processes_mutex)   /* !avm->pasid unwind */
                                  kfd_process_device_destroy_cwsr_dgpu()
                                    kfd_process_free_gpuvm_map()
                                      /* unmaps BO before clearing map */
        if (cwsr_map.is_iomem)
          kfd_process_device_fill_cwsr()  <-- use-after-unmap MMIO write

It can also race with kfd_process_notifier_release_internal() clearing
qpd->trap_debug_flag via mmput_async() during system resume.  Acquiring
p->mutex around the per-process rebuild in kfd_process_restore_cwsr()
serializes it with all writers.

[Severity: Medium]
Can an unprivileged user exhaust CPU-visible VRAM on small-BAR GFX 10/11/12
dGPUs through this path?

Unlike kfd_ioctl_alloc_memory_of_gpu(), which rejects
KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC | KFD_IOC_ALLOC_MEM_FLAGS_VRAM when
!kfd_dev_is_large_bar(dev), kfd_process_device_init_cwsr_dgpu() now
permanently pins CPU-visible VRAM on small-BAR dGPUs.  An unprivileged user
can create up to 65,534 secondary contexts via AMDKFD_IOC_CREATE_PROCESS
and call AMDKFD_IOC_ACQUIRE_VM on each, while neither
__get_available_memory() nor amdgpu_bo_pin() caps pinned visible VRAM.

On a 256 MiB small-BAR GPU this can exhaust or fragment CPU-visible VRAM,
causing KMS cursor and framebuffer pinning in dm_plane_helper_prepare_fb()
and other users' AMDKFD_IOC_ACQUIRE_VM calls to fail with -ENOMEM.  Gating
VRAM CWSR placement on kfd_dev_is_large_bar(dev) would avoid exposing
small-BAR devices.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214170515.3836=
11-1-James.Zhu@amd.com?part=3D4
