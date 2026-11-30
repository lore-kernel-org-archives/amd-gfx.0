Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C0F5606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 16:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8hBp349
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D011910E909;
	Mon, 30 Nov 2026 16:27:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1337710E909
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 16:27:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 893624060A;
 Mon, 30 Nov 2026 16:27:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 591891F00898;
 Mon, 30 Nov 2026 16:27:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796056020;
 bh=uyswOcRvL91sCMZT6Zhcl5F5Ep6XshOfph0THcBMVrs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=C8hBp349bzeFsb3alv2hifTFfsVJO/P7jbwV1m+62CzSyUWQO1TNgksrCTNb9zFe/
 9FRrzVn2ELZrMV2P4yAjDCnAiNhy/b+sK702WVtgPXdTfY1adsPae+4c0MhIrVW/d5
 BQ0m/3/bON/8Pn1k9MJrj3TkFutNcWeqCXGcrEti+WWVeQ5sxF3L45/mc3tkuX1DXq
 k9rWWPJdbQQh2HN9g4ab2WQUa96dQ7UYBlMDC7XEVfr0ezgfCMTu+D8vAqipuHaeRW
 UJP656APTq/+O3SnqD4OUc63SoUXMnCxt4p5zSFqlqFqq3a81IqDgVW4g4hiO++qsQ
 Ja4I0fIsLkpWw==
Message-ID: <sashiko-outbox-241580@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 4/4] drm/amdgpu: Use high priority scheduler workqueue for
 high priority rings
To: "Tvrtko Ursulin" <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261130161016.64542-5-tvrtko.ursulin@igalia.com>
References: <20261130161016.64542-1-tvrtko.ursulin@igalia.com>
 <20261130161016.64542-5-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 16:26:59 +0000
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
- [Medium] drm/amdgpu: sched_wq workqueue leak when drm_sched_init() is
  not called
- [Medium] drm/amdgpu: leak of ring->fence_drv.fences on
  amdgpu_ring_init() failure
--

commit 9a9b2f95cd45c2fb7c2ee758afeb1983b998825f
Author: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

drm/amdgpu: Use high priority scheduler workqueue for high priority rings

This commit allocates a dedicated ordered submit workqueue per ring in
amdgpu_ring_init() (using WQ_HIGHPRI for high-priority rings), passes it to
drm_sched_init(), and destroys it in amdgpu_fence_driver_sw_fini().

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_fence.c
> index d0a6901532fd6..1984e31627bbc 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
> @@ -593,8 +593,10 @@ void amdgpu_fence_driver_sw_fini(struct amdgpu_devic=
e *adev)
>  		 * The natural check would be sched.ready, which is
>  		 * set as drm_sched_init() finishes...
>  		 */
> -		if (ring->sched.ops)
> +		if (ring->sched.ops) {
>  			drm_sched_fini(&ring->sched);
> +			destroy_workqueue(ring->sched_wq);
> +		}
> =20
>  		for (j =3D 0; j <=3D ring->fence_drv.num_fences_mask; ++j)
>  			dma_fence_put(ring->fence_drv.fences[j]);

[Severity: Medium]
Can gating destroy_workqueue(ring->sched_wq) on ring->sched.ops leak
ring->sched_wq when drm_sched_init() is never called for the ring?

amdgpu_ring_init() allocates ring->sched_wq during IP block sw_init, while
ring->sched.ops is only populated later by amdgpu_device_init_schedulers()
at the end of amdgpu_device_ip_init().  On SR-IOV VFs with VCN 3.0,
vcn_v3_0_hw_init() runs in between and sets ring->no_scheduler =3D true for
hypervisor-disabled rings:

drivers/gpu/drm/amd/amdgpu/vcn_v3_0.c:vcn_v3_0_hw_init() {
    ...
			if (amdgpu_vcn_is_disabled_vcn(adev, VCN_DECODE_RING, i)) {
				ring->sched.ready =3D false;
				ring->no_scheduler =3D true;
				dev_info(adev->dev, "ring %s is disabled by hypervisor\n", ring->name);
			}
    ...
}

amdgpu_device_init_schedulers() then skips the ring, leaving
ring->sched.ops NULL (the same happens if amdgpu_device_ip_init() fails
before amdgpu_device_init_schedulers() finishes), and neither
amdgpu_fence_driver_sw_fini() nor amdgpu_ring_fini() destroys
ring->sched_wq.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_ring.c
> index 2a96cb7d891b5..3fb4b5340ef52 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> @@ -352,6 +352,16 @@ int amdgpu_ring_init(struct amdgpu_device *adev, str=
uct amdgpu_ring *ring,
>  	if (!ring->no_scheduler && ring->funcs->type < AMDGPU_HW_IP_NUM) {
>  		struct amdgpu_sched *gpu_sched =3D
>  			&adev->gpu_sched[ring->funcs->type][hw_prio];
> +		unsigned int flags =3D WQ_MEM_RECLAIM;
> +
> +		if (hw_prio > AMDGPU_RING_PRIO_DEFAULT)
> +			flags |=3D WQ_HIGHPRI;
> +
> +		ring->sched_wq =3D alloc_ordered_workqueue(ring->name, flags);
> +		if (!ring->sched_wq) {
> +			r =3D -ENOMEM;
> +			goto err;
> +		}
> =20
>  		gpu_sched->sched[gpu_sched->num_scheds++] =3D &ring->sched;
>  	}

[Severity: Medium]
Does jumping to err when alloc_ordered_workqueue() fails leak
ring->fence_drv.fences?

amdgpu_fence_driver_init_ring() allocates ring->fence_drv.fences at the
start of amdgpu_ring_init(), but ring is only added to adev->rings[] after
alloc_ordered_workqueue() succeeds:

drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c:amdgpu_ring_init() {
    ...
	ring->idx =3D adev->num_rings++;
	adev->rings[ring->idx] =3D ring;

	return 0;

err:
	amdgpu_ring_fini(ring);
	return r;
}

amdgpu_ring_fini() does not free ring->fence_drv.fences, and
amdgpu_fence_driver_sw_fini() only walks adev->rings[], so the fences array
is leaked whenever amdgpu_ring_init() fails via err.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130161016.6454=
2-1-tvrtko.ursulin@igalia.com?part=3D4
