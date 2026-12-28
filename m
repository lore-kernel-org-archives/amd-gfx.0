Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E292C606A682
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 17:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQzmtmeV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5890010F069;
	Mon, 28 Dec 2026 17:38:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 04F0110F0B4;
 Mon, 28 Dec 2026 17:38:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 15458601CF;
 Mon, 28 Dec 2026 17:38:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CEA01F000D9;
 Mon, 28 Dec 2026 17:38:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798479527;
 bh=WmnYfa0zBmyPGHpBruNFiV8mC0n+kIS/0Yej7Jq61tg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nQzmtmeV4f608NEvcJhCWFc08aKR7rdyyY1DKD5N3iY72meKUk/Ds99OBuMH0Ha1F
 3m0tkRYx+aqGDvvEHAjt+I03WhEf1sNNf7ZQ9gQO5N+7Nr6ZPwXG4GvsnuQPNot8sD
 tsRgCJCc/6Udk6Wquf8qMHeyW1YW9ldn09Z3T4mYaVKna5mbTel2RHaCNPcTAg9eGn
 usgLo8uFO4H+gEM5d5Qt9iqwrKruFjeKXZY4v4W5zCYud+3cM0MnYbG/bXlavkMpno
 SEsLQU7pVvwg1dmHXF800pRr16qXYB5XpaTwx7cqpMNKzKIn/zIWNFTgYCJBHKDCzw
 YL5FG5eAYWCyQ==
Message-ID: <sashiko-outbox-290678@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 13/13] drm/solomon: add SSD130x connector luminance
 support
To: =?utf-8?b?TWFyaW8gTGltb25jaWVsbG8gKEFNRCk=?= <superm1@kernel.org>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261228-superm1-backlight-property-v13-13-ad85c77ae277@kernel.org>
References: <20261228-superm1-backlight-property-v13-0-ad85c77ae277@kernel.org>
 <20261228-superm1-backlight-property-v13-13-ad85c77ae277@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 17:38:47 +0000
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
- [Medium] drm/solomon: unpowered contrast writes and cache desync in
  luminance callbacks
- [Medium] drm/solomon: missing drm_dev_enter() guards in luminance
  connector callbacks
--

commit 872ee8987f35a71c32dfe8e4f499a33111f08bde
Author: Mario Limonciello <mario.limonciello@amd.com>

drm/solomon: add SSD130x connector luminance support

This commit exposes SSD130x contrast through the DRM connector LUMINANCE
property when CONFIG_DRM_LUMINANCE is enabled, and registers the backlight
class device only when it is disabled.

> diff --git a/drivers/gpu/drm/solomon/ssd130x.c b/drivers/gpu/drm/solomon/=
ssd130x.c
> index 8043cf03ba9c6..472045e97b7b6 100644
> --- a/drivers/gpu/drm/solomon/ssd130x.c
> +++ b/drivers/gpu/drm/solomon/ssd130x.c

[ ... ]

> @@ -1984,6 +2001,8 @@ static void ssd130x_encoder_atomic_enable(struct dr=
m_encoder *encoder,
>  	if (ret)
>  		return;
> =20
> +	ssd130x_load_luminance(ssd130x, state);
> +
>  	ret =3D ssd130x->device_info->init(ssd130x);
>  	if (ret)
>  		goto power_off;

[ ... ]

> @@ -2027,8 +2046,33 @@ static int ssd130x_connector_get_modes(struct drm_=
connector *connector)
>  	return drm_connector_helper_get_modes_fixed(connector, &ssd130x->mode);
>  }
> =20
> +static void ssd130x_connector_set_luminance(const struct drm_connector_s=
tate *conn_state)
> +{
> +	struct ssd130x_device *ssd130x =3D drm_to_ssd130x(conn_state->connector=
->dev);
> +
> +	/*
> +	 * The encoder enable already initialized the controller with the
> +	 * committed luminance.
> +	 */
> +	if (ssd130x->contrast =3D=3D conn_state->luminance)
> +		return;
> +
> +	ssd130x->contrast =3D conn_state->luminance;
> +	ssd130x->device_info->set_contrast(ssd130x, ssd130x->contrast);
> +}

[Severity: Medium]
Can ssd130x_connector_set_luminance() and
ssd130x_connector_disable_luminance() write contrast to a powered-off
controller when ssd130x_encoder_atomic_enable() fails?

drm_atomic_helper_commit_modeset_enables() calls
drm_atomic_helper_commit_luminance_enables() right after encoder enable,
and DRM still considers the CRTC active.  If ssd130x_power_on() fails,
ssd130x->contrast stays stale and set_luminance() writes over I2C/SPI.

Likewise, if device_info->init() fails and powers the controller back
off, later luminance updates and disable_luminance() write to the
unpowered controller.  Recording power state would let both callbacks
skip bus writes when the controller is off.

Also, ssd130x_connector_set_luminance() updates ssd130x->contrast before
calling set_contrast() and ignores any error return, leaving the cached
contrast out of sync with hardware after a transient bus error.

> +static void ssd130x_connector_disable_luminance(const struct drm_connect=
or_state *conn_state)
> +{
> +	struct ssd130x_device *ssd130x =3D drm_to_ssd130x(conn_state->connector=
->dev);
> +
> +	/* Keep ssd130x->contrast, it is restored when the encoder is enabled */
> +	ssd130x->device_info->set_contrast(ssd130x, 0);
> +}

[Severity: Medium]
Should ssd130x_connector_set_luminance() and
ssd130x_connector_disable_luminance() guard hardware access with
drm_dev_enter() and drm_dev_exit()?

ssd130x->regmap is devm-managed and freed once removal returns, while
ssd130x_device stays alive for open DRM fds.  Because drm_ioctl() checks
drm_dev_is_unplugged() without drm_dev_enter(), an in-flight atomic
commit can race with removal and trigger a use-after-free:

CPU0                              CPU1
drm_ioctl()
  drm_dev_is_unplugged() -> false
  drm_mode_atomic_ioctl()
                                  ssd130x_remove()
                                    drm_dev_unplug()
                                  devres_release_all()
                                    /* frees ssd130x->regmap */
  ...
  ssd130x_connector_set_luminance()
    set_contrast() -> regmap_write()  <-- use-after-free

In addition, ssd130x_remove() calls drm_dev_unplug() before
drm_atomic_helper_shutdown(), so ssd130x_connector_disable_luminance()
writes to an already-unplugged device.  The primary plane callbacks in
this driver already use drm_dev_enter() and drm_dev_exit() for this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-superm1-ba=
cklight-property-v13-0-ad85c77ae277@kernel.org?part=3D13
