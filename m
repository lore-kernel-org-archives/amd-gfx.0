Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B64D606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 22:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OePgsXqg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 13943112CA7;
	Wed, 16 Dec 2026 22:50:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2222112CAA
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 22:50:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8E785433F3;
 Wed, 16 Dec 2026 22:50:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CA1E1F00936;
 Wed, 16 Dec 2026 22:50:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797461421;
 bh=Rb34d2sVenvu9VqZOrMUvXTgCToMzbI42K7afWuWgpg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=OePgsXqgBMcGnmYIKM7GT7EfnjRywu3h65CSclQb4gChs5sVzzJS9X12pELC+nlc/
 G7eV/rGVCw2J+WIwQ9XPBfDM1MQ+WkE5I7zT5savlx7wTgVyktKrSOHwimU2OnLTjy
 G7Oq1BhGNIlNbYE3Xt/TGibxKIoQTvU674saLVSUpbkk6gtYy51IWcnMT1MUpPITDm
 ibjjg+/KD7wDwZfbn0tAwa8l2s8lw1PsFd+Ho3uBms632xAm8StXknSBe47E3XJTOp
 T36VhcA3A75RVpZx9Wp2857/WtAbuvx1/xa43Nem+omMp5Nivxb2xpQYVWPQLomk2y
 /oqX94r/JIuoQ==
Message-ID: <sashiko-outbox-274138@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 4/9] drm/amdgpu: add NVE common layer and firmware
 loading
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216222949.615093-5-ruijing.dong@amd.com>
References: <20261216222949.615093-1-ruijing.dong@amd.com>
 <20261216222949.615093-5-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 22:50:20 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM bump makes xcp_mgr kzalloc
  order-6
- [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM doubles amdgpu_ctx slab and fini
  atomic RMWs
- [Low] drm/amdgpu: amdgpu_debugfs_nve_fwlog_read() skips rptr update on
  empty entries
--

commit fd2192123507a5b92a9bd98f702f11aff29e5db7
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE common layer and firmware loading

This commit adds the common NVE layer, firmware loading, debugfs firmware
log support, and the NVE HW IP and ring definitions.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_nve.c
> new file mode 100644
> index 0000000000000..fefa28a9b1cb5
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c

[ ... ]

> +	while (read_idx !=3D write_idx) {
> +		unsigned int n =3D le16_to_cpu(READ_ONCE(counts[read_idx]));
> +
> +		if (n > entry_size)
> +			n =3D entry_size;
> +		if (total + n > max_total)
> +			break;
> +		memcpy_fromio(dst + total, msg_buf + (size_t)entry_size * read_idx, n);
> +		total +=3D n;
> +		read_idx =3D (read_idx + 1) & (depth - 1);
> +	}
> +
> +	/* The next entry does not fit: do not report EOF. */
> +	if (!total && read_idx !=3D write_idx)
> +		return -EINVAL;
> +
> +	*next =3D read_idx;
> +	*gen =3D sub->gen;
> +	return total;
> +}

[ ... ]

> +	total =3D amdgpu_nve_fwlog_fetch(inst, fwlog_file->type, sub->bounce,
> +				       min_t(size_t, size, AMDGPU_NVE_FW_LOG_SIZE),
> +				       &next, &gen);
> +	up_read(&inst->adev->reset_domain->sem);
> +	drm_dev_exit(idx);
> +	if (total <=3D 0)
> +		return total;
> +
> +	if (copy_to_user(buf, sub->bounce, total))
> +		return -EFAULT;
> +
> +	/* The log may restart while fw_log.lock is dropped. */
> +	scoped_guard(mutex, &inst->fw_log.lock) {
> +		if (sub->gen =3D=3D gen)
> +			sub->rptr =3D next;
> +	}

[Severity: Low]
Does amdgpu_debugfs_nve_fwlog_read() leave sub->rptr stale when the only
pending log entries are zero-length?

If every entry between sub->rptr and write_idx has counts[read_idx] =3D=3D =
0,
amdgpu_nve_fwlog_fetch() advances read_idx to write_idx, stores it in
*next, and returns 0.  The early return on total <=3D 0 then skips updating
sub->rptr, so later reads keep re-scanning those empty slots and can
silently miss buffered entries if firmware wraps ctl->wptr back to the
stale sub->rptr.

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
Does raising AMDGPU_HW_IP_NUM from 10 to 17 push the kzalloc_obj(*xcp_mgr)
allocation in amdgpu_xcp_mgr_init() into an order-6 contiguous allocation?

struct amdgpu_xcp embeds gpu_sched[AMDGPU_HW_IP_NUM][AMDGPU_RING_PRIO_MAX]
by value across MAX_XCP (8) partitions in struct amdgpu_xcp_mgr.  Adding 7
HW IP slots grows struct amdgpu_xcp_mgr by 87,360 bytes, pushing it past
128 KiB from order-5 to order-6 (256 KiB), which doubles page consumption
and risks -ENOMEM probe failures under memory fragmentation.  Switching
amdgpu_xcp_mgr_init() and amdgpu_device_fini_sw() to kvzalloc_obj() and
kvfree() would avoid requiring physically contiguous pages for this
host-only metadata.

[Severity: Medium]
Can raising AMDGPU_HW_IP_NUM to 17 double the slab footprint of struct
amdgpu_ctx and add 28 extra atomic RMWs to every context teardown?

On 64-bit kernels, expanding entities[AMDGPU_HW_IP_NUM][AMDGPU_MAX_ENTITY_N=
UM]
grows struct amdgpu_ctx from 384 bytes (kmalloc-512) to 608 bytes
(kmalloc-1k) for every context allocated in amdgpu_ctx_alloc(), including
on GPUs without NVE.

In amdgpu_ctx_fini(), the loop over AMDGPU_HW_IP_NUM * AMDGPU_MAX_ENTITY_NUM
now runs 68 unconditional atomic64_add() operations on mgr->time_spend[i]
instead of 40, even when ctx->entities[i][j] is NULL and spend is 0.
Skipping the call when ctx->entities[i][j] is NULL would avoid those extra
locked RMWs on unused IP slots.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216222949.6150=
93-1-ruijing.dong@amd.com?part=3D4
