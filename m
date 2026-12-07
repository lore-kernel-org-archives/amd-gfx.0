Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC460606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 18:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jBmPYnPy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C4B210F583;
	Mon,  7 Dec 2026 18:10:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 16F2410F583
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 18:10:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D7AFE4471E;
 Mon,  7 Dec 2026 18:10:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7F4B1F00936;
 Mon,  7 Dec 2026 18:10:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796667016;
 bh=8Xqz2mzEtiijv8dLWDlTjD19/rsIchjaiaKvok258/k=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=jBmPYnPy942SSIUwg7ujDLojrBDgZAa8l5iFhSZDip6+eLL8eZAYL042l08Pq4lW9
 btqjGxS1zLjZZMZYX0Zfz7t85UkqMzHFEfp6jgBKNQBvVUZuZ8KnK592dHN7ixnWhA
 PByHmIGraCVnQuVaxl5+qZsZBFVs12q1YoK8zKEjsUn2npxMnw/mB3UJL7IrKHHTb6
 9eyMzIaI1hV9SvZavaMwfX4XL2Aea1LE96tO8mRLwVUp1WKO/JCpZlwq17dVlX1KsR
 o9XVbtyYWifL8gKjFNsTHhc7Vu1ww32G3EstmwvgZMJmYYWAvq6L0uWriKjWzwA9kJ
 zsVN8i24gvPcQ==
Message-ID: <sashiko-outbox-254698@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCHv3] drm/amdgpu: reject UALink imports from peers outside
 the vPod
To: "Mukul Joshi" <mukul.joshi@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261207165420.1108008-1-mukul.joshi@amd.com>
References: <20261207165420.1108008-1-mukul.joshi@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:10:16 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/amdgpu: amdgpu_ualink_peer_is_set_up() returns true for own
  accel_id
--

commit b9a17c9ae9f77c464121c5d94d93a9a28cae2ff0
Author: Mukul Joshi <mukul.joshi@amd.com>

drm/amdgpu: reject UALink imports from peers outside the vPod

This commit adds amdgpu_ualink_peer_is_set_up() and uses it in
amdgpu_ualink_import_handle() to reject remote accelerator ids whose bit is
not set in remote->active_accel_bits.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_ualink.c
> index ac5102d425075..e6564bc6927f8 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c

[ ... ]

> @@ -4492,6 +4501,18 @@ static inline enum amdgpu_ualink_addr_mode ualink_=
addr_mode(struct amdgpu_device
>  	return adev->ualink.info->vpod.addr_mode;
>  }
> =20
> +/*
> + * remote->peer[] (lock, scheduler entity, ring addresses and sizes) is =
only
> + * set up for members of the activation-time snapshot.
> + */
> +static bool amdgpu_ualink_peer_is_set_up(struct amdgpu_device *adev,
> +					 u32 accel_id)
> +{
> +	struct amdgpu_ualink_remote *remote =3D to_remote(adev);
> +
> +	return remote && test_bit(accel_id, remote->active_accel_bits);
> +}

[Severity: High]
Can amdgpu_ualink_peer_is_set_up() return true for the local device's own
accel_id?

remote->active_accel_bits includes the local device's bit, but
amdgpu_ualink_peer_remote_init() skips dst_accel_id =3D=3D src_accel_id,
leaving remote->peer[self].lock uninitialized and its ring fields zeroed.

During a vPod shrink removing local device B, a sibling processing its
config update first runs __check_local_vpod_integrity() and overwrites
device B's info->local_accels without device B's own accel_id, since
__is_vpod_peer() still matches on vpod.id and ppod.id.

While device B remains active, an import ioctl with its own accel_id
misses amdgpu_ualink_is_local_accel() and passes this check.  Connection
setup then reaches amdgpu_ualink_ring_resync_ptrs(), locking the
uninitialized peer->lock and using zeroed ring addresses.

Also checking accel_id !=3D ualink_accel_id(adev) here would match
amdgpu_ualink_peer_remote_init().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207165420.1108=
008-1-mukul.joshi@amd.com?part=3D1
