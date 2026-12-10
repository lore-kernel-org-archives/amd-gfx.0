Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7740C606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 10:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X/92h3Xo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F1693112A02;
	Thu, 10 Dec 2026 10:57:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AABB6112952;
 Thu, 10 Dec 2026 10:57:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5B7604018E;
 Thu, 10 Dec 2026 10:57:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2474F1F00936;
 Thu, 10 Dec 2026 10:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796900261;
 bh=lOSZcxM1NVADKiIRlaXy7MaSXdoLFfSOcUO1K3Ekzws=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=X/92h3Xo8WAW/Nv0bmR/zB8M27h1Sv3tb/sDWghaGlM/UAISnISEMnNII85GXLloK
 BJw1NQljzQS3UrURkUOJKdjURqjoxbmxulQ+p9R0e8j/GUATX33Hd9UcvU9wvHAmKO
 QvHA0l28E++yJHH40IM+C5u8IaMaK2fGahssnYV0WQnVH/D8yFoVzJkQtWB39zHksy
 3eua8cfzVV9aNeRYuOsLJBCQNQhvursOROZY3R8pGwlfMXVQnyBVtcant+6tDbZ+aJ
 1nGolRvCtky9jZaWjXxir0dCiLFTUrvBwE+t8xm5+4o+QZmjqgVtTXyy82Fa9ENVJj
 WOe670g3DIbag==
Message-ID: <sashiko-outbox-260861@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] drm/amd/pm: stop disabling overdrive on Carrizo
 and Stoney
To: "Joshua Horne" <hornejd@etsu.edu>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-smu8-overdrive-v4-3-24f71f1ad13a@etsu.edu>
References: <20261210-smu8-overdrive-v4-0-24f71f1ad13a@etsu.edu>
 <20261210-smu8-overdrive-v4-3-24f71f1ad13a@etsu.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 10:57:40 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amd/pm: smu8_get_sclk_level() returns invalid SMU index
  after OD edits
- [Low] drm/amd/pm: smu8 OD_RANGE upper bound conflicts with commit
  check on fused parts
--

commit c9817b3454d50d64b2e73b45300996438ce7a664
Author: Joshua Horne <hornejd@etsu.edu>

drm/amd/pm: stop disabling overdrive on Carrizo and Stoney

This commit re-enables overdrive on Carrizo and Stoney APUs so that
PP_OVERDRIVE_MASK in amdgpu.ppfeaturemask controls it, and documents the
pp_od_clk_voltage format for those APUs.

> diff --git a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c b/drivers/gpu=
/drm/amd/pm/powerplay/hwmgr/hwmgr.c
> index 4d553be56396f..1567b8fa2a6b7 100644
> --- a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c
> +++ b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c
> @@ -120,7 +120,6 @@ int hwmgr_early_init(struct pp_hwmgr *hwmgr)
>  		break;
>  	case AMDGPU_FAMILY_CZ:
>  		adev->pm.pp_feature &=3D ~PP_GFXOFF_MASK;
> -		hwmgr->od_enabled =3D false;
>  		hwmgr->smumgr_funcs =3D &smu8_smu_funcs;
>  		hwmgr->feature_mask &=3D ~PP_GFXOFF_MASK;
>  		smu8_init_function_pointers(hwmgr);

[Severity: Medium]
Can enabling overdrive here send out-of-range SCLK level indices to the
SMU?

smu8_get_sclk_level() does not clamp its returned index to the enabled
levels.  If all SCLK levels are underclocked below min_core_set_clock,
smu8_od_upload_sclk_table() clears hard_min_clk so
smu8_update_sclk_limit() sends table->count via PPSMC_MSG_SetSclkHardMin.

Likewise, on resume smu8_program_bootup_state() looks up
bootup_engine_clock against the edited table and can send 0xffffffff via
PPSMC_MSG_SetSclkSoftMax if level 0 was raised above it.  Invalid level
indices can cause SMU message failures or broken DPM clock enforcement.

Commit "drm/amd/pm: allow editing the smu8 overdrive sclk table" notes a
prerequisite fix ("drm/amd/pm: keep smu8 sclk level lookups within the
table") for this, but that change is not present in the tree.

[Severity: Low]
Will smu8_od_commit_sclk_table() reject valid OD_RANGE edits on fused
parts where smu8_get_max_sclk_level() is smaller than vddc_table->count?

smu8_init_od_settings() exposes only od->num_of_pl levels, while leaving
a non-zero VBIOS overdriveLimit.engineClock uncapped against the hidden
entry at table->entries[od->num_of_pl].clk.

Because smu8_od_commit_sclk_table() checks monotonicity across all
table->count entries, committing a top-level clock at or above that
hidden entry fails with -EINVAL.  If disabled trailing VBIOS slots are
zero or non-increasing, every commit including reset fails with -EINVAL.

Checking monotonicity only up to od->num_of_pl would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-smu8-overd=
rive-v4-0-24f71f1ad13a@etsu.edu?part=3D3
