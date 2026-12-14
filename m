Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AEF3606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 20:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0103KsC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0DFF10FA43;
	Mon, 14 Dec 2026 20:26:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 612B510FA43;
 Mon, 14 Dec 2026 20:26:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7EAC260235;
 Mon, 14 Dec 2026 20:26:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DE991F00936;
 Mon, 14 Dec 2026 20:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797279990;
 bh=KUX79ouugP1fJrPSBXHkF7h8X2EZu5TiaCMkcyA9g10=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=e0103KsCYbaAehiIq0PFdmFnszRk+Me0A9S3GOcX+40CpMyMB7C9rdL2EfUugTjRF
 AwLU1pXbl7WO/vswZXeCNRyx5V9zDOYlMA9ncVLMLZPs7ZUej1oiu0pZf37vibEx29
 4E8cYp0bUQIpv5uQm2URkVs4Re/fnVLN//8HpM846HwjBVJxIIVGgbUIXQ7ORCKAiQ
 JlDlGmWzvc3/+eWLNqGMK8KjF/tpkSf2Zba6RZj8/6pEmoAeiJ5vc3pRIeAQ6KnPFU
 If7PM1c6K8NuAsSfrDkwCzoklMZBfo2mYRCXV/fDWHoCNUaObMig+W/3SDzVL/71zM
 2nUTCnsS0Co1A==
Message-ID: <sashiko-outbox-269432@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/amd/display: only cap USB4 DSC at 8 bpp when
 tunnels share a port
To: "Andrei Rusu de Castro" <arc@empyreal.works>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261214-amdgpu-usb4-dsc-1-5b92e310@empyreal.works>
References: <20261214-amdgpu-usb4-dsc-cover-5b92e310@empyreal.works>
 <20261214-amdgpu-usb4-dsc-1-5b92e310@empyreal.works>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 20:26:29 +0000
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

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] drm/amd/display: forced MST modeset bypasses
  dm_encoder_helper_atomic_check()
- [High] drm/amd/display: add_affected_mst_dsc_crtcs() runs before
  connectors added
- [High] drm/amd/display: unlocked crtc->state UAF in
  amdgpu_dm_crtc_active_link()
- [Medium] drm/amd/display: DPIA helpers fail to link without
  CONFIG_DRM_AMD_DC_FP
- [Medium] drm/amd/display: amdgpu_dm_crtc_active_link() gates shared
  port on active
- [Medium] drm/amd/display: amdgpu_dm_dpia_links_share_usb4_port() can
  fail open
- [Medium] drm/amd/display: dm_update_dpia_dsc_streams() modesets
  non-DSC streams
- [Medium] drm/amd/display: usb4_driver_id is zero in DPIA shared-port
  check
- [Medium] drm/amd/display: data race reading usb4_dp_tun_info and
  bw_alloc_enabled
- [Low] drm/amd/display: dm_update_dpia_dsc_streams() locks all CRTCs
  without DPIA
- [Low] drm/amd/display: stale link fallback in
  amdgpu_dm_crtc_active_link()
--

commit 6b09ace2f24cc927828d980245cf64389839c621
Author: Andrei Rusu de Castro <arc@empyreal.works>

drm/amd/display: only cap USB4 DSC at 8 bpp when tunnels share a port

This commit limits the 8 bpp DSC target cap on USB4 DPIA links without
bandwidth allocation to cases where another active DPIA link shares the
same USB4 host router and root port.  It also adds a check in
amdgpu_dm_atomic_check() to force modesets on surviving DPIA streams when
their shared-port state changes.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index 604d458dd2da3..2c8a28156b65c 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c

[ ... ]

> @@ -6544,6 +6551,71 @@ STATIC_IFN_KUNIT int add_affected_mst_dsc_crtcs(st=
ruct drm_atomic_commit *state,
>  }
>  EXPORT_IF_KUNIT(add_affected_mst_dsc_crtcs);
> =20
> +/*
> + * Without USB4 bandwidth allocation, a USB4 DPIA link keeps its full DS=
C range
> + * unless another active DPIA link shares the same USB4 host router and =
root
> + * port. When a modeset changes which tunnels are active, lock all CRTCs=
 so
> + * active-tunnel checks are serialized and force a modeset on any surviv=
ing
> + * DPIA stream whose shared-cap state flips in either direction.
> + */
> +static int dm_update_dpia_dsc_streams(struct drm_atomic_commit *state)
> +{
> +	struct drm_crtc_state *new_crtc_state;
> +	struct drm_crtc *crtc;
> +	bool modeset =3D false;
> +	int i, ret;
> +
> +	for_each_new_crtc_in_state(state, crtc, new_crtc_state, i) {
> +		if (drm_atomic_crtc_needs_modeset(new_crtc_state)) {
> +			modeset =3D true;
> +			break;
> +		}
> +	}
> +
> +	if (!modeset)
> +		return 0;
> +
> +	drm_for_each_crtc(crtc, state->dev) {
> +		ret =3D drm_modeset_lock(&crtc->mutex, state->acquire_ctx);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Low]
Does dm_update_dpia_dsc_streams() need to lock every CRTC on GPUs that have
no USB4 DPIA links?

On discrete DCN2+ GPUs and non-USB4 APUs (dc->res_pool->usb4_dpia_count =3D=
=3D 0),
this acquires crtc->mutex for every CRTC early in amdgpu_dm_atomic_check(),
serializing concurrent page flips and cursor updates on unaffected CRTCs ev=
en
for commits that never need global locks, such as FreeSync video mode refre=
sh
switches or early-failing test-only checks.  Returning early when
dc->res_pool->usb4_dpia_count is zero would avoid this contention.

> +	drm_for_each_crtc(crtc, state->dev) {
> +		const struct drm_crtc_state *cur_state;
> +		const struct dc_link *link;
> +		bool shared;
> +
> +		new_crtc_state =3D drm_atomic_get_new_crtc_state(state, crtc);
> +		if (new_crtc_state && drm_atomic_crtc_needs_modeset(new_crtc_state))
> +			continue;
> +
> +		cur_state =3D new_crtc_state ? new_crtc_state : crtc->state;
> +		link =3D amdgpu_dm_crtc_active_link(state, crtc, cur_state);
> +		if (!link || link->ep_type !=3D DISPLAY_ENDPOINT_USB4_DPIA ||
> +		    link->dpia_bw_alloc_config.bw_alloc_enabled)
> +			continue;
> +
> +		shared =3D amdgpu_dm_dpia_port_shared_active(state->dev, state,
> +							   link);
> +		if (to_dm_crtc_state(cur_state)->dpia_dsc_capped =3D=3D shared)
> +			continue;
> +
> +		new_crtc_state =3D drm_atomic_get_crtc_state(state, crtc);
> +		if (IS_ERR(new_crtc_state))
> +			return PTR_ERR(new_crtc_state);
> +
> +		new_crtc_state->mode_changed =3D true;
> +		to_dm_crtc_state(new_crtc_state)->mode_changed_independent_from_dsc =
=3D true;

[Severity: Medium]
Can this force a full modeset on surviving DPIA displays that do not use DS=
C?

dm_update_crtc_state() sets dpia_dsc_capped without checking
new_stream->timing.flags.DSC or DSC support, and when bw_alloc_enabled is
false, the shared flag only caps max_target_bpp without setting
force_dsc_when_not_needed.  Flipping shared cannot change an uncompressed
stream (or a DSC stream already at or below 8 bpp), yet setting mode_changed
causes the disable pass of dm_update_crtc_state() to tear down the old stre=
am
and defeat the dc_is_stream_unchanged() fast path, causing unnecessary
blanking and flicker.

[Severity: High]
For a surviving non-DSC MST display, can forcing mode_changed =3D true here
bypass dm_encoder_helper_atomic_check() and leave mst_mgr out of the atomic
state?

drm_atomic_helper_check_modeset() already ran before
dm_update_dpia_dsc_streams(), so dm_encoder_helper_atomic_check() is skipped
for the newly added CRTC.  Because add_affected_mst_dsc_crtcs() sees no
connectors in state yet and compute_mst_dsc_configs_for_state() skips sinks
where is_dsc_supported is false, drm_atomic_get_mst_topology_state() is nev=
er
called for that hub.

As a result, mst_mgr->base.lock is never acquired (do_aquire_global_lock()
does not lock private objects), mst_state is never duplicated, and
drm_dp_mst_atomic_wait_for_dependencies() skips the topology.  During commit
tail, dm_helpers_dp_mst_write_payload_allocation_table() then tears down and
re-adds the payload directly against the live mst_mgr->base.state without M=
ST
locking or commit synchronization.

> +
> +		ret =3D add_affected_mst_dsc_crtcs(state, crtc);
> +		if (ret)
> +			return ret;
> +	}

[Severity: High]
Is add_affected_mst_dsc_crtcs() always a no-op here?

This loop skips CRTCs that already need a modeset, so a surviving CRTC added
via drm_atomic_get_crtc_state() does not have its connectors in state yet;
drm_atomic_add_affected_connectors() only runs later in
amdgpu_dm_atomic_check().  Because add_affected_mst_dsc_crtcs() only walks
for_each_oldnew_connector_in_state(), it never finds the connector and
silently returns 0.

Sibling MST DSC CRTCs on the same hub are therefore not pulled into state a=
nd
are skipped by compute_mst_dsc_configs_for_link() when new_conn_state is
NULL.  When disabling a peer DPIA tunnel, drm_dp_mst_update_slots() can also
be skipped for the surviving hub, risking MST bandwidth miscalculation or
display failure.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c =
b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> index c0ff0e1788ffa..85028b51c375a 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> @@ -1270,9 +1270,99 @@ static void apply_dsc_policy_for_edp(struct amdgpu=
_dm_connector *aconnector,
>  	}
>  }
> =20
> +/*
> + * Two USB4 DPIA links contend for tunnel bandwidth only when they belon=
g to
> + * the same USB4 host router (usb4_driver_id) and, when router topology =
IDs
> + * are populated, the same root downstream port (usb4_topology_id[0]).
> + */
> +bool amdgpu_dm_dpia_links_share_usb4_port(const struct dc_link *a,
> +					  const struct dc_link *b)
> +{
> +	const struct dpcd_usb4_dp_tunneling_info *ta, *tb;
> +
> +	if (!a || !b || a =3D=3D b ||
> +	    a->ep_type !=3D DISPLAY_ENDPOINT_USB4_DPIA ||
> +	    b->ep_type !=3D DISPLAY_ENDPOINT_USB4_DPIA)
> +		return false;
> +
> +	ta =3D &a->dpcd_caps.usb4_dp_tun_info;
> +	tb =3D &b->dpcd_caps.usb4_dp_tun_info;
> +	if (ta->usb4_driver_id !=3D tb->usb4_driver_id)
> +		return false;
> +
> +	if (ta->usb4_topology_id[0] && tb->usb4_topology_id[0] &&
> +	    ta->usb4_topology_id[0] !=3D tb->usb4_topology_id[0])
> +		return false;
> +
> +	return true;
> +}

[Severity: Medium]
Do the three new USB4 DPIA helpers fail to link when CONFIG_DRM_AMD_DC_FP is
disabled?

amdgpu_dm_dpia_links_share_usb4_port(), amdgpu_dm_crtc_active_link(), and
amdgpu_dm_dpia_port_shared_active() are defined inside the
#if defined(CONFIG_DRM_AMD_DC_FP) block even though none of them use floati=
ng
point.  amdgpu_dm.c calls them unconditionally (and amdgpu_dm_mst_types.c
calls amdgpu_dm_dpia_port_shared_active() when KUnit is enabled without
CONFIG_DRM_AMD_DC_FP), which breaks linking on architectures without kernel
FPU support or Clang builds on arm64, loongarch, and riscv.  Moving these
three helpers outside the CONFIG_DRM_AMD_DC_FP guard would fix the build.

[Severity: Medium]
Can amdgpu_dm_dpia_links_share_usb4_port() fail open when
dp_tun_cap.bits.dp_tunneling is false or tunneling metadata is stale?

dpcd_get_tunneling_device_data() returns on a DPCD read error or when
dp_tunneling is false (such as TBT3 compatibility mode) without clearing
usb4_driver_id or usb4_topology_id[], and link_disconnect_sink() never clea=
rs
usb4_dp_tun_info on unplug.  If one DPIA link on a shared port lacks valid
tunneling metadata or retains a stale usb4_topology_id[0] from an earlier
port, this returns false and drops the 8 bpp cap, reintroducing the tunnel
oversubscription fixed by 0d7ee3341609 ("drm/amd/display: Cap DSC bpp for
USB4 DP tunnels").

[Severity: Medium]
Does usb4_driver_id actually distinguish separate USB4 host routers when DP
bandwidth allocation mode is unavailable?

In the Linux USB4 connection manager, tb_dp_pre_activate() returns early
before calling usb4_dp_port_set_cm_id() whenever
usb4_dp_port_bandwidth_mode_supported() is false, leaving DP_USB4_DRIVER_ID
at 0 on pre-DCN4.2 multi-host-router APUs.  Two displays connected to
separate USB4 controllers on the same root port index (or with
usb4_topology_id[0] =3D=3D 0) will both see usb4_driver_id =3D=3D 0 and be
misclassified as sharing a port, staying capped at 8 bpp.

DC already provides dc_get_host_router_index() to identify each DPIA link's
physical host router without depending on usb4_driver_id.

[Severity: Medium]
Is there a data race reading usb4_dp_tun_info and bw_alloc_enabled without
dc_lock or hpd_lock?

Hotplug detection (dc_link_detect()) updates these fields under hpd_lock and
dc_lock without DRM modeset locks, while atomic check reads them under only
DRM modeset locks:

CPU0                              CPU1
handle_hpd_irq_helper()
  mutex_lock(&hpd_lock)
  mutex_lock(&dc_lock)
  dpcd_get_tunneling_device_data()
    usb4_driver_id =3D new_id
    ... blocking DPCD AUX reads ...
                                  amdgpu_dm_atomic_check()
                                    amdgpu_dm_dpia_links_share_usb4_port()
                                      reads new usb4_driver_id +
                                      stale usb4_topology_id[0]  <-- torn r=
ead
    usb4_topology_id[] =3D new_topo

Similarly, link_dpia_enable_usb4_dp_bw_alloc_mode() resets bw_alloc_enabled
to false across four blocking DPCD AUX reads before restoring it to true, so
apply_dsc_policy_for_stream() and dm_update_crtc_state() can observe opposi=
te
values and persist a dpia_dsc_capped flag that disagrees with the stream's
DSC policy.

> +
> +const struct dc_link *
> +amdgpu_dm_crtc_active_link(struct drm_atomic_commit *state,
> +			   struct drm_crtc *crtc,
> +			   const struct drm_crtc_state *crtc_state)
> +{
> +	const struct dc_stream_state *stream;
> +
> +	if (!crtc_state || !crtc_state->enable || !crtc_state->active)
> +		return NULL;

[Severity: Medium]
Should amdgpu_dm_crtc_active_link() gate shared-port accounting on
crtc_state->enable rather than crtc_state->active?

Per struct drm_crtc_state, enable controls shared resource reservations whi=
le
active controls DPMS power state, and drivers must not release shared
resources when active becomes false while enable stays true.  Returning NULL
for a DPMS-off CRTC causes a DPMS off on one display to pull an untouched
sibling display on the same USB4 port into the commit and force a full
modeset, followed by another full modeset on DPMS on.

> +
> +	if (state) {
> +		struct drm_connector *conn;
> +		struct drm_connector_state *conn_state;
> +		int i;
> +
> +		for_each_new_connector_in_state(state, conn, conn_state, i) {
> +			struct amdgpu_dm_connector *aconn;
> +
> +			if (conn_state->crtc !=3D crtc ||
> +			    conn->connector_type =3D=3D DRM_MODE_CONNECTOR_WRITEBACK)
> +				continue;
> +
> +			aconn =3D to_amdgpu_dm_connector(conn);
> +			return aconn->mst_root ?
> +				aconn->mst_root->dc_link : aconn->dc_link;
> +		}
> +	}
> +
> +	stream =3D to_dm_crtc_state(crtc_state)->stream;
> +	if (!stream && crtc->state)
> +		stream =3D to_dm_crtc_state(crtc->state)->stream;
> +
> +	return stream ? stream->link : NULL;
> +}

[Severity: Low]
If an active CRTC switches directly from a USB4 DPIA connector to a writeba=
ck
connector, does skipping DRM_MODE_CONNECTOR_WRITEBACK fall through to the
stale DPIA stream->link?

Because continue skips the writeback connector instead of returning NULL,
execution falls through to to_dm_crtc_state(crtc_state)->stream (or
crtc->state->stream), which still points to the committed old DPIA stream.
amdgpu_dm_dpia_port_shared_active() then falsely reports the USB4 port as
still shared and leaves a sibling display stuck at 8 bpp until another
modeset occurs.

> +
> +bool amdgpu_dm_dpia_port_shared_active(struct drm_device *dev,
> +				       struct drm_atomic_commit *state,
> +				       const struct dc_link *link)
> +{
> +	struct drm_crtc *crtc;
> +
> +	if (!dev || !state || !link ||
> +	    link->ep_type !=3D DISPLAY_ENDPOINT_USB4_DPIA)
> +		return false;
> +
> +	drm_for_each_crtc(crtc, dev) {
> +		const struct drm_crtc_state *crtc_state;
> +		const struct dc_link *other;
> +
> +		crtc_state =3D drm_atomic_get_new_crtc_state(state, crtc);
> +		if (!crtc_state)
> +			crtc_state =3D crtc->state;
> +
> +		other =3D amdgpu_dm_crtc_active_link(state, crtc, crtc_state);
> +		if (amdgpu_dm_dpia_links_share_usb4_port(link, other))
> +			return true;
> +	}
> +
> +	return false;
> +}

[Severity: High]
Can reading crtc->state here trigger a use-after-free when a CRTC is not in
state?

Reading another CRTC's crtc->state (and stream->link in
amdgpu_dm_crtc_active_link()) requires holding crtc->mutex, which
dm_update_dpia_dsc_streams() only acquires when a modeset is already pendin=
g.
On a non-modeset commit (such as a color-management or VRR update on an MST
hub CRTC and an SST USB4 DPIA CRTC), pre_validate_dsc() still reaches
apply_dsc_policy_for_stream() -> amdgpu_dm_dpia_port_shared_active() before
do_aquire_global_lock() without locking other CRTCs:

CPU0                              CPU1
amdgpu_dm_atomic_check()
  dm_update_dpia_dsc_streams()
    !modeset -> returns 0
  pre_validate_dsc()
    ...
    amdgpu_dm_dpia_port_shared_active()
      crtc_state =3D crtc2->state
                                  nonblocking fast flip on crtc2
                                    drm_atomic_helper_swap_state()
                                    amdgpu_dm_crtc_destroy_state()
                                      dc_stream_release(cur->stream)
                                      kfree(old_state)
      amdgpu_dm_crtc_active_link()
        crtc_state->enable        <-- use-after-free

The same unlocked read can also occur via dsc_force_changed (which sets
mode_changed after dm_update_dpia_dsc_streams() already ran) or when
dc_resource_is_dsc_encoding_supported() is false (where
dm_update_crtc_state() still calls amdgpu_dm_dpia_port_shared_active()).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-amdgpu-usb=
4-dsc-cover-5b92e310@empyreal.works?part=3D1
