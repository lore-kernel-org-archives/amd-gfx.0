Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60E9606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 13:14:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZelBLekb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6C8D510FEB8;
	Tue, 15 Dec 2026 13:14:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA28B10E181;
 Tue, 15 Dec 2026 13:14:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CB82C62429;
 Tue, 15 Dec 2026 13:14:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67D5A1F00936;
 Tue, 15 Dec 2026 13:14:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797340443;
 bh=kKAzhiS0faJeMVtaNlaRbEmCfCUP3pXjQHu1Rq8LgBE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZelBLekbmJ/SJgEclA5yQo10pNmH4sdlyzrGvXjqQQuRLJ1KdGoCapkbVc2BwfbSv
 3OFS5HM6yCug5USP5UQFBMNiJj06A5GYawAm+Lq9f2W0Oj3hXM3rHz4ve1wLv7dkrJ
 9CSr8U4Xmd9ZIqnEjlrvx+t4Jw2CjX2lwektXj3na7uOqVlpIRowd2trFeufJDNlBg
 gve9a7IPxvf7K38SVqhrykcGwSRohcnGCO+U8ArBuxCILS9c4DAh0rNOTshehp9tDt
 9QYGQi6zUEPbsmc7Kc2uF3Gndxo91vC4JmGUo597mOLLI0+OOxol0TjWHgJ4pK5DCL
 Rp2WOiy0ZdtoQ==
Message-ID: <sashiko-outbox-270650@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 06/10] drm/amd/display: Take over the current stream
 and dc_state
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215-drm-reset-state-flag-v14-6-40835a6ec943@kernel.org>
References: <20261215-drm-reset-state-flag-v14-0-40835a6ec943@kernel.org>
 <20261215-drm-reset-state-flag-v14-6-40835a6ec943@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 13:14:03 +0000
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/amd/display: amdgpu_dm_atomic_check() clobbers S3 resume
  state
- [Medium] drm/amd/display: amdgpu_dm_atomic_check() drops connector
  update_hdcp
- [Medium] drm/amd/display: amdgpu_dm_atomic_check() drops sysfs eDP
  abm_level
- [Medium] drm/amd/display: scaling property dropped on reset commits
- [Low] drm/amd/display: regamma_tf reset leaves color_mgmt_changed
  false
- [Low] drm/amd/display: amdgpu_dm_atomic_check() drops CRTC
  vrr_infopacket
- [Low] drm/amd/display: commit message omits added runtime state copies
--

commit 64493542e4ad2a19f7bdea23a4a7cd7b1fa42a04
Author: Maxime Ripard <mripard@kernel.org>

> drm/amd/display: Take over the current stream and dc_state
>
> drm_atomic_commit_fill_with_defaults() builds its commits out of
> states created through atomic_create_state() instead of duplicating
> the current state. A created state comes with no stream nor dc_state,
> while a duplicated state carries the ones in use, with their
> reference.
>
> The update passes of amdgpu_dm_atomic_check() release the stream and
> dc_state in use and clear the pointer of the new state, on top of the
> reference the current state drops when it gets destroyed. Those
> releases are only balanced if the new state brought a reference of
> its own, so a commit that disables or reconfigures a live CRTC or
> plane through a created state over-releases and frees the stream
> early, leading to a use-after-free when the current state gets
> destroyed. The paths that keep a CRTC or a plane enabled without a
> modeset also work on the stream and dc_state through the new state,
> and hit BUG_ON(dm_new_crtc_state->stream =3D=3D NULL) since it never had
> one.
>
> Take the stream and dc_state of the current state over, with a
> reference, at the beginning of amdgpu_dm_atomic_check(), like a
> duplicated state would have carried them. This has to happen before
> the update passes clear the stream of the new states: past that
> point, a state whose stream was cleared can't be told apart from a
> created one.
>
> Reviewed-by: Harry Wentland <harry.wentland@amd.com>
> Signed-off-by: Maxime Ripard <mripard@kernel.org>

[Severity: Low]
Should the commit message also mention the six CRTC and connector runtime
fields copied in amdgpu_dm_atomic_check()?

The subject and body only describe taking over stream and dc_state when
NULL, whereas the patch also unconditionally copies mpo_requested,
freesync_config, crc_skip_count, freesync_capable, vcpi_slots, and pbn on
every atomic check.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index db626c08edf42..628f00015cf76 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> @@ -6282,6 +6282,86 @@ STATIC_IFN_KUNIT int amdgpu_dm_atomic_check(struct=
 drm_device *dev,

[ ... ]

> +	for_each_oldnew_crtc_in_state(state, crtc, old_crtc_state, new_crtc_sta=
te, i) {
> +		dm_old_crtc_state =3D to_dm_crtc_state(old_crtc_state);
> +		dm_new_crtc_state =3D to_dm_crtc_state(new_crtc_state);
> +
> +		if (!dm_new_crtc_state->stream && dm_old_crtc_state->stream) {
> +			dm_new_crtc_state->stream =3D dm_old_crtc_state->stream;
> +			dc_stream_retain(dm_new_crtc_state->stream);
> +		}
> +
> +		/*
> +		 * Like the stream, the runtime state below is carried over
> +		 * by amdgpu_dm_crtc_duplicate_state(), isn't a property
> +		 * userspace can set, and isn't recomputed when a commit
> +		 * keeps the CRTC as it is. A created state comes with it
> +		 * zeroed, which would disable FreeSync Video Mode, make
> +		 * the CRC capture drop frames, and skip the MPO dirty
> +		 * rectangles and the PSR-SU handling.
> +		 */
> +		dm_new_crtc_state->mpo_requested =3D dm_old_crtc_state->mpo_requested;
> +		dm_new_crtc_state->freesync_config =3D dm_old_crtc_state->freesync_con=
fig;
> +		dm_new_crtc_state->crc_skip_count =3D dm_old_crtc_state->crc_skip_coun=
t;
> +	}

[Severity: Low]
When built with AMD_PRIVATE_COLOR, does resetting regamma_tf via
drm_atomic_commit_fill_with_defaults() without a modeset leave the stale
transfer function programmed in hardware?

drm_atomic_commit_fill_with_defaults() only compares degamma_lut, ctm, and
gamma_lut when computing color_mgmt_changed.  If regamma_tf resets to
default while those are NULL, amdgpu_dm_commit_planes() skips setting
stream_update.out_transfer_func because color_mgmt_changed remains false.
Propagating color_mgmt_changed when dm_old_crtc_state->regamma_tf differs
from dm_new_crtc_state->regamma_tf would avoid that.

[Severity: Low]
Should this loop also carry over vrr_infopacket from dm_old_crtc_state?

amdgpu_dm_crtc_duplicate_state() copies vrr_infopacket, whereas a created
state leaves it zeroed.  On a VRR-active CRTC, leaving it zeroed causes
amdgpu_dm_update_freesync_state_on_stream() to see a memcmp() mismatch and
trigger a spurious stream infoframe update on the flip.

[ ... ]

> +	for_each_oldnew_connector_in_state(state, connector, old_con_state, new=
_con_state, i) {
> +		struct dm_connector_state *dm_old_con_state =3D to_dm_connector_state(=
old_con_state);
> +		struct dm_connector_state *dm_new_con_state =3D to_dm_connector_state(=
new_con_state);
> +
> +		dm_new_con_state->freesync_capable =3D dm_old_con_state->freesync_capa=
ble;
> +		dm_new_con_state->vcpi_slots =3D dm_old_con_state->vcpi_slots;
> +		dm_new_con_state->pbn =3D dm_old_con_state->pbn;
> +	}

[Severity: High]
Do these unconditional CRTC and connector copies clobber saved state on S3
resume?

During resume, drm_atomic_helper_resume() calls drm_mode_config_reset(),
which replaces crtc->state and connector->state with zeroed states, and
then calls drm_atomic_helper_commit_duplicated_state() with those zeroed
states as old_state and the saved pre-suspend state as new_state
(state->duplicated is true).

Overwriting new_state from old_state zeroes dm_new_con_state->pbn and
vcpi_slots; dm_encoder_helper_atomic_check() skips recalculating pbn when
state->duplicated is true and allocates 0 time slots, breaking resume on
non-DSC DP MST outputs.  It also clears freesync_capable and
freesync_config after detection has already run, disabling FreeSync/VRR,
Panel Replay, and FreeSync Video Mode across suspend/resume.  Guarding
these copies so they only run for created states (or when
!state->duplicated) would avoid clobbering the resumed state.

[Severity: Medium]
Does this connector loop drop pending HDCP re-authentication by omitting
update_hdcp?

handle_hpd_irq_helper() sets connector->state->update_hdcp after
hdcp_reset_display(), and amdgpu_dm_connector_atomic_duplicate_state()
preserves it, whereas a created state zeroes it.  On a non-modeset commit
that keeps Content Protection in DESIRED, is_content_protection_different()
sees update_hdcp as false after the state swap and skips restarting HDCP,
permanently losing the pending flag.

[Severity: Medium]
Does omitting abm_level here break eDP panels using the
panel_power_savings sysfs attribute?

When the abm level DRM property is at its default (abm_sysfs_forbidden is
false), panel_power_savings_store() stores the active level only in
connector->state->abm_level, while a created connector state resets it to
ABM_LEVEL_IMMEDIATE_DISABLE.  Without carrying abm_level over when
!dm_new_con_state->abm_sysfs_forbidden, the abm_level check below in
amdgpu_dm_atomic_check() sets connectors_changed =3D true, rejecting
non-modeset commits with -EINVAL or forcing a spurious modeset that
disables ABM.

[Severity: Medium]
Can a DRM_MODE_ATOMIC_RESET commit silently drop a non-default scaling
mode back to RMX_OFF?

A connector state created by amdgpu_dm_connector_atomic_create_state()
starts with scaling set to RMX_OFF.  If a connector currently uses
RMX_ASPECT and userspace explicitly passes DRM_MODE_SCALE_ASPECT in a
reset commit, amdgpu_dm_connector_atomic_set_property() returns early
without updating dm_new_state->scaling:

drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c:amdgpu_dm_conne=
ctor_atomic_set_property() {
    ...
		if (dm_old_state->scaling =3D=3D rmx_type)
			return 0;

		dm_new_state->scaling =3D rmx_type;
    ...
}

amdgpu_dm_atomic_check() then sees dm_old_con_state->scaling !=3D
dm_new_con_state->scaling and sets connectors_changed =3D true, rejecting
non-modeset commits with -EINVAL or forcing a modeset that turns scaling
off.  Assigning dm_new_state->scaling =3D rmx_type unconditionally (or
comparing against dm_new_state->scaling) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-drm-reset-=
state-flag-v14-0-40835a6ec943@kernel.org?part=3D6
