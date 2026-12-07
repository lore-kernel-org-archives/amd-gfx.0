Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA93A606A680
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJ9WUOfE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 82A8110E413;
	Mon,  7 Dec 2026 04:34:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 02B4B10E413
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 04:34:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A274343587;
 Mon,  7 Dec 2026 04:34:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76FA31F00A2C;
 Mon,  7 Dec 2026 04:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796618078;
 bh=aDkjYYV/H44zW8ZSvfo3B7kshC1QaMv6+qYMDyAraS4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=PJ9WUOfETnBSNZ5b2EholvzUG0Xz6kibf1CBkEgLpFbrIVKzXDQqW3BTBqAJ5byQD
 o/6ofiq5aoRZo9k0vkid/G2KqbUOOjsGzjMT9kv5iJJ8XdyAMUHNeToQmMSHocW0pl
 6OVRwPRjK0GuFw4LszRB5xVw5/14RRBK/mD+KAvWwAW8jQzcxaL4ovpjeeFVWliKy9
 moShqoTYLruKz294NZJgnFAVmqBvRv+4e2nRaKHrEhCq2GaxKzVHCUDbPaOFLPyM5y
 /rbwSh9c5UilxDjjSQr/E7nRR19PhS+smwnzLfWzcabgGq1ulGct7WX4H71h6BeooJ
 QDaFb/lrvsaWA==
Message-ID: <sashiko-outbox-253267@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amd/display: Request ALLM for game content
To: "Chris Dixon" <chris.dixon.78.burnbridge@gmail.com>,
 amd-gfx@lists.freedesktop.org
In-Reply-To: <20261206195018.2405891-1-chris.dixon.78.burnbridge@gmail.com>
References: <20261206195018.2405891-1-chris.dixon.78.burnbridge@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 04:34:36 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/amd/display: NULL stream deref on content_type change with
  DPMS off
- [Medium] drm/amd/display: missing Game-content ALLM init in
  create_stream_for_sink()
- [Medium] drm/amd/display: stale vrr_params read for ALLM on
  content_type change
- [Medium] drm/amd/display: KUnit test fails after content_type
  mode_changed removal
- [Medium] drm/amd/display: unlocked stream mutation in
  amdgpu_dm_atomic_commit_tail()
--

commit 3ffc3b7d1caaecd890ec8576a66af8c86abe4ee2
Author: Chris Dixon <meischris39@hotmail.com>

drm/amd/display: Request ALLM for game content

This commit requests HDMI ALLM when a connector's content type is set to
Game, and applies content type changes as a stream update instead of
forcing a modeset.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index f3fe64288312b..fd2d9ae3d3b8b 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c

[ ... ]

> @@ -5566,6 +5570,16 @@ static void amdgpu_dm_atomic_commit_tail(struct dr=
m_atomic_commit *state)
>  			stream_update.hdr_static_metadata =3D &hdr_packet;
>  		}
> =20
> +		if (content_type_changed) {
> +			struct dc_stream_state *stream =3D dm_new_crtc_state->stream;
> +
> +			stream->content_type =3D get_output_content_type(new_con_state);

[Severity: High]
Can dm_new_crtc_state->stream be NULL here when the CRTC is DPMS off?

When a CRTC blanks (enable true, active false), dm_update_crtc_state()
releases the stream and sets dm_new_crtc_state->stream =3D NULL while the
connector remains bound.  Because amdgpu_dm_connector_atomic_check() no
longer sets mode_changed on a content_type change, changing content_type
while the CRTC is inactive reaches this loop with
drm_atomic_crtc_needs_modeset() false and dereferences NULL here (and
again in dc_stream_get_status()), causing a kernel Oops.

Checking !dm_new_crtc_state->stream (or !new_crtc_state->active) in the
loop guard would avoid this.

> +			/* ALLM follows the content type; this commit may not flip. */
> +			amdgpu_dm_update_freesync_state_on_stream(dm, dm_new_crtc_state,
> +								  stream, NULL, 0);
> +			stream_update.vsp_infopacket =3D &stream->vsp_infopacket;
> +		}

[Severity: Medium]
Does amdgpu_dm_update_freesync_state_on_stream() read stale vrr_params
here?

acrtc->dm_irq_params.vrr_params is only updated for the current commit
later in amdgpu_dm_atomic_commit_tail() when
amdgpu_dm_update_stream_irq_parameters() runs in the CRTC loop.  If a
non-modeset commit disables VRR and switches content_type from Game to
No Data at the same time without a primary-plane flip, this call sees
the stale active VRR state and programs ALLM_Mode=3D1, leaving ALLM stuck
on until a later flip.

[Severity: Medium]
Is mutating the live dc_stream_state here before acquiring dm->dc_lock
safe against a concurrent nonblocking modeset on another CRTC?

Because content_type changes no longer set mode_changed, a fast
content_type commit on CRTC 0 skips do_aquire_global_lock() and can run
concurrently with a nonblocking modeset on CRTC 1 that shares the same
dc_stream_state pointer:

CPU0 (CRTC 0 content_type)        CPU1 (CRTC 1 nonblocking modeset)
amdgpu_dm_atomic_commit_tail()    amdgpu_dm_commit_streams()
                                    mutex_lock(&dm->dc_lock)
  stream->content_type =3D ...        dc_commit_streams()
  amdgpu_dm_update_freesync_...()     ...
    stream->vsp_infopacket =3D ...        resource_build_info_frame()
                                          set_vendor_info_packet()
                                            read stream->vsp_infopacket
                                              <-- data race
  mutex_lock(&dm->dc_lock)

stream->content_type is written unlocked and the 37-byte infoframes and
allow_freesync are overwritten under event_lock only, so CPU1 can read a
torn infoframe or inconsistent allow_freesync under dm->dc_lock.
Acquiring dm->dc_lock around the mutation, or staging the updated values
in locals passed via stream_update like hdr_changed does, would prevent
the race.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c =
b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> index 1acc2b44c9682..913c6686088fe 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c

[ ... ]

> @@ -2732,12 +2732,14 @@ amdgpu_dm_connector_atomic_check(struct drm_conne=
ctor *conn,
>  		new_crtc_state->mode_changed =3D true;
>  	}
> =20
> +	/*
> +	 * A modeset with unchanged timing keeps the old infoframes, so the
> +	 * content type is sent with a stream update in commit_tail instead.
> +	 */
>  	if (new_con_state->content_type !=3D old_con_state->content_type) {
>  		new_crtc_state =3D drm_atomic_get_crtc_state(state, crtc);
>  		if (IS_ERR(new_crtc_state))
>  			return PTR_ERR(new_crtc_state);
> -
> -		new_crtc_state->mode_changed =3D true;
>  	}

[Severity: Medium]
Should dm_test_conn_atomic_check_content_type_change() in
drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_test.c
be updated alongside this change?

That KUnit test still asserts KUNIT_EXPECT_TRUE(test,
ctx->crtc_state->mode_changed) after changing content_type, so it will
fail whenever CONFIG_DRM_AMD_DC_KUNIT_TEST is run.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c b=
/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c
> index 318b0c5c1dcbd..6c3f096075206 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c

[ ... ]

> @@ -356,7 +357,8 @@ void amdgpu_dm_update_freesync_state_on_stream(
>  		bool sink_allm =3D aconn && aconn->base.display_info.hdmi.allm;
>  		bool allm =3D sink_allm &&
>  			(vrr_params.state =3D=3D VRR_STATE_ACTIVE_VARIABLE ||
> -			 vrr_params.state =3D=3D VRR_STATE_ACTIVE_FIXED);
> +			 vrr_params.state =3D=3D VRR_STATE_ACTIVE_FIXED ||
> +			 new_stream->content_type =3D=3D DISPLAY_CONTENT_TYPE_GAME);
>  		bool allm_changed;
> =20
>  		mod_build_hf_vsif_infopacket(new_stream, &vsp_infopacket, allm, allm);

[Severity: Medium]
Should create_stream_for_sink() also initialize ALLM for Game content?

In drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c,
create_stream_for_sink() unconditionally calls
mod_build_hf_vsif_infopacket(stream, &stream->vsp_infopacket, false,
false).  On an initial CRTC enable, DPMS-on, or resume with content_type
already set to Game and VRR off, amdgpu_dm_atomic_commit_tail() skips
the connector update loop on modesets and amdgpu_dm_commit_planes()
skips amdgpu_dm_update_freesync_state_on_stream() when
old_plane_state->fb is NULL, leaving ALLM off until a later page flip.
Active modesets in Game mode also briefly toggle ALLM off and back on.

Initializing ALLM in create_stream_for_sink() when
aconnector->base.display_info.hdmi.allm and
stream->content_type =3D=3D DISPLAY_CONTENT_TYPE_GAME are true would cover
modesets too.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206195018.2405=
891-1-chris.dixon.78.burnbridge@gmail.com?part=3D1
