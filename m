Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B70DC606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=empyreal.works header.i=@empyreal.works header.a=rsa-sha256 header.s=protonmail2 header.b=VaCIm/+L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E295710FC33;
	Tue, 15 Dec 2026 08:05:36 +0000 (UTC)
Received: from mail-4321.protonmail.ch (mail-4321.protonmail.ch [185.70.43.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 01D5910E040
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 23:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=empyreal.works;
 s=protonmail2; t=1797290507; x=1797549707;
 bh=KaC5ZuwQxv82z9Kv2NXeeVPXHEfbXrI0nr7rKgOf738=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=VaCIm/+LQNvpxPYYL2iTSJjFxxYychePkPxUr7o4Ga19UGseRHth3h8JTv7iXrZgu
 euoO6rLnP+8AZSYpDEU3yppsZuIzNRJgUYq9pPJ7vTx2i45mHW9N26jbYbzdqIyofp
 K6w58mnjJcF8MdpSbpvXkhw3TiAnuN9azRYmw9PI/D+z2xRFoFCYcUOvMpoYOjuKOP
 xCuWHMcnB4HJ+Lz5lNFBqNMGLGp0PMBK7L4P+Pk/sur+kGn8FLAJx87hPk0AD8iMMV
 YCyCodbhP21RjQyzN5j3dUklFk+Yov8T/q4poQmgfXaVDLd5vft2I+6vxhoIm14LVK
 CbuaW45KuAouw==
Date: Mon, 14 Dec 2026 23:21:41 +0000
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
From: Andrei Rusu de Castro <arc@empyreal.works>
Cc: Fangzhi Zuo <jerry.zuo@amd.com>, Ivan Lipski <ivan.lipski@amd.com>,
 Mario Limonciello <mario.limonciello@amd.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] drm/amd/display: bound SST DP DSC by EDID HDMI FRL
 ceiling
Message-ID: <20261215-amdgpu-usb4-dsc-v2-2-7a41d9e2@empyreal.works>
In-Reply-To: <20261215-amdgpu-usb4-dsc-v2-cover-7a41d9e2@empyreal.works>
References: <20261215-amdgpu-usb4-dsc-v2-cover-7a41d9e2@empyreal.works>
Feedback-ID: 182420409:user:proton
X-Pm-Message-ID: 4f31a4ee13c6b23e0fc79daf11b096674a5a7fa9
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Tue, 15 Dec 2026 08:05:18 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Several USB-C and DisplayPort-to-HDMI 2.1 protocol converters clear
DOWNSTREAMPORT_PRESENT in their DPCD receiver capabilities, causing DC
to classify them as native SST DisplayPort sinks (DISPLAY_DONGLE_NONE)
while they populate DPCD branch/converter identification registers,
forward the downstream HDMI display's EDID verbatim, and pass compressed
DSC slices through to HDMI FRL.

When the DP link bandwidth (e.g. 25.92 Gbps HBR3) exceeds the HDMI
sink's advertised DSC_Max_FRL_Rate (e.g. FRL3 at 24 Gbps raw), sizing
DSC against the full DP link picks a target bpp (such as 14 bpp at
4K165) that overflows the downstream HDMI FRL link and produces no
picture. Conversely, if the DP link exceeds the HDMI sink's uncompressed
Max_FRL_Rate (e.g. UHBR20 into a 40 Gbps HDMI sink), uncompressed modes
must either engage FRL-fitting DSC or fall back to a lower bpc or chroma
format.

Detect disguised DP-to-HDMI FRL converters when dongle_type is
DISPLAY_DONGLE_NONE, DPCD reports branch/converter identity or DSC
passthrough, and the sink EDID carries an HDMI 2.1 HF-VSDB. Leave modes
that fit both DP and uncompressed Max_FRL_Rate uncompressed, bound DSC
target bandwidth to the usable HDMI 2.1 FRL line budget after unreduced
24-bit HBlank tri-bytes (and 12 bpp when DSC_All_bpp is clear), and
reject uncompressed modes that exceed Max_FRL_Rate in
link_validate_mode_timing() so stream validation steps down cleanly.

Signed-off-by: Andrei Rusu de Castro <arc@empyreal.works>
---
v2:
- Require DPCD branch/converter identity or DSC_PASSTHROUGH_SUPPORT.
- Keep uncompressed output when timing fits DP and Max_FRL_Rate.
- Fix FRL line-budget math (no double h_total division; 12 bpp cap when
  !frl_dsc_all_bpp) and reject uncompressed modes exceeding Max_FRL_Rate
  in link_validate_mode_timing().

 .../display/amdgpu_dm/amdgpu_dm_connector.c   | 103 ++++++++++++++++--
 .../drm/amd/display/dc/core/dc_link_exports.c |  26 +++++
 drivers/gpu/drm/amd/display/dc/dc.h           |   3 +
 .../drm/amd/display/dc/link/link_validation.c |  14 +++
 4 files changed, 139 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/=
drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index a0fc19ebbab4..240b1ed77d4d 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -1386,6 +1386,87 @@ static void apply_dsc_policy_for_edp(struct amdgpu_d=
m_connector *aconnector,
 =09}
 }
=20
+static u32 amdgpu_dm_edid_frl_dsc_bw_kbps(const struct dc *dc,
+=09=09=09=09=09  const struct dc_sink *sink,
+=09=09=09=09=09  const struct dc_crtc_timing *timing)
+{
+=09u8 rate =3D sink->edid_caps.frl_dsc_max_frl_rate;
+=09u64 frl_payload_kbps, hblank_kbps, target_kbps;
+=09u32 raw_kbps, hblank_pixels;
+
+=09if (!sink->edid_caps.frl_dsc_support || !rate ||
+=09    !timing->h_addressable || timing->h_total < timing->h_addressable)
+=09=09return 0;
+
+=09raw_kbps =3D dc_link_bw_kbps_from_raw_frl_link_rate_data(dc, rate);
+=09if (!raw_kbps)
+=09=09return 0;
+
+=09/*
+=09 * Usable HDMI 2.1 FRL payload after 16b/18b coding and Section 7.7.4.2
+=09 * superblock, Reed-Solomon FEC, map, and clock-tolerance overhead
+=09 * (~86.5% of raw FRL link rate). Autonomous DP-to-HDMI converters
+=09 * forward HBlank at 1 uncompressed tri-byte (24 bits) per pixel clock;
+=09 * scale the remaining active-line budget back to h_total/h_addressable
+=09 * because dc_dsc divides target_bandwidth_kbps by full pixel clock.
+=09 */
+=09frl_payload_kbps =3D mul_u64_u32_div(raw_kbps, 865, 1000);
+=09hblank_pixels =3D timing->h_total - timing->h_addressable;
+=09hblank_kbps =3D mul_u64_u32_div((u64)(timing->pix_clk_100hz / 10) * 24,
+=09=09=09=09      hblank_pixels, timing->h_total);
+=09if (frl_payload_kbps <=3D hblank_kbps)
+=09=09return 0;
+
+=09target_kbps =3D mul_u64_u32_div(frl_payload_kbps - hblank_kbps,
+=09=09=09=09      timing->h_total, timing->h_addressable);
+=09return min_t(u64, target_kbps, U32_MAX);
+}
+
+static bool amdgpu_dm_bound_dp_frl_dsc(struct amdgpu_dm_connector *aconnec=
tor,
+=09=09=09=09       const struct dc_sink *sink,
+=09=09=09=09       const struct dc_stream_state *stream,
+=09=09=09=09       struct dc_dsc_config_options *dsc_options,
+=09=09=09=09       u32 link_bw_kbps,
+=09=09=09=09       u32 *target_bw_kbps)
+{
+=09const struct dc *dc =3D sink->ctx->dc;
+=09enum dc_link_encoding_format dp_enc;
+=09u32 timing_dp_kbps, timing_frl_kbps, uncomp_frl_kbps, frl_dsc_kbps;
+=09bool force_dsc;
+
+=09*target_bw_kbps =3D link_bw_kbps;
+=09if (!dc_dp_is_disguised_hdmi_frl_converter(aconnector->dc_link, sink))
+=09=09return true;
+
+=09dp_enc =3D dc_link_get_highest_encoding_format(aconnector->dc_link);
+=09timing_dp_kbps =3D dc_bandwidth_in_kbps_from_timing(&stream->timing,
+=09=09=09=09=09=09=09  dp_enc);
+=09timing_frl_kbps =3D dc_bandwidth_in_kbps_from_timing(&stream->timing,
+=09=09=09=09=09=09=09   DC_LINK_ENCODING_HDMI_FRL);
+=09uncomp_frl_kbps =3D dc_link_bw_kbps_from_raw_frl_link_rate_data(dc,
+=09=09=09=09=09=09=09=09      sink->edid_caps.max_frl_rate);
+=09force_dsc =3D aconnector->dsc_settings.dsc_force_enable =3D=3D DSC_CLK_=
FORCE_ENABLE ||
+=09=09    dsc_options->force_dsc_when_not_needed;
+
+=09if (!force_dsc && timing_dp_kbps <=3D link_bw_kbps &&
+=09    (!uncomp_frl_kbps || timing_frl_kbps <=3D uncomp_frl_kbps))
+=09=09return false;
+
+=09frl_dsc_kbps =3D amdgpu_dm_edid_frl_dsc_bw_kbps(dc, sink, &stream->timi=
ng);
+=09if (!frl_dsc_kbps)
+=09=09return false;
+
+=09*target_bw_kbps =3D min(link_bw_kbps, frl_dsc_kbps);
+=09if (!sink->edid_caps.frl_dsc_all_bpp &&
+=09    (stream->timing.pixel_encoding =3D=3D PIXEL_ENCODING_RGB ||
+=09     stream->timing.pixel_encoding =3D=3D PIXEL_ENCODING_YCBCR444) &&
+=09    (!dsc_options->max_target_bpp_limit_override_x16 ||
+=09     dsc_options->max_target_bpp_limit_override_x16 > 12 * 16))
+=09=09dsc_options->max_target_bpp_limit_override_x16 =3D 12 * 16;
+
+=09return true;
+}
+
 static void apply_dsc_policy_for_stream(struct amdgpu_dm_connector *aconne=
ctor,
 =09=09=09=09=09struct dc_sink *sink,
 =09=09=09=09=09struct dc_stream_state *stream,
@@ -1446,13 +1527,21 @@ static void apply_dsc_policy_for_stream(struct amdg=
pu_dm_connector *aconnector,
=20
 =09} else if (sink->sink_signal =3D=3D SIGNAL_TYPE_DISPLAY_PORT) {
 =09=09if (sink->link->dpcd_caps.dongle_type =3D=3D DISPLAY_DONGLE_NONE) {
-=09=09=09if (dc_dsc_compute_config(aconnector->dc_link->ctx->dc->res_pool-=
>dscs[0],
-=09=09=09=09=09=09dsc_caps,
-=09=09=09=09=09=09&dsc_options,
-=09=09=09=09=09=09link_bandwidth_kbps,
-=09=09=09=09=09=09&stream->timing,
-=09=09=09=09=09=09dc_link_get_highest_encoding_format(aconnector->dc_link)=
,
-=09=09=09=09=09=09&stream->timing.dsc_cfg)) {
+=09=09=09enum dc_link_encoding_format dp_enc =3D
+=09=09=09=09dc_link_get_highest_encoding_format(aconnector->dc_link);
+=09=09=09u32 target_bw_kbps;
+
+=09=09=09if (amdgpu_dm_bound_dp_frl_dsc(aconnector, sink, stream,
+=09=09=09=09=09=09       &dsc_options,
+=09=09=09=09=09=09       link_bandwidth_kbps,
+=09=09=09=09=09=09       &target_bw_kbps) &&
+=09=09=09    dc_dsc_compute_config(aconnector->dc_link->ctx->dc->res_pool-=
>dscs[0],
+=09=09=09=09=09=09  dsc_caps,
+=09=09=09=09=09=09  &dsc_options,
+=09=09=09=09=09=09  target_bw_kbps,
+=09=09=09=09=09=09  &stream->timing,
+=09=09=09=09=09=09  dp_enc,
+=09=09=09=09=09=09  &stream->timing.dsc_cfg)) {
 =09=09=09=09stream->timing.flags.DSC =3D 1;
 =09=09=09=09drm_dbg_driver(drm_connector->dev, "%s: SST_DSC [%s] DSC is se=
lected from SST RX\n",
 =09=09=09=09=09=09=09__func__, drm_connector->name);
diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_link_exports.c b/driver=
s/gpu/drm/amd/display/dc/core/dc_link_exports.c
index 5926e8a4f95a..20d96d2d9d63 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_link_exports.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_link_exports.c
@@ -331,6 +331,32 @@ uint32_t dc_link_bw_kbps_from_raw_frl_link_rate_data(c=
onst struct dc *dc, uint8_
 =09return dc->link_srv->bw_kbps_from_raw_frl_link_rate_data(bw);
 }
=20
+bool dc_dp_is_disguised_hdmi_frl_converter(const struct dc_link *link,
+=09=09=09=09=09   const struct dc_sink *sink)
+{
+=09unsigned int i;
+
+=09if (!link || !sink ||
+=09    link->dpcd_caps.dongle_type !=3D DISPLAY_DONGLE_NONE ||
+=09    !sink->edid_caps.edid_hdmi || !sink->edid_caps.max_frl_rate)
+=09=09return false;
+
+=09if (link->dpcd_caps.is_branch_dev ||
+=09    link->dpcd_caps.branch_dev_id ||
+=09    link->dpcd_caps.branch_hw_revision ||
+=09    link->dpcd_caps.branch_fw_revision[0] ||
+=09    link->dpcd_caps.branch_fw_revision[1] ||
+=09    link->dpcd_caps.dsc_caps.dsc_basic_caps.fields.dsc_support.DSC_PASS=
THROUGH_SUPPORT)
+=09=09return true;
+
+=09for (i =3D 0; i < sizeof(link->dpcd_caps.branch_dev_name); i++) {
+=09=09if (link->dpcd_caps.branch_dev_name[i])
+=09=09=09return true;
+=09}
+
+=09return false;
+}
+
 bool dc_link_decide_edp_link_settings(struct dc_link *link,
 =09=09struct dc_link_settings *link_setting, uint32_t req_bw)
 {
diff --git a/drivers/gpu/drm/amd/display/dc/dc.h b/drivers/gpu/drm/amd/disp=
lay/dc/dc.h
index d30cb747d9a3..a95735aec8c2 100644
--- a/drivers/gpu/drm/amd/display/dc/dc.h
+++ b/drivers/gpu/drm/amd/display/dc/dc.h
@@ -2810,6 +2810,9 @@ bool dc_link_update_dsc_config(struct pipe_ctx *pipe_=
ctx);
 /* translate a raw link rate data to bandwidth in kbps */
 uint32_t dc_link_bw_kbps_from_raw_frl_link_rate_data(const struct dc *dc, =
uint8_t bw);
=20
+bool dc_dp_is_disguised_hdmi_frl_converter(const struct dc_link *link,
+=09=09=09=09=09   const struct dc_sink *sink);
+
 /* determine the optimal bandwidth given link and required bw.
  * @link - current detected link
  * @req_bw - requested bandwidth in kbps
diff --git a/drivers/gpu/drm/amd/display/dc/link/link_validation.c b/driver=
s/gpu/drm/amd/display/dc/link/link_validation.c
index d7bd352880b3..6b7b8137406c 100644
--- a/drivers/gpu/drm/amd/display/dc/link/link_validation.c
+++ b/drivers/gpu/drm/amd/display/dc/link/link_validation.c
@@ -639,6 +639,20 @@ enum dc_status link_validate_mode_timing(
 =09=09=09=09link,
 =09=09=09=09timing))
 =09=09=09return DC_NO_DP_LINK_BANDWIDTH;
+=09=09if (stream->signal =3D=3D SIGNAL_TYPE_DISPLAY_PORT &&
+=09=09    !timing->flags.DSC &&
+=09=09    dc_dp_is_disguised_hdmi_frl_converter(link, stream->sink)) {
+=09=09=09u8 max_frl =3D stream->sink->edid_caps.max_frl_rate;
+=09=09=09u32 sink_frl_bw =3D
+=09=09=09=09dc_link_bw_kbps_from_raw_frl_link_rate_data(link->dc,
+=09=09=09=09=09=09=09=09=09    max_frl);
+=09=09=09u32 timing_frl_bw =3D
+=09=09=09=09dc_bandwidth_in_kbps_from_timing(timing,
+=09=09=09=09=09=09=09=09 DC_LINK_ENCODING_HDMI_FRL);
+
+=09=09=09if (sink_frl_bw && timing_frl_bw > sink_frl_bw)
+=09=09=09=09return DC_EXCEED_DONGLE_CAP;
+=09=09}
 =09=09break;
=20
 =09case SIGNAL_TYPE_HDMI_FRL:
--=20
2.56.0

