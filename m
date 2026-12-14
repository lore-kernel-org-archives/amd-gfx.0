Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 426A8606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=empyreal.works header.i=@empyreal.works header.a=rsa-sha256 header.s=protonmail2 header.b=Bez5a/cH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9DB6310FC16;
	Tue, 15 Dec 2026 08:05:25 +0000 (UTC)
Received: from mail-4327.protonmail.ch (mail-4327.protonmail.ch [185.70.43.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B58E10E830
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 20:04:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=empyreal.works;
 s=protonmail2; t=1797278623; x=1797537823;
 bh=E6v161wZj9PQP3zzJHZX6c5ZApI1v5Oh+a/yyjHPUkU=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=Bez5a/cHc4AY2V5qVO7ytJC+5pTMDYtIndWvH8scCoSRgdJRBH+ZAbHnmJjcDQaJb
 uegsBtotb0JuqHxNrz+9pHM2H5UQaAMQVwXX3BPrTQcmrvj69lO57iSLTf6IWZAJQ6
 R3njObH78E20dvPXfMEi/WuYq9Mkj3ZiqCHMWXoaORreDVEOhhVnc7d3LMWkpn0bms
 3wjAZLFvVTI/IKCJggHzs2ZKkjyLIdwX/7vwZ6/SAnmcZ3lLA53cMHf+v3Y5LXbp81
 f9tbd/v2qBL8CFphvetFhBbiD5DV7/nYc8utM9HkRoPPpqjxagufskITgYLDqRLJZI
 4RneH1XhieQqQ==
Date: Mon, 14 Dec 2026 20:03:39 +0000
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
From: Andrei Rusu de Castro <arc@empyreal.works>
Cc: Fangzhi Zuo <jerry.zuo@amd.com>, Ivan Lipski <ivan.lipski@amd.com>,
 Mario Limonciello <mario.limonciello@amd.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] drm/amd/display: only cap USB4 DSC at 8 bpp when tunnels
 share a port
Message-ID: <20261214-amdgpu-usb4-dsc-1-5b92e310@empyreal.works>
In-Reply-To: <20261214-amdgpu-usb4-dsc-cover-5b92e310@empyreal.works>
References: <20261214-amdgpu-usb4-dsc-cover-5b92e310@empyreal.works>
Feedback-ID: 182420409:user:proton
X-Pm-Message-ID: 14ba160d41360cfd3f655e6c847f7d01cbe5cd8c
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

Commit 0d7ee3341609 ("drm/amd/display: Cap DSC bpp for USB4 DP tunnels")
forces max_target_bpp to 8 bpp on every USB4 DPIA SST and MST stream
when USB4 DP bandwidth allocation is unavailable, because multiple DP
tunnels sharing one USB4 host router and root port are each sized
against their native DP link bandwidth.

When only one DPIA link has an active stream on a given USB4 host router
and root port, no other DP tunnel contends for that 40 Gbps link (and
multiple MST streams behind that single DPIA link are already budgeted
within one DP link's PBN by drm_dp_mst_atomic_check()). Unconditionally
capping at 8 bpp degrades single-monitor USB4 setups and multi-monitor
setups plugged into separate USB4 ports/controllers from 14 bpp to
8 bpp.

Keep the full DSC range when no other active DPIA link shares the same
USB4 host router (usb4_driver_id) and root port (usb4_topology_id[0]),
and trigger a modeset in either direction when enabling or disabling a
second tunnel on the same USB4 port flips a surviving stream's shared
8 bpp cap.

Fixes: 0d7ee3341609 ("drm/amd/display: Cap DSC bpp for USB4 DP tunnels")
Signed-off-by: Andrei Rusu de Castro <arc@empyreal.works>
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c |  79 +++++++++++++
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |  11 ++
 .../display/amdgpu_dm/amdgpu_dm_connector.c   | 109 +++++++++++++++++-
 .../amd/display/amdgpu_dm/amdgpu_dm_crtc.c    |   1 +
 .../display/amdgpu_dm/amdgpu_dm_mst_types.c   |  21 +++-
 5 files changed, 214 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gp=
u/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index 604d458dd2da..2c8a28156b65 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -5911,6 +5911,13 @@ STATIC_IFN_KUNIT int dm_update_crtc_state(struct amd=
gpu_display_manager *dm,
 =09=09 * TODO: Check VSDB bits to decide whether this should
 =09=09 * be enabled or not.
 =09=09 */
+=09=09dm_new_crtc_state->dpia_dsc_capped =3D
+=09=09=09new_stream->link &&
+=09=09=09new_stream->link->ep_type =3D=3D DISPLAY_ENDPOINT_USB4_DPIA &&
+=09=09=09!new_stream->link->dpia_bw_alloc_config.bw_alloc_enabled &&
+=09=09=09amdgpu_dm_dpia_port_shared_active(adev_to_drm(adev), state,
+=09=09=09=09=09=09=09  new_stream->link);
+
 =09=09new_stream->triggered_crtc_reset.enabled =3D
 =09=09=09dm->force_timing_sync;
=20
@@ -6544,6 +6551,71 @@ STATIC_IFN_KUNIT int add_affected_mst_dsc_crtcs(stru=
ct drm_atomic_commit *state,
 }
 EXPORT_IF_KUNIT(add_affected_mst_dsc_crtcs);
=20
+/*
+ * Without USB4 bandwidth allocation, a USB4 DPIA link keeps its full DSC =
range
+ * unless another active DPIA link shares the same USB4 host router and ro=
ot
+ * port. When a modeset changes which tunnels are active, lock all CRTCs s=
o
+ * active-tunnel checks are serialized and force a modeset on any survivin=
g
+ * DPIA stream whose shared-cap state flips in either direction.
+ */
+static int dm_update_dpia_dsc_streams(struct drm_atomic_commit *state)
+{
+=09struct drm_crtc_state *new_crtc_state;
+=09struct drm_crtc *crtc;
+=09bool modeset =3D false;
+=09int i, ret;
+
+=09for_each_new_crtc_in_state(state, crtc, new_crtc_state, i) {
+=09=09if (drm_atomic_crtc_needs_modeset(new_crtc_state)) {
+=09=09=09modeset =3D true;
+=09=09=09break;
+=09=09}
+=09}
+
+=09if (!modeset)
+=09=09return 0;
+
+=09drm_for_each_crtc(crtc, state->dev) {
+=09=09ret =3D drm_modeset_lock(&crtc->mutex, state->acquire_ctx);
+=09=09if (ret)
+=09=09=09return ret;
+=09}
+
+=09drm_for_each_crtc(crtc, state->dev) {
+=09=09const struct drm_crtc_state *cur_state;
+=09=09const struct dc_link *link;
+=09=09bool shared;
+
+=09=09new_crtc_state =3D drm_atomic_get_new_crtc_state(state, crtc);
+=09=09if (new_crtc_state && drm_atomic_crtc_needs_modeset(new_crtc_state))
+=09=09=09continue;
+
+=09=09cur_state =3D new_crtc_state ? new_crtc_state : crtc->state;
+=09=09link =3D amdgpu_dm_crtc_active_link(state, crtc, cur_state);
+=09=09if (!link || link->ep_type !=3D DISPLAY_ENDPOINT_USB4_DPIA ||
+=09=09    link->dpia_bw_alloc_config.bw_alloc_enabled)
+=09=09=09continue;
+
+=09=09shared =3D amdgpu_dm_dpia_port_shared_active(state->dev, state,
+=09=09=09=09=09=09=09   link);
+=09=09if (to_dm_crtc_state(cur_state)->dpia_dsc_capped =3D=3D shared)
+=09=09=09continue;
+
+=09=09new_crtc_state =3D drm_atomic_get_crtc_state(state, crtc);
+=09=09if (IS_ERR(new_crtc_state))
+=09=09=09return PTR_ERR(new_crtc_state);
+
+=09=09new_crtc_state->mode_changed =3D true;
+=09=09to_dm_crtc_state(new_crtc_state)->mode_changed_independent_from_dsc =
=3D true;
+
+=09=09ret =3D add_affected_mst_dsc_crtcs(state, crtc);
+=09=09if (ret)
+=09=09=09return ret;
+=09}
+
+=09return 0;
+}
+
 STATIC_IFN_KUNIT bool amdgpu_dm_crtc_mem_type_changed(struct drm_device *d=
ev,
 =09=09=09=09=09=09      struct drm_atomic_commit *state,
 =09=09=09=09=09=09      struct drm_crtc_state *crtc_state)
@@ -6670,6 +6742,13 @@ STATIC_IFN_KUNIT int amdgpu_dm_atomic_check(struct d=
rm_device *dev,
 =09=09=09=09}
 =09=09=09}
 =09=09}
+
+=09=09ret =3D dm_update_dpia_dsc_streams(state);
+=09=09if (ret) {
+=09=09=09drm_dbg_atomic(dev, "dm_update_dpia_dsc_streams() failed: %pe\n",
+=09=09=09=09       ERR_PTR(ret));
+=09=09=09goto fail;
+=09=09}
 =09}
 =09for_each_oldnew_crtc_in_state(state, crtc, old_crtc_state, new_crtc_sta=
te, i) {
 =09=09dm_old_crtc_state =3D to_dm_crtc_state(old_crtc_state);
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h b/drivers/gp=
u/drm/amd/display/amdgpu_dm/amdgpu_dm.h
index c34185641695..52450576512d 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
@@ -1130,6 +1130,7 @@ struct dm_crtc_state {
 =09bool freesync_vrr_info_changed;
=20
 =09bool mode_changed_independent_from_dsc;
+=09bool dpia_dsc_capped;
 =09bool dsc_force_changed;
 =09bool vrr_supported;
 =09struct mod_freesync_config freesync_config;
@@ -1444,4 +1445,14 @@ int fill_dc_plane_attributes(struct amdgpu_device *a=
dev, struct dc_plane_state *
 =09=09=09     struct drm_crtc_state *crtc_state);
 #endif
=20
+bool amdgpu_dm_dpia_links_share_usb4_port(const struct dc_link *a,
+=09=09=09=09=09  const struct dc_link *b);
+const struct dc_link *
+amdgpu_dm_crtc_active_link(struct drm_atomic_commit *state,
+=09=09=09   struct drm_crtc *crtc,
+=09=09=09   const struct drm_crtc_state *crtc_state);
+bool amdgpu_dm_dpia_port_shared_active(struct drm_device *dev,
+=09=09=09=09       struct drm_atomic_commit *state,
+=09=09=09=09       const struct dc_link *link);
+
 #endif /* __AMDGPU_DM_H__ */
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/=
drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index 9cbc0d8ce21d..c0c225c9ad43 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -1270,9 +1270,99 @@ static void apply_dsc_policy_for_edp(struct amdgpu_d=
m_connector *aconnector,
 =09}
 }
=20
+/*
+ * Two USB4 DPIA links contend for tunnel bandwidth only when they belong =
to
+ * the same USB4 host router (usb4_driver_id) and, when router topology ID=
s
+ * are populated, the same root downstream port (usb4_topology_id[0]).
+ */
+bool amdgpu_dm_dpia_links_share_usb4_port(const struct dc_link *a,
+=09=09=09=09=09  const struct dc_link *b)
+{
+=09const struct dpcd_usb4_dp_tunneling_info *ta, *tb;
+
+=09if (!a || !b || a =3D=3D b ||
+=09    a->ep_type !=3D DISPLAY_ENDPOINT_USB4_DPIA ||
+=09    b->ep_type !=3D DISPLAY_ENDPOINT_USB4_DPIA)
+=09=09return false;
+
+=09ta =3D &a->dpcd_caps.usb4_dp_tun_info;
+=09tb =3D &b->dpcd_caps.usb4_dp_tun_info;
+=09if (ta->usb4_driver_id !=3D tb->usb4_driver_id)
+=09=09return false;
+
+=09if (ta->usb4_topology_id[0] && tb->usb4_topology_id[0] &&
+=09    ta->usb4_topology_id[0] !=3D tb->usb4_topology_id[0])
+=09=09return false;
+
+=09return true;
+}
+
+const struct dc_link *
+amdgpu_dm_crtc_active_link(struct drm_atomic_commit *state,
+=09=09=09   struct drm_crtc *crtc,
+=09=09=09   const struct drm_crtc_state *crtc_state)
+{
+=09const struct dc_stream_state *stream;
+
+=09if (!crtc_state || !crtc_state->enable || !crtc_state->active)
+=09=09return NULL;
+
+=09if (state) {
+=09=09struct drm_connector *conn;
+=09=09struct drm_connector_state *conn_state;
+=09=09int i;
+
+=09=09for_each_new_connector_in_state(state, conn, conn_state, i) {
+=09=09=09struct amdgpu_dm_connector *aconn;
+
+=09=09=09if (conn_state->crtc !=3D crtc ||
+=09=09=09    conn->connector_type =3D=3D DRM_MODE_CONNECTOR_WRITEBACK)
+=09=09=09=09continue;
+
+=09=09=09aconn =3D to_amdgpu_dm_connector(conn);
+=09=09=09return aconn->mst_root ?
+=09=09=09=09aconn->mst_root->dc_link : aconn->dc_link;
+=09=09}
+=09}
+
+=09stream =3D to_dm_crtc_state(crtc_state)->stream;
+=09if (!stream && crtc->state)
+=09=09stream =3D to_dm_crtc_state(crtc->state)->stream;
+
+=09return stream ? stream->link : NULL;
+}
+
+bool amdgpu_dm_dpia_port_shared_active(struct drm_device *dev,
+=09=09=09=09       struct drm_atomic_commit *state,
+=09=09=09=09       const struct dc_link *link)
+{
+=09struct drm_crtc *crtc;
+
+=09if (!dev || !state || !link ||
+=09    link->ep_type !=3D DISPLAY_ENDPOINT_USB4_DPIA)
+=09=09return false;
+
+=09drm_for_each_crtc(crtc, dev) {
+=09=09const struct drm_crtc_state *crtc_state;
+=09=09const struct dc_link *other;
+
+=09=09crtc_state =3D drm_atomic_get_new_crtc_state(state, crtc);
+=09=09if (!crtc_state)
+=09=09=09crtc_state =3D crtc->state;
+
+=09=09other =3D amdgpu_dm_crtc_active_link(state, crtc, crtc_state);
+=09=09if (amdgpu_dm_dpia_links_share_usb4_port(link, other))
+=09=09=09return true;
+=09}
+
+=09return false;
+}
+
 static void apply_dsc_policy_for_stream(struct amdgpu_dm_connector *aconne=
ctor,
-=09=09=09=09=09struct dc_sink *sink, struct dc_stream_state *stream,
-=09=09=09=09=09struct dsc_dec_dpcd_caps *dsc_caps)
+=09=09=09=09=09struct dc_sink *sink,
+=09=09=09=09=09struct dc_stream_state *stream,
+=09=09=09=09=09struct dsc_dec_dpcd_caps *dsc_caps,
+=09=09=09=09=09struct drm_atomic_commit *state)
 {
 =09struct drm_connector *drm_connector =3D &aconnector->base;
 =09u32 link_bandwidth_kbps;
@@ -1297,8 +1387,16 @@ static void apply_dsc_policy_for_stream(struct amdgp=
u_dm_connector *aconnector,
 =09=09=09=09=09=09=09dc_link_get_link_cap(aconnector->dc_link));
=20
 =09if (aconnector->dc_link->ep_type =3D=3D DISPLAY_ENDPOINT_USB4_DPIA) {
-=09=09dsc_options.max_target_bpp_limit_override_x16 =3D 8 * 16;
-=09=09if (aconnector->dc_link->dpia_bw_alloc_config.bw_alloc_enabled)
+=09=09bool bw_alloc =3D aconnector->dc_link->dpia_bw_alloc_config.bw_alloc=
_enabled;
+
+=09=09if (bw_alloc ||
+=09=09    amdgpu_dm_dpia_port_shared_active(drm_connector->dev, state,
+=09=09=09=09=09=09      aconnector->dc_link)) {
+=09=09=09if (!dsc_options.max_target_bpp_limit_override_x16 ||
+=09=09=09    dsc_options.max_target_bpp_limit_override_x16 > 8 * 16)
+=09=09=09=09dsc_options.max_target_bpp_limit_override_x16 =3D 8 * 16;
+=09=09}
+=09=09if (bw_alloc)
 =09=09=09dsc_options.force_dsc_when_not_needed =3D true;
 =09}
=20
@@ -1670,7 +1768,8 @@ create_stream_for_sink(struct drm_connector *connecto=
r,
 =09/* SST DSC determination policy */
 =09update_dsc_caps(aconnector, sink, stream, &dsc_caps);
 =09if (aconnector->dsc_settings.dsc_force_enable !=3D DSC_CLK_FORCE_DISABL=
E && dsc_caps.is_dsc_supported)
-=09=09apply_dsc_policy_for_stream(aconnector, sink, stream, &dsc_caps);
+=09=09apply_dsc_policy_for_stream(aconnector, sink, stream, &dsc_caps,
+=09=09=09=09=09    dm_state ? dm_state->base.state : NULL);
 #endif
=20
 =09amdgpu_dm_update_stream_scaling_settings(dev, &mode, dm_state, stream);
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crtc.c b/drive=
rs/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crtc.c
index 914b0ecc2033..64a5fcbf1b26 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crtc.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crtc.c
@@ -541,6 +541,7 @@ STATIC_IFN_KUNIT struct drm_crtc_state *amdgpu_dm_crtc_=
duplicate_state(struct dr
 =09state->crc_skip_count =3D cur->crc_skip_count;
 =09state->mpo_requested =3D cur->mpo_requested;
 =09state->cursor_mode =3D cur->cursor_mode;
+=09state->dpia_dsc_capped =3D cur->dpia_dsc_capped;
 =09/* TODO Duplicate dc_stream after objects are stream object is flattene=
d */
=20
 =09return &state->base;
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c b/=
drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
index f50e40ae0274..15149dfd7473 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
@@ -1395,9 +1395,26 @@ static int compute_mst_dsc_configs_for_link(struct d=
rm_atomic_commit *state,
 =09=09min_target_bpp_x16 =3D dsc_policy.min_target_bpp * 16;
 =09=09max_target_bpp_x16 =3D dsc_policy.max_target_bpp * 16;
 =09=09if (dc_link->ep_type =3D=3D DISPLAY_ENDPOINT_USB4_DPIA) {
-=09=09=09max_target_bpp_x16 =3D min_t(u32, max_target_bpp_x16, 8 * 16);
-=09=09=09if (dc_link->dpia_bw_alloc_config.bw_alloc_enabled)
+=09=09=09bool bw_alloc =3D dc_link->dpia_bw_alloc_config.bw_alloc_enabled;
+=09=09=09bool shared =3D !bw_alloc &&
+=09=09=09=09amdgpu_dm_dpia_port_shared_active(state->dev,
+=09=09=09=09=09=09=09=09  state,
+=09=09=09=09=09=09=09=09  dc_link);
+
+=09=09=09if (bw_alloc || shared)
+=09=09=09=09max_target_bpp_x16 =3D min_t(u32, max_target_bpp_x16,
+=09=09=09=09=09=09=09   8 * 16);
+=09=09=09if (bw_alloc)
 =09=09=09=09max_target_bpp_x16 =3D min_target_bpp_x16;
+
+=09=09=09if (new_conn_state->crtc) {
+=09=09=09=09struct drm_crtc_state *crtc_state =3D
+=09=09=09=09=09drm_atomic_get_new_crtc_state(state,
+=09=09=09=09=09=09=09=09      new_conn_state->crtc);
+
+=09=09=09=09if (crtc_state)
+=09=09=09=09=09to_dm_crtc_state(crtc_state)->dpia_dsc_capped =3D shared;
+=09=09=09}
 =09=09}
 =09=09is_frl_endpoint_present =3D get_conv_frl_bw(aconnector, &frl_conv_bw=
_in_kbps, &frl_conv_dsc_bw_in_kbps);
 =09=09if (stream->sink->dsc_caps.dsc_dec_caps.is_dsc_supported &&
--=20
2.56.0

