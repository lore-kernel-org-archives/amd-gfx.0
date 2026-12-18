Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2680606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 01:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQm5wKwF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7FBA910E4EE;
	Fri, 18 Dec 2026 01:49:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B07C910E4EE
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 01:49:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 24CA96119B;
 Fri, 18 Dec 2026 01:49:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C02C01F000D9;
 Fri, 18 Dec 2026 01:49:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797558577;
 bh=j+kp+RPXM/5iljAn5Avn0x3RBgmNnPNcGq1DfqjOGt0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=hQm5wKwFP0gtTlvnhzSAfZBU6/2dzdlEGIoDoKKqibmQVzNIbrnKchkJ/muyyB6u+
 yQXmKksOtW4dwcHVYGwBspIjzEIZiu7uY8cxmK65RIQ6G29axuOkPOP6vvIivo5ynW
 78b/+M7UR1kW7KYXZaYdlDYmAQRsIDQ3vhKjAsmiDBJ5hPYq46C1Af7+HvsRoXphTz
 PCC1uc1WRNM6nzH2dCwf5O+EDzPMxlY7lUGgBRqAP3zTilLbRpjZIIi710AIUrYpFM
 8PFrV8ohPLTYs9AcKJgy8TlkXWcGuvitK1VyTBziwRvI9V+5g+8ihVHu/8gke6BioW
 eA1FGsszNLPPA==
Message-ID: <sashiko-outbox-276530@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 03/10] drm/amd/pm: add NVE slice power control for
 SMU 15.0.5
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218012158.2695472-4-ruijing.dong@amd.com>
References: <20261218012158.2695472-1-ruijing.dong@amd.com>
 <20261218012158.2695472-4-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 01:49:37 +0000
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
- [Medium] drm/amd/pm: unlocked read of smu->nve_slices in
  smu_v15_0_0_emit_clk_levels()
--

commit 1a7105ac0c74d41f637f1ba20419c14794b883d6
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice power control for SMU 15.0.5

This commit adds NVE slice power control messages, clock table parsing,
and sysfs clock level emission for SMU 15.0.5, using 96 feature bits to
cover the NVE DPM bit.

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c b/drive=
rs/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c
> index facb7ddf904cc..12ad2898667f8 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c

[ ... ]

> @@ -1292,6 +1330,18 @@
>  					      cur_value =3D=3D value ? "*" : "");
>  		}
>  		break;
> +	case SMU_NVECLK1:
> +	case SMU_NVECLK2:
> +	case SMU_NVECLK3:
> +		/* PMFW reports no NVE clock, so no level is marked as current. */
> +		table =3D smu_nve_clk_table(&smu->nve_slices, clk_type);
> +		if (!table || !table->count)
> +			return -ENOENT;
> +
> +		for (i =3D 0; i < table->count; i++)
> +			size +=3D sysfs_emit_at(buf, size, "%d: %uMhz\n", i,
> +					      table->dpm_levels[i].value);
> +		break;
>  	case SMU_GFXCLK:
>  	case SMU_SCLK:
>  		ret =3D smu_v15_0_0_get_current_clk_freq(smu, clk_type, &cur_value);

[Severity: Medium]
Does smu_v15_0_0_emit_clk_levels() need to hold smu->nve_slices.lock here?

amdgpu_dpm_emit_clock_levels() only holds adev->pm.mutex, whereas
smu_v15_0_init_nve_slices() clears and repopulates nve->slot[] and
nve->table[] under smu->nve_slices.lock during GPU reset recovery without
taking adev->pm.mutex:

CPU0                                  CPU1
amdgpu_dpm_emit_clock_levels()
  mutex_lock(&adev->pm.mutex)
  smu_v15_0_0_emit_clk_levels()
                                      smu_resume()
                                        ...
                                        smu_v15_0_init_nve_slices()
                                          guard(mutex)(&nve->lock)
                                          memset(table, 0, ...)
                                          table->count =3D lvl[s]
    smu_nve_clk_table(...)
    table->dpm_levels[i].value        <-- data race (reads 0 MHz)
                                          table->dpm_levels[j].value =3D ...

An unlocked sysfs read of pp_dpm_nveclk1..3 racing with GPU reset resume
can observe torn table state, such as a non-zero table->count with 0 MHz
levels or a count change between the check and the loop.

Taking guard(mutex)(&smu->nve_slices.lock) in this case closes the race
and matches the adev->pm.mutex -> smu->nve_slices.lock lock ordering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218012158.2695=
472-1-ruijing.dong@amd.com?part=3D3
