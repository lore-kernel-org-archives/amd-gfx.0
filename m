Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 734DB606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 21:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKPGvlhF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0945210FAD6;
	Mon, 14 Dec 2026 21:24:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2DAC110FAE0;
 Mon, 14 Dec 2026 21:24:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CB99742B6A;
 Mon, 14 Dec 2026 21:24:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EA091F00936;
 Mon, 14 Dec 2026 21:24:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797283464;
 bh=pUOLB1P+f+SPMPCNg08npO0phmItLjtD6pxr0eoqvTM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LKPGvlhF5DKHuNliu6e7aboxomWjpJzS4Jwcj2NPMU5bpHFFeRKG6rOhx2Zfwbrn1
 hqrGVlcOs49amZJfaf1gWn8ny4PL+DUaBnGQvWCpCGrfecg7hTZPkCoSaDo5dS1EGM
 n+gYKZ2/nsp78tmYb8ALZwo8cVOY6ctaID7oANu7UCUlVCb4XSttPmyB6bRrraHU2N
 +K55ztw19l7vE5GKRi4mSMtJXTVNhpldLx40zVPEPcIH+lXMWxqHi/AlQ1XuDKr1Nj
 DLIkMSC8J6wG4msr2YE0hN2QIU6CfHp1qCS8u+dnNI66pd1fQIqcNNFH1S+XB7D+xX
 39z+kIKpQ/uTw==
Message-ID: <sashiko-outbox-269487@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/4] drm/amdgpu: fix IB content read in the devcoredump
To: "Matt Turner" <mattst88@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v5-1-20eb1499f00b@gmail.com>
References: <20261214-amdgpu-devcoredump-fixes-v5-0-20eb1499f00b@gmail.com>
 <20261214-amdgpu-devcoredump-fixes-v5-1-20eb1499f00b@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 21:24:24 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: missing runtime PM ref for VRAM reads in
  devcoredump IB dump
- [Low] drm/amdgpu: wrong le32_to_cpus() byte swap on big-endian
  devcoredump IBs
--

commit 0f27ab371108b124373372c9bae5e3b6446a70e5
Author: Matt Turner <mattst88@gmail.com>

drm/amdgpu: fix IB content read in the devcoredump

This commit hardens IB content dumping in amdgpu_devcoredump_print_ibs()
by validating mappings, BO resources, bounds, and alignment, and by
dispatching reads by placement type with a new VRAM helper and per-IB
kmap.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> index 30a8b4c5591dd..f093f924986be 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c

[ ... ]

> @@ -209,6 +211,30 @@ static void amdgpu_devcoredump_fw_info(struct amdgpu=
_device *adev,
>  	}
>  }
> =20
> +static struct amdgpu_bo *
> +amdgpu_devcoredump_mapping_bo(struct amdgpu_bo_va_mapping *mapping)
> +{
> +	/* PRT mappings have a bo_va with no BO behind it. */
> +	return mapping ? mapping->bo_va->base.bo : NULL;
> +}
> +
> +/*
> + * Read VRAM into dwords in host byte order. The CPU visible aperture gi=
ves
> + * the bytes as they are in VRAM, while MM_DATA gives dwords.
> + */
> +static void amdgpu_devcoredump_read_vram(struct amdgpu_device *adev,
> +					 loff_t pos, u32 *buf, size_t size)
> +{
> +	size_t count =3D amdgpu_device_aper_access(adev, pos, buf, size, false);
> +
> +	for (size_t i =3D 0; i < count / 4; i++)
> +		le32_to_cpus(&buf[i]);
> +
> +	if (count < size)
> +		amdgpu_device_mm_access(adev, pos + count, buf + count / 4,
> +					size - count, false);
> +}

[Severity: Low]
Does calling le32_to_cpus() here (and after memcpy() in the system/GTT
path of amdgpu_devcoredump_print_ibs()) byte-swap the dumped IB dwords
on big-endian hosts?

Under __BIG_ENDIAN, amdgpu enables 32-bit hardware byte-swapping on IB
fetch (for example bit 1 in gfx_v10_0_ring_emit_ib_gfx() and
IB_SWAP_ENABLE in sdma_v5_0_gfx_resume_single()), so IB dwords in system
memory, GTT, and VRAM are already stored in host byte order.  memcpy()
and memcpy_fromio() therefore return host-order values, and
le32_to_cpus() corrupts the dumped hex output.

Conversely, amdgpu_device_mm_access() reads mmMM_DATA via
RREG32_NO_KIQ() -> readl(), which byte-swaps the 4 VRAM bytes on
big-endian hosts, so that path is the one that needs swapping to match
host byte order.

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
> +			int idx;
> =20
> -			if (abo->tbo.resource->mem_type !=3D TTM_PL_VRAM)
> -				goto output_ib_content;
> +			/* The aperture path doesn't check for unplug itself. */
> +			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx))
> +				break;
> =20
> -			amdgpu_res_first(abo->tbo.resource, offset,
> -					 coredump->ibs[i].ib_size_dw * 4, &cursor);
> +			off =3D 0;
> +			amdgpu_res_first(abo->tbo.resource, offset, size,
> +					 &cursor);
>  			while (cursor.remaining) {
> -				amdgpu_device_mm_access(adev, cursor.start,
> -							&ib_content[off], cursor.size,
> -							false);
> -				off +=3D cursor.size / 4;
> -				amdgpu_res_next(&cursor, cursor.size);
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
> +			drm_dev_exit(idx);

[Severity: Medium]
Can amdgpu_devcoredump_read_vram() access BAR0 and MMIO registers on a
runtime-suspended GPU?

amdgpu_devcoredump_deferred_work() runs asynchronously without holding a
runtime PM reference, while amdgpu_fence_process() drops the job's
reference via pm_runtime_put_autosuspend() once the fence signals.  If
adev or a peer bo_adev enters BACO, BOCO, or D3cold via
amdgpu_pmops_runtime_suspend(), the HDP invalidation, BAR0
memcpy_fromio(), and mmMM_INDEX/mmMM_DATA accesses can cause PCIe AER
errors, bus hangs, or corrupted IB dumps.

Taking a runtime PM reference on bo_adev (for example via
pm_runtime_get_if_active(), or pm_runtime_get_sync() outside the
drm_exec locks) would guard these hardware accesses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-amdgpu-dev=
coredump-fixes-v5-0-20eb1499f00b@gmail.com?part=3D1
