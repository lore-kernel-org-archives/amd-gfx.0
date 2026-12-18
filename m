Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3ECA606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 10:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0tWUzkC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 47E1C11354E;
	Fri, 18 Dec 2026 10:10:20 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 54A7111354E;
 Fri, 18 Dec 2026 10:10:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A7D0062451;
 Fri, 18 Dec 2026 10:10:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41C621F000DC;
 Fri, 18 Dec 2026 10:10:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797588613;
 bh=xkH4+QkBBzSd+EF+uJINtYbiOYdQNWvdn700honhZPY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=P0tWUzkCGYJYLV3xEkheOyzKL7pn46XILHx5KVFVkNBiGnl+rLx5ej0Nd6Lnm6oJM
 EuYUahy7FoSicP+Ipi9AHAS3Xjvy78gqv0wkOptCmjz9LHde0v/DmPpsnMkPegOpEQ
 FCiO+znjqgxhP2GeQJsqhCp3pfjZvZh7AvZjCmeitTdPHsDNuqX48U5XIp5u/9t6Xo
 hQrrNP3mZsMFhKWrtsx2vqONWtPBAVnHvNpTFJZ01f36b1z1BPJKrXTORWOw5RHI7t
 brfKMHwA29tPpz9YH4bY1fiox45EtJ+ndaPViuBnAf4w//WY9BD3HCN37KP3B6CYl2
 aeYdq6SydMxbw==
Message-ID: <sashiko-outbox-277270@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 5/9] drm/amd/display: Take over the current stream
 and dc_state
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218-drm-reset-state-flag-v15-5-3e176d137240@kernel.org>
References: <20261218-drm-reset-state-flag-v15-0-3e176d137240@kernel.org>
 <20261218-drm-reset-state-flag-v15-5-3e176d137240@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 10:10:12 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] drm/amd/display: amdgpu_dm_atomic_check() clobbers S3 resume
  state
- [High] drm/amd/display: NULL stream deref on DPMS-off reset commit
- [High] drm/amd/display: missing abm_level carryover causes NULL stream
  deref
- [Medium] drm/amd/display: amdgpu_dm_atomic_check() drops connector
  update_hdcp
- [Medium] drm/amd/display: amdgpu_dm_atomic_check() drops sysfs eDP
  abm_level
- [Low] drm/amd/display: commit message omits added runtime state copies
- [Low] drm/amd/display: amdgpu_dm_atomic_check() drops CRTC
  vrr_infopacket
- [Low] drm/amd/display: regamma_tf reset leaves color_mgmt_changed
  false
--

commit 73688794f67cd65c4c0838174a0515fccc8c14c7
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
fields being copied?

The subject and body only describe taking over stream and dc_state when
NULL, while the diff also unconditionally copies mpo_requested,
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

[Severity: High]
Can omitting abm_level here cause a NULL pointer dereference on a DPMS-off
eDP CRTC?

When an eDP CRTC is put into DPMS-off (enable =3D true, active =3D false), =
its
committed state has stream =3D=3D NULL and a non-zero abm_level.  A subsequ=
ent
DRM_MODE_ATOMIC_RESET commit keeping that DPMS-off state leaves
dm_new_crtc_state->abm_level zeroed, and dm_update_crtc_state() returns
early for inactive CRTCs without updating it.

In amdgpu_dm_atomic_commit_tail(), the non-modeset path then sees
abm_changed as true and dereferences dm_new_crtc_state->stream->abm_level
while stream is NULL.

[Severity: High]
Does amdgpu_dm_connector_atomic_create_state() make this abm_level mismatch
reachable by default on eDP panels?

Because amdgpu_dm_connector_atomic_create_state() initializes eDP
connector abm_level to ABM_LEVEL_IMMEDIATE_DISABLE (255), a
DRM_MODE_ATOMIC_RESET commit keeps connector abm_level unchanged and
leaves connectors_changed false, while dm_new_crtc_state->abm_level is 0.
Carrying over dm_old_crtc_state->abm_level for created states avoids
dereferencing a NULL dm_new_crtc_state->stream in
amdgpu_dm_atomic_commit_tail().

[Severity: Low]
Should this loop also carry over vrr_infopacket from dm_old_crtc_state?

amdgpu_dm_crtc_duplicate_state() copies vrr_infopacket, while a created
state leaves it zeroed.  On a VRR-active CRTC, the memcmp() in
amdgpu_dm_update_freesync_state_on_stream() then spuriously sets
freesync_vrr_info_changed and forces a redundant infoframe stream update
in amdgpu_dm_commit_planes().

[Severity: Low]
Can resetting regamma_tf through drm_atomic_commit_fill_with_defaults()
leave new_crtc_state->color_mgmt_changed false under AMD_PRIVATE_COLOR?

drm_atomic_commit_fill_with_defaults() only compares standard color
properties, and amdgpu_dm_atomic_crtc_set_property() compares against the
created state's already-zeroed regamma_tf.  Without a modeset,
amdgpu_dm_commit_planes() then skips submitting
stream_update.out_transfer_func, leaving the stale regamma transfer
function in hardware.

Propagating (dm_old_crtc_state->regamma_tf !=3D dm_new_crtc_state->regamma_=
tf)
into new_crtc_state->color_mgmt_changed here would keep hardware in sync.

> +	/*
> +	 * The same goes for the connector state: the FreeSync capability
> +	 * comes from the sink EDID, and the MST allocation is only
> +	 * recomputed by dm_encoder_helper_atomic_check() when the connector
> +	 * or the mode changed. Both are carried over by
> +	 * amdgpu_dm_connector_atomic_duplicate_state(), but zeroed in a
> +	 * created state.
> +	 */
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
Will these unconditional copies in the CRTC and connector loops clobber
saved pre-suspend state during S3 resume?

dm_destroy_cached_state() -> drm_atomic_helper_resume() calls
drm_mode_config_reset() before drm_atomic_helper_commit_duplicated_state(),
so old_state is a freshly zeroed state while new_state holds the saved
pre-suspend state with state->duplicated set.

Overwriting dm_new_con_state->pbn and vcpi_slots with 0 causes
dm_encoder_helper_atomic_check() (which skips PBN recalculation when
state->duplicated is true) to pass pbn =3D=3D 0 to
drm_dp_atomic_find_time_slots(), breaking DP MST resume on non-DSC sinks.
Overwriting freesync_capable and freesync_config also disables
FreeSync/VRR and FreeSync Video Mode after resume since connector
detection ran before drm_mode_config_reset().

Skipping these runtime-field copies for state->duplicated commits would
avoid this regression.

[Severity: Medium]
Does omitting update_hdcp here drop pending HDCP re-authentication on a
created connector state?

handle_hpd_irq_helper() sets update_hdcp on connector->state after
hdcp_reset_display() so the next commit restarts HDCP.  Because
amdgpu_dm_connector_atomic_create_state() leaves update_hdcp false, a
non-modeset DRM_MODE_ATOMIC_RESET commit with Content Protection set to
DESIRED causes is_content_protection_different() to skip re-authentication
and lose the flag after state swap.

[Severity: Medium]
Does this connector loop drop a sysfs-configured eDP abm_level?

When the abm level property is at ABM_SYSFS_CONTROL
(!abm_sysfs_forbidden), panel_power_savings_store() writes the active
level into connector->state->abm_level, while
amdgpu_dm_connector_atomic_create_state() resets it to
ABM_LEVEL_IMMEDIATE_DISABLE.  The check below then sees abm_level changed
and sets new_crtc_state->connectors_changed =3D true, rejecting commits
without DRM_MODE_ATOMIC_ALLOW_MODESET or forcing a spurious eDP modeset
that wipes the sysfs setting.

Carrying over dm_old_con_state->abm_level when
!dm_new_con_state->abm_sysfs_forbidden would preserve it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-reset-=
state-flag-v15-0-3e176d137240@kernel.org?part=3D5
