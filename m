Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3861B606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=empyreal.works header.i=@empyreal.works header.a=rsa-sha256 header.s=protonmail2 header.b=dt/Y76dy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5539B10FC11;
	Tue, 15 Dec 2026 08:05:20 +0000 (UTC)
Received: from mail-10625.protonmail.ch (mail-10625.protonmail.ch
 [79.135.106.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3726B10ECBB
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 23:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=empyreal.works;
 s=protonmail2; t=1797290500; x=1797549700;
 bh=ynK8hBolgPv/Rw3RK7Tk32QW/niYz4rVrBNUXj5K/ys=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=dt/Y76dyd2Vxc98YE/7P108Jy8/EXuUAkn1igreluww3CFlmC9akmGIOwNt31OftT
 Esw5uq5FTeaTFLxHXydV+Onml/JvVI+ajOnYhntEB89R3dCfMdd8RJwTGME8ZrjQmy
 n1iamD311jEKQzosVuON5F9ZRLPYHRnPNRzjraIqFyacCIsoFWwMF/PNiJBZ3EeuQw
 zijM72RGZb+t4QYPmlBZ+AzXQ27oovp45OIHkU0WN2LrtPbG6PD/6wxjjKOanTVPb5
 1vus6YwEwW+DQA/1ZEJG52WtVh7REkAMQe6oQmUS8fy9Y3oUyiQIiIth7sSyNLn/s5
 ubvW88GotaCyg==
Date: Mon, 14 Dec 2026 23:21:35 +0000
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
From: Andrei Rusu de Castro <arc@empyreal.works>
Cc: Fangzhi Zuo <jerry.zuo@amd.com>, Ivan Lipski <ivan.lipski@amd.com>,
 Mario Limonciello <mario.limonciello@amd.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] drm/amd/display: only cap USB4 DSC at 8 bpp when
 tunnels share a port
Message-ID: <20261215-amdgpu-usb4-dsc-v2-1-7a41d9e2@empyreal.works>
In-Reply-To: <20261215-amdgpu-usb4-dsc-v2-cover-7a41d9e2@empyreal.works>
References: <20261215-amdgpu-usb4-dsc-v2-cover-7a41d9e2@empyreal.works>
Feedback-ID: 182420409:user:proton
X-Pm-Message-ID: d2e752418472c14e912c3fea19328ca57b43f924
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

When only one DPIA link has an enabled stream on a given USB4 host
router and root port, no other DP tunnel contends for that 40 Gbps link
(and multiple MST streams behind that single DPIA link are already
budgeted within one DP link's PBN by drm_dp_mst_atomic_check()).
Unconditionally capping at 8 bpp degrades single-monitor USB4 setups and
multi-monitor setups plugged into separate USB4 host routers or ports
from 14 bpp to 8 bpp.

Keep the full DSC range when no other enabled DPIA link shares the same
USB4 host router (dc_get_host_router_index()) and root port
(usb4_topology_id[0] when DP tunneling is active), failing closed to the
8 bpp cap when tunneling topology data is absent and clearing stale
usb4_dp_tun_info on read failure or disconnect. Lock all CRTCs whenever
a commit performs a modeset or enters MST DSC pre-validation on a DPIA
link so peer CRTC states are inspected safely, and rebuild any surviving
DPIA DSC stream whose shared-cap state flips in either direction.

Fixes: 0d7ee3341609 ("drm/amd/display: Cap DSC bpp for USB4 DP tunnels")
Signed-off-by: Andrei Rusu de Castro <arc@empyreal.works>
---
v2:
- Move DPIA helpers outside CONFIG_DRM_AMD_DC_FP.
- Use dc_get_host_router_index(), clear stale usb4_dp_tun_info, read
  under dc_lock, and fail closed when tunneling topology is absent.
- Skip locking when usb4_dpia_count =3D=3D 0, lock CRTCs for DPIA MST
  pre-validation too, check enable rather than active, skip non-DSC
  streams, and run drm_atomic_add_affected_connectors() +
  drm_atomic_helper_check_modeset() on surviving CRTCs.

 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 108 ++++++++++++
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |  11 ++
 .../display/amdgpu_dm/amdgpu_dm_connector.c   | 161 +++++++++++++++++-
 .../amd/display/amdgpu_dm/amdgpu_dm_crtc.c    |   1 +
 .../display/amdgpu_dm/amdgpu_dm_mst_types.c   |  41 ++++-
 .../drm/amd/display/dc/link/link_detection.c  |   2 +
 .../display/dc/link/protocols/link_dp_dpia.c  |   7 +
 7 files changed, 318 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gp=
u/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index 604d458dd2da..61282ae03c98 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -5964,6 +5964,9 @@ STATIC_IFN_KUNIT int dm_update_crtc_state(struct amdg=
pu_display_manager *dm,
 =09=09if (!dm_old_crtc_state->stream)
 =09=09=09goto skip_modeset;
=20
+=09=09if (!new_crtc_state->enable)
+=09=09=09dm_new_crtc_state->dpia_dsc_capped =3D false;
+
 =09=09/* Unset freesync video if it was active before */
 =09=09if (dm_old_crtc_state->freesync_config.state =3D=3D VRR_STATE_ACTIVE=
_FIXED) {
 =09=09=09dm_new_crtc_state->freesync_config.state =3D VRR_STATE_INACTIVE;
@@ -6544,6 +6547,104 @@ STATIC_IFN_KUNIT int add_affected_mst_dsc_crtcs(str=
uct drm_atomic_commit *state,
 }
 EXPORT_IF_KUNIT(add_affected_mst_dsc_crtcs);
=20
+/*
+ * Without USB4 bandwidth allocation, a USB4 DPIA link keeps its full DSC =
range
+ * unless another enabled DPIA link shares the same USB4 host router and r=
oot
+ * port. Lock all CRTCs whenever a commit performs a modeset or enters MST=
 DSC
+ * pre-validation on a DPIA link so peer CRTC states can be inspected safe=
ly,
+ * and mark any surviving DPIA DSC stream whose shared-cap state flips so =
its
+ * stream and MST topology state are rebuilt through the normal modeset pa=
th.
+ */
+static int dm_update_dpia_dsc_streams(struct drm_device *dev,
+=09=09=09=09      struct dc *dc,
+=09=09=09=09      struct drm_atomic_commit *state)
+{
+=09struct drm_crtc_state *old_crtc_state, *new_crtc_state;
+=09struct drm_crtc *crtc;
+=09bool modeset =3D false;
+=09bool dpia_mst =3D false;
+=09bool added =3D false;
+=09int i, ret;
+
+=09if (!dc_resource_is_dsc_encoding_supported(dc) ||
+=09    !dc->res_pool || !dc->res_pool->usb4_dpia_count)
+=09=09return 0;
+
+=09for_each_oldnew_crtc_in_state(state, crtc, old_crtc_state, new_crtc_sta=
te, i) {
+=09=09struct dm_crtc_state *dm_old =3D to_dm_crtc_state(old_crtc_state);
+
+=09=09if (drm_atomic_crtc_needs_modeset(new_crtc_state) ||
+=09=09    dm_old->dsc_force_changed) {
+=09=09=09modeset =3D true;
+=09=09=09break;
+=09=09}
+
+=09=09if ((new_crtc_state->color_mgmt_changed ||
+=09=09     old_crtc_state->vrr_enabled !=3D new_crtc_state->vrr_enabled) &=
&
+=09=09    dm_old->stream && dm_old->stream->link &&
+=09=09    dm_old->stream->link->ep_type =3D=3D DISPLAY_ENDPOINT_USB4_DPIA =
&&
+=09=09    dm_old->stream->link->type =3D=3D dc_connection_mst_branch)
+=09=09=09dpia_mst =3D true;
+=09}
+
+=09if (!modeset && !dpia_mst)
+=09=09return 0;
+
+=09drm_for_each_crtc(crtc, dev) {
+=09=09ret =3D drm_modeset_lock(&crtc->mutex, state->acquire_ctx);
+=09=09if (ret)
+=09=09=09return ret;
+=09}
+
+=09if (!modeset)
+=09=09return 0;
+
+=09drm_for_each_crtc(crtc, dev) {
+=09=09const struct drm_crtc_state *cur_state;
+=09=09const struct dm_crtc_state *dm_cur;
+=09=09const struct dc_link *link;
+=09=09bool shared;
+
+=09=09new_crtc_state =3D drm_atomic_get_new_crtc_state(state, crtc);
+=09=09old_crtc_state =3D drm_atomic_get_old_crtc_state(state, crtc);
+=09=09if (new_crtc_state &&
+=09=09    (drm_atomic_crtc_needs_modeset(new_crtc_state) ||
+=09=09     (old_crtc_state && to_dm_crtc_state(old_crtc_state)->dsc_force_=
changed)))
+=09=09=09continue;
+
+=09=09cur_state =3D new_crtc_state ? new_crtc_state : crtc->state;
+=09=09dm_cur =3D to_dm_crtc_state(cur_state);
+=09=09if (!dm_cur->stream ||
+=09=09    (!dm_cur->stream->timing.flags.DSC && !dm_cur->dpia_dsc_capped))
+=09=09=09continue;
+
+=09=09link =3D amdgpu_dm_crtc_dpia_link(state, crtc, cur_state);
+=09=09if (!link || READ_ONCE(link->dpia_bw_alloc_config.bw_alloc_enabled))
+=09=09=09continue;
+
+=09=09shared =3D amdgpu_dm_dpia_port_shared_active(dev, state, link);
+=09=09if (dm_cur->dpia_dsc_capped =3D=3D shared)
+=09=09=09continue;
+
+=09=09new_crtc_state =3D drm_atomic_get_crtc_state(state, crtc);
+=09=09if (IS_ERR(new_crtc_state))
+=09=09=09return PTR_ERR(new_crtc_state);
+
+=09=09new_crtc_state->mode_changed =3D true;
+
+=09=09ret =3D drm_atomic_add_affected_connectors(state, crtc);
+=09=09if (ret)
+=09=09=09return ret;
+
+=09=09added =3D true;
+=09}
+
+=09if (added)
+=09=09return drm_atomic_helper_check_modeset(dev, state);
+
+=09return 0;
+}
+
 STATIC_IFN_KUNIT bool amdgpu_dm_crtc_mem_type_changed(struct drm_device *d=
ev,
 =09=09=09=09=09=09      struct drm_atomic_commit *state,
 =09=09=09=09=09=09      struct drm_crtc_state *crtc_state)
@@ -6655,6 +6756,13 @@ STATIC_IFN_KUNIT int amdgpu_dm_atomic_check(struct d=
rm_device *dev,
 =09=09}
 =09}
=20
+=09ret =3D dm_update_dpia_dsc_streams(dev, dc, state);
+=09if (ret) {
+=09=09drm_dbg_atomic(dev, "dm_update_dpia_dsc_streams() failed: %pe\n",
+=09=09=09       ERR_PTR(ret));
+=09=09goto fail;
+=09}
+
 =09if (dc_resource_is_dsc_encoding_supported(dc)) {
 =09=09for_each_oldnew_crtc_in_state(state, crtc, old_crtc_state, new_crtc_=
state, i) {
 =09=09=09dm_new_crtc_state =3D to_dm_crtc_state(new_crtc_state);
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h b/drivers/gp=
u/drm/amd/display/amdgpu_dm/amdgpu_dm.h
index c34185641695..ac2c27b7b2ce 100644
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
+amdgpu_dm_crtc_dpia_link(struct drm_atomic_commit *state,
+=09=09=09 struct drm_crtc *crtc,
+=09=09=09 const struct drm_crtc_state *crtc_state);
+bool amdgpu_dm_dpia_port_shared_active(struct drm_device *dev,
+=09=09=09=09       struct drm_atomic_commit *state,
+=09=09=09=09       const struct dc_link *link);
+
 #endif /* __AMDGPU_DM_H__ */
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/=
drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index 9cbc0d8ce21d..a0fc19ebbab4 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -1170,6 +1170,122 @@ bool amdgpu_dm_is_freesync_video_mode(const struct =
drm_display_mode *mode,
 }
 EXPORT_IF_KUNIT(amdgpu_dm_is_freesync_video_mode);
=20
+/*
+ * Two USB4 DPIA links contend for tunnel bandwidth only when they sit on =
the
+ * same USB4 host router and root downstream port. Separate host routers n=
ever
+ * share a 40 Gbps root link; on a multi-port host router, separate root p=
orts
+ * report distinct non-zero usb4_topology_id[0] values when DP tunneling i=
s
+ * active. Fail closed to true when tunneling topology data is absent.
+ */
+bool amdgpu_dm_dpia_links_share_usb4_port(const struct dc_link *a,
+=09=09=09=09=09  const struct dc_link *b)
+{
+=09struct dpcd_usb4_dp_tunneling_info ta, tb;
+=09unsigned int hr_a, hr_b;
+
+=09if (!a || !b || a =3D=3D b ||
+=09    a->ep_type !=3D DISPLAY_ENDPOINT_USB4_DPIA ||
+=09    b->ep_type !=3D DISPLAY_ENDPOINT_USB4_DPIA)
+=09=09return false;
+
+=09if (a->ctx && b->ctx && a->ctx->dc && a->ctx->dc =3D=3D b->ctx->dc &&
+=09    a->ctx->dc->caps.num_of_dpias_per_host_router &&
+=09    dc_get_host_router_index(a, &hr_a) &&
+=09    dc_get_host_router_index(b, &hr_b) &&
+=09    hr_a !=3D hr_b)
+=09=09return false;
+
+=09if (a->ctx && a->ctx->driver_context) {
+=09=09struct amdgpu_device *adev =3D a->ctx->driver_context;
+
+=09=09scoped_guard(mutex, &adev->dm.dc_lock) {
+=09=09=09ta =3D a->dpcd_caps.usb4_dp_tun_info;
+=09=09=09tb =3D b->dpcd_caps.usb4_dp_tun_info;
+=09=09}
+=09} else {
+=09=09ta =3D a->dpcd_caps.usb4_dp_tun_info;
+=09=09tb =3D b->dpcd_caps.usb4_dp_tun_info;
+=09}
+
+=09if (ta.dp_tun_cap.bits.dp_tunneling &&
+=09    tb.dp_tun_cap.bits.dp_tunneling &&
+=09    ta.usb4_topology_id[0] && tb.usb4_topology_id[0] &&
+=09    ta.usb4_topology_id[0] !=3D tb.usb4_topology_id[0])
+=09=09return false;
+
+=09return true;
+}
+
+const struct dc_link *
+amdgpu_dm_crtc_dpia_link(struct drm_atomic_commit *state,
+=09=09=09 struct drm_crtc *crtc,
+=09=09=09 const struct drm_crtc_state *crtc_state)
+{
+=09const struct dc_stream_state *stream;
+=09const struct dc_link *link;
+
+=09if (!crtc_state || !crtc_state->enable || !crtc_state->connector_mask)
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
+=09=09=09if (conn_state->crtc !=3D crtc)
+=09=09=09=09continue;
+
+=09=09=09if (conn->connector_type =3D=3D DRM_MODE_CONNECTOR_WRITEBACK)
+=09=09=09=09return NULL;
+
+=09=09=09aconn =3D to_amdgpu_dm_connector(conn);
+=09=09=09link =3D aconn->mst_root ?
+=09=09=09=09aconn->mst_root->dc_link : aconn->dc_link;
+=09=09=09return (link && link->ep_type =3D=3D DISPLAY_ENDPOINT_USB4_DPIA) =
?
+=09=09=09=09link : NULL;
+=09=09}
+=09}
+
+=09stream =3D to_dm_crtc_state(crtc_state)->stream;
+=09if (!stream && crtc->state)
+=09=09stream =3D to_dm_crtc_state(crtc->state)->stream;
+
+=09link =3D stream ? stream->link : NULL;
+=09return (link && link->ep_type =3D=3D DISPLAY_ENDPOINT_USB4_DPIA) ? link=
 : NULL;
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
+=09=09if (!crtc_state) {
+=09=09=09if (drm_WARN_ON_ONCE(dev, !drm_modeset_is_locked(&crtc->mutex)))
+=09=09=09=09return true;
+=09=09=09crtc_state =3D crtc->state;
+=09=09}
+
+=09=09other =3D amdgpu_dm_crtc_dpia_link(state, crtc, crtc_state);
+=09=09if (amdgpu_dm_dpia_links_share_usb4_port(link, other))
+=09=09=09return true;
+=09}
+
+=09return false;
+}
+
 #if defined(CONFIG_DRM_AMD_DC_FP)
 static void update_dsc_caps(struct amdgpu_dm_connector *aconnector,
 =09=09=09    struct dc_sink *sink, struct dc_stream_state *stream,
@@ -1271,8 +1387,10 @@ static void apply_dsc_policy_for_edp(struct amdgpu_d=
m_connector *aconnector,
 }
=20
 static void apply_dsc_policy_for_stream(struct amdgpu_dm_connector *aconne=
ctor,
-=09=09=09=09=09struct dc_sink *sink, struct dc_stream_state *stream,
-=09=09=09=09=09struct dsc_dec_dpcd_caps *dsc_caps)
+=09=09=09=09=09struct dc_sink *sink,
+=09=09=09=09=09struct dc_stream_state *stream,
+=09=09=09=09=09struct dsc_dec_dpcd_caps *dsc_caps,
+=09=09=09=09=09const struct dm_connector_state *dm_state)
 {
 =09struct drm_connector *drm_connector =3D &aconnector->base;
 =09u32 link_bandwidth_kbps;
@@ -1286,6 +1404,7 @@ static void apply_dsc_policy_for_stream(struct amdgpu=
_dm_connector *aconnector,
 =09u32 max_dsc_target_bpp_limit_override =3D
 =09=09drm_connector->display_info.max_dsc_bpp;
 =09struct dc_dsc_config_options dsc_options =3D {0};
+=09bool dpia_shared_cap =3D false;
=20
 =09if (!aconnector->dc_link)
 =09=09return;
@@ -1297,8 +1416,21 @@ static void apply_dsc_policy_for_stream(struct amdgp=
u_dm_connector *aconnector,
 =09=09=09=09=09=09=09dc_link_get_link_cap(aconnector->dc_link));
=20
 =09if (aconnector->dc_link->ep_type =3D=3D DISPLAY_ENDPOINT_USB4_DPIA) {
-=09=09dsc_options.max_target_bpp_limit_override_x16 =3D 8 * 16;
-=09=09if (aconnector->dc_link->dpia_bw_alloc_config.bw_alloc_enabled)
+=09=09bool bw_alloc =3D
+=09=09=09READ_ONCE(aconnector->dc_link->dpia_bw_alloc_config.bw_alloc_enab=
led);
+=09=09struct drm_atomic_commit *state =3D
+=09=09=09dm_state ? dm_state->base.state : NULL;
+
+=09=09dpia_shared_cap =3D !bw_alloc &&
+=09=09=09amdgpu_dm_dpia_port_shared_active(drm_connector->dev,
+=09=09=09=09=09=09=09  state,
+=09=09=09=09=09=09=09  aconnector->dc_link);
+=09=09if (bw_alloc || dpia_shared_cap) {
+=09=09=09if (!dsc_options.max_target_bpp_limit_override_x16 ||
+=09=09=09    dsc_options.max_target_bpp_limit_override_x16 > 8 * 16)
+=09=09=09=09dsc_options.max_target_bpp_limit_override_x16 =3D 8 * 16;
+=09=09}
+=09=09if (bw_alloc)
 =09=09=09dsc_options.force_dsc_when_not_needed =3D true;
 =09}
=20
@@ -1399,6 +1531,16 @@ static void apply_dsc_policy_for_stream(struct amdgp=
u_dm_connector *aconnector,
=20
 =09if (stream->timing.flags.DSC && aconnector->dsc_settings.dsc_bits_per_p=
ixel)
 =09=09stream->timing.dsc_cfg.bits_per_pixel =3D aconnector->dsc_settings.d=
sc_bits_per_pixel;
+
+=09if (dm_state && dm_state->base.state && dm_state->base.crtc) {
+=09=09struct drm_crtc_state *crtc_state =3D
+=09=09=09drm_atomic_get_new_crtc_state(dm_state->base.state,
+=09=09=09=09=09=09      dm_state->base.crtc);
+
+=09=09if (crtc_state)
+=09=09=09to_dm_crtc_state(crtc_state)->dpia_dsc_capped =3D
+=09=09=09=09stream->timing.flags.DSC && dpia_shared_cap;
+=09}
 }
 #endif
=20
@@ -1667,10 +1809,19 @@ create_stream_for_sink(struct drm_connector *connec=
tor,
 =09}
=20
 #if defined(CONFIG_DRM_AMD_DC_FP)
+=09if (dm_state && dm_state->base.state && dm_state->base.crtc) {
+=09=09struct drm_crtc_state *crtc_state =3D
+=09=09=09drm_atomic_get_new_crtc_state(dm_state->base.state,
+=09=09=09=09=09=09      dm_state->base.crtc);
+
+=09=09if (crtc_state)
+=09=09=09to_dm_crtc_state(crtc_state)->dpia_dsc_capped =3D false;
+=09}
 =09/* SST DSC determination policy */
 =09update_dsc_caps(aconnector, sink, stream, &dsc_caps);
 =09if (aconnector->dsc_settings.dsc_force_enable !=3D DSC_CLK_FORCE_DISABL=
E && dsc_caps.is_dsc_supported)
-=09=09apply_dsc_policy_for_stream(aconnector, sink, stream, &dsc_caps);
+=09=09apply_dsc_policy_for_stream(aconnector, sink, stream, &dsc_caps,
+=09=09=09=09=09    dm_state);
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
index f50e40ae0274..b01a128c9c31 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
@@ -1340,12 +1340,21 @@ static int compute_mst_dsc_configs_for_link(struct =
drm_atomic_commit *state,
 =09struct drm_connector_state *new_conn_state;
 =09bool is_frl_endpoint_present;
 =09uint32_t frl_conv_bw_in_kbps, frl_conv_dsc_bw_in_kbps;
+=09bool dpia_bw_alloc =3D false;
+=09bool dpia_shared =3D false;
=20
 =09memset(params, 0, sizeof(params));
=20
 =09if (IS_ERR(mst_state))
 =09=09return PTR_ERR(mst_state);
=20
+=09if (dc_link->ep_type =3D=3D DISPLAY_ENDPOINT_USB4_DPIA) {
+=09=09dpia_bw_alloc =3D READ_ONCE(dc_link->dpia_bw_alloc_config.bw_alloc_e=
nabled);
+=09=09dpia_shared =3D !dpia_bw_alloc &&
+=09=09=09amdgpu_dm_dpia_port_shared_active(state->dev, state,
+=09=09=09=09=09=09=09  dc_link);
+=09}
+
 =09/* Set up params */
 =09DRM_DEBUG_DRIVER("%s: MST_DSC Try to set up params from %d streams\n", =
__func__, dc_state->stream_count);
 =09for (i =3D 0; i < dc_state->stream_count; i++) {
@@ -1386,19 +1395,16 @@ static int compute_mst_dsc_configs_for_link(struct =
drm_atomic_commit *state,
 =09=09params[count].num_slices_v =3D aconnector->dsc_settings.dsc_num_slic=
es_v;
 =09=09params[count].bpp_overwrite =3D aconnector->dsc_settings.dsc_bits_pe=
r_pixel;
 =09=09params[count].compression_possible =3D stream->sink->dsc_caps.dsc_de=
c_caps.is_dsc_supported;
-=09=09if (params[count].compression_possible &&
-=09=09    dc_link->ep_type =3D=3D DISPLAY_ENDPOINT_USB4_DPIA &&
-=09=09    dc_link->dpia_bw_alloc_config.bw_alloc_enabled)
+=09=09if (params[count].compression_possible && dpia_bw_alloc)
 =09=09=09params[count].clock_force_enable =3D DSC_CLK_FORCE_ENABLE;
=20
 =09=09dc_dsc_get_policy_for_timing(params[count].timing, 0, &dsc_policy, d=
c_link_get_highest_encoding_format(stream->link));
 =09=09min_target_bpp_x16 =3D dsc_policy.min_target_bpp * 16;
 =09=09max_target_bpp_x16 =3D dsc_policy.max_target_bpp * 16;
-=09=09if (dc_link->ep_type =3D=3D DISPLAY_ENDPOINT_USB4_DPIA) {
+=09=09if (dpia_bw_alloc || dpia_shared)
 =09=09=09max_target_bpp_x16 =3D min_t(u32, max_target_bpp_x16, 8 * 16);
-=09=09=09if (dc_link->dpia_bw_alloc_config.bw_alloc_enabled)
-=09=09=09=09max_target_bpp_x16 =3D min_target_bpp_x16;
-=09=09}
+=09=09if (dpia_bw_alloc)
+=09=09=09max_target_bpp_x16 =3D min_target_bpp_x16;
 =09=09is_frl_endpoint_present =3D get_conv_frl_bw(aconnector, &frl_conv_bw=
_in_kbps, &frl_conv_dsc_bw_in_kbps);
 =09=09if (stream->sink->dsc_caps.dsc_dec_caps.is_dsc_supported &&
 =09=09=09=09is_frl_endpoint_present &&
@@ -1505,6 +1511,24 @@ static int compute_mst_dsc_configs_for_link(struct d=
rm_atomic_commit *state,
=20
 =09set_dsc_configs_from_fairness_vars(params, vars, count, k);
=20
+=09for (i =3D 0; i < count; i++) {
+=09=09struct drm_crtc_state *crtc_state;
+
+=09=09if (!params[i].aconnector)
+=09=09=09continue;
+
+=09=09new_conn_state =3D drm_atomic_get_new_connector_state(state,
+=09=09=09=09=09=09=09=09    &params[i].aconnector->base);
+=09=09if (!new_conn_state || !new_conn_state->crtc)
+=09=09=09continue;
+
+=09=09crtc_state =3D drm_atomic_get_new_crtc_state(state,
+=09=09=09=09=09=09=09   new_conn_state->crtc);
+=09=09if (crtc_state)
+=09=09=09to_dm_crtc_state(crtc_state)->dpia_dsc_capped =3D
+=09=09=09=09params[i].timing->flags.DSC && dpia_shared;
+=09}
+
 =09return 0;
 }
=20
@@ -1581,7 +1605,8 @@ STATIC_IFN_KUNIT bool is_dsc_need_re_compute(
 =09=09if (IS_ERR(new_crtc_state))
 =09=09=09continue;
=20
-=09=09if (new_crtc_state->enable && new_crtc_state->active) {
+=09=09if (new_crtc_state->enable &&
+=09=09    (new_crtc_state->active || new_crtc_state->mode_changed)) {
 =09=09=09if (new_crtc_state->mode_changed || new_crtc_state->active_change=
d ||
 =09=09=09=09=09new_crtc_state->connectors_changed) {
 =09=09=09=09DRM_DEBUG_DRIVER("%s:%d MST_DSC dsc recompute required."
diff --git a/drivers/gpu/drm/amd/display/dc/link/link_detection.c b/drivers=
/gpu/drm/amd/display/dc/link/link_detection.c
index 0880b2bf5d19..6ac41152fa98 100644
--- a/drivers/gpu/drm/amd/display/dc/link/link_detection.c
+++ b/drivers/gpu/drm/amd/display/dc/link/link_detection.c
@@ -500,6 +500,8 @@ static void link_disconnect_sink(struct dc_link *link)
 =09}
=20
 =09link->dpcd_sink_count =3D 0;
+=09memset(&link->dpcd_caps.usb4_dp_tun_info, 0,
+=09       sizeof(link->dpcd_caps.usb4_dp_tun_info));
 =09//link->dpcd_caps.dpcd_rev.raw =3D 0;
 }
=20
diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_dpia.c b=
/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_dpia.c
index da227889e007..eeccfc577042 100644
--- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_dpia.c
+++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_dpia.c
@@ -53,6 +53,9 @@ enum dc_status dpcd_get_tunneling_device_data(struct dc_l=
ink *link)
 =09uint8_t dpcd_topology_data[DPCD_USB4_TOPOLOGY_ID_LEN] =3D {0};
 =09uint8_t i =3D 0;
=20
+=09memset(&link->dpcd_caps.usb4_dp_tun_info, 0,
+=09       sizeof(link->dpcd_caps.usb4_dp_tun_info));
+
 =09status =3D core_link_read_dpcd(
 =09=09=09link,
 =09=09=09DP_TUNNELING_CAPABILITIES_SUPPORT,
@@ -107,7 +110,11 @@ enum dc_status dpcd_get_tunneling_device_data(struct d=
c_link *link)
 =09for (i =3D 0; i < DPCD_USB4_TOPOLOGY_ID_LEN; i++)
 =09=09link->dpcd_caps.usb4_dp_tun_info.usb4_topology_id[i] =3D dpcd_topolo=
gy_data[i];
=20
+=09return DC_OK;
+
 err:
+=09memset(&link->dpcd_caps.usb4_dp_tun_info, 0,
+=09       sizeof(link->dpcd_caps.usb4_dp_tun_info));
 =09return status;
 }
=20
--=20
2.56.0

