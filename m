Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61712606A685
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 16:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XLugOFjc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02AA210F80E;
	Mon, 14 Dec 2026 16:49:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4DD7810F80F
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 16:49:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 82FDB6053D;
 Mon, 14 Dec 2026 16:49:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25BB21F01573;
 Mon, 14 Dec 2026 16:49:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797266986;
 bh=1ulZvfJTNipOY4XBJ4u3WU/Ysa/+zlRAgXSAkZRLkt0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=XLugOFjcqO/joN7cqzdfKAoVsxbTVWGwJZ09XqU/tW3YIfdAxwq82SQ6z7dU+GvMZ
 ZArbbzxDwjBZI85eCzK2SG5Pzr20/OPE/qSDPYkoevqGc3UCq7574PHstMpPe3tRaC
 0x27SYY7MNcVzttmPv6m8o1Kj8Ol703upxS/ZCXFr1Vpb/eBQ2B0qKXvTrU107Zpy5
 NbvbfQAYk2DMmPsT4R3aVBRkLUVYoFD8k3BnidYgVrlCWwujNqYUFnXGIz9ikDyvrb
 iGng9sWfmdD8P97HUH5oCLN+fFq/uWezjFJynQJ1rj/zRzDVfl/Bl7rnS42l2IS9PV
 VsD/Tiba3vdgA==
Message-ID: <sashiko-outbox-269050@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 8/9] drm/amdgpu: add NVE queue types and context support
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214162845.961970-9-ruijing.dong@amd.com>
References: <20261214162845.961970-1-ruijing.dong@amd.com>
 <20261214162845.961970-9-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 16:49:45 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: NVE cold wake in nve_v0_5_cold_init() races peer
  ring submission
- [Medium] drm/amdgpu: NVE reset races with direct IB tests and
  scheduler restarts
--

commit 1ae340eaa771d4261c1fefbad2130b6af9f87405
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE queue types and context support

This commit registers NVE queue types for user-mode contexts, names them in
fdinfo, configures their ring IB limits and submission depth, and enables
NVE ring reset reporting.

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
Can a cold wake on a peer NVE queue wipe an active ring's context and buffer
while amdgpu_ib_schedule() is emitting into it?

CPU0 (queue A)                      CPU1 (queue B)
amdgpu_ring_alloc()
  amdgpu_nve_ring_begin_use()
    set_pg_state() fails
    /* returns void, gated=3Dtrue */
amdgpu_ib_schedule()
  /* emitting frame on ring A */
                                    amdgpu_nve_ring_begin_use()
                                      lock(&vinst->reset_mutex)
                                      nve_v0_5_cold_init()
                                        nve_v0_5_init_ring_ctx(A)
                                          ring->wptr =3D 0
                                          amdgpu_ring_clear_ring()
  nve_v0_5_close_frame()
    <-- bogus total_dw / WARN_ON_ONCE
  nve_v0_5_ring_set_wptr()
    ring_ctx->wptr =3D ...  <-- corrupts ring_ctx[A]
                                      cur_state =3D AMD_PG_STATE_UNGATE

With all NVE queues exposed in amdgpu_ctx_num_entities[], concurrent
submissions can hit this window after idle power gating when a wake fails.
amdgpu_nve_ring_begin_use() returns void on error, so amdgpu_ring_alloc()
returns 0 and lets job A1 emit while queue B wipes ring A's state.

That trips WARN_ON_ONCE(total_dw > NVE_RB_ALIGN_DW) and writes a non-zero
ring_ctx->wptr before nve_v0_5_ring_set_wptr() checks cur_state.  Once queue
B ungates NVE, sched_hw_submission =3D 4 lets a second job on queue A call
nve_add_queue() without reinitializing ring_ctx[A], hanging NVE firmware.

Even without a wake failure, amdgpu_ring_alloc() reads ring->wptr and writes
ring->wptr_old before begin_use() takes vinst->reset_mutex, creating a data
race with nve_v0_5_init_ring_ctx() zeroing those fields.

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
Does enabling per-queue reset for NVE rings let nve_v0_5_reset_instance() a=
nd
nve_v0_5_reset_queue() race with direct IB submissions and scheduler restar=
ts?

CPU0 (amdgpu_job_timedout)          CPU1 (amdgpu_debugfs_test_ib_show)
                                    amdgpu_ib_ring_tests()
                                      amdgpu_nve_ring_begin_use()
                                        atomic_inc(&submit_cnt[q])
                                        amdgpu_nve_queue_ready() =3D=3D true
                                        /* skips reset_mutex */
amdgpu_nve_ring_reset()
  nve_v0_5_reset_instance()
    lock(&vinst->reset_mutex)
    WRITE_ONCE(vinst->gated, true)
    /* no smp_mb or submit_cnt drain */
    amdgpu_nve_pg_power_switch_off()
    nve_v0_5_init_ring_ctx()
                                      /* emits IB & rings doorbell */
                                        <-- races power-off / reset

Unlike amdgpu_nve_idle_release(), neither nve_v0_5_reset_instance() nor
nve_v0_5_reset_queue() issues smp_mb() or drains vinst->submit_cnt[] after
clearing readiness.  A direct IB test already past amdgpu_nve_queue_ready()
can write packets and ring the doorbell while NVE is powered off and zeroed.

Both reset helpers also re-enable the lockless fast path (clearing
vinst->gated or setting BIT(q) in vinst->queues_up) before
nve_v0_5_validate_queue() runs, allowing direct submissions to race
validation on the same ring.

In addition, amdgpu_job_timedout() -> amdgpu_nve_ring_reset() runs without
adev->reset_domain->sem, so amdgpu_debugfs_test_ib_show() can call
drm_sched_wqueue_start() and clear sched->pause_submit while an NVE reset is
still in progress.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214162845.9619=
70-1-ruijing.dong@amd.com?part=3D8
