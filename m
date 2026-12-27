Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2039E606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 17:10:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYwIBmHp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B4BAA10E9CC;
	Sun, 27 Dec 2026 17:10:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 50B7F10E9CC;
 Sun, 27 Dec 2026 17:10:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7AFBF6060F;
 Sun, 27 Dec 2026 17:10:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18A901F000D9;
 Sun, 27 Dec 2026 17:10:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798391426;
 bh=fw+5upolW98bLTEl2dsYUo9wm9gurT9aBtTzlykANeI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NYwIBmHptUnoTSJDfnM3a5Lm5YXMUglnJJ8z/nAj6KH+WA3qM07MLxo4oRAqombJ8
 I7kQVHOj7OYVpRNc+C0PXuSLGALeQxU7rqRgvLDWKTgUrR5fAP7qJ/0XSvUJWSW2oU
 vtfm2OioD7QTTMLRRKoE0EX8Gfp8Gg2x47eaylk3CDw/u7zBUJLbC//JffPntd4iJf
 i7rQWb4JH+JFI9s56RVecx5T4K+7SAJlIQHWnSWacHEyQDX0z3vAyRdB+fYz+a6vb8
 xWcGXZcg85pOslwSGOTaZYTDXd/SUvJ27cbAFXTyKdW1JnqL6UzWiXpIgKTbra9B9M
 jIW/QYnBhtSew==
Message-ID: <sashiko-outbox-289687@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amd/display: Keep the cursor out of an unchanged
 color pipeline
To: "Dmitry Bakhmatov" <desmitry@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261227-amdgpu-cursor-pipeline-v1-1-e45424d17117@gmail.com>
References: <20261227-amdgpu-cursor-pipeline-v1-1-e45424d17117@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 17:10:25 +0000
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
- [Medium] drm/amd/display: amdgpu_dm_crtc_get_cursor_mode() misses
  pipeline transitions
- [Medium] drm/amd/display: per-frame colorop allocation in cursor mode
  check
--

commit 9f0cddd6e2e15c81150ed7722db77994ce481c44
Author: Dmitry Bakhmatov <desmitry@gmail.com>

drm/amd/display: Keep the cursor out of an unchanged color pipeline

This commit calls drm_atomic_add_affected_colorops() in
amdgpu_dm_crtc_get_cursor_mode() for planes with a color pipeline so
dm_plane_color_pipeline_active() can see unchanged colorops when selecting
native or overlay cursor mode.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_cursor.c b/d=
rivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_cursor.c
> index 7c66aef3c89cc..adc2a52e63a1d 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_cursor.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_cursor.c
> @@ -403,6 +403,22 @@ int amdgpu_dm_crtc_get_cursor_mode(struct amdgpu_dev=
ice *adev,
>  	if (!cursor_state->fb)
>  		return 0;
> =20
> +	/* A commit only contains the colorops that userspace has touched. Add =
the
> +	 * others, or a pipeline that has been active before looks inactive and=
 a
> +	 * native cursor goes through it.
> +	 */
> +	for_each_new_plane_in_state(state, plane, plane_state, i) {
> +		int ret;
> +
> +		if ((drm_plane_mask(plane) & crtc_state->plane_mask) =3D=3D 0 ||
> +		    !plane_state->color_pipeline)
> +			continue;
> +
> +		ret =3D drm_atomic_add_affected_colorops(state, plane);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Does placing this loop after the change-detection loop miss COLOR_PIPELINE
attach and detach transitions?

Earlier in amdgpu_dm_crtc_get_cursor_mode(), the change-detection loop calls
dm_plane_color_pipeline_active() for old and new states and returns early
when consider_mode_change and crtc_state->zpos_changed are both false.

When userspace attaches a previously configured COLOR_PIPELINE whose colorop
already has bypass =3D=3D false without touching colorop properties,
drm_atomic_plane_set_property() does not add the colorops to state.  The
first amdgpu_dm_crtc_get_cursor_mode() call therefore returns early.

After dm_update_plane_state() adds the colorops, both old and new colorop
states have bypass =3D=3D false, and dm_plane_color_pipeline_active() ignor=
es
plane_state->color_pipeline, so the second call in amdgpu_dm_atomic_check()
also returns early.

That leaves the cursor in DM_CURSOR_NATIVE_MODE going through the active
pipeline with wrong colors, while detaching a pipeline leaves it stuck in
DM_CURSOR_OVERLAY_MODE.

Walking plane_state->color_pipeline via colorop->next inside
dm_plane_color_pipeline_active(), falling back to colorop->state under
plane->mutex when a colorop is not in state, would handle both cases.

[Severity: Medium]
Is it necessary to duplicate every colorop state on each plane move?

drm_atomic_add_affected_colorops() linearly scans the device-wide
colorop_list per plane and allocates a new drm_colorop_state via
kmalloc_obj() while taking blob references for every matching colorop.

On position-only moves of a non-cursor plane while a cursor is visible,
consider_mode_change is set and this loop runs on every frame even though
should_reset_plane() is false and dm_update_plane_state() does not touch
colorops.

When native cursor mode is kept, the second amdgpu_dm_crtc_get_cursor_mode()
call in amdgpu_dm_atomic_check() repeats the device-wide list scan.  On DCN
4.0.1, 4.2.0, 4.2.1, and 6.0.0, skip_fmt_scale_restrictions skips
dm_plane_color_pipeline_active() altogether, so the allocations are unused.

Since plane->mutex is already held for planes in state and protects
colorop->state, a read-only walk along plane_state->color_pipeline in
dm_plane_color_pipeline_active() would avoid the per-frame allocations and
list scans.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-amdgpu-cur=
sor-pipeline-v1-1-e45424d17117@gmail.com?part=3D1
