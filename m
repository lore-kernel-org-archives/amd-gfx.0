Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF708606A327
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 13:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GkPjVHEw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D8BD10E6C0;
	Sun, 13 Dec 2026 13:23:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B10D10E6C2
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 13:23:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D3094611A9;
 Sun, 13 Dec 2026 13:23:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74ECA1F00936;
 Sun, 13 Dec 2026 13:23:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797168205;
 bh=0IJSRUKzO8saeRyxPZtbcZSie0fkucAQX7eBbMMoNPQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=GkPjVHEwUMLy8dIcpvUbsZVeDGjQdZVfk11X11ddtjKwEHifbYmM1XUM2AefFes3d
 EGGTEGFPD8zWn1hZPtA/3tTjeqmP5JfUyLUCZDvA0lt1QRcrmeuf4cpQO+a159d+pn
 w6VyTq5F1oCK88OlDRLpMEaYM7DgnMhjpsCf24qhdbySFTHJiSNRq10R9sRYQCgRy8
 csw8ofOtLJ6W2TmfC1jiAqPVUiWrmAVX29uzP8LYpPw5VHVQf5todpww1kZ3cOYNrP
 fR771LQMO7tq3y7xnodrA7cp5fYNbad3m1q02El2oPqfWioBViLeBj2iCyDALVn/ZW
 9gEIEuMqHq6Rg==
Message-ID: <sashiko-outbox-266807@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/9] drm/amdgpu: add ring ib_begin/ib_end callbacks
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261211183129.3936196-6-ruijing.dong@amd.com>
References: <20261211183129.3936196-1-ruijing.dong@amd.com>
 <20261211183129.3936196-6-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 13:23:25 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

commit 71741ff06fcda11f4bf8755e653a653716ad5f09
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

In amdgpu_ring_ib_begin(), ring->funcs->ib_begin() runs before
amdgpu_sw_ring_ib_begin() -> amdgpu_ring_mux_start_ib() snapshots
chunk->start =3D ring->wptr, while amdgpu_ring_ib_end() runs
ring->funcs->ib_end() before chunk->end is recorded.

If a software-multiplexed ring implements these callbacks, preemption
replay in amdgpu_mux_resubmit_chunks() will omit the opening ib_begin()
packets while keeping the closing ib_end() packets, leaving a malformed
packet stream on the hardware ring.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211183129.3936=
196-1-ruijing.dong@amd.com?part=3D5
