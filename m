Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9575B606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRKm0ndj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 36E261139DB;
	Fri, 18 Dec 2026 18:40:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 265951139DB
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:40:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0C2EF4533D;
 Fri, 18 Dec 2026 18:40:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0FAF1F000D9;
 Fri, 18 Dec 2026 18:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797619215;
 bh=Cu9YxTHp/T/EeX3dTdUvEXGNysfDIdNSFpS2roDaLwE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=XRKm0ndj65T50SpVrgqiBYjb2bbN7CNTn2YMLVuC9ha2vKXk0YjDTOLbMKnKdIYRS
 FhxU4QW0kXGmKqDpatu1rQvMmD5qkjFWehNM739+QIeMMdZJ5gsSI0hLI5i++UAyoQ
 uxrFtisCVCs9m89bjcPpckTpFfZIJ6bcTAeMvZG//iHCEOlTJAJO/6UPotqk4atyPD
 XMbTMon2QhWpg4Jo0ouyHukquVzOMSCZHvmNNn3N/sWdIeHAMpHphHv79FWHdjuaBE
 7i+qS8GKDVqwkgGBSeURNcMhhcSpEXQ79Fp70DycLD/UM48Bj+eV35ooRrbRhdZ/U1
 DIosN9vihqK/A==
Message-ID: <sashiko-outbox-278413@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] drm/amdgpu: gate per-queue reset behind debug mask
 for sdma 8.0
To: "Alex Deucher" <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218182805.1352177-2-alexander.deucher@amd.com>
References: <20261218182805.1352177-1-alexander.deucher@amd.com>
 <20261218182805.1352177-2-alexander.deucher@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:40:15 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: sdma_v8_0_sw_init() leaves per-queue reset
  enabled by default
--

commit a9d4b006849502b55b5bdcc33b542f3796d0b5e1
Author: Kevin Wang <kevin.wang@amd.com>

drm/amdgpu: gate per-queue reset behind debug mask for sdma 8.0

This commit guards setting AMDGPU_RESET_TYPE_PER_QUEUE in
sdma_v8_0_sw_init() with !amdgpu_sriov_vf(adev) and
!adev->debug_disable_gpu_ring_reset.

> diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c b/drivers/gpu/drm/amd=
/amdgpu/sdma_v8_0.c
> index 1beacce781c24..58d59cf76a220 100644
> --- a/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
> @@ -1345,7 +1345,9 @@ static int sdma_v8_0_sw_init(struct amdgpu_ip_block=
 *ip_block)
>
>  	adev->sdma.supported_reset =3D
>  		amdgpu_get_soft_full_reset_mask(&adev->sdma.instance[0].ring);
> -	adev->sdma.supported_reset |=3D AMDGPU_RESET_TYPE_PER_QUEUE;
> +	if (!amdgpu_sriov_vf(adev) &&
> +	    !adev->debug_disable_gpu_ring_reset)
> +		adev->sdma.supported_reset |=3D AMDGPU_RESET_TYPE_PER_QUEUE;
>
>  	r =3D amdgpu_sdma_sysfs_reset_mask_init(adev);
>  	if (r)

[Severity: Medium]
Does checking !adev->debug_disable_gpu_ring_reset leave
AMDGPU_RESET_TYPE_PER_QUEUE enabled by default on bare metal?

The commit message states this disables SDMA 8.0 per-queue reset behind
debug_mask, but amdgpu_debug_mask defaults to 0 and
debug_disable_gpu_ring_reset is an opt-out flag.  Should this gate on
adev->debug_exp_resets instead, or is opt-out behavior intended?

The !amdgpu_sriov_vf(adev) check is also unmentioned in the commit
message, and omitting AMDGPU_RESET_TYPE_PER_QUEUE on SR-IOV VFs changes
sysfs sdma_reset_mask and forces amdgpu_userq_hang_detect_work() to fall
back to a full GPU reset for SDMA user queues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218182805.1352=
177-1-alexander.deucher@amd.com?part=3D2
