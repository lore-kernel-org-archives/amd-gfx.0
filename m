Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F59606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 15:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlaBaDWU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1166610FA74;
	Tue,  1 Dec 2026 15:57:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 051BA10E9C7
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 15:57:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 728A6443E8;
 Tue,  1 Dec 2026 15:57:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8C9A1F00899;
 Tue,  1 Dec 2026 15:57:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796140644;
 bh=sw69DH6d9g7NsMya/8A9Twa0KA9g04LW2bbCEVpRbzI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=OlaBaDWUwztqfwqwXsgSU+8WR0YXgnnthVszjrccdy8+3Xnw51wQV3Sc33xvXQf6z
 HB2NznTc41YNCgYcP67vtCSF74cPDH0GhJdtLns5Wn5n9NnIKH2dkfuQ0RLO5l1UK2
 mZWMtpVm1ePCU1lWyCyn/cjZV9wJqjPCVrzoTsg+7j4P+5JFMI6CtIM9Tnhr+FLCcG
 GZ2G8Hw+ERPEm7gl4ws4s+tIEDvicfOAZnwDR/RtxFX8bdCpKRvy89TSocYbcW1Dkn
 1U6KCnvZwAwa87/PucTRDyF9oK16/JKzFq/vpsfV2khSTl5zCCyPhgFkCqV8xbx2BB
 ERORoZxGUAtQA==
Message-ID: <sashiko-outbox-243629@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC v3 3/4] drm/amdgpu: Unconfuse amdgpu_ring_init()
To: "Tvrtko Ursulin" <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261201154232.78320-4-tvrtko.ursulin@igalia.com>
References: <20261201154232.78320-1-tvrtko.ursulin@igalia.com>
 <20261201154232.78320-4-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 15:57:23 +0000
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
- [High] drm/amdgpu: double ring fence teardown in amdgpu_ring_fini()
- [Medium] drm/amdgpu: NULL deref in amdgpu_ring_fini() if fence init
  fails
--

commit 01d7af74f5af72b7ed3ce08e92b4f64ab719695b
Author: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

drm/amdgpu: Unconfuse amdgpu_ring_init()

This commit removes the ring->adev =3D=3D NULL check in amdgpu_ring_init(),
defers publishing the ring in adev->rings[] until initialization succeeds,
and simplifies the initialization guard and cleanup in amdgpu_ring_fini().

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_ring.c
> index 999b9fe72f63c..aacad6c823e74 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> @@ -217,6 +217,9 @@ int amdgpu_ring_init(struct amdgpu_device *adev, stru=
ct amdgpu_ring *ring,
>  	unsigned int max_ibs_dw;
>  	int r;
> =20
> +	if (adev->num_rings >=3D AMDGPU_MAX_RINGS)
> +		return -EINVAL;
> +
>  	/* Set the hw submission limit higher for KIQ because
>  	 * it's used for a number of gfx/compute tasks by both
>  	 * KFD and KGD which may have outstanding fences and
> @@ -236,21 +239,13 @@ int amdgpu_ring_init(struct amdgpu_device *adev, st=
ruct amdgpu_ring *ring,
>  	ring->trail_fence_offs =3D AMDGPU_RING_WB_INVALID;
>  	ring->cond_exe_offs =3D AMDGPU_RING_WB_INVALID;
> =20
> -	if (ring->adev =3D=3D NULL) {
> -		if (adev->num_rings >=3D AMDGPU_MAX_RINGS)
> -			return -EINVAL;
> -
> -		ring->adev =3D adev;
> -		ring->num_hw_submission =3D sched_hw_submission;
> -		ring->sched_score =3D sched_score;
> -
> -		ring->idx =3D adev->num_rings++;
> -		adev->rings[ring->idx] =3D ring;
> +	ring->adev =3D adev;
> +	ring->num_hw_submission =3D sched_hw_submission;
> +	ring->sched_score =3D sched_score;
> =20
> -		r =3D amdgpu_fence_driver_init_ring(ring);
> -		if (r)
> -			return r;
> -	}
> +	r =3D amdgpu_fence_driver_init_ring(ring);
> +	if (r)
> +		return r;
> =20
>  	r =3D amdgpu_wb_get(adev, &ring->rptr_offs);
>  	if (r) {

[ ... ]

> @@ -386,8 +384,7 @@ int amdgpu_ring_init(struct amdgpu_device *adev, stru=
ct amdgpu_ring *ring,
>  void amdgpu_ring_fini(struct amdgpu_ring *ring)
>  {
> =20
> -	/* Not to finish a ring which is not initialized */
> -	if (!(ring->adev) || !(ring->adev->rings[ring->idx]))
> +	if (!ring->adev)
>  		return;

[Severity: Medium]
Can amdgpu_ring_fini() dereference a NULL ring->fence_drv.fences pointer if
amdgpu_fence_driver_init_ring() fails with -ENOMEM?

In amdgpu_fence_driver_init_ring(), ring->fence_drv.num_fences_mask is set
to a non-zero mask before allocating ring->fence_drv.fences.  When that
allocation fails, amdgpu_ring_init() returns early with ring->adev still set
and ring->fence_drv.fences =3D=3D NULL.  Because amdgpu_ring_fini() now che=
cks
only !ring->adev, a later teardown call (such as amdgpu_device_ip_fini() ->
amdgpu_cper_fini() -> amdgpu_ring_fini()) enters
amdgpu_fence_driver_fini_ring() and loops up to num_fences_mask,
dereferencing ring->fence_drv.fences[0].

>  	ring->sched.ready =3D false;
> @@ -417,7 +414,6 @@ void amdgpu_ring_fini(struct amdgpu_ring *ring)
>  	dma_fence_put(ring->vmid_wait);
>  	ring->vmid_wait =3D NULL;
>  	ring->me =3D 0;
> -	ring->adev->rings[ring->idx] =3D NULL;
>  	ring->adev =3D NULL;
>  }

[Severity: High]
Does leaving ring->adev->rings[ring->idx] populated cause
amdgpu_fence_driver_fini_ring() to run a second time on every ring during
device teardown?

In amdgpu_device_fini_sw(), amdgpu_device_ip_fini() calls each IP block's
sw_fini callback, which invokes amdgpu_ring_fini() ->
amdgpu_fence_driver_fini_ring(ring).  That destroys ring->sched via
drm_sched_fini() and frees ring->fence_drv.fences, setting it to NULL while
leaving ring->fence_drv.num_fences_mask non-zero.

Immediately after amdgpu_device_ip_fini(), amdgpu_device_fini_sw() calls
amdgpu_fence_driver_sw_fini(), which walks adev->rings[] and calls
amdgpu_fence_driver_fini_ring() again on every non-NULL entry, calling
drm_sched_fini() a second time and dereferencing NULL at
ring->fence_drv.fences[i]:

drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c:amdgpu_fence_driver_fini_ring() {
    ...
	if (ring->sched.ops)
		drm_sched_fini(&ring->sched);

	for (i =3D 0; i <=3D ring->fence_drv.num_fences_mask; ++i)
		dma_fence_put(ring->fence_drv.fences[i]);
	kfree(ring->fence_drv.fences);
	ring->fence_drv.fences =3D NULL;
    ...
}

Since amdgpu_ring_init() can also jump to err and call amdgpu_ring_fini()
before ring->idx is assigned, amdgpu_ring_fini() could clear the slot only
when ring->adev->rings[ring->idx] =3D=3D ring.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201154232.7832=
0-1-tvrtko.ursulin@igalia.com?part=3D3
