Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E9B606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 06:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luOSqMvs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D109810E83C;
	Thu, 10 Dec 2026 06:32:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 168BE10E83C
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 06:32:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BE80944F8F;
 Thu, 10 Dec 2026 06:32:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90BEA1F00936;
 Thu, 10 Dec 2026 06:32:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796884360;
 bh=d0WtPsB2hcU55hWV5xyAtVZe9iYskwTke/pu2RcS6Q8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=luOSqMvsi6exfbWuTMFRQ3w1K6m6bEUcqD5FVrIvO1tWHK5DJlbt1lXBZ94CfvUdB
 g1f55axmRiv/a/r145C8es9yFUymgo7Lb1Y878wpY3WtHk4Lz5u3hRbKUTxbg1+agm
 3TN8S+2lu083x8GgQzg9R5clVNVNqmCGMrYMQYF+zcnnlWW8el9TjG5tRi+h1AkX3u
 GmQBGoDbA1n8QpqcrpkFBvKJUd3FMj0LJqMP0X+3qKdYR84GaNzybjReEtxp5RDWS2
 WHmOpHyyOC6t6fl5ktjzjkm3Ug1nX0xA/WPJPzp3l2ey7trOJ8pPXIwj9tP9DvL63G
 RMpnYpgJvxRow==
Message-ID: <sashiko-outbox-260318@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: Use the physical XCC instance in
 gmc_v12_1_flush_vm_hub
To: "YuBiao Wang" <YuBiao.Wang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261210062030.3586649-1-YuBiao.Wang@amd.com>
References: <20261210062030.3586649-1-YuBiao.Wang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 06:32:39 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/amdgpu: soc_v1_0_init_soc_config() leaves ip_map identity
  on GC 12.1.0
- [Low] drm/amdgpu: missing Fixes trailer for gmc_v12_1_flush_vm_hub()
  bug fix
--

commit b4f343805788f4ffcdd3813bb9928ddd375226de
Author: YuBiao Wang <YuBiao.Wang@amd.com>

> drm/amdgpu: Use the physical XCC instance in gmc_v12_1_flush_vm_hub
>
> The GFXHUB flush passes the logical hub index as the register access
> instance, so on a VF with harvested XCCs the RLCG/VFi path selects the
> wrong XCC and rejects harvested ones ("VFi invalid XCC"). Map the hub
> index through GET_INST(GC, ...) before using it.
>
> Signed-off-by: YuBiao Wang <YuBiao.Wang@amd.com>

[Severity: Low]
This is a bug fix for the GFXHUB instance calculation in
gmc_v12_1_flush_vm_hub().  Should this include:

  Fixes: 89749f1d9e07 ("drm/amdgpu: fix VFI XCC addressing for gmc v12_1 VM=
 invalidation")

> diff --git a/drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c b/drivers/gpu/drm/amd=
/amdgpu/gmc_v12_1.c
> index 507a9c52ccd1f..d8ddde97dc9ce 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c
> @@ -295,7 +295,8 @@ static void gmc_v12_1_flush_vm_hub(struct amdgpu_devi=
ce *adev, uint32_t vmid,
>  	unsigned int i;
>  	u32 inst;
> =20
> -	inst =3D AMDGPU_IS_GFXHUB(vmhub) ? vmhub - AMDGPU_GFXHUB_START : 0;
> +	inst =3D AMDGPU_IS_GFXHUB(vmhub) ?
> +	       GET_INST(GC, vmhub - AMDGPU_GFXHUB_START) : 0;
> =20
>  	spin_lock(&adev->gmc.invalidate_lock);

[Severity: High]
Does GET_INST(GC, ...) translate to physical XCC IDs on GC 12.1.0?

For IP_VERSION(12, 1, 0), amdgpu_discovery_init_soc_config() calls
soc_v1_0_init_soc_config(), which only calls amdgpu_ip_map_init().  Since
789551e08ebe ("drm/amdgpu: Extend logical to device instance lookup to all
devices"), that only sets an identity table.

Only aqua_vanjaram.c overrides adev->ip_map.dev_inst from hardware masks,
so GET_INST() returns the logical index unchanged on GC 12.1.0.  On a VF
with harvested XCCs, amdgpu_virt_rlcg_vfi_reg_rw() still rejects harvested
indices, leaving the XCC unflushed and timing out under invalidate_lock.

soc_v1_0_init_soc_config() needs to populate adev->ip_map.dev_inst from
the discovered instance masks (such as adev->gfx.xcc_mask) for GET_INST()
to map logical indices to physical instances.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210062030.3586=
649-1-YuBiao.Wang@amd.com?part=3D1
