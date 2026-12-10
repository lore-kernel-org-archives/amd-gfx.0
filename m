Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4612606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 19:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IYRnauKk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02C5E112E21;
	Thu, 10 Dec 2026 19:44:01 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 95EF410E542
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 19:43:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F311A605F9;
 Thu, 10 Dec 2026 19:43:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 987491F00936;
 Thu, 10 Dec 2026 19:43:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796931833;
 bh=rclR7XHpQPGLp04w8ujqWbaqsxxmFjuUX898YQ94q4I=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=IYRnauKk3jk0QliTItId1Ld8ba4HDGwplOOX3gIS5Idl7FZ9zEOa6R8Kmtjhi6Sep
 iSuVV+4vd4LM90odsTC73IWLMC5YKpRqKb/pP5deHSNXAGixvTeMaBpfd1+D9ox0Ue
 g/3zQvOWhslI5H+p0tTqfgzdAWqDVD1VLT92NRC+lc5M6sOKvL6ip0vaZyVVNv7xyW
 rDde71OT2eX73akQhYPyFcQgKVkciPwuCdqQSTV9WcJ6hOuKbU/oiFVjeV7CFVsi4i
 o61DveyMmNW9hqCzcM1RD7QpGOqoiukMz2etr9hcAg8nRvy6G/rCWPVgOwS5GLqZv+
 T7cVNprRm8d7w==
Message-ID: <sashiko-outbox-261950@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 8/9] drm/amdgpu: add NVE queue types and context support
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261210192156.2354487-9-ruijing.dong@amd.com>
References: <20261210192156.2354487-1-ruijing.dong@amd.com>
 <20261210192156.2354487-9-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 19:43:53 +0000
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

commit 3ccb6d1396c290b0fb8288a2c079631c7fcef409
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE queue types and context support

This commit enables user-mode context entity creation for the NVE queue
types, adds their engine names to fdinfo, sets the per-engine ring IB
limit and scheduler submission depth, and wires up NVE ring reset
reporting.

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
Can exposing concurrent NVE queues let nve_v0_5_cold_init() wipe an active
peer ring mid-submission?

Each NVE queue type runs on its own drm_gpu_scheduler worker without
cross-ring serialization.  When NVE is power-gated and a wake fails on
queue A, amdgpu_nve_ring_begin_use() drops vinst->reset_mutex and
returns void with vinst->cur_state still AMD_PG_STATE_GATE.

Because amdgpu_ring_alloc() still returns 0, queue A enters
amdgpu_ib_schedule() while a peer queue B can run nve_v0_5_cold_init()
and wipe every active queue's ring state:

CPU0 (queue A)                      CPU1 (queue B)
amdgpu_ring_alloc()
  amdgpu_nve_ring_begin_use()
    lock(reset_mutex)
    set_pg_state(UNGATE) fails
    unlock(reset_mutex)
  returns 0 (cur_state still GATE)
amdgpu_ib_schedule()
  emits frames, advances ring->wptr
                                    amdgpu_nve_ring_begin_use()
                                      lock(reset_mutex)
                                      nve_v0_5_cold_init()
                                        nve_v0_5_init_ring_ctx(qA)
                                          ring->wptr =3D 0  <-- wipes active
                                          amdgpu_ring_clear_ring()
  nve_v0_5_close_frame()
  nve_v0_5_ring_set_wptr()  <-- writes corrupt ring_ctx->wptr

Clearing rb_frame_start_wptr[qA], ring_ctx[qA], ring->wptr, and the ring
buffer mid-submission can trip WARN_ON_ONCE(total_dw > NVE_RB_ALIGN_DW)
in nve_v0_5_close_frame().  Once queue B succeeds and queue A is added
or rung, the corrupted ring and wptr state can wedge or hang NVE.

Even on a successful concurrent wake from full power gate,
amdgpu_ring_alloc() reads ring->wptr and writes ring->wptr_old before
begin_use() acquires vinst->reset_mutex, racing with
nve_v0_5_init_ring_ctx() zeroing those fields across all active queues.

Serializing cold init against peer ring submission (or stopping peer
schedulers before nve_v0_5_cold_init() and letting begin_use() abort
submission on wake error) would avoid the concurrent wipe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210192156.2354=
487-1-ruijing.dong@amd.com?part=3D8
