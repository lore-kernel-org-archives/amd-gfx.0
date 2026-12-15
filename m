Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB4E606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 17:05:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rs1JYTMD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2530E1120EF;
	Tue, 15 Dec 2026 17:05:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B53361120F9
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 17:05:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D94ED62125;
 Tue, 15 Dec 2026 17:05:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DBD61F00936;
 Tue, 15 Dec 2026 17:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797354325;
 bh=uThMGn6IFR8umMGaOeOfH1sHiVlwRU4GA6zUzbgzq7E=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Rs1JYTMDNV+FXnXPqNO6WQQF8uibSxA7A7RVeiXXDQoY1dsAAGIyFFNy89bMK2fF0
 urB/dx6c8o3pG52jG6QBxtM//nG/2lPAUJFsrO2DVqmjUd6fLqSmlktL2QmcJItGn1
 oJ+t3zRyDJrNH2jxTi6aU5sCqTX/QHU9u5s9GUtdJC0yDS1PHs1OFlB0Wnzo7lBC+5
 glsqdrr21/mXNX8wKE/su5AvqpIEicLPvuqk3d+N2KbyAS3ji8BCj5kF8TbZnmrj16
 LfGG7UmJmmiLJZ2SFm7OmJLIShNFHn5yf1IOM843x7seFw9FZ73dr84NJGP7XJ1lat
 U9jYAGMIIczkQ==
Message-ID: <sashiko-outbox-271131@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 4/9] drm/amdgpu: add NVE common layer and firmware
 loading
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215163457.2543856-5-ruijing.dong@amd.com>
References: <20261215163457.2543856-1-ruijing.dong@amd.com>
 <20261215163457.2543856-5-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:05:25 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/amdgpu: missing NVE firmware header and payload bounds
  checks
- [Medium] drm/amdgpu: missing NVE ucode mappings in
  psp_v15_0_3_get_fw_type()
- [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM bump makes xcp_mgr kzalloc
  order-6
- [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM bump doubles amdgpu_ctx slab and
  fini RMWs
- [Medium] drm/amdgpu: missing early_fini sync cancel of NVE idle_work
- [Low] drm/amdgpu: raw host-endian VRAM accesses in NVE fwlog and
  update_addr
--

commit 3958946516f6aa3d6bbdce14dbbfd5d099965ac3
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE common layer and firmware loading

This commit introduces the common NVE infrastructure, firmware loading,
power gating, interrupt handling, ring reset entry point, and firmware
log debugfs support, along with the NVE ucode and hardware IP
definitions.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_nve.c
> new file mode 100644
> index 0000000000000..992690ea09fcb
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c
> @@ -0,0 +1,967 @@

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
Can this read past adev->nve.fw->data if the firmware file is truncated
or malformed?

amdgpu_ucode_validate() only checks fw->size =3D=3D le32_to_cpu(hdr->size_b=
ytes)
and does not enforce a minimum size for struct common_firmware_header or
struct nve_firmware_header_v1_0.  A short binary whose size_bytes matches
its file length passes validation and causes out-of-bounds reads here.

Similarly, amdgpu_nve_setup_ucode() registers hdr->ucode_size_bytes
without checking that ucode_array_offset_bytes + ucode_size_bytes does not
overflow and fits within adev->nve.fw->size, and amdgpu_ucode_init_single_f=
w()
later passes those unchecked values directly to memcpy().

[ ... ]

> +int amdgpu_nve_sw_fini(struct amdgpu_device *adev, int i)
> +{
> +	int j;
> +
> +	/* Never called in a reset. */
> +	cancel_delayed_work_sync(&adev->nve.inst[i].idle_work);

[Severity: Medium]
Can idle_work still fire after hardware teardown and MMIO unmap?

amdgpu_nve_sw_fini() runs in amdgpu_driver_release_kms() after
amdgpu_device_fini_hw(), MMIO unmap, and pci_disable_device(), and waits
for open DRM fds to close.  hw_fini() normally cancels idle_work and sets
vinst->gated, but amdgpu_device_ip_fini_early() skips it if !status.hw.

After an SR-IOV VF reset, amdgpu_device_pre_asic_reset() skips
ip_suspend() and amdgpu_device_ip_reinit_early_sriov() clears status.hw
for all IP blocks without amdgpu_device_ip_reinit_late_sriov() restoring
NVE's status.hw, while resumed rings can still arm idle_work.

If device removal then skips hw_fini(), idle_work calls
vinst->set_pg_state(vinst, AMD_PG_STATE_GATE, 0) against torn-down
hardware, or hits a NULL pointer dereference on adev->rmmio after
hot-unplug.

Synchronous cancel_delayed_work_sync() in an early_fini helper when
ip_block->status.sw is true, matching VCN and JPEG, would drain idle_work
before hardware teardown regardless of status.hw.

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
Should these firmware-shared fields in the VRAM-backed context BO use
little-endian I/O accessors instead of plain host-endian READ_ONCE()?

struct amdgpu_nve_fw_log uses host-endian uint32_t fields, and this
function reads ctl->depth, ctl->entry_size, ctl->wptr, and counts[]
directly while using memcpy_fromio() on msg_buf in the same BO.

On big-endian hosts, reading little-endian firmware metadata unswapped
either fails validation with -EIO or clamps byte-swapped counts[] to
entry_size, copying trailing slot bytes.  Direct dereferences also bypass
IOMEM accessors on strict-IOMEM architectures.

Similarly, amdgpu_nve_update_addr() performs a redundant raw 64-bit
WRITE_ONCE() store to fence_cpu_addr right after amdgpu_nve_sw_init()
already zeroed the entire context BO with memset_io().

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
mapped in psp_v15_0_3_get_fw_type()?

psp_get_fw_type() invokes psp->funcs->get_fw_type() exclusively when set,
with no fallback to amdgpu_psp_get_fw_type().  Because psp_v15_0_3_funcs
installs psp_v15_0_3_get_fw_type() and its switch ends at
AMDGPU_UCODE_ID_MP5, both NVE ucode IDs return -EINVAL.

On hardware pairing MP0 15.0.3 with NVE 0.5.0, this breaks PSP firmware
loading in psp_prep_load_ip_fw_cmd_buf() during psp_hw_init() and in
nve_psp_post_load().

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
into an order-6 contiguous kzalloc?

struct amdgpu_xcp embeds gpu_sched[AMDGPU_HW_IP_NUM][AMDGPU_RING_PRIO_MAX]
by value, and struct amdgpu_xcp_mgr embeds eight copies in xcp[MAX_XCP].
The seven new IP types add 87,360 bytes, growing struct amdgpu_xcp_mgr
from ~127 KiB (order-5) to ~215 KiB (order-6, 256 KiB).

amdgpu_xcp_mgr_init() allocates it with kzalloc_obj(), which risks
compaction stalls or -ENOMEM probe failures under memory fragmentation on
XCP-capable GPUs.  Converting xcp_mgr to kvzalloc_obj() and kvfree() in
amdgpu_device_fini_sw() avoids the high-order contiguous allocation.

[Severity: Medium]
Does bumping AMDGPU_HW_IP_NUM to 17 double per-context slab usage and add
extra atomic RMWs in amdgpu_ctx_fini() on all AMD GPUs?

struct amdgpu_ctx embeds entities[AMDGPU_HW_IP_NUM][AMDGPU_MAX_ENTITY_NUM]
by value, growing from 384 bytes (kmalloc-512) to 608 bytes (kmalloc-1k)
for every amdgpu_ctx_alloc().

In amdgpu_ctx_fini(), the loop now runs 68 unconditional atomic64_add()
calls on mgr->time_spend[] per teardown instead of 40, even when
ctx->entities[i][j] is NULL.  Skipping atomic64_add() when the slot is
NULL or spend is zero avoids the 28 extra locked RMWs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215163457.2543=
856-1-ruijing.dong@amd.com?part=3D4
