Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A9D606A32D
	for <amd-gfx@archiver.kernel.org>; Sat, 19 Dec 2026 00:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJc8lm/N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E8A9810EB71;
	Sat, 19 Dec 2026 00:05:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3134310F2EB
 for <amd-gfx@lists.freedesktop.org>; Sat, 19 Dec 2026 00:05:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 445B961204;
 Sat, 19 Dec 2026 00:05:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB9DA1F000D9;
 Sat, 19 Dec 2026 00:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797638724;
 bh=7TH6l7lInPh7fqufbzVaR8Uo+SA4Eul0OZF0l4lCEJ4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=MJc8lm/NXVlc82NsekbsaFPTDKoEwrgWSqPvFoyejOmwAiMbAvzpUFV6rOH+NzH8M
 gAbsGfGu5zAi0hiZ1N8+jwGbDcfgKPeEIPJt5wwue/SI73TI9+WmEW3aVAFlV8PBkO
 HtSq3xjZ6JTl8WoXTcbPkerF4YeFzw4LP24SNg0U1q9DuXuZvJnODA3jFo7giI/tNd
 sbLvDDLVdANNg4DQ7B6DNGY2QyaJpl6fNFy6c0GG55bOC/t7qXWB3dKe1iz4gOvJyw
 tDF2DFfl547P/TGvaMhyuseuMPvMDhWlBqEhR2d7nvJlWGPR0Vp/svi+0559HuBmtQ
 0NUpDhlAOUipw==
Message-ID: <sashiko-outbox-278844@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 02/11] drm/amd/pm: add NVE slice helpers for SMU 15.0
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218232321.120056-3-ruijing.dong@amd.com>
References: <20261218232321.120056-1-ruijing.dong@amd.com>
 <20261218232321.120056-3-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 00:05:21 +0000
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
- [Low] drm/amd/pm: NVE slice helpers race with unlocked smu_suspend()
--

commit 11098be66f6087d04834a65cb45b97f5dcd9d03d
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice helpers for SMU 15.0

This commit adds the SMU 15.0 helpers for NVE slices, covering clock
table initialization, slice power control via TurnOnNve/TurnOffNve, and
soft min/max clock limits, along with the corresponding NVE messages,
clock types, and DPM feature definitions in smu_types.h.

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c b/drivers/gpu=
/drm/amd/pm/swsmu/smu15/smu_v15_0.c
> index e7a74b7326397..8997979d46e57 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c

[ ... ]

> +int smu_v15_0_nve_force_clk_levels(struct smu_context *smu,
> +				   enum smu_clk_type clk_type, uint32_t mask)
> +{

[ ... ]

> +	if (smu->nve_slices.on & BIT(slice)) {
> +		ret =3D smu_v15_0_nve_set_soft_freq(smu, nve, slice, min_mhz, max_mhz);
> +		if (ret) {
> +			/* Back to the limits from before this write. */
> +			if (smu_v15_0_nve_apply_soft_freq(smu, nve, slice))
> +				dev_warn(smu->adev->dev,
> +					 "NVE slice %d: clock limits not restored\n", slice);
> +			return ret;
> +		}
> +	}

[ ... ]

> +void smu_v15_0_nve_reset_clk_limits(struct smu_context *smu)
> +{
> +	struct smu_15_0_nve *nve =3D smu_v15_0_nve(smu);
> +	int i;
> +
> +	if (!nve)
> +		return;
> +
> +	for (i =3D 0; i < SMU_NVE_MAX_SLICES; i++) {
> +		if (!nve->soft_max_mhz[i])
> +			continue;
> +		nve->soft_min_mhz[i] =3D 0;
> +		nve->soft_max_mhz[i] =3D 0;
> +		if ((smu->nve_slices.on & BIT(i)) &&
> +		    smu_v15_0_nve_apply_soft_freq(smu, nve, i))
> +			dev_warn(smu->adev->dev,
> +				 "NVE slice %d: user clock limit not cleared\n", i);
> +	}
> +}

[Severity: Low]
Can these helpers race with smu_suspend() on smu->nve_slices.on and the
SMU mailbox during a GPU reset?

During GPU reset, amdgpu_device_ip_suspend_phase2() calls smu_suspend()
without adev->pm.mutex while adev->pm.dpm_enabled is still true.  If
nve_v0_5_suspend() fails to stop the slices, smu_suspend() calls
smu_set_nve_slices_internal() to turn them off before disabling DPM.

Concurrently, amdgpu_ctx_ioctl(AMDGPU_CTX_OP_SET_STABLE_PSTATE) neither
checks amdgpu_in_reset() nor holds reset_domain->sem, so it can acquire
adev->pm.mutex, pass the dpm_enabled check, and enter
smu_v15_0_nve_reset_clk_limits():

CPU0 (GPU reset)                     CPU1 (ctx ioctl)
amdgpu_device_ip_suspend_phase2()
  nve_v0_5_suspend() /* fails */
  smu_suspend() /* no pm.mutex */
    /* dpm_enabled still true */
    smu_set_nve_slices_internal()
      smu_v15_0_set_nve_slices()
        SMU_MSG_TurnOffNve
                                     amdgpu_dpm_force_performance_level()
                                       mutex_lock(&adev->pm.mutex)
                                       smu_v15_0_nve_reset_clk_limits()
                                         if (smu->nve_slices.on & BIT(i))
      nve->on &=3D ~mask  <-- data race
                                           SetSoftMinNve / SetSoftMaxNve
    adev->pm.dpm_enabled =3D false

This causes a data race on smu->nve_slices.on and can interleave
SetSoftMinNve/SetSoftMaxNve with TurnOffNve and PrepareMp1ForUnload,
causing spurious PMFW errors or mailbox timeout delays before reset.
The same window applies to smu_v15_0_nve_force_clk_levels().

Taking adev->pm.mutex in smu_suspend() around the NVE slice shutdown and
clearing adev->pm.dpm_enabled would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218232321.1200=
56-1-ruijing.dong@amd.com?part=3D2
