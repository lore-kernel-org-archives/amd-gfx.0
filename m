Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06DA6606A339
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 09:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFK4PLIg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 98AC910FCFA;
	Tue, 15 Dec 2026 09:46:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9735110FCFC;
 Tue, 15 Dec 2026 09:46:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A3C4A611E4;
 Tue, 15 Dec 2026 09:46:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EC691F01564;
 Tue, 15 Dec 2026 09:46:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797327999;
 bh=tBT7mL5eLGyzdOkVD8t+E9VVEMrl4n5jidNFyQQA4XQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=EFK4PLIg2MbHcgPTopasjUr6d/+tAhaPc4rr3Keazwcx7tu6UjanFxb/LpDMKE+iz
 uGNzHAN4qPrC+VP1qHheOdyvB2jZU6nLtGe6LnJsnADY7eO7TqlhE948EMPNp7GtSA
 OaM6CoC3JsOyPlYrTzNfPhXdN4lmE9yDwe4e2iqTrgFzVz3skFHHs0lgjf3n+ZRoFv
 QbGD4/OsoHhA/BccNruVI9/yln1J2mzZ27Nwu3S1FH4VhUSCWSN+40Pp92vShPk9gj
 fh2cellHiJrNr6p769CjYiPzNnj+6dsinIoYbCXJ/wM7HY4oSqsbvk25fQtgZ6b+tq
 NJhY9H6rb0bxA==
Message-ID: <sashiko-outbox-270331@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/5] drm/amd/pm: allow editing the smu8 overdrive
 sclk table
To: "Joshua Horne" <hornejd@etsu.edu>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-smu8-overdrive-v5-4-e67f37990220@etsu.edu>
References: <20261215-smu8-overdrive-v5-0-e67f37990220@etsu.edu>
 <20261215-smu8-overdrive-v5-4-e67f37990220@etsu.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 09:46:38 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amd/pm: smu8_od_upload_sclk_table() mutates state before
  upload succeeds
- [Low] drm/amd/pm: smu8_od_upload_sclk_table() zero hard_min_clk
  collides with 0
--

commit 8a51cd04d9934f78121aee320a2328b2afd10095
Author: Joshua Horne <hornejd@etsu.edu>

drm/amd/pm: allow editing the smu8 overdrive sclk table

This commit implements the overdrive sclk editing, reset, and commit
commands for Carrizo and Stoney via pp_od_clk_voltage.  Committed sclk
levels are applied to the power states and dependency tables and uploaded
to the SMU on the next power state readjustment.

> diff --git a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c b/driver=
s/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> index f8428c24fa716..c89058083392b 100644
> --- a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> +++ b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> @@ -864,10 +864,97 @@ static int smu8_update_low_mem_pstate(struct pp_hwm=
gr *hwmgr, const void *input)
>  	return 0;
>  }
> =20
> +static void smu8_populate_umdpstate_clocks(struct pp_hwmgr *hwmgr);

[ ... ]

> +static int smu8_od_upload_sclk_table(struct pp_hwmgr *hwmgr)
> +{
> +	struct smu8_hwmgr *data =3D hwmgr->backend;
> +	const struct phm_odn_clock_levels *od =3D &data->od_commit_sclk;
> +	struct phm_clock_voltage_dependency_table *vddc_table =3D
> +				hwmgr->dyn_state.vddc_dependency_on_sclk;
> +	struct phm_clock_voltage_dependency_table *vdd_gfx_table =3D
> +				hwmgr->dyn_state.vdd_gfx_dependency_on_sclk;
> +	struct pp_power_state *ps;
> +	uint32_t i;
> +	int ret;
> +
> +	/* the power states refer to the levels by clock, update them first */
> +	ps =3D hwmgr->ps;
> +	for (i =3D 0; i < hwmgr->num_ps; i++) {
> +		smu8_od_update_power_state(hwmgr, ps);
> +		ps =3D (struct pp_power_state *)
> +			((unsigned long)ps + hwmgr->ps_size);
> +	}
> +	smu8_od_update_power_state(hwmgr, hwmgr->current_ps);
> +	smu8_od_update_power_state(hwmgr, hwmgr->request_ps);
> +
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

[Severity: Low]
Can resetting data->sclk_dpm.hard_min_clk to 0 skip updating
PPSMC_MSG_SetSclkHardMin when min_core_set_clock is also 0?

smu8_update_sclk_limit() only sends PPSMC_MSG_SetSclkHardMin when
data->sclk_dpm.hard_min_clk !=3D clock.  If the SMU holds a non-zero
SclkHardMin and hwmgr->display_config->min_core_set_clock drops to 0
(for example via dm_pp_apply_display_requirements() before
amdgpu_dpm_compute_clocks() takes adev->pm.mutex), smu8_update_sclk_limit()
sees 0 =3D=3D 0 and skips sending PPSMC_MSG_SetSclkHardMin(0).

When DPM is not in AMD_DPM_FORCED_LEVEL_AUTO, smu8_phm_unforce_dpm_levels()
does not overwrite hard_min_clk, leaving the SMU stuck at the old SCLK
floor until min_core_set_clock becomes non-zero again.  Using an invalid
sentinel like U32_MAX avoids colliding with 0.

> +
> +	/*
> +	 * If the SMU did not get the new table, keep the update pending so
> +	 * that smu8_set_power_state_tasks() tries again.
> +	 */
> +	ret =3D smu8_upload_pptable_to_smu(hwmgr);
> +	if (!ret)
> +		data->od_update_pending =3D false;
> +
> +	return ret;
> +}
> +
>  static int smu8_set_power_state_tasks(struct pp_hwmgr *hwmgr, const void=
 *input)
>  {
> +	struct smu8_hwmgr *data =3D hwmgr->backend;
>  	int ret =3D 0;
> =20
> +	if (data->od_update_pending) {
> +		ret =3D smu8_od_upload_sclk_table(hwmgr);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	smu8_update_sclk_limit(hwmgr);
>  	smu8_set_deep_sleep_sclk_threshold(hwmgr);
>  	smu8_set_watermark_threshold(hwmgr);

[Severity: Medium]
Can a failed smu8_upload_pptable_to_smu() leave driver state out of sync
with the SMU?

smu8_od_upload_sclk_table() overwrites hwmgr->ps, current_ps, request_ps,
vddc_dependency_on_sclk, vdd_gfx_dependency_on_sclk, pstate_sclk, and
hard_min_clk before calling smu8_upload_pptable_to_smu(), with no rollback
if it fails (for example, -ENOMEM in amdgpu_atom_execute_table_locked()
via atomctrl_get_engine_pll_dividers_kong()).

On error, smu8_set_power_state_tasks() returns early and skips
smu8_update_sclk_limit(), but power_state_management() discards the return
value of phm_set_power_state().  Userspace sees success while the SMU
still uses the old table, and the following phm_force_dpm_levels() looks
up stale soft_min_clk/soft_max_clk values in the mutated
vddc_dependency_on_sclk table and selects the wrong DPM level index.

Validating or building the SMU table before mutating the driver state, or
rolling back the updates on error, would keep the driver and SMU in sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-smu8-overd=
rive-v5-0-e67f37990220@etsu.edu?part=3D4
