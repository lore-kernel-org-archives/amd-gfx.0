Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F3D9606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 20:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OP6f/aPU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 265B310EB3D;
	Sun, 13 Dec 2026 20:46:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7177D10F276
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 20:46:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 86E9A60245;
 Sun, 13 Dec 2026 20:46:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A5051F00936;
 Sun, 13 Dec 2026 20:46:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797194802;
 bh=icL3H0iZkcbkZKrttuafaWpFA6nGn/ffVFso5dCro6U=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=OP6f/aPUPf2ZY2J//+NiUVUTod3GPXrlKXBFxXPQXVeZc81CT23YAu2wDPvNOBcGd
 +474MjpQoMWzUwGkQt6taRXyUhaVLv/byix544lPFoXWHKBnDgsZNAujSXssjWrjYW
 syiflDaYLTeLkUQuAsy3POE23Bl5Wth/CECSFLfWBGavJWZs9i3UPtrd9zlVigwYoH
 aBm5KEQKmW/IDYA1sAZAXOEGRQKF5h/OMBJ0xDnl3umBPhskI0DmI0sQ7Z3BxhZPGN
 EeNtRLkygxQwvje4Heb9OD87xxpoF4jXTRU5++Y/vJjRWrmeS0w8hdXg9eCd8ev7SS
 xCP8jOGuHQL9Q==
Message-ID: <sashiko-outbox-267242@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/9] drm/amdgpu: add NVE common layer and firmware
 loading
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261213202243.2872267-5-ruijing.dong@amd.com>
References: <20261213202243.2872267-1-ruijing.dong@amd.com>
 <20261213202243.2872267-5-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 20:46:41 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/amdgpu: missing NVE firmware header and payload bounds
  checks
- [Medium] drm/amdgpu: missing NVE ucode mappings in
  psp_v15_0_3_get_fw_type()
- [Medium] drm/amdgpu: order-6 kzalloc in amdgpu_xcp_mgr_init() from
  AMDGPU_HW_IP_NUM
- [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM doubles amdgpu_ctx slab and fini
  atomic RMWs
- [Low] drm/amdgpu: raw host-endian reads of VRAM fwlog metadata in
  amdgpu_nve_fwlog_fetch()
- [Low] drm/amdgpu: missing amdgpu_dpm.h include in amdgpu_nve.h
--

commit a48f69a3768e23213e100cd6e153b694af47b514
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE common layer and firmware loading

This commit adds the device-wide NVE state, common helper layer, single-bun=
dle
firmware loading path, firmware log debugfs interface, and UAPI, ring, and
ucode definitions for NVE hardware IP blocks.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_nve.c
> new file mode 100644
> index 0000000000000..50ab281409d45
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
Can a truncated or malformed NVE firmware binary cause out-of-bounds reads
past adev->nve.fw->data here and during firmware loading?

amdgpu_ucode_validate() only checks that fw->size equals
le32_to_cpu(hdr->size_bytes), without enforcing a minimum size covering
struct common_firmware_header or struct nve_firmware_header_v1_0.  A short
binary whose size_bytes matches its file length passes validation and causes
out-of-bounds reads when casting adev->nve.fw->data to nve_hdr.

Similarly, amdgpu_nve_setup_ucode() copies hdr->ucode_size_bytes into
ucode->ucode_size without checking that ucode_array_offset_bytes +
ucode_size_bytes fits within adev->nve.fw->size, which is then passed
directly to memcpy() in amdgpu_ucode_init_single_fw().  Validating the
header size and payload bounds in amdgpu_nve_early_init() would prevent both
out-of-bounds reads.

[ ... ]

> +	/* Page is shared with FW; snapshot and validate before use. */
> +	depth      =3D READ_ONCE(ctl->depth);
> +	entry_size =3D READ_ONCE(ctl->entry_size);

[ ... ]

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
with little-endian I/O accessors rather than plain host-endian READ_ONCE()?

inst->context.vcpu_bo is allocated in VRAM/GTT and msg_buf in the same BO is
read with memcpy_fromio(), while struct amdgpu_nve_fw_log uses host-endian
uint32_t fields.  On big-endian hosts, byte-swapped metadata either fails
validation with -EIO or clamps counts[read_idx] to entry_size and exposes
trailing VRAM bytes, and direct READ_ONCE() on PCIe BAR memory violates
iomem accessor rules.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.h b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_nve.h
> new file mode 100644
> index 0000000000000..4471159c5923b
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.h

[ ... ]

> +static inline uint32_t nve_queue_to_slices(enum nve_queue_type qtype)
> +{
> +	if (qtype >=3D NVE_QUEUE_TYPE__MAX)
> +		return AMD_NVE_SLICE_ALL;
> +
> +	return amdgpu_nve_queue_info[qtype].slices;
> +}

[Severity: Low]
Does amdgpu_nve.h need to include amdgpu_dpm.h for AMD_NVE_SLICE_ALL?

AMD_NVE_SLICE_ALL is defined in drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h,
which is not included directly or transitively by amdgpu_nve.h, so standalo=
ne
inclusion or header compile testing of amdgpu_nve.h fails to compile.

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
Should AMDGPU_UCODE_ID_NVE and AMDGPU_UCODE_ID_NVE_POST_LOAD also be mapped
in psp_v15_0_3_get_fw_type()?

psp_get_fw_type() invokes psp->funcs->get_fw_type() exclusively when
non-NULL without falling back to amdgpu_psp_get_fw_type().  For MP0
IP_VERSION(15, 0, 3), psp_v15_0_3_funcs overrides .get_fw_type with
psp_v15_0_3_get_fw_type(), whose switch stops at AMDGPU_UCODE_ID_MP5 and
returns -EINVAL for both NVE ucode IDs, breaking PSP firmware loading and
NVE initialization on ASICs pairing MP0 15.0.3 with NVE.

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
Does raising AMDGPU_HW_IP_NUM from 10 to 17 push the physically contiguous
kzalloc_obj(*xcp_mgr) in amdgpu_xcp_mgr_init() to an order-6 allocation?

struct amdgpu_xcp embeds gpu_sched[AMDGPU_HW_IP_NUM][AMDGPU_RING_PRIO_MAX]
by value inside xcp[MAX_XCP] (8 partitions), so this grows
struct amdgpu_xcp_mgr by 87,360 bytes from ~127 KiB (order-5) to ~215 KiB
(order-6, 256 KiB).  On fragmented multi-GPU systems, an order-6 contiguous
allocation increases compaction/reclaim stalls and risks -ENOMEM probe
failures on XCP-capable GPUs; struct amdgpu_device also grows by ~18 KiB.
Converting xcp_mgr to kvzalloc_obj()/kvfree() would avoid the contiguous
allocation cliff.

[Severity: Medium]
Does raising AMDGPU_HW_IP_NUM to 17 double the slab footprint of
struct amdgpu_ctx and add 28 atomic64_add() RMWs to every amdgpu_ctx_fini()
on all AMD GPUs?

Expanding entities[AMDGPU_HW_IP_NUM][AMDGPU_MAX_ENTITY_NUM] grows
struct amdgpu_ctx from 384 bytes (kmalloc-512) to 608 bytes (kmalloc-1024),
and amdgpu_ctx_fini() loops over all AMDGPU_HW_IP_NUM * AMDGPU_MAX_ENTITY_N=
UM
slots calling atomic64_add() on mgr->time_spend[i] unconditionally even when
the entity slot is NULL (68 vs 40 locked RMWs per context teardown).
Skipping the atomic64_add() when spend is zero (or the entity is NULL) would
avoid the extra teardown atomics.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213202243.2872=
267-1-ruijing.dong@amd.com?part=3D4
