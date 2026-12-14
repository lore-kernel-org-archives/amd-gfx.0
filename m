Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9646C606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 16:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kt/gGx7v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3786110F80F;
	Mon, 14 Dec 2026 16:58:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4D44910F80F
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 16:58:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4DB3361F9D;
 Mon, 14 Dec 2026 16:58:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0BAC1F00936;
 Mon, 14 Dec 2026 16:58:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797267510;
 bh=OOcffe7NgnKWq9uAzsHAe+Ps/HW3pK+kdTV3Jp7m3Qs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Kt/gGx7vgi17cwl0bjQHJNRmx3y8ZRoLIV9swYqARMEjMiqeMGX2y2Rp1NUjjlC6w
 CczJEfROx/cdkPUwo4M1CnpcNHFXJ98oGXQohazaRHEz1VQOghfRpX4Ab3qvXTw0VG
 Iz3jyoG/AqIyl95QeA73heyYMcV9f1R0BLOnbU31JtM15xTYqufcyo38MSIOgKgvh/
 vZTGabYioHsIJFGKUrCwFCJY3aokPnqRe8q5jV9PDOLfHq7NWHW10aiSmUeD33GUyz
 6Ia4fAg33Wo1Yv4qwOlBGUftWSixl/I4qJO+0LXzncY5A2u5C4MzF1C7LurNhQoAJI
 1zt7lSGjqUuzw==
Message-ID: <sashiko-outbox-269073@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/9] drm/amdgpu: add NVE common layer and firmware
 loading
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214162845.961970-5-ruijing.dong@amd.com>
References: <20261214162845.961970-1-ruijing.dong@amd.com>
 <20261214162845.961970-5-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 16:58:29 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/amdgpu: missing NVE firmware header and payload bounds
  checks
- [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM bump makes xcp_mgr kzalloc
  order-6
- [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM bump doubles amdgpu_ctx slab and
  fini RMWs
- [Low] drm/amdgpu: NVE fwlog read advances rptr before copy_to_user()
- [Low] drm/amdgpu: raw host-endian reads of VRAM fwlog metadata
--

commit acd8bc1b3be1aeaf82099da1ac8320730403856d
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE common layer and firmware loading

This commit adds the device-wide NVE state, common helper layer, firmware
loading path, firmware log debugfs support, and NVE hardware IP and ring
types.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_nve.c
> new file mode 100644
> index 0000000000000..00832db1dffba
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

amdgpu_ucode_validate() only checks that fw->size equals hdr->size_bytes,
without enforcing a minimum size.  When header_version_major is 1,
amdgpu_nve_early_init() reads struct nve_firmware_header_v1_0 (84 bytes)
without checking adev->nve.fw->size >=3D sizeof(*nve_hdr).

Similarly, amdgpu_nve_setup_ucode() registers hdr->ucode_size_bytes without
verifying that ucode_array_offset_bytes + ucode_size_bytes does not overflow
and fits within adev->nve.fw->size before amdgpu_ucode_init_single_fw()
copies it into ucode->kaddr.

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
with little-endian I/O accessors instead of raw READ_ONCE()?

context.vcpu_bo can live in VRAM (msg_buf in the same BO is read with
memcpy_fromio()), and struct amdgpu_nve_fw_log uses host-endian uint32_t
fields.

On big-endian hosts, raw reads either fail validation with -EIO or
byte-swap counts[read_idx] so short entries clamp to entry_size and leak
trailing slot bytes; direct dereferences also violate strict-IOMEM rules.

[ ... ]

> +	sub->rptr =3D read_idx;
> +	return total;
> +}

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
Will amdgpu_debugfs_nve_fwlog_read() permanently drop fetched log entries
if copy_to_user() fails with -EFAULT?

amdgpu_nve_fwlog_fetch() advances sub->rptr before copy_to_user() runs, and
the -EFAULT path returns without rolling it back.  Advancing sub->rptr only
after copy_to_user() succeeds (checking under fw_log.lock that no context
rebuild reset it) would avoid losing up to 64 KiB of log data.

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
Does raising AMDGPU_HW_IP_NUM from 10 to 17 push struct amdgpu_xcp_mgr over
the order-5 contiguous allocation boundary?

struct amdgpu_xcp_mgr embeds gpu_sched[AMDGPU_HW_IP_NUM][AMDGPU_RING_PRIO_M=
AX]
across 8 XCP entries, so adding 7 IP types adds 87,360 bytes and pushes
kzalloc_obj(*xcp_mgr) in amdgpu_xcp_mgr_init() from ~127 KiB (order-5) to
~215 KiB (order-6, 256 KiB).

Under memory fragmentation on XCP-capable GPUs, an order-6 physically
contiguous allocation increases compaction stalls and risks -ENOMEM probe
failures.  struct amdgpu_device also grows by ~18-20 KiB.  Converting
xcp_mgr to kvzalloc_obj() and kvfree() would avoid the order-6 allocation.

[Severity: Medium]
Does raising AMDGPU_HW_IP_NUM to 17 also double the slab size of struct
amdgpu_ctx and add 28 unnecessary atomic RMWs per context teardown?

Growing entities[AMDGPU_HW_IP_NUM][AMDGPU_MAX_ENTITY_NUM] increases
sizeof(struct amdgpu_ctx) from 384 bytes (kmalloc-512) to 608 bytes
(kmalloc-1k) for every amdgpu_ctx_alloc() on all AMD GPUs.

In amdgpu_ctx_fini(), the loop also calls atomic64_add() on
mgr->time_spend[i] even when ctx->entities[i][j] is NULL and spend is 0,
increasing locked atomic RMWs from 40 to 68 per context destruction.
Skipping atomic64_add() when the entity is NULL or spend is zero would avoid
the extra atomics.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214162845.9619=
70-1-ruijing.dong@amd.com?part=3D4
