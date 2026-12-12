Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A09606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 11:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bf5Jx8Bf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A12410E4CA;
	Sat, 12 Dec 2026 11:12:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A535410E4CA;
 Sat, 12 Dec 2026 11:12:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CD0BC600B9;
 Sat, 12 Dec 2026 11:12:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 689821F00936;
 Sat, 12 Dec 2026 11:12:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797073928;
 bh=+5WMA9scMFrocwksQlvjE1/MyZFb6TZou+V3AHqxMQU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bf5Jx8BfpSx29KIj8CTFLGJQU5UqJrgiTe8Xebaou8NFOMxEdsIWDwPsNeYnFZmfD
 0IQxTPX8JqTOpruARmkxuqj/vigeREWY9lxnppYHXoVJte4vrI+Q3ICmK280H+V0je
 8UeVGF+8HzRSt4hdVYDo/Hk6Dimu7NOWv99+ptAkfqFY2OdXhFvs4yBJ40VfCGfOB1
 p9PSe9S6UPBjAhpkWivSv4RUQKDklNph56M5197J77mTiuEaSA2fnLWVlCJTmNS1T0
 fofKRjlDy/RBSmNINmPItkJ1CL7dHGa5lVA5YtSLUd7FDqqvdxayqMJLnyDVXHoxYf
 DlARx6yhIbXyQ==
Message-ID: <sashiko-outbox-265469@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] drm/amdgpu: use I/O accessors for UVD messages in VRAM
To: "Ryan Murray" <ryan@aurorasilicon.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261212-patchdrop-drm-radeon-use-i-o-accessors-for-the-vce-gl54y-v1-3-141d39615d7d@aurorasilicon.org>
References: <20261212-patchdrop-drm-radeon-use-i-o-accessors-for-the-vce-gl54y-v1-0-141d39615d7d@aurorasilicon.org>
 <20261212-patchdrop-drm-radeon-use-i-o-accessors-for-the-vce-gl54y-v1-3-141d39615d7d@aurorasilicon.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 11:12:08 +0000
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
- [Low] drm/amdgpu: missing __force in __iomem casts in
  amdgpu_uvd_write_msg()
--

commit 4fa56cabadb265a9967b9ba4fde9ee0db6543ad9
Author: Ryan Murray <ryan@aurorasilicon.org>

drm/amdgpu: use I/O accessors for UVD messages in VRAM

This commit builds UVD create and destroy message headers in RAM and uses
memset_io()/memcpy_toio() when amdgpu_bo_kmap_is_iomem() indicates the
message BO is mapped as I/O memory.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_uvd.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_uvd.c
> index 1d9a18203d399..9db6d93962ac9 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_uvd.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_uvd.c
> @@ -1192,6 +1192,20 @@ static int amdgpu_uvd_send_msg(struct amdgpu_ring =
*ring, struct amdgpu_bo *bo,
>  	return r;
>  }
> =20
> +static void amdgpu_uvd_write_msg(struct amdgpu_bo *bo, const __le32 *hdr,
> +				 size_t hdr_size)
> +{
> +	void *msg =3D amdgpu_bo_kptr(bo);
> +
> +	if (amdgpu_bo_kmap_is_iomem(bo)) {
> +		memset_io((void __iomem *)msg, 0, 4096);
> +		memcpy_toio((void __iomem *)msg, hdr, hdr_size);

[Severity: Low]
Should these casts use (void __force __iomem *)msg to avoid sparse warnings?

amdgpu_bo_kptr() returns a plain void *, so casting it directly to
(void __iomem *) without __force triggers "cast adds address space
__iomem to expression" warnings when building with make C=3D1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-patchdrop-=
drm-radeon-use-i-o-accessors-for-the-vce-gl54y-v1-0-141d39615d7d@aurorasili=
con.org?part=3D3
