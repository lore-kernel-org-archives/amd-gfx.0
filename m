Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF09F606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 21:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTLWU23O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B1EB10FAA9;
	Mon, 14 Dec 2026 21:28:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6AE0610EC8F;
 Mon, 14 Dec 2026 21:28:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 26D2B456F9;
 Mon, 14 Dec 2026 21:28:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E46C81F01568;
 Mon, 14 Dec 2026 21:28:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797283720;
 bh=AxY0TOBrhSmnh6xY5L4NrWBI3hBKo8vNF2ridj1n4Yc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hTLWU23O/+ZIiFb1iil4SAzqZhizyQpSvGUZEaofkkUnVPle1jZJkYq2NVZxg5tGe
 fp3gPu992Xhy4mBSUYs5CI+WSzbPDEl0SU1OQk5PTD74QUo0+eqAdOuZk4ABQHZgDu
 cYPZ/3p51kd71WW872vL7qJrSfd1C/8C8Z/M5GyQC8qHosrv26uT5VYa4wb5NKK3W1
 COmn8jTfCz9RdmflkhJ0MYFEaC/uW1WMifxG9ZSA7l12XnaAT8TD1n3fDcLudkTtQg
 cB1Fp/VA8RUbaO0IPMOCO7Xpd2mvoS+zplGLWFLp93+l5MCYdPoshbcLSnCtDWJmNz
 NXUfzXMxh5EJg==
Message-ID: <sashiko-outbox-269489@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/4] drm/amdgpu: don't read VRAM for the devcoredump
 during a reset
To: "Matt Turner" <mattst88@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v5-3-20eb1499f00b@gmail.com>
References: <20261214-amdgpu-devcoredump-fixes-v5-0-20eb1499f00b@gmail.com>
 <20261214-amdgpu-devcoredump-fixes-v5-3-20eb1499f00b@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 21:28:39 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/amdgpu: simultaneous kvcalloc() of all IBs in coredump
  amplifies RAM
- [Medium] drm/amdgpu: OOB write in amdgpu_coredump_save_vram_lost() on
  stale count
- [Medium] drm/amdgpu: reset_domain->sem held across slow VRAM IB reads
  in coredump
--

commit 0340ce516aac319bbb82e7e57879ab3eeac13352
Author: Matt Turner <mattst88@gmail.com>

drm/amdgpu: don't read VRAM for the devcoredump during a reset

This commit splits IB reading in the devcoredump worker so that VRAM IBs are
read under a down_read_trylock() of reset_domain->sem after reserving BOs a=
nd
allocating buffers.  It also records per-device VRAM lost counters across an
XGMI hive in amdgpu_coredump() to skip IBs whose VRAM was lost in a reset.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> index 46f21db293cb8..559a4e2ac1933 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> @@ -238,20 +238,118 @@ static void amdgpu_devcoredump_read_vram(struct am=
dgpu_device *adev,

[ ... ]

> +	if (!down_read_trylock(&adev->reset_domain->sem))
> +		return;
> +
> +	for (int i =3D 0; i < coredump->num_ibs; i++) {

[ ... ]

> +		amdgpu_res_first(ib->vram_bo->tbo.resource, ib->offset, size,
> +				 &cursor);
> +		while (cursor.remaining) {
> +			/*
> +			 * The MM_INDEX/MM_DATA fallback for CPU invisible VRAM
> +			 * keeps interrupts disabled for the whole call, so read
> +			 * 4 KiB at a time.
> +			 */
> +			u64 len =3D min_t(u64, cursor.size, SZ_4K);
> +
> +			amdgpu_devcoredump_read_vram(bo_adev, cursor.start,
> +						     &ib->content[off], len);
> +			off +=3D len / 4;
> +			amdgpu_res_next(&cursor, len);
> +			cond_resched();
> +		}
> +		drm_dev_exit(idx);
> +		ib->valid =3D true;
> +	}
> +
> +	up_read(&adev->reset_domain->sem);
> +}

[Severity: Medium]
Can holding adev->reset_domain->sem across the entire VRAM read loop stall a
subsequent GPU or XGMI hive reset?

When IBs sit in CPU-invisible VRAM above visible_vram_size,
amdgpu_devcoredump_read_vram() falls back to amdgpu_device_mm_access(),
issuing per-dword uncached MMIO under mmio_idx_lock.  For a large multi-IB
dump (up to 192 IBs on GFX or 49 IBs on MM rings), that can take seconds.

If another reset starts mid-dump, amdgpu_device_lock_reset_domain() blocks =
on
down_write(&reset_domain->sem) until this loop finishes, and rwsem writer
fairness blocks all new down_read() callers across the GPU and its XGMI pee=
rs
in the meantime.  Checking amdgpu_reset_pending(adev->reset_domain) inside =
the
while (cursor.remaining) loop and aborting (exiting drm_dev_exit() with
ib->valid left false) would let a waiting reset proceed within one 4 KiB
chunk.

[ ... ]

> @@ -299,25 +401,29 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
>  		}
>  	}
> =20
> +	/*
> +	 * Allocate the buffers and read the IBs that aren't in VRAM first, as
> +	 * the VRAM is read with the reset domain locked.
> +	 */
>  	for (int i =3D 0; i < coredump->num_ibs; i++) {
> +		struct amdgpu_devcoredump_ib *ib =3D &ibs[i];
>  		u64 size =3D (u64)coredump->ibs[i].ib_size_dw * 4;
> -		bool emit_content =3D false;
> =20
>  		/* amdgpu_device_mm_access() can fail without telling us. */
> -		ib_content =3D kvcalloc(coredump->ibs[i].ib_size_dw, 4,
> -				      GFP_KERNEL);
> -		if (!ib_content)
> +		ib->content =3D kvcalloc(coredump->ibs[i].ib_size_dw, 4,
> +				       GFP_KERNEL);
> +		if (!ib->content)
>  			continue;
> =20
>  		va_start =3D coredump->ibs[i].gpu_addr & AMDGPU_GMC_HOLE_MASK;
>  		mapping =3D amdgpu_vm_bo_lookup_mapping(vm, va_start);
>  		abo =3D amdgpu_devcoredump_mapping_bo(mapping);
>  		if (!abo || !abo->tbo.resource)
> -			goto output_ib_content;
> +			continue;

[ ... ]

>  unlock:
>  	drm_exec_fini(&exec);
> +	for (int i =3D 0; i < coredump->num_ibs; i++)
> +		kvfree(ibs[i].content);
> +	kvfree(ibs);
>  }

[Severity: High]
Does allocating ib->content for every IB upfront allow an unprivileged
submission to trigger large simultaneous GFP_KERNEL allocations?

Previously, amdgpu_devcoredump_print_ibs() allocated and freed one ib_conte=
nt
buffer per iteration.  Now it calls kvcalloc() for every IB before checking
whether the VA is mapped, aligned, or backed by a BO, and keeps all buffers
allocated until after drm_exec_fini().

Through DRM_IOCTL_AMDGPU_CS, an unprivileged user can submit up to 192 IBs =
of
~4 MiB each (~768 MiB) on GFX or 49 IBs of ~32 MiB each (~1.53 GiB) on MM
rings such as VCN without any backing BOs when parse_cs is NULL.  On a hang,
the worker allocates that memory uncharged to memcg while holding drm_exec
dma_resv locks on the VM root PD and all IB BOs, risking direct reclaim sta=
lls
or host OOM kills.

Validating the mapping, bounds, alignment, and placement before allocating,
releasing drm_exec before formatting, and capping total buffered IB bytes to
what fits in AMDGPU_CORE_DUMP_SIZE_MAX would avoid this amplification.

[ ... ]

> @@ -626,6 +711,45 @@ static void amdgpu_devcoredump_deferred_work(struct =
work_struct *work)
>  	adev->coredump =3D NULL;
>  }
> =20
> +/*
> + * Record the VRAM lost counters, so that the worker can tell whether a =
reset
> + * lost the VRAM holding an IB since the hang.
> + */
> +static void amdgpu_coredump_save_vram_lost(struct amdgpu_device *adev,
> +					   struct amdgpu_coredump_info *coredump)
> +{
> +	struct amdgpu_hive_info *hive =3D adev->hive;
> +	struct amdgpu_device *tmp_adev;
> +	u32 i =3D 0;
> +
> +	coredump->vram_lost_counter =3D atomic_read(&adev->vram_lost_counter);
> +
> +	if (!hive || adev->gmc.xgmi.num_physical_nodes <=3D 1)
> +		return;
> +
> +	/*
> +	 * The callers hold the hive lock, which keeps the device list stable
> +	 * and no longer than number_devices.
> +	 */
> +	lockdep_assert_held(&hive->hive_lock);
> +
> +	coredump->peers =3D kvcalloc(atomic_read(&hive->number_devices),
> +				   sizeof(*coredump->peers), GFP_NOWAIT);
> +	if (!coredump->peers)
> +		return;
> +
> +	list_for_each_entry(tmp_adev, &hive->device_list, gmc.xgmi.head) {
> +		if (tmp_adev =3D=3D adev)
> +			continue;
> +
> +		coredump->peers[i].adev =3D tmp_adev;
> +		coredump->peers[i].vram_lost_counter =3D
> +			atomic_read(&tmp_adev->vram_lost_counter);
> +		i++;
> +	}
> +	coredump->num_peers =3D i;
> +}

[Severity: Medium]
Can the list_for_each_entry() loop write past coredump->peers when
hive->number_devices is stale?

amdgpu_xgmi_remove_device() unlinks from hive->device_list under
hive->hive_lock, drops the lock, and only then decrements
hive->number_devices.  Meanwhile, amdgpu_xgmi_add_device() overwrites
hive->number_devices with atomic_set(&hive->number_devices, count) under
hive->hive_lock:

CPU0                             CPU1
amdgpu_xgmi_remove_device() (x2)
  lock(&hive->hive_lock)
  list_del(&adev->gmc.xgmi.head)
  unlock(&hive->hive_lock)
                                 amdgpu_xgmi_add_device()
                                   lock(&hive->hive_lock)
                                   list_add_tail(...)
                                   atomic_set(&hive->number_devices, N)
                                   unlock(&hive->hive_lock)
  atomic_dec_return(...) (x2)
                                 amdgpu_coredump_save_vram_lost()
                                   kvcalloc(N - 2, ...)
                                   peers[N - 2] =3D ...
                                     <-- out-of-bounds write

Because hive->device_list still holds N devices (N - 1 peers), the loop
overflows coredump->peers; if hive->number_devices drops to 0, kvcalloc()
returns ZERO_SIZE_PTR, which passes the NULL check and faults on
coredump->peers[0].  Counting the entries on hive->device_list directly und=
er
hive->hive_lock (for example with list_count_nodes()) avoids relying on
hive->number_devices.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-amdgpu-dev=
coredump-fixes-v5-0-20eb1499f00b@gmail.com?part=3D3
