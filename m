Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77359606A321
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 06:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hlj+Ulmn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0329A10E59F;
	Thu, 17 Dec 2026 06:48:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 690E210E59F
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:47:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4C16A40FF7;
 Thu, 17 Dec 2026 06:47:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D12D1F01566;
 Thu, 17 Dec 2026 06:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797490075;
 bh=NslHRkkn8+aAF30rtLFIG3GtyZvT8QwZ+TRSXuIPt4I=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Hlj+Ulmnau78R6rx3vZ6Vt144yL1nHucWnvzFVmJYql4JDUURtxWu+mTfSImMJDE6
 SZyu+4QqEtm3XVtLtjlfhiU6YqtHFqj6kP6jF9bAi6xG1jzmeSgNElvZwdzHQiMain
 6IdBVMfKaxsFQnSyEH8UIVyvHlPCiHizkhLP1O+fC4msBYKPXNw74ZOlVywuZFfyVs
 z2ApNISWfjeGsQVoJTebJSNmVfPT1Nqq17KWRlB00On+5b6M4A6hjvX/jcieHajZZc
 oV2ghCB2Z7RmZMMZpiWteSTWqVnrBcpgZfHOBeMa6DiUGe5z8rrO+dIF5Vrpf1D5Dk
 bpBd3XM/1wMiw==
Message-ID: <sashiko-outbox-274623@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 06/14] drm/amdgpu/gfx11: save and restore a gfx HQD
To: "Jesse Zhang" <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217063402.2388301-6-Jesse.Zhang@amd.com>
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
 <20261217063402.2388301-6-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:47:54 +0000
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
- [Medium] drm/amdgpu: unmasked MQD base address read in
  gfx_v11_0_save_hqd()
- [Medium] drm/amdgpu: stale inactive HQD shadows active slot in
  gfx_v11_0_save_hqd()
- [Medium] drm/amdgpu/gfx11: non-atomic 64-bit WPTR read in
  gfx_v11_0_save_hqd()
--

commit 830a0f019efe3a03f45d8438128a41039b62188d
Author: Jesse Zhang <Jesse.Zhang@amd.com>

drm/amdgpu/gfx11: save and restore a gfx HQD

This patch adds gfx_v11_0_save_hqd() and gfx_v11_0_restore_hqd() callbacks
to snapshot a GFX11 HQD's ring pointers and connection state and write the
saved pointers back into the MQD for switched-out queues.

> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v11_0.c
> index 8a63c68e445ae..a07e0f76f2e2d 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c

[ ... ]

> @@ -6823,6 +6829,59 @@ static void gfx_v11_0_emit_mem_sync(struct amdgpu_=
ring *ring)
>  	amdgpu_ring_write(ring, gcr_cntl); /* GCR_CNTL */
>  }
> =20
> +#define GFX11_HPD_QUEUE_STATE_CONNECTED_MIN	3
> +#define GFX11_HPD_QUEUE_STATE_CONNECTED_MAX	15
> +
> +static bool gfx_v11_0_save_hqd(struct amdgpu_device *adev, u32 doorbell_=
index,
> +			       struct amdgpu_gfx_saved_hqd *hqd)
> +{
> +	u32 me, pipe, queue, status, state;
> +
> +	memset(hqd, 0, sizeof(*hqd));
> +	hqd->doorbell_index =3D doorbell_index;
> +	if (!gfx_v11_0_detect_hung_queue(adev, doorbell_index, &me, &pipe, &que=
ue))
> +		return true;
> +
> +	amdgpu_gfx_off_ctrl(adev, false);
> +	mutex_lock(&adev->srbm_mutex);
> +	soc21_grbm_select(adev, me, pipe, queue, 0);
> +	hqd->on_hqd =3D RREG32_SOC15(GC, 0, regCP_GFX_HQD_ACTIVE) &
> +		      CP_GFX_HQD_ACTIVE__ACTIVE_MASK;
> +	if (!hqd->on_hqd)
> +		goto out;

[Severity: Medium]
Can a stale inactive HQD slot shadow an active slot for the same queue here?

gfx_v11_0_detect_hung_queue() returns the first (me, pipe, queue) whose
regCP_RB_DOORBELL_CONTROL matches doorbell_index without checking
regCP_GFX_HQD_ACTIVE.  If an earlier inactive slot retains a stale doorbell
offset while the queue is active on a later slot, hqd->on_hqd stays false.

After a GFX engine soft reset clears all HQDs, that queue is then neither
restored nor marked hung, leaving it wedged.  Scanning inside
gfx_v11_0_save_hqd() under one srbm_mutex lock and checking
regCP_GFX_HQD_ACTIVE in the loop avoids stopping on inactive slots.

> +	hqd->mqd_addr =3D RREG32_SOC15(GC, 0, regCP_GFX_MQD_BASE_ADDR) |
> +			(u64)RREG32_SOC15(GC, 0, regCP_GFX_MQD_BASE_ADDR_HI) << 32;

[Severity: Medium]
Should regCP_GFX_MQD_BASE_ADDR and regCP_GFX_MQD_BASE_ADDR_HI be masked
before building hqd->mqd_addr?

In gc_11_0_0_sh_mask.h, BASE_ADDR is bits [31:2] and BASE_ADDR_HI is bits
[15:0], while bits [31:28] of regCP_GFX_MQD_BASE_ADDR_HI hold APP_VMID.  If
hardware or MES sets APP_VMID, those bits leak into hqd->mqd_addr and break
matching against queue->mqd.gpu_addr, leaving the queue unrecovered.

Passing the masked 48-bit address through amdgpu_gmc_sign_extend() would
also keep it consistent with amdgpu_bo_gpu_offset() if an MQD is ever placed
at or above AMDGPU_GMC_HOLE_START.

> +	hqd->offset =3D RREG32_SOC15(GC, 0, regCP_GFX_HQD_OFFSET);
> +	hqd->csmd_rptr =3D RREG32_SOC15(GC, 0, regCP_GFX_HQD_CSMD_RPTR);
> +	hqd->wptr =3D RREG32_SOC15(GC, 0, regCP_GFX_HQD_WPTR) |
> +		    (u64)RREG32_SOC15(GC, 0, regCP_GFX_HQD_WPTR_HI) << 32;

[Severity: Medium]
Can reading regCP_GFX_HQD_WPTR and regCP_GFX_HQD_WPTR_HI in two separate
32-bit MMIO reads tear hqd->wptr?

During a GFX engine soft reset, HQDs are saved before CP is halted while
userspace owning a switched-out active queue can still ring its 64-bit
doorbell:

CPU0 (soft reset)                   CPU1 (userspace)
gfx_v11_0_save_hqd()
  lo =3D RREG32(regCP_GFX_HQD_WPTR)
                                    write 64-bit doorbell
                                      WPTR: 0x0_fffffff8 -> 0x1_00000008
  hi =3D RREG32(regCP_GFX_HQD_WPTR_HI)  <-- torn: 0x1_fffffff8

gfx_v11_0_restore_hqd() then writes the torn pointer into the MQD, so CP
fetches stale ring entries or re-hangs the queue when MES remaps it.  A
hi-lo-hi read loop, as in gfx_v11_0_get_gpu_clock_counter(), avoids carry
tearing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217063402.2388=
301-1-Jesse.Zhang@amd.com?part=3D6
