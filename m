Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C63606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 18:58:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2dM0QXS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE16810E3B6;
	Tue, 22 Dec 2026 18:58:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDF5110E3B6
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 18:58:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D079260CB8;
 Tue, 22 Dec 2026 18:58:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 729311F000D9;
 Tue, 22 Dec 2026 18:58:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797965924;
 bh=xbQXBEk50KW7DyVkvYGwa51MfGlMfXcVz6t68KRIdfs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=g2dM0QXSZ9Bk/9i+0bxMMjn0k893mCeSpNYTuwzDOJMmADOeO4fL3aO9VptGaeuiQ
 SlqPV9AM2RsU2W1FxD9L+aLDjQnNna9CbBBVQ/gmFBd0h7nvnO5+5LHFRTcl2p/whn
 Jm7ay70jpnnCdntMTmd6VboiSl0USVgthJ0hTI2BmtcfEuFK1/SC9xp9JDvZ4Di5ZH
 2/ONoOGMoVC3fCoIJuRn+wRlQg7BaxbwSqyhBxK1KFYYdW6OQkMsolJGVEJK+ROAmy
 ECp+8h0IrNhXVnUVpbX6Z/Or1w5I6aelhub1SX5UX7uuEF7UGVjEDxbFNt7Yout/C5
 sDsspGc6NCbtg==
Message-ID: <sashiko-outbox-284860@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] drm/amd/display: hide AMD source info from VSDB
 v1/v2 HDR eDP panels
To: "Melissa Wen" <mwen@igalia.com>
Cc: amd-gfx@lists.freedesktop.org
In-Reply-To: <20261222184323.2003157-1-mwen@igalia.com>
References: <20261222184323.2003157-1-mwen@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:58:44 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/amd/display: incomplete OLED check breaks non-OLED AMD AUX
  backlight
- [Medium] drm/amd/display: hide_source_id fails on fast boot and breaks
  re-detect
- [Medium] drm/amd/display: unlocked display_info read in
  dm_helpers_dp_write_dpcd()
- [Low] drm/amd/display: VSDB v1/v2 check misses v3 HDR eDP panels using
  v1 packets
--

commit 398a52747804514b10fd21bbedbaf219e52547f3
Author: Melissa Wen <mwen@igalia.com>

drm/amd/display: hide AMD source info from VSDB v1/v2 HDR eDP panels

This patch intercepts DPCD writes to the AMD source OUI and device ID
registers in dm_helpers_dp_write_dpcd() and writes zeroes instead on
non-OLED HDR eDP panels advertising AMD VSDB v1 or v2.

Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/3200
Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/5496

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c b/=
drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
> index 2bab812dd0bc9..7f00bbb59b3c3 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
> @@ -747,10 +747,28 @@ bool dm_helpers_dp_write_dpcd(
>  		uint32_t size)
>  {
>  	struct amdgpu_dm_connector *aconnector =3D link->priv;
> +	static const u8 source_id[sizeof(struct dpcd_amd_signature) + sizeof(st=
ruct dpcd_amd_device_id)];
> +	const struct drm_display_info *display_info;
> +	bool hide_source_id;
> =20
>  	if (!aconnector)
>  		return false;
> =20
> +	display_info =3D &aconnector->base.display_info;

[Severity: Medium]
Is it safe to read aconnector->base.display_info here without holding
dev->mode_config.mutex?

drm_edid_connector_update() calls drm_reset_display_info(), which zeroes
amd_vsdb and hdr_sink_metadata in place under dev->mode_config.mutex before
repopulating them.  Runtime callers of dm_helpers_dp_write_dpcd() such as
amdgpu_dm_atomic_commit_tail() hold only dm->dc_lock:

CPU0                                    CPU1
amdgpu_dm_atomic_commit_tail()          drm_mode_getconnector()
  lock(dm->dc_lock)                       lock(dev->mode_config.mutex)
  dc_commit_streams()                     amdgpu_dm_connector_get_modes()
    ...                                     drm_edid_connector_update()
    dpcd_set_source_specific_data()           drm_reset_display_info()
      dm_helpers_dp_write_dpcd()                memset(amd_vsdb, 0, ...)
        read display_info->amd_vsdb  <-- data race (sees 0)

If CPU0 observes the zeroed fields, hide_source_id evaluates to false and
the real AMD OUI is written, leaving HDR broken until the next full DPMS
cycle.  Because hide_source_id is computed before checking in_range(), every
eDP DPCD write performs these unlocked loads; when called from HDCP's
lp_write_dpcd() under hdcp_w->mutex, link->dpcd_sink_ext_caps.bits.oled also
races with dpcd_read_sink_ext_caps().

Acquiring dev->mode_config.mutex here would create an ABBA deadlock with
amdgpu_dm_connector_detect(), which takes dc_lock under mode_config.mutex,
so caching the flag when updating EDID and sink caps would avoid the race.

> +	hide_source_id =3D link->connector_signal =3D=3D SIGNAL_TYPE_EDP &&
> +			 !link->dpcd_sink_ext_caps.bits.oled &&

[Severity: High]
Will excluding only link->dpcd_sink_ext_caps.bits.oled break non-OLED panels
that rely on AMD AUX backlight control?

enable_link_dp() and dce110_edp_backlight_control() call
edp_backlight_enable_aux() not only when bits.oled is set, but also when
sdr_aux_backlight_control or hdr_aux_backlight_control is set, writing AMD
source-specific DP_SOURCE_BACKLIGHT_ENABLE (0x32F) whenever VESA
panel_luminance_control is absent.  Similarly,
amdgpu_dm_update_connector_ext_caps() selects BACKLIGHT_CONTROL_AMD_AUX on
non-OLED panels when amdgpu_backlight is 1.  Zeroing DP_SOURCE_OUI can stop
the panel TCON from honoring these registers, leaving the screen dark or
brightness uncontrollable after a modeset or resume.

This check also misses OLED panels identified only via DisplayID
(display_info->panel_type =3D=3D DRM_MODE_PANEL_TYPE_OLED in
amdgpu_dm_set_panel_type()).  Keying on static EDID capability rather than
active HDR mode also keeps the AMD source ID hidden during SDR operation.

> +			 (display_info->amd_vsdb.version =3D=3D 1 ||
> +			  display_info->amd_vsdb.version =3D=3D 2) &&

[Severity: Low]
Does checking only amd_vsdb.version 1 and 2 leave AMD VSDB v3 HDR eDP panels
without Replay broken?

In amdgpu_dm_update_freesync_state_on_stream(), eDP panels only upgrade
packet_type to PACKET_TYPE_FS_V3 when vsdb_info.replay_mode is set or
max_vfreq > 255.  A VSDB v3 HDR eDP panel without Replay and with
max_vfreq <=3D 255 still receives PACKET_TYPE_VRR, which
mod_freesync_build_vrr_infopacket() sends through build_vrr_infopacket_v1()
without PQ EOTF signaling, while hide_source_id also stays false.

> +			 (display_info->hdr_sink_metadata.hdmi_type1.eotf &
> +			  BIT(HDMI_EOTF_SMPTE_ST2084));
> +
> +	if (hide_source_id &&
> +	    in_range(address, DP_SOURCE_OUI, sizeof(source_id))) {
> +		address =3D DP_SOURCE_OUI;
> +		data =3D source_id;
> +		size =3D sizeof(source_id);
> +	}

[Severity: Medium]
Can hide_source_id take effect during initial boot detection, or on laptops
using seamless boot or eDP fast boot?

During boot, detect_link_and_local_sink() calls detect_edp_sink_caps() ->
retrieve_link_cap() -> dpcd_set_source_specific_data() before
dm_helpers_read_local_edid() populates aconnector->base.display_info, so
amd_vsdb.version and hdr_sink_metadata are still zero and the real AMD
Source OUI is written.  On the initial modeset,
link_set_dpms_on_pre_enable_link() returns DC_DPMS_SKIPPED_HANDSHAKE for
seamless boot and non-DDS eDP fast boot, skipping enable_link_dp(); later
enabling HDR without a timing or output_color_space change skips link
reprogram in dce110_apply_ctx_to_hw(), leaving HDR gray-washed until a full
DPMS cycle or suspend/resume.

On a later full eDP re-detection, display_info is already populated, so
dpcd_set_source_specific_data() zeroes DP_SOURCE_OUI before
dpcd_read_sink_ext_caps() reads DP_SOURCE_SINK_CAP (0x317), making
dpcd_sink_ext_caps inconsistent with boot.  dpcd_set_source_specific_data()
also still writes DP_SOURCE_MINIMUM_HBLANK_SUPPORTED (0x340) right after
DP_SOURCE_OUI is zeroed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222184323.2003=
157-1-mwen@igalia.com?part=3D1
