Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B76BC606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 19:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RXA9w4kr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C12410ED74;
	Tue, 15 Dec 2026 19:00:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7208610ED74
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 19:00:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8ABA360D0E;
 Tue, 15 Dec 2026 19:00:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3031C1F01565;
 Tue, 15 Dec 2026 19:00:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797361231;
 bh=QndlA+GVtabRuqAfc2kqS9YloNoYrXc+1hVIkhJr2do=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=RXA9w4krlx/yp3CJxuRrSMBYFAoWWGecOeQuM/LeLgID1/5h+uVkJhXPLKzBBWTdf
 VKQZ/pyIsT9pO6TzUylOuK+e0FwwzSOkWmarZzYC+abs/EAPRgy5D8E/UfSLdi+CsZ
 EZe+TWn0w02qVaMbOJrYRtxuf3w4X+jlRFkP+7PNsxRjXiVQLxw0BChisWxbs6wt5b
 2BWvQfBvj2BVXVhmUkv5uo6TwKi8YHH1sgZJ5Uglwc1JjSQz9rvritd+ddeoca9KLo
 FbCMH2rdZB8Nd/Zl0jnfle+j4QgUedJEeyLyOoj7gmuqOFu2XP+dpeOcrQBSQixI9W
 qD/dHwdZRZ9qw==
Message-ID: <sashiko-outbox-271302@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 5/9] drm/amdgpu: add ring ib_begin/ib_end callbacks
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215184936.2742365-6-ruijing.dong@amd.com>
References: <20261215184936.2742365-1-ruijing.dong@amd.com>
 <20261215184936.2742365-6-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:00:30 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: amdgpu_ring_ib_begin() calls ib_begin before
  sw_ring_ib_begin
--

commit 2d5b9241baed4493961fe6c8811c3f51f4892342
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add ring ib_begin/ib_end callbacks

This commit adds optional ib_begin() and ib_end() callbacks to
struct amdgpu_ring_funcs and invokes them from amdgpu_ring_ib_begin()
and amdgpu_ring_ib_end(), passing the job's vmid to ib_begin().

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_ring.c
> index 411c74802d20c..ba09c8760bf83 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> @@ -861,14 +861,20 @@ int amdgpu_ring_init_mqd(struct amdgpu_ring *ring)
>  	return mqd_mgr->init_mqd(adev, ring->mqd_ptr, &prop);
>  }
> =20
> -void amdgpu_ring_ib_begin(struct amdgpu_ring *ring)
> +void amdgpu_ring_ib_begin(struct amdgpu_ring *ring, unsigned int vmid)
>  {
> +	if (ring->funcs->ib_begin)
> +		ring->funcs->ib_begin(ring, vmid);
> +
>  	if (ring->is_sw_ring)
>  		amdgpu_sw_ring_ib_begin(ring);
>  }
> =20
>  void amdgpu_ring_ib_end(struct amdgpu_ring *ring)
>  {
> +	if (ring->funcs->ib_end)
> +		ring->funcs->ib_end(ring);
> +
>  	if (ring->is_sw_ring)
>  		amdgpu_sw_ring_ib_end(ring);
>  }

[Severity: Low]
Should amdgpu_sw_ring_ib_begin() run before ring->funcs->ib_begin()?

For a software-muxed ring, amdgpu_ring_mux_start_ib() records
chunk->start from ring->wptr, and amdgpu_ring_mux_end_ib() records
chunk->end from ring->wptr.

With ib_begin() advancing ring->wptr before chunk->start is captured,
preemption resubmission in amdgpu_mux_resubmit_chunks() replays only
[chunk->start, chunk->end).  Any ring using both is_sw_ring and these
callbacks would drop ib_begin() packets while replaying ib_end() packets.

Running amdgpu_sw_ring_ib_begin() first also ensures preemption scanning
and chunk resubmission happen before ib_begin() writes to the ring.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215184936.2742=
365-1-ruijing.dong@amd.com?part=3D5
