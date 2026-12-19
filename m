Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D0ED606A32E
	for <amd-gfx@archiver.kernel.org>; Sat, 19 Dec 2026 00:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8P9Ui+0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF20B10E0D6;
	Sat, 19 Dec 2026 00:53:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3EA0210E0D6
 for <amd-gfx@lists.freedesktop.org>; Sat, 19 Dec 2026 00:53:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 819FB600F2;
 Sat, 19 Dec 2026 00:53:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 274011F000D9;
 Sat, 19 Dec 2026 00:53:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797641611;
 bh=MqzoJhHy01EFwJkN6zvb1lEGTsNjC+2dR8tPL/cb/zw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=d8P9Ui+0gBnxtBgtK/dYye89jAth5/pNxkYESTt57/Xk46GyRlWVWzbciR4Vx/X2X
 y+PjyfFfBgrHHH3Kf3T7WFtOqky4nCMN3oG6GFk39T2brICZAQxjqogKltKw80mRLe
 GyglQtKpdehx10g9jlUAdSegvcEm0Au4l/DH5Mvv5y8Zcp+px+kmya/g8t9sL6rMWp
 9D/smjPQ58Ys25e136/FwZcXJgwBRyazuGq/43lX62ukfsg8Z6sZWtJ78GjRqV/PvV
 VDDm8JvEuIgy9ANeASdHSjRIkbMpmtF4dolv5EylSh7VOMKkhv14K2sF0FFM+CFFK8
 I6SOUBofcW9kw==
Message-ID: <sashiko-outbox-278868@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 06/11] drm/amdgpu: add NVE common layer and firmware
 loading
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218232321.120056-7-ruijing.dong@amd.com>
References: <20261218232321.120056-1-ruijing.dong@amd.com>
 <20261218232321.120056-7-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 00:53:30 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM bump pushes xcp_mgr
  kzalloc_obj() to order-6
- [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM bump doubles amdgpu_ctx slab and
  fini RMWs
- [Low] drm/amdgpu: missing load ordering between last_used and jiffies
  in amdgpu_nve_idle_release()
--

commit 80dfd39ceea6d76a59e5a8e84d2fd0d7706292a4
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE common layer and firmware loading

This commit adds the device-wide NVE state, common helper layer, single-bun=
dle
firmware loading, firmware log debugfs nodes, and ring reset entry point.  =
It
also adds the NVE hardware IP types, ring types, and ucode IDs.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_nve.c
> new file mode 100644
> index 0000000000000..35cf7fc9da60c
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c
> @@ -0,0 +1,1016 @@

[ ... ]

> +static unsigned long amdgpu_nve_idle_release(struct amdgpu_nve_inst *vin=
st)
> +{

[ ... ]

> +	for (int q =3D 0; q < NVE_QUEUE_TYPE__MAX; q++) {
> +		unsigned long last, now, until, wait;
> +
> +		/* A fence that ends does not queue this work: look again later. */
> +		if (amdgpu_nve_queue_busy(vinst, q)) {
> +			wait =3D AMDGPU_NVE_GATE_DELAY;
> +		} else {
> +			/* After the acquire in queue_busy(): end_use wrote it first. */
> +			last =3D READ_ONCE(vinst->last_used[q]);
> +			now =3D jiffies;
> +			until =3D last + AMDGPU_NVE_GATE_DELAY;
> +			if (!time_in_range_open(now, last, until))
> +				continue;
> +			wait =3D until - now;
> +		}

[Severity: Low]
Can the loads of last_used[q] and jiffies reorder here on weakly ordered
architectures and cause a recently used queue to skip AMDGPU_NVE_GATE_DELAY?

There is no load-load barrier or dependency between READ_ONCE(vinst->last_u=
sed[q])
and reading jiffies:

CPU0                                CPU1
amdgpu_nve_idle_release()           amdgpu_nve_ring_end_use()
  now =3D jiffies  /* T, speculated */
                                      /* jiffies ticks to T + 1 */
                                      WRITE_ONCE(last_used[q], T + 1)
  last =3D READ_ONCE(last_used[q])
  time_in_range_open(T, T + 1, ...) <-- false, treated as expired

Because time_in_range_open(now, last, until) requires time_after_eq(now, la=
st),
observing now < last treats the queue as expired and drops its power slice =
or
gates the instance without waiting out the 1-second hysteresis, causing an
unnecessary power-down/power-up cycle.  Ordering the loads with smp_rmb() or
treating time_before(now, last) as recently active avoids this race.

[ ... ]

> diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
> index 1504c82a78b09..dd48a47a747f9 100644
> --- a/include/uapi/drm/amdgpu_drm.h
> +++ b/include/uapi/drm/amdgpu_drm.h
> @@ -972,7 +972,15 @@ struct drm_amdgpu_gem_va {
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
Does bumping AMDGPU_HW_IP_NUM from 10 to 17 push the contiguous allocation =
of
struct amdgpu_xcp_mgr in amdgpu_xcp_mgr_init() to order-6 (256 KiB)?

Each struct amdgpu_xcp embeds gpu_sched[AMDGPU_HW_IP_NUM][AMDGPU_RING_PRIO_=
MAX],
which grows by 10,920 bytes, so across the 8 embedded xcp[MAX_XCP] entries
struct amdgpu_xcp_mgr grows by 87,360 bytes from ~127 KiB (order-5) to ~215=
 KiB
(order-6).  Because order-6 allocations do not retry indefinitely under
fragmentation, kzalloc_obj(*xcp_mgr) risks -ENOMEM probe failures on
XCP-capable GPUs during driver reload or PCI hotplug while wasting ~41 KiB =
per
GPU to buddy rounding.

Since struct amdgpu_xcp_mgr is host-only metadata with no DMA contiguity
requirement, switching amdgpu_xcp_mgr_init() and amdgpu_device_fini_sw() to
kvzalloc_obj() and kvfree() would avoid this high-order allocation.

[Severity: Medium]
Does increasing AMDGPU_HW_IP_NUM from 10 to 17 double the slab allocation s=
ize
of struct amdgpu_ctx and add 28 unconditional atomic64_add() calls to
amdgpu_ctx_fini()?

Adding 7 HW IP types expands entities[AMDGPU_HW_IP_NUM][AMDGPU_MAX_ENTITY_N=
UM]
by 224 bytes on 64-bit, growing struct amdgpu_ctx from 384 bytes (kmalloc-5=
12)
to 608 bytes (kmalloc-1k) for every user GPU context on all AMD GPUs, even
those without NVE.

In addition, amdgpu_ctx_fini() loops over all AMDGPU_HW_IP_NUM *
AMDGPU_MAX_ENTITY_NUM slots and unconditionally calls
atomic64_add(ktime_to_ns(spend), &mgr->time_spend[i]) even when
ctx->entities[i][j] is NULL and spend is 0, increasing locked atomic RMWs p=
er
context teardown from 40 to 68.  Guarding atomic64_add() on non-zero spend
avoids those extra locked RMWs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218232321.1200=
56-1-ruijing.dong@amd.com?part=3D6
