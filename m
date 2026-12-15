Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F235B606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QqGZ8CR1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9440B10EDD7;
	Tue, 15 Dec 2026 21:43:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B8DE10EDDF
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:43:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CFAD1401E6;
 Tue, 15 Dec 2026 21:43:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CF211F00936;
 Tue, 15 Dec 2026 21:43:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797370980;
 bh=pgoXp9k7IhXFlzqPK4s5r0uj1LKPi/4izrf7HI9vc+c=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=QqGZ8CR1mxCwYLXxH46VkTZO/esUX3Yfbd8+LUwe5XYUlkfz+138DoO0sYFrgNVAD
 1hLIDZkjwlPaNpzcm0l9flMMzOaihEqbsusblMSBK+P/Sxy/YdbHOxzxwlp4wdKOj1
 BkMkozwXSmFtcQYk2rqp40MH0qS0JLhr67+JgNDG3AkFkidSgBx5m8yNVkduPrEndF
 eVnNhp6eX+9hMEZCG0tgcvihO7H8RBE4DFuH10EXo+58wvJTnWVskOIZfIZvBeSP+e
 etAMkyq+1GHPZnFJR30m//m65gkRtOYZyz47N9g2lqbuA+auKuK3gHeL3YHvTUusJn
 JHgwFH8ax7puA==
Message-ID: <sashiko-outbox-271487@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 4/9] drm/amdgpu: add NVE common layer and firmware
 loading
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215212055.2966004-5-ruijing.dong@amd.com>
References: <20261215212055.2966004-1-ruijing.dong@amd.com>
 <20261215212055.2966004-5-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 21:43:00 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] drm/amdgpu: missing NVE ucode mappings in
  psp_v15_0_3_get_fw_type()
- [Medium] drm/amdgpu: missing NVE firmware header and payload bounds
  checks
- [Medium] drm/amdgpu: failed idle gate strands NVE power slices on idle
  and suspend
- [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM bump makes xcp_mgr kzalloc
  order-6
- [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM doubles amdgpu_ctx slab and fini
  atomic RMWs
- [Low] drm/amdgpu: raw host-endian VRAM accesses in NVE fwlog and
  update_addr
- [Low] drm/amdgpu: amdgpu_debugfs_nve_fwlog_read() drops log entries on
  -EFAULT
--

commit 1bee8bd0162d8487ee008b329dfeec48ef8334c3
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE common layer and firmware loading

This commit adds the NVE common layer, device state, single-bundle
firmware loading, interrupt handling, and firmware log debugfs support.
It also introduces the NVE hardware IP types, ring types, ucode IDs, and
the nvefw_log module parameter.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_nve.c
> new file mode 100644
> index 0000000000000..6048f4006f525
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
in amdgpu_nve_early_init() and amdgpu_ucode_init_single_fw()?

amdgpu_ucode_validate() only checks fw->size =3D=3D le32_to_cpu(hdr->size_b=
ytes)
without enforcing a minimum header size, so a short image whose leading
size_bytes matches its file size passes validation and reads past
adev->nve.fw->data when parsing struct common_firmware_header and struct
nve_firmware_header_v1_0.

Similarly, amdgpu_nve_setup_ucode() registers ucode_size_bytes without
verifying that ucode_array_offset_bytes + ucode_size_bytes fits within
adev->nve.fw->size, which amdgpu_ucode_init_single_fw() later passes
directly to memcpy().  Checking fw->size against sizeof(*nve_hdr) and the
payload range during init would prevent out-of-bounds reads into adjacent
kernel memory.

[ ... ]

> +	WRITE_ONCE(vinst->gated, true);
> +	/* Pairs with smp_mb__after_atomic() in begin_use. */
> +	smp_mb();
> +	if (amdgpu_nve_inst_busy(vinst)) {
> +		WRITE_ONCE(vinst->gated, false);
> +		return AMDGPU_NVE_GATE_DELAY;
> +	}
> +
> +	r =3D vinst->set_pg_state(vinst, AMD_PG_STATE_GATE, 0);
> +	if (r)
> +		dev_err(vinst->adev->dev, "NVE[%d]: power off failed (%d)\n",
> +			vinst->inst, r);
> +
> +	return 0;

[Severity: Medium]
If set_pg_state(AMD_PG_STATE_GATE) fails here, does leaving vinst->gated
true and returning 0 strand powered-on NVE slices?

When amdgpu_nve_pg_power_switch_off() fails, it restores the powered-on
bits in adev->nve.pg.slices, while amdgpu_nve_idle_release() does not
re-arm idle_work.  In nve_v0_5_full_gate(), vinst->cur_state is still set
to AMD_PG_STATE_GATE with subsys_up cleared, so a later S0ix suspend or
hw_fini() returns early without retrying slice power-off and leaves the
slices powered on.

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

[Severity: Low]
Should these firmware-shared VRAM reads use little-endian I/O accessors
such as ioread32() and ioread16() instead of host-endian READ_ONCE()?

struct amdgpu_nve_fw_log uses host-endian uint32_t fields, and reading
ctl->depth, ctl->entry_size, ctl->wptr, and counts[read_idx] with
READ_ONCE() from a VRAM-backed BO both bypasses __iomem accessors used
by memcpy_fromio() on the same buffer and breaks on big-endian hosts,
where byte-swapped metadata either fails with -EIO or clamps counts to
entry_size and copies trailing slot bytes.

Similarly, amdgpu_nve_update_addr() performs a redundant raw 64-bit
WRITE_ONCE() to fence_cpu_addr outside drm_dev_enter()/drm_dev_exit()
right after amdgpu_nve_sw_init() already zeroed the BO with memset_io().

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
Does amdgpu_debugfs_nve_fwlog_read() lose unread log entries if
copy_to_user() fails with -EFAULT?

amdgpu_nve_fwlog_fetch() advances sub->rptr before returning, so a
faulting userspace buffer permanently discards the fetched entries
instead of leaving them available for a retry.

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
Should psp_v15_0_3_get_fw_type() also handle AMDGPU_UCODE_ID_NVE and
AMDGPU_UCODE_ID_NVE_POST_LOAD?

psp_get_fw_type() calls psp->funcs->get_fw_type() exclusively without
falling back to amdgpu_psp_get_fw_type().  On hardware pairing MP0 15.0.3
with NVE 0.5.0, psp_v15_0_3_get_fw_type() returns -EINVAL for both NVE
ucode IDs, breaking PSP firmware loading during psp_hw_init() and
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
Does raising AMDGPU_HW_IP_NUM from 10 to 17 push the contiguous
kzalloc_obj(*xcp_mgr) allocation in amdgpu_xcp_mgr_init() to order-6?

struct amdgpu_xcp embeds gpu_sched[AMDGPU_HW_IP_NUM][AMDGPU_RING_PRIO_MAX]
by value across 8 partitions in struct amdgpu_xcp_mgr, adding 87,360 bytes
and growing the allocation from ~127 KiB (order-5) to ~215 KiB (order-6,
256 KiB).  Under memory fragmentation during probe or hotplug on
XCP-capable GPUs, this increases compaction stalls and risks -ENOMEM
failures; converting xcp_mgr to kvzalloc_obj() and kvfree() would avoid
requiring 64 contiguous pages for host-only metadata.

[Severity: Medium]
Does expanding AMDGPU_HW_IP_NUM also double the per-context slab size of
struct amdgpu_ctx and add 28 unconditional atomic RMWs per teardown?

Growing struct amdgpu_ctx.entities[AMDGPU_HW_IP_NUM][AMDGPU_MAX_ENTITY_NUM]
pushes struct amdgpu_ctx from 384 bytes (kmalloc-512) to 608 bytes
(kmalloc-1k) on 64-bit kernels for all AMD GPUs.  In amdgpu_ctx_fini(),
the loop now executes 68 unconditional atomic64_add() operations on
mgr->time_spend[i] (up from 40) even when ctx->entities[i][j] is NULL and
spend is 0; skipping NULL entities or zero spend would avoid the extra
locked RMWs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215212055.2966=
004-1-ruijing.dong@amd.com?part=3D4
