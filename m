Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50EAF606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 19:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1d+Q9WN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E5B1910ED9C;
	Tue, 15 Dec 2026 19:12:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C9B310ED9C
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 19:12:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 831C561342;
 Tue, 15 Dec 2026 19:12:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 266EC1F01564;
 Tue, 15 Dec 2026 19:12:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797361931;
 bh=kF4IohEUbAJUYLmxwpJrBSA8o6lWkOzsaABVJKYFtq4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=n1d+Q9WNCeT7shQqyRU5riRdt5vYK35lqBXOZh6p513zIDCXCjQlGlHSI3wgXwJFl
 X2zVcKfnwBqsplQMS2cWf12L+SuXnuw6AbzUvGAEPxL+9CwYX10Pea8F5cW0OhOlQG
 V2p2JnV9AgW/Q/s31Dd89mc5/i54LqjrZoSDGUwQy7NpD8gz7EsquUkduhCwjnzeGi
 h4qjf3ZdYzhUU4jChpy6VbKph+nyskUAWxzUKgHRr/zjQ8E47ZpRXa5EohBS4R2Jw6
 ytWHAD3d/e3zcO7FAQByO0JSdesBz0GwenvI2oZlPALFuLunfFlK05S+ItxMPcG1hg
 oPnFmeutuafjg==
Message-ID: <sashiko-outbox-271316@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 4/9] drm/amdgpu: add NVE common layer and firmware
 loading
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215184936.2742365-5-ruijing.dong@amd.com>
References: <20261215184936.2742365-1-ruijing.dong@amd.com>
 <20261215184936.2742365-5-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:12:10 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] drm/amdgpu: missing NVE firmware header and payload bounds
  checks
- [Medium] drm/amdgpu: missing NVE ucode mappings in
  psp_v15_0_3_get_fw_type()
- [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM bump makes xcp_mgr kzalloc
  order-6
- [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM doubles amdgpu_ctx slab and fini
  RMWs
- [Low] drm/amdgpu: missing __iomem cast for memset_io() on NVE
  context.cpu_addr
- [Low] drm/amdgpu: amdgpu_debugfs_nve_fwlog_read() drops log entries on
  -EFAULT
- [Low] drm/amdgpu: doorbell_lock and reset_mutex never destroyed in
  amdgpu_nve
- [Low] drm/amdgpu: raw host-endian VRAM accesses in NVE fwlog and
  update_addr
--

commit baf4bec7e15ccd498d1bf3000fc41109823af9de
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE common layer and firmware loading

This commit adds the device-wide NVE state, common helper layer,
single-bundle firmware loading, queue and hardware IP definitions,
interrupt handling, and firmware log debugfs support for amdgpu.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_nve.c
> new file mode 100644
> index 0000000000000..992690ea09fcb
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c

[ ... ]

> +int amdgpu_nve_early_init(struct amdgpu_device *adev, int i)
> +{

[ ... ]

> +	adev->nve.inst[i].adev =3D adev;
> +	adev->nve.inst[i].inst =3D i;
> +	mutex_init(&adev->nve.inst[i].doorbell_lock);
> +	mutex_init(&adev->nve.inst[i].reset_mutex);

[Severity: Low]
Should doorbell_lock and reset_mutex be destroyed on error exits and
teardown?

amdgpu_nve_early_init() initializes both mutexes but does not call
mutex_destroy() when firmware loading or header validation fails, and
amdgpu_nve_sw_fini() only destroys the fw_log mutexes.  This leaves them
undestroyed under CONFIG_DEBUG_MUTEXES.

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
Can a truncated or malformed NVE firmware binary cause out-of-bounds reads
past adev->nve.fw->data?

amdgpu_ucode_validate() only checks that fw->size equals hdr->size_bytes,
without enforcing a minimum size.  Here, amdgpu_nve_early_init() reads
struct nve_firmware_header_v1_0 fields without verifying
adev->nve.fw->size >=3D sizeof(*nve_hdr).

Similarly, amdgpu_nve_setup_ucode() registers hdr->ucode_size_bytes
without checking that ucode_array_offset_bytes + ucode_size_bytes does not
overflow and fits within adev->nve.fw->size before
amdgpu_ucode_init_single_fw() passes them to memcpy().

[ ... ]

> +int amdgpu_nve_resume(struct amdgpu_device *adev, int i)
> +{
> +	struct amdgpu_nve_inst *inst =3D &adev->nve.inst[i];
> +	int idx;
> +
> +	if (!drm_dev_enter(adev_to_drm(adev), &idx)) {
> +		dev_warn(adev->dev, "NVE: device not accessible during resume\n");
> +		return -ENODEV;
> +	}
> +
> +	if (inst->context.vcpu_bo)
> +		memset_io(inst->context.cpu_addr, 0,
> +			  amdgpu_bo_size(inst->context.vcpu_bo));

[Severity: Low]
Will passing inst->context.cpu_addr directly to memset_io() trigger a
sparse address-space warning?

struct amdgpu_nve_mem declares cpu_addr as plain void *, while memset_io()
expects volatile void __iomem *.  Both this call and the one in
amdgpu_nve_sw_init() omit the (void __force __iomem *) cast used later in
amdgpu_nve_fwlog_fetch().

[ ... ]

> +static ssize_t amdgpu_nve_fwlog_fetch(struct amdgpu_nve_inst *inst,
> +				      enum nve_subsystem_type type,
> +				      char *dst, size_t len)
> +{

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
> +		total +=3D n;
> +		read_idx =3D (read_idx + 1) & (depth - 1);
> +	}

[Severity: Low]
Are these plain READ_ONCE() loads from the VRAM-backed context BO safe on
big-endian or strict-IOMEM hosts?

struct amdgpu_nve_fw_log uses host-endian uint32_t fields, and ctl->depth,
ctl->entry_size, ctl->wptr, and counts[read_idx] are read directly rather
than via little-endian I/O accessors such as ioread32() and ioread16().

On big-endian hosts, byte-swapped values will either fail validation with
-EIO or clamp counts to entry_size and copy trailing slot bytes.

amdgpu_nve_update_addr() also performs a redundant raw 64-bit WRITE_ONCE()
to fence_cpu_addr in the same BO right after memset_io() zeroed it.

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
Does this drop unread firmware log entries when copy_to_user() fails?

amdgpu_nve_fwlog_fetch() advances sub->rptr before returning, so returning
-EFAULT here permanently discards those entries instead of leaving them
readable on retry.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_psp.c
> index 2e97a69bb00e5..91d80f38ec1fd 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
> @@ -3869,6 +3869,12 @@ int amdgpu_psp_get_fw_type(struct amdgpu_firmware_=
info *ucode,
>  	case AMDGPU_UCODE_ID_MP5:
>  		*type =3D GFX_FW_TYPE_MP5;
>  		break;
> +	case AMDGPU_UCODE_ID_NVE:
> +		*type =3D GFX_FW_TYPE_NVE_UCODE;
> +		break;
> +	case AMDGPU_UCODE_ID_NVE_POST_LOAD:
> +		*type =3D GFX_FW_TYPE_NVE_POST_LOAD;
> +		break;
>  	case AMDGPU_UCODE_ID_MAXIMUM:
>  	default:
>  		return -EINVAL;

[Severity: Medium]
Should AMDGPU_UCODE_ID_NVE and AMDGPU_UCODE_ID_NVE_POST_LOAD also be
handled in psp_v15_0_3_get_fw_type()?

psp_get_fw_type() calls psp->funcs->get_fw_type() exclusively without
falling back to amdgpu_psp_get_fw_type().  Since psp_v15_0_3_get_fw_type()
returns -EINVAL for both NVE ucode IDs, PSP firmware loading will fail on
MP0 15.0.3 hardware with NVE 0.5.0.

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
Does raising AMDGPU_HW_IP_NUM from 10 to 17 push struct amdgpu_xcp_mgr
into an order-6 contiguous allocation?

struct amdgpu_xcp_mgr embeds xcp[MAX_XCP], each containing
gpu_sched[AMDGPU_HW_IP_NUM][AMDGPU_RING_PRIO_MAX] by value.  The 7 added
IP types grow it by 87,360 bytes to ~215 KiB, pushing kzalloc_obj(*xcp_mgr)
in amdgpu_xcp_mgr_init() from order-5 (128 KiB) to order-6 (256 KiB).

Under memory fragmentation this increases reclaim stalls and -ENOMEM probe
risk on XCP-capable GPUs.  Converting amdgpu_xcp_mgr_init() and
amdgpu_device_fini_sw() to kvzalloc_obj() and kvfree() would avoid the
physically contiguous allocation.

[Severity: Medium]
Does the AMDGPU_HW_IP_NUM bump also double per-context slab usage and add
unnecessary atomic RMWs in amdgpu_ctx_fini()?

struct amdgpu_ctx embeds entities[AMDGPU_HW_IP_NUM][AMDGPU_MAX_ENTITY_NUM],
growing from 384 bytes (kmalloc-512) to 608 bytes (kmalloc-1k) in
amdgpu_ctx_alloc() across all AMD GPUs.

amdgpu_ctx_fini() also now executes 68 unconditional locked atomic64_add()
calls on mgr->time_spend[] per teardown (up from 40) even when the entity
slot is NULL and spend is zero.  Skipping atomic64_add() when the entity
is NULL or spend is zero would avoid the extra RMWs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215184936.2742=
365-1-ruijing.dong@amd.com?part=3D4
