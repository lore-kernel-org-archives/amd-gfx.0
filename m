Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D137A606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mvw9/7vz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7229F10EDD6;
	Tue, 15 Dec 2026 21:09:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C6E9210FF47;
 Tue, 15 Dec 2026 21:09:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6D01540F4C;
 Tue, 15 Dec 2026 21:09:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 322A31F00936;
 Tue, 15 Dec 2026 21:09:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797368971;
 bh=sbeBSyCnu9GvUYH5jN2Tu09h9QrHxf+9jjLTfXULkAI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Mvw9/7vzXZW+SCblSekq+kJVFl1oooXewUv8Fxq2UyOffBzJmiJLJngQ8y2alHZG2
 wJ/WDOd0M6iXUJii+NxFO6XsMusb0nqWKCUJDkvc0ie8mJsRKfi+wR7zOJCZ8yw9I5
 5J0YIqooEy7Qq1DXuiRE+Iuzhrx4zsGcfCNg4AAjpBKPIY/WTAU1eP1SD9zCxHEhQj
 XMTuZH5iK1oBiKPnv8ZfN3NeX2418xMDtkNj2sSNjCIVCNeXAN3KtM/JDTd6REse06
 xCvuVygSwnTWjncdv9wfjEw9SJKOevHyQV9Nk+sNNSGZI0DX5mqPy70ZBYIkMffoYA
 nmJOdC4Y3LnVg==
Message-ID: <sashiko-outbox-271454@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/amd/display: Fix null pointer deref during
 dm_test_i2c_xfer_no_ddc_pin
To: "John Harrison" <John.Harrison@Igalia.com>, amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215205857.2548254-3-John.Harrison@Igalia.com>
References: <20261215205857.2548254-1-John.Harrison@Igalia.com>
 <20261215205857.2548254-3-John.Harrison@Igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 21:09:30 +0000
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
- [Low] drm/amd/display: stale unreachable link NULL check in
  amdgpu_dm_i2c_xfer()
--

commit c344c61013d9a35b16496b0cae7269474935f5e7
Author: John Harrison <John.Harrison@Igalia.com>

drm/amd/display: Fix null pointer deref during dm_test_i2c_xfer_no_ddc_pin

This commit adds a NULL check for ddc_service->link before dereferencing
link->priv in amdgpu_dm_i2c_xfer().

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c =
b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> index c0ff0e1788ffa..50093cc5c81c4 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> @@ -3448,7 +3448,7 @@ STATIC_IFN_KUNIT int amdgpu_dm_i2c_xfer(struct i2c_=
adapter *i2c_adap,
> =20
>  	if (!i2c->oem) {
>  		struct dc_link *link =3D ddc_service->link;
> -		struct amdgpu_dm_connector *aconnector =3D link->priv;
> +		struct amdgpu_dm_connector *aconnector =3D link ? link->priv : NULL;
> =20
>  		/*
>  		 * DDC to a native DisplayPort sink is tunneled over the AUX

[Severity: Low]
Is this NULL check for ddc_service->link still needed?

Commit 04df54016a88 ("drm/amd/display: Guard connector I2C transfer without
DDC pin") already moved the !ddc_service->ddc_pin check ahead of this block,
so dm_test_i2c_xfer_no_ddc_pin() now returns -EIO before reaching this line.

All real non-OEM adapters and other KUnit callers initialize
ddc_service->link, and amdgpu_dm_i2c_xfer() still unconditionally
dereferences ddc_service->link->link_index for dc_submit_i2c().  This guard
is therefore dead code, and the commit message no longer matches the tree.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215205857.2548=
254-1-John.Harrison@Igalia.com?part=3D2
