Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BBA606A325
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 10:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVgBFYuF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 30FEE10F7AC;
	Tue,  1 Dec 2026 10:57:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE54610F7AA
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 10:57:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 04CAD62454;
 Tue,  1 Dec 2026 10:57:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DD1D1F00897;
 Tue,  1 Dec 2026 10:57:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796122647;
 bh=vuECktjKUEYynBtj3zm3eDG/+1ucGbvL9D758czQE2U=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=BVgBFYuFLCXqEqdmYWmFi7bB9TK5qpEZerBpm69jkpZyjSc3ly8z1bAfpterLidbm
 /+hhgBex3Ew6L33SeFfln5OfHy5TpF+Tkh1UDrPlRtb2yz4Eub/oTsNS6iZetIejmw
 IXPEAqXu89YrbTjjlASb0dDDvsH3E9v52j3oweVUolnY963y0j+1JGA4f3xOSrK/3A
 qfq8CSB1JZ87z37gQHwqm+0GnGLzv37AdCx/LnpD6EVRM8W12zQRu07DP8oxCr0PBr
 bCS9InDxyoGtJbAa3sr31D4uA3kdOwgE/ObC6okCBfeGVfwzXXLyt16lXZGtbPh4U3
 G3r9ifen94CPw==
Message-ID: <sashiko-outbox-243105@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC v2 2/4] drm/amdgpu: Cleanup on ring failure
To: "Tvrtko Ursulin" <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261201103953.74817-3-tvrtko.ursulin@igalia.com>
References: <20261201103953.74817-1-tvrtko.ursulin@igalia.com>
 <20261201103953.74817-3-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 10:57:26 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: fence array leak in
  amdgpu_fence_driver_fini_ring()
- [Medium] drm/amdgpu: invalid WB slot 0 free on fence init error in
  amdgpu_ring_init()
--

commit 3860c6ba520690a3a97d15071c514291b18c54d5
Author: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

drm/amdgpu: Cleanup on ring failure

This commit exports amdgpu_fence_driver_fini_ring(), marks unallocated
writeback slots as AMDGPU_RING_WB_INVALID, and calls amdgpu_ring_fini()
on failure in amdgpu_ring_init().

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_fence.c
> index d0a6901532fd6..141bf5503755f 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
> @@ -577,31 +577,43 @@ void amdgpu_fence_driver_isr_toggle(struct amdgpu_d=
evice *adev, bool stop)
>  	}
>  }
> =20
> -void amdgpu_fence_driver_sw_fini(struct amdgpu_device *adev)
> +/**
> + * amdgpu_fence_driver_fini_ring - fini the fence driver
> + * for the requested ring.
> + *
> + * @ring: ring to fini the fence driver on
> + *
> + * Cleanup the fence driver for the requested ring (all asics).
> + */
> +void amdgpu_fence_driver_fini_ring(struct amdgpu_ring *ring)
>  {
> -	unsigned int i, j;
> +	unsigned int i;
> =20
> -	for (i =3D 0; i < AMDGPU_MAX_RINGS; i++) {
> -		struct amdgpu_ring *ring =3D adev->rings[i];
> +	if (!ring || !ring->fence_drv.initialized)
> +		return;
> =20
> -		if (!ring || !ring->fence_drv.initialized)
> -			continue;
> +	/*
> +	 * Notice we check for sched.ops since there's some
> +	 * override on the meaning of sched.ready by amdgpu.
> +	 * The natural check would be sched.ready, which is
> +	 * set as drm_sched_init() finishes...
> +	 */
> +	if (ring->sched.ops)
> +		drm_sched_fini(&ring->sched);
> =20
> -		/*
> -		 * Notice we check for sched.ops since there's some
> -		 * override on the meaning of sched.ready by amdgpu.
> -		 * The natural check would be sched.ready, which is
> -		 * set as drm_sched_init() finishes...
> -		 */
> -		if (ring->sched.ops)
> -			drm_sched_fini(&ring->sched);
> -
> -		for (j =3D 0; j <=3D ring->fence_drv.num_fences_mask; ++j)
> -			dma_fence_put(ring->fence_drv.fences[j]);
> -		kfree(ring->fence_drv.fences);
> -		ring->fence_drv.fences =3D NULL;
> -		ring->fence_drv.initialized =3D false;
> -	}
> +	for (i =3D 0; i <=3D ring->fence_drv.num_fences_mask; ++i)
> +		dma_fence_put(ring->fence_drv.fences[i]);
> +	kfree(ring->fence_drv.fences);
> +	ring->fence_drv.fences =3D NULL;
> +	ring->fence_drv.initialized =3D false;
> +}

[Severity: Medium]
Does checking ring->fence_drv.initialized here leak ring->fence_drv.fences?

amdgpu_fence_driver_init_ring() allocates ring->fence_drv.fences with
ring->fence_drv.initialized set to false, and initialized is only set to
true later by amdgpu_fence_driver_start_ring() (which is never called for
AMDGPU_RING_TYPE_CPER rings).  If any of the five amdgpu_wb_get() calls in
amdgpu_ring_init() fails, or when a CPER ring is torn down,
amdgpu_fence_driver_fini_ring() returns early without freeing
ring->fence_drv.fences, and amdgpu_ring_fini() then clears
ring->adev->rings[ring->idx] and ring->adev.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_ring.c
> index 71cabb884ac20..2a2b4c39c2892 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> @@ -246,34 +246,40 @@ int amdgpu_ring_init(struct amdgpu_device *adev, st=
ruct amdgpu_ring *ring,
>  			return r;
>  	}
> =20
> +	ring->rptr_offs =3D AMDGPU_RING_WB_INVALID;
> +	ring->wptr_offs =3D AMDGPU_RING_WB_INVALID;
> +	ring->fence_offs =3D AMDGPU_RING_WB_INVALID;
> +	ring->trail_fence_offs =3D AMDGPU_RING_WB_INVALID;
> +	ring->cond_exe_offs =3D AMDGPU_RING_WB_INVALID;

[Severity: Medium]
Can an error return from amdgpu_fence_driver_init_ring() right above this
cause amdgpu_ring_fini() to free writeback slot 0 five times?

Before calling amdgpu_fence_driver_init_ring(), amdgpu_ring_init() has
already set ring->adev and adev->rings[ring->idx]:

drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c:amdgpu_ring_init() {
	if (ring->adev =3D=3D NULL) {
		if (adev->num_rings >=3D AMDGPU_MAX_RINGS)
			return -EINVAL;

		ring->adev =3D adev;
		...
		ring->idx =3D adev->num_rings++;
		adev->rings[ring->idx] =3D ring;

		r =3D amdgpu_fence_driver_init_ring(ring);
		if (r)
			return r;
	}
}

If amdgpu_fence_driver_init_ring() fails, the five writeback offsets are
left at 0 rather than AMDGPU_RING_WB_INVALID, so a subsequent
amdgpu_ring_fini() during teardown (for example via amdgpu_cper_fini())
passes the ring->adev and adev->rings[ring->idx] check and calls
amdgpu_wb_free(ring->adev, 0) for each of the five offsets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201103953.7481=
7-1-tvrtko.ursulin@igalia.com?part=3D2
