Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F76606A321
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 19:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpCTURXZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2135F112BCE;
	Wed, 16 Dec 2026 19:11:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 43970112BCC
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 19:11:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DD4304435E;
 Wed, 16 Dec 2026 19:11:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A80051F00936;
 Wed, 16 Dec 2026 19:11:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797448293;
 bh=svfZm6Q0gd4tldOfwdO4MGvzzyiTWwe9nWB2aOn7MAI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=FpCTURXZzbXWJiVNvaEwVoteQfNLXtRUcqdSdVmsLOiLs/vSzu7YJqMplpyuyv3tT
 8QkdmrdXzYAu/uz7YLs7MK+PNfomI4k3YQzBne1BcHgL3EWIKHyp7Jz+F0cFv1i7QB
 bKoYzsJKBgnlPcpH3cE4z2w7Zproe6XC7EjTUln7Sy9PAl6Rb4QHpph9jJl+MPqLDf
 oz+nmxFlESbPhV/9JAfCTK4Do83wAKJFSDpaXkriisNRL0drved7xKUbN2Y7KuYkmo
 3QfNni/2n1wujVRtO7alBiX95kmIEIKNbkqt1LR6wQR0T2t9icUoMByz7YxdnpIQCK
 YxACynwNXO/IQ==
Message-ID: <sashiko-outbox-273721@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 4/9] drm/amdgpu: add NVE common layer and firmware
 loading
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216184643.262366-5-ruijing.dong@amd.com>
References: <20261216184643.262366-1-ruijing.dong@amd.com>
 <20261216184643.262366-5-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 19:11:33 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/amdgpu: missing NVE firmware header and payload bounds
  checks
- [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM bump makes xcp_mgr kzalloc
  order-6
- [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM doubles amdgpu_ctx slab and fini
  atomic RMWs
- [Low] drm/amdgpu: amdgpu_debugfs_nve_fwlog_read() drops log entries on
  -EFAULT
- [Low] drm/amdgpu: raw host-endian VRAM reads in
  amdgpu_nve_fwlog_fetch()
- [Low] drm/amdgpu: redundant raw non-iomem VRAM write in
  amdgpu_nve_update_addr()
--

commit cfabfbc3d3d503e8ccc2dfdf993785924d1e71db
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE common layer and firmware loading

This commit adds the common NVE infrastructure to amdgpu, including
device state, single-bundle firmware loading, ring and HW IP types,
interrupt handling, power-gating helpers, and firmware log debugfs
support.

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
Can a truncated or malformed NVE firmware image cause out-of-bounds reads
past adev->nve.fw->data here and during firmware loading?

amdgpu_ucode_validate() only checks fw->size =3D=3D le32_to_cpu(hdr->size_b=
ytes)
without enforcing a minimum header size, so a short image whose size_bytes
matches its file size reaches the cast to struct nve_firmware_header_v1_0
and reads past the end of fw->data.

Similarly, amdgpu_nve_setup_ucode() stores le32_to_cpu(hdr->ucode_size_byte=
s)
without verifying that ucode_array_offset_bytes + ucode_size_bytes does not
overflow and fits within adev->nve.fw->size, and amdgpu_ucode_init_single_f=
w()
later passes those unchecked values directly to memcpy(), risking an oops or
copying adjacent kernel memory into the firmware BO.

[ ... ]

> +static void amdgpu_nve_update_addr(struct amdgpu_nve_inst *nve_inst,
> +			    struct amdgpu_nve_cmd_ring *cmd_ring_ctrl,
> +			    struct amdgpu_nve_offsets *offsets)
> +{
> +	u64 base_gpu =3D nve_inst->context.gpu_addr;
> +	void *base_cpu =3D (void *)nve_inst->context.cpu_addr;
> +
> +	/* cmd ring buffer */
> +	cmd_ring_ctrl->buf_gpu_addr =3D base_gpu + offsets->cmd_ring_buf_off;
> +	cmd_ring_ctrl->buf_cpu_addr =3D base_cpu + offsets->cmd_ring_buf_off;
> +
> +	/* cmd fence buffer */
> +	cmd_ring_ctrl->fence_gpu_addr =3D base_gpu + offsets->cmd_fence_buf_off;
> +	cmd_ring_ctrl->fence_cpu_addr =3D base_cpu + offsets->cmd_fence_buf_off;
> +	WRITE_ONCE(*(u64 *)cmd_ring_ctrl->fence_cpu_addr, 0);

[Severity: Low]
Is this direct 64-bit write to cmd_ring_ctrl->fence_cpu_addr safe on
architectures with strict __iomem accessors, or even needed?

context.vcpu_bo is allocated preferring VRAM, and amdgpu_nve_sw_init()
already zeroes the entire BO with memset_io() inside drm_dev_enter() right
before calling amdgpu_nve_update_addr().  Dropping this redundant raw write
avoids bypassing __iomem accessors outside drm_dev_enter().

[ ... ]

> +	/* Page is shared with FW; snapshot and validate before use. */
> +	depth      =3D READ_ONCE(ctl->depth);
> +	entry_size =3D READ_ONCE(ctl->entry_size);
> +	count_off  =3D inst->offsets.subsys_log[type].count_buf_off_from_log_ct=
rl;
> +	data_off   =3D inst->offsets.subsys_log[type].data_buf_off_from_log_ctr=
l;
> +
> +	if (!is_power_of_2(depth) || !is_power_of_2(entry_size))
> +		return -EIO;
> +
> +	if (depth > AMDGPU_NVE_FW_LOG_DEPTH ||
> +	    entry_size > AMDGPU_NVE_FW_LOG_ENTRY_SIZE)
> +		return -EIO;
> +
> +	max_total =3D min_t(size_t, len, (size_t)depth * entry_size);
> +
> +	counts  =3D (uint16_t *)((char *)ctl + count_off);
> +	msg_buf =3D (void __force __iomem *)((char *)ctl + data_off);
> +
> +	write_idx =3D READ_ONCE(ctl->wptr);
> +	/* Pair with FW writes to slot data + counts before it advances wptr. */
> +	dma_rmb();
> +
> +	read_idx =3D sub->rptr;
> +	if (read_idx >=3D depth || write_idx >=3D depth)
> +		return -EIO;
> +	if (read_idx =3D=3D write_idx)
> +		return 0;
> +
> +	while (read_idx !=3D write_idx) {
> +		unsigned int n =3D READ_ONCE(counts[read_idx]);
> +
> +		if (n > entry_size)
> +			n =3D entry_size;
> +		if (total + n > max_total)
> +			break;
> +		memcpy_fromio(dst + total, msg_buf + (size_t)entry_size * read_idx, n);

[Severity: Low]
Should ctl->depth, ctl->entry_size, ctl->wptr, and counts[read_idx] be read
with little-endian __iomem accessors (such as ioread32()/ioread16()) instead
of raw host-endian READ_ONCE()?

The log buffer lives in the VRAM-backed context BO that memcpy_fromio()
treats as __iomem, and struct amdgpu_nve_fw_log declares these fields as
host-endian uint32_t rather than __le32.  On big-endian hosts, reading the
firmware-written metadata without byte-swapping causes validation to fail
with -EIO or clamps byte-swapped counts[read_idx] to entry_size and copies
trailing slot bytes to userspace.

[ ... ]

> +	sub->rptr =3D read_idx;
> +	return total;
> +}
> +
> +static ssize_t amdgpu_debugfs_nve_fwlog_read(struct file *f, char __user=
 *buf,
> +					     size_t size, loff_t *pos)
> +{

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
Does amdgpu_debugfs_nve_fwlog_read() permanently drop log entries if
copy_to_user() fails?

amdgpu_nve_fwlog_fetch() advances sub->rptr before returning, so when
copy_to_user() returns an error and the read fails with -EFAULT, those
entries are no longer available to a subsequent read.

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
Does raising AMDGPU_HW_IP_NUM from 10 to 17 push struct amdgpu_xcp_mgr into
an order-6 contiguous kmalloc?

struct amdgpu_xcp embeds gpu_sched[AMDGPU_HW_IP_NUM][AMDGPU_RING_PRIO_MAX]
and struct amdgpu_xcp_mgr embeds xcp[MAX_XCP] (8 copies), adding 87,360
bytes and growing sizeof(struct amdgpu_xcp_mgr) from ~127 KiB to ~215 KiB.
amdgpu_xcp_mgr_init() allocates it with kzalloc_obj(*xcp_mgr), which now
needs 64 physically contiguous pages and risks compaction stalls or -ENOMEM
probe failures under memory fragmentation.  Converting amdgpu_xcp_mgr_init()
and the kfree() in amdgpu_device_fini_sw() to kvzalloc_obj()/kvfree() avoids
the order-6 contiguous allocation.

[Severity: Medium]
Does raising AMDGPU_HW_IP_NUM to 17 double the per-context slab footprint of
struct amdgpu_ctx and add 28 unnecessary atomic RMWs to every context
teardown?

struct amdgpu_ctx embeds entities[AMDGPU_HW_IP_NUM][AMDGPU_MAX_ENTITY_NUM],
so on 64-bit kernels it grows from 384 bytes (kmalloc-512) to 608 bytes
(kmalloc-1k) across all AMD GPUs, even those without NVE.  In addition,
amdgpu_ctx_fini() loops over all AMDGPU_HW_IP_NUM * AMDGPU_MAX_ENTITY_NUM
slots and unconditionally calls atomic64_add() on mgr->time_spend[i] (now 68
times instead of 40) even when ctx->entities[i][j] is NULL and spend is 0.
Skipping NULL entity slots or zero spend before atomic64_add() avoids the
extra locked RMWs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216184643.2623=
66-1-ruijing.dong@amd.com?part=3D4
