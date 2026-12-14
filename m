Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23CF9606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 22:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BraLvOXg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B193510FAFF;
	Mon, 14 Dec 2026 22:39:26 +0000 (UTC)
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com
 [209.85.128.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B76CF10FAF3
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 22:39:19 +0000 (UTC)
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso1359815e9.0
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 14:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797287958; x=1797892758; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=g8a2UMBYp7dFJ0HUr+uIIIm1I81mBUf5Vgr4fDbI1F0=;
 b=BraLvOXgR1HEJ/zQJoN/3yfj+sSVt1qMxPGYMB0R+q0q4tt+ZkC8yxR/5ysaQ6ZWwX
 HgxIVrkErWQRRUdsUm5sNCgG4mWnufKIDXuIQegZrvrdPIH27WtLGFLccwwCgAYtXw7m
 FjWNNPfWdXQfl57g14jRWcubau1EBfCWLE3n/WWGYuo8suyOSigznReLVtn2yJnVDCFs
 xR6fa33nzQQV8Tov60WiObx1987JUNwyREEtn0IsDYmfeIKC59+pxSUOrNPWLPwrBZW3
 W58Dwqe4YOFpg0YZ2irnVamKfOLvcfJ8R4HdzC7ghE1NKkku8BQL2MNwXvuun+ikULxj
 Xg0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797287958; x=1797892758;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=g8a2UMBYp7dFJ0HUr+uIIIm1I81mBUf5Vgr4fDbI1F0=;
 b=iaSHXNo9HyKSIDueC7SSPkxVYokWsU07kr0iitAOXzxJfCNe1QnTL3tROouHug9SJW
 yRy4n6PNEA71FYda8roa+BaQXpu0hh5pW/b7pkeGD8KIJ/fqTLJwssZD/BdoxWyGo+Uq
 mCWlfMt1oOKGl2jjcn0ishn465yMMOvwi87m9Vy+k5jnBu2qL9UChrrnM5N7V0J5gRoV
 1urmqqGrPt81byOki6k/I3eMz0vpQ7XtckVGPXdHkxflZOCz3AHLBAoWXB+N4K/BiUq1
 +CADb0ARgbVdbQbZkirIAAYt06AKViikUJAu23vuBRfjDYfu5YR53FJWEh2gcjar/1F3
 6WFQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFyHy7BC0+CcmUHY/wYYEx2LoWrf6HEC/CJkFoiw5llv5F1flQoMC9s8/quDzroAGfrBLLS5qNx@lists.freedesktop.org
X-Gm-Message-State: APuU4Z82QvnnIQZesiXKUykQsf5an1qaLTvTDee4+EkFbFrwCeLn8KVn
 8A1aDla3tIMVJV0L4ddT93ABEaIfOOzgH2q0F2bqnv1dPMVJQY1RckZk
X-Gm-Gg: AZFdTZc3pWxFzk26PaJP1c+4CQ9p2akNElFquFmYTasSgOsORX2nuVCfLgvYAtVzTli
 7ebBPN3FPg3NXrebftGrEF+IaHMb6goVDvQX53s/CfPhFvLbXUCFadUZM3nYa9/G4WlBKvNkh6z
 qKvEG3lymB6oTKZs2LUe69SPao8aU700+1SWKipYfP8/K3DjpqT/yz5RvQgGJh6jQGz5q7xBJS8
 rF5KLUjBUwkUujDg+GnBeJpIWewjd+yiOigj0EmC/iMf02RLXnqH4L7Vm+MpD2XxEGHKR2VLGlb
 OFSxTdnoMI41PETuXL9H3MhGz9XnbTmWBOKODqVdsTK25GzisMzoDcOibf0yaYHsRFy64OOqKUz
 Ho5LIJI9QbxDxGKTymEtKthLnUTE54HOoY4JhinJh+a24ucJ5+gFl6m890PQliByjiWxDVhMBjg
 D5IB8aXHqHSYG5rXQBf2SLHsh/lgcc1x5SnX9dNnIwQSz8nIE4NGUF4vuzFUMXGUkD1wEo5QhX0
 eiL9JoF8EVtHjgNjHa5Gfm6txfAfmZO7gqXtEnIHL72sXl6IjGDdZv/MYuUxnyE9jUvnYa8hwQR
 iYqIadF6wLGZ77k9FWNPkcgRc1lHp/TVs9H8Ox4=
X-Received: by 2002:a05:600c:628e:b0:4bd:84ee:f6d4 with SMTP id
 5b1f17b1804b1-4bd8b92dce2mr8037495e9.16.1797287957974; 
 Mon, 14 Dec 2026 14:39:17 -0800 (PST)
Received: from [10.131.91.174] ([79.117.174.17])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfcaf37sm4464615e9.11.2026.12.14.14.39.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 14:39:17 -0800 (PST)
Message-ID: <980910a59dc1c0110c6d9f6333818355c709331d.camel@gmail.com>
Subject: Re: [PATCH 1/3] drm/amd/display: Preserve link state across
 same-sink HDMI HPD debounce
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: =?ISO-8859-1?Q?Zolt=E1n_B=F6sz=F6rm=E9nyi?= <zboszor@gmail.com>, 
 amd-gfx@lists.freedesktop.org
Date: Mon, 14 Dec 2026 23:39:16 +0100
In-Reply-To: <20261214150703.1702299-1-zboszor@gmail.com>
References: <20261214150703.1702299-1-zboszor@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-14 at 16:07 +0100, Zolt=C3=A1n B=C3=B6sz=C3=B6rm=C3=A9nyi w=
rote:
> dc_link_detect() clears link_state_valid when a sink reconnects, even
> if
> the same sink comes back with an identical EDID. After the HDMI HPD
> debounce worker recognised an unchanged sink it only suppressed the
> hotplug event, so the next commit still saw an invalid link and fully
> restarted the stream, interrupting TMDS on sinks that briefly pulse
> HPD.
>=20
> Cache link_state_valid when the disconnect is deferred and restore it
> after re-detection if the sink is unchanged.
>=20
> Add a KUnit case for the restore helper.
>=20
> Signed-off-by: Zolt=C3=A1n B=C3=B6sz=C3=B6rm=C3=A9nyi <zboszor@gmail.com>
> Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/6018
> Co-authored-by: Copilot

Thanks for the patches! I'm still working on reviewing them.

Just want to make a comment on the tags. The "Co-authored-by" tag is
meant for human authors and should not be used for LLMs.
Also, recently the requirement to attribute these tools has been
lifted, see:
https://lore.kernel.org/lkml/20261009083137.3-1-sashal@kernel.org/
So you can simply remove this tag.

> ---
> =C2=A0.../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |=C2=A0 1 +
> =C2=A0.../display/amdgpu_dm/amdgpu_dm_connector.c=C2=A0=C2=A0 |=C2=A0 2 +
> =C2=A0.../drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c | 31 +++++++++++----
> =C2=A0.../drm/amd/display/amdgpu_dm/amdgpu_dm_irq.h |=C2=A0 3 ++
> =C2=A0.../amdgpu_dm/tests/amdgpu_dm_irq_test.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 | 38
> +++++++++++++++++++
> =C2=A05 files changed, 67 insertions(+), 8 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
> b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
> index c34185641695..0b82930576e1 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
> @@ -974,6 +974,7 @@ struct amdgpu_dm_connector {
> =C2=A0	unsigned int hdmi_hpd_debounce_delay_ms;
> =C2=A0	struct delayed_work hdmi_hpd_debounce_work;
> =C2=A0	struct dc_sink *hdmi_prev_sink;
> +	bool hdmi_prev_link_state_valid;
> =C2=A0
> =C2=A0	/* HDMI compliance automation */
> =C2=A0	bool hdmi_comp_auto;
> diff --git
> a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> index 9cbc0d8ce21d..69a05dc8d935 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> @@ -2019,6 +2019,7 @@ STATIC_IFN_KUNIT void
> amdgpu_dm_connector_destroy(struct drm_connector *connecto
> =C2=A0			dc_sink_release(aconnector->hdmi_prev_sink);
> =C2=A0			aconnector->hdmi_prev_sink =3D NULL;
> =C2=A0		}
> +		aconnector->hdmi_prev_link_state_valid =3D false;
> =C2=A0	}
> =C2=A0
> =C2=A0	if (aconnector->bl_idx !=3D -1) {
> @@ -3328,6 +3329,7 @@ void amdgpu_dm_connector_init_helper(struct
> amdgpu_display_manager *dm,
> =C2=A0							=C2=A0=C2=A0=C2=A0=C2=A0
> AMDGPU_DM_MAX_HDMI_HPD_DEBOUNCE_MS);
> =C2=A0		INIT_DELAYED_WORK(&aconnector-
> >hdmi_hpd_debounce_work, amdgpu_dm_hdmi_hpd_debounce_work);
> =C2=A0		aconnector->hdmi_prev_sink =3D NULL;
> +		aconnector->hdmi_prev_link_state_valid =3D false;
> =C2=A0	} else {
> =C2=A0		aconnector->hdmi_hpd_debounce_delay_ms =3D 0;
> =C2=A0	}
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> index 58470dd5a074..30db276ec78b 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> @@ -1292,6 +1292,18 @@ STATIC_IFN_KUNIT bool are_sinks_equal(const
> struct dc_sink *sink1, const struct
> =C2=A0}
> =C2=A0EXPORT_IF_KUNIT(are_sinks_equal);
> =C2=A0
> +STATIC_IFN_KUNIT bool
> amdgpu_dm_restore_link_state_if_sink_unchanged(
> +	struct dc_link *link, const struct dc_sink *prev_sink,
> +	bool prev_link_state_valid)
> +{
> +	if (!are_sinks_equal(link->local_sink, prev_sink))
> +		return false;
> +
> +	link->link_state_valid =3D prev_link_state_valid;
> +	return true;
> +}
> +EXPORT_IF_KUNIT(amdgpu_dm_restore_link_state_if_sink_unchanged);
> +
> =C2=A0
> =C2=A0/**
> =C2=A0 * DOC: amdgpu_dm_hdmi_hpd_debounce_work
> @@ -1330,19 +1342,17 @@ void amdgpu_dm_hdmi_hpd_debounce_work(struct
> work_struct *work)
> =C2=A0			reallow_idle =3D true;
> =C2=A0		}
> =C2=A0		ret =3D dc_link_detect(aconnector->dc_link,
> DETECT_REASON_HPD);
> +		if (ret)
> +			fake_reconnect =3D
> amdgpu_dm_restore_link_state_if_sink_unchanged(
> +				aconnector->dc_link, aconnector-
> >hdmi_prev_sink,
> +				aconnector-
> >hdmi_prev_link_state_valid);
> =C2=A0	}
> =C2=A0
> =C2=A0	if (ret) {
> =C2=A0		/* Apply workaround delay for certain panels */
> =C2=A0		amdgpu_dm_apply_delay_after_dpcd_poweroff(adev,
> aconnector->dc_sink);
> -		/* Compare sinks to determine if this was a
> spontaneous HPD toggle */
> -		if (are_sinks_equal(aconnector->dc_link->local_sink,
> aconnector->hdmi_prev_sink)) {
> -			/*
> -			 * Sinks match - this was a spontaneous HDMI
> HPD toggle.
> -			 */
> -			drm_dbg_kms(dev, "HDMI HPD: Sink unchanged
> after debounce, internal re-enable\n");
> -			fake_reconnect =3D true;
> -		}
> +		if (fake_reconnect)
> +			drm_dbg_kms(dev, "HDMI HPD: Sink unchanged
> after debounce, preserving link state\n");
> =C2=A0
> =C2=A0		/* Update connector state */
> =C2=A0		amdgpu_dm_update_connector_after_detect(aconnector);
> @@ -1361,6 +1371,7 @@ void amdgpu_dm_hdmi_hpd_debounce_work(struct
> work_struct *work)
> =C2=A0		dc_sink_release(aconnector->hdmi_prev_sink);
> =C2=A0		aconnector->hdmi_prev_sink =3D NULL;
> =C2=A0	}
> +	aconnector->hdmi_prev_link_state_valid =3D false;
> =C2=A0
> =C2=A0	scoped_guard(mutex, &adev->dm.dc_lock) {
> =C2=A0		if (reallow_idle && dc->caps.ips_support)
> @@ -1435,6 +1446,10 @@ STATIC_IFN_KUNIT void
> handle_hpd_irq_helper(struct amdgpu_dm_connector *aconnect
> =C2=A0		aconnector->hdmi_prev_sink =3D aconnector->dc_link-
> >local_sink;
> =C2=A0		if (aconnector->hdmi_prev_sink)
> =C2=A0			dc_sink_retain(aconnector->hdmi_prev_sink);
> +		scoped_guard(mutex, &adev->dm.dc_lock) {
> +			aconnector->hdmi_prev_link_state_valid =3D
> +				aconnector->dc_link-
> >link_state_valid;
> +		}
> =C2=A0
> =C2=A0		/* Schedule delayed detection. */
> =C2=A0		if (mod_delayed_work(system_percpu_wq,
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.h
> b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.h
> index b9d90b0c62df..91224e10fd95 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.h
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.h
> @@ -166,6 +166,9 @@ enum amdgpu_interrupt_state;
> =C2=A0
> =C2=A0enum dc_irq_source amdgpu_dm_hpd_to_dal_irq_source(unsigned int
> type);
> =C2=A0bool are_sinks_equal(const struct dc_sink *sink1, const struct
> dc_sink *sink2);
> +bool amdgpu_dm_restore_link_state_if_sink_unchanged(
> +	struct dc_link *link, const struct dc_sink *prev_sink,
> +	bool prev_link_state_valid);
> =C2=A0const char *dmub_notification_type_str(enum dmub_notification_type
> e);
> =C2=A0int amdgpu_dm_set_hpd_irq_state(struct amdgpu_device *adev,
> =C2=A0				struct amdgpu_irq_src *source,
> diff --git
> a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_irq_test.c
> b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_irq_test.c
> index 3123c6d7b392..f9d91bda72cd 100644
> ---
> a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_irq_test.c
> +++
> b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_irq_test.c
> @@ -828,6 +828,43 @@ static void
> dm_test_are_sinks_equal_full_edid_last_byte_differs(struct kunit *te
> =C2=A0	KUNIT_EXPECT_FALSE(test, are_sinks_equal(sink1, sink2));
> =C2=A0}
> =C2=A0
> +static void dm_test_restore_link_state_if_sink_unchanged(struct
> kunit *test)
> +{
> +	struct dc_sink *sink, *prev_sink;
> +	struct dc_link *link;
> +
> +	link =3D kunit_kzalloc(test, sizeof(*link), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, link);
> +	sink =3D kunit_kzalloc(test, sizeof(*sink), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, sink);
> +	prev_sink =3D kunit_kzalloc(test, sizeof(*prev_sink),
> GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, prev_sink);
> +
> +	link->local_sink =3D sink;
> +	sink->sink_signal =3D SIGNAL_TYPE_HDMI_TYPE_A;
> +	prev_sink->sink_signal =3D SIGNAL_TYPE_HDMI_TYPE_A;
> +	sink->dc_edid.length =3D 1;
> +	prev_sink->dc_edid.length =3D 1;
> +	sink->dc_edid.raw_edid[0] =3D 0x5a;
> +	prev_sink->dc_edid.raw_edid[0] =3D 0x5a;
> +
> +	link->link_state_valid =3D false;
> +	KUNIT_EXPECT_TRUE(test,
> amdgpu_dm_restore_link_state_if_sink_unchanged(
> +				link, prev_sink, true));
> +	KUNIT_EXPECT_TRUE(test, link->link_state_valid);
> +
> +	link->link_state_valid =3D true;
> +	KUNIT_EXPECT_TRUE(test,
> amdgpu_dm_restore_link_state_if_sink_unchanged(
> +				link, prev_sink, false));
> +	KUNIT_EXPECT_FALSE(test, link->link_state_valid);
> +
> +	prev_sink->dc_edid.raw_edid[0] ^=3D 0xff;
> +	link->link_state_valid =3D false;
> +	KUNIT_EXPECT_FALSE(test,
> amdgpu_dm_restore_link_state_if_sink_unchanged(
> +				 link, prev_sink, true));
> +	KUNIT_EXPECT_FALSE(test, link->link_state_valid);
> +}
> +
> =C2=A0/* Tests for dmub_notification_type_str() */
> =C2=A0
> =C2=A0/**
> @@ -5144,6 +5181,7 @@ static struct kunit_case amdgpu_dm_irq_tests[]
> =3D {
> =C2=A0	KUNIT_CASE(dm_test_are_sinks_equal_zero_length),
> =C2=A0	KUNIT_CASE(dm_test_are_sinks_equal_full_edid_identical),
> =C2=A0	KUNIT_CASE(dm_test_are_sinks_equal_full_edid_last_byte_diffe
> rs),
> +	KUNIT_CASE(dm_test_restore_link_state_if_sink_unchanged),
> =C2=A0	/* dmub_notification_type_str */
> =C2=A0	KUNIT_CASE(dm_test_notification_str_no_data),
> =C2=A0	KUNIT_CASE(dm_test_notification_str_aux_reply),
