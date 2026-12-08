Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7117606A32D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 16:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpeC9ejO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7912410E803;
	Tue,  8 Dec 2026 16:48:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1526B10E803
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 16:48:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1A5B6626C9;
 Tue,  8 Dec 2026 16:48:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D105D1F00A10;
 Tue,  8 Dec 2026 16:48:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796748487;
 bh=Mxp9t9QtcewBtgmV7ydEwhYfAWRnFccjdufcTeTOBrA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=bpeC9ejOc/eI0E1xAOwdTxS2ZQIv8GJx0LyEdbxS9v4T7wy3DLpxIHHXnxeK+PfSS
 728hvrkocIuc5nibH1GDa0M8QLc+PTf1/CxLISPaxBi1mLg8/rl5ETc63xXQH3Krjq
 Xbq0NmfD2/DgWYYYASp3W+b4nBtNId8hhDPyz4n6CXjcCCNkzTzKuvAHcdI7vfqEsx
 Gj9xY7vfUH62igrdNNWo64H1HAaOD6ZX0IOjazp+5FpK/n7x4D+D1HE/7MpwzJCAFn
 0FymwS77KnOlmebuffIhbnGJqONa4YT13O12nTnYhBOIH3iuPyNZhq3fuY14CTREqv
 HK9+9l5Q9v69g==
Message-ID: <sashiko-outbox-257096@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] drm/amdgpu: disable gfx 13 pipe 1 ring
To: "Frank Min" <Frank.Min@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261208162921.1228495-4-Frank.Min@amd.com>
References: <20261208162921.1228495-1-Frank.Min@amd.com>
 <20261208162921.1228495-4-Frank.Min@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 16:48:07 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: gfx_v13_0_cp_resume() sets sched.ready on
  disabled gfx_ring[1]
- [Low] drm/amdgpu: amdgpu_gfx_sched_mask ignores no_scheduler on gfx13
  pipe 1
--

commit ba918754c9af982ebcd9ee2649bdc07dace1ed3c
Author: Frank Min <Frank.Min@amd.com>

drm/amdgpu: disable gfx 13 pipe 1 ring

This commit disables driver usage of the gfx13 pipe 1 ring by skipping VM
invalidation engine allocation for it, setting no_scheduler and
no_user_submission during ring initialization, and clearing sched.ready
after gfx_v13_0_cp_resume().

> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v13_0.c
> index c06fa6b9b2991..3a0e2187986c1 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
> @@ -990,10 +990,14 @@ static int gfx_v13_0_gfx_ring_init(struct amdgpu_de=
vice *adev, int ring_id,
>  	ring->ring_obj =3D NULL;
>  	ring->use_doorbell =3D true;
> =20
> -	if (!ring_id)
> +	if (!ring_id) {
>  		ring->doorbell_index =3D adev->doorbell_index.gfx_ring0 << 1;
> -	else
> +	} else {
>  		ring->doorbell_index =3D adev->doorbell_index.gfx_ring1 << 1;
> +		ring->no_scheduler =3D true;
> +		ring->no_user_submission =3D true;
> +	}

[Severity: Low]
Can amdgpu_debugfs_gfx_sched_mask_set() now disable gfx_ring[0] and mark
the disabled pipe 1 ring ready?

Because adev->gfx.num_gfx_rings remains 2,
amdgpu_debugfs_gfx_sched_mask_init() still exposes amdgpu_gfx_sched_mask,
and amdgpu_debugfs_gfx_sched_mask_set() computes its mask from
num_gfx_rings without checking ring->no_scheduler.

Writing 0x2 bypasses the (val & mask) =3D=3D 0 guard, disables gfx_ring[0]
(causing -EINVAL on submission), and sets gfx_ring[1].sched.ready so
amdgpu_ib_ring_tests() runs on the disabled pipe 1 ring.  Excluding rings
with ring->no_scheduler in both helpers would prevent this.

[ ... ]

> @@ -3658,6 +3662,8 @@ static int gfx_v13_0_hw_init(struct amdgpu_ip_block=
 *ip_block)
>  	if (r)
>  		return r;
> =20
> +	adev->gfx.gfx_ring[1].sched.ready =3D false;
> +
>  	return r;
>  }

[Severity: Medium]
Does gfx_v13_0_cp_resume() leave adev->gfx.gfx_ring[1].sched.ready stuck
true when a compute ring test fails?

gfx_v13_0_cp_resume() calls amdgpu_ring_test_helper() on gfx_ring[1],
which sets sched.ready =3D !r before testing the compute rings.  If a
compute ring test fails, gfx_v13_0_hw_init() returns early before clearing
sched.ready, and on success it stays true across the compute ring tests.

Callers that check sched.ready without no_scheduler, such as
amdgpu_ib_ring_tests() and amdgpu_pmops_runtime_suspend(), then treat the
disabled pipe 1 ring as active despite having no scheduler or VM
invalidation engine.

Calling amdgpu_ring_test_ring() directly when ring->no_scheduler is set
(as in gfx_v11_0_cp_resume()) avoids setting sched.ready in the first
place.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208162921.1228=
495-1-Frank.Min@amd.com?part=3D4
