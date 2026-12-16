Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 146F2606A321
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 00:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5RAoY7V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C38A10E420;
	Wed, 16 Dec 2026 00:40:47 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37B6F10E420
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 00:40:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8C4F262619;
 Wed, 16 Dec 2026 00:40:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 302361F00936;
 Wed, 16 Dec 2026 00:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797381640;
 bh=MJMq6yGhTpJ/UwV20fPMK+oEEbnGRzBAgjM/HsKtI30=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=O5RAoY7Vt5P/D/rOZfsAy7vea9eVy4HiWveMRe3xXtpevtaY9NjBJb4GJU3DLrAHs
 nN5Rl1XQhfQA91dTODyaN/p+wmIb5elJWsqVD49ziRvqjDU2j+KLKhpovzMQyQEYth
 VBk+ChkmAxgWNUVReZUSJ2BEzNgF5wHQxMpbRIPkRgWEbISzC/65UnlfDrmeoyFbeb
 dz+JBMLuw/4rSlTKwi0XQMS0QQE+s4/E2btIV23FFyA63lv2l4Qbt/acdXtxLjLY1O
 EP6Rmfc4Q+xIW2X2kdCNs0lI2VqgP3i+1ijIlA074jb6KkYXjs5nGjtKTbAWnw2BnY
 552DDSJ4xDF1A==
Message-ID: <sashiko-outbox-271722@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 8/9] drm/amdgpu: add NVE queue types and context
 support
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216002138.3243686-9-ruijing.dong@amd.com>
References: <20261216002138.3243686-1-ruijing.dong@amd.com>
 <20261216002138.3243686-9-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 00:40:39 +0000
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

commit b79823a803a0581b632f86cdec0feb038a7f7e02
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE queue types and context support

This commit registers one context entity per NVE queue type, adds NVE
engine names to fdinfo, sets the NVE ring IB limit and scheduler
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

[Severity: Medium]
Can a cold wake in nve_v0_5_cold_init() wipe an active peer ring's
context and buffer while amdgpu_ib_schedule() is emitting a frame?

Exposing NVE queues in amdgpu_ctx_num_entities[] allows concurrent
submissions across NVE rings.  When NVE is gated and queue A's wake fails
in amdgpu_nve_ring_begin_use(), it drops vinst->reset_mutex and returns
void with cur_state still gated, so amdgpu_ring_alloc() returns 0 and
queue A emits into its ring unlocked:

CPU0 (queue A)                        CPU1 (queue B)
amdgpu_ring_alloc()
  amdgpu_nve_ring_begin_use()
    set_pg_state(UNGATE) -> error
    unlock(reset_mutex), return void
amdgpu_ib_schedule() /* emits frame */
                                      amdgpu_nve_ring_begin_use()
                                        lock(reset_mutex)
                                        nve_v0_5_cold_init()
                                          nve_v0_5_init_ring_ctx(qA)
                                            /* zeroes wptr, ring_ctx */
nve_v0_5_close_frame()  <-- bad total_dw, WARN_ON_ONCE
nve_v0_5_ring_set_wptr()
  ring_ctx->wptr =3D ...  <-- corrupts ring_ctx
                                        cur_state =3D AMD_PG_STATE_UNGATE
                                        unlock(reset_mutex)
/* job A2 dispatches (sched_hw_submission =3D 4) */
nve_v0_5_set_pg_state_full()
  nve_v0_5_start() -> nve_add_queue(qA)  <-- corrupted ring_ctx to fw

With sched_hw_submission =3D 4, a second job on queue A can dispatch before
the first times out, skip nve_v0_5_cold_init() because cur_state is now
ungated, and pass the corrupted ring_ctx directly to firmware via
nve_add_queue(), hanging NVE.

Even without a wake failure, amdgpu_ring_alloc() reads ring->wptr and
writes ring->wptr_old before begin_use() acquires vinst->reset_mutex,
racing with nve_v0_5_init_ring_ctx() zeroing them.  Reinitializing
ring_ctx before nve_add_queue() or serializing cold init against peer
submissions would close this window.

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

[Severity: Medium]
Can activating per-queue reset for NVE rings let nve_v0_5_reset_instance()
and nve_v0_5_reset_queue() race with direct IB tests and PCI error
recovery?

Neither amdgpu_job_timedout() nor amdgpu_nve_ring_reset() acquires
adev->reset_domain->sem, while amdgpu_debugfs_test_ib_show() and
amdgpu_pci_error_detected() hold down_write(&adev->reset_domain->sem) and
call drm_sched_wqueue_stop() without canceling sched->work_tdr.

Unlike amdgpu_nve_idle_release(), nve_v0_5_reset_instance() sets
vinst->gated =3D true without smp_mb() or draining vinst->submit_cnt[], and
cur_state under doorbell_lock only guards the MMIO write in
nve_v0_5_ring_doorbell():

CPU0 (amdgpu_job_timedout)            CPU1 (amdgpu_debugfs_test_ib_show)
                                      down_write(&reset_domain->sem)
                                      drm_sched_wqueue_stop()
                                      amdgpu_ib_ring_tests()
                                        amdgpu_nve_ring_begin_use()
                                          atomic_inc(&submit_cnt[q])
                                          amdgpu_nve_queue_ready() =3D=3D t=
rue
/* work_tdr not canceled, no reset_domain->sem */
amdgpu_nve_ring_reset()
  nve_v0_5_reset_instance()
    lock(reset_mutex)
    vinst->gated =3D true  /* no smp_mb / submit_cnt drain */
    amdgpu_nve_pg_power_switch_off()
                                          amdgpu_nve_pg_power_switch_on()
    nve_v0_5_cold_init()
      nve_v0_5_init_ring_ctx()            amdgpu_ib_schedule()  <-- races

A direct IB test already past amdgpu_nve_queue_ready() can power slices
back on and mutate ring->ring[], ring->wptr, ring_ctx->wptr, and fences
concurrently with cold init.  nve_v0_5_reset_queue() has the same gap when
clearing BIT(q) in vinst->queues_up while leaving cur_state ungated.

nve_v0_5_reset_instance() also clears vinst->gated (and
nve_v0_5_reset_queue() restores vinst->queues_up) before
amdgpu_fence_driver_force_completion() and nve_v0_5_validate_queue(), so a
concurrent direct IB can interleave with validation or have its fence
force-completed early.

Finally, nve_v0_5_reset_instance() calls drm_sched_wqueue_start() before
releasing vinst->reset_mutex, which can both wake a blocked direct IB
submission with ring->count_dw =3D=3D 0 and restart NVE schedulers during
pci_channel_io_frozen.  Taking reset_domain->sem in the NVE reset path and
draining submit_cnt[] before wiping ring state would prevent these races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216002138.3243=
686-1-ruijing.dong@amd.com?part=3D8
