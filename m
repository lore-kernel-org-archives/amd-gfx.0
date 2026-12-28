Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5555D606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 17:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=el1KiSDI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E118410F08C;
	Mon, 28 Dec 2026 17:37:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF02610F094;
 Mon, 28 Dec 2026 17:37:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 49530601CF;
 Mon, 28 Dec 2026 17:37:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C12FD1F000D9;
 Mon, 28 Dec 2026 17:37:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798479442;
 bh=HzW2lVD0bhHD0Jt/aNhihP22u/Jyc42Y2AL/CS+WQDs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=el1KiSDIDAm4EhqIHNaRaicTh82lziJLkWysYCV6T9zBHtVJqLAmtzHjdimwUduBd
 W6E+MNPSZtZ1XbudC/xNykzSd6Abt/gGgkvpXtf3DKrmDrCgl5/PQ/Rsa27aCKATVx
 nVyAzVI8l3uFpsqc6wW12mapbVwTtc0NPDF3gPsHtmLkwW0MMkfnknMQTW9s24OXGR
 aV/i5DmFhNzeKt7r8IXpcZW84x3lh8ChBqOMc4JtaiNTIQtskvVZZm3LVY5HxcNYDG
 dXj98dGeiqaEsSD7t0aArZRrnLvgtbGQEqoMwf66pC6DHvyZ3ab2UPqWRhKog/F3i9
 e4lk+2Z2CBUNQ==
Message-ID: <sashiko-outbox-290676@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 11/13] drm/gud: add connector luminance support
To: =?utf-8?b?TWFyaW8gTGltb25jaWVsbG8gKEFNRCk=?= <superm1@kernel.org>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261228-superm1-backlight-property-v13-11-ad85c77ae277@kernel.org>
References: <20261228-superm1-backlight-property-v13-0-ad85c77ae277@kernel.org>
 <20261228-superm1-backlight-property-v13-11-ad85c77ae277@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 17:37:21 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/gud: UAF in gud_find_active_connector_state() without
  connection_mutex
--

commit 58ffe934a9bb00ed8c4a16cd22d75abbe23f23a0
Author: Mario Limonciello <mario.limonciello@amd.com>

drm/gud: add connector luminance support

This commit exposes GUD display brightness through the connector LUMINANCE
property when CONFIG_DRM_LUMINANCE is enabled, serializing state check and
commit transfers under state_lock and resending the display state from
gud_crtc_atomic_enable() and gud_connector_set_luminance().

> diff --git a/drivers/gpu/drm/gud/gud_pipe.c b/drivers/gpu/drm/gud/gud_pip=
e.c
> index 5aa5ac2f37274..d4f5b14a194c1 100644
> --- a/drivers/gpu/drm/gud/gud_pipe.c
> +++ b/drivers/gpu/drm/gud/gud_pipe.c

[ ... ]

> +static const struct drm_connector_state *
> +gud_find_active_connector_state(struct drm_device *drm,
> +				struct drm_atomic_commit *state)
> +{
> +	struct drm_connector_state *connector_state;
> +	struct drm_connector *connector;
> +	struct drm_connector_list_iter conn_iter;
> +	unsigned int i;
> +
> +	for_each_new_connector_in_state(state, connector, connector_state, i) {
> +		if (connector_state->crtc)
> +			return connector_state;
> +	}
> +
> +	/*
> +	 * DRM_IOCTL_MODE_OBJ_SETPROPERTY on the rotation property will not have
> +	 * the connector included in the state.
> +	 */
> +	connector_state =3D NULL;
> +	drm_connector_list_iter_begin(drm, &conn_iter);
> +	drm_for_each_connector_iter(connector, &conn_iter) {
> +		if (connector->state->crtc) {
> +			connector_state =3D connector->state;
> +			break;
> +		}
> +	}
> +	drm_connector_list_iter_end(&conn_iter);
> +
> +	return connector_state;
> +}

[ ... ]

>  void gud_crtc_atomic_enable(struct drm_crtc *crtc,
>  			    struct drm_atomic_commit *state)
>  {
>  	struct drm_device *drm =3D crtc->dev;
>  	struct gud_device *gdrm =3D to_gud_device(drm);
> +	struct drm_crtc_state *crtc_state =3D drm_atomic_get_new_crtc_state(sta=
te, crtc);
> +	struct drm_plane_state *plane_state =3D gdrm->plane.state;
> +	const struct drm_connector_state *connector_state;
>  	int idx;
> =20
>  	if (!drm_dev_enter(drm, &idx))
>  		return;
> =20
> +	connector_state =3D gud_find_active_connector_state(drm, state);

[Severity: High]
Can gud_find_active_connector_state() trigger a use-after-free on
connector->state when called from gud_crtc_atomic_enable()?

gud_mode_config_funcs.atomic_check uses drm_atomic_helper_check(), so
setting mode_changed in gud_plane_atomic_check() on a rotation or format
change leaves connectors out of the atomic state.  gud_crtc_atomic_enable()
then walks connector_list without drm->mode_config.connection_mutex.

drm_connector_list_iter pins struct drm_connector, not connector->state.
On a multi-connector device with a detached connector before the active
one, a concurrent commit on that detached connector (such as a LUMINANCE
update from drm_connector_luminance_bl_work()) does not lock gdrm->crtc.

That commit can swap and free connector->state while a nonblocking
modeset is dereferencing it:

CPU0 (nonblocking modeset)        CPU1 (detached connector commit)
gud_crtc_atomic_enable()
  gud_find_active_connector_state()
    drm_for_each_connector_iter()
      /* reads connector->state */
                                  drm_atomic_get_connector_state()
                                    /* crtc =3D=3D NULL, no crtc lock */
                                  drm_atomic_helper_swap_state()
                                  drm_atomic_commit_put()
                                    kfree(old_conn_state)
      connector->state->crtc      <-- use-after-free

Using a custom atomic_check that re-runs drm_atomic_helper_check_modeset()
after drm_atomic_helper_check_planes() would keep affected connectors in
the atomic state and avoid the unlocked fallback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-superm1-ba=
cklight-property-v13-0-ad85c77ae277@kernel.org?part=3D11
