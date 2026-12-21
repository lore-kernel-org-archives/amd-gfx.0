Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71714606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 05:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRlRoVvo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E96F10E146;
	Mon, 21 Dec 2026 05:36:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C906210E146;
 Mon, 21 Dec 2026 05:36:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7BC434079C;
 Mon, 21 Dec 2026 05:36:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3566C1F000DE;
 Mon, 21 Dec 2026 05:36:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797831411;
 bh=BOmxh2Bug21+9J1FUKVUi+jOGE2ieszj5LS41jxB0NM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VRlRoVvo+InKVkuxgnYeOYq5taV65a91aNS99Vc/AHbqlZcMYUW8DpKpr6QIzZKpu
 K/VLmsmX8PrRxF3m9vVusNcSmwAcrP5uAX/lisfoToOif0BMfCAS5MSXQ/RtMG5ZgS
 sLdYvGq5uUNnH850C+fFByJYROJj06rLi4Fq/lZ6/k6tjuXbWsagKZ2D/Kh2pelGP4
 5vmDN9NNkKiWf+gESh5PY+pbIdaJ4Dd7PKB8Xiln9pddisJLyj9ZYhp+AReGx8IYz9
 fiaLNXP5AcPMQpJzDofdetnYLhh82g0/NfYK9o6WOS5zo9GDch6m8eiEhr3M6vRQXK
 fzUJMQ43FMs1Q==
Message-ID: <sashiko-outbox-280980@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 RESEND] drm/amd/amdgpu: Add 5K Support for iMac20, 1
 and iMac20, 2
To: "Atharva Tiwari" <atharvatiwarilinuxdev@gmail.com>,
 amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261221050606.58442-1-atharvatiwarilinuxdev@gmail.com>
References: <20261221050606.58442-1-atharvatiwarilinuxdev@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 05:36:50 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] drm/amdgpu: DM-before-SMU reorder breaks DCN2.0 SMU init on
  iMac20,1/20,2
- [Medium] drm/amd/display: S3/S4 resume skips DP_APPLE_5K_TILE_MODE
  before SMU
- [Medium] drm/amd/display: DP AUX write under dc_lock on non-modeset
  commits
- [Medium] drm/amd/display: dm_encoder_helper_atomic_check() forces
  RMX_FULL scaling
- [Medium] drm/amd/display: degenerate [10, 10] max bpc range rejects 8
  bpc requests
- [Medium] drm/amd/display: incomplete EDID restore in
  amdgpu_dm_connector_get_modes()
- [Medium] drm/amd/display: NULL deref of dm->adev->pdev in
  retrieve_dmi_info()
- [Low] drm/amd/display: stale imac5K_using_5K and hardcoded links[0] in
  commit/resume
- [Low] drm/amd/display: undisclosed iMacPro1,1 quirk and duplicated DMI
  tables
- [Low] drm/amd/display: KCSAN data race on quirk_entries in
  retrieve_dmi_info()
- [Low] drm/amd/display: unexplained DPCD quirk in
  dp_transition_to_video_idle()
--

commit b96e05809ccebcf4462d6b3eea09b959e3f0d4a1
Author: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>

drm/amd/amdgpu: Add 5K Support for iMac20, 1 and iMac20, 2

This commit adds 5K tiled display support for Apple iMac20,1, iMac20,2, and
iMacPro1,1 systems by programming DPCD register 0x4F1, adjusting link
detection, training, and timing synchronization for the companion tile link,
and initializing the display IP block before SMU on iMac20,1 and iMac20,2.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/=
drm/amd/amdgpu/amdgpu_discovery.c
> index 22cec7ac57fde..25068c3565827 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c

[ ... ]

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
Does moving the display IP block ahead of SMU break DCN 2.0 SMU
initialization on iMac20,1 and iMac20,2?

amdgpu_device_ip_hw_init_phase2() runs hw_init() in ip_blocks[] order, so
dm_hw_init() now executes before smu_hw_init() sets adev->pm.dpm_enabled.
Inside dcn20_resource_construct(), init_soc_bounding_box() queries
get_uclk_dpm_states() and get_maximum_sustainable_clocks(), and then
set_wm_ranges() programs the watermark clock ranges; all three return
-EOPNOTSUPP while adev->pm.dpm_enabled is false, and pp_nv_set_wm_ranges()
silently discards the error.

As a result, DCN 2.0 DML runs with uncalibrated static SOC clock
assumptions.  Because set_wm_ranges() is only called once during resource
construction, WATERMARKS_EXIST is never set in smu->watermarks_bitmap,
permanently skipping watermark table uploads and SMU_MSG_NumOfDisplays
notifications in navi10_display_config_changed() for the entire boot,
including across S3 resume.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index 67bbf95a8c7ab..da813de026f3e 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c

[ ... ]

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

[Severity: Low]
Can disabling the eDP CRTC leave dm->dc->config.imac5K_using_5K stale as
true?

When the eDP CRTC is turned off (for example on DPMS off),
dm_new_crtc_state->stream becomes NULL and the loop continues without
clearing imac5K_using_5K.  If a GPU reset then occurs, dm_resume() sees the
stale flag and writes DP_APPLE_5K_TILE_MODE to a powered-off link.

Also, both this loop and dm_resume() hardcode dm->dc->links[0] instead of
using dm_new_crtc_state->stream->link here or validating links[0] before
dereferencing it in dm_resume().

[Severity: Medium]
Can this issue a synchronous DP AUX write under dm->dc_lock on non-modeset
commits?

Routine non-modeset commits on pre-DCN 3.2 hardware (such as color
management updates or commits with state->allow_modeset) reach
amdgpu_dm_commit_streams(), where dc_commit_streams() normally returns early
as a no-op.  Executing core_link_write_dpcd() unconditionally here holds
dm->dc_lock across a blocking AUX transfer (with up to 32 retries in
drm_dp_dpcd_access()), stalling latency-sensitive waiters such as async
cursor updates in amdgpu_dm_plane_handle_cursor_update().

Gating this write on mode_set_reset_required or
drm_atomic_crtc_needs_modeset(new_crtc_state) would avoid redundant AUX I/O
on non-modeset commits.

[ ... ]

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
Should this respect userspace scaling requests and default to RMX_ASPECT
instead of unconditionally forcing RMX_FULL?

Running this block without checking dm_new_connector_state->scaling =3D=3D
RMX_OFF silently overwrites explicit DRM_MODE_SCALE_ASPECT and
DRM_MODE_SCALE_CENTER requests from userspace.  When the driver picks a
scaling mode itself, the default should preserve aspect ratio (RMX_ASPECT)
unless a documented hardware limit requires RMX_FULL; forcing RMX_FULL
stretches non-16:9 modes such as 640x480 or 1024x768.

Checking only crtc_state->mode.vdisplay !=3D 2880 also differs from the
2560x2880 check in amdgpu_dm_commit_streams(), and this UAPI behavior change
is not mentioned in the commit message.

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
> +
>  	if (!drm_edid) {
>  		amdgpu_dm_connector->num_modes =3D
>  				drm_add_modes_noedid(connector, 640, 480);

[Severity: Medium]
Does freeing kept without updating amdgpu_dm_connector->drm_edid or the
local drm_edid pointer leave link 1 stuck in the fallback 640x480 path?

If amdgpu_dm_connector->drm_edid was NULL on entry (for example after an
earlier allocation failure in amdgpu_dm_update_connector_after_detect()),
the subsequent "if (!drm_edid)" check still triggers and skips parsing the
tile EDID modes.  In addition, drm_edid_alloc() is not checked for NULL, so
an OOM or short EDID passes NULL into drm_edid_connector_update() and clears
the connector's display and tile info.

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

[Severity: Medium]
Will attaching "max bpc" with a [10, 10] range reject valid userspace 8 bpc
requests with -EINVAL?

drm_property_change_valid_get() rejects values below the property minimum,
breaking compositors or tools that request 8 bpc SDR output on links 0 and
1.  Because amdgpu_dm_create_validate_stream_for_sink() treats
max_requested_bpc only as an upper cap, setting min to 10 does not enforce a
10 bpc floor in DC, and amdgpu_dm_connector_funcs_reset() still resets
max_requested_bpc to 8.

Using an [8, 10] range avoids breaking 8 bpc requests, and any UAPI
restriction on max bpc should be documented in the commit message.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_quirks.c b/d=
rivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_quirks.c
> index 259966703cef5..a84ff90efb54f 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_quirks.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_quirks.c

[ ... ]

> @@ -151,6 +159,27 @@ static const struct dmi_system_id dmi_quirk_table[] =
=3D {
>  			DMI_MATCH(DMI_PRODUCT_NAME, "HP ProBook 465 16 inch G11 Notebook PC"),
>  		},
>  	},
> +	{
> +		.callback =3D imac5K_support_callback,
> +		.matches =3D {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Apple Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "iMac20,1"),
> +		},
> +	},
> +	{
> +		.callback =3D imac5K_support_callback,
> +		.matches =3D {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Apple Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "iMac20,2"),
> +		},
> +	},
> +	{
> +		.callback =3D imac5K_support_callback,
> +		.matches =3D {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Apple Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "iMacPro1,1"),
> +		},
> +	},

[Severity: Low]
This adds iMacPro1,1 to dmi_quirk_table, but the commit subject and message
only mention enabling 5K support for iMac20,1 and iMac20,2 (iMacPro1,1 is
only in the tested-on note and changelog).

In addition, amdgpu_discovery.c duplicates this DMI table and the
pci_is_thunderbolt_attached() / dev_is_removable() checks, but omits
iMacPro1,1 without explaining why the IP block ordering quirk does not apply
to it.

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

[Severity: Low]
Can concurrent PCI probe of two AMD GPUs on a matching iMac (such as the
internal GPU and a Thunderbolt eGPU) trigger a KCSAN data race on
quirk_entries.imac5K_support?

retrieve_dmi_info() runs per device without global synchronization, so one
probe executing imac5K_support_callback() can write
quirk_entries.imac5K_support =3D true concurrently with another probe readi=
ng
it here.  Using a stateless lookup such as dmi_first_match() with
driver_data would avoid mutating shared global state.

[Severity: Medium]
Can this cause a NULL pointer dereference when the amdgpu_dm_quirks KUnit
tests run on an iMac20,1, iMac20,2, or iMacPro1,1?

The tests in
drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_quirks_test.c pass a
zero-initialized struct amdgpu_display_manager (with dm->adev =3D=3D NULL) =
to
retrieve_dmi_info().  On a matching iMac, quirk_entries.imac5K_support
becomes true and dereferencing dm->adev->pdev immediately oopses.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/display/dc/link/link_detection.c b/drive=
rs/gpu/drm/amd/display/dc/link/link_detection.c
> index 386bdb0f2b5d6..9817118c64945 100644
> --- a/drivers/gpu/drm/amd/display/dc/link/link_detection.c
> +++ b/drivers/gpu/drm/amd/display/dc/link/link_detection.c
> @@ -1210,7 +1210,11 @@ static bool detect_link_and_local_sink(struct dc_l=
ink *link,
>  				if (!link->dpcd_caps.set_power_state_capable_edp)
>  					link->wa_flags.dp_keep_receiver_powered =3D true;
>  			}
> +			if (dc->config.imac5K_support) {
> +				const uint8_t val =3D 1;
> =20
> +				core_link_write_dpcd(link, DP_APPLE_5K_TILE_MODE, &val, 1);
> +			}
>  			sink_caps.transaction_type =3D DDC_TRANSACTION_TYPE_I2C_OVER_AUX;
>  			sink_caps.signal =3D SIGNAL_TYPE_EDP;
>  			break;

[Severity: Medium]
Is DP_APPLE_5K_TILE_MODE skipped during S3/S4 resume both before SMU resume
and during eDP resume detection?

First, amdgpu_device_ip_resume_phase2() explicitly skips
AMD_IP_BLOCK_TYPE_DCE and resumes SMU before
amdgpu_device_ip_resume_phase3() resumes DCE, so reordering ip_blocks[] in
amdgpu_discovery.c does not keep the display-before-SMU order on resume.

Second, when dm_resume() calls dc_link_detect() with
DETECT_REASON_RESUMEFROMS3S4, detect_link_and_local_sink() takes its early
return whenever link->local_sink is already set and
allow_edp_hotplug_detection is false, bypassing this DP_APPLE_5K_TILE_MODE
write.  If eDP is not immediately re-enabled via modeset, 0x4F1 remains
unprogrammed after resume.

[ ... ]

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
Can ignoring the lane status bits here mask genuine link loss on link 1,
and why is reading DP_LANE0_1_STATUS safe across all operating contexts?

Normally dp_check_link_loss_status() reads DP_SINK_COUNT through DPCD 0x205
and verifies CR_DONE, CHANNEL_EQ_DONE, SYMBOL_LOCKED, and interlane
alignment.  Replacing that with a 1-byte DP_LANE0_1_STATUS read whose value
is discarded only catches AUX failures, which can hide dropped lane lock and
suppress retries or fallback.

The commit message does not explain why dp_check_link_loss_status() fails on
link 1 or why this DPCD read is safe across non-5K modes, suspend/resume,
and link retraining on all three matched iMac models.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221050606.5844=
2-1-atharvatiwarilinuxdev@gmail.com?part=3D1
