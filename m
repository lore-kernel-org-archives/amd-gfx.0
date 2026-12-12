Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02CE5606A325
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 11:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMqJguQU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9CA1F10E510;
	Sat, 12 Dec 2026 11:19:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D135210E510;
 Sat, 12 Dec 2026 11:19:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 65BE641416;
 Sat, 12 Dec 2026 11:19:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D2271F00936;
 Sat, 12 Dec 2026 11:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797074380;
 bh=cfn7ToS4HnQsLThqK8CrLuGpr/HPQRGZaUr7VWMpQhw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QMqJguQUOSpCJ2F929TxoXNjw4pRkareKh7m+TdsVQgsUApMF82dPAzPCTPJ8/ulb
 iYcqBDTSTfVrQpj7b8UrKYYQuYaxocwG0ezpRHpO8qGKQDtCM9l5sOkESD3f1NS4x1
 eIZXlgIl87W2NovWTOF+ZMALStjT8xuADZtc2YQj18RhSrvn8gy6dZecSJvx1CIBel
 nmSSTbpcXEsCIuPF4SBoAYkMl8xFiu+DZUAXzSTwlPylreB1vIHrC37QQD2RLl6sj7
 nafNT9WijgXz0kBiU5bPHOZyKb2N8LgHw1ChjXCWpKbFCUwRjUJbf0Grb8xN7N6+QQ
 unOkYQiNG9sLw==
Message-ID: <sashiko-outbox-265473@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] drm/amdgpu: use I/O reads for the GART reset marker
 in VRAM
To: "Ryan Murray" <ryan@aurorasilicon.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261212-patchdrop-drm-radeon-use-i-o-accessors-for-the-vce-gl54y-v1-4-141d39615d7d@aurorasilicon.org>
References: <20261212-patchdrop-drm-radeon-use-i-o-accessors-for-the-vce-gl54y-v1-0-141d39615d7d@aurorasilicon.org>
 <20261212-patchdrop-drm-radeon-use-i-o-accessors-for-the-vce-gl54y-v1-4-141d39615d7d@aurorasilicon.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 11:19:39 +0000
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
- [Low] drm/amdgpu: missing __force in amdgpu_device_read_reset_magic()
  cast
--

commit 866a96e1f63e27ee13e894b4131e263fd0254f30
Author: Ryan Murray <ryan@aurorasilicon.org>

drm/amdgpu: use I/O reads for the GART reset marker in VRAM

This commit adds amdgpu_device_read_reset_magic() to read the GART reset
marker with memcpy_fromio() when the GART BO kmap is I/O memory, and updates
amdgpu_device_fill_reset_magic() and amdgpu_device_check_vram_lost() to use
it.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index 557292ea265f7..43e49385aa330 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> @@ -2612,34 +2612,40 @@ static int amdgpu_device_ip_init(struct amdgpu_de=
vice *adev)
>  	return r;
>  }
> =20
> +static void amdgpu_device_read_reset_magic(struct amdgpu_device *adev,
> +					   u8 *magic)
> +{
> +	if (amdgpu_bo_kmap_is_iomem(adev->gart.bo))
> +		memcpy_fromio(magic, (const void __iomem *)adev->gart.ptr,
> +			      AMDGPU_RESET_MAGIC_NUM);
> +	else
> +		memcpy(magic, adev->gart.ptr, AMDGPU_RESET_MAGIC_NUM);
> +}

[Severity: Low]
Does this cast of adev->gart.ptr need __force to avoid a Sparse warning?
struct amdgpu_gart declares ptr as a plain void *, so casting it directly to
const void __iomem * triggers an address-space warning under C=3D1 builds.
Using (const void __force __iomem *)adev->gart.ptr avoids the warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-patchdrop-=
drm-radeon-use-i-o-accessors-for-the-vce-gl54y-v1-0-141d39615d7d@aurorasili=
con.org?part=3D4
