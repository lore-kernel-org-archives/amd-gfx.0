Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A57606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 00:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EtfhJxwB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3077210E295;
	Wed, 16 Dec 2026 00:45:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C7E0F10E295
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 00:44:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 12BDF609F8;
 Wed, 16 Dec 2026 00:44:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC73C1F01562;
 Wed, 16 Dec 2026 00:44:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797381897;
 bh=XZvoDcaQh2GaJJ/lHEet9UZezV0ciAr0Sjfu3swzxpQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=EtfhJxwBTgpqtzJNZhBxJjWRQue4UYTrPGKL56qjotwLO1Ftmn2j9ffMfZauL3egn
 XLRnhth1+OWnsGb7kj6xaVQfjzu6stvgQ8vvJ0o7GTP+E6Q37Jlm3tqycp2wo/sxr/
 OlmbMO4YPMBCmMS0zds+kvs89E6tV1ELMoXLkUsEdmTUHtWpEWtjqpTtJ6nln8frSf
 VhFeOVqKgSyGIhNhoth81O5TGoK6NJMJ2vIlX6/7MJVyPMAY5HSsWti9DpHh/STpeu
 NSqQezIwWFT32aNqE3HKOKvx4TTdmJP23jYHtd8GOm1x8OGLufFYp/cZc08YVtAuej
 ThIeKbrf673+g==
Message-ID: <sashiko-outbox-271729@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 4/9] drm/amdgpu: add NVE common layer and firmware
 loading
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216002138.3243686-5-ruijing.dong@amd.com>
References: <20261216002138.3243686-1-ruijing.dong@amd.com>
 <20261216002138.3243686-5-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 00:44:57 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/amdgpu: missing NVE firmware header and payload bounds
  checks
- [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM bump makes xcp_mgr kzalloc
  order-6
- [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM doubles amdgpu_ctx slab and fini
  atomic RMWs
- [Low] drm/amdgpu: raw host-endian VRAM accesses in NVE fwlog and
  update_addr
- [Low] drm/amdgpu: amdgpu_debugfs_nve_fwlog_read() drops log entries on
  -EFAULT
--

commit 69af80c74398f38644d187287fa0cc22f5b22977
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE common layer and firmware loading

This commit adds the device-wide NVE state, common helper layer, single-bun=
dle
firmware loading, powergating, interrupt handling, debugfs firmware log
support, and the NVE hardware IP and ring types.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_nve.c
> new file mode 100644
> index 0000000000000..6048f4006f525
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c
> @@ -0,0 +1,972 @@

[ ... ]

> +	fw_hdr =3D (const struct common_firmware_header *) adev->nve.fw->data;
> +	version_major =3D le16_to_cpu(fw_hdr->header_version_major);
> +
> +	switch (version_major) {
> +	case 1:
> +		nve_hdr =3D (const struct nve_firmware_header_v1_0 *) adev->nve.fw->da=
ta;
> +
> +		NVE_LOAD_SS_INFO(&adev->nve, nve_hdr, sss, NVE_SUB_SYSTEM__SSS);
> +		NVE_LOAD_SS_INFO(&adev->nve, nve_hdr, dss, NVE_SUB_SYSTEM__DSS);
> +		NVE_LOAD_SS_INFO(&adev->nve, nve_hdr, ess, NVE_SUB_SYSTEM__ESS);
> +		NVE_LOAD_SS_INFO(&adev->nve, nve_hdr, vpp, NVE_SUB_SYSTEM__VPP);

[Severity: Medium]
Can this read past the end of adev->nve.fw->data on a truncated firmware
image?

amdgpu_ucode_validate() only checks fw->size =3D=3D le32_to_cpu(hdr->size_b=
ytes)
and does not enforce a minimum length for struct common_firmware_header or
the 84-byte struct nve_firmware_header_v1_0.  A short binary whose leading
size_bytes matches its file size passes validation and triggers out-of-boun=
ds
reads here.

Similarly, amdgpu_nve_setup_ucode() registers hdr->ucode_size_bytes without
verifying that ucode_array_offset_bytes + ucode_size_bytes does not overflow
and fits within adev->nve.fw->size, so amdgpu_ucode_init_single_fw() later
passes those unchecked values directly to memcpy().

[ ... ]

> +	/* Page is shared with FW; snapshot and validate before use. */
> +	depth      =3D READ_ONCE(ctl->depth);
> +	entry_size =3D READ_ONCE(ctl->entry_size);

[ ... ]

> +	counts  =3D (uint16_t *)((char *)ctl + count_off);
> +	msg_buf =3D (void __force __iomem *)((char *)ctl + data_off);
> +
> +	write_idx =3D READ_ONCE(ctl->wptr);
> +	/* Pair with FW writes to slot data + counts before it advances wptr. */
> +	dma_rmb();

[ ... ]

> +	while (read_idx !=3D write_idx) {
> +		unsigned int n =3D READ_ONCE(counts[read_idx]);

[Severity: Low]
Should these firmware-shared fields in the VRAM-backed context BO use
little-endian I/O accessors instead of raw host-endian READ_ONCE()?

msg_buf in the same BO is read via memcpy_fromio(), whereas ctl->depth,
ctl->entry_size, ctl->wptr, and counts[read_idx] use plain READ_ONCE() (and
struct amdgpu_nve_fw_log declares host-endian uint32_t fields instead of
__le32).  On big-endian hosts, byte-swapped firmware metadata either fails
validation with -EIO or causes small counts[read_idx] values to clamp to
entry_size and copy trailing VRAM bytes to userspace.

In addition, amdgpu_nve_update_addr() performs a redundant raw 64-bit
WRITE_ONCE() to cmd_ring_ctrl->fence_cpu_addr outside
drm_dev_enter()/drm_dev_exit(), right after memset_io() already zeroed the
context BO in amdgpu_nve_sw_init().

[ ... ]

> +	total =3D amdgpu_nve_fwlog_fetch(inst, fwlog_file->type, sub->bounce,
> +				       min_t(size_t, size, AMDGPU_NVE_FW_LOG_SIZE));
> +	up_read(&inst->adev->reset_domain->sem);
> +	drm_dev_exit(idx);
> +	if (total <=3D 0)
> +		return total;
> +
> +	if (copy_to_user(buf, sub->bounce, total))
> +		return -EFAULT;

[Severity: Low]
Does this permanently discard the fetched log entries if copy_to_user()
fails?  amdgpu_nve_fwlog_fetch() already advances sub->rptr before returnin=
g,
so a faulting userspace buffer loses those entries instead of leaving them
readable on retry.

[ ... ]

> diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
> index 894fca0a79cc9..002d85db0258a 100644
> --- a/include/uapi/drm/amdgpu_drm.h
> +++ b/include/uapi/drm/amdgpu_drm.h
> @@ -959,7 +959,15 @@ struct drm_amdgpu_gem_va {
>  #define AMDGPU_HW_IP_VCN_ENC      7
>  #define AMDGPU_HW_IP_VCN_JPEG     8
>  #define AMDGPU_HW_IP_VPE          9
> -#define AMDGPU_HW_IP_NUM          10
> +#define AMDGPU_HW_IP_NVE          10
> +#define AMDGPU_HW_IP_NVE_DEC      AMDGPU_HW_IP_NVE
> +#define AMDGPU_HW_IP_NVE_JPEG     11
> +#define AMDGPU_HW_IP_NVE_ENC      12
> +#define AMDGPU_HW_IP_NVE_VPP      13
> +#define AMDGPU_HW_IP_NVE_AES_0    14
> +#define AMDGPU_HW_IP_NVE_AES_1    15
> +#define AMDGPU_HW_IP_NVE_VPP_ML   16
> +#define AMDGPU_HW_IP_NUM          17

[Severity: Medium]
Does raising AMDGPU_HW_IP_NUM from 10 to 17 push the contiguous xcp_mgr
allocation in amdgpu_xcp_mgr_init() into order-6?

struct amdgpu_xcp embeds gpu_sched[AMDGPU_HW_IP_NUM][AMDGPU_RING_PRIO_MAX] =
by
value, and struct amdgpu_xcp_mgr embeds MAX_XCP (8) of them.  Adding 7 HW IP
types adds 87,360 bytes, growing struct amdgpu_xcp_mgr from ~127 KiB (order=
-5)
to ~215 KiB (order-6, 256 KiB).  Under memory fragmentation during probe or
hotplug on XCP-capable GPUs, kzalloc_obj(*xcp_mgr) is more likely to stall =
or
fail with -ENOMEM.  Since xcp_mgr is host-only metadata, switching
amdgpu_xcp_mgr_init() and amdgpu_device_fini_sw() to kvzalloc_obj()/kvfree()
avoids the order-6 contiguous allocation.

[Severity: Medium]
Does raising AMDGPU_HW_IP_NUM to 17 also double the slab footprint of struct
amdgpu_ctx and add 28 unnecessary atomic RMWs per context teardown?

On 64-bit kernels, expanding entities[AMDGPU_HW_IP_NUM][AMDGPU_MAX_ENTITY_N=
UM]
grows struct amdgpu_ctx from 384 bytes (kmalloc-512) to 608 bytes (kmalloc-=
1k)
in amdgpu_ctx_alloc() for every DRM context on all AMD GPUs.  In addition,
amdgpu_ctx_fini() executes 68 unconditional atomic64_add() calls on
mgr->time_spend[] (up from 40) even when ctx->entities[i][j] is NULL and
spend is 0; skipping NULL entities or zero spend would avoid those extra
locked RMWs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216002138.3243=
686-1-ruijing.dong@amd.com?part=3D4
