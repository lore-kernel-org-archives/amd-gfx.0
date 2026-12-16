Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD50606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 19:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JswHBFCP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 112AC10EA06;
	Wed, 16 Dec 2026 19:07:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B17E510EA06
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 19:06:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BF48460D48;
 Wed, 16 Dec 2026 19:06:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61B371F01562;
 Wed, 16 Dec 2026 19:06:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797448014;
 bh=OD9Z7FJDoRyH1bZNGrpN5/MjrtV0CXyOjKcllYkGBX4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=JswHBFCPUFf6mvmNc6543u1wu8va3pUd6oMeoYmUKun0ndtLbJxlaULvlfrYny+tB
 ZncPGvaYTaC7c5C+0qUT5o3/4VKGyFpBDz4TKgQhQLhzFG/V0indvwxKl9Ko2jMDdx
 jVtkydbQNqBWT0e4ZokZVe57DiAbFjeXEExc113Qd8GsfYeoCQq2btBwvF8gnQqDCR
 LnIn2uVm5o6jC1T3Z8snpbefiJBfI8ELlMQo6Q/V2A7zKx4RE+hU8vEbbDyDkVTaM3
 mpOxRyJvDpjG1QSSiWf1oquZWkARSebnLFZfKsfmP7AFBRFNuGz0ogU2LcRVd/ST82
 WsO5elukBAeQQ==
Message-ID: <sashiko-outbox-273708@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 8/9] drm/amdgpu: add NVE queue types and context
 support
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216184643.262366-9-ruijing.dong@amd.com>
References: <20261216184643.262366-1-ruijing.dong@amd.com>
 <20261216184643.262366-9-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 19:06:54 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: NVE cold wake in nve_v0_5_cold_init() races peer
  ring submission
- [Medium] drm/amdgpu: NVE reset lacks direct-IB drain and
  reset_domain->sem sync
--

commit f20b1c79a526d10e209e8dbab020b844fb5038ce
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE queue types and context support

This commit registers context entities and fdinfo engine names for the NVE
queue types, configures their ring IB limit and scheduler submission depth,
and advertises NVE ring reset support.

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
Can a failed cold wake on one NVE queue race a concurrent peer wake and hand
a corrupted ring context to firmware?

With all NVE queues exposed in amdgpu_ctx_num_entities[] and
sched_hw_submission set to 4, independent schedulers can submit on an
idle-gated instance.  If set_pg_state() fails in amdgpu_nve_ring_begin_use(=
),
it drops reset_mutex and returns void while cur_state stays gated:

CPU0 (queue A)                        CPU1 (queue B)
amdgpu_ring_alloc()
  amdgpu_nve_ring_begin_use()
    set_pg_state() fails -> abort
    unlock(reset_mutex), return void
amdgpu_ib_schedule() emits frame
                                      amdgpu_nve_ring_begin_use()
                                        lock(reset_mutex)
                                        nve_v0_5_cold_init()
                                          nve_v0_5_init_ring_ctx(qA)
                                            zeroes wptr/ring_ctx/ring[]
                                            <-- races frame emission
  nve_v0_5_close_frame()
    <-- WARN_ON_ONCE, bad frame len
  nve_v0_5_ring_set_wptr()
    writes non-zero ring_ctx->wptr
                                        cur_state =3D AMD_PG_STATE_UNGATE
job A2 dispatches (hw_submission =3D 4)
  nve_v0_5_set_pg_state_full()
    skips cold_init()
    nve_add_queue(qA)
      <-- corrupted ring_ctx to fw

Because nve_v0_5_cold_init() wipes every active queue's ring state without
stopping peer schedulers, job A1 trips WARN_ON_ONCE() in
nve_v0_5_close_frame() and writes a non-zero ring_ctx->wptr, which job A2
then passes straight to firmware via nve_add_queue(), hanging NVE.

Reinitializing ring_ctx when adding a queue (or only initializing the queues
being added) and preventing unlocked emission after a wake failure would
avoid this.

Even on a successful cold wake, amdgpu_ring_alloc() reads ring->wptr and
writes ring->wptr_old before begin_use() takes vinst->reset_mutex, racing
with nve_v0_5_init_ring_ctx() zeroing them.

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
Can an NVE per-queue or instance reset race concurrent direct IB submissions
and PCI error recovery?

Advertising AMDGPU_RESET_TYPE_PER_QUEUE makes amdgpu_job_timedout() ->
amdgpu_nve_ring_reset() reachable, but neither takes reset_domain->sem.
amdgpu_debugfs_test_ib_show() and amdgpu_pci_error_detected() hold
down_write(&adev->reset_domain->sem) without canceling sched->work_tdr:

CPU0 (sched timeout work_tdr)         CPU1 (debugfs amdgpu_test_ib)
                                      down_write(&reset_domain->sem)
                                      drm_sched_wqueue_stop()
                                      amdgpu_ib_ring_tests()
                                        amdgpu_nve_ring_begin_use()
                                          atomic_inc(&submit_cnt[q])
                                          queue_ready() =3D=3D true
amdgpu_job_timedout()
  amdgpu_nve_ring_reset()
    nve_v0_5_reset_instance()
      lock(reset_mutex)
      vinst->gated =3D true
      (no smp_mb / submit_cnt drain)
      power_switch_off()
      nve_v0_5_cold_init()
                                        amdgpu_nve_pg_power_switch_on()
                                        amdgpu_ib_schedule()
                                          mutates ring/wptr/ring_ctx
                                          <-- races power-off & cold_init
      vinst->gated =3D false
      force_completion() / validate()   <-- races direct IB fast path
      drm_sched_wqueue_start()          <-- restarts sched mid-test

Unlike amdgpu_nve_idle_release(), nve_v0_5_reset_instance() sets
vinst->gated without smp_mb() or draining vinst->submit_cnt[], letting a
direct IB that already passed amdgpu_nve_queue_ready() turn slices back on
and mutate ring state during power-off and cold_init().

nve_v0_5_reset_queue() has the same missing barrier and submit_cnt[q] drain
when clearing BIT(q) in vinst->queues_up.

Both reset paths also re-enable the lockless fast path (clearing gated or
restoring BIT(q) in queues_up) before amdgpu_fence_driver_force_completion()
and nve_v0_5_validate_queue(), and nve_v0_5_reset_instance() calls
drm_sched_wqueue_start() before unlocking reset_mutex.

Finally, because drm_sched_wqueue_start() clears the non-refcounted
sched->pause_submit flag without holding adev->reset_domain->sem, an NVE
timeout reset can restart schedulers mid-test or during
pci_channel_io_frozen.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216184643.2623=
66-1-ruijing.dong@amd.com?part=3D8
