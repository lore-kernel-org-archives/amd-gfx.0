Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 360FD606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 13:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NO9KDBRs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CF0F610E18C;
	Sun, 13 Dec 2026 13:29:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C45BB10E18C
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 13:29:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9F751605F4;
 Sun, 13 Dec 2026 13:29:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 426051F00936;
 Sun, 13 Dec 2026 13:29:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797168573;
 bh=dFOXaNWJjp9qvalC5bVG6BpC+zZmjKE6GM0uGNKzfGg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=NO9KDBRsXNXM62o2ud+5e6sXj3qdNuvaLL1B/K09jBUSZIA2pn5KgewDO6RXFfYuB
 1+MSszwf//fLsQPxaDjDi8ljs8s5BeKie3+thzvzJUwjx5O2BFEkfz7Wiro3JJCmQW
 fJ6DShzfb3WmHY5uIrGzEOPHh4Ibqxa2XoGKJIURZ3F4mZnbTI2/daHKFvCEMyQ5kT
 W8ZlRxfXXqwI+ZX+A1VC9hZiv7kuAIvp0Qydc01De2hcJh3YaUtOQtrBcU/g3XPJVa
 8IqvyMu1mIl0k9Yqlesybk0Hiyd+KPDW5BgKCONyum7QnOdPEn7swj6P3PUA+zmZf2
 jsXvaoCuuL/Gg==
Message-ID: <sashiko-outbox-266817@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 8/9] drm/amdgpu: add NVE queue types and context support
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261211183129.3936196-9-ruijing.dong@amd.com>
References: <20261211183129.3936196-1-ruijing.dong@amd.com>
 <20261211183129.3936196-9-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 13:29:32 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: NVE cold wake in nve_v0_5_cold_init() races peer
  ring submission
--

commit 46a27915518833649d86eb38d951e0b74b4213d5
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE queue types and context support

This commit registers context entities, fdinfo engine names, IB limits,
scheduler submission depth, and reset-type checks for the NVE queue types.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_ctx.c
> index 415f23aa08a0c..c55f0a98624eb 100644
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
> =20
>  bool amdgpu_ctx_priority_is_valid(int32_t ctx_prio)

[Severity: Medium]
Can exposing all NVE queue types to concurrent user-mode submission allow
nve_v0_5_cold_init() on one queue to wipe a peer queue's ring state
mid-submission?

Each NVE ring has its own drm_gpu_scheduler worker with no cross-ring
serialization.  When NVE is gated and set_pg_state() fails for queue A in
amdgpu_nve_ring_begin_use(), vinst->reset_mutex is dropped with cur_state
still AMD_PG_STATE_GATE and amdgpu_ring_alloc() still returns 0.

Queue A then emits into its ring while a peer queue B can run
nve_v0_5_cold_init() and reset every active queue's ring context and
buffer:

CPU0 (queue A)                     CPU1 (queue B)
amdgpu_ring_alloc()
  amdgpu_nve_ring_begin_use()
    lock(reset_mutex)
    set_pg_state() fails
    unlock(reset_mutex)
  returns 0
amdgpu_ib_schedule()
  writes ring buffer / wptr
                                   amdgpu_nve_ring_begin_use()
                                     lock(reset_mutex)
                                     nve_v0_5_cold_init()
                                       nve_v0_5_init_ring_ctx(qA)
                                         zeros ring_ctx, wptr, ring
  nve_v0_5_close_frame()  <-- bogus frame length
  nve_v0_5_ring_set_wptr()  <-- writes non-zero ring_ctx->wptr
                                     cur_state =3D AMD_PG_STATE_UNGATE
                                     unlock(reset_mutex)
next job on queue A:
  nve_v0_5_set_pg_state_full()
    nve_add_queue()  <-- hands corrupted ring_ctx to firmware

Zeroing ring->wptr or rb_frame_start_wptr mid-frame can trigger
WARN_ON_ONCE(total_dw > NVE_RB_ALIGN_DW) in nve_v0_5_close_frame() and
leave a corrupted non-zero ring_ctx->wptr, which nve_v0_5_ring_set_wptr()
writes before checking cur_state.

Once queue B sets cur_state to AMD_PG_STATE_UNGATE, a second job on
queue A (allowed by sched_hw_submission =3D 4) skips nve_v0_5_cold_init()
and passes that corrupted ring_ctx to firmware via nve_add_queue(),
wedging NVE.

Even on the normal cold-wake path, amdgpu_ring_alloc() reads ring->wptr
and writes ring->wptr_old before begin_use() acquires vinst->reset_mutex,
creating a data race with nve_v0_5_init_ring_ctx() zeroing those fields.

Reinitializing a queue's ring context before nve_add_queue() (or failing
ring submission when begin_use() cannot power on NVE) would avoid handing
a corrupted ring to firmware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211183129.3936=
196-1-ruijing.dong@amd.com?part=3D8
