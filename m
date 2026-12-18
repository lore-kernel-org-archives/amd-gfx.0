Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6239606A332
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 01:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTf/RcdN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 853E510E099;
	Fri, 18 Dec 2026 01:58:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 539D710E099
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 01:58:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0F7904186B;
 Fri, 18 Dec 2026 01:58:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D436E1F000D9;
 Fri, 18 Dec 2026 01:58:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797559080;
 bh=DMKRBjM1kldIqWwNml1CbQ0AbHW7WIDB6IIeUvxT2hY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=gTf/RcdNdN38RKEQM42/Mbz1evAHIxbo2nDCK5Yvckf90h84lnIUe3i4w4saDRVYb
 5BDmOpElafAWgXea2L9CZhNV/okQSE0dGxbT4dgdeFfKrcfH6MPr1mVKfGbxDshgwk
 hbfOo9njj+2INSNRUHQIZfiqUFRSgjWBEdLIiD3hDrSuZRiG7Epom+8MqwTs3R7xZ4
 xioSw6WduwTWps5v3kW4DwhuHyX/0UDpWSRyAJQQwCSK1EaoyPJBC4aXUpo1h1sK/g
 V5SUpoXq60imbFazWoCZam9hwCei02qvMebgTET+PqZ4yOynd2a/sXEyTGSVyR2qc3
 sqxRkE/EFS+Ug==
Message-ID: <sashiko-outbox-276538@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 02/10] drm/amd/pm: add NVE slice power control
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218012158.2695472-3-ruijing.dong@amd.com>
References: <20261218012158.2695472-1-ruijing.dong@amd.com>
 <20261218012158.2695472-3-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 01:58:00 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/amd/pm: TOCTOU race clearing dpm_enabled outside
  nve_slices.lock
- [Medium] drm/amd/pm: unlocked pp_dpm_nveclk1..3 reads race with
  smu_v15_0_init_nve_slices()
- [Low] drm/amd/pm: smu_nve_force_clk_levels() accepts zero mask and
  desyncs clk_mask
- [Low] drm/amd/pm: undocumented nve_slices.lock contract on new NVE
  APIs
--

commit 4a1925387f019c5e9c65804033041442389faa33
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice power control

This commit adds amdgpu_dpm_set_nve_slices() to turn the NVE base, ENC,
and DEC slices on and off, and exposes pp_dpm_nveclk1..3 sysfs attributes
to select their clock levels.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c b/drivers/gpu/drm/=
amd/pm/swsmu/amdgpu_smu.c
> index e679b95a3bf37..1c91bfabf161d 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c

[ ... ]

> @@ -2245,6 +2253,14 @@ static int smu_hw_fini(struct amdgpu_ip_block *ip_=
block)
>  	if (!smu->pm_enabled)
>  		return 0;
> =20
> +	scoped_guard(mutex, &nve->lock) {
> +		if (nve->on) {
> +			dev_warn(adev->dev, "NVE slices 0x%x on at hw_fini\n",
> +				 nve->on);
> +			smu_set_nve_slices_internal(smu, nve->on, false, false);
> +		}
> +	}
> +
>  	adev->pm.dpm_enabled =3D false;
> =20
>  	ret =3D smu_smc_hw_cleanup(smu);

[ ... ]

> @@ -2304,6 +2321,17 @@ static int smu_suspend(struct amdgpu_ip_block *ip_=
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

[Severity: Medium]
Can a concurrent NVE clock write race with smu_suspend() or smu_hw_fini()
and send mailbox commands during SMU teardown?

smu_suspend() and smu_hw_fini() release nve->lock before clearing
adev->pm.dpm_enabled, and neither smu_nve_force_clk_levels() nor
smu_reset_nve_clk_limits() rechecks dpm_enabled under nve->lock.  During
S0ix suspend (where nve->on stays non-zero) or GPU reset, smu_suspend()
runs without adev->pm.mutex:

CPU0                              CPU1
smu_suspend()                     smu_force_smuclk_levels()
  guard(&nve->lock)                 if (!adev->pm.dpm_enabled) // false
    // S0ix: nve->on stays set      smu_nve_force_clk_levels()
  unlock(&nve->lock)                  guard(&nve->lock)
  adev->pm.dpm_enabled =3D false          if (nve->on & BIT(slice))
  smu_smc_hw_cleanup()                    smu_nve_set_soft_freq()
                                            <-- mailbox msg during cleanup

This lets SetSoftMinNve/SetSoftMaxNve run concurrently with
smu_smc_hw_cleanup(), causing SMU mailbox errors or timeouts.  Releasing
nve->lock before clearing dpm_enabled also lets a concurrent
smu_set_nve_slices(..., true) see dpm_enabled still true before teardown.

Clearing adev->pm.dpm_enabled under nve->lock and rechecking it in
smu_nve_force_clk_levels() and smu_reset_nve_clk_limits() would close
this window.

[ ... ]

> +static int smu_nve_force_clk_levels(struct smu_context *smu,
> +				    enum smu_clk_type clk_type, uint32_t mask)
> +{
> +	struct smu_nve_slices *nve =3D &smu->nve_slices;
> +	struct smu_dpm_table *dpm_table;
> +	uint32_t min_level =3D mask ? (ffs(mask) - 1) : 0;
> +	uint32_t max_level =3D mask ? (fls(mask) - 1) : 0;

[Severity: Low]
Should smu_nve_force_clk_levels() reject mask =3D=3D 0 with -EINVAL instead=
 of
mapping it to level 0?

amdgpu_read_mask() checks sysfs_streq(buf, ""), which only strips a
trailing newline, so a leading-space write such as " " or " 1\n" to
pp_dpm_nveclk1..3 returns 0 with *mask =3D=3D 0.  smu_nve_force_clk_levels()
then pins the slice to dpm_levels[0] and caches non-zero
soft_min_mhz/soft_max_mhz, while smu_force_smuclk_levels() records
clk_mask[clk_type] =3D 0, leaving the two state stores out of sync across
suspend/resume and later slice turn-ons.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h b/drivers/gpu/=
drm/amd/pm/swsmu/inc/amdgpu_smu.h
> index 4e6dc9d412562..f2cdedcbf9255 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h
> +++ b/drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h

[ ... ]

> @@ -1593,6 +1629,23 @@ struct pptable_funcs {
>  	 */
>  	int (*dpm_set_umsch_mm_enable)(struct smu_context *smu, bool enable);
> =20
> +	/**
> +	 * @dpm_set_nve_slices: Turn NVE slices on/off. A split turn-off must
> +	 *                      clear nve_slices.on for each part it turned off.
> +	 */
> +	int (*dpm_set_nve_slices)(struct smu_context *smu, uint32_t mask, bool =
on,
> +				  const uint32_t *mhz);
> +
> +	/**
> +	 * @set_nve_soft_min: Set the soft min clock of an NVE slice.
> +	 */
> +	int (*set_nve_soft_min)(struct smu_context *smu, int slice, uint32_t mh=
z);
> +
> +	/**
> +	 * @set_nve_soft_max: Set the soft max clock of an NVE slice.
> +	 */
> +	int (*set_nve_soft_max)(struct smu_context *smu, int slice, uint32_t mh=
z);

[Severity: Low]
Should these callbacks document that the caller already holds
smu->nve_slices.lock?

struct smu_nve_slices states that lock protects on and the other members,
and @dpm_set_nve_slices instructs backends to clear nve_slices.on during a
split turn-off.  Without noting that smu_set_nve_slices_internal() already
holds nve_slices.lock, a new backend following the struct comment would
self-deadlock.

Similarly, smu_nve_clk_to_slice(), smu_nve_clk_table(), and the
smu_v15_0_set_nve_*() helpers in smu_v15_0.c access nve_slices.slot[] or
return &nve->table[slice] without documenting or asserting the
nve_slices.lock requirement.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c b/drivers/gpu=
/drm/amd/pm/swsmu/smu15/smu_v15_0.c
> index e7a74b7326397..6b1bff539f113 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c
> @@ -1508,3 +1508,98 @@ int smu_v15_0_disable_thermal_alert(struct smu_con=
text *smu)
> =20
>  	return amdgpu_irq_put(smu->adev, &smu->irq_source, 0);
>  }
> +
> +/* @clk and @lvl are in PMFW clock order. */
> +void smu_v15_0_init_nve_slices(struct smu_context *smu,
> +			       const uint32_t * const clk[SMU_NVE_NUM_SLICES],
> +			       const uint8_t lvl[SMU_NVE_NUM_SLICES],
> +			       uint8_t max_lvl,
> +			       const uint8_t slot[SMU_NVE_NUM_SLICES])
> +{
> +	struct smu_nve_slices *nve =3D &smu->nve_slices;
> +	bool nve_dpm =3D smu_cmn_feature_is_enabled(smu, SMU_FEATURE_DPM_NVE_BI=
T);
> +	int i, j;
> +
> +	guard(mutex)(&nve->lock);
> +	for (i =3D 0; i < SMU_NVE_NUM_SLICES; i++) {
> +		struct smu_dpm_table *table =3D &nve->table[i];
> +		uint8_t s =3D slot[i];
> +
> +		nve->slot[i] =3D s;
> +		nve->start_mhz[i] =3D 0;
> +		memset(table, 0, sizeof(*table));
> +		if (!lvl[s] || lvl[s] > max_lvl || lvl[s] > SMU_MAX_DPM_LEVELS)
> +			continue;
> +
> +		nve->start_mhz[i] =3D clk[s][lvl[s] - 1];
> +		if (!nve_dpm)
> +			continue;
> +		table->clk_type =3D SMU_NVECLK1 + s;
> +		table->count =3D lvl[s];
> +		for (j =3D 0; j < lvl[s]; j++) {
> +			/* A 0 MHz level would reach PMFW as a soft limit. */
> +			if (!clk[s][j]) {
> +				memset(table, 0, sizeof(*table));
> +				break;
> +			}
> +			table->dpm_levels[j].value =3D clk[s][j];
> +			table->dpm_levels[j].enabled =3D true;
> +		}
> +	}
> +}

[Severity: Medium]
Can sysfs reads of pp_dpm_nveclk1..3 race with smu_v15_0_init_nve_slices()
during GPU reset?

During GPU recovery, smu_resume() calls smu_set_default_dpm_table()
without holding adev->pm.mutex, while smu_v15_0_init_nve_slices() zeroes
nve->table[i] in place and sets table->count before filling dpm_levels[].
A concurrent sysfs read only checks amdgpu_in_reset() locklessly in
amdgpu_pm_dev_state_check(), holds only adev->pm.mutex, and enters
emit_clk_levels() without smu->nve_slices.lock:

CPU0                              CPU1
amdgpu_device_gpu_recover()       amdgpu_get_pp_dpm_nveclk1()
  smu_resume()                      amdgpu_pm_dev_state_check() // passes
    smu_set_default_dpm_table()     amdgpu_dpm_emit_clock_levels()
      smu_v15_0_init_nve_slices()     mutex_lock(&adev->pm.mutex)
        guard(&nve->lock)             smu_emit_ppclk_levels()
        memset(table, 0, ...)           emit_clk_levels()
        table->count =3D lvl[s]             // reads table->dpm_levels[]
                                          <-- data race / torn 0Mhz
        table->dpm_levels[j].value =3D ...

This causes a data race on slot[], table->count, and dpm_levels[].value,
which can emit torn 0Mhz entries to userspace or fail with -ENOENT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218012158.2695=
472-1-ruijing.dong@amd.com?part=3D2
