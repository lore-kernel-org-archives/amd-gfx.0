Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5845D606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 18:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onlCErBP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E4C7210E1E0;
	Sun, 27 Dec 2026 18:08:25 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 897C510E1E0;
 Sun, 27 Dec 2026 18:08:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 875166024D;
 Sun, 27 Dec 2026 18:08:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D64E21F000D9;
 Sun, 27 Dec 2026 18:08:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798394898;
 bh=rtg38S6T0VFNRjXS1byCY39JkLJoru3P0nk+rdIlmiU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=onlCErBPiEjoPkr+1jgnfQjUvnRD/LLI/TW7TxzFoT09m0o7WSdhT6F3mess/hg4X
 Zop7BKYszdS2y63c//fuS9Tpn9w5THVhzBHW5HnIvxCQ70UVSWk+gKe1XvDQWjtBU4
 K94dufAL4uNLfFwrWzekJJWhxxgdfJGwQfqtpA8xRwQ13R/SGNVtB45NSite1XBHgC
 C9PFA5iz5aSadVHeGa7ytiMiGLEpFcSX+bFdQw0mU8UQirhYn6EAiH51ZuRr7Q6gO1
 UkVwdbcHKHyrr2pRBjLHzAn0WtLZmhxqDXq9v0oyu8tRs9e1CrxsTuywmc/TkXv4lN
 hnB3fgxD+d3VA==
Message-ID: <sashiko-outbox-289722@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] drm/amd/display: Don't reset planes for CRTC CTM
 and regamma changes
To: "Avishek Sen" <x0rzavi@gmail.com>, amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261225173013.11377-2-x0rzavi@gmail.com>
References: <20261225173013.11377-1-x0rzavi@gmail.com>
 <20261225173013.11377-2-x0rzavi@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 18:08:16 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amd/display: stale PSR-SU/Replay pixels on CRTC color
  fast updates
- [Medium] drm/amd/display: data race on dc_stream_state color fields in
  setup_commit
--

commit 7d2884cda470501ff7afa1edb8ed2477180bc852
Author: Avishek Sen <x0rzavi@gmail.com>

drm/amd/display: Don't reset planes for CRTC CTM and regamma changes

This commit changes should_reset_plane() so that CRTC CTM and non-legacy
regamma updates no longer force plane recreation, allowing them to take
the fast update path instead of full validation.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index ba140812fe7a4..a45b0e3d674e3 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c

[ ... ]

> @@ -6179,8 +6185,14 @@ STATIC_IFN_KUNIT bool should_reset_plane(struct dr=
m_atomic_commit *state,
>  		return true;
>  	}
> =20
> -	/* CRTC Degamma changes currently require us to recreate planes. */
> -	if (new_crtc_state->color_mgmt_changed)
> +	/*
> +	 * Only CRTC degamma, and the sRGB degamma implied by a legacy-size
> +	 * gamma LUT, are applied on the DC plane. CRTC CTM and regamma live
> +	 * on the stream and are programmed through the fast update path.
> +	 */
> +	if (new_crtc_state->color_mgmt_changed &&
> +	    (old_crtc_state->degamma_lut !=3D new_crtc_state->degamma_lut ||
> +	     is_legacy_gamma(old_crtc_state) !=3D is_legacy_gamma(new_crtc_stat=
e)))
>  		return true;

[Severity: Medium]
Can this leave stale pixels on eDP panels with PSR-SU or Panel Replay
enabled when a CRTC CTM or regamma update takes the fast path?

Previously, resetting planes ran amdgpu_dm_commit_streams() ->
amdgpu_dm_mod_power_update_streams(), disabling PSR-SU and Panel Replay
before programming hardware.  On the fast path, amdgpu_dm_commit_planes()
only calls dm_hold_self_refresh() for abm_level, so self-refresh stays on.

Because fill_dc_dirty_rects() does not check color_mgmt_changed, an MPO
commit with an unchanged framebuffer and no damage clips sends
dirty_rect_count =3D 0 (and partial FB_DAMAGE_CLIPS under Panel Replay only
refresh those regions), leaving stale pixels on screen until a full update.

Forcing a full-frame update in fill_dc_dirty_rects() or holding
self-refresh off in amdgpu_dm_commit_planes() when color_mgmt_changed is
set would avoid this.

[Severity: Medium]
Does skipping plane reset here introduce a data race on the shared
dc_stream_state color fields between amdgpu_dm_atomic_setup_commit() and
an in-flight commit_work?

Previously, resetting planes set needs_dc_state_realloc, so
amdgpu_dm_atomic_check() ran do_aquire_global_lock() and waited for
pending hw_done and flip_done completions.  Consecutive non-modeset
commits share the same dc_stream_state via amdgpu_dm_crtc_duplicate_state().

Without that wait, a blocking commit (where stall_checks() does not wait
on the preceding commit) enters setup_commit before
drm_atomic_helper_swap_state() waits on the prior hw_done:

CPU0 (commit_work)                CPU1 (ioctl)
amdgpu_dm_commit_planes()
  mutex_lock(&dm->dc_lock)
                                  drm_atomic_helper_commit()
                                    drm_atomic_helper_setup_commit()
                                      amdgpu_dm_atomic_setup_commit()
                                        amdgpu_dm_update_crtc_color_mgmt()
                                          writes stream->out_transfer_func
  update_planes_and_stream_...()
    reads stream->out_transfer_func  <-- data race
  mutex_unlock(&dm->dc_lock)
                                    drm_atomic_helper_swap_state()
                                      wait_for_completion(...->hw_done)

CPU1 holds modeset locks while CPU0 holds dm->dc_lock, so
amdgpu_dm_update_crtc_color_mgmt() overwrites out_transfer_func,
gamut_remap_matrix, and csc_color_matrix while DC reads them.  This can
cause torn LUT or CTM reads during hardware programming and KCSAN reports.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225173013.1137=
7-1-x0rzavi@gmail.com?part=3D1
