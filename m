Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA39606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 17:39:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bok02L+e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2B6910F0C1;
	Mon, 28 Dec 2026 17:39:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 90D2010F0C0;
 Mon, 28 Dec 2026 17:38:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 78F9344146;
 Mon, 28 Dec 2026 17:38:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A0DF1F000D9;
 Mon, 28 Dec 2026 17:38:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798479536;
 bh=cvoZK1XPqOFnkrYv6Hh5jA7fxo+RZK4Wd4p62Bz5pKY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bok02L+ekzP8go3Qj71i5PE2imXnDg0ufsk2iSqP58Vssl48p+wnZGPHuk4u+W/lw
 +vrHETHWSgicoUGnLRDICp/L9bbRdtL8oV8FPpr7UZNonCrjmSmMnjo63LWcV8LknY
 FmEtrX6pFUELhH3LtN5LqtO6inY3oL1MiqOTIwA0aUhBNs1BMhwLTcMRA5tRIQOzhb
 GczXeFxWQGz6Bs23BK6kVAMKnxdC4VZcqsbpNy3jUslenPPODKVdCNaeBmgqOcCeds
 ElIiCpoqKWfe5nyA8oAkQwarq4dsNyJy1Sr8QtAtob6BlLziO+6iMcihUf0FAym/lN
 ZpYBof6CSRgXA==
Message-ID: <sashiko-outbox-290680@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 05/13] drm/amd: add luminance property support
To: =?utf-8?b?TWFyaW8gTGltb25jaWVsbG8gKEFNRCk=?= <superm1@kernel.org>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261228-superm1-backlight-property-v13-5-ad85c77ae277@kernel.org>
References: <20261228-superm1-backlight-property-v13-0-ad85c77ae277@kernel.org>
 <20261228-superm1-backlight-property-v13-5-ad85c77ae277@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/amd: race between dm_resume() backlight restore and
  set_luminance
- [Medium] drm/amd/display: unclamped ATIF brightness fails LUMINANCE
  attach
- [Medium] drm/amd/display: commit luminance before
  amdgpu_dm_mod_power_setup_streams()
- [Low] drm/amd: commit message contradicts diff on modeset LUMINANCE
  restore
- [Low] drm/amd/display: KUnit test ignores
  acpi_video_backlight_use_native() gate
--

commit aab8324856080f0d5ac9ea88028d40582cb67eb4
Author: Mario Limonciello <mario.limonciello@amd.com>

drm/amd: add luminance property support

This commit exposes the DRM LUMINANCE connector property for internal panels
on the Display Core path when CONFIG_DRM_LUMINANCE is enabled and ACPI video
selects native backlight control, falling back to the existing backlight
class device otherwise.

> Reapply the cached level after modesets and GPU resets for both
> interfaces.

[Severity: Low]
Does the commit message still match the modeset path?

amdgpu_dm_backlight_restore() reapplies the cached dm->brightness[] level f=
or
both interfaces only after GPU resets in dm_resume().  On modesets, LUMINAN=
CE
panels are reprogrammed from the committed connector state by
drm_atomic_helper_commit_luminance_enables(), not from dm->brightness[].

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index db626c08edf42..f3bfdb4d2ef4e 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> @@ -1979,10 +1979,7 @@ static int dm_resume(struct amdgpu_ip_block *ip_bl=
ock)
>  		mutex_unlock(&dm->dc_lock);
> =20
>  		/* set the backlight after a reset */
> -		for (i =3D 0; i < dm->num_of_edps; i++) {
> -			if (dm->backlight_dev[i])
> -				amdgpu_dm_backlight_set_level(dm, i, dm->brightness[i]);
> -		}
> +		amdgpu_dm_backlight_restore(dm);
> =20
>  		return 0;
>  	}

[Severity: Medium]
Can amdgpu_dm_backlight_restore() race with a concurrent LUMINANCE atomic
commit and revert the panel to a stale brightness?

GPU reset recovery in dm_resume() does not hold DRM modeset locks, and it
releases dm->dc_lock before calling amdgpu_dm_backlight_restore().  Because
amdgpu_dm_backlight_restore() reads dm->brightness[i] without a lock and
passes it by value, a concurrent commit can be overwritten:

CPU0 (dm_resume)                  CPU1 (atomic commit)
mutex_unlock(&dm->dc_lock)
amdgpu_dm_backlight_restore()
  val =3D dm->brightness[i] (OLD)
                                  amdgpu_dm_set_luminance()
                                    amdgpu_dm_backlight_set_level(..., NEW)
                                      dm->brightness[i] =3D NEW
                                      mutex_lock(&dm->dc_lock)
                                      /* programs panel to NEW */
                                      mutex_unlock(&dm->dc_lock)
  amdgpu_dm_backlight_set_level(..., OLD)
    dm->brightness[i] =3D OLD       <-- overwrites NEW
    mutex_lock(&dm->dc_lock)
    /* programs panel to OLD */   <-- reverts hardware to OLD
    mutex_unlock(&dm->dc_lock)

After this, hardware and dm->brightness[i] are stuck at OLD while
connector->state->luminance stays at NEW.  Subsequent attempts to set NEW a=
re
treated as no-ops by drm_atomic_helper_commit_luminance_enables() until a
different value or a modeset is committed.

[ ... ]

> @@ -5171,6 +5172,13 @@ static void amdgpu_dm_atomic_commit_tail(struct dr=
m_atomic_commit *state)
>  		amdgpu_dm_commit_streams(state, dc_state);
>  	}
> =20
> +	/*
> +	 * Apply connector luminance now that the streams are committed. Display
> +	 * Core resets the panel brightness when it enables a stream, and the
> +	 * helper reprograms LUMINANCE panels after a modeset.
> +	 */
> +	drm_atomic_helper_commit_luminance_enables(state);
> +
>  	amdgpu_dm_update_hdcp(state);
> =20
>  	/* Handle connector state changes */

[Severity: Medium]
Is drm_atomic_helper_commit_luminance_enables() called too early here, befo=
re
amdgpu_dm_mod_power_setup_streams()?

mod_power_update_backlight_on_mode_change() (called from
amdgpu_dm_mod_power_setup_streams()) is the only place that caches
link->backlight_control_type.  On the first modeset of a VESA AUX panel,
amdgpu_dm_set_luminance() runs while it is still BACKLIGHT_CONTROL_PWM.

As a result, backlight_millinit_to_pwm() falls back to legacy scaling inste=
ad
of VESA ABC interpolation, and amdgpu_dm_mod_power_setup_streams() then
re-programs the already mis-scaled backlight_pwm, leaving the wrong brightn=
ess
active until the next LUMINANCE commit.

On non-OLED panels using BACKLIGHT_CONTROL_AMD_AUX (such as with
amdgpu.backlight=3D1), amdgpu_dm_mod_power_setup_streams() also runs with
is_hdr=3Dfalse on every modeset, causing fill_backlight_level_params() to
override control_type back to BACKLIGHT_CONTROL_PWM.

Moving drm_atomic_helper_commit_luminance_enables(state) immediately after
amdgpu_dm_mod_power_setup_streams(state, dm) and before
amdgpu_dm_commit_planes() avoids both issues.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c =
b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
> index 0f664c658a127..ba8bdf0db0494 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c

[ ... ]

> @@ -675,6 +684,30 @@ void amdgpu_dm_setup_backlight_device(struct amdgpu_=
display_manager *dm,
> =20
>  	amdgpu_dm_update_connector_ext_caps(aconnector);
> =20
> +	/*
> +	 * The property must exist before the device is registered. If ACPI
> +	 * video should handle the backlight, leave it to
> +	 * amdgpu_dm_register_backlight_device() to register the fallback.
> +	 */
> +	if (IS_ENABLED(CONFIG_DRM_LUMINANCE) && acpi_video_backlight_use_native=
()) {
> +		caps =3D &dm->backlight_caps[bl_idx];
> +		amdgpu_dm_backlight_fill_props(caps, power_supply_is_system_supplied()=
 > 0,
> +					       !(amdgpu_dc_debug_mask &
> +						 DC_DISABLE_CUSTOM_BRIGHTNESS_CURVE),
> +					       &props);
> +		/* Start from the level the hardware is actually at */
> +		ret =3D amdgpu_dm_backlight_get_level(dm, bl_idx);
> +		if (ret >=3D 0 && ret <=3D props.max_brightness)
> +			props.brightness =3D ret;
> +		ret =3D drm_connector_attach_luminance_property(connector, 0,
> +							      props.max_brightness,
> +							      props.brightness);
> +		if (!drm_WARN_ON(adev_to_drm(dm->adev), ret)) {
> +			dm->brightness[bl_idx] =3D props.brightness;
> +			dm->luminance[bl_idx] =3D true;
> +		}
> +	}

[Severity: Medium]
Can props.brightness exceed props.max_brightness here and fail
drm_connector_attach_luminance_property()?

amdgpu_atif_query_backlight_caps() copies raw u8 ac_level and dc_level from
ACPI ATIF without clamping to 100, so amdgpu_dm_backlight_fill_props() can =
set
props.brightness above props.max_brightness.  On DCN2.1+ PWM panels at probe
time, amdgpu_dm_backlight_get_level() returns -EINVAL, leaving it unclamped.

If firmware reports ac_level or dc_level over 100,
drm_connector_attach_luminance_property() warns and returns -EINVAL,
triggering a second drm_WARN_ON() and falling back to legacy backlight
registration.  Clamping props.brightness to props.max_brightness avoids thi=
s.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_backli=
ght_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_backligh=
t_test.c
> index 913e4ec1ca972..dc0b80a0efa10 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_backlight_tes=
t.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_backlight_tes=
t.c

[ ... ]

> @@ -1890,25 +1916,45 @@ static void dm_test_setup_backlight_device_attach=
es_abm_property(struct kunit *t

[ ... ]

>  	dm->ddev =3D &adev->ddev;
>  	old_count =3D aconnector->base.base.properties->count;
> +	abm_index =3D old_count + IS_ENABLED(CONFIG_DRM_LUMINANCE);
> =20
>  	amdgpu_dm_setup_backlight_device(dm, aconnector);
> =20
>  	KUNIT_EXPECT_EQ(test, dm->num_of_edps, 1);
>  	KUNIT_EXPECT_EQ(test, aconnector->bl_idx, 0);
> -	KUNIT_EXPECT_EQ(test, aconnector->base.base.properties->count, old_coun=
t + 1);
> -	KUNIT_EXPECT_PTR_EQ(test, aconnector->base.base.properties->properties[=
old_count], prop);
> -	KUNIT_EXPECT_EQ(test, aconnector->base.base.properties->values[old_coun=
t],
> -			 (uint64_t)ABM_SYSFS_CONTROL);
> +	KUNIT_EXPECT_EQ(test, aconnector->base.base.properties->count,
> +			old_count + 1 + IS_ENABLED(CONFIG_DRM_LUMINANCE));
> +	if (IS_ENABLED(CONFIG_DRM_LUMINANCE)) {
> +		KUNIT_EXPECT_NOT_NULL(test,
> +				      aconnector->base.luminance_property);
> +		KUNIT_EXPECT_LE(test,
> +				aconnector->base.state->luminance,
> +				(uint64_t)MAX_BACKLIGHT_LEVEL);
> +		/* Restores after reset/modeset must use the initial value */
> +		KUNIT_EXPECT_EQ(test, dm->brightness[0],
> +				aconnector->base.state->luminance);
> +	}
> +	KUNIT_EXPECT_EQ(test, dm->luminance[0],
> +			IS_ENABLED(CONFIG_DRM_LUMINANCE));
> +	KUNIT_EXPECT_PTR_EQ(test,
> +			    aconnector->base.base.properties->properties[abm_index],
> +			    prop);
> +	KUNIT_EXPECT_EQ(test, aconnector->base.base.properties->values[abm_inde=
x],
> +			(uint64_t)ABM_SYSFS_CONTROL);

[Severity: Low]
Will this test fail when CONFIG_DRM_LUMINANCE is enabled but
acpi_video_backlight_use_native() returns false?

amdgpu_dm_setup_backlight_device() gates LUMINANCE attachment on both
IS_ENABLED(CONFIG_DRM_LUMINANCE) and acpi_video_backlight_use_native().  Wi=
th
CONFIG_ACPI_VIDEO enabled and acpi_backlight=3Dvideo, LUMINANCE is skipped =
and
the ABM property lands at old_count, failing both sets of expectations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-superm1-ba=
cklight-property-v13-0-ad85c77ae277@kernel.org?part=3D5
