Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8045A606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 23:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRKcj1AD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 17C9610FB27;
	Mon, 14 Dec 2026 23:43:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D948510ED00;
 Mon, 14 Dec 2026 23:43:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E42A2600F1;
 Mon, 14 Dec 2026 23:43:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75DF71F01564;
 Mon, 14 Dec 2026 23:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797291786;
 bh=PnO262wSAGxgwXg4PIFRRA64EnYFGEDo91spGCVQxNc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=jRKcj1ADMkrUvUlqM3hr1446ixDbn9IvM27VTiBDqJCOAk2rT6YUSdsW6MvEELdyj
 SBe+D933JAlq5KWGExidxI9+DiBNN4qI09jo31Z980w4+4dIsdxW2dDZdpTHECShfP
 zUMTCHaRMY0ZVnjDzrmjXy8hj/Pw6iNEeQmsmlJfRf9M2XP/unHIEkyt77TLIlC/ds
 Y6SNeCJw8QTUGHqmGz3USRDJfMA55lzjXdm9BTPbfU2VFk2abSNIS44pcFiWCtOnki
 4/x8G7JxEAaGLbvKMcVtkOLZHSn4Ppv9AsWXULk/XptVq1kKOIMk61QbgFtDoYjsjI
 FOkD8B+//Jw8Q==
Message-ID: <sashiko-outbox-269627@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] drm/amd/display: only cap USB4 DSC at 8 bpp when
 tunnels share a port
To: "Andrei Rusu de Castro" <arc@empyreal.works>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-amdgpu-usb4-dsc-v2-1-7a41d9e2@empyreal.works>
References: <20261215-amdgpu-usb4-dsc-v2-cover-7a41d9e2@empyreal.works>
 <20261215-amdgpu-usb4-dsc-v2-1-7a41d9e2@empyreal.works>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 23:43:06 +0000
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

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] drm/amd/display: unlocked peer CRTC UAF via pre_validate_dsc()
- [High] drm/amd/display: link_disconnect_sink() wipes usb4_dp_tun_info
  on MST handoff
- [High] drm/amd/display: link_disconnect_sink() clears usb4_dp_tun_info
  on MST
- [Medium] drm/amd/display: pre_validate_dsc() corrupts live
  dpia_dsc_capped state
- [Medium] drm/amd/display: amdgpu_dm_crtc_dpia_link() misses untouched
  DPMS-off CRTCs
- [Medium] drm/amd/display: dm_update_dpia_dsc_streams() breaks
  unregistered MST commits
- [Medium] drm/amd/display: lockless bw_alloc_enabled reads race with
  link detection
- [Medium] drm/amd/display: dm_update_dpia_dsc_streams() locks all CRTCs
  on fast updates
- [Medium] drm/amd/display: skip dpia_dsc_capped reset on uncompressed
  MST exit
- [Medium] drm/amd/display: dc_lock taken in atomic_check stalls
  concurrent flips
- [Medium] drm/amd/display: dpcd_get_tunneling_device_data() wipes caps
  on topology error
- [Low] drm/amd/display: dm_update_crtc_state() leaves dpia_dsc_capped
  stale
--

commit 7315dcf31237d36288be180f03b6e0f7b3c4395d
Author: Andrei Rusu de Castro <arc@empyreal.works>

drm/amd/display: only cap USB4 DSC at 8 bpp when tunnels share a port

This commit restricts the 8 bpp DSC target cap on USB4 DPIA links without
bandwidth allocation to cases where another enabled DPIA link shares the
same USB4 host router and root port.  It tracks per-CRTC capping state,
locks CRTCs to inspect peer states during atomic check, rebuilds surviving
DPIA DSC streams when port-sharing changes, and clears usb4_dp_tun_info on
disconnect or read failure.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index 604d458dd2da3..61282ae03c988 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> @@ -5964,6 +5964,9 @@ STATIC_IFN_KUNIT int dm_update_crtc_state(struct am=
dgpu_display_manager *dm,
>  		if (!dm_old_crtc_state->stream)
>  			goto skip_modeset;
> =20
> +		if (!new_crtc_state->enable)
> +			dm_new_crtc_state->dpia_dsc_capped =3D false;
> +

[Severity: Low]
Can this leave dpia_dsc_capped stuck at true when a DPMS-off CRTC is
disabled?

When a capped SST USB4 DPIA CRTC enters DPMS-off (enable stays true,
active becomes false), dm_update_crtc_state() releases and nulls
dm_new_crtc_state->stream while leaving dpia_dsc_capped set.  If userspace
later disables that CRTC, dm_old_crtc_state->stream is already NULL, so
the early goto skip_modeset bypasses this reset and leaves a stale
dpia_dsc_capped on the disabled state (which also persists if the CRTC is
reused for a writeback connector, since create_stream_for_sink() returns
before clearing it).

Moving the reset before the !dm_old_crtc_state->stream check avoids this.

[ ... ]

> @@ -6544,6 +6547,104 @@ STATIC_IFN_KUNIT int add_affected_mst_dsc_crtcs(s=
truct drm_atomic_commit *state,

[ ... ]

> +static int dm_update_dpia_dsc_streams(struct drm_device *dev,
> +				      struct dc *dc,
> +				      struct drm_atomic_commit *state)
> +{

[ ... ]

> +	for_each_oldnew_crtc_in_state(state, crtc, old_crtc_state, new_crtc_sta=
te, i) {
> +		struct dm_crtc_state *dm_old =3D to_dm_crtc_state(old_crtc_state);
> +
> +		if (drm_atomic_crtc_needs_modeset(new_crtc_state) ||
> +		    dm_old->dsc_force_changed) {
> +			modeset =3D true;
> +			break;
> +		}
> +
> +		if ((new_crtc_state->color_mgmt_changed ||
> +		     old_crtc_state->vrr_enabled !=3D new_crtc_state->vrr_enabled) &&
> +		    dm_old->stream && dm_old->stream->link &&
> +		    dm_old->stream->link->ep_type =3D=3D DISPLAY_ENDPOINT_USB4_DPIA &&
> +		    dm_old->stream->link->type =3D=3D dc_connection_mst_branch)
> +			dpia_mst =3D true;
> +	}
> +
> +	if (!modeset && !dpia_mst)
> +		return 0;
> +
> +	drm_for_each_crtc(crtc, dev) {
> +		ret =3D drm_modeset_lock(&crtc->mutex, state->acquire_ctx);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Does locking every CRTC here regress fast updates on multi-monitor setups?

Previously, amdgpu_dm_atomic_check() only locked all CRTCs in
do_aquire_global_lock() once dm_update_crtc_state() confirmed a DC state
reallocation was needed.  On any USB4-capable APU (where usb4_dpia_count
is statically non-zero even with no USB4 displays attached), this loop now
locks every CRTC mutex on DPIA MST color-management or VRR fast updates,
and on seamless FreeSync video switches or non-DPIA modeset probes before
dm_update_crtc_state() clears mode_changed.

That serializes concurrent page flips and cursor updates on unrelated
displays behind ww_mutex contention and -EDEADLK retries.

[ ... ]

> +		link =3D amdgpu_dm_crtc_dpia_link(state, crtc, cur_state);
> +		if (!link || READ_ONCE(link->dpia_bw_alloc_config.bw_alloc_enabled))
> +			continue;
> +
> +		shared =3D amdgpu_dm_dpia_port_shared_active(dev, state, link);

[Severity: Medium]
Is this lockless READ_ONCE() of bw_alloc_enabled safe against concurrent
USB4 link re-detection?

All writers in link_dp_dpia_bw.c update bw_alloc_enabled with plain stores
under adev->dm.dc_lock, and link_dpia_enable_usb4_dp_bw_alloc_mode()
temporarily clears it to false across four blocking DPCD AUX reads:

CPU0                              CPU1
----                              ----
                                  dc_link_detect()
                                    mutex_lock(&adev->dm.dc_lock)
                                    link_dpia_enable_usb4_dp_bw_alloc_mode()
                                      reset_bw_alloc_struct()
                                        bw_alloc_enabled =3D false
amdgpu_dm_atomic_check()
  READ_ONCE(bw_alloc_enabled)  <-- data race, sees false
  amdgpu_dm_dpia_port_shared_active()
    mutex_lock(&adev->dm.dc_lock) (blocks)
                                      ... 4 DPCD AUX reads ...
                                      bw_alloc_enabled =3D true
                                    mutex_unlock(&adev->dm.dc_lock)
    (unblocks, acts on stale false)

The same lockless read appears in apply_dsc_policy_for_stream() and
compute_mst_dsc_configs_for_link(), where acting on the stale false can
spuriously force a modeset or omit forced DSC and the 8 bpp /
min_target_bpp_x16 bandwidth-allocation cap.  Reading bw_alloc_enabled
under dc_lock closes both the data race and the transient-false window.

[ ... ]

> +		new_crtc_state->mode_changed =3D true;
> +
> +		ret =3D drm_atomic_add_affected_connectors(state, crtc);
> +		if (ret)
> +			return ret;
> +
> +		added =3D true;
> +	}
> +
> +	if (added)
> +		return drm_atomic_helper_check_modeset(dev, state);

[Severity: Medium]
Will calling drm_atomic_add_affected_connectors() before re-running
drm_atomic_helper_check_modeset() reject valid commits with -EINVAL when a
surviving DP-MST connector is unregistered?

At entry, drm_atomic_helper_check_modeset() marks every connector already
present in state in user_connectors_mask and passes that as added_by_user
to update_connector_routing().  If a surviving active CRTC holds a
hot-unplugged, unregistered MST connector, update_connector_routing()
rejects the commit with -EINVAL because the driver-added connector is
misclassified as user-added.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c =
b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> index c0ff0e1788ffa..5c44eea585471 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> @@ -1170,6 +1170,122 @@ bool amdgpu_dm_is_freesync_video_mode(const struc=
t drm_display_mode *mode,
>  }
>  EXPORT_IF_KUNIT(amdgpu_dm_is_freesync_video_mode);
> =20
> +bool amdgpu_dm_dpia_links_share_usb4_port(const struct dc_link *a,
> +					  const struct dc_link *b)
> +{

[ ... ]

> +	if (a->ctx && a->ctx->driver_context) {
> +		struct amdgpu_device *adev =3D a->ctx->driver_context;
> +
> +		scoped_guard(mutex, &adev->dm.dc_lock) {
> +			ta =3D a->dpcd_caps.usb4_dp_tun_info;
> +			tb =3D b->dpcd_caps.usb4_dp_tun_info;
> +		}
> +	} else {

[Severity: Medium]
Can acquiring adev->dm.dc_lock here stall concurrent flips across all
displays?

amdgpu_dm_atomic_check() previously never took dc_lock, whereas
amdgpu_dm_dpia_links_share_usb4_port() now sleeps on it while holding
crtc->mutex for every CRTC on the GPU.  Because dc_lock is held across
long-running dc_commit_streams() hardware commits and multi-millisecond
HPD dc_link_detect() AUX/EDID reads, atomic checks (including TEST_ONLY
probes) can block page flips and cursor updates on unrelated displays.

Protecting usb4_dp_tun_info snapshots with a dedicated lightweight spinlock
or seqlock would avoid coupling atomic_check latency to hardware I/O.

[ ... ]

> +const struct dc_link *
> +amdgpu_dm_crtc_dpia_link(struct drm_atomic_commit *state,
> +			 struct drm_crtc *crtc,
> +			 const struct drm_crtc_state *crtc_state)
> +{
> +	const struct dc_stream_state *stream;
> +	const struct dc_link *link;
> +
> +	if (!crtc_state || !crtc_state->enable || !crtc_state->connector_mask)
> +		return NULL;

[ ... ]

> +	stream =3D to_dm_crtc_state(crtc_state)->stream;
> +	if (!stream && crtc->state)
> +		stream =3D to_dm_crtc_state(crtc->state)->stream;
> +
> +	link =3D stream ? stream->link : NULL;
> +	return (link && link->ep_type =3D=3D DISPLAY_ENDPOINT_USB4_DPIA) ? link=
 : NULL;
> +}

[Severity: Medium]
Does this miss untouched DPMS-off CRTCs whose stream has been cleared?

When a USB4 DPIA CRTC enters DPMS-off (enable remains true, active
becomes false), dm_update_crtc_state() releases dm_old_crtc_state->stream
and leaves dm_new_crtc_state->stream as NULL.  On a later unrelated
modeset where that DPMS-off CRTC's connector is not in state, the
fallback to dm_crtc_state->stream returns NULL even though enable is true.

As a result, amdgpu_dm_dpia_port_shared_active() flips from true to false
and forces a full modeset to uncap the active sibling USB4 display, then
forces a second full modeset back down to 8 bpp when DPMS ON wakes the
first display.

> +bool amdgpu_dm_dpia_port_shared_active(struct drm_device *dev,
> +				       struct drm_atomic_commit *state,
> +				       const struct dc_link *link)
> +{

[ ... ]

> +		crtc_state =3D drm_atomic_get_new_crtc_state(state, crtc);
> +		if (!crtc_state) {
> +			if (drm_WARN_ON_ONCE(dev, !drm_modeset_is_locked(&crtc->mutex)))
> +				return true;
> +			crtc_state =3D crtc->state;
> +		}
> +
> +		other =3D amdgpu_dm_crtc_dpia_link(state, crtc, crtc_state);

[Severity: High]
Can this cause a use-after-free of crtc->state and stream->link when a
non-modeset commit reaches pre_validate_dsc()?

dm_update_dpia_dsc_streams() only locks all CRTC mutexes when modeset or
dpia_mst is true, so a non-modeset commit changing color_mgmt or VRR on a
non-DPIA MST DSC CRTC and a USB4 DPIA SST DSC CRTC skips locking an
untouched third CRTC (crtc2) yet still reaches
amdgpu_dm_dpia_port_shared_active() via pre_validate_dsc() ->
create_stream_for_sink() -> apply_dsc_policy_for_stream() before
do_aquire_global_lock().

Because drm_modeset_is_locked(&crtc2->mutex) returns true whenever any
task holds the lock, a concurrent nonblocking fast flip on crtc2 bypasses
the guard:

CPU0                              CPU1
----                              ----
                                  fast flip on crtc2
                                    drm_modeset_lock(&crtc2->mutex)
amdgpu_dm_atomic_check()
  pre_validate_dsc()
    amdgpu_dm_dpia_port_shared_active()
      drm_modeset_is_locked() -> true
      crtc_state =3D crtc2->state
                                    swap crtc2->state
                                    drm_modeset_unlock(&crtc2->mutex)
                                    amdgpu_dm_crtc_destroy_state()
                                      dc_stream_release(cur->stream)
                                      kfree(old_state)
      amdgpu_dm_crtc_dpia_link()
        reads crtc_state->stream->link  <-- use-after-free

When crtc2 is not concurrently locked, the same path triggers
drm_WARN_ON_ONCE() and returns true, spuriously setting dpia_dsc_capped on
an unshared DPIA SST link.

[ ... ]

> @@ -1667,10 +1809,19 @@ create_stream_for_sink(struct drm_connector *conn=
ector,
>  	}
> =20
>  #if defined(CONFIG_DRM_AMD_DC_FP)
> +	if (dm_state && dm_state->base.state && dm_state->base.crtc) {
> +		struct drm_crtc_state *crtc_state =3D
> +			drm_atomic_get_new_crtc_state(dm_state->base.state,
> +						      dm_state->base.crtc);
> +
> +		if (crtc_state)
> +			to_dm_crtc_state(crtc_state)->dpia_dsc_capped =3D false;
> +	}
>  	/* SST DSC determination policy */
>  	update_dsc_caps(aconnector, sink, stream, &dsc_caps);
>  	if (aconnector->dsc_settings.dsc_force_enable !=3D DSC_CLK_FORCE_DISABL=
E && dsc_caps.is_dsc_supported)
> -		apply_dsc_policy_for_stream(aconnector, sink, stream, &dsc_caps);
> +		apply_dsc_policy_for_stream(aconnector, sink, stream, &dsc_caps,
> +					    dm_state);
>  #endif

[Severity: Medium]
Does mutating dpia_dsc_capped inside create_stream_for_sink() and
apply_dsc_policy_for_stream() corrupt the live CRTC state during
pre_validate_dsc()?

pre_validate_dsc() calls amdgpu_dm_create_validate_stream_for_sink() with
the live dm_new_conn_state to build disposable streams in local_dc_state
without replacing dm_new_crtc_state->stream.  On a non-modeset color_mgmt
or VRR commit for a capped USB4 DPIA MST CRTC, create_stream_for_sink()
clears dpia_dsc_capped to false, update_dsc_caps() skips
apply_dsc_policy_for_stream() for MST, and is_dsc_need_re_compute() skips
compute_mst_dsc_configs_for_link().

The commit then swaps dpia_dsc_capped =3D=3D false into crtc->state while
hardware remains capped at 8 bpp, preventing the display from uncapping
when the peer tunnel later disables.  dpia_dsc_capped should only be
updated when dm_new_crtc_state->stream is actually replaced or recomputed.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c =
b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
> index 2acc465ee2eb2..5b97ebcc552d4 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c

[ ... ]

> @@ -1504,6 +1510,24 @@ static int compute_mst_dsc_configs_for_link(struct=
 drm_atomic_commit *state,
> =20
>  	set_dsc_configs_from_fairness_vars(params, vars, count, k);
> =20
> +	for (i =3D 0; i < count; i++) {
> +		struct drm_crtc_state *crtc_state;
> +
> +		if (!params[i].aconnector)
> +			continue;
> +
> +		new_conn_state =3D drm_atomic_get_new_connector_state(state,
> +								    &params[i].aconnector->base);
> +		if (!new_conn_state || !new_conn_state->crtc)
> +			continue;
> +
> +		crtc_state =3D drm_atomic_get_new_crtc_state(state,
> +							   new_conn_state->crtc);
> +		if (crtc_state)
> +			to_dm_crtc_state(crtc_state)->dpia_dsc_capped =3D
> +				params[i].timing->flags.DSC && dpia_shared;
> +	}
> +
>  	return 0;
>  }

[Severity: Medium]
Does the early return for uncompressed MST streams bypass this
dpia_dsc_capped update?

Earlier in compute_mst_dsc_configs_for_link(), when the uncompressed
drm_dp_mst_atomic_check() pass succeeds, it calls
set_dsc_configs_from_fairness_vars() and returns 0 before reaching this
loop.  If a capped MST CRTC transitions from DSC to uncompressed without
recreating its stream (for instance, on an MST hub where
drm_dp_mst_dsc_aux_for_port() is NULL while a sibling MST CRTC is
disabled), it commits with flags.DSC =3D=3D 0 and a stale dpia_dsc_capped =
=3D=3D
true.

When the peer USB4 DPIA link later disables, dm_update_dpia_dsc_streams()
sees dpia_dsc_capped !=3D shared and forces an unnecessary full modeset on
the uncompressed display.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/display/dc/link/link_detection.c b/drive=
rs/gpu/drm/amd/display/dc/link/link_detection.c
> index 0880b2bf5d19b..6ac41152fa98e 100644
> --- a/drivers/gpu/drm/amd/display/dc/link/link_detection.c
> +++ b/drivers/gpu/drm/amd/display/dc/link/link_detection.c
> @@ -500,6 +500,8 @@ static void link_disconnect_sink(struct dc_link *link)
>  	}
> =20
>  	link->dpcd_sink_count =3D 0;
> +	memset(&link->dpcd_caps.usb4_dp_tun_info, 0,
> +	       sizeof(link->dpcd_caps.usb4_dp_tun_info));
>  	//link->dpcd_caps.dpcd_rev.raw =3D 0;
>  }

[Severity: High]
Does zeroing usb4_dp_tun_info here wipe active tunneling state on every
USB4 DP MST link?

During link_detect(), detect_link_and_local_sink() populates
link->dpcd_caps.usb4_dp_tun_info and enables USB4 bandwidth allocation,
then discover_dp_mst_topology() calls link_disconnect_sink() right after
dm_helpers_dp_mst_start_top_mgr() succeeds solely to release the temporary
local_sink.

Clearing usb4_dp_tun_info on that handoff zeroes dp_tunneling,
dpia_bw_alloc, and usb4_topology_id[] for the active MST link.  That
breaks DP tunneling and USB4 bandwidth allocation
(link_decide_dp_tunnel_settings() and link_dp_is_bw_alloc_available()),
drops DP tunneling IRQs in dp_handle_hpd_rx_irq(), and makes
amdgpu_dm_dpia_links_share_usb4_port() always fail closed to the 8 bpp cap
on MST docks.  Clearing usb4_dp_tun_info only on actual disconnect
(new_connection_type =3D=3D dc_connection_none) avoids wiping MST links.

> diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_dpia.c=
 b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_dpia.c
> index da227889e007d..eeccfc5770422 100644
> --- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_dpia.c
> +++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_dpia.c

[ ... ]

> @@ -107,7 +110,11 @@ enum dc_status dpcd_get_tunneling_device_data(struct=
 dc_link *link)
>  	for (i =3D 0; i < DPCD_USB4_TOPOLOGY_ID_LEN; i++)
>  		link->dpcd_caps.usb4_dp_tun_info.usb4_topology_id[i] =3D dpcd_topology=
_data[i];
> =20
> +	return DC_OK;
> +
>  err:
> +	memset(&link->dpcd_caps.usb4_dp_tun_info, 0,
> +	       sizeof(link->dpcd_caps.usb4_dp_tun_info));
>  	return status;
>  }

[Severity: Medium]
Does zeroing the entire usb4_dp_tun_info struct at the err label discard
valid tunneling capabilities when only DP_USB4_ROUTER_TOPOLOGY_ID fails?

Because dpcd_get_tunneling_device_data() already zeroes usb4_dp_tun_info
at entry, a failed DP_USB4_ROUTER_TOPOLOGY_ID read already leaves
usb4_topology_id[0] =3D=3D 0 so amdgpu_dm_dpia_links_share_usb4_port() fails
closed.  Wiping the whole struct at err discards the already-read
dp_tun_cap, dpia_info, usb4_driver_id, and driver_bw_cap, which prevents
link_dpia_enable_usb4_dp_bw_alloc_mode() from enabling USB4 bandwidth
allocation and disables tunneling IRQ handling on devices where reading
DP_USB4_ROUTER_TOPOLOGY_ID fails.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-amdgpu-usb=
4-dsc-v2-cover-7a41d9e2@empyreal.works?part=3D1
