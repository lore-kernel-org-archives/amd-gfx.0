Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85D0606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 13:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJCQvdnv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4BDB510E3F6;
	Sun, 13 Dec 2026 13:34:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA6B110E3F6
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 13:34:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E861A600C8;
 Sun, 13 Dec 2026 13:34:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CBD61F00936;
 Sun, 13 Dec 2026 13:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797168857;
 bh=zCm9RbKCV7tdfxPqcxMyT6LF1NDgWgvnL82eXZLTpy4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=cJCQvdnvBIkXHG9rFU9Xh663hwqZKGxTG1sDHUT7R90lr5aMBR846h21x5cCI5K1T
 7WM8SK8wCviwrlpeNEaDh6C9YnmPv7EDjkd1q9bwvsmlWJTOlvWUKkKJuNCFMuZIKR
 HVXULpCKI8MJJG9hmSaoC5vZ9oXXklN67WStWvE7cIYbLu9YHp+gx7M45q/g8K+bcK
 0fw0iDa9JkGR7MvKjUBVhp8e++hLuj8MC5FXSmAgTYgsHsxrhddfVC8UywPDJpiqa2
 VUbNyo0kNqdoeVveoH0jdV+VcPmZ0sQdkJFfOAGDc27ioZq5Yg2Z1+VNPr/ciyPwRE
 5sVbwOrg2IT8Q==
Message-ID: <sashiko-outbox-266820@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/9] drm/amd/pm: add NVE slice power control
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261211183129.3936196-2-ruijing.dong@amd.com>
References: <20261211183129.3936196-1-ruijing.dong@amd.com>
 <20261211183129.3936196-2-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 13:34:17 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/amd/pm: unlocked smu->nve_slices update in smu_resume()
  races with sysfs
- [Low] drm/amd/pm: smu_nve_force_clk_levels() skips DPM_NVE check when
  slice is off
- [Low] drm/amd/pm: smu_nve_force_clk_levels() accepts mask 0 and
  desyncs clk_mask
- [Low] drm/amd/pm: smu_reset_nve_clk_limits() ignores NVE clock reset
  errors
- [Low] drm/amd/pm: smu_nve_set_soft_freq() desyncs limits on partial
  failure
- [Low] drm/amd/pm: smu_hw_fini() rolls back partial NVE slice turn-off
--

commit 596a83c38ed441d9a33e1fa17a700dde04714f53
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice power control

This commit adds amdgpu_dpm_set_nve_slices() to turn the NVE clock slices
(base, ENC, DEC) on and off, along with pp_dpm_nveclk1..3 sysfs attributes
and SMU 15.0 helpers to configure NVE soft clock limits.

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c b/drivers/gpu/drm/=
amd/pm/swsmu/amdgpu_smu.c
> index e679b95a3bf37..22a38700df419 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c

[ ... ]

> @@ -2245,6 +2248,12 @@ static int smu_hw_fini(struct amdgpu_ip_block *ip_=
block)
>  	if (!smu->pm_enabled)
>  		return 0;
> =20
> +	if (smu->nve_slices.on) {
> +		dev_warn(adev->dev, "NVE slices 0x%x on at hw_fini\n",
> +			 smu->nve_slices.on);
> +		smu_set_nve_slices(smu, smu->nve_slices.on, false);
> +	}
> +

[Severity: Low]
Should smu_hw_fini() avoid triggering the split turn-off rollback in
smu_set_nve_slices()?

If a split turn-off backend turns off ENC/DEC and then fails to turn off
the BASE slice, smu_set_nve_slices() powers ENC/DEC back on and reapplies
cached soft clock limits right before smu_hw_fini() clears
adev->pm.dpm_enabled and tears down the SMU.  During teardown, skipping
the rollback would leave the already-disabled slices off.

[ ... ]

> @@ -2342,6 +2355,9 @@ static int smu_resume(struct amdgpu_ip_block *ip_bl=
ock)
> =20
>  	dev_info(adev->dev, "SMU is resuming...\n");
> =20
> +	if (!adev->in_s0ix)
> +		smu->nve_slices.on =3D 0;
> +
>  	ret =3D smu_start_smc_engine(smu);

[Severity: Medium]
Can smu_resume() race with concurrent pp_dpm_nveclk1..3 sysfs accesses on
smu->nve_slices?

struct smu_nve_slices is documented as protected by adev->pm.mutex, which
sysfs handlers hold.  However, amdgpu_pm_dev_state_check() checks
amdgpu_in_reset() without holding adev->reset_domain->sem, and during GPU
reset smu_suspend() and smu_resume() access smu->nve_slices without taking
adev->pm.mutex:

CPU0 (sysfs)                      CPU1 (GPU reset)
amdgpu_set_pp_dpm_nveclk1()
  amdgpu_pm_dev_state_check()
  mutex_lock(&adev->pm.mutex)
  smu_force_smuclk_levels()
                                  amdgpu_device_gpu_recover()
                                    smu_suspend()
                                    ...
                                    smu_resume()
                                      smu->nve_slices.on =3D 0
                                      smu_v15_0_init_nve_slices()
                                        memset(table, 0, ...)
                                        table->count =3D lvl[s]
    smu_nve_force_clk_levels()
      min_mhz =3D dpm_levels[].value  <-- reads 0 MHz (data race)
                                        dpm_levels[j].value =3D ...

Because smu_v15_0_init_nve_slices() zeros nve->table[i] in place and sets
table->count before filling dpm_levels[j].value, a concurrent sysfs write
can read 0 MHz levels and cache or send 0 MHz to PMFW, and a concurrent
sysfs read can report torn 0 MHz entries.

[ ... ]

> @@ -2660,6 +2676,78 @@ static enum amd_dpm_forced_level smu_get_performan=
ce_level(void *handle)
>  	return smu_dpm_ctx->dpm_level;
>  }
> =20
> +/* PMFW rejects a max below the current min. */
> +static int smu_nve_set_soft_freq(struct smu_context *smu, int slice,
> +				 uint32_t min_mhz, uint32_t max_mhz)
> +{
> +	const struct pptable_funcs *funcs =3D smu->ppt_funcs;
> +	uint32_t lowest =3D smu->nve_slices.table[slice].dpm_levels[0].value;
> +	int ret;
> +
> +	ret =3D funcs->set_nve_soft_min(smu, slice, lowest);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D funcs->set_nve_soft_max(smu, slice, max_mhz);
> +	if (ret || min_mhz =3D=3D lowest)
> +		return ret;
> +
> +	return funcs->set_nve_soft_min(smu, slice, min_mhz);
> +}

[Severity: Low]
Does a partial failure in smu_nve_set_soft_freq() leave PMFW limits out of
sync with nve->soft_max_mhz[]?

If set_nve_soft_max() succeeds and the second set_nve_soft_min() fails,
smu_nve_force_clk_levels() returns early without updating
nve->soft_max_mhz[slice].  When soft_max_mhz[slice] was 0, PMFW remains
clamped at max_mhz while smu_reset_nve_clk_limits() skips that slice on
exiting manual DPM mode, leaving it clamped until the slice power-cycles.

> +static int smu_nve_force_clk_levels(struct smu_context *smu,
> +				    enum smu_clk_type clk_type, uint32_t mask)
> +{
> +	struct smu_nve_slices *nve =3D &smu->nve_slices;
> +	int slice =3D smu_nve_clk_to_slice(nve, clk_type);
> +	struct smu_dpm_table *dpm_table;
> +	uint32_t min_level =3D mask ? (ffs(mask) - 1) : 0;
> +	uint32_t max_level =3D mask ? (fls(mask) - 1) : 0;

[Severity: Low]
Should smu_nve_force_clk_levels() reject mask =3D=3D 0 with -EINVAL?

Writing leading whitespace (for example " " or " 2") to pp_dpm_nveclk1..3
passes amdgpu_read_mask() with *mask =3D=3D 0.  Mapping mask =3D=3D 0 to le=
vel 0
silently pins the slice to level 0 in nve->soft_min_mhz/soft_max_mhz while
smu_force_smuclk_levels() stores 0 in user_dpm_profile.clk_mask[clk_type],
leaving the saved profile out of sync with the cached NVE limits.

[ ... ]

> +	if (nve->on & BIT(slice)) {
> +		ret =3D smu_nve_set_soft_freq(smu, slice, min_mhz, max_mhz);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	nve->soft_min_mhz[slice] =3D min_mhz;
> +	nve->soft_max_mhz[slice] =3D max_mhz;
> +
> +	return 0;
> +}

[Severity: Low]
Should SMU_FEATURE_DPM_NVE_BIT also be checked when the slice is powered
off?

Currently that check only runs inside smu_v15_0_set_nve_soft_min() and
smu_v15_0_set_nve_soft_max().  When DPM_NVE is disabled in PMFW, writes to
pp_dpm_nveclk1..3 fail if the slice is active, but succeed and cache soft
limits if the slice is powered off, causing smu_set_nve_slices() to log a
warning on every later slice turn-on without clearing those limits.

> +static void smu_reset_nve_clk_limits(struct smu_context *smu)
> +{
> +	struct smu_nve_slices *nve =3D &smu->nve_slices;
> +	int i;
> +
> +	for (i =3D 0; i < SMU_NVE_NUM_SLICES; i++) {
> +		if (!nve->soft_max_mhz[i])
> +			continue;
> +		if (nve->table[i].count)
> +			smu_nve_force_clk_levels(smu, SMU_NVECLK1 + nve->slot[i],
> +						 GENMASK(nve->table[i].count - 1, 0));
> +		nve->soft_min_mhz[i] =3D 0;
> +		nve->soft_max_mhz[i] =3D 0;
> +	}
> +}

[Severity: Low]
Should smu_reset_nve_clk_limits() check or log errors from
smu_nve_force_clk_levels()?

If unclamping an active slice fails in PMFW (for instance SMU_RESP_CMD_FAIL,
which smu_cmn does not log) when leaving manual DPM mode, the failure is
completely silent while the slice stays clamped until it power-cycles, and
clearing soft_max_mhz[i] prevents later transitions from retrying.  Logging
a warning on failure as smu_set_nve_slices() does would at least surface it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211183129.3936=
196-1-ruijing.dong@amd.com?part=3D1
