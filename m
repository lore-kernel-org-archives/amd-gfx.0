Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1053606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 16:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FVw5Sbac
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 13A8910ED3F;
	Tue, 15 Dec 2026 16:51:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2997E10ED3F
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 16:51:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id ED74B42242;
 Tue, 15 Dec 2026 16:51:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD62E1F00936;
 Tue, 15 Dec 2026 16:51:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797353495;
 bh=kYMASMikvP780B8Q4+MFI1jiDGswvi/fwgS7tcz3ZqA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=FVw5SbacSwJ1gyXTPC3R2epGYPESNH1JPUdpkCHb9Oo+bycxpVnUFwbSzUCsW86+R
 26WD4tF5FFj4vvDJCFlq6W0a12gMLQmN9U3bs7R5kTXrJKKq1qeRoJ8WQWW23o9aTB
 lYs9yR0lQPIY/zMIo5664wh/BWQ3Wj+TU76lJgBQUjHzA/rZ/mMbkjwmR+cqaI3Qa2
 Iu660YJgkQNEfRbJ3wmTVOnBUPXxep2PJ2us6DPNOieM7EfjnHFByYMJRKMWawcU8I
 q6aDP5nIr9xrBROcEUzKSmZAaasY9EraIZf07wJMwFxtHorymSCxD3BHRpPwB82F4B
 joT+37PNqCcoA==
Message-ID: <sashiko-outbox-271113@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 8/9] drm/amdgpu: add NVE queue types and context support
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215163457.2543856-9-ruijing.dong@amd.com>
References: <20261215163457.2543856-1-ruijing.dong@amd.com>
 <20261215163457.2543856-9-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 16:51:35 +0000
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
- [Medium] drm/amdgpu: NVE reset races with direct IB tests and
  scheduler restarts
--

commit ac02d9cf1560eaa74f88685c2c0fee12bb32fade
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE queue types and context support

This patch registers user-mode context entities, fdinfo engine names, IB
limits, scheduler submission depth, and per-queue reset support for the
seven NVE queue types.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_ctx.c
> index 2f03492336956..6d0f9d0a1975e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> @@ -44,6 +44,13 @@ const unsigned int amdgpu_ctx_num_entities[AMDGPU_HW_I=
P_NUM] =3D {
>  	[AMDGPU_HW_IP_VCN_ENC]	=3D	1,
>  	[AMDGPU_HW_IP_VCN_JPEG]	=3D	1,
>  	[AMDGPU_HW_IP_VPE]	=3D	1,
> +	[AMDGPU_HW_IP_NVE_DEC]	=3D	1,
> +	[AMDGPU_HW_IP_NVE_JPEG]	=3D	1,
> +	[AMDGPU_HW_IP_NVE_ENC]	=3D	1,
> +	[AMDGPU_HW_IP_NVE_VPP]	=3D	1,
> +	[AMDGPU_HW_IP_NVE_AES_0]	=3D	1,
> +	[AMDGPU_HW_IP_NVE_AES_1]	=3D	1,
> +	[AMDGPU_HW_IP_NVE_VPP_ML]	=3D	1,
>  };

[Severity: Medium]
Can exposing concurrent user-mode submissions across peer NVE queues let
nve_v0_5_cold_init() wipe an active ring's context and buffer mid-frame?

When NVE is gated and vinst->set_pg_state() fails on queue A,
amdgpu_nve_ring_begin_use() leaves vinst->cur_state gated and returns void,
so amdgpu_ring_alloc() returns 0 and job A1 proceeds into
amdgpu_ib_schedule() unlocked.  A peer queue B can then run
nve_v0_5_cold_init() without stopping peer schedulers:

CPU0 (queue A)                      CPU1 (queue B)
amdgpu_ring_alloc()
  amdgpu_nve_ring_begin_use()
    set_pg_state() fails
    /* cur_state stays GATE */
amdgpu_ib_schedule() /* job A1 */
                                    amdgpu_nve_ring_begin_use()
                                      nve_v0_5_cold_init()
                                        nve_v0_5_init_ring_ctx(qA)
                                        /* wipes ring_ctx, wptr, ring */
  nve_v0_5_close_frame()
    <-- bogus total_dw, WARN_ON_ONCE
  nve_v0_5_ring_set_wptr()
    <-- non-zero ring_ctx->wptr
                                      cur_state =3D AMD_PG_STATE_UNGATE
amdgpu_ib_schedule() /* job A2 */
  nve_v0_5_set_pg_state_full()
    nve_add_queue(qA)
      <-- hands corrupt ring_ctx to FW

Wiping ring->wptr or rb_frame_start_wptr[qA] mid-frame trips
WARN_ON_ONCE(total_dw > NVE_RB_ALIGN_DW) in nve_v0_5_close_frame() and
leaves a non-zero ring_ctx->wptr.  Because amdgpu_ring_init() sets
sched_hw_submission =3D 4, a second job A2 on queue A can dispatch before A1
times out, take the ungated branch in nve_v0_5_set_pg_state_full(), and
pass the corrupted ring_ctx directly to firmware via nve_add_queue(),
wedging NVE.

Even without a wake error, amdgpu_ring_alloc() reads ring->wptr and writes
ring->wptr_old before begin_use() acquires vinst->reset_mutex, creating a
data race with nve_v0_5_init_ring_ctx() zeroing those fields.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_ring.c
> index ba09c8760bf83..349275e69200a 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c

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
Can enabling per-queue reset here race nve_v0_5_reset_instance() and
nve_v0_5_reset_queue() against direct IB tests and scheduler restarts?

Unlike amdgpu_nve_idle_release(), nve_v0_5_reset_instance() sets
vinst->gated =3D true without smp_mb() or draining vinst->submit_cnt[] befo=
re
powering off slices, zeroing the context BO, and resetting ring buffers
(and nve_v0_5_reset_queue() similarly clears BIT(q) in vinst->queues_up
without smp_mb(), doorbell_lock, or draining submit_cnt[q]):

CPU0 (amdgpu_job_timedout)          CPU1 (amdgpu_debugfs_test_ib_show)
                                    amdgpu_ib_ring_tests()
                                      amdgpu_nve_ring_begin_use()
                                        atomic_inc(&submit_cnt[q])
                                        amdgpu_nve_queue_ready() =3D=3D true
                                        /* skips reset_mutex */
nve_v0_5_reset_instance()
  mutex_lock(&vinst->reset_mutex)
  vinst->gated =3D true
  /* no smp_mb() or submit_cnt drain */
  amdgpu_nve_pg_power_switch_off()
  nve_v0_5_init_ring_ctx()            emit packets / update ring_ctx
                                        <-- concurrent ring mutation

In addition, nve_v0_5_reset_instance() clears vinst->gated (and
nve_v0_5_reset_queue() restores BIT(q) in vinst->queues_up) before calling
nve_v0_5_validate_queue(), allowing a direct submission to take the
lockless fast path and mutate the same ring during validation.

Finally, amdgpu_debugfs_test_ib_show() serializes via
adev->reset_domain->sem and calls drm_sched_wqueue_start() on all ready
rings when finished, whereas amdgpu_job_timedout() -> amdgpu_ring_reset()
does not hold reset_domain->sem, so the debugfs test can restart NVE
scheduler workers mid-reset and cause ring corruption, WARN_ON_ONCE splats,
or a GPU hang.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215163457.2543=
856-1-ruijing.dong@amd.com?part=3D8
