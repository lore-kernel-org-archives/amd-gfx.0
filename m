Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8653606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 20:37:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yvr75YEG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7919810EB24;
	Sun, 13 Dec 2026 20:37:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E976410EB24
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 20:37:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D1BFD4062F;
 Sun, 13 Dec 2026 20:37:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A10C51F00936;
 Sun, 13 Dec 2026 20:37:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797194257;
 bh=QFzMMswfI+15gY1SGHq+AqngrpiYbWy0jg4KL3LwPm8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Yvr75YEGuyf2/C6zZaAAMOMMF+FSV4+RsWyfJwvCvak989o5yZ0wMvunYER5j2xXj
 05LffvK3wwa3fEM+iJ/UXYlbkTFZSuDGP1+riLBeAzaJBYv59oTBTenikfxUFQTAXT
 vvA78AfbB8eiK4WvnaxhGDsG4N9CvZyGnrksCtAFJCb+mZ37d+UPdzAPJFRDJEZ5z+
 2R7Wtlqbb9gP/UesBUsObyg0p3NRMklMaPtM4Tj3qmr7kLrUO6Jpfoc17Tn8Ng4R5Z
 QBAmhjXFa8ak/ZY4fbZL/wv8JC7JT+Y2/zxnwXb/4DE/9G4iKmcQ8yoScHR8/9XgQU
 sF0W8X+JXXxbA==
Message-ID: <sashiko-outbox-267222@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 8/9] drm/amdgpu: add NVE queue types and context support
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261213202243.2872267-9-ruijing.dong@amd.com>
References: <20261213202243.2872267-1-ruijing.dong@amd.com>
 <20261213202243.2872267-9-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 20:37:37 +0000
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

commit 7262d2a2bc44a564b94c438da6073e3524db6a68
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE queue types and context support

This commit registers one context entity per NVE queue type, adds NVE
engine names to fdinfo, configures the NVE ring IB limit and scheduler
submission depth, and wires up NVE ring reset support.

[ ... ]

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
Can a cold wake in nve_v0_5_cold_init() race with concurrent submission on
a peer NVE ring and corrupt ring_ctx and ring state?

Exposing all NVE queues via amdgpu_ctx_num_entities[] lets independent
scheduler workers submit to peer NVE rings concurrently, and setting
sched_hw_submission =3D 4 allows a second job to dispatch on a queue before
a failed job times out:

CPU0 (queue A)                      CPU1 (queue B)
amdgpu_ring_alloc()
  amdgpu_nve_ring_begin_use()
    set_pg_state(..., UNGATE, ...)
      -> fails, cur_state is GATE
    unlock(&vinst->reset_mutex)
  returns 0
amdgpu_ib_schedule()
  emitting frame on ring A
                                    amdgpu_nve_ring_begin_use()
                                      lock(&vinst->reset_mutex)
                                      nve_v0_5_cold_init()
                                        nve_v0_5_init_ring_ctx(vinst, A)
                                          <-- wipes ring_ctx, wptr, ring
  nve_v0_5_close_frame()
    WARN_ON_ONCE(total_dw > ...)
  nve_v0_5_ring_set_wptr()
    ring_ctx[A]->wptr =3D ...
                                      cur_state =3D AMD_PG_STATE_UNGATE
                                      unlock(&vinst->reset_mutex)
job A2: nve_v0_5_set_pg_state_full()
  cur_state =3D=3D UNGATE
    nve_v0_5_start()
      nve_add_queue(vinst, A, 0)    <-- hands corrupted ring_ctx to firmware

Because amdgpu_nve_ring_begin_use() returns void and drops reset_mutex on
power-on failure, job A1 proceeds into amdgpu_ib_schedule() while queue B
runs nve_v0_5_cold_init() without stopping peer schedulers.  This wipes
rb_frame_start_wptr, ring_ctx, ring->wptr, and the ring buffer mid-frame.

Job A1 then writes a non-zero ring_ctx->wptr in nve_v0_5_ring_set_wptr()
before checking cur_state.  Once queue B sets cur_state to
AMD_PG_STATE_UNGATE, job A2 skips nve_v0_5_cold_init() and passes that
corrupted ring_ctx directly to firmware via nve_add_queue(), which can
wedge NVE before any timeout reset runs.

Even on a normal cold wake without errors, amdgpu_ring_alloc() reads
ring->wptr and writes ring->wptr_old before begin_use() takes
vinst->reset_mutex, racing with nve_v0_5_init_ring_ctx() zeroing those
fields.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213202243.2872=
267-1-ruijing.dong@amd.com?part=3D8
