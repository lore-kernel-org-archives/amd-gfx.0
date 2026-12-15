Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B91F606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DXEHhU+1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB53210EDDF;
	Tue, 15 Dec 2026 21:43:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DBF8810EDDF
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:43:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C4ECC42A19;
 Tue, 15 Dec 2026 21:43:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 942481F00936;
 Tue, 15 Dec 2026 21:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797371017;
 bh=27vurte2cYbWwldbS57aZ5wio6lyHW1RJSWwmiNAmXc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=DXEHhU+16TUyFz2jEjgwswmL44sp+Ku8GIyxdhKXVxhALiOzz5j2VegsxCkDs8R1O
 WSE42AbRJX1yRWp1mqv0sPMQogCNKv8Ha8M493WZDJWwQ1ILw9jO8jeg2ClcTvPFJY
 yUCT/yescTuesUhMPRPjIunyI77UtQYIDauroMP5dQI9WlLjMwdAS1wUhelQcj2Dpt
 QFAkMyhZ++Cd/cuk5VGsk1QkqDMafsBJ9noQVaaq8lWaOhy1PJlshWQ1cQYD3Y4BPO
 QlpDx4SUdt3FFZT6+8LtIh2Bc/By3SfCTr6lUQW85LzKUdgeZZNnbSHdU1jeWKjXhN
 MJTokZge0U70A==
Message-ID: <sashiko-outbox-271490@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 8/9] drm/amdgpu: add NVE queue types and context support
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215212055.2966004-9-ruijing.dong@amd.com>
References: <20261215212055.2966004-1-ruijing.dong@amd.com>
 <20261215212055.2966004-9-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 21:43:37 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: NVE cold wake in nve_v0_5_cold_init() races peer
  ring submission
- [Medium] drm/amdgpu: NVE reset lacks direct-IB drain and
  reset_domain->sem sync
--

commit 95412a98024fd3491907617ddf0c65fbb91b74f4
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE queue types and context support

This commit registers one context entity per NVE queue type, names the NVE
engines in fdinfo, configures the per-engine IB limit and scheduler
submission depth, and reports NVE ring reset support.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_ring.c
> index ba09c8760bf83..349275e69200a 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c

[ ... ]

> @@ -238,6 +246,14 @@ int amdgpu_ring_init(struct amdgpu_device *adev, str=
uct amdgpu_ring *ring,
>  		sched_hw_submission =3D 8;
>  	else if (ring =3D=3D &adev->sdma.instance[0].page)
>  		sched_hw_submission =3D 256;
> +	if (ring->funcs->type =3D=3D AMDGPU_RING_TYPE_NVE_DEC ||
> +	    ring->funcs->type =3D=3D AMDGPU_RING_TYPE_NVE_JPEG ||
> +	    ring->funcs->type =3D=3D AMDGPU_RING_TYPE_NVE_ENC ||
> +	    ring->funcs->type =3D=3D AMDGPU_RING_TYPE_NVE_VPP ||
> +	    ring->funcs->type =3D=3D AMDGPU_RING_TYPE_NVE_AES_0 ||
> +	    ring->funcs->type =3D=3D AMDGPU_RING_TYPE_NVE_AES_1 ||
> +	    ring->funcs->type =3D=3D AMDGPU_RING_TYPE_NVE_VPP_ML)
> +		sched_hw_submission =3D 4;
> =20
>  	if (ring->adev =3D=3D NULL) {
>  		if (adev->num_rings >=3D AMDGPU_MAX_RINGS)

[Severity: Medium]
Can a failed NVE cold wake on one queue race with a peer queue's
nve_v0_5_cold_init() and corrupt the active ring and ring_ctx?

With NVE entities exposed in amdgpu_ctx_num_entities[], independent
schedulers can submit to peer NVE rings concurrently.  When set_pg_state()
fails in amdgpu_nve_ring_begin_use(), it drops vinst->reset_mutex and retur=
ns
void with vinst->cur_state still gated, so amdgpu_ring_alloc() returns 0 and
amdgpu_ib_schedule() emits into the ring unlocked:

Queue A (job A1)                Queue B
amdgpu_ring_alloc()
  amdgpu_nve_ring_begin_use()
    lock(&vinst->reset_mutex)
    set_pg_state() fails
    unlock(&vinst->reset_mutex)
amdgpu_ib_schedule()
  emits frame into ring A       amdgpu_nve_ring_begin_use()
                                  lock(&vinst->reset_mutex)
                                  nve_v0_5_cold_init()
                                    nve_v0_5_init_ring_ctx(qA)
                                      ring->wptr =3D 0;  <-- wipes active r=
ing
  nve_v0_5_close_frame()
    WARN_ON_ONCE(...)
  nve_v0_5_ring_set_wptr()
    ring_ctx->wptr =3D ...  <-- corrupts ring_ctx[qA]

nve_v0_5_init_ring_ctx() zeroes rb_frame_start_wptr, ring_ctx, ring->wptr,
and clears ring->ring[] mid-frame, tripping WARN_ON_ONCE(total_dw >
NVE_RB_ALIGN_DW) in nve_v0_5_close_frame() and writing a non-zero
ring_ctx->wptr.  Once queue B sets cur_state to AMD_PG_STATE_UNGATE,
sched_hw_submission =3D 4 lets a second job on queue A dispatch before job =
A1
times out and call nve_v0_5_start() -> nve_add_queue() with that corrupted
ring_ctx without reinitializing it, hanging NVE.

Even on an error-free cold wake, amdgpu_ring_alloc() reads ring->wptr and
writes ring->wptr_old before begin_use() takes vinst->reset_mutex, racing
with nve_v0_5_init_ring_ctx() zeroing those fields.  Propagating begin_use()
errors from amdgpu_ring_alloc(), or stopping peer schedulers before
nve_v0_5_cold_init() and reinitializing ring_ctx before nve_add_queue(),
would avoid this.

[ ... ]

> @@ -1144,6 +1160,16 @@ bool amdgpu_ring_is_reset_type_supported(struct am=
dgpu_ring *ring,
>  		if (ring->adev->jpeg.supported_reset & reset_type)
>  			return true;
>  		break;
> +	case AMDGPU_RING_TYPE_NVE_DEC:
> +	case AMDGPU_RING_TYPE_NVE_JPEG:
> +	case AMDGPU_RING_TYPE_NVE_ENC:
> +	case AMDGPU_RING_TYPE_NVE_VPP:
> +	case AMDGPU_RING_TYPE_NVE_AES_0:
> +	case AMDGPU_RING_TYPE_NVE_AES_1:
> +	case AMDGPU_RING_TYPE_NVE_VPP_ML:
> +		if (ring->adev->nve.supported_reset & reset_type)
> +			return true;
> +		break;
>  	default:
>  		break;
>  	}

[Severity: Medium]
Once NVE per-queue reset is enabled here, can nve_v0_5_reset_instance() and
nve_v0_5_reset_queue() race with direct IB submissions and reset_domain->sem
holders?

Neither amdgpu_job_timedout() nor NVE reset acquires adev->reset_domain->se=
m,
and amdgpu_debugfs_test_ib_show() stops schedulers without canceling
sched->work_tdr.  Unlike amdgpu_nve_idle_release(), nve_v0_5_reset_instance=
()
sets vinst->gated without smp_mb() or draining vinst->submit_cnt[] before
powering off slices and resetting ring state (and nve_v0_5_reset_queue()
similarly clears BIT(q) in queues_up without draining submit_cnt[q]):

work_tdr (NVE reset)            amdgpu_debugfs_test_ib_show()
                                down_write(&adev->reset_domain->sem)
                                drm_sched_wqueue_stop(&ring->sched)
                                amdgpu_ib_ring_tests()
                                  amdgpu_nve_ring_begin_use()
                                    atomic_inc(&vinst->submit_cnt[q])
                                    amdgpu_nve_queue_ready() =3D=3D true
amdgpu_job_timedout()
  nve_v0_5_reset_instance()
    lock(&vinst->reset_mutex)
    WRITE_ONCE(vinst->gated, true)
    amdgpu_nve_pg_power_switch_off()
    nve_v0_5_cold_init()
      nve_v0_5_init_ring_ctx()    amdgpu_ib_schedule()
        ring->wptr =3D 0;             writes ring[] / ring_ctx->wptr <-- ra=
ce

This allows a direct IB submission to mutate ring->ring[], ring->wptr,
ring_ctx->wptr, and ring->fence_drv concurrently with slice power-off and
context reinitialization, causing ring corruption, WARN_ON_ONCE in
nve_v0_5_close_frame(), or a GPU hang.

Both nve_v0_5_reset_instance() and nve_v0_5_reset_queue() also re-enable
amdgpu_nve_queue_ready() before calling amdgpu_fence_driver_force_completio=
n()
and nve_v0_5_validate_queue(), allowing direct IB submissions to interleave
with force-completion and validation.

Finally, because sched->pause_submit is a non-refcounted bool, an NVE timeo=
ut
reset running without adev->reset_domain->sem can call
drm_sched_wqueue_start() while amdgpu_debugfs_test_ib_show() or
amdgpu_pci_error_detected() (pci_channel_io_frozen) expects schedulers to
remain stopped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215212055.2966=
004-1-ruijing.dong@amd.com?part=3D8
