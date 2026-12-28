Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22884606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 17:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SISk2ITZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B26E510E444;
	Mon, 28 Dec 2026 17:37:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 61F6410E444;
 Mon, 28 Dec 2026 17:37:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7CF80601CF;
 Mon, 28 Dec 2026 17:37:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 047DF1F000D9;
 Mon, 28 Dec 2026 17:37:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798479421;
 bh=XlZ6ozygeOTomCCNJLMCBhA7BCfHAgO0DyAf7tNHVA0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SISk2ITZcf5ZHhM+FT2t2XcoMp3cuq/vGqveQDObrKnmNehEJmoyWUVkw3qN9z3Yf
 eETp0FJ7ZZ+Efwdzn9uJX9iuLQ7B4TaJoH41hP0+egzSETTdU3jP+r3bFZ+ajEj03/
 4Ib/NHW5vmau1g1G6qGsZurgiqutk9lhUVUK+0RgP63xWlOoean7fqIu5qxOBgSkGu
 ky3VPF/7FAGZf6wUy/y70QjRY/9yJqSeJbGSR0WCKI/04L4lAQ3GQtDBfWZ4+BkgmM
 5ggOjx+jXCflaZv++LuOnuoaCLp1sPvXhklF1IQcOhWSNZN/VD1Vjgft9S4FQ2HkKh
 pwWUpWgYjd3PA==
Message-ID: <sashiko-outbox-290675@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 12/13] drm/bridge: add PS8622 connector luminance
 support
To: =?utf-8?b?TWFyaW8gTGltb25jaWVsbG8gKEFNRCk=?= <superm1@kernel.org>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261228-superm1-backlight-property-v13-12-ad85c77ae277@kernel.org>
References: <20261228-superm1-backlight-property-v13-0-ad85c77ae277@kernel.org>
 <20261228-superm1-backlight-property-v13-12-ad85c77ae277@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 17:37:00 +0000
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
- [Medium] drm/bridge: ps8622_probe() drops backlight on
  non-bridge-connector pipelines
- [Medium] drm/bridge: ps8622_pre_enable() truncates foreign
  conn_state->luminance
- [Medium] drm/bridge: UAF of ps8622->client in ps8622_set_luminance()
  after remove
--

commit ed204b2eced5fff720fd8916185d5f5adcca3619
Author: Mario Limonciello <mario.limonciello@amd.com>

drm/bridge: add PS8622 connector luminance support

This commit exposes PS8622 internal PWM brightness through bridge luminance
operations when CONFIG_DRM_LUMINANCE is enabled, falling back to the
backlight class device otherwise.

> diff --git a/drivers/gpu/drm/bridge/parade-ps8622.c b/drivers/gpu/drm/bri=
dge/parade-ps8622.c
> index 3a2ec482037df..02ef66c9044f6 100644
> --- a/drivers/gpu/drm/bridge/parade-ps8622.c
> +++ b/drivers/gpu/drm/bridge/parade-ps8622.c

[ ... ]

> @@ -332,6 +336,20 @@ static int ps8622_backlight_update(struct backlight_=
device *bl)
>  	return ret;
>  }
> =20
> +static void ps8622_set_luminance(struct drm_bridge *bridge,
> +				 unsigned int luminance)
> +{
> +	struct ps8622_bridge *ps8622 =3D bridge_to_ps8622(bridge);
> +
> +	ps8622->brightness =3D luminance;
> +
> +	/* Applied by ps8622_send_config() on the next pre_enable */
> +	if (!ps8622->enabled)
> +		return;
> +
> +	ps8622_set(ps8622->client, 0x01, 0xa7, luminance);
> +}

[Severity: Medium]
Can ps8622_set_luminance() dereference a freed ps8622->client after
ps8622_remove()?

With CONFIG_DRM_LUMINANCE enabled, ps8622->bl is NULL so ps8622_remove() no
longer stops brightness callbacks via backlight_device_unregister().
Instead, drm_bridge_connector_init() holds a reference to ps8622->bridge in
bridge_connector->bridge_luminance.

Because ps8622_remove() only calls drm_bridge_remove() without
drm_bridge_unplug(), ps8622->bridge lingers after i2c_client_dev_release()
frees ps8622->client.  A later drm_bridge_connector_set_luminance() call
then passes the dangling pointer to ps8622_set(), causing a use-after-free.

Guarding ps8622_set_luminance() with drm_bridge_enter()/drm_bridge_exit()
and calling drm_bridge_unplug() in ps8622_remove() would fence off I2C
access after removal.

[ ... ]

> @@ -340,11 +358,22 @@ static void ps8622_pre_enable(struct drm_bridge *br=
idge,
>  			      struct drm_atomic_commit *commit)
>  {
>  	struct ps8622_bridge *ps8622 =3D bridge_to_ps8622(bridge);
> +	struct drm_connector *connector;
>  	int ret;
> =20
>  	if (ps8622->enabled)
>  		return;
> =20
> +	/* Program the committed luminance from ps8622_send_config() */
> +	connector =3D drm_atomic_get_new_connector_for_encoder(commit, bridge->=
encoder);
> +	if (connector && connector->luminance_property) {
> +		const struct drm_connector_state *conn_state =3D
> +			drm_atomic_get_new_connector_state(commit, connector);
> +
> +		if (conn_state)
> +			ps8622->brightness =3D conn_state->luminance;
> +	}

[Severity: Medium]
Can this truncate a foreign conn_state->luminance value into
ps8622->brightness?

This copies unsigned int conn_state->luminance into u8 ps8622->brightness
without checking whether PS8622 owns connector->luminance_property or
clamping to PS8622_MAX_BRIGHTNESS.

If a downstream panel or bridge owns the property with a range above 255
(such as via drm_panel_attach_luminance_property()), values like 256 or
1024 wrap to 0 and cause ps8622_send_config() to program 0% PWM
brightness.

[ ... ]

> @@ -502,18 +532,28 @@ static int ps8622_probe(struct i2c_client *client)
>  		ps8622->lane_count =3D ps8622->max_lane_count;
>  	}
> =20
> -	if (!of_property_read_bool(dev->of_node, "use-external-pwm")) {
> -		ps8622->bl =3D backlight_device_register("ps8622-backlight",
> -				dev, ps8622, &ps8622_backlight_ops,
> -				NULL);
> -		if (IS_ERR(ps8622->bl)) {
> -			DRM_ERROR("failed to register backlight\n");
> -			ret =3D PTR_ERR(ps8622->bl);
> -			ps8622->bl =3D NULL;
> -			return ret;
> +	ps8622->brightness =3D PS8622_MAX_BRIGHTNESS;
> +	ps8622->internal_pwm =3D !of_property_read_bool(dev->of_node,
> +						      "use-external-pwm");
> +	if (ps8622->internal_pwm) {
> +		if (IS_ENABLED(CONFIG_DRM_LUMINANCE)) {
> +			ps8622->bridge.ops |=3D DRM_BRIDGE_OP_LUMINANCE;
> +			ps8622->bridge.luminance_max =3D PS8622_MAX_BRIGHTNESS;
> +			ps8622->bridge.luminance =3D ps8622->brightness;
> +		} else {
> +			ps8622->bl =3D backlight_device_register("ps8622-backlight",
> +							       dev, ps8622,
> +							       &ps8622_backlight_ops,
> +							       NULL);
> +			if (IS_ERR(ps8622->bl)) {
> +				DRM_ERROR("failed to register backlight\n");
> +				ret =3D PTR_ERR(ps8622->bl);
> +				ps8622->bl =3D NULL;
> +				return ret;
> +			}
> +			ps8622->bl->props.max_brightness =3D PS8622_MAX_BRIGHTNESS;
> +			ps8622->bl->props.brightness =3D ps8622->brightness;
>  		}
> -		ps8622->bl->props.max_brightness =3D PS8622_MAX_BRIGHTNESS;
> -		ps8622->bl->props.brightness =3D PS8622_MAX_BRIGHTNESS;
>  	}

[Severity: Medium]
Does skipping backlight_device_register() at probe time drop brightness
control on pipelines that do not use drm_bridge_connector_init()?

drm_bridge_connector_init() is the only consumer of DRM_BRIDGE_OP_LUMINANCE,
but ps8622_attach() still accepts attachment without
DRM_BRIDGE_ATTACH_NO_CONNECTOR and delegates connector creation to
panel_bridge_attach(), which ignores upstream bridge luminance ops.

On such pipelines with CONFIG_DRM_LUMINANCE enabled and internal PWM,
neither a luminance connector property nor a ps8622-backlight device is
registered, leaving brightness stuck at PS8622_MAX_BRIGHTNESS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-superm1-ba=
cklight-property-v13-0-ad85c77ae277@kernel.org?part=3D12
