Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E30606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 16:45:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDb7lFf5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 909E510E8FE;
	Tue, 15 Dec 2026 16:45:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7635010E8FE
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 16:45:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1A98742A15;
 Tue, 15 Dec 2026 16:45:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBD381F00936;
 Tue, 15 Dec 2026 16:45:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797353141;
 bh=GQJFHwNBN7Dya2a9ZfCAkumtTx0dtzz8SGaS8khh2Ec=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=VDb7lFf5kYTfkyphmhlSBvtWPBU/qJSHwWGhcOvbBSQAwnQSnPKCIbpN+JMCL38vU
 dtwqTWH106mXb+B6I4XlpM1hR0KAWD/svm6wEbVkjmjwjWQQjaFOsuxHnNhn2EfXMF
 J5kMGQaUZpyo/TXVk3qkkBY2H40Z1u69ZsryIO68X1UCjfT2LN6zGG0vSO9jWmKR8S
 +Wh1mS19r2jtLGgTDtsu6yl7jrUJKvaknPCvgA09LnvmaE/Eu+rrW6bnbxxH2sYAWh
 kwxz9lfl1hOAy74Az0Su1Ru84bo5WWWKGEjQ/tqcJC52B8UJBhD6rDddYVCzlPmTyN
 DrF48mIRhs6mg==
Message-ID: <sashiko-outbox-271110@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 5/9] drm/amdgpu: add ring ib_begin/ib_end callbacks
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215163457.2543856-6-ruijing.dong@amd.com>
References: <20261215163457.2543856-1-ruijing.dong@amd.com>
 <20261215163457.2543856-6-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 16:45:40 +0000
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

commit 917b29f2de2e08f706d5014cf1f6019598483561
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add ring ib_begin/ib_end callbacks

This commit adds optional ib_begin() and ib_end() callbacks to struct
amdgpu_ring_funcs and invokes them from amdgpu_ring_ib_begin() and
amdgpu_ring_ib_end(), passing the job's vmid to ib_begin().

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
Should amdgpu_sw_ring_ib_begin() be called before ring->funcs->ib_begin()?

amdgpu_ring_mux_start_ib() records chunk->start =3D ring->wptr and
amdgpu_ring_mux_end_ib() records chunk->end =3D ring->wptr.  Calling
ib_begin() first advances ring->wptr before chunk->start is captured,
while ib_end() emits its packets before chunk->end is captured.

If a software-muxed ring implements these callbacks,
amdgpu_mux_resubmit_chunks() replays only [chunk->start, chunk->end),
dropping the ib_begin() packets while keeping the ib_end() packets.

On high-priority software rings with adev->gfx.mcbp enabled,
amdgpu_sw_ring_ib_begin() also triggers preemption after ib_begin() has
already emitted packets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215163457.2543=
856-1-ruijing.dong@amd.com?part=3D5
