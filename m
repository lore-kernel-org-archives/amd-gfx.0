Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B29A7606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 19:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LT0IIOcQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5CDB310EE5E;
	Mon, 21 Dec 2026 19:35:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF58710EE5E;
 Mon, 21 Dec 2026 19:35:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5C9B36110E;
 Mon, 21 Dec 2026 19:35:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAB501F000D9;
 Mon, 21 Dec 2026 19:35:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797881729;
 bh=E+Laa4504enHuqpA4NYwY4IeGnaAkuc46lS5oF+qCZE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LT0IIOcQi8VsYthmyNz7cSwNhsJO3Oq02SRpa0LqZsMgLNN9CG8L6RI3Gn4Q+yCal
 SoHFqBaZqse7XMlJEyWHZbCJ0ZE5hAbE/+ripic2TPc1Xh+Xev1ryNXREZvZh1CuDl
 5Mm6kOnSuybNCnTqMuIwJWyCTKo1uj3K2uHjgNbhxI8df22PSmUg/DMxXoqHLgJULt
 Msc802ka7vcy7DHtlzgBpOHicV0SbHU2Q0Vwp4l13g0AP8FqB+kedYcZyqu8utQlPh
 Vy6pcF8WZsIDgfT2Duen4pKJvsjWSUQIkkmPT2wuqw6LgvyQjphtgLpSTKV+PcBQiv
 +DXPyrXTWCRhA==
Message-ID: <sashiko-outbox-282926@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] drm/amdgpu: Use discovered mmhub inst_mask
 for v4_2_0
To: "Sasha Levin" <sashal@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261221171316.1184659-901-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-901-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 19:35:28 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/amdgpu: vmhubs_mask mismatch in gmc_v12_0_sw_init() causes
  NULL deref
- [Medium] drm/amdgpu: mmhub.inst_mask omits harvest clearing for
  harvested MMHUBs
--

commit 56b1edbdc7772b8c7a7f85b562f0fb8766f99716
Author: Hawking Zhang <Hawking.Zhang@amd.com>

drm/amdgpu: Use discovered mmhub inst_mask for v4_2_0

This commit tracks discovered MMHUB instances in adev->mmhub.inst_mask and
uses that mask instead of adev->aid_mask in mmhub v4_2_0 programming paths.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/=
drm/amd/amdgpu/amdgpu_discovery.c
> index 6d9a3e3b35468..dfbf86965b2cb 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c

[ ... ]

> @@ -1862,6 +1863,16 @@ static int amdgpu_discovery_reg_base_init(struct a=
mdgpu_device *adev)
>  				}
>  				ip->revision &=3D ~0xc0;
>  			}
> +
> +			if (le16_to_cpu(ip->hw_id) =3D=3D MMHUB_HWID) {
> +				if (inst < AMDGPU_MAX_MMHUB_INSTANCES)
> +					adev->mmhub.inst_mask |=3D BIT(inst);
> +				else
> +					dev_err(adev->dev, "Too many MMHUB instances: %d vs %d\n",
> +						inst + 1,
> +						AMDGPU_MAX_MMHUB_INSTANCES);
> +			}

[Severity: Medium]
Does this leave harvested MMHUB instances set in adev->mmhub.inst_mask?

amdgpu_discovery_set_ip_blocks() calls amdgpu_discovery_reg_base_init()
before amdgpu_discovery_harvest_ip(), and
amdgpu_discovery_read_from_harvest_table() has no MMHUB_HWID case to clear
harvested bits from adev->mmhub.inst_mask.  Previously, mmhub_v4_2_0 used
adev->aid_mask, which soc_v1_0_init_soc_config() computes from the already
harvested adev->gfx.xcc_mask.

On SKUs with a harvested MMHUB instance, mmhub_v4_2_0 will now issue MMIO
reads and writes to disabled hardware during probe or GART setup.  Should
the upstream follow-up commit that clears harvested MMHUB instances in
amdgpu_discovery_read_from_harvest_table() also be backported here?

> diff --git a/drivers/gpu/drm/amd/amdgpu/mmhub_v4_2_0.c b/drivers/gpu/drm/=
amd/amdgpu/mmhub_v4_2_0.c
> index 5827c758b373d..cb9d78a316d97 100644
> --- a/drivers/gpu/drm/amd/amdgpu/mmhub_v4_2_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/mmhub_v4_2_0.c

[ ... ]

> @@ -814,10 +803,7 @@ static void mmhub_v4_2_0_mid_init(struct amdgpu_devi=
ce *adev,
> =20
>  static void mmhub_v4_2_0_init(struct amdgpu_device *adev)
>  {
> -	uint32_t mid_mask;
> -
> -	mid_mask =3D adev->aid_mask;
> -	mmhub_v4_2_0_mid_init(adev, mid_mask);
> +	mmhub_v4_2_0_mid_init(adev, adev->mmhub.inst_mask);

[Severity: High]
Can this leave adev->vmhubs_mask pointing at uninitialized adev->vmhub[]
entries and cause a NULL pointer dereference?

mmhub_v4_2_0_init() now initializes adev->vmhub[AMDGPU_MMHUB0(i)] only for
bits set in adev->mmhub.inst_mask, leaving other slots zeroed with
vmhub_funcs =3D=3D NULL and vm_context0_cntl =3D=3D 0.  In this tree,
gmc_v12_0_sw_init() still sets adev->vmhubs_mask from adev->aid_mask:

drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c:gmc_v12_0_sw_init() {
	...
	case IP_VERSION(12, 1, 0):
		bitmap_set(adev->vmhubs_mask, AMDGPU_GFXHUB(0),
				NUM_XCC(adev->gfx.xcc_mask));
		for (i =3D 0; i < hweight32(adev->aid_mask); i++)
			set_bit(AMDGPU_MMHUB0(i), adev->vmhubs_mask);
	...
}

On GC 12.1.0 hardware with more AIDs than MIDs (or a sparse
adev->mmhub.inst_mask), adev->vmhubs_mask still includes AMDGPU_MMHUB0(i)
slots that mmhub_v4_2_0_init() skipped.  When amdgpu_gart_invalidate_tlb()
runs gmc_v12_1_flush_gpu_tlb() or gmc_v12_1_flush_vm_hub() over
adev->vmhubs_mask, it dereferences hub->vmhub_funcs->get_invalidate_req()
on those zeroed entries and crashes with a NULL pointer dereference.

gmc_v12_1_vm_fault_interrupt_state() also performs MMIO read-modify-writes
at register offsets 0..15 when hub->vm_context0_cntl is 0 on those slots.
Should the companion upstream commit that updates gmc_v12_0_sw_init() to
populate adev->vmhubs_mask from adev->mmhub.inst_mask be backported
together with this patch?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-901-sashal@kernel.org?part=3D1
