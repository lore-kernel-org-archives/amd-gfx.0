Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75664606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 05:37:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HMjkiP6p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1355610E0C2;
	Fri, 18 Dec 2026 05:37:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C6B8F10E0C2
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 05:37:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 90765448AC;
 Fri, 18 Dec 2026 05:37:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FF951F000D9;
 Fri, 18 Dec 2026 05:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797572267;
 bh=hX8QqH+R44CqODN9/kYaWra8JazLiC1dUWdKOPD+GGY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=HMjkiP6p0x6o7wThe3exJAukakY/wG16oQlaQZ+Aly5B75jBvxbJHlx2Z5teWbqWI
 nlD02Ii4iXaKMX0wbRJLLYp/ePJv71WUVXq/X5dxdIPARJloeiSdnuoO1IOdHIuxES
 h93LG4ctaXTiOQCZyooP8dOfrvj0+g2PkXJptGTftcEV/Dk246nOHcsvd/ZFt86rqN
 Qg3qY3TY11KahHyxEBIYlFL9+FRezwpE4Rd7Sq5iGKotN6xXOI879MhW5g2L7VAEIG
 TA+4MnJDY8sH140+DBgui8y3kT0wxgUwsaUgmDgVQRicsLcdb8ViKvfD/3CazuGOl1
 FCpFzAuOwbC0Q==
Message-ID: <sashiko-outbox-276771@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 1/9] drm/amd/pm: add NVE slice power control
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218051609.2976483-2-ruijing.dong@amd.com>
References: <20261218051609.2976483-1-ruijing.dong@amd.com>
 <20261218051609.2976483-2-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 05:37:46 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/amd/pm: TOCTOU race clearing dpm_enabled outside
  nve_slices.lock
- [Medium] drm/amd/pm: stale nve_slices.on after smu_hw_fini() across
  smu_reset()
- [Medium] drm/amd/pm: unlocked pp_dpm_nveclk reads race with
  smu_v15_0_init_nve_slices()
- [Low] drm/amd/pm: smu_nve_force_clk_levels() accepts zero mask and
  desyncs clk_mask
- [Low] drm/amd/pm: undocumented nve_slices.lock contract on new NVE
  APIs
--

commit bd943f7f1d4d2ec4859dd347dec6b46858aa1efc
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice power control

This commit adds amdgpu_dpm_set_nve_slices() to turn NVE clock slices on
and off, along with pp_dpm_nveclk1..3 sysfs attributes and SMU v15.0
helpers to manage NVE DPM clock limits.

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

[Severity: Medium]
Can smu->nve_slices.on retain stale bits across smu_reset() if
smu_set_nve_slices_internal() fails here?

smu_sys_set_pp_table() calls smu_reset(), which runs smu_hw_fini() ->
smu_hw_init() -> smu_late_init() without calling smu_resume().  Because
smu_hw_fini() ignores turn-off failures and continues to unload the SMU,
and smu_hw_init() does not reset smu->nve_slices.on as smu_resume() does,
the failed bits remain set after reinitialization.

Subsequent amdgpu_dpm_set_nve_slices(adev, mask, true) calls then compute
send =3D mask & ~nve->on as zero and return 0 without sending
SMU_MSG_TurnOnNve, leaving those slices powered off in hardware.  Clearing
smu->nve_slices.on in smu_hw_init() would prevent this.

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

[Severity: Medium]
Can clearing adev->pm.dpm_enabled outside nve->lock allow NVE mailbox
messages to race with smu_smc_hw_cleanup()?

CPU0 (suspend/reset)              CPU1 (runtime caller)
smu_suspend()
  lock(&nve->lock)
  ... turn off nve->on ...
  unlock(&nve->lock)
                                  amdgpu_dpm_set_nve_slices(..., true)
                                    lock(&nve->lock)
                                    /* dpm_enabled is still true */
                                    dpm_set_nve_slices() -> TurnOnNve
                                    nve->on =3D mask
                                    unlock(&nve->lock)
  adev->pm.dpm_enabled =3D false
  smu_smc_hw_cleanup()            <-- races with TurnOnNve / slices on

Both smu_suspend() and smu_hw_fini() run without adev->pm.mutex during
suspend, GPU reset, or teardown, so releasing nve->lock before clearing
adev->pm.dpm_enabled leaves a window where a concurrent caller can power
NVE slices back on as SMU teardown begins.

In addition, smu_nve_force_clk_levels() and smu_reset_nve_clk_limits() do
not re-check adev->pm.dpm_enabled after acquiring nve->lock.  When
nve->on stays non-zero (for example on S0ix suspend or after a failed
turn-off), a sysfs writer that passed the earlier checks can acquire
nve->lock and send SetSoftMinNve/SetSoftMaxNve concurrently with
smu_smc_hw_cleanup().  Clearing adev->pm.dpm_enabled under nve->lock and
re-checking it under nve->lock in the soft-limit helpers would close both
windows.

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

A leading-space sysfs write such as " 1\n" to pp_dpm_nveclk1..3 passes
sysfs_streq(buf, "") in amdgpu_read_mask(), which then stops on the empty
first strsep() token and returns 0 with *mask =3D=3D 0.  Mapping that to le=
vel
0 silently pins the slice to dpm_levels[0] in nve->soft_min_mhz and
nve->soft_max_mhz while smu_force_smuclk_levels() records 0 in
smu->user_dpm_profile.clk_mask[clk_type], desynchronizing the two state
stores across resume and subsequent slice turn-ons.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h b/drivers/gpu/=
drm/amd/pm/swsmu/inc/amdgpu_smu.h
> index 4e6dc9d412562..f2cdedcbf9255 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h
> +++ b/drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h
> @@ -489,6 +489,41 @@ struct smu_power_gate {
>  	atomic_t umsch_mm_gated;
>  };
> =20
> +#define SMU_NVE_NUM_SLICES	3
> +
> +struct smu_nve_slices {
> +	struct mutex lock;	/* protects the members below */
> +	uint32_t on;
> +	uint8_t slot[SMU_NVE_NUM_SLICES];	/* logical slice -> PMFW clock index =
*/
> +	uint32_t start_mhz[SMU_NVE_NUM_SLICES];
> +	struct smu_dpm_table table[SMU_NVE_NUM_SLICES];
> +	uint32_t soft_min_mhz[SMU_NVE_NUM_SLICES];	/* 0 =3D no limit */
> +	uint32_t soft_max_mhz[SMU_NVE_NUM_SLICES];	/* 0 =3D no limit */
> +};
> +
> +static inline int smu_nve_clk_to_slice(const struct smu_nve_slices *nve,
> +				       enum smu_clk_type clk_type)
> +{
> +	int i;
> +
> +	if (clk_type < SMU_NVECLK1 || clk_type >=3D SMU_NVECLK1 + SMU_NVE_NUM_S=
LICES)
> +		return -EINVAL;
> +
> +	for (i =3D 0; i < SMU_NVE_NUM_SLICES; i++)
> +		if (nve->slot[i] =3D=3D clk_type - SMU_NVECLK1)
> +			return i;
> +
> +	return -EINVAL;
> +}
> +
> +static inline struct smu_dpm_table *smu_nve_clk_table(struct smu_nve_sli=
ces *nve,
> +						      enum smu_clk_type clk_type)
> +{
> +	int slice =3D smu_nve_clk_to_slice(nve, clk_type);
> +
> +	return slice < 0 ? NULL : &nve->table[slice];
> +}

[Severity: Medium]
Can unlocked pp_dpm_nveclk1..3 reads race with
smu_v15_0_init_nve_slices() during GPU reset?

CPU0 (GPU reset)                CPU1 (sysfs read)
                                amdgpu_get_pp_dpm_nveclk1()
                                  amdgpu_pm_dev_state_check()
                                  smu_emit_ppclk_levels() /* no nve->lock */
smu_resume() /* no pm.mutex */
  smu_v15_0_init_nve_slices()
    lock(&nve->lock)
    memset(table, 0, ...)
    table->count =3D lvl[s]
                                    smu_nve_clk_table()
                                    read table->dpm_levels[i] <-- data race
    table->dpm_levels[j] =3D ...
    unlock(&nve->lock)

During GPU reset recovery, smu_v15_0_init_nve_slices() runs from
smu_resume() without adev->pm.mutex, clearing nve->table[i] in place and
writing table->count before populating dpm_levels[].  Meanwhile,
amdgpu_pm_dev_state_check() checks amdgpu_in_reset() locklessly, and
smu_emit_ppclk_levels() invokes emit_clk_levels() without nve->lock.

A concurrent sysfs reader using smu_nve_clk_table() can therefore emit
torn 0 MHz levels or fail spuriously with -ENOENT, in addition to causing
a data race on nve->slot[] and nve->table[].  Holding nve->lock around
emit_clk_levels() for SMU_NVECLK1..SMU_NVECLK3 would prevent this.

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
Should the new NVE callbacks and helpers document that callers must hold
smu->nve_slices.lock?

dpm_set_nve_slices tells backends to clear nve_slices.on during a split
turn-off, and struct smu_nve_slices says nve_slices.lock protects on, so a
future backend that locks nve_slices.lock would self-deadlock because
smu_set_nve_slices_internal() already holds it.  The same caller-held lock
requirement is undocumented and lacks lockdep_assert_held() on
set_nve_soft_min, set_nve_soft_max, smu_nve_clk_to_slice(),
smu_nve_clk_table(), and smu_v15_0_set_nve_{slices,soft_min,soft_max}().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218051609.2976=
483-1-ruijing.dong@amd.com?part=3D1
