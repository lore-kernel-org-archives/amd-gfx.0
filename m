Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA869606A320
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 22:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AYJbDhZM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 595AC112CA9;
	Wed, 16 Dec 2026 22:52:20 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 51481112CA2
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 22:52:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0D3A543AA3;
 Wed, 16 Dec 2026 22:52:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D09C01F01567;
 Wed, 16 Dec 2026 22:52:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797461533;
 bh=wfVDtpJIRdZwvYOhHqBueSp/BEZzRRsMWVcJkA6MeI4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=AYJbDhZM1hirqxwaYZK7IzCWXvxDz53Rbub9Z7i93eq/7cu+YVyvilWE0178X/2Wf
 fRWruzOXaFNM0c/f2Lem26O4HxUbNbxsCxp7vFgaYVzppPhqickYpR9bLJNoKeDuKu
 nqgl31lUF5rjig+CiD3cubW9en8aD6hNP+81Y5vZvxGsFPFUbOklTkGGR+Uz7Z9G7x
 Hv/ZEI4WQUTDuN+cU2nMaoA4DgvGZ0b4DVp0sTSaBMiNlj53zCD225wUH21Yj1zMqA
 RkPHcS9HkptCxy4BWJIAj5ub0EGbNONYfiv1br1lupycMvQzjylbdM4W8JZLdin3VX
 vSpX47opxnEhw==
Message-ID: <sashiko-outbox-274140@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 1/9] drm/amd/pm: add NVE slice power control
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216222949.615093-2-ruijing.dong@amd.com>
References: <20261216222949.615093-1-ruijing.dong@amd.com>
 <20261216222949.615093-2-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 22:52:13 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amd/pm: dpm_enabled TOCTOU race with smu_suspend() on NVE
  soft-freq sysfs
--

commit 5cbe3581ab681e0e4da6729cad86a5398a3da786
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice power control

This patch adds amdgpu_dpm_set_nve_slices() for toggling NVE clock slices
and exposes pp_dpm_nveclk1..3 sysfs attributes for controlling per-slice
soft frequency limits.

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c b/drivers/gpu/drm/=
amd/pm/swsmu/amdgpu_smu.c
> index e679b95a3bf37..865030708833b 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
[ ... ]
> @@ -2304,6 +2324,17 @@ static int smu_suspend(struct amdgpu_ip_block *ip_=
block)
>  	if (!smu->pm_enabled)
>  		return 0;
> =20
> +	scoped_guard(mutex, &nve->lock) {
> +		if (nve->on) {
> +			dev_warn(adev->dev, "NVE slices 0x%x on at suspend\n",
> +				 nve->on);
> +			/* Not on S0ix: the NVE block keeps its slice mask over S0ix. */
> +			if (!adev->in_s0ix)
> +				smu_set_nve_slices_internal(smu, nve->on,
> +							    false, false);
> +		}
> +	}
> +
>  	adev->pm.dpm_enabled =3D false;
> =20
>  	ret =3D smu_smc_hw_cleanup(smu);

[Severity: Low]
Can clearing adev->pm.dpm_enabled outside nve->lock let an NVE sysfs write
send SMU soft-frequency messages concurrently with smu_smc_hw_cleanup()
during a GPU reset?

CPU0 (GPU reset)                  CPU1 (pp_dpm_nveclk1..3 write)
smu_suspend()                     smu_force_smuclk_levels()
  lock(&nve->lock)                  checks dpm_enabled (true)
  smu_set_nve_slices_internal()     smu_nve_force_clk_levels()
    fails; nve->on stays non-zero     blocks on lock(&nve->lock)
  unlock(&nve->lock)
  dpm_enabled =3D false             acquires lock(&nve->lock)
  smu_smc_hw_cleanup()              sees nve->on & BIT(slice)
                                    smu_nve_set_soft_freq()  <-- races

During GPU reset, smu_suspend() runs without adev->pm.mutex, and
smu_nve_force_clk_levels() does not re-check dpm_enabled after taking
nve->lock.  If slice turn-off fails, the waiting writer sends
SMU_MSG_SetSoftMinNve/SetSoftMaxNve during teardown and ASIC reset.

smu_hw_fini() clears dpm_enabled outside nve->lock in the same way, and
smu_reset_nve_clk_limits() similarly skips re-checking dpm_enabled under
nve->lock.

Clearing adev->pm.dpm_enabled inside the nve->lock guard in smu_suspend()
and smu_hw_fini(), and re-checking it under nve->lock in
smu_nve_force_clk_levels() and smu_reset_nve_clk_limits(), would close
this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216222949.6150=
93-1-ruijing.dong@amd.com?part=3D1
