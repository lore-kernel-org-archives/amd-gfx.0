Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C1A606A32D
	for <amd-gfx@archiver.kernel.org>; Sat, 19 Dec 2026 01:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDpfIUY7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0254210E551;
	Sat, 19 Dec 2026 01:47:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E183310E551
 for <amd-gfx@lists.freedesktop.org>; Sat, 19 Dec 2026 01:47:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 90944417A9;
 Sat, 19 Dec 2026 01:47:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 531301F000D9;
 Sat, 19 Dec 2026 01:47:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797644855;
 bh=ubi/ylKYuJbQfDrUEziyopZ09UDm5j1Pc+oVt1geINc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=VDpfIUY7cUy5jEbh1brUvGyw5w3twZwEmeRf/kIdlvtQFxi171ICEDhMcfn5EcLe5
 VfkIrJzEoSJl6qBWj06krHXJK0qBJan5FqECIabX5eF/nel8Te19GS+wDfPckZdmNr
 e/bQac/9jRylbuyKuyWsptbhEXY2mcuwIkHDuujhvv73fwKLBVKKJr9iJFi3/nnz9j
 d6P9skEbrUkhbEnGvu46US9EESXilRUgJt6FJs9s1Rlw3ckuPonYE8+YcSvMEF/2pa
 ux5AgzK4Ypip4I/+DBe5xbmsUf1vs8f57WSpt1FC+qdsvu0lMp8FFm/aXMmSTN/FTH
 /gDDw/52YAKnQ==
Message-ID: <sashiko-outbox-278896@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 10/11] drm/amdgpu: add NVE queue types and context
 support
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218232321.120056-11-ruijing.dong@amd.com>
References: <20261218232321.120056-1-ruijing.dong@amd.com>
 <20261218232321.120056-11-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 01:47:34 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: NVE ring wipe and spurious fence signal after
  wake failure
--

commit 3505df2b754313bc82bd317389749d5cd6183bd6
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE queue types and context support

This commit registers context entities and fdinfo names for NVE queue types,
sets their per-ring IB limit and scheduler submission depth, and reports NVE
ring reset support.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_ring.c
> index 802381907630c..a2cd5968e762c 100644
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

[Severity: Medium]
Can setting sched_hw_submission =3D 4 let a second NVE job wipe a prior
unexecuted job and its VM flush from the ring, then spuriously signal the
erased job's fences?

If vinst->set_pg_state(vinst, AMD_PG_STATE_UNGATE, BIT(q)) fails in
amdgpu_nve_ring_begin_use(), it returns void with BIT(q) still clear in
vinst->queues_up.  amdgpu_ib_schedule() still emits job 1's VM_INVALIDATE
(updating id->last_flush and id->flushed_updates), IB, and fences.

Because sched_hw_submission =3D 4 lets job 2 dispatch before job 1 times ou=
t,
job 2 can skip its own VM flush on the same VM and retry set_pg_state().
When that succeeds, nve_v0_5_add_queues() calls nve_v0_5_init_ring_ctx(),
which resets ring->wptr to 0 and calls amdgpu_ring_clear_ring().

That erases job 1's VM flush and IB, so job 2 runs with stale page tables.
When job 2 completes, amdgpu_fence_process() advances last_seq across job 1=
's
fences and signals them with error 0, silently dropping job 1 instead of
letting it time out.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218232321.1200=
56-1-ruijing.dong@amd.com?part=3D10
