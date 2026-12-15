Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE817606A339
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 19:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hceq2rQB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8FDB210E120;
	Tue, 15 Dec 2026 19:07:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 302CC10E120
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 19:07:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D62A645588;
 Tue, 15 Dec 2026 19:07:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9AFA1F01565;
 Tue, 15 Dec 2026 19:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797361670;
 bh=xCTCcFqo0GDAkSVliITpVv/4UwSd/c6xA1CYKxhAWt4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Hceq2rQB7aylS5Tk+Ki8ys4XLBYb8plrwWnk6/xndu0+yxcM/TNMh4O2t9qTof5wM
 aLE5vw8JUPmjVhg+/g929MjGAlx3fPymzErYiWscS+ok7g6OKTC2dmWF3jULgu0iSG
 aDcxmjEl42m0TEM4KEWtW8ee6YocZmy8/m3gQFQr5zvg3/kqndQ2wwZpmf5EgZAqX6
 yf+IyhvyqgWtwes4oxLHfoLs7oNbUFkszQei2m3ykExB6756ZijiG6RRV6bj+zmi7u
 KMsX7iaTdCs1N2SOxLvGLlB2BIKJkM9VQNI1mUBZ8arOBiEXdv5S3wD1py1ISwM+Xa
 uUMQLGPxjUIjA==
Message-ID: <sashiko-outbox-271313@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 8/9] drm/amdgpu: add NVE queue types and context support
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215184936.2742365-9-ruijing.dong@amd.com>
References: <20261215184936.2742365-1-ruijing.dong@amd.com>
 <20261215184936.2742365-9-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:07:50 +0000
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
  reset_domain->sem
--

commit 0ec6ac154da457ae883d278b98ea81d1e11af818
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE queue types and context support

This commit registers one context entity per NVE queue type, adds NVE
engine names to fdinfo, sets the ring IB limit and scheduler submission
depth for NVE rings, and reports NVE reset type support.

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
Can a peer NVE cold wake in nve_v0_5_cold_init() wipe an active ring's
state while another NVE queue is mid-frame?

Exposing all NVE queue types to userspace lets independent scheduler
workers submit concurrently to peer NVE rings.  When NVE is gated and
set_pg_state() fails in amdgpu_nve_ring_begin_use(), begin_use() drops
vinst->reset_mutex and returns void with cur_state still gated, so
amdgpu_ring_alloc() succeeds and job A1 enters amdgpu_ib_schedule():

CPU0 (queue A)                        CPU1 (queue B)
amdgpu_ring_alloc()
  amdgpu_nve_ring_begin_use()
    lock(&vinst->reset_mutex)
    set_pg_state(UNGATE, BIT(qA))
      -> fails, cur_state stays GATE
    unlock(&vinst->reset_mutex)
  return 0
amdgpu_ib_schedule() (unlocked)
  emit frame on ring A
                                      amdgpu_nve_ring_begin_use()
                                        lock(&vinst->reset_mutex)
                                        nve_v0_5_cold_init()
                                          nve_v0_5_init_ring_ctx(qA)
                                            zero wptr, ring_ctx, ring[]
  nve_v0_5_close_frame()  <-- bogus total_dw, WARN_ON_ONCE
  nve_v0_5_ring_set_wptr()
    ring_ctx->wptr =3D ...  <-- corrupts ring_ctx[qA]
                                        cur_state =3D AMD_PG_STATE_UNGATE
                                        unlock(&vinst->reset_mutex)
job A2 -> nve_add_queue(qA)  <-- hands corrupted ring_ctx to firmware

Zeroing ring->wptr and rb_frame_start_wptr[qA] mid-frame causes
nve_v0_5_close_frame() to trip WARN_ON_ONCE(total_dw > NVE_RB_ALIGN_DW)
and patch an invalid frame length.  Because sched_hw_submission is 4, a
second job A2 can then dispatch before job A1 times out, skip cold_init()
once cur_state is AMD_PG_STATE_UNGATE, and pass the corrupted ring_ctx to
firmware via nve_add_queue(), hanging NVE.

Even without a wake failure, amdgpu_ring_alloc() reads ring->wptr and
writes ring->wptr_old before begin_use() takes vinst->reset_mutex, racing
with nve_v0_5_init_ring_ctx().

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
Can activating NVE per-queue reset here race with direct IB ring tests
and callers holding adev->reset_domain->sem?

Unlike amdgpu_nve_idle_release(), nve_v0_5_reset_instance() sets
vinst->gated and powers off all slices, zeros the context BO, and resets
ring buffers without an smp_mb() or draining vinst->submit_cnt[]
(nve_v0_5_reset_queue() has the same gap on vinst->queues_up).  A direct
IB test from amdgpu_debugfs_test_ib_show() that already passed
amdgpu_nve_queue_ready() skips vinst->reset_mutex and writes to the ring
concurrently with the reset:

CPU0 (direct IB test)                 CPU1 (job timeout reset)
amdgpu_nve_ring_begin_use()
  atomic_inc(&vinst->submit_cnt[q])
  smp_mb__after_atomic()
  amdgpu_nve_queue_ready() -> true
  (skips vinst->reset_mutex)
                                      nve_v0_5_reset_instance()
                                        lock(&vinst->reset_mutex)
                                        vinst->gated =3D true
                                        cur_state =3D AMD_PG_STATE_GATE
                                        amdgpu_nve_pg_power_switch_off()
                                        nve_v0_5_init_ring_ctx()
  emit IB, update ring_ctx->wptr  <-- races power-off and ring reset

Both nve_v0_5_reset_instance() and nve_v0_5_reset_queue() also re-enable
the lockless fast path (clearing gated or restoring BIT(q) in queues_up)
before calling nve_v0_5_validate_queue(), allowing a concurrent direct IB
submission to mutate the ring during validation.

In addition, neither amdgpu_job_timedout() nor the NVE reset path takes
adev->reset_domain->sem, so a timeout reset can run alongside
amdgpu_debugfs_test_ib_show() or amdgpu_pci_error_detected()
(pci_channel_io_frozen), where drm_sched_wqueue_start() on either side
clears pause_submit and restarts NVE schedulers mid-reset or on a frozen
PCI channel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215184936.2742=
365-1-ruijing.dong@amd.com?part=3D8
