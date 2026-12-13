Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B43DB606A327
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 13:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QC+eUk6C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57C9210E494;
	Sun, 13 Dec 2026 13:39:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB94610E494
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 13:39:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9B171413F0;
 Sun, 13 Dec 2026 13:39:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B6051F01562;
 Sun, 13 Dec 2026 13:39:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797169166;
 bh=ts6A08m6xJpyL2rseAOLeFgjdJzCUjOXnUBLBHVttGM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=QC+eUk6CfWR9p9u+x8shQCh2/0/nuJYFZo25/j+i8bp4PDnY5t0ZaOCopEK06as5z
 fR6uZS9HwPHUC9JM3eXN6OlTTCwNJ9/on4oCAf4wxn5HkXZ71+1v5bpa2FyEcUL7JX
 S3AtLXOrNtPUNlJ+wGgAnhriFU1sGpOMJJhGR8bT8vc8wE6FwbTGIiocJInO2Icgl4
 KemQZSWqSt7sBLFiUifXKrU8zM/VL2f2DOyj9WOSBlWNKrGvZmUAyH4nYf1YOwabWA
 nekQsgZceB4hQdczVW19vT1pl8LgVqlHvJRn8jA9/G0EMv8tLGiwWLzuPqB0+YuJ7J
 tK1nu4ETrP1CQ==
Message-ID: <sashiko-outbox-266826@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/9] drm/amdgpu: add NVE common layer and firmware
 loading
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261211183129.3936196-5-ruijing.dong@amd.com>
References: <20261211183129.3936196-1-ruijing.dong@amd.com>
 <20261211183129.3936196-5-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 13:39:26 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/amdgpu: missing NVE firmware header and payload bounds
  checks
- [Medium] drm/amdgpu: missing NVE ucode mappings in
  psp_v15_0_3_get_fw_type()
- [Medium] drm/amdgpu: order-6 kzalloc in amdgpu_xcp_mgr_init() from
  AMDGPU_HW_IP_NUM
- [Medium] drm/amdgpu: amdgpu_debugfs_nve_fwlog_read() misses
  reset_domain->sem
- [Low] drm/amdgpu: raw host-endian reads of VRAM fwlog metadata
--

commit c22db156966270732d972bb348c8e2b66aca6e95
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE common layer and firmware loading

This commit adds the device-wide NVE state, common helper layer,
single-bundle firmware loading, interrupt handling, debugfs firmware log
readers, and UAPI hardware IP definitions for NVE.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_nve.c
> new file mode 100644
> index 0000000000000..6e5f897525ab0
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c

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
Can this read past the end of adev->nve.fw->data when loading a truncated or
malformed NVE firmware image?

amdgpu_ucode_validate() only checks fw->size =3D=3D le32_to_cpu(hdr->size_b=
ytes)
and enforces no minimum header size, so casting adev->nve.fw->data to struct
nve_firmware_header_v1_0 without checking adev->nve.fw->size >=3D
sizeof(*nve_hdr) can read out of bounds on a short file.

Similarly, amdgpu_nve_setup_ucode() registers hdr->ucode_size_bytes without
verifying that ucode_array_offset_bytes + ucode_size_bytes does not overflow
and fits within adev->nve.fw->size, allowing amdgpu_ucode_init_single_fw() =
to
memcpy() past the firmware buffer into the GPU firmware BO.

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
with little-endian IOMEM accessors instead of raw host-endian READ_ONCE()?

inst->context.vcpu_bo is allocated in AMDGPU_GEM_DOMAIN_VRAM |
AMDGPU_GEM_DOMAIN_GTT and msg_buf in the same BO is copied with
memcpy_fromio(), while struct amdgpu_nve_fw_log types these firmware-shared
fields as uint32_t rather than __le32.  On big-endian hosts, raw READ_ONCE()
either fails validation with -EIO or clamps byte-swapped counts to entry_si=
ze
and returns stale trailing slot bytes; on strict-IOMEM architectures, raw C=
PU
dereferences of PCIe BAR memory also violate IOMEM accessor requirements.

[ ... ]

> +	PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND(inst->adev->dev, pm);
> +	r =3D PM_RUNTIME_ACQUIRE_ERR(&pm);
> +	if (r)
> +		return r;
> +
> +	guard(mutex)(&sub->read_lock);
> +
> +	if (!drm_dev_enter(adev_to_drm(inst->adev), &idx))
> +		return -ENODEV;
> +	total =3D amdgpu_nve_fwlog_fetch(inst, fwlog_file->type, sub->bounce,
> +				       min_t(size_t, size, AMDGPU_NVE_FW_LOG_SIZE));
> +	drm_dev_exit(idx);

[Severity: Medium]
Can amdgpu_debugfs_nve_fwlog_read() read BAR0 VRAM concurrently with a full
GPU ASIC reset?

drm_dev_enter() only guards against PCI removal, and inst->fw_log.lock is n=
ot
held during the ASIC reset window while sub->hdr remains non-NULL:

CPU0                                CPU1
amdgpu_debugfs_nve_fwlog_read()     amdgpu_device_gpu_recover()
  drm_dev_enter()                     down_write(&reset_domain->sem)
  amdgpu_nve_fwlog_fetch()            unmap_mapping_range()
    mutex_lock(&fw_log.lock)          ... (ASIC reset in progress)
    amdgpu_device_invalidate_hdp()
    READ_ONCE(ctl->depth)  <-- BAR0 VRAM read during ASIC reset

Issuing direct PCIe BAR0 VRAM reads during reset can cause uncompleted PCIe
transactions, AER errors, NMI panics, or system hangs, and on ASICs with
.invalidate_hdp implemented, amdgpu_device_invalidate_hdp() would also trip
lockdep_assert_held(&adev->reset_domain->sem) in
amdgpu_device_skip_hw_access().

Acquiring down_read_killable(&inst->adev->reset_domain->sem) (or
down_read_trylock()) around amdgpu_nve_fwlog_fetch() outside copy_to_user()
would serialize these accesses against GPU reset.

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
Does psp_v15_0_3_get_fw_type() also need cases for AMDGPU_UCODE_ID_NVE and
AMDGPU_UCODE_ID_NVE_POST_LOAD?

psp_get_fw_type() dispatches exclusively to psp->funcs->get_fw_type() when
non-NULL without falling back to amdgpu_psp_get_fw_type().  psp_v15_0_3_fun=
cs
installs psp_v15_0_3_get_fw_type(), whose switch ends at AMDGPU_UCODE_ID_MP5
and returns -EINVAL for both NVE ucode IDs, breaking PSP hw_init and NVE
initialization on any ASIC pairing MP0 15.0.3 with NVE.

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
> =20
>  #define AMDGPU_HW_IP_INSTANCE_MAX_COUNT 1

[Severity: Medium]
Does raising AMDGPU_HW_IP_NUM from 10 to 17 push amdgpu_xcp_mgr_init() into
an order-6 kzalloc?

struct amdgpu_xcp_mgr embeds struct amdgpu_xcp xcp[MAX_XCP], and each
amdgpu_xcp embeds struct amdgpu_sched
gpu_sched[AMDGPU_HW_IP_NUM][AMDGPU_RING_PRIO_MAX].  Adding seven IP types
grows struct amdgpu_xcp_mgr by 87,360 bytes, pushing it past 128 KiB to
roughly 215 KiB (order-6, 256 KiB).

amdgpu_xcp_mgr_init() allocates it with physically contiguous
kzalloc_obj(*xcp_mgr) (paired with kfree() in amdgpu_device_fini_sw()), whi=
ch
can cause compaction stalls or -ENOMEM probe failures on fragmented systems.
Switching it to kvzalloc_obj() and kvfree() would avoid the high-order
contiguous allocation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211183129.3936=
196-1-ruijing.dong@amd.com?part=3D4
