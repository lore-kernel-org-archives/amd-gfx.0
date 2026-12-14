Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C5D606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 23:10:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X6dozxw0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B0EC10EC23;
	Mon, 14 Dec 2026 23:09:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B1B5F10EC23
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 23:09:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 73E9A4172B;
 Mon, 14 Dec 2026 23:09:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 427B11F00936;
 Mon, 14 Dec 2026 23:09:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797289790;
 bh=dcSOHGFjXSjBdxZRjQer8+UX9YBlIX/CIZBn6ROS0Os=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=X6dozxw0VbxltIADDiycXw0/jQUVSA+7/n3JXVNBksUKCRHEaG70nIxNLZLOOD3Az
 5CqlIgK7L1L3Z+5P4elkWt+jApWjnAkRRrV95MKhp+I9DpFu/TVr/VBEbd+OazRVyp
 +18M71ru5yesbtbLZ9m5MAJRF+vXJrfjaxNJLqQfvsav/4DHTg8sn75a54H3uAGFxh
 /5ar0qRzi7MViYP/sXVePMIPqRZUkH0JvKlFG9ELL3UwrkMKeAU0oQ9MeuG2ORwVkL
 GkUJF7zNimznh/O0LSUx+nsf+0+BWTVn3kqbrfZmQ0Z1mUnyAun1YJzDY8sEqBJXxW
 Y4aUZqy03G0Vw==
Message-ID: <sashiko-outbox-269603@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Revert "drm/amd/display: Clean up FreeSync capability
 detection"
To: "Alex Hung" <alex.hung@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214225148.554179-1-alex.hung@amd.com>
References: <20261214225148.554179-1-alex.hung@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 23:09:49 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/amd/display: DP/eDP skips vsdb_info update, breaking >255
  Hz FreeSync v3
- [Medium] drm/amd/display: PCON branch skips clearing stale vsdb_info
  when VSDB absent
- [Medium] drm/amd/display: PCON branch keeps freesync_capable on narrow
  VSDB range
- [Medium] drm/amd/display: HDMI/DP re-probe leaves stale min_vfreq and
  max_vfreq
- [Low] drm/amd/display: commit message misstates PCON VSDB v0 and omits
  HDMI changes
--

commit 3c25de3365caf7412e6e26bf01e95e7a1a9879ba
Author: Alex Hung <alex.hung@amd.com>

> Revert "drm/amd/display: Clean up FreeSync capability detection"
>
> This reverts commit ee28f3446dde3049c23ff647fcdab2f9c4944876.
>
> Pulling get_amd_vsdb() and applying the AMD VSDB refresh range globally
> in amdgpu_dm_update_freesync_caps() introduces several regressions:
>
> - DP and eDP sinks report the AMD VSDB refresh range instead of the
>   base EDID Display Range Limits, breaking
>   igt@amdgpu/amd_vrr_range@freesync-parsing when the ranges differ.
> - Sinks with an AMD VSDB where freesync_supported is false skip the
>   monitor_range fallback, leaving min_vfreq/max_vfreq zero or stale.
> - DP sinks without allow_invalid_MSA_timing_param still populate
>   min_vfreq/max_vfreq.
> - The PCON path applies the VSDB range even when amd_vsdb_version is 0.
>
> Revert to per-signal AMD VSDB lookup and refresh rate range handling.
>
> Fixes: ee28f3446dde ("drm/amd/display: Clean up FreeSync capability detec=
tion")
> Cc: Alex Huang <Alex.Huang2@amd.com>
> Cc: Mario Limonciello <superm1@kernel.org>
> Signed-off-by: Alex Hung <alex.hung@amd.com>

[Severity: Low]
Is the fourth bullet accurate?  get_amd_vsdb() returns
connector->display_info.amd_vsdb.version !=3D 0, so has_vsdb was already fa=
lse
whenever amd_vsdb_version was 0.

The message also describes this as a pure revert of ee28f3446dde
("drm/amd/display: Clean up FreeSync capability detection") without noting
two behavioral changes to later code: dropping has_vsdb from the HDMI branch
so amdgpu_dm_apply_hdmi_vrr_override() from ec06bd16313f ("drm/amd/display:
Add debugfs override for HDMI VRR") now runs on HDMI sinks without an AMD
VSDB, and moving the HF-VSDB fallback inside the HDMI-only branch.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c =
b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> index 9cbc0d8ce21db..f2235e250b72b 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c

[ ... ]

> @@ -3965,86 +3957,105 @@ void amdgpu_dm_update_freesync_caps(struct drm_c=
onnector *connector,
>  			 msa_ret, mst_ignore_msa,
>  			 amdgpu_dm_connector->min_vfreq, amdgpu_dm_connector->max_vfreq,
>  			 freesync_capable);
> -	} else if (sink->sink_signal =3D=3D SIGNAL_TYPE_DISPLAY_PORT ||
> -		   sink->sink_signal =3D=3D SIGNAL_TYPE_EDP) {
> +	} else if (edid && (sink->sink_signal =3D=3D SIGNAL_TYPE_DISPLAY_PORT ||
> +		     sink->sink_signal =3D=3D SIGNAL_TYPE_EDP)) {
>  		if (amdgpu_dm_connector->dc_link &&
> -		    amdgpu_dm_connector->dc_link->dpcd_caps.allow_invalid_MSA_timing_p=
aram &&
> -		    amdgpu_dm_connector->max_vfreq - amdgpu_dm_connector->min_vfreq > =
10)
> -			freesync_capable =3D true;
> +		    amdgpu_dm_connector->dc_link->dpcd_caps.allow_invalid_MSA_timing_p=
aram) {
> +			amdgpu_dm_connector->min_vfreq =3D connector->display_info.monitor_ra=
nge.min_vfreq;
> +			amdgpu_dm_connector->max_vfreq =3D connector->display_info.monitor_ra=
nge.max_vfreq;
> +			if (amdgpu_dm_connector->max_vfreq - amdgpu_dm_connector->min_vfreq >=
 10)
> +				freesync_capable =3D true;
> +		}
> +
> +		get_amd_vsdb(amdgpu_dm_connector, &vsdb_info);
> =20
>  		if (vsdb_info.replay_mode) {
> +			amdgpu_dm_connector->vsdb_info.replay_mode =3D vsdb_info.replay_mode;
> +			amdgpu_dm_connector->vsdb_info.amd_vsdb_version =3D vsdb_info.amd_vsd=
b_version;
>  			amdgpu_dm_connector->as_type =3D ADAPTIVE_SYNC_TYPE_EDP;
>  		}

[Severity: High]
Does gating the vsdb_info copy on vsdb_info.replay_mode break FreeSync v3
infopackets on DP and non-Replay eDP monitors above 255 Hz?

Commit e1c2682397f2 ("drm/amd/display: Use FreeSync v3 infopacket for sinks
above 255 Hz") relies on amdgpu_dm_connector->vsdb_info.amd_vsdb_version
being populated on every DP and eDP sink so that
amdgpu_dm_update_freesync_state_on_stream() selects PACKET_TYPE_FS_V3 when
amd_vsdb_version =3D=3D 3 and max_vfreq > 255.  With amd_vsdb_version left =
at 0,
it falls back to PACKET_TYPE_FS_V1, where build_vrr_infopacket_data_v1()
saturates the transmitted maximum refresh rate at 255 Hz.

Also, because neither the disconnect path nor this branch clears
amdgpu_dm_connector->vsdb_info when replay_mode is false, hotplugging from a
VSDB or Replay sink to a plain DP sink leaves stale replay_mode and
amd_vsdb_version values for amdgpu_dm_link_supports_replay() and
amdgpu_dm_update_freesync_state_on_stream().  Assigning
amdgpu_dm_connector->vsdb_info =3D vsdb_info unconditionally here would avo=
id
both regressions.

> -	} else if (has_vsdb && (sink->sink_signal =3D=3D SIGNAL_TYPE_HDMI_TYPE_=
A ||
> -				sink->sink_signal =3D=3D SIGNAL_TYPE_HDMI_FRL)) {
> +
> +	} else if (drm_edid &&
> +		  (sink->sink_signal =3D=3D SIGNAL_TYPE_HDMI_TYPE_A ||
> +		   sink->sink_signal =3D=3D SIGNAL_TYPE_HDMI_FRL)) {
>  		if (amdgpu_dm_apply_hdmi_vrr_override(connector, sink, &force_hdmi_vrr=
))
>  			goto update;
> +
>  		if (!force_hdmi_vrr) {
> +			has_vsdb =3D get_amd_vsdb(amdgpu_dm_connector, &vsdb_info);
>  			amdgpu_dm_connector->vsdb_info =3D vsdb_info;
> -			sink->edid_caps.freesync_vcp_code =3D vsdb_info.freesync_mccs_vcp_cod=
e;
> +			if (has_vsdb) {
> +				sink->edid_caps.freesync_vcp_code =3D
> +					vsdb_info.freesync_mccs_vcp_code;
> =20
> -			if (vsdb_info.freesync_supported) {
> -				amdgpu_dm_connector->min_vfreq =3D vsdb_info.min_refresh_rate_hz;
> -				amdgpu_dm_connector->max_vfreq =3D vsdb_info.max_refresh_rate_hz;
> -				if (amdgpu_dm_connector->max_vfreq - amdgpu_dm_connector->min_vfreq =
> 10)
> -					freesync_capable =3D true;
> -
> -				connector->display_info.monitor_range.min_vfreq =3D vsdb_info.min_re=
fresh_rate_hz;
> -				connector->display_info.monitor_range.max_vfreq =3D vsdb_info.max_re=
fresh_rate_hz;
> +				if (vsdb_info.freesync_supported) {
> +					amdgpu_dm_connector->min_vfreq =3D
> +						vsdb_info.min_refresh_rate_hz;
> +					amdgpu_dm_connector->max_vfreq =3D
> +						vsdb_info.max_refresh_rate_hz;

[Severity: Medium]
Can an HDMI or DP re-probe without an intervening disconnect leave stale
min_vfreq and max_vfreq on amdgpu_dm_connector?

If an HDMI EDID has neither AMD VSDB FreeSync nor HF-VSDB VRR (or a DP/eDP
link lacks allow_invalid_MSA_timing_param), min_vfreq and max_vfreq are no
longer reset to 0.  Re-probing via amdgpu_dm_connector_funcs_force() ->
amdgpu_dm_connector_get_modes() -> amdgpu_dm_connector_ddc_get_modes() calls
amdgpu_dm_update_freesync_caps() without a prior NULL-EDID call, and
amdgpu_dm_connector_add_freesync_modes() then checks only
max_vfreq - min_vfreq > 10, synthesizing bogus FreeSync video modes for a
non-VRR EDID.

[ ... ]

> @@ -4052,15 +4063,24 @@ void amdgpu_dm_update_freesync_caps(struct drm_co=
nnector *connector,
>  	    sink->sink_signal !=3D SIGNAL_TYPE_DISPLAY_PORT_MST)
>  		as_type =3D dm_get_adaptive_sync_support_type(amdgpu_dm_connector->dc_=
link);
> =20
> -	if (has_vsdb && as_type =3D=3D FREESYNC_TYPE_PCON_IN_WHITELIST) {
> -		sink->edid_caps.freesync_vcp_code =3D vsdb_info.freesync_mccs_vcp_code;
> +	if (as_type =3D=3D FREESYNC_TYPE_PCON_IN_WHITELIST) {
> +		has_vsdb =3D get_amd_vsdb(amdgpu_dm_connector, &vsdb_info);
> +		if (has_vsdb) {
> +			amdgpu_dm_connector->vsdb_info =3D vsdb_info;
> +			sink->edid_caps.freesync_vcp_code =3D vsdb_info.freesync_mccs_vcp_cod=
e;

[Severity: Medium]
Should amdgpu_dm_connector->vsdb_info =3D vsdb_info happen outside if
(has_vsdb) here as well?

Neither the disconnect path nor the DP branch clears vsdb_info, so replacing
a FreeSync HDMI monitor behind a whitelisted PCON with a display that has no
AMD VSDB leaves stale vsdb_info cached, regressing 732a16500094
("drm/amd/display: refresh cached HDMI FreeSync state") on the PCON path and
causing amdgpu_dm_update_freesync_state_on_stream() to emit mismatched
FreeSync SDP packets.

> -		if (vsdb_info.freesync_supported && vsdb_info.amd_vsdb_version > 0) {
> -			amdgpu_dm_connector->pack_sdp_v1_3 =3D true;
> -			amdgpu_dm_connector->as_type =3D as_type;
> +			if (vsdb_info.freesync_supported && vsdb_info.amd_vsdb_version > 0) {
> +				amdgpu_dm_connector->pack_sdp_v1_3 =3D true;
> +				amdgpu_dm_connector->as_type =3D as_type;
> =20
> -			if (amdgpu_dm_connector->max_vfreq - amdgpu_dm_connector->min_vfreq >=
 10)
> -				freesync_capable =3D true;
> +				amdgpu_dm_connector->min_vfreq =3D vsdb_info.min_refresh_rate_hz;
> +				amdgpu_dm_connector->max_vfreq =3D vsdb_info.max_refresh_rate_hz;
> +				if (amdgpu_dm_connector->max_vfreq - amdgpu_dm_connector->min_vfreq =
> 10)
> +					freesync_capable =3D true;
> +
> +				connector->display_info.monitor_range.min_vfreq =3D vsdb_info.min_re=
fresh_rate_hz;
> +				connector->display_info.monitor_range.max_vfreq =3D vsdb_info.max_re=
fresh_rate_hz;
> +			}

[Severity: Medium]
Can freesync_capable remain true here if the AMD VSDB range is 10 Hz or
narrower?

dm_get_adaptive_sync_support_type() requires allow_invalid_MSA_timing_param,
so the earlier DP branch has already set freesync_capable =3D true whenever
the base EDID monitor_range exceeds 10 Hz.  When this block overwrites
min_vfreq and max_vfreq with a narrower VSDB range, it never clears
freesync_capable, leaving vrr_capable advertised with an invalid range.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214225148.5541=
79-1-alex.hung@amd.com?part=3D1
