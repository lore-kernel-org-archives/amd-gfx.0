Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B0C606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 10:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgF+hrvz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 85A4110E8E0;
	Thu, 10 Dec 2026 10:42:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB8B610E136;
 Thu, 10 Dec 2026 10:42:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8B179454A0;
 Thu, 10 Dec 2026 10:42:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53C871F00A10;
 Thu, 10 Dec 2026 10:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796899332;
 bh=RBNNGrFuGKmyfAGUp5EY1wbAi4unASlsymIYds7UOMQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=YgF+hrvz+DpgEFMEjsaKvNeyYOAHVJx68dTrlwNQev8ncT6pnDXivWgl05SNYLoRv
 CO5oEB8Z9oXRZXHdGY4l3opaWIYtHEmtKtvPIXP8jaQrWVomSmi7zTIJhOXOTco2SN
 U5k8JPBKg+cqoQYC9qSiZj6buhPWmHlI++jFTO2hg4h3KkiynWbBBQPh+g8LUCgUGG
 ZHzGXsjiF1p0dpf9qxOPmmxVW6Mpt+Dlmq8dSSfHfTC8zcLdZnz1nU/zLcsYgRoA0O
 mRDUGTl1w0M8SbDIp04nd70LbztOsm0LE3q7LHcrna4AeTA1t1Izgs87BkkP6pRvv8
 3KW4qo/VZNliQ==
Message-ID: <sashiko-outbox-260832@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/3] drm/amd/pm: allow editing the smu8 overdrive
 sclk table
To: "Joshua Horne" <hornejd@etsu.edu>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-smu8-overdrive-v4-2-24f71f1ad13a@etsu.edu>
References: <20261210-smu8-overdrive-v4-0-24f71f1ad13a@etsu.edu>
 <20261210-smu8-overdrive-v4-2-24f71f1ad13a@etsu.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 10:42:11 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/amd/pm: smu8_get_sclk_level() returns invalid index after
  OD SCLK edits
- [Medium] drm/amd/pm: smu8_od_real_sclk() ignores PLL divider lookup
  failures
- [Low] drm/amd/pm: smu8_od_commit_sclk_table() validates hidden
  disabled levels
--

commit d118b397da58662722c87952d8b8a3ff5f78d0ac
Author: Joshua Horne <hornejd@etsu.edu>

drm/amd/pm: allow editing the smu8 overdrive sclk table

This commit implements the OverDrive SCLK table editing, reset, and commit
commands in pp_od_clk_voltage for Carrizo and Stoney (SMU8) APUs.
Committed levels are written into the SCLK dependency tables and power
states and uploaded to the SMU during power state readjustment.

> diff --git a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c b/driver=
s/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> index 15a820b1e6b75..7a622848c26f3 100644
> --- a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> +++ b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> @@ -846,10 +846,90 @@ static int smu8_update_low_mem_pstate(struct pp_hwm=
gr *hwmgr, const void *input)

[ ... ]

> +	/* only GfxVid is edited, GnbVid keeps its VBIOS value */
> +	for (i =3D 0; i < od->num_of_pl; i++) {
> +		vddc_table->entries[i].clk =3D od->entries[i].clock;
> +		vdd_gfx_table->entries[i].clk =3D od->entries[i].clock;
> +		vdd_gfx_table->entries[i].v =3D
> +			convert_to_vid(od->entries[i].vddc);
> +	}
> +
> +	smu8_populate_umdpstate_clocks(hwmgr);
> +
> +	/*
> +	 * The SMU gets the display minimum as a level index, which may differ
> +	 * in the new table: make smu8_update_sclk_limit() send it again.
> +	 */
> +	data->sclk_dpm.hard_min_clk =3D 0;
> +
> +	return smu8_upload_pptable_to_smu(hwmgr);
> +}

[Severity: Medium]
Can smu8_get_sclk_level() return an out-of-range or disabled level index
after OD SCLK edits are written into vddc_dependency_on_sclk?

The commit message notes that commit "drm/amd/pm: keep smu8 sclk level
lookups within the table" should be applied first, but that prerequisite
is missing from this tree.  Without it, smu8_get_sclk_level() does not
clamp its loops:

drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c:smu8_get_sclk_level() {
	...
	case PPSMC_MSG_SetSclkSoftMin:
	case PPSMC_MSG_SetSclkHardMin:
		for (i =3D 0; i < (int)table->count; i++) {
			if (clock <=3D table->entries[i].clk)
				break;
		}
		break;

	case PPSMC_MSG_SetSclkSoftMax:
	case PPSMC_MSG_SetSclkHardMax:
		for (i =3D table->count - 1; i >=3D 0; i--) {
			if (clock >=3D table->entries[i].clk)
				break;
		}
		break;
	...
}

If the enabled levels are underclocked below min_core_set_clock,
smu8_update_sclk_limit() sends table->count or a disabled index
(>=3D smu8_get_max_sclk_level()) to PPSMC_MSG_SetSclkHardMin.

On resume, smu8_program_bootup_state() also queries smu8_get_sclk_level()
with the unchanged VBIOS bootup_engine_clock.  Raising level 0 above
bootup_engine_clock sends 0xFFFFFFFF to PPSMC_MSG_SetSclkSoftMax, and
putting it between two edited levels sends SoftMin > SoftMax.

[ ... ]

> @@ -2061,6 +2141,151 @@ static void smu8_dpm_powergate_vce(struct pp_hwmg=
r *hwmgr, bool bgate)
>  	}
>  }
> =20
> +static uint32_t smu8_od_real_sclk(struct pp_hwmgr *hwmgr, uint32_t clk)
> +{
> +	pp_atomctrl_clock_dividers_kong dividers;
> +
> +	if (atomctrl_get_engine_pll_dividers_kong(hwmgr, clk, &dividers) ||
> +	    !dividers.real_clock)
> +		return clk;
> +
> +	return dividers.real_clock;
> +}

[Severity: Medium]
Should smu8_od_real_sclk() reject the edit instead of falling back to the
unmodified clk when atomctrl_get_engine_pll_dividers_kong() fails or
returns real_clock =3D=3D 0?

On commit, smu8_upload_pptable_to_smu() calls
atomctrl_get_engine_pll_dividers_kong() with an uninitialized stack
dividers struct and ignores its return value before storing
dividers.pll_post_divider into SclkBreakdownTable.ClkLevel[i].DfsDid.

Because atomctrl_get_engine_pll_dividers_kong() leaves *dividers
untouched on error (such as -EINVAL or -ENOMEM), a persistent failure
uploads an uninitialized stack byte or a stale divider from the previous
iteration to the SMU, which can misprogram SCLK and hang the GPU.

Even a transient failure skips PLL rounding and can leave Frequency out
of sync with DfsDid.  Returning an error from smu8_od_real_sclk() on
lookup failure or zero real_clock (and checking the lookup status in
smu8_upload_pptable_to_smu()) would prevent programming invalid dividers.

[ ... ]

> +static int smu8_od_commit_sclk_table(struct pp_hwmgr *hwmgr)
> +{
> +	struct smu8_hwmgr *data =3D hwmgr->backend;
> +	struct phm_odn_clock_levels *od =3D &data->od_edit_sclk;
> +	struct phm_clock_voltage_dependency_table *table =3D
> +				hwmgr->dyn_state.vddc_dependency_on_sclk;
> +	struct amdgpu_device *adev =3D hwmgr->adev;
> +	uint32_t i, clk, prev =3D 0;
> +
> +	/*
> +	 * Check the whole table: the level lookups also walk the levels that
> +	 * the SMU does not enable, which keep their VBIOS clocks.
> +	 */
> +	for (i =3D 0; i < table->count; i++) {
> +		clk =3D i < od->num_of_pl ? od->entries[i].clock :
> +					  table->entries[i].clk;
> +		if (clk <=3D prev) {
> +			dev_info(adev->dev, "OD sclk levels must increase\n");
> +			return -EINVAL;
> +		}
> +		prev =3D clk;
> +	}

[Severity: Low]
Will validating hidden disabled entries at indices >=3D od->num_of_pl reject
commits that are valid according to OD_RANGE?

smu8_init_od_settings() limits OD_SCLK and smu8_od_edit_sclk_level() to
od->num_of_pl =3D min(vddc_table->count, smu8_get_max_sclk_level(hwmgr)),
but leaves a non-zero VBIOS overdriveLimit.engineClock uncapped against
table->entries[od->num_of_pl].clk.

On a fused SKU where od->num_of_pl < table->count and the VBIOS
overdriveLimit is >=3D table->entries[od->num_of_pl].clk, an OD_RANGE-valid
edit to the top visible level is accepted but fails to commit with -EINVAL.

If any disabled trailing VBIOS entry is zero or non-increasing, every
commit fails unconditionally, including pure undervolting or reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-smu8-overd=
rive-v4-0-24f71f1ad13a@etsu.edu?part=3D2
