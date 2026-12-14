Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CAC0606A33A
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 16:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T2EQqYoQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 932F210F7EF;
	Mon, 14 Dec 2026 16:45:49 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB28510F7F4;
 Mon, 14 Dec 2026 16:45:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4F0C8622B7;
 Mon, 14 Dec 2026 16:45:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF0FD1F01565;
 Mon, 14 Dec 2026 16:45:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797266743;
 bh=jEgQ5gbfIOFrZ1GH7o9U+zxC5/XEinW8WiAlCDY91jk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=T2EQqYoQku/9uriISM9Z5KkHY8EtqmtzDPrqNJyCS94T9bJWlzVfECuTuAurHLgTG
 0iHU5Mf42KrOPoyWAEceBPXbxaN+vQ4dNHPqMCGRBS+I3vkT7Bi7up6GTKbtO6wQ0l
 l1E3vCp8ailIMAPRf/dBXR6gUv+Q57Lida0Cb8cp8LEU05wU9M3lK509AvICNWIa/X
 qIfUmpA6rydWi5f7Q1Mmm89CZv7Br3NqUW2vUdoRPPBu3bzjYvldrrW0q8YS1dfcU9
 uEsCfE5yfu5jh58EGm03U26Hyusuzk61Zcy+N3oB0uUdDiwhsmaa+YY9xKLxAp9oFQ
 TRjkbiHbp0lxQ==
Message-ID: <sashiko-outbox-269043@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] drm/amd/amdgpu: Add 5K Support for iMac20,1 and
 iMac20,2
To: "Atharva Tiwari" <atharvatiwarilinuxdev@gmail.com>
Cc: =?utf-8?b?b3BlbiBsaXN0OlJBREVPTiBhbmQgQU1ER1BVIERSTSBEUklWRVJT?=
 <amd-gfx@lists.freedesktop.org>, 
 =?utf-8?b?b3BlbiBsaXN0OkRSTSBEUklWRVJT?= <dri-devel@lists.freedesktop.org>
In-Reply-To: <20261214162445.2163-1-atharvatiwarilinuxdev@gmail.com>
References: <20261214162445.2163-1-atharvatiwarilinuxdev@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 16:45:42 +0000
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] drm/amdgpu: registering DM before SMU breaks DCN2.0 init and
  teardown order
- [Medium] drm/amd/display: forced RMX_FULL override in
  dm_encoder_helper_atomic_check()
- [Medium] drm/amd/display: redundant DPCD AUX write in
  amdgpu_dm_commit_streams()
- [Medium] drm/amd/display: edid_blob_ptr access and unchecked alloc in
  get_modes()
- [Medium] drm/amd/display: companion pipe left blanked in
  dce110_apply_ctx_to_hw()
- [Medium] drm/amd/display: early return false in link_detect() aborts
  HPD and resume
- [Low] drm/amd/display: stale imac5K_using_5K flag when eDP CRTC is
  disabled
- [Low] drm/amd/amdgpu: stale email in Ed Schofield commit trailers
- [Low] drm/amd/display: undocumented [10, 10] max bpc range in
  connector init
- [Low] drm/amd/amdgpu: duplicated iMac 5K DMI tables omit iMacPro1,1
- [Low] drm/amd/display: NULL dm->adev dereference in
  retrieve_dmi_info() KUnit
- [Low] drm/amd/display: unexplained DP_LANE0_1_STATUS quirk bypasses
  link-loss check
--

commit a8f3ca461a4b89e85cd271ba4fa7956f773b7af4
Author: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>

> drm/amd/amdgpu: Add 5K Support for iMac20,1 and iMac20,2
>
> This code adds support for 5K in iMac20,1 and iMac20,2 with
> support of changing resolutions.
>
> 0x4F1 is an Apple-specific DPCD register on the iMac 5K TCON that
> selects tile mode: with 0x4F1 =3D 0 the panel comes up as a single
> 3840x2160 display, and with 0x4F1 =3D 1 it is driven as 5120x2880 over
> two tiles.
>
> On these iMacs, 0x4F1 =3D 1 is also required for the SMU to boot
> properly. With it unset at SMU init, we see crashes in 5/10 boots even
> with the 5K support applied (UCLK still works). With it set, or with the
> display IP block initialized before SMU, crashes drop to 0/10.
>
> To avoid depending on the bootloader, init the display IP block before
> SMU on DMI-matched iMac20,1/20,2, so 0x4F1 is set before SMU init.
>
> Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/4455
> Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/4895
>
> (Tested on iMac20,1 and iMacPro1,1)
>
> Tested-by: Doitall <diainquiries@protonmail.com>
> Tested-by: Ed Schofield <ed@aicharmers.com>
> Co-developed-by: Ed Schofield <ed@aicharmers.com>
> Signed-off-by: Ed Schofield <ed@aicharmers.com>
> Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
> Signed-off-by: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>

[Severity: Low]
As reported by ed@charmers.ai on v3 [1], Ed Schofield requested using
ed@charmers.ai for his Co-developed-by and Signed-off-by trailers (and
gave his Tested-by with that address), so these trailers still carry his
old ed@aicharmers.com address.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/=
drm/amd/amdgpu/amdgpu_discovery.c
> index 22cec7ac57fde..25068c3565827 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c

[ ... ]

> @@ -3448,8 +3449,34 @@ static int amdgpu_discovery_set_ualink_ip_blocks(s=
truct amdgpu_device *adev)
>  	return 0;
>  }
> =20
> +static const struct dmi_system_id imac5k_table[] =3D {
> +	{
> +		.matches =3D {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Apple Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "iMac20,1"),
> +		},
> +	},
> +	{
> +		.matches =3D {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Apple Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "iMac20,2"),
> +		},
> +	},
> +	{}
> +};
> +
> +static bool amdgpu_discovery_is_imac5k(struct amdgpu_device *adev)
> +{
> +	if (pci_is_thunderbolt_attached(adev->pdev) ||
> +	    dev_is_removable(&adev->pdev->dev))
> +		return false;
> +
> +	return dmi_check_system(imac5k_table);
> +}

[Severity: Low]
Why is imac5k_table[] duplicated here without iMacPro1,1, while
dmi_quirk_table[] in amdgpu_dm_quirks.c enables imac5K_support on
iMacPro1,1 as well?  The commit subject and body only mention iMac20,1
and iMac20,2, leaving it unclear whether Vega10 on iMacPro1,1
intentionally skips the IP block reorder or was missed when iMacPro1,1
was added.

> @@ -4062,15 +4089,25 @@ int amdgpu_discovery_set_ip_blocks(struct amdgpu_=
device *adev)
>  		}
>  	}
> =20
> +	/* TODO: We should enable 5K in EFI and remove this quirk */
> +	imac5k =3D amdgpu_discovery_is_imac5k(adev);
> +	if (unlikely(imac5k)) {
> +		r =3D amdgpu_discovery_set_display_ip_blocks(adev);
> +		if (r)
> +			return r;
> +	}
> +
>  	if (likely(adev->firmware.load_type =3D=3D AMDGPU_FW_LOAD_PSP)) {
>  		r =3D amdgpu_discovery_set_smu_ip_blocks(adev);
>  		if (r)
>  			return r;
>  	}
> =20
> -	r =3D amdgpu_discovery_set_display_ip_blocks(adev);
> -	if (r)
> -		return r;
> +	if (likely(!imac5k)) {
> +		r =3D amdgpu_discovery_set_display_ip_blocks(adev);
> +		if (r)
> +			return r;
> +	}

[Severity: High]
Does registering dm_ip_block ahead of smu_v11_0_ip_block break DCN2.0
clock calibration, watermarks, and teardown order on iMac20,1 and
iMac20,2?

During boot, amdgpu_device_ip_hw_init_phase2() runs dm_hw_init() before
smu_hw_init() has initialized max sustainable clocks and set
adev->pm.dpm_enabled =3D true.  When dc_create() -> dcn20_resource_construc=
t()
runs while dpm_enabled is still false:

- init_soc_bounding_box() queries get_uclk_dpm_states and
  get_maximum_sustainable_clocks, which both return -EOPNOTSUPP, so
  dcn20_update_bounding_box() and dcn20_cap_soc_clocks() are permanently
  skipped.
- set_wm_ranges returns -EOPNOTSUPP, leaving WATERMARKS_EXIST unset in
  smu->watermarks_bitmap so watermark tables are never uploaded and
  navi10_display_config_changed() never sends SMU_MSG_NumOfDisplays.

Reversing registration order also causes amdgpu_device_ip_fini_early() to
shut down SMU before DM on teardown, while amdgpu_device_ip_resume_phase2()
still resumes SMU before phase3 resumes DCE on S3/S4 resume.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index 67bbf95a8c7ab..da813de026f3e 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c

[ ... ]

> @@ -1974,6 +1976,11 @@ static int dm_resume(struct amdgpu_ip_block *ip_bl=
ock)
>  		dc_exit_ips_for_hw_access(dm->dc);
>  		WARN_ON(!dc_commit_streams(dm->dc, &commit_params));
> =20
> +		if (dm->dc->config.imac5K_using_5K) {
> +			const u8 value =3D 1;
> +
> +			core_link_write_dpcd(dm->dc->links[0], DP_APPLE_5K_TILE_MODE, &value,=
 1);
> +		}
>  		dm_gpureset_commit_state(dm->cached_dc_state, dm);

[Severity: Low]
Can imac5K_using_5K stay stale here after the eDP CRTC is disabled?

In amdgpu_dm_commit_streams(), the for_each_new_crtc_in_state() loop
skips CRTCs whose dm_new_crtc_state->stream is NULL, so turning off eDP
after using 5K mode never clears imac5K_using_5K.  A subsequent GPU reset
then issues an AUX write to a powered-off links[0] under dm->dc_lock.
Both dm_resume() and amdgpu_dm_commit_streams() also hardcode
dm->dc->links[0] instead of using the active eDP stream's link.

> @@ -4865,6 +4872,28 @@ static void amdgpu_dm_commit_streams(struct drm_at=
omic_commit *state,
>  	dc_exit_ips_for_hw_access(dm->dc);
>  	WARN_ON(!dc_commit_streams(dm->dc, &params));
> =20
> +	if (dm->imac5K_support) {
> +		for_each_new_crtc_in_state(state, crtc, new_crtc_state, i) {
> +			dm_new_crtc_state =3D to_dm_crtc_state(new_crtc_state);
> +
> +			if (!dm_new_crtc_state->stream)
> +				continue;
> +
> +			if (dm_new_crtc_state->stream->signal !=3D SIGNAL_TYPE_EDP)
> +				continue;
> +
> +			if (new_crtc_state->mode.vdisplay =3D=3D 2880 &&
> +			    new_crtc_state->mode.hdisplay =3D=3D 2560) {
> +				const u8 value =3D 1;
> +
> +				core_link_write_dpcd(dm->dc->links[0],
> +						     DP_APPLE_5K_TILE_MODE, &value, 1);
> +				dm->dc->config.imac5K_using_5K =3D true;
> +			} else
> +				dm->dc->config.imac5K_using_5K =3D false;
> +		}
> +	}

[Severity: Medium]
Should this DPCD AUX write be gated on an actual modeset or stream
change?

On DCE_HWIP < 3.2.0, should_reset_plane() allocates dm_state->context
for non-modeset commits such as color-management updates or commits with
allow_modeset, causing amdgpu_dm_atomic_commit_tail() to call
amdgpu_dm_commit_streams().  While dc_commit_streams() returns
immediately when !streams_changed(), this loop still runs a synchronous
DPCD AUX write while holding dm->dc_lock on every such commit.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c =
b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> index 8a039ef6e4b76..2e50c725c72a6 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> @@ -123,6 +123,14 @@ STATIC_IFN_KUNIT int dm_encoder_helper_atomic_check(=
struct drm_encoder *encoder,
>  				       drm_mode_vrefresh(adjusted_mode));
>  			dm_new_connector_state->scaling =3D RMX_ASPECT;
>  		}
> +
> +		/* The 5K panel reports no scaling info, scale every non 5K mode to fu=
ll */
> +		if (aconnector->dc_link && aconnector->dc_link->dc->config.imac5K_supp=
ort) {
> +			if (crtc_state->mode.vdisplay !=3D 2880)
> +				dm_new_connector_state->scaling =3D RMX_FULL;
> +			else
> +				dm_new_connector_state->scaling =3D RMX_OFF;
> +		}
>  		return 0;
>  	}

[Severity: Medium]
Does forcing dm_new_connector_state->scaling to RMX_FULL here stretch
non-16:9 modes and clobber explicit userspace scaling_mode settings?

Driver-picked default scaling should preserve aspect ratio via
RMX_ASPECT (which already scales 16:9 modes to full size in
amdgpu_dm_update_stream_scaling_settings()) and only apply when the
scaling mode is RMX_OFF rather than overwriting DRM_MODE_SCALE_ASPECT or
DRM_MODE_SCALE_CENTER.

Checking only crtc_state->mode.vdisplay !=3D 2880 also ignores hdisplay,
and persisting RMX_FULL in connector->state causes later
amdgpu_dm_connector_mode_valid() calls to replace 2560x2880 tile CRTC
timings with preferred_mode timings in
decide_crtc_timing_for_drm_display_mode().

> @@ -3135,9 +3143,19 @@ STATIC_IFN_KUNIT int amdgpu_dm_connector_get_modes=
(struct drm_connector *connect
>  	const struct drm_edid *drm_edid =3D amdgpu_dm_connector->drm_edid;
>  	struct dc_link_settings *verified_link_cap =3D &dc_link->verified_link_=
cap;
>  	const struct dc *dc =3D dc_link->dc;
> +	struct dc_sink *sink =3D amdgpu_dm_connector->dc_sink;
> =20
>  	encoder =3D amdgpu_dm_connector_to_encoder(connector);
> =20
> +	if (dc->config.imac5K_support && sink &&
> +	    sink->link->link_index =3D=3D 1 && !connector->edid_blob_ptr) {
> +		const struct drm_edid *kept =3D drm_edid_alloc(sink->dc_edid.raw_edid,
> +							     sink->dc_edid.length);
> +
> +		drm_edid_connector_update(connector, kept);
> +		drm_edid_free(kept);
> +	}

[Severity: Medium]
Can an unchecked NULL from drm_edid_alloc() wipe connector->display_info
and tile state here?

If drm_edid_alloc() fails (or length < EDID_LENGTH), passing NULL to
drm_edid_connector_update() clears display_info and tile info even when
amdgpu_dm_connector->drm_edid is valid.  Conversely, when
amdgpu_dm_connector->drm_edid is NULL, freeing kept without updating the
local drm_edid or amdgpu_dm_connector->drm_edid leaves the subsequent
if (!drm_edid) branch falling back to drm_add_modes_noedid(connector,
640, 480).

Direct driver access to connector->edid_blob_ptr is also disallowed by
struct drm_connector, and allocating kept is redundant when
amdgpu_dm_connector->drm_edid is already populated.

> @@ -3317,11 +3335,20 @@ void amdgpu_dm_connector_init_helper(struct amdgp=
u_display_manager *dm,
>  				adev->mode_info.underscan_vborder_property,
>  				0);
> =20
> -	if (!aconnector->mst_root)
> -		drm_connector_attach_max_bpc_property(&aconnector->base, 8, 16);
> +	if (!aconnector->mst_root) {
> +		if (dm->imac5K_support && link_index <=3D 1)
> +			drm_connector_attach_max_bpc_property(&aconnector->base, 10, 10);
> +		else
> +			drm_connector_attach_max_bpc_property(&aconnector->base, 8, 16);
> +	}
> =20
> -	aconnector->base.state->max_bpc =3D 16;
> -	aconnector->base.state->max_requested_bpc =3D aconnector->base.state->m=
ax_bpc;
> +	if (dm->imac5K_support && link_index <=3D 1) {
> +		aconnector->base.state->max_bpc =3D 10;
> +		aconnector->base.state->max_requested_bpc =3D 10;
> +	} else {
> +		aconnector->base.state->max_bpc =3D 16;
> +		aconnector->base.state->max_requested_bpc =3D aconnector->base.state->=
max_bpc;
> +	}

[Severity: Low]
Does locking the max bpc range to [10, 10] intentionally reject 8 bpc
from userspace with -EINVAL?  If the 5K TCON cannot run at 8 bpc rather
than merely needing an upper cap of (8, 10), this UAPI restriction
should be documented in the commit message body rather than only in the
v3 changelog below the cut line.

Note also that amdgpu_dm_connector_funcs_reset() still hardcodes
max_requested_bpc =3D 8, and the explicit max_bpc and max_requested_bpc
assignments below duplicate what drm_connector_attach_max_bpc_property()
already sets.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_quirks.c b/d=
rivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_quirks.c
> index 259966703cef5..a84ff90efb54f 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_quirks.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_quirks.c

[ ... ]

> @@ -176,6 +206,12 @@ void retrieve_dmi_info(struct amdgpu_display_manager=
 *dm)
>  		dm->edp0_on_dp1_quirk =3D true;
>  		drm_info(dev, "support_edp0_on_dp1 attached\n");
>  	}
> +	if (quirk_entries.imac5K_support &&
> +	    !pci_is_thunderbolt_attached(dm->adev->pdev) &&
> +	    !dev_is_removable(&dm->adev->pdev->dev)) {
> +		dm->imac5K_support =3D true;
> +		drm_info(dev, "imac5K_support attached\n");
> +	}
>  }

[Severity: Low]
Can dm->adev or dm->adev->pdev be NULL here?  The KUnit tests in
amdgpu_dm_quirks_test.c (such as dm_test_quirks_aux_hpd_discon_reset())
pass a zero-initialized struct amdgpu_display_manager with dm->adev set
to NULL, which triggers a NULL pointer dereference oops when those tests
run on a matching iMac.

> diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c b/=
drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c
> index 8667252fd2b0f..1c3ec5a10afde 100644
> --- a/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c
> +++ b/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c

[ ... ]

> @@ -2665,6 +2666,32 @@ enum dc_status dce110_apply_ctx_to_hw(
>  	if (dc->config.use_pipe_ctx_sync_logic)
>  		reset_syncd_pipes_from_disabled_pipes(dc, context);
> =20
> +	for (i =3D 0; i < dc->res_pool->pipe_count; i++) {
> +		struct pipe_ctx *pipe =3D &context->res_ctx.pipe_ctx[i];
> +
> +		enable_order[i] =3D i;
> +		if (!dc->config.imac5K_support || !pipe->stream ||
> +		    pipe->top_pipe || pipe->prev_odm_pipe)
> +			continue;
> +		if (pipe->stream->link->link_index =3D=3D 0)
> +			primary =3D i;
> +		else if (pipe->stream->link->link_index =3D=3D 1)
> +			companion =3D i;
> +	}
> +	if (companion >=3D 0 && primary > companion) {
> +		enable_order[companion] =3D primary;
> +		enable_order[primary] =3D companion;
> +	}
> +
> +	if (primary >=3D 0 && companion >=3D 0) {
> +		struct pipe_ctx *old =3D &dc->current_state->res_ctx.pipe_ctx[primary];
> +		struct dc_link *right =3D context->res_ctx.pipe_ctx[companion].stream-=
>link;
> +
> +		if (!old->stream ||
> +		    pipe_need_reprogram(old, &context->res_ctx.pipe_ctx[primary]))
> +			right->link_state_valid =3D false;
> +	}

[Severity: Medium]
Can clearing right->link_state_valid here leave the companion tile
blanked on DCE12 (iMacPro1,1)?

When the primary pipe is reprogrammed without a simultaneous
mode_changed on the companion stream, setting right->link_state_valid to
false makes pipe_need_reprogram() return true for the companion pipe in
dce110_reset_hw_ctx_wrap(), which blanks the timing generator, frees its
memory input, and disables its front-end plane.  Because the companion
stream's mode_changed flag is still false, dc_commit_state_no_check()
skips calling apply_ctx_for_surface() after apply_ctx_to_hw(), leaving
the right half of the display blanked.

Also note that reset_syncd_pipes_from_disabled_pipes() has already run
before right->link_state_valid is cleared.

> diff --git a/drivers/gpu/drm/amd/display/dc/link/link_detection.c b/drive=
rs/gpu/drm/amd/display/dc/link/link_detection.c
> index 386bdb0f2b5d6..9817118c64945 100644
> --- a/drivers/gpu/drm/amd/display/dc/link/link_detection.c
> +++ b/drivers/gpu/drm/amd/display/dc/link/link_detection.c

[ ... ]

> @@ -1639,6 +1643,15 @@ bool link_detect(struct dc_link *link, enum dc_det=
ect_reason reason)
>  	bool is_delegated_to_mst_top_mgr =3D false;
>  	enum dc_connection_type pre_link_type =3D link->type;
> =20
> +	if (link->local_sink &&
> +			link->dc->config.imac5K_support &&
> +			link->local_sink->link->link_index =3D=3D 1)
> +		return false;

[Severity: Medium]
Does returning false unconditionally once link->local_sink is populated
abort HPD recovery and S3/S4 resume detection on link 1?

In handle_hpd_irq_helper(), HDCP is reset before dc_link_detect() is
called, and a false return skips amdgpu_dm_update_connector_after_detect(),
dm_restore_drm_connector_state(), and hotplug notification.  On S3/S4
resume in dm_resume(), link->local_sink is still set from before
suspend, so returning false skips re-detection, link_state_valid reset,
and capability verification on link 1.

> diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_traini=
ng.c b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_training.c
> index 3be36d1063ded..0618333bb384f 100644
> --- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_training.c
> +++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_training.c
> @@ -1540,8 +1540,16 @@ static enum link_training_result dp_transition_to_=
video_idle(
>  		 */
>  		if (link->connector_signal !=3D SIGNAL_TYPE_EDP && status =3D=3D LINK_=
TRAINING_SUCCESS) {
>  			msleep(5);
> -			if (!link->skip_fallback_on_link_loss)
> +			if (link->dc->config.imac5K_support && link->link_index =3D=3D 1) {
> +				/* The 5K tile link only has to answer AUX */
> +				uint8_t lanes;
> +
> +				if (core_link_read_dpcd(link, DP_LANE0_1_STATUS,
> +							&lanes, 1) !=3D DC_OK)
> +					status =3D LINK_TRAINING_LINK_LOSS;
> +			} else if (!link->skip_fallback_on_link_loss) {
>  				status =3D dp_check_link_loss_status(link, lt_settings);
> +			}
>  		}
>  		return status;
>  	}

[Severity: Low]
Can the commit message explain why replacing dp_check_link_loss_status()
with a 1-byte DP_LANE0_1_STATUS read whose value is ignored is safe in
all operating contexts (boot, modeset, resume, and retraining)?  Right
now any DC_OK AUX reply is treated as LINK_TRAINING_SUCCESS even if the
lanes dropped lock, and link->skip_fallback_on_link_loss is bypassed.

[1] https://lore.kernel.org/r/CA+8hrDhniU1H7=3D0oC5GuJHtJaWEfyEX7_HXL0XrqFA=
bCRu4=3DgA@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214162445.2163=
-1-atharvatiwarilinuxdev@gmail.com?part=3D1
