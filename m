Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A74606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 16:32:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGru1E1a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A141F10E04D;
	Mon, 30 Nov 2026 16:32:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8FCF210F281
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 16:32:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8F5306221C;
 Mon, 30 Nov 2026 16:32:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF08B1F00897;
 Mon, 30 Nov 2026 16:32:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796056352;
 bh=usXcYjMqlXu+BRWX+DRXQFD/ThewZG4tuTq9XS7SBdE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=dGru1E1akC/3B0dpWSuAP/Zu8Uci3xw6X5i6505YzwUtyzI2upBAXASRJH+yggW1j
 BrlJhlAU0ssEgLe0fO5J+Q3wUc+B69vJT1OkgWF8zLZQVD/ZDqpwe4hlV+L5qI3cLY
 J22NGGOP3pTaSPRoblkO/Yj0XGEW0TTVmpinguQ6Z7zJlj7PrU0pDyEYWCRTgtxJ2J
 gG7miCrzGOPG9FvYsEigre2HkBQTVznmx6Ge+JnuvpC24KiEdyAke25tbDtRhzuvrT
 pf3l6hwOkWPxu9UbyjxZs/O9lVsOwHUgZ1uwau2a8tq2g5urRMZDOmpb0+ZtLOU2Dk
 cmyILftF/MwdA==
Message-ID: <sashiko-outbox-241584@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 2/4] drm/amdgpu: Cleanup on ring failure
To: "Tvrtko Ursulin" <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261130161016.64542-3-tvrtko.ursulin@igalia.com>
References: <20261130161016.64542-1-tvrtko.ursulin@igalia.com>
 <20261130161016.64542-3-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 16:32:32 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/amdgpu: amdgpu_ring_init() returns 0 on ring_backup alloc
  failure
- [Medium] drm/amdgpu: amdgpu_ring_fini() frees WB slot 0 and
  double-frees WB slots
- [Medium] drm/amdgpu: incomplete fence_drv cleanup on error in
  amdgpu_ring_init()
--

commit 52137188f323e99fb1cb2c51c462dcc3580d61b7
Author: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

drm/amdgpu: Cleanup on ring failure

This commit calls amdgpu_ring_fini() on the error path of
amdgpu_ring_init() to clean up partially constructed rings, and clears
ring->ring_obj in amdgpu_ring_fini().

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_ring.c
> index 71cabb884ac20..92eb00fdc2a15 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> @@ -249,31 +249,31 @@ int amdgpu_ring_init(struct amdgpu_device *adev, st=
ruct amdgpu_ring *ring,
>  	r =3D amdgpu_wb_get(adev, &ring->rptr_offs);
>  	if (r) {
>  		dev_err(adev->dev, "(%d) ring rptr_offs wb alloc failed\n", r);
> -		return r;
> +		goto err;
>  	}
> =20
>  	r =3D amdgpu_wb_get(adev, &ring->wptr_offs);
>  	if (r) {
>  		dev_err(adev->dev, "(%d) ring wptr_offs wb alloc failed\n", r);
> -		return r;
> +		goto err;
>  	}
> =20
>  	r =3D amdgpu_wb_get(adev, &ring->fence_offs);
>  	if (r) {
>  		dev_err(adev->dev, "(%d) ring fence_offs wb alloc failed\n", r);
> -		return r;
> +		goto err;
>  	}
> =20
>  	r =3D amdgpu_wb_get(adev, &ring->trail_fence_offs);
>  	if (r) {
>  		dev_err(adev->dev, "(%d) ring trail_fence_offs wb alloc failed\n", r);
> -		return r;
> +		goto err;
>  	}
> =20
>  	r =3D amdgpu_wb_get(adev, &ring->cond_exe_offs);
>  	if (r) {
>  		dev_err(adev->dev, "(%d) ring cond_exec_polling wb alloc failed\n", r);
> -		return r;
> +		goto err;
>  	}

[Severity: Medium]
Can jumping to err when one of the amdgpu_wb_get() calls fails free
writeback slot 0 out from under its owner, and double free all five slots
when amdgpu_ring_fini() is called again during teardown?

Slot 0 in adev->wb.used is a valid writeback slot with offset 0, so when
amdgpu_ring_fini() calls amdgpu_wb_free() on all five offsets, any offset
that was not yet allocated is still 0 and clears bit 0 of adev->wb.used.
Also, amdgpu_ring_fini() does not clear ring->adev or
ring->adev->rings[ring->idx], so a later teardown call such as
amdgpu_cper_fini() -> amdgpu_ring_fini() will run a second time and free
all five writeback offsets again.

[ ... ]

> @@ -333,7 +333,7 @@ int amdgpu_ring_init(struct amdgpu_device *adev, stru=
ct amdgpu_ring *ring,
>  	if (!ring->ring_backup) {
>  		ring->ring_backup =3D kvzalloc(ring->ring_size, GFP_KERNEL);
>  		if (!ring->ring_backup)
> -			return -ENOMEM;
> +			goto err;
>  	}

[Severity: High]
Does amdgpu_ring_init() return 0 when allocating ring->ring_backup fails?
At this point r holds 0 from the preceding call, so jumping to err tears
down the ring via amdgpu_ring_fini() and returns success to the caller,
leading to a NULL pointer dereference when commands are emitted to
ring->ring.

> =20
>  	/* Allocate ring buffer */
> @@ -344,11 +344,9 @@ int amdgpu_ring_init(struct amdgpu_device *adev, str=
uct amdgpu_ring *ring,
>  					    &ring->ring_obj,
>  					    &ring->gpu_addr,
>  					    (void **)&ring->ring);
> -		if (r) {
> -			dev_err(adev->dev, "(%d) ring create failed\n", r);
> -			kvfree(ring->ring_backup);
> -			return r;
> -		}
> +		if (r)
> +			goto err;
> +
>  		amdgpu_ring_clear_ring(ring);
>  	}
> =20
> @@ -364,6 +362,10 @@ int amdgpu_ring_init(struct amdgpu_device *adev, str=
uct amdgpu_ring *ring,
>  	}
> =20
>  	return 0;
> +
> +err:
> +	amdgpu_ring_fini(ring);
> +	return r;
>  }

[Severity: Medium]
Does the err path leave ring->fence_drv uncleaned when amdgpu_ring_init()
fails after amdgpu_fence_driver_init_ring()?

amdgpu_ring_fini() does not free ring->fence_drv.fences or reset
ring->fence_drv.initialized.  If amdgpu_ring_init() fails before
amdgpu_fence_driver_start_ring() (or after commit "drm/amdgpu: Unconfuse
amdgpu_ring_init()" moves the adev->rings[ring->idx] assignment to the end
of the function), amdgpu_fence_driver_sw_fini() skips the ring and leaks
ring->fence_drv.fences; if it fails after amdgpu_fence_driver_start_ring()
in this commit, the ring remains in adev->rings[] with
fence_drv.initialized set and fence_drv.cpu_addr pointing to the freed
ring->fence_offs writeback slot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130161016.6454=
2-1-tvrtko.ursulin@igalia.com?part=3D2
