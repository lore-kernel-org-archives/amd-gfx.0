Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F27606A321
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 09:46:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E+pwjKWz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6110A10E1C3;
	Fri, 25 Dec 2026 09:46:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA02610E1C3;
 Fri, 25 Dec 2026 09:46:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8188042A88;
 Fri, 25 Dec 2026 09:46:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 449231F000D9;
 Fri, 25 Dec 2026 09:46:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798191967;
 bh=tmK3JFvwDVkQjLVi7NZ/PmhWz57VJmzWZfQT80vW0i4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=E+pwjKWzAfK56VeBQbxAyRO6SOnEutYKC6W+0Hq1FCWofDgaj48p2axOYO2QaAZQe
 vfeTScK2HMBrZfuUY4MshBAEsOVECfpu2ecsfIIvrRx00DWdJ3lQJWudQI1s4M/6RK
 fNGy9MFOz5ScJXDuHasv8hofPp0b3evP03/HevGaoOUtqj81gvsXx0sUp0fRmjEQcX
 ytZvsycHeimBzVKTqW+O2shuQ3/zME0bMOM7qKn1IX9qoC8uaNiB7RG10LbYNp+VTg
 UPaI6jETsCwhznIXhkyJ+QrikVdbmRTExKawZRZDcXmIwVn5G7jw+LdNP2SELdpsZG
 Lo0VAIVb31uSA==
Message-ID: <sashiko-outbox-288126@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: allow VCE suspend during GPU reset
To: "Jiajun Li" <fuwaki.me@outlook.com>, amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <TY3PR01MB112119E102EA64E364B481D18FD26A@TY3PR01MB11211.jpnprd01.prod.outlook.com>
References: <TY3PR01MB112119E102EA64E364B481D18FD26A@TY3PR01MB11211.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 09:46:06 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: amdgpu_vce_suspend() leaves stale VCE handles
  across GPU reset
--

commit bc8a225c77df48708031cc7d155caa1b0c77c1bb
Author: Jiajun Li <fuwaki.me@outlook.com>

drm/amdgpu: allow VCE suspend during GPU reset

This commit changes amdgpu_vce_suspend() to return 0 when the GPU is in
reset instead of failing with -EINVAL when VCE session handles are open.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_vce.c
> index e2cdd5a46aa24..b918bdab87daa 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c
> @@ -308,6 +308,13 @@ int amdgpu_vce_suspend(struct amdgpu_device *adev)
>  	if (adev->vce.vcpu_bo =3D=3D NULL)
>  		return 0;
> =20
> +	/*
> +	 * Active VCE encoding sessions cannot survive a GPU reset, so do not
> +	 * block IP suspend during recovery.
> +	 */
> +	if (amdgpu_in_reset(adev))
> +		return 0;
> +
>  	for (i =3D 0; i < AMDGPU_MAX_VCE_HANDLES; ++i)
>  		if (atomic_read(&adev->vce.handles[i]))
>  			break;

[Severity: Medium]
Does returning early here leave stale entries in adev->vce.handles[],
adev->vce.filp[], and adev->vce.img_size[] after the reset?

After a VRAM-lost reset, amdgpu_cs_pass1() rejects submissions on the old
context with -ECANCELED, so a client that keeps its DRM fd open cannot
submit a destroy IB to clear its handle.  amdgpu_vce_free_handles() only
runs on full fd close in amdgpu_driver_postclose_kms().

Until that fd closes, the dead handle stays tracked in adev->vce.handles[],
causing later non-reset suspend or runtime PM to fail with -EINVAL and
leaking a slot from AMDGPU_MAX_VCE_HANDLES.

Should this reset path clear adev->vce.handles[], adev->vce.filp[], and
adev->vce.img_size[] before returning 0?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/TY3PR01MB112119E102=
EA64E364B481D18FD26A@TY3PR01MB11211.jpnprd01.prod.outlook.com?part=3D1
