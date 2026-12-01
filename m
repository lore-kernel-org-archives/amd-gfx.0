Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 156E3606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 11:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mc+NESk7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD31510E117;
	Tue,  1 Dec 2026 11:01:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5332410F7C3
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 11:01:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AC16061D8B;
 Tue,  1 Dec 2026 11:01:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CE7E1F000C1;
 Tue,  1 Dec 2026 11:01:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796122906;
 bh=G/AMil0GtqtJDz3mkX7igjQf6jlXxXXXHyKKmFjSfx4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Mc+NESk7mF5ZkGdMFifw+VhPg1qk4flBQEJ6tjoUgnYAu99rlF2WWeRKnJveCU72j
 rCMaW5IAMjbEtjB+MkuzNnyMfR1tl6GbkqzXKxuT5EkBTY+2dwehrOvxSwd4oRgUjT
 TfapMbVsXVT8a/sk2ukv6L1P+FlOA6pRpvzl4HgYoW54YuaH1yKjVinRA3xG2QKMoO
 eSZc+N9wbFI2HERjBer2FV7so0g4YN2NlcFW9QoENQG3B3UVtoQMlETAFEL1BfnJzS
 TvXvuTz+ZRvhceKTE37GaujDlppP6K9SaLrs3UQbTvzZQXbMuwGEL4Ek19xzvIGWuT
 eD/mPK6rC675Q==
Message-ID: <sashiko-outbox-243111@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC v2 3/4] drm/amdgpu: Unconfuse amdgpu_ring_init()
To: "Tvrtko Ursulin" <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261201103953.74817-4-tvrtko.ursulin@igalia.com>
References: <20261201103953.74817-1-tvrtko.ursulin@igalia.com>
 <20261201103953.74817-4-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 11:01:45 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: invalid writeback slot 0 free after
  amdgpu_ring_init() failure
--

commit 2f4b28cebbd5fafa9eaae6b7dedcf51f49d518ac
Author: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

drm/amdgpu: Unconfuse amdgpu_ring_init()

This commit removes the ring->adev =3D=3D NULL check in amdgpu_ring_init() =
and
defers registering the ring in adev->rings[] until initialization succeeds.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_ring.c
> index 2a2b4c39c2892..f82352078646b 100644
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
>  	ring->rptr_offs =3D AMDGPU_RING_WB_INVALID;
>  	ring->wptr_offs =3D AMDGPU_RING_WB_INVALID;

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
Can this free writeback slot 0 belonging to another ring when
amdgpu_fence_driver_init_ring() fails?

If amdgpu_fence_driver_init_ring() returns an error, amdgpu_ring_init()
returns early with ring->adev set and the five writeback offsets
(rptr_offs, wptr_offs, fence_offs, trail_fence_offs, and cond_exe_offs)
still zero-initialized rather than set to AMDGPU_RING_WB_INVALID.  When
teardown later calls amdgpu_ring_fini() (for example via
amdgpu_device_ip_fini() -> amdgpu_cper_fini()), it now passes the
!ring->adev check and calls amdgpu_wb_free(ring->adev, 0) for each offset.

Resetting ring->adev =3D NULL before returning on
amdgpu_fence_driver_init_ring() failure would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201103953.7481=
7-1-tvrtko.ursulin@igalia.com?part=3D3
