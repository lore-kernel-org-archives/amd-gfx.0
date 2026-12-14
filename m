Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A8BF606A331
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 10:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5JqqsZe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D83A10F49C;
	Mon, 14 Dec 2026 10:14:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D949610F49A;
 Mon, 14 Dec 2026 10:14:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A9EA944E39;
 Mon, 14 Dec 2026 10:14:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A87B1F01565;
 Mon, 14 Dec 2026 10:14:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797243241;
 bh=GBrT/o2eKATlXFpu/Q+aXjeGRb4r9r2B7T86oH7Qm18=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=H5JqqsZebbPjrSr0kOQIxCF1VgV5glh28aWXEjSx0ng3mwiHAWMMFzDvD2ALsUOhm
 49ZJTtBngSKrtxn+DWCEkzRXP53kdYzNmIaZk+mFZV+72jU58xiqZ4XVZIaiiXvbJS
 o+iWDS7ZwlpIAEc5pigsjy1H/yuFu+tFa0biffV3KyBiAe4OXjkveIqLcbOWMlI4pa
 AWVQcEGMYlj7HYA9ReJ9//rAqgw61F5IaQdoVrdQA4EKK1C/6keVwac4a36zyW8UG/
 sQEAuS9mVOvwlLSodnnmDD/RwC3ATGfDwHrMf6jYuHZBSpZnFD0nhHfmFBnXRDp9Lj
 VUf0WHJi62IrQ==
Message-ID: <sashiko-outbox-268278@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/amdgpu: clear only the dirty ranges of
 partially clear blocks
To: "Arunpravin Paneer Selvam" <Arunpravin.PaneerSelvam@amd.com>,
 dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214095933.791794-2-Arunpravin.PaneerSelvam@amd.com>
References: <20261214095933.791794-1-Arunpravin.PaneerSelvam@amd.com>
 <20261214095933.791794-2-Arunpravin.PaneerSelvam@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:14:00 +0000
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
- [Medium] drm/amdgpu: leak job and IB on prepare failure in
  amdgpu_ttm_fill_dirty()
- [Medium] drm/amdgpu: amdgpu_ttm_fill_dirty() fallback exceeds
  selective IB slots
- [Medium] drm/amdgpu: O(W*E) dirty-extent rescan in
  amdgpu_ttm_fill_dirty()
--

commit 0bc55df54b8b50ba3ff6f98b3ea1a174a7d58ae3
Author: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>

drm/amdgpu: clear only the dirty ranges of partially clear blocks

This commit adds amdgpu_ttm_fill_dirty() and calls it from
amdgpu_ttm_clear_buffer() so partially clear VRAM blocks only clear their
dirty ranges per 256MiB window, falling back to clearing the whole window if
the fill packets exceed one 256-byte IB pool slot.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_ttm.c
> index 30ec5cb9ddf5c..3f3c81600f9e1 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> @@ -2652,6 +2652,102 @@ static int amdgpu_ttm_fill_mem(struct amdgpu_devi=
ce *adev,

[ ... ]

> +	base =3D amdgpu_ttm_domain_start(adev, TTM_PL_VRAM);
> +	end =3D start + size;
> +	max_bytes =3D ALIGN_DOWN(funcs->fill_max_bytes, SZ_256);
> +	max_packets =3D SZ_256 / (funcs->fill_num_dw * 4);
> +
> +	/* Count the fill packets, stop once they exceed one IB pool slot */
> +	num_packets =3D 0;
> +	gpu_buddy_for_each_dirty_range(mm, block, &range) {
> +		range_start =3D max(range.start, start);
> +		range_end =3D min(range.end, end);
> +		if (range_start >=3D range_end)
> +			continue;
> +
> +		num_packets +=3D DIV_ROUND_UP_ULL(range_end - range_start,
> +						max_bytes);
> +		if (num_packets > max_packets)
> +			break;
> +	}

[Severity: Medium]
Can this rescanning of block->dirty_extents turn clearing large blocks into
O(W * E) work under entity->lock?

amdgpu_ttm_clear_buffer() invokes amdgpu_ttm_fill_dirty() once per 256MiB
window while holding entity->lock.  Both gpu_buddy_for_each_dirty_range()
loops restart at the head of block->dirty_extents and keep iterating even
after range.start >=3D end, despite extents being sorted in ascending order.

On multi-gigabyte fragmented blocks this inflates allocation latency and
stalls concurrent clears sharing the entity.  Breaking once range.start >=3D
end and carrying a cursor across windows of the same block would keep the
traversal linear.

> +	if (!num_packets)
> +		return 0;
> +
> +	/* Too many packets for one IB pool slot, fill the whole window */
> +	fill_window =3D false;
> +	if (num_packets > max_packets) {
> +		num_packets =3D DIV_ROUND_UP_ULL(size, max_bytes);
> +		fill_window =3D true;
> +	}

[Severity: Medium]
Should max_packets be at least DIV_ROUND_UP_ULL(size, max_bytes) so the
fallback does not use more IB slots and packets than selective clearing?

On engines with fill_max_bytes <=3D 4 MiB (for example sdma_v5_0, where
max_packets is 12 but a 256MiB window takes 64 packets across 5 IB slots),
dirty ranges needing 13 to 63 packets trigger fill_window =3D true.  That
allocates more IB pool slots, emits more SDMA packets, and zeroes the whole
256MiB window instead of only the dirty ranges.

> +	num_dw =3D ALIGN(num_packets * funcs->fill_num_dw, 8);
> +	r =3D amdgpu_ttm_prepare_job(adev, entity, num_dw, resv,
> +				   false, &job, k_job_id);
> +	if (r)
> +		return r;

[Severity: Medium]
Does this leak job and its delayed IB pool slot if amdgpu_ttm_prepare_job()
fails after allocating the job?

When resv is non-NULL (as passed by amdgpu_bo_create()),
amdgpu_ttm_prepare_job() calls drm_sched_job_add_resv_dependencies() after
amdgpu_job_alloc_with_ib() succeeds.  If that returns -ENOMEM, neither
helper frees job, permanently leaking it and its AMDGPU_IB_POOL_DELAYED slo=
t.

Freeing *job with amdgpu_job_free() inside amdgpu_ttm_prepare_job() on that
error path would cover amdgpu_ttm_fill_dirty() and existing callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214095933.7917=
94-1-Arunpravin.PaneerSelvam@amd.com?part=3D2
