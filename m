Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF93606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 06:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ofxat6j6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9CB6B10E5AE;
	Thu, 17 Dec 2026 06:50:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C067710E5AE
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:50:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8F97E41AC7;
 Thu, 17 Dec 2026 06:50:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F32D1F01564;
 Thu, 17 Dec 2026 06:50:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797490232;
 bh=IhaUiegiBoSZQ4Gr11NPJb8O4mOhxEYWG49HxzwFa90=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Ofxat6j6U72LPl5i6hnA/lLdK9G7GMhuIsYxh0NrSxaG81mXwiS2CTSTE2uImi4zv
 W/gmi9guDhE5IaRhTHfE2j4hB0usmTWxPSyqrAmec8C/vRmdev4JkP/fQ8rICimmk4
 P1DKio5KUVi2zO3YN6WYQiFvPztmtI+enx9DNmldwm3xzexCBRWUVjQphrjPgmv2wc
 CgoSMBe89I+IC3+hFO8KPX7jdGj4YM2TsQel09hJShtDcXt9hgs/v4l3NlCCl22FKO
 V2p9Ew2GH9oRpDI171U//Z18ntGCpmGrm0cTF6DFTLnhPZxER4he2k9a2M53Neh4+j
 1dPn9v2wWEj1g==
Message-ID: <sashiko-outbox-274628@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 01/14] drm/amdgpu: pass the device to the multi ring
 reset helpers
To: "Jesse Zhang" <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:50:32 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: unused guilty_ring arg in
  amdgpu_multi_ring_reset_helper_end()
--

commit e5a8853e4be94d0dc0e28e648f75aa989b7fa2f6
Author: Jesse Zhang <Jesse.Zhang@amd.com>

drm/amdgpu: pass the device to the multi ring reset helpers

This commit adds an explicit struct amdgpu_device parameter to
amdgpu_multi_ring_reset_helper_begin() and
amdgpu_multi_ring_reset_helper_end() so callers can pass a NULL guilty ring.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_ring.c
> index 411c74802d20c..be91143d9aed6 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c

[ ... ]

> @@ -1043,8 +1044,9 @@ void amdgpu_multi_ring_reset_helper_begin(const u32=
 ring_type_mask,
>  /**
>   * amdgpu_multi_ring_reset_helper_end() - Prepare multiple rings for a r=
eset.
>   *
> + * @adev: amdgpu device
>   * @ring_type_mask: Bitmask of affected ring types
> - * @guilty_ring: The ring which is guilty of causing a reset.
> + * @guilty_ring: The ring which is guilty of causing a reset, or NULL.
>   * @ret: Return code from the reset function.
>   *
>   * After calling amdgpu_multi_ring_reset_helper_begin()
> @@ -1055,10 +1057,10 @@ void amdgpu_multi_ring_reset_helper_begin(const u=
32 ring_type_mask,
>   * be called to restore preemption state, but it won't attempt to
>   * fully restore the ring contents.
>   */
> -int amdgpu_multi_ring_reset_helper_end(const u32 ring_type_mask,
> +int amdgpu_multi_ring_reset_helper_end(struct amdgpu_device *adev,
> +				       const u32 ring_type_mask,
>  				       struct amdgpu_ring *guilty_ring, int ret)
>  {
> -	struct amdgpu_device *adev =3D guilty_ring->adev;
>  	struct amdgpu_ring *ring;
>  	int i, r;

[Severity: Low]
Can the guilty_ring parameter be dropped from
amdgpu_multi_ring_reset_helper_end()?  Now that adev is passed explicitly,
guilty_ring is unused in the function body since per-ring recovery uses
ring->guilty_fence.

Removing it from the helper and amdgpu_device_ip_soft_reset() avoids a
-Wunused-parameter warning with W=3D2 and keeps future user-queue reset cal=
lers
from passing a dummy NULL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217063402.2388=
301-1-Jesse.Zhang@amd.com?part=3D1
