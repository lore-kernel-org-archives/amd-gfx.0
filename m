Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E8CF606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=empyreal.works header.i=@empyreal.works header.a=rsa-sha256 header.s=protonmail2 header.b=PvgbA+yL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C05D10FC2D;
	Tue, 15 Dec 2026 08:05:31 +0000 (UTC)
Received: from mail-244105.protonmail.ch (mail-244105.protonmail.ch
 [109.224.244.105])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D4E810EC70
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 20:04:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=empyreal.works;
 s=protonmail2; t=1797278634; x=1797537834;
 bh=q3PESaTdi+fe4tr8t4DYRfudcW5sWH66l+UuMr9J1BA=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=PvgbA+yL3eSg+TfpdtYiBQOGba7AykcrhJShSA7BR/0u+1VE0p9Ssv7xNYg68H6iT
 WtVhgBU1mFPk11A79rfFw9yKj8ST5nRXMvk51xPRQFDqRtiJGDgJ0CQXo0aeuhQPlU
 kFYRAzWDdCL4hImUIPKJtaqAIvUi8NQtd5BszjhtPEGRVNXpDte/tKAcLq+FhAcwIy
 UMgRWAbd3dDmTb8eiqckU3T1CbNmJHguV6+yewN323MzBMgjisEDAxqBIktLRefOqW
 OmEEKwd/3RqRCrbL+6dAcbk0mv9l1RosbRkZDLg9cCrKZd4CcI5I701yO72hIx9+KS
 qmJyMhDH8LkTw==
Date: Mon, 14 Dec 2026 20:03:47 +0000
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
From: Andrei Rusu de Castro <arc@empyreal.works>
Cc: Fangzhi Zuo <jerry.zuo@amd.com>, Ivan Lipski <ivan.lipski@amd.com>,
 Mario Limonciello <mario.limonciello@amd.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] drm/amd/display: bound SST DP DSC by EDID HDMI FRL ceiling
Message-ID: <20261214-amdgpu-usb4-dsc-2-5b92e310@empyreal.works>
In-Reply-To: <20261214-amdgpu-usb4-dsc-cover-5b92e310@empyreal.works>
References: <20261214-amdgpu-usb4-dsc-cover-5b92e310@empyreal.works>
Feedback-ID: 182420409:user:proton
X-Pm-Message-ID: 97a9ca2473be1b2b44c7976a76653d4c3f5dc7ee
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
while they forward the downstream HDMI display's EDID verbatim and pass
compressed DSC slices through to HDMI FRL.

When the DP link bandwidth (e.g. 25.92 Gbps HBR3) exceeds the HDMI
sink's advertised DSC_Max_FRL_Rate (e.g. FRL3 at 24 Gbps raw /
21.33 Gbps 16b/18b payload), sizing DSC against the full DP link picks
a target bpp (such as 14 bpp at 4K165) that overflows the downstream
HDMI FRL link and produces no picture. Native DisplayPort panels do not
carry an HDMI Forum VSDB, so edid_caps.frl_dsc_support is only set when
the sink EDID is HDMI.

When dongle_type is DISPLAY_DONGLE_NONE and the sink EDID advertises
frl_dsc_max_frl_rate, clamp the DSC target bandwidth to the 16b/18b FRL
payload over the active horizontal line fraction so passthrough DSC fits
the downstream HDMI link without per-dongle quirks.

Signed-off-by: Andrei Rusu de Castro <arc@empyreal.works>
---
 .../display/amdgpu_dm/amdgpu_dm_connector.c   | 33 ++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/=
drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index c0c225c9ad43..1cecba11617a 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -1358,6 +1358,23 @@ bool amdgpu_dm_dpia_port_shared_active(struct drm_de=
vice *dev,
 =09return false;
 }
=20
+static u32 amdgpu_dm_edid_frl_dsc_bw_kbps(const struct dc *dc,
+=09=09=09=09=09  const struct dc_sink *sink,
+=09=09=09=09=09  const struct dc_crtc_timing *timing)
+{
+=09u8 rate =3D sink->edid_caps.frl_dsc_max_frl_rate;
+=09u64 payload_kbps;
+=09u32 raw_kbps;
+
+=09if (!sink->edid_caps.frl_dsc_support || !rate || !timing->h_total)
+=09=09return 0;
+
+=09raw_kbps =3D dc_link_bw_kbps_from_raw_frl_link_rate_data(dc, rate);
+=09payload_kbps =3D div_u64((u64)raw_kbps * 8, 9);
+
+=09return div_u64(payload_kbps * timing->h_addressable, timing->h_total);
+}
+
 static void apply_dsc_policy_for_stream(struct amdgpu_dm_connector *aconne=
ctor,
 =09=09=09=09=09struct dc_sink *sink,
 =09=09=09=09=09struct dc_stream_state *stream,
@@ -1412,10 +1429,24 @@ static void apply_dsc_policy_for_stream(struct amdg=
pu_dm_connector *aconnector,
=20
 =09} else if (sink->sink_signal =3D=3D SIGNAL_TYPE_DISPLAY_PORT) {
 =09=09if (sink->link->dpcd_caps.dongle_type =3D=3D DISPLAY_DONGLE_NONE) {
+=09=09=09u32 target_bw_kbps =3D link_bandwidth_kbps;
+=09=09=09u32 frl_dsc_kbps =3D
+=09=09=09=09amdgpu_dm_edid_frl_dsc_bw_kbps(dc, sink,
+=09=09=09=09=09=09=09       &stream->timing);
+
+=09=09=09/*
+=09=09=09 * Converters that clear DOWNSTREAMPORT_PRESENT appear
+=09=09=09 * as SST DP sinks while forwarding the HDMI sink's
+=09=09=09 * HF-VSDB; bound DSC to that FRL ceiling.
+=09=09=09 */
+=09=09=09if (frl_dsc_kbps)
+=09=09=09=09target_bw_kbps =3D min(target_bw_kbps,
+=09=09=09=09=09=09     frl_dsc_kbps);
+
 =09=09=09if (dc_dsc_compute_config(aconnector->dc_link->ctx->dc->res_pool-=
>dscs[0],
 =09=09=09=09=09=09dsc_caps,
 =09=09=09=09=09=09&dsc_options,
-=09=09=09=09=09=09link_bandwidth_kbps,
+=09=09=09=09=09=09target_bw_kbps,
 =09=09=09=09=09=09&stream->timing,
 =09=09=09=09=09=09dc_link_get_highest_encoding_format(aconnector->dc_link)=
,
 =09=09=09=09=09=09&stream->timing.dsc_cfg)) {
--=20
2.56.0

