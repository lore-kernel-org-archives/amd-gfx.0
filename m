Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB80606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 26 Dec 2026 17:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qny+hSci
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5427310E58A;
	Sat, 26 Dec 2026 17:20:07 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE9B110E557;
 Sat, 26 Dec 2026 17:20:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B582C600F8;
 Sat, 26 Dec 2026 17:19:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FF8D1F000D9;
 Sat, 26 Dec 2026 17:19:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798305599;
 bh=uld8zBI3r2Iu4YYL3Hr4QgSB7/CwloJtlFzrEvSkndo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Qny+hSciomye4hHtVb11rUPVrn5v8UtFJoaYHcX3LYP3/R70YBojHWRhWOntRncg1
 +m2jiJoDiF5TfXud16Y4DScWrrLKNkm7lkz9nup/FMB2DXlBbkdBBWlxE4UDgDypYx
 YzHMnT66CTquPDJR1u7VXcxksNkqVoZGKrPFlC0LEcmbUL2297tc91JHPOgGAKu1E/
 Gx8alYE/NIgCZuSxy0MeIwJswWbGqhgsJJp0nm0M0l99UOBUGR4+jpMSE08Zp/SPJE
 nmDoL8qErSwiNCFJ/qz5CAga0pN7lqzJFNlhZoNEmgecdH6d4oCykh017GpNZxlh4r
 gvuaZWmGi4CaQ==
Message-ID: <sashiko-outbox-289117@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/amd/display: Let a flip end a BTR frame early
To: "Dmitry Bakhmatov" <desmitry@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261226-amdgpu-vrr-flips-v1-2-7e801f9b0810@gmail.com>
References: <20261226-amdgpu-vrr-flips-v1-0-7e801f9b0810@gmail.com>
 <20261226-amdgpu-vrr-flips-v1-2-7e801f9b0810@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 17:19:58 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amd/display: KUnit test calls unexported mod_freesync_*()
  symbols
- [Medium] drm/amd/display: mod_freesync_handle_v_update() can invert
  BTR v_total bounds
--

commit 0dd19da591ad55e781db391750c460163dc287a0
Author: Dmitry Bakhmatov <desmitry@gmail.com>

drm/amd/display: Let a flip end a BTR frame early

This commit keeps v_total_min at the maximum refresh rate during BTR frame
insertion in mod_freesync_handle_v_update() so a new flip can end an
inserted frame early, and adds a KUnit test covering this behavior.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c=
 b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
> index 92c83456a57bc..1f0080850d9fe 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
> @@ -3460,6 +3460,53 @@ static void dm_test_flip_time_btr_no_history(struc=
t kunit *test)
>  	KUNIT_EXPECT_TRUE(test, dm_test_flip_time_btr_active(test, ctx));
>  }
> =20
> +static void dm_test_btr_flip_ends_inserted_frame(struct kunit *test)
> +{

[ ... ]

> +	mod =3D mod_freesync_create(dc);
> +	KUNIT_ASSERT_NOT_NULL(test, mod);
> +
> +	/* 165 Hz nominal */
> +	stream->ctx =3D dc->ctx;
> +	stream->timing.pix_clk_100hz =3D 4083750;
> +	stream->timing.h_total =3D 2200;
> +	stream->timing.v_total =3D 1125;
> +	mod_freesync_build_vrr_params(mod, stream, &config, vrr);
> +
> +	/* 100 ms after the last flip, so the frame is repeated */
> +	mod_freesync_handle_preflip(mod, plane, stream, 100000, vrr);
> +	KUNIT_EXPECT_TRUE(test, vrr->btr.btr_active);
> +	mod_freesync_handle_v_update(mod, stream, vrr);
> +
> +	KUNIT_EXPECT_EQ(test, vrr->adjust.v_total_min, stream->timing.v_total);
> +	KUNIT_EXPECT_GT(test, vrr->adjust.v_total_max, stream->timing.v_total);
> +
> +	mod_freesync_destroy(mod);
> +}

[Severity: Medium]
Will this fail to link when CONFIG_DRM_AMD_DC_KUNIT_TEST=3Dm?

amdgpu_dm_test.o builds as a standalone module in modular KUnit builds
(such as allmodconfig), while freesync.o is linked into amdgpu.ko.  None
of the five mod_freesync_*() helpers called here are exported in
freesync.c, so modpost will fail with undefined symbol errors.

Exporting them with EXPORT_IF_KUNIT() in freesync.c would keep modular
KUnit builds working.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/display/modules/freesync/freesync.c b/dr=
ivers/gpu/drm/amd/display/modules/freesync/freesync.c
> index e918a186cf676..5e57ea9faa99b 100644
> --- a/drivers/gpu/drm/amd/display/modules/freesync/freesync.c
> +++ b/drivers/gpu/drm/amd/display/modules/freesync/freesync.c
> @@ -1246,12 +1246,14 @@ void mod_freesync_handle_v_update(struct mod_free=
sync *mod_freesync,
>  		 */
>  		if (in_out_vrr->btr.frames_to_insert =3D=3D
>  				in_out_vrr->btr.frame_counter) {
> +			/* A new flip may end an inserted frame early */
>  			in_out_vrr->adjust.v_total_min =3D
> +				mod_freesync_calc_v_total_from_refresh(stream,
> +				in_out_vrr->max_refresh_in_uhz);
> +			in_out_vrr->adjust.v_total_max =3D
>  				calc_v_total_from_duration(stream,
>  				in_out_vrr,
>  				in_out_vrr->btr.inserted_duration_in_us);
> -			in_out_vrr->adjust.v_total_max =3D
> -				in_out_vrr->adjust.v_total_min;
>  		}
> =20
>  		if (in_out_vrr->btr.frame_counter > 0)

[Severity: Medium]
Can this leave adjust.v_total_min greater than adjust.v_total_max?

mod_freesync_calc_v_total_from_refresh() converts max_refresh_in_uhz to
nanoseconds and rounds v_total up when refresh_in_uhz >=3D
stream->timing.max_refresh_in_uhz.  calc_v_total_from_duration() takes
truncated integer microseconds and truncates v_total down on DP/eDP.

On a DP/eDP 1920x1080@144 Hz mode (h_total 2080, v_total 1119,
pix_clk_100hz 3352000) with a 70-144 Hz FreeSync range, a 13888 us flip
under BTR sets frames_to_insert =3D 2 and inserted_duration_in_us =3D 6944,
giving v_total_min =3D 1120 and v_total_max =3D 1119.

dc_stream_adjust_vmin_vmax() passes adjust straight through hwss.set_drr()
to optc1_set_vtotal_min_max() without validation, programming inverted
OTG_V_TOTAL_MIN and OTG_V_TOTAL_MAX bounds into hardware.  Clamping
v_total_max to at least v_total_min here would preserve the invariant.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-amdgpu-vrr=
-flips-v1-0-7e801f9b0810@gmail.com?part=3D2
