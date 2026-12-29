Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29704606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 06:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7esxw0d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B143E10E04F;
	Tue, 29 Dec 2026 06:21:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 042BF10E574;
 Tue, 29 Dec 2026 06:21:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A25944428E;
 Tue, 29 Dec 2026 06:21:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66F031F000D9;
 Tue, 29 Dec 2026 06:21:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798525280;
 bh=ySDZSkuf1wL+CGibeqYBXHkCSGXXce7jP3YcTkUxZ4A=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=m7esxw0dxH6X4a+HcDJaVNj/fo1esJ2pyswp3aJ/VJyxVnXEyN2hm6+B/YfxE6lTO
 lymC8CGpB7rJosCJ6cqLPHG4a4gXPbZkFzPCuHAxILCxdpsAlgrSrnuNRg9AZS0c9+
 Oe7ZsUdNR9/kb3nd8TDY5KRnC7CCgYpGwTVdW0gwLsanG56ODJSW/nI4jK5lddEGZA
 wNztB7ahEPLN5jxM+qRMIP9ZW6g9xldgJKo5YJ0RgWFirqmk/2Lo9Ioa/oOsLjXMP1
 1ULCcu39QndEzibYEKrjR87vgYGmT+tCag5z/C2mGyReJgShJXZNVKME3qlk0O6SrX
 DkJ++iwmTaxzA==
Message-ID: <sashiko-outbox-291206@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] drm/amd/pm: Remove the device file when tracking it
 fails
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229061219.3917775-9-oss.patchbox@gmail.com>
References: <20261229061219.3917775-6-oss.patchbox@gmail.com>
 <20261229061219.3917775-9-oss.patchbox@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 06:21:20 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amd/pm: unconditional device_remove_file() in
  amdgpu_device_attr_create()
--

commit 3d65bcfef4a2fa691f174df2940dc9d4ab21abec
Author: Yuho Choi <oss.patchbox@gmail.com>

drm/amd/pm: Remove the device file when tracking it fails

This commit calls device_remove_file() in amdgpu_device_attr_create()
when allocating attr_entry fails.

> diff --git a/drivers/gpu/drm/amd/pm/amdgpu_pm.c b/drivers/gpu/drm/amd/pm/=
amdgpu_pm.c
> index bf5d393a95b2b..1e3dd3ce87a01 100644
> --- a/drivers/gpu/drm/amd/pm/amdgpu_pm.c
> +++ b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
> @@ -2810,8 +2810,10 @@ static int amdgpu_device_attr_create(struct amdgpu=
_device *adev,
>  	}
> =20
>  	attr_entry =3D kmalloc_obj(*attr_entry);
> -	if (!attr_entry)
> +	if (!attr_entry) {
> +		device_remove_file(adev->dev, dev_attr);
>  		return -ENOMEM;
> +	}
> =20
>  	attr_entry->attr =3D attr;
>  	INIT_LIST_HEAD(&attr_entry->entry);

[Severity: Low]
Can device_remove_file() here run when device_create_file() failed?

Just above this hunk, device_create_file() logs an error without returning
and falls through to kmalloc_obj().  If creation fails with -EEXIST and
kmalloc_obj() then fails, device_remove_file() deletes the pre-existing
attribute via kernfs_remove_by_name_ns() and masks ret with -ENOMEM.

Allocating attr_entry before device_create_file(), and freeing it and
returning ret on failure, avoids both removing an uncreated file and
transiently exposing the sysfs attribute when allocation fails.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229061219.3917=
775-6-oss.patchbox@gmail.com?part=3D3
