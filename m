Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75872606A628
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 19:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Up5XWYmZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 156B910E4FC;
	Mon, 21 Dec 2026 19:12:55 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D7EF510E3E1;
 Mon, 21 Dec 2026 19:12:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 838E940E48;
 Mon, 21 Dec 2026 19:12:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C36B1F000DE;
 Mon, 21 Dec 2026 19:12:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797880368;
 bh=TqJU+fqVxoTHCepKdQXYm71+Ltg8sTwZTJp3ZOM3U44=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Up5XWYmZ6Vj5sqmXTHyAz5JWuP3nJx3yhMcnqZIIGEqyLdD2DTKprLhJOLx0fuKq1
 +0eZUvYJf7vnYhrgxajiHQfbBIe+LW1xrAqb+npeT4Ty00tYITss1sLORPwsYvvz6M
 mgCq6NR/xMU6As9UVH4X+y87wQF1IaeMOmGYPVO+YlByO4+ORi4QnK5K/gUP9ZnzVE
 GQbCbuMkHnu2FVelHoB7IIaG3VoMmMiZhYqIdZW7WEoDuanXyxqy+wAnnwRk74GT4Q
 WDzO23JKvjEhnfvGPI6VtEZHqXLtM8PKf6/3uoO5c3x9QleKxVDi/YJCgA0iDXeW+x
 Xyhd09yuB/7JA==
Message-ID: <sashiko-outbox-282753@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] drm/amd/display: pull colorops into state
 when recreating a plane
To: "Sasha Levin" <sashal@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261221171316.1184659-711-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-711-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 19:12:47 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/amd/display: colorop pull in dm_update_plane_state() breaks
  cursor check
--

commit cec948083510a0608bb9d3754e50ef1956d11126
Author: Harry Wentland <harry.wentland@amd.com>

drm/amd/display: pull colorops into state when recreating a plane

This commit calls drm_atomic_add_affected_colorops() in
dm_update_plane_state() when recreating a plane with an active
color_pipeline, so the plane's colorop states are present in the commit
when fill_dc_plane_attributes() re-derives the DC color pipeline.

Link: https://patch.msgid.link/20260825153539.213495-1-harry.wentland@amd.c=
om

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index 3ca3af44cd7f3..efd50296863e6 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> @@ -6062,6 +6062,19 @@ static int dm_update_plane_state(struct dc *dc,
>  		if (ret)
>  			goto out;
> =20
> +		/*
> +		 * Recreating the plane re-derives its DC color pipeline from the
> +		 * colorop states in this commit. Pull the plane's colorops in so
> +		 * the derivation sees the current pipeline; otherwise every stage
> +		 * silently defaults to bypass (dropping YUV->RGB, shaper, 3D LUT
> +		 * and regamma) when userspace didn't touch color in this commit.
> +		 */
> +		if (new_plane_state->color_pipeline) {
> +			ret =3D drm_atomic_add_affected_colorops(state, plane);
> +			if (ret)
> +				goto out;
> +		}

[Severity: High]
Can pulling colorops into state here break the cursor mode check in
amdgpu_dm_atomic_check()?

amdgpu_dm_atomic_check() calls amdgpu_dm_crtc_get_cursor_mode() both
before and after dm_update_plane_state(). Inside it,
dm_plane_color_pipeline_active() only inspects colorops already attached
to state.

On a non-modeset commit that recreates a full-CRTC unscaled RGB plane
with an active color pipeline and a cursor enabled (such as a zpos
change without colorop properties), the first call misses the colorops
and picks DM_CURSOR_NATIVE_MODE.

dm_update_plane_state() then adds the active colorops to state, so the
post-update check sees DM_CURSOR_OVERLAY_MODE is required and rejects
the valid commit with -EINVAL.

In addition, if userspace bypasses one of two active colorops while
leaving the other untouched, the first call demotes cursor_mode to
DM_CURSOR_NATIVE_MODE and the second returns early, silently committing
a native cursor over an active color pipeline.

Pulling affected colorops into state before the initial
amdgpu_dm_crtc_get_cursor_mode() call would keep both checks consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-711-sashal@kernel.org?part=3D1
