Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 287D1606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 17:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E+1VQSKX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B1C2210F033;
	Mon, 28 Dec 2026 17:28:06 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E790210EFF2;
 Mon, 28 Dec 2026 17:27:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BFA7A6021E;
 Mon, 28 Dec 2026 17:27:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 432E31F000DA;
 Mon, 28 Dec 2026 17:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798478878;
 bh=1rvXv10PB+c6NlYio5IALfbkFCzwFE9ArTiwssQjRZ0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=E+1VQSKXZ+igplbvnA7FUmN4DUsCxpJ/YP2/3KXdeu3tlxALLkYcRCszcS4FhA/+m
 iEdZvtu/R3lSgEn+PC8TdvW/M6O1pIpGFrZcn6G4LQd07pCO3hhXlXpJW4n6Zn2lD2
 q/ciMySPoF/oLuzBPScvMAe/MXgjfEDU8KC7WC8ZHixd1bkx1ZaHH48XVzandvOlYS
 eFplFGNy1r0TYNVl6aNNDmZZ5B7eqOYR9PxxWXXdqgOKNP+LHivVN5Wd2fBtra9TtJ
 0+4auuPDpBH3VPzmw1U/Xf7AYABCR+tTuYjiIi15kJExmzwxT6XBD/IYFWYQBJxnY+
 OSXcPckMZ6Mrg==
Message-ID: <sashiko-outbox-290666@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 06/13] drm/i915/display: add luminance property support
To: =?utf-8?b?TWFyaW8gTGltb25jaWVsbG8gKEFNRCk=?= <superm1@kernel.org>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261228-superm1-backlight-property-v13-6-ad85c77ae277@kernel.org>
References: <20261228-superm1-backlight-property-v13-0-ad85c77ae277@kernel.org>
 <20261228-superm1-backlight-property-v13-6-ad85c77ae277@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 17:27:57 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915: intel_backlight_set_luminance() omits PPS backlight
  power off at 0
- [Medium] drm/i915/display: blocking CRTC commit and vblank wait on
  luminance updates
--

commit 56a82d75bc4dd255f502f4d58ceaf08509c77d3f
Author: Mario Limonciello <mario.limonciello@amd.com>

drm/i915/display: add luminance property support

This commit exposes the DRM LUMINANCE connector property for eDP, LVDS, and
DSI panels when CONFIG_DRM_LUMINANCE is enabled, skipping native backlight
class registration when attached.  It wires connector helper callbacks to
Intel backlight scaling and applies luminance updates after modeset enables.

> diff --git a/drivers/gpu/drm/i915/display/intel_backlight.c b/drivers/gpu=
/drm/i915/display/intel_backlight.c
> index b128896cb1c2d..f9e84d17d3fb0 100644
> --- a/drivers/gpu/drm/i915/display/intel_backlight.c
> +++ b/drivers/gpu/drm/i915/display/intel_backlight.c

[ ... ]

> @@ -1712,6 +1739,33 @@ int intel_backlight_setup(struct intel_connector *=
connector, enum pipe pipe)
>  	return 0;
>  }
> =20
> +void intel_backlight_set_luminance(const struct drm_connector_state *con=
n_state)
> +{
> +	struct intel_connector *connector =3D
> +		to_intel_connector(conn_state->connector);
> +	struct intel_display *display =3D to_intel_display(connector);
> +	struct intel_panel *panel =3D &connector->panel;
> +	u32 hw_level;
> +
> +	if (!panel->backlight.present)
> +		return;
> +
> +	guard(mutex)(&display->backlight.lock);
> +
> +	/*
> +	 * Nothing to do if __intel_backlight_enable() already programmed this
> +	 * level as part of a modeset enable.
> +	 */
> +	hw_level =3D scale_user_to_hw(connector, conn_state->luminance,
> +				    panel->backlight.max);
> +	if (hw_level =3D=3D panel->backlight.level)
> +		return;
> +
> +	panel->backlight.level =3D hw_level;
> +	if (panel->backlight.enabled)
> +		intel_panel_actually_set_backlight(conn_state, hw_level);
> +}

[Severity: Medium]
Does intel_backlight_set_luminance() leave EDP_BLC_ENABLE asserted on
non-DPCD eDP panels when luminance is set to 0?

For PWM eDP panels, intel_backlight_device_update_status() calls
panel->backlight.power() (intel_pps_backlight_power()) outside
display->backlight.lock so brightness 0 clears EDP_BLC_ENABLE.  Here,
luminance 0 scales to panel->backlight.min and leaves the backlight on.

During a modeset enable with luminance 0, intel_edp_backlight_on() also
asserts EDP_BLC_ENABLE and the hw_level =3D=3D panel->backlight.level return
skips powering it off.  Calling panel->backlight.power() after releasing
display->backlight.lock and outside that early return would fix both.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/d=
rm/i915/display/intel_display.c
> index f79caeb5a82ec..bf2968c161fad 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -7703,6 +7703,8 @@ static void intel_atomic_commit_tail(struct intel_a=
tomic_state *state)
>  	/* Now enable the clocks, plane, pipe, and connectors that we set up. */
>  	display->modeset.funcs->commit_modeset_enables(state);
> =20
> +	drm_atomic_helper_commit_luminance_enables(&state->base);
> +
>  	intel_display_power_dc3co_compute(state);
> =20
>  	/* FIXME probably need to sequence this properly */

[Severity: Medium]
Can luminance-only updates stall compositor page flips and wake idle panels
out of DC states and PSR?

Because intel_panel_register() skips intel_backlight_device_register() when
LUMINANCE is attached, /sys/class/backlight writes now run a blocking
drm_atomic_commit() from drm_connector_luminance_bl_work() instead of
updating hardware directly in intel_backlight_device_update_status().

drm_atomic_get_connector_state() pulls the active CRTC into the state,
holding connection_mutex and crtc->mutex across the commit.  Without a
fast path, intel_atomic_commit_tail() takes POWER_DOMAIN_DC_OFF, exits PSR,
and sleeps for a full vblank in drm_atomic_helper_wait_for_flip_done().

During smooth brightness ramps or ambient light sensor adjustments, holding
those locks across every vblank wait can stall concurrent page flips and
cursor updates while keeping idle panels out of PSR and DC5/DC6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-superm1-ba=
cklight-property-v13-0-ad85c77ae277@kernel.org?part=3D6
