Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95265606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 17:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4YDltST
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3609510F0C0;
	Mon, 28 Dec 2026 17:39:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 29A8B10F0C1;
 Mon, 28 Dec 2026 17:38:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C3E2443AE3;
 Mon, 28 Dec 2026 17:38:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 721DB1F000DA;
 Mon, 28 Dec 2026 17:38:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798479535;
 bh=rjgFAEpdVZL+cOZA/c60PxV76mz4wJ8LjByTuQDONGc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=L4YDltSTCoa4qaZNhfRUpVt2VhAWwqtCSBhVYm/tGV9WrVYXn4Hsj548mxzsudYJw
 sNYpyfIfFszFaLuk0gz0gVBqTu9mfcFod5fVGQUhG62JrbXddsH5/n1hlubunpum/S
 emL+T6UX+MXmsKYSbWC2wKoU46btGNrG9/OiLnoXXzZYeSCd6USsUDfekdgRXbOHHT
 ruBXv9mCBAOEKBZU9qb3ylP1Jp0KFs8ndwrvn1mwD6yZS4L8hqDflUnJG1uz1pm1+B
 W6ZjD9MFCwL+/N70eMZCBSE3FssNduMkX9Vl1zeg3bLNP5w2IgyFe8hQzg45cKTBEj
 T4jKGjIhIK26A==
Message-ID: <sashiko-outbox-290679@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 10/13] drm/nouveau: add connector luminance support
To: =?utf-8?b?TWFyaW8gTGltb25jaWVsbG8gKEFNRCk=?= <superm1@kernel.org>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261228-superm1-backlight-property-v13-10-ad85c77ae277@kernel.org>
References: <20261228-superm1-backlight-property-v13-0-ad85c77ae277@kernel.org>
 <20261228-superm1-backlight-property-v13-10-ad85c77ae277@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 17:38:55 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/nouveau: nouveau_backlight_disable_luminance() zeroes PWM
  brightness
- [Medium] drm/nouveau: missing mode_config.mutex in
  nouveau_backlight_luminance_init()
- [Low] drm/nouveau: duplicate DPCD backlight AUX writes on eDP modesets
--

commit 70b90c56b1ac6a72f39775b708e125298aebcfb0
Author: Mario Limonciello <mario.limonciello@amd.com>

drm/nouveau: add connector luminance support

This commit exposes Nouveau panel brightness through the connector
LUMINANCE property when DRM_LUMINANCE and atomic modesetting are enabled,
probing the backlight before drm_dev_register() and invoking the luminance
helpers from nv50_disp_atomic_commit_tail().

> diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/no=
uveau/dispnv50/disp.c
> index 98a5188f65234..54d03d684e4a5 100644
> --- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
> +++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c

[ ... ]

> @@ -2199,6 +2205,7 @@ nv50_disp_atomic_commit_tail(struct drm_atomic_comm=
it *state)
>  	drm_dp_mst_atomic_wait_for_dependencies(state);
>  	drm_atomic_helper_update_legacy_modeset_state(dev, state);
>  	drm_atomic_helper_calc_timestamping_constants(state);
> +	drm_atomic_helper_commit_luminance_disables(state);
> =20
>  	if (atom->lock_core)
>  		mutex_lock(&disp->mutex);
> @@ -2381,6 +2388,8 @@ nv50_disp_atomic_commit_tail(struct drm_atomic_comm=
it *state)
>  	if (atom->lock_core)
>  		mutex_unlock(&disp->mutex);
> =20
> +	drm_atomic_helper_commit_luminance_enables(state);
> +
>  	list_for_each_entry_safe(outp, outt, &atom->outp, head) {
>  		list_del(&outp->head);
>  		kfree(outp);

[Severity: Low]
Do these calls duplicate DPCD backlight AUX transactions on eDP modesets?

On disable, drm_atomic_helper_commit_luminance_disables() calls
drm_edp_backlight_disable() via nouveau_backlight_disable_luminance(),
and nv50_sor_atomic_disable() then calls drm_edp_backlight_disable() a
second time whenever backlight->uses_dpcd is set.

On enable, nv50_sor_atomic_enable() calls drm_edp_backlight_enable()
(which already writes the brightness level via
drm_edp_backlight_set_level()), and
drm_atomic_helper_commit_luminance_enables() then calls
drm_edp_backlight_set_level() again because
drm_atomic_crtc_needs_modeset() is true.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_backlight.c b/drivers/gpu/dr=
m/nouveau/nouveau_backlight.c
> index da1ee24a2531d..b3d5289b2abe8 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_backlight.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_backlight.c

[ ... ]

> +void
> +nouveau_backlight_disable_luminance(const struct drm_connector_state *co=
nn_state)
> +{
> +	struct nouveau_connector *nv_connector =3D nouveau_connector(conn_state=
->connector);
> +	struct nouveau_backlight *bl =3D nv_connector->backlight;
> +
> +	if (!bl)
> +		return;
> +
> +	if (bl->uses_dpcd)
> +		drm_edp_backlight_disable(&nv_connector->aux, &bl->edp_info);
> +	else
> +		nvif_outp_bl_set(&bl->encoder->outp, 0);
> +}

[Severity: Medium]
Does zeroing the hardware PWM register here leave the panel dark after a
driver reload?

During module unload, nouveau_backlight_fini() keeps nv_conn->backlight
alive across nouveau_display_fini() -> drm_atomic_helper_shutdown(), so
this writes 0 into the hardware PWM register via nvif_outp_bl_set().

When nouveau loads again without firmware reinitializing the register,
nv50_backlight_init() reads 0 from nvif_outp_bl_get() and seeds the
LUMINANCE property at 0, leaving the internal panel dark until userspace
raises brightness.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c b/drivers/gpu/drm/nouv=
eau/nouveau_drm.c
> index 30311688618cc..234bd4f539c62 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_drm.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
> @@ -678,6 +678,10 @@ nouveau_drm_device_init(struct nouveau_drm *drm)
>  		ret =3D nouveau_display_init(dev, false, false);
>  		if (ret)
>  			goto fail_dispinit;
> +
> +		ret =3D nouveau_backlight_luminance_init(dev);
> +		if (ret)
> +			goto fail_backlight;
>  	}

[Severity: Medium]
Can nouveau_backlight_luminance_init() race with HPD work on
connector->base.properties and connector->status?

nouveau_display_init() enables HPD/IRQ events and connector polling before
nouveau_backlight_luminance_init() runs, and
nouveau_backlight_luminance_init() does not hold dev->mode_config.mutex:

CPU0 (probe)                        CPU1 (hpd_work)
nouveau_display_init()
  nvif_event_allow(&conn->hpd)
nouveau_backlight_luminance_init()
  nouveau_backlight_create()
    nv50_backlight_init()
      drm_helper_probe_detect()
                                    nouveau_display_hpd_work()
                                      mutex_lock(&mode_config.mutex)
                                      drm_helper_probe_detect()
                                        ...
                                        drm_object_property_set_value()
    drm_object_attach_property()          reads obj->properties->count
      obj->properties->count++          <-- data race

drm_helper_probe_detect() also reads connector->status and updates
connector->epoch_counter under connection_mutex alone, racing with
nouveau_display_hpd_work() reading and writing those fields under
dev->mode_config.mutex.

Holding dev->mode_config.mutex around nouveau_backlight_luminance_init()
would serialize both property attachment and connector probing with the
HPD and poll workers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-superm1-ba=
cklight-property-v13-0-ad85c77ae277@kernel.org?part=3D10
