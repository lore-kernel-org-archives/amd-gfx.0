Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B36D1606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 20:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhLBmp5o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5186F10EC5C;
	Mon, 14 Dec 2026 20:18:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5622310EC5C;
 Mon, 14 Dec 2026 20:18:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 109B741268;
 Mon, 14 Dec 2026 20:18:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C74291F01564;
 Mon, 14 Dec 2026 20:18:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797279530;
 bh=+AD3TgkYdRpYyRbkkq1rB6JIK3fmtzhH4Njk4v9oJd0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=AhLBmp5owUJDq8tHS70MaMBqQA9rAcE1Jm6AVb/1LHtRGYwFsb2rDIFLVDBSJzum+
 l50e8s4rDbkAzk3T0XzkKnhsaLNDS6Mgc2PlNT/8ZM3+BnlxxS5BVU6R0sK1bzQdNI
 bdzURoxVfJmLlngTif7tamEKYlF21GRi3rWtoTihwxwARuss4kQz2PLemC6DU9SykV
 5niyHAUIjkNPM2gss9eJ1s7AkjokRi0GjsEiIka6dKK8+0fkIfv+BNec8WmFsz7W0A
 w0a3ls+8GjRehTZxAL1e9KxcFz2SJhNPNVPjpXpD2vRtleipnQwgGEDUYOp+sq0mkk
 ZnC5ZHYDI9HXg==
Message-ID: <sashiko-outbox-269418@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/amd/display: bound SST DP DSC by EDID HDMI FRL
 ceiling
To: "Andrei Rusu de Castro" <arc@empyreal.works>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261214-amdgpu-usb4-dsc-2-5b92e310@empyreal.works>
References: <20261214-amdgpu-usb4-dsc-cover-5b92e310@empyreal.works>
 <20261214-amdgpu-usb4-dsc-2-5b92e310@empyreal.works>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 20:18:50 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/amd/display: inverted HBlank math and missing FRL overhead
  in DSC cap
- [Medium] drm/amd/display: DSC FRL cap ignores uncompressed
  max_frl_rate
- [Medium] drm/amd/display: failed FRL DSC falls back to uncompressed DP
  validation
- [Medium] drm/amd/display: FRL DSC cap misclassifies native DP and
  local-decode sinks
--

commit 2af383ca53cd73dc4ca692be2a3224e71f80efe5
Author: Andrei Rusu de Castro <arc@empyreal.works>

drm/amd/display: bound SST DP DSC by EDID HDMI FRL ceiling

This commit adds amdgpu_dm_edid_frl_dsc_bw_kbps() to compute an HDMI FRL
bandwidth ceiling from sink->edid_caps.frl_dsc_max_frl_rate and clamps the
DSC target bandwidth in apply_dsc_policy_for_stream() when dongle_type is
DISPLAY_DONGLE_NONE.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c =
b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> index 85028b51c375a..01c318abf02c0 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> @@ -1358,6 +1358,23 @@ bool amdgpu_dm_dpia_port_shared_active(struct drm_=
device *dev,
>  	return false;
>  }
> =20
> +static u32 amdgpu_dm_edid_frl_dsc_bw_kbps(const struct dc *dc,
> +					  const struct dc_sink *sink,
> +					  const struct dc_crtc_timing *timing)
> +{
> +	u8 rate =3D sink->edid_caps.frl_dsc_max_frl_rate;
> +	u64 payload_kbps;
> +	u32 raw_kbps;
> +
> +	if (!sink->edid_caps.frl_dsc_support || !rate || !timing->h_total)
> +		return 0;
> +
> +	raw_kbps =3D dc_link_bw_kbps_from_raw_frl_link_rate_data(dc, rate);
> +	payload_kbps =3D div_u64((u64)raw_kbps * 8, 9);
> +
> +	return div_u64(payload_kbps * timing->h_addressable, timing->h_total);
> +}

[Severity: High]
Does scaling payload_kbps by h_addressable / h_total apply the active
horizontal fraction in the wrong direction while omitting FRL overheads?

dc_dsc_compute_config() -> compute_bpp_x16_from_target_bandwidth() divides
target_bandwidth_kbps by timing->pix_clk_100hz / 10, which already spans
h_total.  Multiplying by h_addressable / h_total double-penalizes HBlank,
whereas FRL with HBlank borrowing scales in the opposite direction.

On 3840x2160@240Hz CTA-861 over FRL3 (24 Gbps raw), this returns about
18.62 Gbps, below the 8 bpp minimum (~19.6 Gbps with DP DSC overhead),
causing dc_dsc_compute_config() to fail and leave DSC disabled even though
8 bpp fits.

Conversely, omitting the FRL framing, clock tolerance, and minimum audio
HBlank overheads modeled in compute_bpp_x16_from_frl_params() over-budgets
tight timings like 7680x4320@60Hz CVT-RBv2 on FRL3, picking a bpp that
leaves fewer than 64 HBlank characters per line and overflows the FRL link.

timing->h_addressable also omits h_border_left + h_border_right, unlike
setup_dsc_config().

[ ... ]

> @@ -1412,10 +1429,24 @@ static void apply_dsc_policy_for_stream(struct am=
dgpu_dm_connector *aconnector,
> =20
>  	} else if (sink->sink_signal =3D=3D SIGNAL_TYPE_DISPLAY_PORT) {
>  		if (sink->link->dpcd_caps.dongle_type =3D=3D DISPLAY_DONGLE_NONE) {
> +			u32 target_bw_kbps =3D link_bandwidth_kbps;
> +			u32 frl_dsc_kbps =3D
> +				amdgpu_dm_edid_frl_dsc_bw_kbps(dc, sink,
> +							       &stream->timing);
> +
> +			/*
> +			 * Converters that clear DOWNSTREAMPORT_PRESENT appear
> +			 * as SST DP sinks while forwarding the HDMI sink's
> +			 * HF-VSDB; bound DSC to that FRL ceiling.
> +			 */

[Severity: Medium]
Can gating this clamp only on DISPLAY_DONGLE_NONE and
edid_caps.frl_dsc_support misclassify native DP links and non-passthrough
converters?

get_active_converter_info() sets DISPLAY_DONGLE_NONE for both native DP
sinks and DP-to-DP branch devices (such as KVMs or repeaters), while
dm_helpers_parse_edid_caps() populates frl_dsc_support from CTA-861 EDID
blocks regardless of connector type.

Dual-input DP monitors or DP KVMs sharing an HDMI EDID, as well as
local-decode DP-to-HDMI converters that clear DOWNSTREAMPORT_PRESENT, would
then be throttled to frl_dsc_max_frl_rate or fail DSC modes.

Unlike update_dsc_caps() on the PCON path, this branch also does not check
DSC_PASSTHROUGH_SUPPORT or honor dsc_force_disable_passthrough.

> +			if (frl_dsc_kbps)
> +				target_bw_kbps =3D min(target_bw_kbps,
> +						     frl_dsc_kbps);

[Severity: Medium]
Will clamping target_bw_kbps directly to frl_dsc_max_frl_rate force
unnecessary DSC when uncompressed output fits within max_frl_rate?

decide_dsc_target_bpp_x16() uses target_bandwidth_kbps both to check whether
uncompressed video fits (target_bandwidth_kbps_u >=3D range.stream_kbps) and
to cap the compressed bpp.

On HDMI 2.1 sinks where uncompressed max_frl_rate exceeds
frl_dsc_max_frl_rate (such as 40/48 Gbps uncompressed with an 18/24 Gbps DSC
cap), modes that fit uncompressed on both DP and HDMI FRL fall below
target_bw_kbps and force lossy DSC on.

Ignoring sink->edid_caps.max_frl_rate also fails to gate or cap
frl_dsc_max_frl_rate when max_frl_rate is zero or lower, unlike the sibling
DISPLAY_DONGLE_DP_HDMI_CONVERTER branch in apply_dsc_policy_for_stream().

>  			if (dc_dsc_compute_config(aconnector->dc_link->ctx->dc->res_pool->dsc=
s[0],
>  						dsc_caps,
>  						&dsc_options,
> -						link_bandwidth_kbps,
> +						target_bw_kbps,
>  						&stream->timing,
>  						dc_link_get_highest_encoding_format(aconnector->dc_link),
>  						&stream->timing.dsc_cfg)) {

[Severity: Medium]
What happens when clamping target_bw_kbps to frl_dsc_kbps drops below
range.min_kbps and causes dc_dsc_compute_config() to fail?

Because dsc_caps->is_frl is false on DISPLAY_DONGLE_NONE,
decide_dsc_target_bpp_x16() returns false, leaving stream->timing.flags.DSC
at 0 without signaling a bandwidth error.

amdgpu_dm_create_validate_stream_for_sink() then runs dc_validate_stream()
-> dp_validate_mode_timing(), which checks uncompressed bandwidth against DP
capacity alone (dp_active_dongle_validate_timing() skips FRL checks for
DISPLAY_DONGLE_NONE).

When the uncompressed RGB mode fits the upstream DP link (for example DP
HBR3 or UHBR driving an FRL1-FRL3 sink), dc_validate_stream() returns DC_OK
before the lower-bpc or YCbCr420 fallback runs, committing an uncompressed
stream that overflows the downstream HDMI FRL link.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-amdgpu-usb=
4-dsc-cover-5b92e310@empyreal.works?part=3D2
