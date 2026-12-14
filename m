Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE70606A321
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 23:36:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4PkrQgB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C80410ECBD;
	Mon, 14 Dec 2026 23:36:26 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 66C3510E040;
 Mon, 14 Dec 2026 23:36:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5264260E37;
 Mon, 14 Dec 2026 23:36:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D395A1F00936;
 Mon, 14 Dec 2026 23:36:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797291378;
 bh=xcnXtPTLy24wI8E5waJ91BIn5vKJexR1646LJR8R2ik=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=n4PkrQgB4BwfWPEtJe53ndRzCRTQgFXGxbbWmKJGCMlg7fBa+3F8FxckM/MAvqVEK
 y9XLR5Bss1Y/QVfjXTCC+SYnb1HpNVe2f+xRJOOnOgici2/Pu4gFILCss8VZiPb4qN
 H1qZNCD0EWIX1wRIR4kJCBMHPndntNte8k6wqaKEFQDM9tndwmB+E/yyoe+kPP5ANU
 In8infGWODaJiHTRY6mbLBkWjgJ7epMm/BgcaU4LR/OVc0U5iY1BUbTKQpnjzQ4pwW
 kfSaL/6W33qrJatA/+CkEWZ83mafVVNYagJbQjZtDVFw3QVfHdWsMSrkOX6h+AMTOW
 4z/rko8dQF3pw==
Message-ID: <sashiko-outbox-269620@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/amd/display: bound SST DP DSC by EDID HDMI
 FRL ceiling
To: "Andrei Rusu de Castro" <arc@empyreal.works>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-amdgpu-usb4-dsc-v2-2-7a41d9e2@empyreal.works>
References: <20261215-amdgpu-usb4-dsc-v2-cover-7a41d9e2@empyreal.works>
 <20261215-amdgpu-usb4-dsc-v2-2-7a41d9e2@empyreal.works>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 23:36:16 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] drm/amd/display: amdgpu_dm_bound_dp_frl_dsc() disables DP DSC
  on non-DSC HDMI
- [High] drm/amd/display: wrong HBlank FRL math in
  amdgpu_dm_edid_frl_dsc_bw_kbps()
- [High] drm/amd/display: amdgpu_dm_bound_dp_frl_dsc() breaks
  local-decode DP DSC
- [Medium] drm/amd/display: uncompressed FRL checks omit 16b/18b and
  framing overhead
- [Medium] drm/amd/display: disguised FRL converter fallback selects
  invalid 6 bpc RGB
- [Medium] drm/amd/display: amdgpu_dm_bound_dp_frl_dsc() omits 12 bpp
  cap for 4:2:2/4:2:0
- [Medium] drm/amd/display: update_dsc_caps() ignores EDID DSC for
  disguised FRL bridges
- [Medium] drm/amd/display: missing force_dsc_when_not_needed for FRL
  DSC
- [Medium] drm/amd/display: dc_dp_is_disguised_hdmi_frl_converter()
  matches DP branches
- [Medium] drm/amd/display: stale branch revisions misclassify
  hotplugged DP sinks
- [Medium] drm/amd/display: unlocked link->dpcd_caps reads race with
  dc_link_detect()
- [Low] drm/amd/display: forced DSC sets flags.DSC with zeroed dsc_cfg
  on FRL bridges
- [Low] drm/amd/display: unclamped frl_dsc_max_frl_rate in FRL DSC cap
--

commit 715983450ffd506143bc0d574dbaac215b8efc7b
Author: Andrei Rusu de Castro <arc@empyreal.works>

drm/amd/display: bound SST DP DSC by EDID HDMI FRL ceiling

This commit detects DP-to-HDMI 2.1 converters that clear
DOWNSTREAMPORT_PRESENT and bounds their SST DP DSC bandwidth and
uncompressed mode validation against the downstream HDMI sink's EDID FRL
capabilities.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c =
b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> index 5c44eea585471..4c1ec3f29d90c 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> @@ -1386,6 +1386,87 @@ static void apply_dsc_policy_for_edp(struct amdgpu=
_dm_connector *aconnector,
>  	}
>  }
> =20
> +static u32 amdgpu_dm_edid_frl_dsc_bw_kbps(const struct dc *dc,
> +					  const struct dc_sink *sink,
> +					  const struct dc_crtc_timing *timing)
> +{
> +	u8 rate =3D sink->edid_caps.frl_dsc_max_frl_rate;
> +	u64 frl_payload_kbps, hblank_kbps, target_kbps;
> +	u32 raw_kbps, hblank_pixels;
> +
> +	if (!sink->edid_caps.frl_dsc_support || !rate ||
> +	    !timing->h_addressable || timing->h_total < timing->h_addressable)
> +		return 0;
> +
> +	raw_kbps =3D dc_link_bw_kbps_from_raw_frl_link_rate_data(dc, rate);

[Severity: Low]
Should rate be clamped to sink->edid_caps.max_frl_rate?

drm_edid.c parses dsc_max_frl_rate and max_frl_rate independently, so a
non-conforming EDID advertising frl_dsc_max_frl_rate > max_frl_rate would
budget DSC above the sink's maximum FRL link rate.  The sibling
DISPLAY_DONGLE_DP_HDMI_CONVERTER path in apply_dsc_policy_for_stream() caps
dsc_sink_bw_in_kbps against sink_bw_in_kbps.

[ ... ]

> +	frl_payload_kbps =3D mul_u64_u32_div(raw_kbps, 865, 1000);
> +	hblank_pixels =3D timing->h_total - timing->h_addressable;
> +	hblank_kbps =3D mul_u64_u32_div((u64)(timing->pix_clk_100hz / 10) * 24,
> +				      hblank_pixels, timing->h_total);
> +	if (frl_payload_kbps <=3D hblank_kbps)
> +		return 0;
> +
> +	target_kbps =3D mul_u64_u32_div(frl_payload_kbps - hblank_kbps,
> +				      timing->h_total, timing->h_addressable);

[Severity: High]
Does hblank_kbps overcharge HBlank by multiplying by 24 payload bits instead
of 16?

In HDMI 2.1 Section 7.7.4.2 (as implemented in dml1_frl_cap_chk_compressed()
and compute_bpp_x16_from_frl_params()), active tri-bytes take 1.5 FRL
characters (24 payload bits) while blanking tri-bytes take 1.0 FRL character
(16 payload bits).  Because of that 50% overcharge, valid CTA-861 DSC modes
like 3840x2160@240Hz on FRL3 drop below the 8 bpp DSC minimum and are
rejected with DC_EXCEED_DONGLE_CAP.

This also omits halving the pixel clock for YCbCr 4:2:0 (tripling its HBlank
deduction), proportional compressed HCblank scaling, the HDMI 2.1 minimum
audio HBlank floor (hc_blank_audio_min >=3D 64 FRL characters), and
h_border_left + h_border_right in the active width.

[ ... ]

> +	timing_frl_kbps =3D dc_bandwidth_in_kbps_from_timing(&stream->timing,
> +							   DC_LINK_ENCODING_HDMI_FRL);
> +	uncomp_frl_kbps =3D dc_link_bw_kbps_from_raw_frl_link_rate_data(dc,
> +								      sink->edid_caps.max_frl_rate);
> +	force_dsc =3D aconnector->dsc_settings.dsc_force_enable =3D=3D DSC_CLK_=
FORCE_ENABLE ||
> +		    dsc_options->force_dsc_when_not_needed;
> +
> +	if (!force_dsc && timing_dp_kbps <=3D link_bw_kbps &&
> +	    (!uncomp_frl_kbps || timing_frl_kbps <=3D uncomp_frl_kbps))
> +		return false;

[Severity: Medium]
Does comparing timing_frl_kbps directly against uncomp_frl_kbps omit HDMI
2.1 16b/18b coding and FRL framing overhead?

dc_link_bw_kbps_from_raw_frl_link_rate_data() returns the raw wire rate
(e.g. 40 Gbps for FRL5), whereas dc_bandwidth_in_kbps_from_timing() returns
raw uncompressed pixel bitrate with no FRL overhead.  Reduced-blanking modes
between the ~86.5% usable FRL payload and 100% raw rate (such as
3840x2160@144Hz 10bpc RGB CVT-RB2 at 38.1 Gbps on FRL5) bypass DSC here and
pass the same raw comparison in link_validate_mode_timing(), overflowing the
downstream FRL link.

> +	frl_dsc_kbps =3D amdgpu_dm_edid_frl_dsc_bw_kbps(dc, sink, &stream->timi=
ng);
> +	if (!frl_dsc_kbps)
> +		return false;
> +
> +	*target_bw_kbps =3D min(link_bw_kbps, frl_dsc_kbps);

[Severity: High]
Does returning false when frl_dsc_kbps is 0 break DP DSC on non-DSC HDMI 2.1
sinks?

Many HDMI 2.1 TVs advertise 40 or 48 Gbps uncompressed FRL (max_frl_rate >
0) with frl_dsc_support =3D=3D false.  When a disguised converter drives su=
ch a
sink over DP 1.4 HBR3 at 4K@120Hz 8/10bpc RGB (or when USB4 DPIA bw_alloc
sets force_dsc_when_not_needed), amdgpu_dm_edid_frl_dsc_bw_kbps() returns 0,
skipping dc_dsc_compute_config() and causing dp_validate_mode_timing() to
reject previously working modes with DC_NO_DP_LINK_BANDWIDTH.

[Severity: High]
Should amdgpu_dm_bound_dp_frl_dsc() check DSC_PASSTHROUGH_SUPPORT and
aconnector->dsc_settings.dsc_force_disable_passthrough before applying HDMI
FRL DSC ceilings?

Unlike the sibling DISPLAY_DONGLE_DP_HDMI_CONVERTER path in
update_dsc_caps() and apply_dsc_policy_for_stream(), this path treats every
matched converter as a DSC passthrough bridge.  Converters that decompress
DP DSC locally into uncompressed HDMI 2.1 FRL fail mode validation on
non-DSC HDMI 2.1 displays or get unnecessarily capped to HDMI FRL DSC
limits, and the dsc_force_disable_passthrough override is ignored.

[Severity: Medium]
Does amdgpu_dm_bound_dp_frl_dsc() need to set
dsc_options->force_dsc_when_not_needed when timing_frl_kbps exceeds
uncomp_frl_kbps?

When timing_dp_kbps <=3D link_bw_kbps and timing_frl_kbps > uncomp_frl_kbps,
scaling by h_total / h_addressable can make min(link_bw_kbps, frl_dsc_kbps)
>=3D range.stream_kbps (for example, wide-HBlank 12 bpc RGB timings on FRL3=
).
With force_dsc_when_not_needed still false, decide_dsc_target_bpp_x16()
leaves target_bpp_x16 at 0 and returns false, so DSC stays disabled and
link_validate_mode_timing() rejects the mode with DC_EXCEED_DONGLE_CAP.

> +	if (!sink->edid_caps.frl_dsc_all_bpp &&
> +	    (stream->timing.pixel_encoding =3D=3D PIXEL_ENCODING_RGB ||
> +	     stream->timing.pixel_encoding =3D=3D PIXEL_ENCODING_YCBCR444) &&
> +	    (!dsc_options->max_target_bpp_limit_override_x16 ||
> +	     dsc_options->max_target_bpp_limit_override_x16 > 12 * 16))
> +		dsc_options->max_target_bpp_limit_override_x16 =3D 12 * 16;

[Severity: Medium]
Why is the 12 bpp cap for !frl_dsc_all_bpp restricted to RGB and YCbCr 4:4:=
4?

Because dc_dsc_compute_config() is called with DP link encoding,
dc_dsc_get_policy_for_timing() allows up to 16 bpp for YCbCr 4:2:2 and 15 or
16 bpp for 10/12-bpc YCbCr 4:2:0.  Native HDMI FRL DSC in
compute_bpp_x16_from_frl_params() enforces the 12 bpp (192 x16) ceiling
unconditionally across all pixel encodings when !hdmi_all_bpp.

[ ... ]

> @@ -1446,13 +1527,21 @@ static void apply_dsc_policy_for_stream(struct am=
dgpu_dm_connector *aconnector,
> =20
>  	} else if (sink->sink_signal =3D=3D SIGNAL_TYPE_DISPLAY_PORT) {
>  		if (sink->link->dpcd_caps.dongle_type =3D=3D DISPLAY_DONGLE_NONE) {
> -			if (dc_dsc_compute_config(aconnector->dc_link->ctx->dc->res_pool->dsc=
s[0],
> -						dsc_caps,
> -						&dsc_options,
> -						link_bandwidth_kbps,
> -						&stream->timing,
> -						dc_link_get_highest_encoding_format(aconnector->dc_link),
> -						&stream->timing.dsc_cfg)) {
> +			enum dc_link_encoding_format dp_enc =3D
> +				dc_link_get_highest_encoding_format(aconnector->dc_link);
> +			u32 target_bw_kbps;
> +
> +			if (amdgpu_dm_bound_dp_frl_dsc(aconnector, sink, stream,
> +						       &dsc_options,
> +						       link_bandwidth_kbps,
> +						       &target_bw_kbps) &&
> +			    dc_dsc_compute_config(aconnector->dc_link->ctx->dc->res_pool->dsc=
s[0],
> +						  dsc_caps,
> +						  &dsc_options,
> +						  target_bw_kbps,
> +						  &stream->timing,
> +						  dp_enc,
> +						  &stream->timing.dsc_cfg)) {

[Severity: Low]
Can this short-circuit leave stream->timing.flags.DSC set with an all-zero
stream->timing.dsc_cfg?

When debugfs forces DSC_CLK_FORCE_ENABLE on a disguised converter whose sink
has !frl_dsc_support, amdgpu_dm_bound_dp_frl_dsc() returns false and skips
dc_dsc_compute_config(), but the end of apply_dsc_policy_for_stream() still
sets stream->timing.flags.DSC =3D 1.  dc_bandwidth_in_kbps_from_timing() th=
en
returns 0 kbps, bypassing bandwidth checks, and dsc_prepare_config() later
trips ASSERT(dsc_cfg->dc_dsc_cfg.num_slices_h).

> diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_link_exports.c b/driv=
ers/gpu/drm/amd/display/dc/core/dc_link_exports.c
> index 5926e8a4f95a6..20d96d2d9d633 100644
> --- a/drivers/gpu/drm/amd/display/dc/core/dc_link_exports.c
> +++ b/drivers/gpu/drm/amd/display/dc/core/dc_link_exports.c
> @@ -331,6 +331,32 @@ uint32_t dc_link_bw_kbps_from_raw_frl_link_rate_data=
(const struct dc *dc, uint8_
>  	return dc->link_srv->bw_kbps_from_raw_frl_link_rate_data(bw);
>  }
> =20
> +bool dc_dp_is_disguised_hdmi_frl_converter(const struct dc_link *link,
> +					   const struct dc_sink *sink)
> +{
> +	unsigned int i;
> +
> +	if (!link || !sink ||
> +	    link->dpcd_caps.dongle_type !=3D DISPLAY_DONGLE_NONE ||
> +	    !sink->edid_caps.edid_hdmi || !sink->edid_caps.max_frl_rate)
> +		return false;
> +
> +	if (link->dpcd_caps.is_branch_dev ||
> +	    link->dpcd_caps.branch_dev_id ||
> +	    link->dpcd_caps.branch_hw_revision ||
> +	    link->dpcd_caps.branch_fw_revision[0] ||
> +	    link->dpcd_caps.branch_fw_revision[1] ||
> +	    link->dpcd_caps.dsc_caps.dsc_basic_caps.fields.dsc_support.DSC_PASS=
THROUGH_SUPPORT)
> +		return true;
> +
> +	for (i =3D 0; i < sizeof(link->dpcd_caps.branch_dev_name); i++) {
> +		if (link->dpcd_caps.branch_dev_name[i])
> +			return true;
> +	}
> +
> +	return false;
> +}

[Severity: Medium]
Does checking link->dpcd_caps.is_branch_dev (and branch IDs without
excluding is_branch_dev) misclassify spec-compliant DP-to-DP branch devices?

In get_active_converter_info(), is_branch_dev is always false when
PORT_PRESENT is cleared, and true only when PORT_PRESENT is 1.  A DP-to-DP
branch (such as a dock, hub, KVM switch, or MST hub in SST mode) has
is_branch_dev =3D=3D true with dongle_type =3D=3D DISPLAY_DONGLE_NONE; if t=
he
attached DP monitor exposes an HDMI 2.1 HF-VSDB in its shared EDID, this
function falsely matches it and applies HDMI FRL bandwidth and DSC limits to
a native DisplayPort path.

[Severity: Medium]
Can stale branch_hw_revision and branch_fw_revision values misclassify a
direct-attached native DP monitor after a hotplug?

get_active_converter_info() only writes branch_hw_revision and
branch_fw_revision when PORT_PRESENT is set and returns early without
clearing them when !PORT_PRESENT, and link_disconnect_sink() never zeroes
link->dpcd_caps.  Unplugging a DP branch device and plugging a native DP
monitor carrying an HDMI 2.1 HF-VSDB into the same port leaves those bytes
non-zero, causing dc_dp_is_disguised_hdmi_frl_converter() to return true
until driver reload.

[Severity: Medium]
If a disguised converter advertises DSC_PASSTHROUGH_SUPPORT without
DP_DSC_DECOMPRESSION_IS_SUPPORTED, can it ever enable DSC?

create_stream_for_sink() gates apply_dsc_policy_for_stream() on
dsc_caps.is_dsc_supported from update_dsc_caps().  For DISPLAY_DONGLE_NONE,
update_dsc_caps() only calls dc_dsc_parse_dsc_dpcd(), which checks bit 0
(DP_DSC_DECOMPRESSION_IS_SUPPORTED) and ignores bit 1
(DP_DSC_PASSTHROUGH_IS_SUPPORTED), so passthrough-only bridges bypass DSC
while link_validate_mode_timing() still rejects uncompressed modes above
max_frl_rate.

Even when bit 0 is also set, skipping dc_dsc_parse_dsc_edid() ignores the
HDMI sink's EDID DSC limits (10/12 bpc, native 4:2:0, max slices, total
chunk kbytes), and passing dp_enc instead of DC_LINK_ENCODING_HDMI_FRL
selects Simple 4:2:2 rather than HDMI 2.1 Native 4:2:2.

[Severity: Medium]
Does dc_dp_is_disguised_hdmi_frl_converter() race with dc_link_detect()
when reading link->dpcd_caps without dm->dc_lock?

amdgpu_dm_connector_mode_valid() and amdgpu_dm_atomic_check() call this
helper via amdgpu_dm_bound_dp_frl_dsc() and link_validate_mode_timing()
without holding adev->dm.dc_lock or aconnector->hpd_lock, while HPD workers
update link->dpcd_caps across blocking AUX DPCD reads under dm->dc_lock:

CPU0 (HPD worker)                 CPU1 (atomic_check / mode_valid)
handle_hpd_irq_helper()
  mutex_lock(&dm->dc_lock)
  dc_link_detect()
    read_dp_device_vendor_id()
      write branch_dev_id/name
    get_active_converter_info()
      write is_branch_dev
      write provisional dongle_type
      core_link_read_dpcd() [sleeps]
                                  amdgpu_dm_bound_dp_frl_dsc()
                                    dc_dp_is_disguised_hdmi_frl_converter()
                                      reads dongle_type, branch_dev_id,
                                      dsc_caps  <-- data race / torn read
      finalize dongle_type
    memset(&dpcd_caps.dsc_caps, 0)
  mutex_unlock(&dm->dc_lock)

Because dc_commit_streams() also reaches link_validate_mode_timing() with
dm->dc_lock already held, snapshotting or caching the needed dpcd_caps state
(as amdgpu_dm_dpia_links_share_usb4_port() does) needs to avoid recursively
acquiring dm->dc_lock on the commit path.

> diff --git a/drivers/gpu/drm/amd/display/dc/link/link_validation.c b/driv=
ers/gpu/drm/amd/display/dc/link/link_validation.c
> index d7bd352880b3b..6b7b8137406cb 100644
> --- a/drivers/gpu/drm/amd/display/dc/link/link_validation.c
> +++ b/drivers/gpu/drm/amd/display/dc/link/link_validation.c
> @@ -639,6 +639,20 @@ enum dc_status link_validate_mode_timing(
>  				link,
>  				timing))
>  			return DC_NO_DP_LINK_BANDWIDTH;
> +		if (stream->signal =3D=3D SIGNAL_TYPE_DISPLAY_PORT &&
> +		    !timing->flags.DSC &&
> +		    dc_dp_is_disguised_hdmi_frl_converter(link, stream->sink)) {
> +			u8 max_frl =3D stream->sink->edid_caps.max_frl_rate;
> +			u32 sink_frl_bw =3D
> +				dc_link_bw_kbps_from_raw_frl_link_rate_data(link->dc,
> +									    max_frl);
> +			u32 timing_frl_bw =3D
> +				dc_bandwidth_in_kbps_from_timing(timing,
> +								 DC_LINK_ENCODING_HDMI_FRL);
> +
> +			if (sink_frl_bw && timing_frl_bw > sink_frl_bw)
> +				return DC_EXCEED_DONGLE_CAP;
> +		}
>  		break;

[Severity: Medium]
When this check rejects 8 bpc RGB without DSC, does the fallback loop in
amdgpu_dm_create_validate_stream_for_sink() pick invalid 6 bpc RGB?

is_hdmi_ep in amdgpu_dm_create_validate_stream_for_sink() only checks
SIGNAL_TYPE_HDMI_* and DISPLAY_DONGLE_DP_HDMI_CONVERTER, so it stays false
for disguised HDMI FRL converters and leaves 6 bpc in bpc_mask.  When 8 bpc
RGB exceeds sink_frl_bw (for example, 4K@120Hz on FRL3 at 28.51 Gbps vs
21.38 Gbps at 6 bpc), the inner bpc_order loop selects COLOR_DEPTH_666
(which is undefined in HDMI/FRL) before trying YCbCr 4:2:2 or YCbCr 4:2:0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-amdgpu-usb=
4-dsc-v2-cover-7a41d9e2@empyreal.works?part=3D2
