Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F796606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 00:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMd3SCeC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A6F1C10E235;
	Wed, 16 Dec 2026 00:31:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AFF1210E235
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 00:31:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B9E9762464;
 Wed, 16 Dec 2026 00:31:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EF4C1F00936;
 Wed, 16 Dec 2026 00:31:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797381061;
 bh=3Wo9egFa3tjOPS4v1jenBr2WiljfZk+Gx2JJbZ5S3Zk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=WMd3SCeCM6ixEtEsJDC5fV30ZKOLJqef4SdN3kLVRzEsEWCY3Px9TweUPgb7R9adK
 /6ahjh2KLOMncYwRNHH9+0RToqlckpwgm0WI1sMJr61Y47Y+uLSx5N94Bl+LGtIs8c
 gURPXJKhxhe8yczuWqByaGpuaL5J4SaSs2miWT6qUNBzJ98s0//0uD4RT0DUhZBT2G
 PwNAxy45FpA0IHzuOrYkTRh4GcCThFW8yD5sU5IcYa70SLPjiar5poI/QikNsZzqa4
 3oukGsT5Pu2CaVO1bVMBR56M2zqzLlRjQp8n3D2mER/7wt1r+NdjkyQ4LHII/Zagdg
 leGyms/z6Bhqg==
Message-ID: <sashiko-outbox-271702@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 5/9] drm/amdgpu: add ring ib_begin/ib_end callbacks
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216002138.3243686-6-ruijing.dong@amd.com>
References: <20261216002138.3243686-1-ruijing.dong@amd.com>
 <20261216002138.3243686-6-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 00:31:00 +0000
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

commit cb48b68e8c1867323095edcee93117820c4212ff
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
Should amdgpu_sw_ring_ib_begin() run before ring->funcs->ib_begin() so
the software ring chunk boundaries bracket both callbacks?

amdgpu_ring_mux_start_ib() snapshots chunk->start =3D ring->wptr (and runs
MCBP preemption/resubmission), while amdgpu_ring_mux_end_ib() snapshots
chunk->end =3D ring->wptr.  Calling ib_begin() first puts its packets
before chunk->start while ib_end() packets stay before chunk->end.

On a ring that uses both ring->is_sw_ring and these callbacks,
amdgpu_mux_resubmit_chunks() would replay [chunk->start, chunk->end)
without the opening ib_begin() packets while keeping the closing ib_end()
packets, producing an unbalanced packet stream on the hardware ring.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216002138.3243=
686-1-ruijing.dong@amd.com?part=3D5
