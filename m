Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46831606A321
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 06:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HDGWn+Zn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D628F10E2ED;
	Thu, 17 Dec 2026 06:47:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0501110E2ED
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:47:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A8FA942ABF;
 Thu, 17 Dec 2026 06:47:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 779531F01564;
 Thu, 17 Dec 2026 06:47:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797490068;
 bh=kI4iZxni763wGbvXf9XHRamAYtepp+qw3gEFYhDUVhk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=HDGWn+ZnRAOeoLKPy8X0alpBrgxYo2yZao/QQC7ZbmTefrvGJW4Lxhyb1ru9WfXiz
 qaIJJ3VmTUlVxxrOerEOXNDmWUMMmSjmQIFxDV4cQi7iTMEtWPm7jV6hnqq8B+l/X0
 w9qYvCpFD3w5Mb9XeSYv+YIyCBjQFxsUNB6TQySvxdAQ28Xj/hisD5ZEd0qf6Bn8BF
 PjPqzBkptwZHvtS5kjBdOG7GP9y/TxbjdeS7G05qxW2Yd2K7xWGEexTFqhFwUIbMDM
 xpqRe2YYm71p07YsrwR9XHH0N8g1hxXiuec/dEgX/VxNYvhRgBHxuZFtgwkGwgekDd
 1//y6HfpjPTcQ==
Message-ID: <sashiko-outbox-274622@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 05/14] drm/amdgpu/gfx12: save and restore a gfx HQD
To: "Jesse Zhang" <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217063402.2388301-5-Jesse.Zhang@amd.com>
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
 <20261217063402.2388301-5-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:47:48 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/amdgpu: stale inactive HQD shadows active slot in
  gfx_v12_0_save_hqd()
- [Medium] drm/amdgpu: unmasked regCP_GFX_MQD_BASE_ADDR_HI leaks
  APP_VMID in save_hqd()
- [Low] drm/amdgpu: torn 64-bit wptr read in gfx_v12_0_save_hqd()
--

commit 4e2276f1cf8d051971778589967e67a7531777a8
Author: Jesse Zhang <Jesse.Zhang@amd.com>

drm/amdgpu/gfx12: save and restore a gfx HQD

This commit implements save_hqd() and restore_hqd() callbacks for GFX12 to
capture ring pointers and connection state from an active HQD and write the
saved pointers back into the MQD.

> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v12_0.c
> index b8679d4e53c11..fb0d1065f6cae 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c

[ ... ]

> @@ -3876,6 +3882,59 @@ static int gfx_v12_0_wait_for_idle(struct amdgpu_i=
p_block *ip_block)
>  	return -ETIMEDOUT;
>  }
> =20
> +#define GFX12_HPD_QUEUE_STATE_CONNECTED_MIN	3
> +#define GFX12_HPD_QUEUE_STATE_CONNECTED_MAX	15
> +
> +static bool gfx_v12_0_save_hqd(struct amdgpu_device *adev, u32 doorbell_=
index,
> +			       struct amdgpu_gfx_saved_hqd *hqd)
> +{
> +	u32 me, pipe, queue, status, state;
> +
> +	memset(hqd, 0, sizeof(*hqd));
> +	hqd->doorbell_index =3D doorbell_index;
> +	if (!gfx_v12_0_detect_hung_queue(adev, doorbell_index, &me, &pipe, &que=
ue))
> +		return true;
> +
> +	amdgpu_gfx_off_ctrl(adev, false);
> +	mutex_lock(&adev->srbm_mutex);
> +	soc24_grbm_select(adev, me, pipe, queue, 0);
> +	hqd->on_hqd =3D RREG32_SOC15(GC, 0, regCP_GFX_HQD_ACTIVE) &
> +		      CP_GFX_HQD_ACTIVE__ACTIVE_MASK;
> +	if (!hqd->on_hqd)
> +		goto out;

[Severity: Medium]
Can a stale inactive HQD slot shadow an active slot for the same
doorbell_index?

gfx_v12_0_detect_hung_queue() scans me, pipe, and queue in ascending order
and stops at the first slot whose regCP_RB_DOORBELL_CONTROL matches
doorbell_index without checking regCP_GFX_HQD_ACTIVE.  If a lower-numbered
inactive slot retains a stale doorbell configuration for a queue currently
active on a higher slot, gfx_v12_0_save_hqd() sees regCP_GFX_HQD_ACTIVE as =
0,
sets hqd->on_hqd to false, and exits without inspecting the remaining slots.

That causes the active user queue to be omitted from HQD save and restore
across a GFX engine soft reset, leaving it wedged.  Scanning HQD slots
directly in gfx_v12_0_save_hqd() and skipping inactive slots avoids this.

> +	hqd->mqd_addr =3D RREG32_SOC15(GC, 0, regCP_GFX_MQD_BASE_ADDR) |
> +			(u64)RREG32_SOC15(GC, 0, regCP_GFX_MQD_BASE_ADDR_HI) << 32;

[Severity: Medium]
Should regCP_GFX_MQD_BASE_ADDR and regCP_GFX_MQD_BASE_ADDR_HI be masked
before combining them into hqd->mqd_addr?

In gc_12_0_0_sh_mask.h, regCP_GFX_MQD_BASE_ADDR_HI carries APP_VMID in bits
31:28 (CP_GFX_MQD_BASE_ADDR_HI__APP_VMID_MASK) and BASE_ADDR_HI only in bits
15:0, while regCP_GFX_MQD_BASE_ADDR carries BASE_ADDR in bits 31:2.  If
hardware or MES writes a non-zero APP_VMID, those bits leak into bits 63:60
of hqd->mqd_addr, breaking exact comparisons against the GTT
queue->mqd.gpu_addr and skipping the queue during soft-reset save and
restore.

Masking with CP_GFX_MQD_BASE_ADDR__BASE_ADDR_MASK and
CP_GFX_MQD_BASE_ADDR_HI__BASE_ADDR_HI_MASK avoids leaking non-address bits.

> +	hqd->offset =3D RREG32_SOC15(GC, 0, regCP_GFX_HQD_OFFSET);
> +	hqd->csmd_rptr =3D RREG32_SOC15(GC, 0, regCP_GFX_HQD_CSMD_RPTR);
> +	hqd->wptr =3D RREG32_SOC15(GC, 0, regCP_GFX_HQD_WPTR) |
> +		    (u64)RREG32_SOC15(GC, 0, regCP_GFX_HQD_WPTR_HI) << 32;

[Severity: Low]
Can reading regCP_GFX_HQD_WPTR and regCP_GFX_HQD_WPTR_HI as a single
low-then-high pair produce a torn 64-bit write pointer?

Before CP is halted during a GFX engine soft reset, non-guilty switched-out
user queues remain on their HQDs with doorbells enabled.  A concurrent
userspace 64-bit doorbell write crossing a 32-bit boundary between the two
MMIO reads leaves hqd->wptr off by 2^32 dwords, which gfx_v12_0_restore_hqd=
()
then writes back into the MQD and causes CP to fetch stale or unwritten ring
memory after remap.

Using a hi-lo-hi rollover check like smuio_v14_0_2_get_gpu_clock_counter()
would prevent tearing across 32-bit boundaries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217063402.2388=
301-1-Jesse.Zhang@amd.com?part=3D5
