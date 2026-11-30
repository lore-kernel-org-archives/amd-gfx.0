Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DD1606A320
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 16:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KMn4Yqxv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 15D6910F235;
	Mon, 30 Nov 2026 16:28:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6BD0510F235
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 16:28:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4A3E443B21;
 Mon, 30 Nov 2026 16:28:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCE161F00899;
 Mon, 30 Nov 2026 16:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796056111;
 bh=QK2w3TjDdbJHy1/C/WhLoBsYCCo6HO2YdN4+ske4h+Y=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=KMn4YqxvzSi1pPjno3xmIkVj9OxjY/tXeawoy8Rt/b05l1fP1GKQs2+urGbfX6Ni/
 gRNlUVJZuOHxIX26qMpxNH9LOq4D0URS0B3oTWp8G243BIG0fw2uI2U9//tDkit5vv
 zZF4mUgZhsecRN4FpP6hRIdTUf7KGTGA1gOOPqZ1HcTFfx9Qztr+nJ+bHEXa/8rk4v
 Z4f1/33jkrarKSpH3VJUt0yyJVBLIitgEi4B1rKb93mgphG6SZ2oR5WDfMHTFNQJDf
 QwZmzZxVPFnpFHn72vaF7alGO5iCq3nzbJA2ZWNOb3fSagayt+oT8nLFRugTdtt1ti
 ve4g/bgQgwhyw==
Message-ID: <sashiko-outbox-241582@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 3/4] drm/amdgpu: Unconfuse amdgpu_ring_init()
To: "Tvrtko Ursulin" <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261130161016.64542-4-tvrtko.ursulin@igalia.com>
References: <20261130161016.64542-1-tvrtko.ursulin@igalia.com>
 <20261130161016.64542-4-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 16:28:31 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/amdgpu: leak of ring->fence_drv.fences on
  amdgpu_ring_init() failure
- [Medium] drm/amdgpu: stale ring->adev allows repeated
  amdgpu_ring_fini() teardown
- [Medium] drm/amdgpu: amdgpu_ring_fini() frees WB slot 0 on partial WB
  init failure
- [Medium] drm/amdgpu: amdgpu_ring_init() returns 0 when ring_backup
  alloc fails
--

commit 30b04e0d84c8a20af2bf83c53f41bd8a634cd709
Author: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

drm/amdgpu: Unconfuse amdgpu_ring_init()

This commit removes the ring->adev =3D=3D NULL check in amdgpu_ring_init() =
and
defers registering the ring in adev->rings[] until initialization
succeeds.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_ring.c
> index 92eb00fdc2a15..2a96cb7d891b5 100644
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
> @@ -230,21 +233,13 @@ int amdgpu_ring_init(struct amdgpu_device *adev, st=
ruct amdgpu_ring *ring,
>  	else if (ring =3D=3D &adev->sdma.instance[0].page)
>  		sched_hw_submission =3D 256;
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
> @@ -361,6 +356,9 @@ int amdgpu_ring_init(struct amdgpu_device *adev, stru=
ct amdgpu_ring *ring,
>  		gpu_sched->sched[gpu_sched->num_scheds++] =3D &ring->sched;
>  	}
> =20
> +	ring->idx =3D adev->num_rings++;
> +	adev->rings[ring->idx] =3D ring;
> +
>  	return 0;
> =20
>  err:

[Severity: Medium]
Does deferring adev->rings[ring->idx] =3D ring leak ring->fence_drv.fences
when amdgpu_ring_init() fails after amdgpu_fence_driver_init_ring()?

amdgpu_fence_driver_init_ring() allocates ring->fence_drv.fences, which is
only freed by amdgpu_fence_driver_sw_fini() while iterating over
adev->rings[].  Because a ring that fails at a later step (such as
amdgpu_bo_create_kernel()) is no longer added to adev->rings[], and
amdgpu_ring_fini() does not free ring->fence_drv.fences, that allocation
is leaked on error unwind.

[Severity: Medium]
Also in amdgpu_ring_init(), commit "drm/amdgpu: Cleanup on ring failure"
in this series changed the error paths to jump to err: and call
amdgpu_ring_fini().  Can a failure in one of the five amdgpu_wb_get()
calls free active writeback slot 0?

The first slot allocated by amdgpu_wb_get() has bit index 0 in
adev->wb.used and offset 0.  When an amdgpu_wb_get() call in
amdgpu_ring_init() fails, any remaining unallocated offset fields in ring
are still 0, and amdgpu_ring_fini() passes all five offsets to
amdgpu_wb_free(), which shifts 0 >> 3 and clears bit 0 of adev->wb.used.

[Severity: Medium]
Similarly in the err: path added by commit "drm/amdgpu: Cleanup on ring
failure", does amdgpu_ring_init() return 0 when kvzalloc() for
ring->ring_backup fails?

drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c:amdgpu_ring_init() {
    ...
	if (!ring->ring_backup) {
		ring->ring_backup =3D kvzalloc(ring->ring_size, GFP_KERNEL);
		if (!ring->ring_backup)
			goto err;
	}
    ...
err:
	amdgpu_ring_fini(ring);
	return r;
}

At that point r holds 0 from the preceding amdgpu_fence_driver_start_ring()
or amdgpu_wb_get() call, so jumping to err tears down the ring and returns
0 to the caller with ring->ring_obj and ring->ring left NULL.

> @@ -378,8 +376,7 @@ int amdgpu_ring_init(struct amdgpu_device *adev, stru=
ct amdgpu_ring *ring,
>  void amdgpu_ring_fini(struct amdgpu_ring *ring)
>  {
> =20
> -	/* Not to finish a ring which is not initialized */
> -	if (!(ring->adev) || !(ring->adev->rings[ring->idx]))
> +	if (!ring->adev)
>  		return;
> =20
>  	ring->sched.ready =3D false;

[Severity: Medium]
If ring->adev is neither cleared in amdgpu_ring_fini() nor rolled back
when amdgpu_fence_driver_init_ring() fails, can a subsequent
amdgpu_ring_fini() call during device teardown run on an uninitialized or
already finalized ring?

For example, amdgpu_device_ip_fini() unconditionally calls
amdgpu_cper_fini() -> amdgpu_ring_fini(&adev->cper.ring_buf).  If
amdgpu_ring_init() failed, ring->adev remains non-NULL and the second
amdgpu_ring_fini() call will re-run teardown and pass unallocated (0) or
already freed writeback offsets to amdgpu_wb_free().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130161016.6454=
2-1-tvrtko.ursulin@igalia.com?part=3D3
