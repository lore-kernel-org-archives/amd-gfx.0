Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0454C606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 17:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pk2oqwcu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 920F810F057;
	Mon, 28 Dec 2026 17:29:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1B35C10F043;
 Mon, 28 Dec 2026 17:29:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D28954428B;
 Mon, 28 Dec 2026 17:29:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86C891F000D9;
 Mon, 28 Dec 2026 17:29:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798478955;
 bh=fdLK66BBgj847jjlS9tx0s3pWhLrzaRv1A1ELsqSeZI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Pk2oqwcuBGVCWaq+KzG+YPY9pdYQxn0G7SGpFc3yQ13ngmX8RF0cU2htXUeDja4oS
 EHpQhtx21dvLZZ4iv6+HOCanw8zB99dVB8N9UumJ0wKLNIsYvJdSRKy/OH4xAZ23GE
 Pf6UpsMVmtkO3DARjHVeojQI14yxrXsR5t+agpulP8ildIAtxwHcrFrwIvnAXIPy2H
 GcZ0Xd9GyBfP+HiN0iGJpKDsRCVtzr5icPw7SEHVppyh+8TThzHTUWOCut6aI4OxU6
 odYLxzx3ZGDgciIA6/qMPhAcLL0pvxKlhdlm+Mk9IttHkFE78nwfZFn7RT85p2tZKn
 KiZm44+qkml3A==
Message-ID: <sashiko-outbox-290668@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 08/13] drm/panel: add connector luminance forwarding
To: =?utf-8?b?TWFyaW8gTGltb25jaWVsbG8gKEFNRCk=?= <superm1@kernel.org>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261228-superm1-backlight-property-v13-8-ad85c77ae277@kernel.org>
References: <20261228-superm1-backlight-property-v13-0-ad85c77ae277@kernel.org>
 <20261228-superm1-backlight-property-v13-8-ad85c77ae277@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 17:29:15 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/panel: unsynchronized sysfs backlight and DRM LUMINANCE
  state
- [Medium] drm/panel: missing backlight event notification in
  drm_panel_set_luminance()
- [Medium] drm/panel: UAF of panel->backlight in
  drm_panel_set_luminance() on unbind
- [Medium] drm/panel: race between drm_panel_set_luminance() and panel
  enable/disable
- [Low] drm/panel: drm_panel_set_luminance() uses internal backlight
  ops_lock
- [Low] drm/panel: unlocked backlight reads in
  drm_panel_attach_luminance_property()
- [Low] drm/panel: negative backlight values wrap in luminance helpers
--

commit 8f68d2177a27139217552e30ef79240ee1fadbea
Author: Mario Limonciello <mario.limonciello@amd.com>

drm/panel: add connector luminance forwarding

This commit adds drm_panel_attach_luminance_property() and
drm_panel_set_luminance() to expose a panel's backlight through the DRM
connector LUMINANCE property and hooks them into panel bridges that
create their own connector.

> diff --git a/drivers/gpu/drm/drm_panel.c b/drivers/gpu/drm/drm_panel.c
> index 26d9378563f5c..2f0079e9080e5 100644
> --- a/drivers/gpu/drm/drm_panel.c
> +++ b/drivers/gpu/drm/drm_panel.c

[ ... ]

> @@ -776,6 +804,82 @@ void drm_panel_disable(struct drm_panel *panel)
>  }
>  EXPORT_SYMBOL(drm_panel_disable);
> =20
> +/**
> + * drm_panel_attach_luminance_property - expose a panel backlight throug=
h DRM
> + * @panel: panel whose backlight is controlled
> + * @connector: connector on which to expose the property
> + *
> + * The backlight class device remains the internal hardware backend. Whe=
n the
> + * luminance UAPI is enabled, userspace controls that backend through th=
e DRM
> + * connector property instead.
> + *
> + * Return: 0 on success or a negative error code
> + */
> +int drm_panel_attach_luminance_property(struct drm_panel *panel,
> +					struct drm_connector *connector)
> +{

[ ... ]

> +	/* The backlight core doesn't clamp a driver seeded brightness */
> +	ret =3D drm_connector_attach_luminance_property(connector, 0,
> +					backlight->props.max_brightness,
> +					min(backlight->props.brightness,
> +					    backlight->props.max_brightness));

[Severity: Low]
Can this read of backlight->props.brightness race with concurrent
updates to the backlight device?

By the time panel_bridge_attach() runs, panel->backlight is already
registered with the backlight class, so backlight_device_set_brightness()
and backlight_device_unregister() can mutate props.brightness or clear
ops under backlight->ops_lock.  Unlike drm_panel_set_luminance(), this
function reads brightness unlocked and never checks backlight->ops,
which can expose a non-functional LUMINANCE property if the backlight
driver already unbound.

[Severity: Low]
Can a negative backlight->props.brightness or max_brightness wrap to a
large unsigned int here?

struct backlight_properties stores both fields as signed int, and
backlight_device_register() copies them without rejecting negative
values (for example, aw99706_dt_parse() reads u32 Device Tree properties
straight into them).  A negative brightness wraps above max_brightness
and makes drm_connector_attach_luminance_property() warn and fail
panel_bridge_attach() with -EINVAL.

If max_brightness itself is negative, the unsigned comparison in
drm_panel_set_luminance() also promotes it above INT_MAX, letting
out-of-range luminance values be written back as negative ints.
Rejecting max_brightness < 0 and using clamp(brightness, 0,
max_brightness) would avoid both cases.

> +	if (!ret)
> +		connector->luminance_backlight.suppress =3D true;

[Severity: High]
Does suppressing the compat backlight device while leaving the hardware
/sys/class/backlight device writable desynchronize DRM LUMINANCE from
sysfs?

drm_panel_attach_luminance_property() seeds LUMINANCE once and sets
luminance_backlight.suppress =3D true, so writes to
/sys/class/backlight/<name>/brightness update backlight->props.brightness
directly without updating connector->state->luminance.  On the next DPMS
cycle, suspend/resume, or modeset, panel_bridge_atomic_enable() and
drm_atomic_helper_commit_luminance_enables() reapply the stale
conn_state->luminance and silently overwrite the sysfs brightness.

In the other direction, DRM keeps reporting the stale cached value, and
an atomic commit requesting that same value is skipped by
drm_atomic_helper_commit_luminance_enables() because old and new
conn_state->luminance match.  The kernel-doc comment on
drm_panel_attach_luminance_property() also states that userspace
controls the backend through the DRM property instead, which contradicts
the live /sys/class/backlight interface.

[ ... ]

> +void drm_panel_set_luminance(struct drm_panel *panel, unsigned int lumin=
ance)
> +{
> +	struct backlight_device *backlight;
> +
> +	if (!panel || !panel->backlight)
> +		return;
> +
> +	backlight =3D panel->backlight;
> +	guard(mutex)(&backlight->ops_lock);

[Severity: Medium]
Can panel->backlight become a dangling pointer here if panel->dev
unbinds while the DRM device still holds a reference to panel->bridge?

drm_panel_remove() moves panel->bridge to the lingering list without
unregistering panel->connector or clearing panel->backlight, while
devm-managed backlights (such as drm_panel_dp_aux_backlight()) drop
their device reference during panel->dev devres release:

CPU0                              CPU1
panel->dev unbind
  drm_panel_remove()
    drm_bridge_remove()
  devm_backlight_device_release()
    backlight_device_unregister()
      kfree(bd)
                                  drm_panel_set_luminance()
                                    guard(mutex)(&backlight->ops_lock)
                                      <-- use-after-free

The !backlight->ops check only handles a separate backlight driver
unbinding while panel->dev still holds a devm_of_find_backlight()
reference, not panel->dev unbinding itself.

[Severity: Low]
Should drm_panel_set_luminance() be acquiring backlight->ops_lock and
inspecting backlight->ops directly?

include/linux/backlight.h documents ops_lock as an internal backlight
core lock that callers outside the backlight core shall not use.
Open-coding the body of backlight_device_set_brightness() here
duplicates max_brightness validation and couples drm_panel to internal
backlight locking; a helper in drivers/video/backlight/backlight.c could
encapsulate the locking and deferred-update behavior instead.

> +	if (!backlight->ops || luminance > backlight->props.max_brightness ||
> +	    backlight->props.brightness =3D=3D luminance)
> +		return;
> +
> +	backlight->props.brightness =3D luminance;
> +	if (panel->enabled)
> +		backlight_update_status(backlight);
> +}

[Severity: Medium]
Can drm_panel_set_luminance() race with drm_panel_disable() or
drm_panel_enable() on panel->enabled and backlight->props?

drm_panel_set_luminance() holds only backlight->ops_lock, while
drm_panel_disable() and drm_panel_enable() hold only
panel->follower_lock.  Callers outside DRM modeset locks, such as
panel_edp_remove() -> panel_edp_shutdown() or the st7703 debugfs
allpixelson_set(), can run concurrently with an atomic luminance commit:

CPU0                              CPU1
drm_panel_disable()
  mutex_lock(&panel->follower_lock)
  backlight_disable(backlight)
  panel->funcs->disable(panel)
                                  drm_panel_set_luminance()
                                    guard(mutex)(&backlight->ops_lock)
                                    backlight->props.brightness =3D lum
                                    if (panel->enabled)  /* still true */
                                      backlight_update_status(backlight)
                                        <-- hardware access mid-disable
  panel->enabled =3D false
  mutex_unlock(&panel->follower_lock)

Because panel->enabled stays true until after panel->funcs->disable(),
backlight_update_status() can issue DP AUX or DSI transfers while the
panel is tearing down.  Similarly, in panel_bridge_atomic_enable(),
releasing backlight->ops_lock before drm_panel_enable() leaves a window
where a concurrent sysfs brightness write overwrites props.brightness
before backlight_enable() turns the panel on.

[Severity: Medium]
Should drm_panel_set_luminance() emit a backlight event notification
when it updates the brightness?

Because luminance_backlight.suppress =3D true leaves
connector->luminance_backlight.dev NULL, the compat notifier in
drm_connector_luminance_backlight_notify() is a no-op.  Updating
backlight->props.brightness and calling backlight_update_status()
directly skips backlight_generate_event(), so userspace polling
/sys/class/backlight/<name>/actual_brightness or listening for
KOBJ_CHANGE uevents is never notified of DRM LUMINANCE changes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-superm1-ba=
cklight-property-v13-0-ad85c77ae277@kernel.org?part=3D8
